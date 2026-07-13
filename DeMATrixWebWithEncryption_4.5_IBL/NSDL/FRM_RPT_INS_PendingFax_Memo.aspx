<%@ Page language="c#" Codebehind="FRM_RPT_INS_PendingFax_Memo.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.Reports.FRM_RPT_INS_PendingFax_Memo" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>FRM_RPT_INS_PendingFax</title>
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<script language="javascript">
		
		function cmdClearOnclick()
		{
			document.all("txtLocation").value  = "";
			document.all("txtLocationName").value  = "";
			document.all("txtFromDate").value  = "dd/mm/yyyy";
			document.all("txtToDate").value  = "dd/mm/yyyy";
			document.all("txtExeFromDate").value  = "dd/mm/yyyy";
			document.all("txtExeToDate").value  = "dd/mm/yyyy";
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
				oArg.printedStationary = document.all("hdnPrintedStny").value ;
				oArg.bottomMargin = document.all("hdnBottomMargin").value ;				
				oArg.RightMargin = document.all("hdnRightMargin").value ;
				oArg.formFeed = document.all("hdnFormFeed").value  ;								
				oArg.DisplayType= document.all("DisplayType").value;							
				oArg.colPerLineMax = 100; 
				oArg.linesPerPageMax = 50 ;				
				oArg.topMarginMax  = 5;					 
				oArg.leftMarginMax = 5;	
				// new 		 			
				oArg.leftMarginMax = 15;													
				oArg.bottomMarginMax = 11 ;
				oArg.RightMarginMax = 15;
				
				
				oArg.colPerLineMin = 85; 
				oArg.linesPerPageMin = 75 ;				
				oArg.topMarginMin = 0;					 
				oArg.leftMarginMin = 0;							
				oArg.bottomMarginMin= 0 ;
				oArg.RightMarginMin = 0;				
							  								
				var oRetValue = window.showModalDialog("../core/POP_RPT_Config.aspx",oArg,"dialogWidth:400px;dialogHeight:300px");
				SetReportConfig(oRetValue);
				document.all("DisplayType").value=oRetValue.DisplayType;
			}
			else
			{
				oArgType.ExportType=document.all("ExportType").value;
				var oReturnValue= window.showModalDialog("../nsdl/RPT_ExportType.aspx",oArgType,"dialogWidth:400px;dialogHeight:300px");
				document.all("ExportType").value= oReturnValue.ExportType;
				document.all("DisplayType").value= oReturnValue.Download;
			}					
		}
	 function addhandlers(f)
		{
			for(var i = 0; i < f.length; i++)
			{
				var e = f[i];      
				if (e.name == "txtFromDate"|| e.name == "txtToDate" ||
					e.name == "txtExeFromDate"|| e.name == "txtExeToDate"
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
			retVal = window.showModalDialog("../Core/frameLocationHelpList.htm"); 
			if(retVal != null)
			{	
				document.all("txtLocation").value=retVal.LocationId; 
				document.all("txtLocationName").value=retVal.LocationName; 
			}
 
        }
        
 		function submitMe()
			{
				var retValEntry = true;
				var retValExe = true;
				
				var sFromDate = document.all("txtFromDate").value;
				var sToDate = document.all("txtToDate").value;
				var sExeFromDate = document.all("txtExeFromDate").value;
				var sExeToDate = document.all("txtExeToDate").value;		
				if (!(sFromDate == "dd/mm/yyyy" && sToDate == "dd/mm/yyyy"))
				{
				//Entry 
				if(sFromDate == "dd/mm/yyyy") 
				{
					retValEntry=false;
				}
				if(sFromDate == "dd/mm/yyyy") 
				{
					retValEntry=false;
				}
				
				retValEntry = isDate(sFromDate,"dd/MM/yyyy") 
					&& isDate(sToDate,"dd/MM/yyyy");
					
				if(!retValEntry) 
				{
					alert("Enter valid entry date range")
				}
				if(retValEntry) 
				{
				var retValCompare = compareDates(sFromDate,sToDate);
					if(!retValCompare)
					{
					alert("Error, From Date is greater than To Date.");
					return(retValCompare);
					}
				}
				}
//Exe Date
		if (!(sExeFromDate == "dd/mm/yyyy" && sExeToDate == "dd/mm/yyyy"))
		{
				if(sExeFromDate == "dd/mm/yyyy") 
				{
					retValExe = false;
				}
				if(sExeFromDate == "dd/mm/yyyy") 
				{
					retValExe = false;
				}
				
				retValExe = isDate(sExeFromDate,"dd/MM/yyyy") 
					&& isDate(sExeToDate,"dd/MM/yyyy");
					
				if(!retValExe) 
				{
					alert("Enter valid date range")
				}
				if(retValExe) 
				{
				var retValCompare = compareDates(sExeFromDate,sExeToDate);
					if(!retValCompare)
					{
					alert("Error, From Date is greater than To Date.");
					return(retValCompare);
					}
				}
			}
				return(retValEntry && retValExe);
				
			}

		</script>
	</HEAD>
	<body language="javascript" onload="InitializeMenuArea();addhandlers(document.all)">
		<DIV style="LEFT: 50px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 5px">
			<FORM id="FRM_RPT_INS_LateInstructions" method="post" runat="server" target="RptFrame">
				<table width="100%">
					<TR>
						<TD><asp:label id="lblTitle" runat="server" CssClass="pagetitle" Width="264px">Pending Fax Memo Report</asp:label></TD>
					</TR>
					<TR>
						<TD>
							<asp:label id="lblMessage" runat="server" CssClass="LabelError" Width="131px"></asp:label></TD>
					</TR>
				</table>
				<table cellSpacing="0" cellPadding="1" width="78%" border="0" id="Table1" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; BORDER-BOTTOM: 1px solid">
					<TR>
						<TD></TD>
						<TD>
							Location</TD>
						<TD>
							<INPUT class="inputtext" id="txtLocation" style="WIDTH: 128px; HEIGHT: 20px" type="text"
								maxLength="15" size="16" name="txtLocation" runat="server" onchange="ClearDescription('txtLocationName');">&nbsp;
							<INPUT class="inputbutton" id="cmdSearchLocations" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchLocations_onclick()"
								type="button" value="..." name="cmdSearchLocations" runat="server">&nbsp; <INPUT class="inputtext" id="txtLocationName" style="WIDTH: 255px; HEIGHT: 20px" type="text"
								maxLength="15" size="37" name="txtLocation" runat="server" readOnly></TD>
					</TR>
					<TR>
						<TD></TD>
						<TD>Entry Date&nbsp;From&nbsp;</TD>
						<TD>
							<INPUT class="InputText" id="txtFromDate" style="WIDTH: 80px; HEIGHT: 20px" type="text"
								maxLength="10" size="8" value="dd/mm/yyyy" runat="server"> &nbsp;To <INPUT class="InputText" id="txtToDate" style="WIDTH: 81px; HEIGHT: 20px" type="text" maxLength="10"
								size="8" value="dd/mm/yyyy" runat="server"></TD>
					</TR>
					<TR>
						<TD></TD>
						<TD>Execution Date From</TD>
						<TD>
							<INPUT class="InputText" id="txtExeFromDate" style="WIDTH: 80px; HEIGHT: 20px" type="text"
								maxLength="10" size="8" value="dd/mm/yyyy" name="txtExeFromDate" runat="server">&nbsp; 
							To <INPUT class="InputText" id="txtExeToDate" style="WIDTH: 81px; HEIGHT: 20px" type="text"
								maxLength="10" size="8" value="dd/mm/yyyy" name="txtExeToDate" runat="server">&nbsp;
						</TD>
					</TR>
					<TR>
						<TD></TD>
						<TD></TD>
						<TD>
							<INPUT id="hdnPrintedStny" style="WIDTH: 18px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="N" name="hdnPrintedStny" runat="server"> <INPUT id="hdnLinesPerPage" style="WIDTH: 19px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="70" name="hdnLinesPerPage" runat="server"> <INPUT id="hdnCharsPerRow" style="WIDTH: 18px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="83" name="hdnCharsPerRow" runat="server"> <INPUT id="hdnLeftMargin" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnLeftMargin" runat="server"> <INPUT id="hdnTopMargin" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnTopMargin" runat="server"> <INPUT id="hdnSessionUserId" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="hdnSessionUserId"
								runat="server">&nbsp; <INPUT id="hdnBottomMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnBottomMargin" runat="server"> <INPUT id="hdnRightMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnRightMargin" runat="server"> <INPUT id="hdnFormFeed" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="Y" name="hdnFormFeed" runat="server"> <INPUT id="DisplayType" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								name="DisplayType" runat="server" value="VIEW">&nbsp;<INPUT id="ExportType" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="PDF" name="ExportType" runat="server"></TD>
					</TR>
					<TR>
						<TD></TD>
						<TD></TD>
						<TD align="right">
							<asp:checkbox id="chkTextFile" runat="server" Width="68px" Checked="True" Text="Text File"></asp:checkbox>&nbsp;&nbsp;<asp:button id="cmdView" runat="server" CssClass="inputbutton" Text="View Report" Height="20px"
								accessKey="v" Width="80px"></asp:button>
							<INPUT class="inputButton" id="cmdConfig" style="WIDTH: 80px; HEIGHT: 20px" onclick="configOnclick()"
								type="button" value="Configure" name="cmdConfig" accessKey="f"> <INPUT class="inputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="c"
								type="button" value="Clear" name="cmdClear" onclick="cmdClearOnclick();"></TD>
					</TR>
				</table>
				<iframe style="DISPLAY: none; LEFT: 10px; WIDTH: 100%; POSITION: absolute; TOP: 510px; HEIGHT: 10px"
					id="RptFrame" name="RptFrame" width="100%" scrolling="yes"></iframe>
			</FORM>
		</DIV>
	</body>
</HTML>
