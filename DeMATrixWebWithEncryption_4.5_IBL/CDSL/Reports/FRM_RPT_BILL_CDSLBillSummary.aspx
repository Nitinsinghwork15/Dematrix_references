<%@ Page language="c#" Codebehind="FRM_RPT_BILL_CDSLBillSummary.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.Reports.FRM_RPT_BILL_CDSLBillSummary" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>FRM_RPT_BILL_NSDLBillSummary</title>
		<meta name="GENERATOR" Content="Microsoft Visual Studio 7.0">
		<meta name="CODE_LANGUAGE" Content="C#">
		<meta name="vs_defaultClientScript" content="JavaScript">
		<meta name="vs_targetSchema" content="http://schemas.microsoft.com/intellisense/ie5">
		<LINK href="../css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="../css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../../core/scripts/maskcontrols.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../../cdsl/scripts/util.js"></SCRIPT>
		<script language="javascript">
		
		 
		function ShowBillDetailsPeriods1()
		{
			var Rptype=document.all('cmbReportType').value;
			if(Rptype!="CD")
				Rptype="GN";
			ShowBillDetailsPeriods('REPORT',Rptype,'txtFromDate,txtToDate');
		}
		
		function cmdClear_onClick()
		{
			document.all("txtFromDate").value="dd/mm/yyyy";
			document.all("txtToDate").value="dd/mm/yyyy";
			document.all("cmbReportType").selectedIndex=0;
			document.all("txtSchemeCode").value="";
			document.all("cmdSchemeSearch").disabled = true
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
				
				
				oArg.colPerLineMin = 85; 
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
				
				document.all("ExportType").value= oReturnValue.ExportType;
				document.all("DisplayType").value= oReturnValue.Download;
		
			}
		}

		function addhandlers(f)
		{
			for(var i = 0; i < f.length; i++)
			{
				var e = f[i];      
				if (e.name == "txtFromClientId" 
					|| e.name == "txtToClientId")
				{   
					e.onkeypress = new Function ("eventHandler('NUMBER')");		
				}        
				else if (e.name == "txtFromDate"
						|| e.name == "txtToDate") 
				{   
					e.onkeydown = new Function("date_onkeydown();");
				} 
				else
				{
					e.onkeypress = new Function ("eventHandler('STRING')");	
				} 
			}
			return true;
		}
		function cmdSchemeSearch_onclick()
		{
			var oArg = null;
			var retVal = window.showModalDialog("../FrameBillSchemeHelpList.htm",oArg);			
			if (retVal != null)
			{				
				document.all("txtSchemeCode").value =retVal.SchemeCode;
			}
		}
		function cmdSearchClient_OnClick(Dest)
		{ 
			var retVal; 
			retVal = window.showModalDialog("../FrameBOClientHelpList.htm"); 
			if (retVal != null && Dest == "FROM")
				document.all("txtFromClientId").value=retVal.ClientId;
			else if (retVal != null && Dest == "TO")
				document.all("txtToClientId").value=retVal.ClientId;
			return;
		}
		
		function setControls()
		{
			if(document.all("cmbReportType").value=="SC")
			{
				document.all("txtSchemeCode").readOnly = false;
				document.all("cmdSchemeSearch").disabled = false;
			}
			else
			{
				document.all("txtSchemeCode").readOnly = true;
				document.all("cmdSchemeSearch").disabled = true;
				document.all("txtSchemeCode").value = "";
			}
		}
		
		function OpenPrintWin()
			{
			window.open("PrintFile.aspx");	
			}
			function submitMe()
			{
				var retVal = false;
				var sYear = new String()
				var sFromDate = document.all("txtFromDate").value;
				var sToDate = document.all("txtToDate").value;
				
				retVal = isDate(sFromDate,"dd/MM/yyyy") 
						&& isDate(sToDate,"dd/MM/yyyy") ;
						
				
				if(!retVal) 
				{
					alert("Enter valid date range")
				}
				if(retVal) 
				{
					sYear = sFromDate;
					if (sYear.substr(6,4)*1 < 1753)
					{
						alert("Invalid From Date");
						return false;	
					}

					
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
	<body onload="addhandlers(document.all)">
		<div>
			<form id="FRM_RPT_BILL_BrwisechrgSummary" method="post" target="RptFrame" runat="server">
				<TABLE id="Table2" cellSpacing="0" cellPadding="1" width="60%" border="0">
					<TR>
						<TD>
							<asp:Label id="lblTitle" runat="server" CssClass="pagetitle" Width="154px">CDSL Bill Report</asp:Label></TD>
					</TR>
					<TR>
						<TD>
							<asp:Label id="lblMessage" runat="server" Width="131px" CssClass="LabelError"></asp:Label></TD>
					</TR>
				</TABLE>
				<TABLE id="Table3" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; BORDER-BOTTOM: 1px solid"
					cellSpacing="0" cellPadding="1" width="60%" border="0">
					<TR>
						<TD>Report Type</TD>
						<TD colSpan="3"><SELECT id="cmbReportType" onchange="setControls();" name="cmbReportType" runat="server">
								<OPTION value="CL" selected>Client Bills</OPTION>
								<OPTION value="CD">CDSL Bills</OPTION>
								<OPTION value="SC">Schemewise Bill Summary Report</OPTION>
								<OPTION value="CS">Client Bill Summary</OPTION>
							</SELECT></TD>
					</TR>
					<TR>
						<TD>Scheme</TD>
						<TD colSpan="3">
							<INPUT class="InputText" id="txtSchemeCode" style="WIDTH: 93px; HEIGHT: 20px" readOnly
								type="text" maxLength="2" size="10" name="txtSchemeCode" runat="server"> <INPUT class="InputButton" id="cmdSchemeSearch" style="HEIGHT: 20px" type="button" value="..."
								name="cmdSchemeSearch" onclick="cmdSchemeSearch_onclick()">&nbsp; <INPUT id="hdnSessionUserId" type="hidden" size="1" name="Hidden1" runat="server"></TD>
					</TR>
					<TR>
						<TD width="25%">Date From</TD>
						<TD width="20%">
							<INPUT class="inputtext" id="txtFromDate" style="WIDTH: 75px; HEIGHT: 20px" type="text"
								maxLength="10" value="dd/mm/yyyy" name="txtFromDate" runat="server">&nbsp;
							<DIV style="DISPLAY: inline; WIDTH: 3px; COLOR: red; HEIGHT: 15px" ms_positioning="FlowLayout">*</DIV>
						</TD>
						<TD width="5%">To</TD>
						<TD>
							<INPUT class="inputtext" id="txtToDate" style="WIDTH: 75px; HEIGHT: 20px" type="text" maxLength="10"
								value="dd/mm/yyyy" name="txtToDate" runat="server">&nbsp;
							<DIV style="DISPLAY: inline; WIDTH: 3px; COLOR: red; HEIGHT: 15px" ms_positioning="FlowLayout">*</DIV>
							<BUTTON class="InputButton" id="cmdBillPeriodDetails" style="WIDTH: 20px; HEIGHT: 20px"
								onclick="ShowBillDetailsPeriods1();" tabIndex="5" name="cmdBillPeriodDetails" type="button"
								value="Save">...</BUTTON>
						</TD>
					</TR>
					<TR>
						<TD></TD>
						<TD colSpan="3"></TD>
					</TR>
					<TR>
						<TD colSpan="4" align="right"><INPUT id="ExportType" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="PDF" name="ExportType" runat="server"><INPUT id="DisplayType" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="Y" name="DisplayType" runat="server"> <INPUT id="hdnTopMargin" style="WIDTH: 23px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnTopMargin" runat="server"> <INPUT id="hdnLeftMargin" style="WIDTH: 21px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnLeftMargin" runat="server"> <INPUT id="hdnLinesPerPage" style="WIDTH: 27px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="70" name="hdnLinesPerPage" runat="server"> <INPUT id="hdnCharsPerRow" style="WIDTH: 25px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="80" name="hdnCharsPerRow" runat="server"> <INPUT id="hdnPrintedStny" style="WIDTH: 22px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="N" name="hdnPrintedStny" runat="server"> <INPUT id="hdnBottomMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnBottomMargin" runat="server"> <INPUT id="hdnRightMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnRightMargin" runat="server"> <INPUT id="hdnFormFeed" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="Y" name="hdnFormFeed" runat="server">
							<asp:CheckBox id="chkTextFile" runat="server" Width="68px" Text="Text File" Checked="True"></asp:CheckBox>
							<asp:button id="cmdView" accessKey="V" runat="server" Width="80px" CssClass="inputbutton" Text="View Report"
								Height="20px"></asp:button>
							<INPUT class="inputButton" id="cmdConfig" style="HEIGHT: 20px" accessKey="F" onclick="configOnclick()"
								type="button" value="Configure" name="cmdConfig"> <INPUT class="InputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="C"
								onclick="cmdClear_onClick()" type="button" value="Clear" name="cmdClear"></TD>
					</TR>
				</TABLE>
			</form>
		</div>
	</body>
</HTML>
