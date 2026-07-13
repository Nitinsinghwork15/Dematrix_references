<%@ Page language="c#" Codebehind="FRM_RPT_INS_StockLedger.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.Reports.FRM_RPT_INS_StockLedger" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>FRM_RPT_INS_StockLedger</title>
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<script language="javascript">

		function cmdClearOnclick()
		{
			document.all("txtLocationID").value  = "";
			document.all("txtLocationName").value  = "";
			document.all("txtFromDate").value  = "dd/mm/yyyy";
			document.all("txtToDate").value  = "dd/mm/yyyy";
			document.all("ddlInstCodeSearch").selectedIndex  = 0;
			
			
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
				oArg.linesPerPage = document.all("hdnLinesPerPage").value  
				oArg.printedStationary = document.all("hdnPrintedStny").value ;
				oArg.bottomMargin = document.all("hdnBottomMargin").value ;				
				oArg.RightMargin = document.all("hdnRightMargin").value ;
				oArg.formFeed = document.all("hdnFormFeed").value  ;	
				oArg.DisplayType= document.all("DisplayType").value;								
				
				oArg.colPerLineMax = 110; 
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
				//SetReportConfig(oArg);
				document.all("DisplayType").value=oRetValue.DisplayType ;
				
				document.all("hdnPrintedStny").value  = oRetValue.printedStationary ; 
			}
			else
			{
				oArgType.ExportType=document.all("ExportType").value;
				var oReturnValue= window.showModalDialog("../nsdl/RPT_ExportType.aspx",oArgType,"dialogWidth:400px;dialogHeight:300px");
				document.all("ExportType").value= oReturnValue.ExportType;
				document.all("DisplayType").value= oReturnValue.Download;
				
			}
		}
	function cmdSearchLocation_onclick()
	{
	var sUserId;
	
	var retVal;
	retVal = window.showModalDialog("../Core/frameLocationHelpList.htm"); 
	if(retVal == null)
		return;
	document.all("txtLocationId").value=retVal.LocationId;
	document.all("txtLocationName").value=retVal.LocationName;
	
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
	<body language="javascript" onload="InitializeMenuArea();addhandlers(document.all)">
		<DIV style="Z-INDEX: 1; LEFT: 50px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 5px">
			<form id="FRM_RPT_INS_StockLedger" method="post" target="frmRpt" runat="server">
				&nbsp;
				<table>
					<TR>
						<TD><asp:label id="lblTitle" runat="server" CssClass="pagetitle" Width="213px">Stock Ledger Report</asp:label></TD>
					</TR>
					<TR>
						<TD><asp:label id="lblMessage" runat="server" CssClass="LabelError" Width="131px"></asp:label></TD>
					</TR>
				</table>
				<TABLE id="Table2" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; BORDER-BOTTOM: 1px solid" cellSpacing="0" cellPadding="1" width="80%" border="0">
					<TR>
						<TD>Location</TD>
						<TD><INPUT class="inputtext" id="txtLocationID" style="WIDTH: 142px; HEIGHT: 20px" type="text" maxLength="20" onchange="ClearDescription('txtLocationName')" size="18" name="txtLocationID" runat="server">&nbsp;
							<INPUT class="inputbutton" id="Button1" style="WIDTH: 20px; HEIGHT: 20px" accessKey="cmdSearchLocation" onclick="cmdSearchLocation_onclick();" type="button" value="..." name="Button1" runat="server">&nbsp;
							<INPUT class="inputtext" id="txtLocationName" style="WIDTH: 232px; HEIGHT: 20px" readOnly type="text" maxLength="15" size="33" name="txtLocationID" runat="server"></TD>
					</TR>
					<TR>
						<TD>Instruction Type&nbsp;
						</TD>
						<TD><asp:dropdownlist id="ddlInstCodeSearch" runat="server" Width="196px" Height="22px"></asp:dropdownlist></TD>
					</TR>
					<TR>
						<TD>Date From</TD>
						<TD><INPUT class="InputText" id="txtFromDate" style="HEIGHT: 20px" type="text" maxLength="10" size="12" value="dd/mm/yyyy" name="txtFromDate" runat="server">&nbsp;
							<DIV style="DISPLAY: inline; WIDTH: 3px; COLOR: red; HEIGHT: 15px" ms_positioning="FlowLayout">*</DIV>
							&nbsp; To <INPUT class="InputText" id="txtToDate" style="HEIGHT: 20px" type="text" maxLength="10" size="12" value="dd/mm/yyyy" name="txtToDate" runat="server">&nbsp;
							<DIV style="DISPLAY: inline; WIDTH: 3px; COLOR: red; HEIGHT: 15px" ms_positioning="FlowLayout">*</DIV>
						</TD>
					</TR>
					<TR style="display:none">
						<TD></TD>
						<TD><INPUT id="optDetailed" accessKey="d" type="radio" value="delivery" name="RadioGroup" runat="server">&nbsp;Detailed&nbsp; 
							&nbsp; <INPUT id="optSummary" accessKey="s" type="radio" value="receipt" name="RadioGroup" runat="server" CHECKED>&nbsp;Summary</TD>
					</TR>
					<TR>
						<TD><INPUT id="hdnSessionUserId" style="WIDTH: 16px; HEIGHT: 20px" type="hidden" size="1" name="Hidden1" runat="server"></TD>
						<TD></TD>
					</TR>
					<TR>
						<TD align="right" colSpan="2">
							<INPUT id="hdnBottomMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1" value="0" name="hdnBottomMargin" runat="server">
							<INPUT id="hdnRightMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1" value="0" name="hdnRightMargin" runat="server">
							<INPUT id="hdnFormFeed" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1" value="Y" name="hdnFormFeed" runat="server">
							<INPUT id="hdnPrintedStny" style="WIDTH: 18px; HEIGHT: 19px" type="hidden" maxLength="2" size="1" value="N" name="hdnPrintedStny" runat="server">
							<INPUT id="hdnLinesPerPage" style="WIDTH: 19px; HEIGHT: 19px" type="hidden" maxLength="2" size="1" value="70" name="hdnLinesPerPage" runat="server">
							<INPUT id="hdnCharsPerRow" style="WIDTH: 18px; HEIGHT: 19px" type="hidden" maxLength="2" size="1" value="80" name="hdnCharsPerRow" runat="server">
							<INPUT id="hdnLeftMargin" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2" size="1" value="2" name="hdnLeftMargin" runat="server">
							<INPUT id="hdnTopMargin" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2" size="1" value="0" name="hdnTopMargin" runat="server">
							<INPUT id="DisplayType" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"	name="DisplayType" runat="server" value="VIEW">&nbsp;
							<asp:checkbox id="chkTextFile" runat="server" Width="68px" Checked="True" Enabled="False" Text="Text File"></asp:checkbox>
							<INPUT class="inputbutton" id="cmdView" style="WIDTH: 80px; HEIGHT: 20px" accessKey="v" onclick="return ValidateInputs();" type="submit" value="View Report" runat="server">
							<INPUT class="inputButton" id="cmdConfig" style="WIDTH: 80px; HEIGHT: 20px" accessKey="f" onclick="configOnclick()" type="button" value="Configure" name="cmdConfig">
							<INPUT class="inputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="C" type="button" value="Clear" name="cmdClear" onclick="cmdClearOnclick()"></TD>
					</TR>
				</TABLE>
			</form>
			<iframe name="frmRpt" style="DISPLAY:none"></iframe>
		</DIV>
	</body>
</HTML>
