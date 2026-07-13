<%@ Page language="c#" Codebehind="FRM_RPT_BILL_NSDLBillSummary.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.Reports.FRM_RPT_BILL_NSDLBillSummary" %>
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
		<SCRIPT language="Javascript" src="../../nsdl/scripts/util.js"></SCRIPT>
		<script language="javascript">
		
		function ShowBillDetailsPeriods1()
		{
			var Rptype=document.all('cmbReportType').value;
			if(Rptype=="CL")
				Rptype="GN";
			ShowBillDetailsPeriods('REPORT',Rptype,'txtFromDate,txtToDate')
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
		
		function cmdSearchScheme_OnClick()
		{ 
			var retVal; 
			retVal = window.showModalDialog("../FrameBillSchemeHelpList.htm"); 
			if (retVal != null)
				document.all("txtSchemeCode").value=retVal.SchemeCode;
				document.all("txtBillSchemeDescr").value=retVal.SchemeDesc;
			return;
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
				document.all("pnlScheme").style["display"]= "inline" ;
			
			}
			else
			{
				document.all("txtSchemeCode").readOnly = true;
				document.all("cmdSchemeSearch").disabled = true;
				document.all("txtSchemeCode").value = "";
				document.all("pnlScheme").style["display"]= "none" ;
				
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
					else
					{
					
					   if(document.all("cmbReportType").value == "NS")
					    {
						from = convertToDate(sFromDate);  
						to = convertToDate(sToDate);  
						  
						fromMonth = from.getMonth();
						fromYear = from.getFullYear();
						fromDay = from.getDate();
						  
						toMonth = to.getMonth();
						toYear = to.getFullYear();
						toDay = to.getDate();
						
						if(fromYear != toYear || fromMonth != toMonth)
						{
						alert("Date Range cannot be greater than one month.");
						return false;
						}	
					  }				
				
					}
				}
				
				return(retVal);
				
			}
		</script>
	</HEAD>
	<body onload="addhandlers(document.all)">
		<div>
			<form id="FRM_RPT_BILL_BrwisechrgSummary" method="post" target="RptFrame" runat="server">
				<table>
					<TR>
						<TD>
							<asp:Label id="lblTitle" runat="server" CssClass="pagetitle" Width="154px">NSDL Bill Report</asp:Label></TD>
					</TR>
					<TR>
						<TD>
							<asp:Label id="lblMessage" runat="server" Width="131px" CssClass="LabelError"></asp:Label></TD>
					</TR>
				</table>
				<TABLE id="Table1" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; Z-INDEX: 101; LEFT: 8px; BORDER-LEFT: 1px solid; BORDER-BOTTOM: 1px solid"
					cellSpacing="0" cellPadding="1" width="60%" border="0">
					<TR>
						<TD>
							Report Type</TD>
						<TD><SELECT id="cmbReportType" name="cmbReportType" runat="server" onchange="setControls();">
								<OPTION value="CL" selected>Client Bills</OPTION>
								<OPTION value="NS">NSDL Bills</OPTION>
								<OPTION value="SC">Schemewise Bill Summary Report</OPTION>
								<OPTION value="CS">Client Bill Summary</OPTION>
							</SELECT></TD>
					</TR>
					<TR id="pnlScheme">
						<TD>Scheme</TD>
						<TD>
							<INPUT class="InputText" id="txtSchemeCode" style="WIDTH: 35px; HEIGHT: 20px" type="text"
								maxLength="2" size="1" name="txtSchemeCode" runat="server" onchange="ClearDescription('txtBillSchemeDescr');">&nbsp;
							<INPUT class="InputButton" id="cmdSchemeSearch" style="HEIGHT: 20px" type="button" value="..."
								name="cmdSchemeSearch" onclick="cmdSearchScheme_OnClick();">&nbsp; <INPUT class="InputText" id="txtBillSchemeDescr" style="WIDTH: 192px; HEIGHT: 20px" readOnly
								type="text" maxLength="2" size="26" name="txtBillSchemeDescr" runat="server">&nbsp;
							<INPUT id="hdnSessionUserId" type="hidden" size="1" name="Hidden1" runat="server"></TD>
					</TR>
					<TR>
						<TD>Date From</TD>
						<TD>
							<INPUT class="inputtext" id="txtFromDate" style="WIDTH: 77px; HEIGHT: 20px" type="text"
								maxLength="10" value="dd/mm/yyyy" name="txtFromDate" runat="server" size="7">&nbsp;<FONT color="red">*</FONT>
							To&nbsp; <INPUT class="inputtext" id="txtToDate" style="WIDTH: 77px; HEIGHT: 20px" type="text" maxLength="10"
								value="dd/mm/yyyy" name="txtToDate" runat="server" size="7">&nbsp;<FONT color="red">*<BUTTON class="InputButton" id="cmdBillPeriodDetails" style="WIDTH: 20px; HEIGHT: 20px"
									onclick="ShowBillDetailsPeriods1();" tabIndex="5" name="cmdBillPeriodDetails" type="button" value="Save">...</BUTTON></FONT></TD>
					</TR>
					<TR>
						<TD colSpan="2" align="right">
							<INPUT id="hdnTopMargin" style="WIDTH: 23px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnTopMargin" runat="server"> <INPUT id="hdnLeftMargin" style="WIDTH: 21px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnLeftMargin" runat="server"> <INPUT id="hdnLinesPerPage" style="WIDTH: 27px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="70" name="hdnLinesPerPage" runat="server"> <INPUT id="hdnCharsPerRow" style="WIDTH: 25px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="80" name="hdnCharsPerRow" runat="server"> <INPUT id="hdnPrintedStny" style="WIDTH: 22px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="N" name="hdnPrintedStny" runat="server"> <INPUT id="hdnBottomMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnBottomMargin" runat="server"> <INPUT id="hdnRightMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnRightMargin" runat="server"> <INPUT id="hdnFormFeed" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="Y" name="hdnFormFeed" runat="server"> <INPUT id="DisplayType" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								name="DisplayType" runat="server" value="VIEW"><INPUT id="ExportType" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="PDF" name="ExportType" runat="server">
							<asp:CheckBox id="chkTextFile" runat="server" Width="68px" Checked="True" Text="Text File"></asp:CheckBox>
							<asp:button id="cmdView" accessKey="V" runat="server" Width="80px" CssClass="inputbutton" Text="View Report"
								Height="20px"></asp:button>
							<INPUT class="inputButton" id="cmdConfig" style="HEIGHT: 20px" accessKey="F" onclick="configOnclick()"
								type="button" value="Configure" name="cmdConfig"> <INPUT class="InputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="C"
								type="button" value="Clear" name="cmdClear" onclick="cmdClear_onClick()"></TD>
					</TR>
				</TABLE>
			</form>
			<div></div>
		</div>
	</body>
</HTML>
