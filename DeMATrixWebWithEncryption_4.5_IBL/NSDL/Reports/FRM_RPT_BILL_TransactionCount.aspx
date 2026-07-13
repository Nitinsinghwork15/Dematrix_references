<%@ Page language="c#" Codebehind="FRM_RPT_BILL_TransactionCount.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.Reports.FRM_RPT_BILL_TransactionCount" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>FRM_RPT_BILL_BrwisechrgSummary</title>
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

		
		function cmdClear_onClick()
		{
			document.all("txtFromDate").value="dd/mm/yyyy";
			document.all("txtToDate").value="dd/mm/yyyy";
			document.all("txtToClientId").value = "";
			document.all("txtFromClientId").value ="";
			document.all("txtFromClientId").value ="";
		}
		
		function configOnclick() 
		{
			var oArg = new Object();		 								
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

		function addhandlers(f) 
		{
			for(var i = 0; i < f.length; i++)
			{
				var e = f[i];      
				if (e.name == "txtFromClientId" 
					|| e.name == "txtToClientId" 
					)
				{   
					e.onkeypress = new Function ("eventHandler('NUMBER')");		
				}        
				else if (e.name == "txtFromDate"
						|| e.name == "txtToDate"
				) 
				{   
					e.onkeydown = new Function("date_onkeydown();");
				} 
				else if (e.name == "txtBranch")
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
		function cmdSearchBranch_onclick()
		{
		var oArg = null;
		var retVal = window.showModalDialog("../FrameBranchHelpList.htm",oArg);			
		if (retVal != null)
			{				
				document.all("txtBranch").value =retVal.BranchCode;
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
		<form id="FRM_RPT_BILL_BrwisechrgSummary" method="post" target="RptFrame" runat="server">
			<table style="WIDTH: 357px; HEIGHT: 52px">
				<TR>
					<TD colSpan="3"><asp:label id="lblTitle" runat="server" BackColor="#EBF2FF" CssClass="pagetitle" Width="291px">Clientwise Transaction Count Report</asp:label></TD>
				</TR>
				<TR>
					<TD colSpan="3">
						<asp:label id="lblMessage" runat="server" Width="131px" CssClass="LabelError"></asp:label></TD>
				</TR>
			</table>
			<TABLE id="Table1" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; Z-INDEX: 101; LEFT: 8px; BORDER-LEFT: 1px solid; BORDER-BOTTOM: 1px solid"
				tabIndex="-1" cellSpacing="0" cellPadding="1" width="60%" border="0">
				<TR>
					<TD style="HEIGHT: 12px" width="15%">&nbsp;From Client</TD>
					<TD style="HEIGHT: 12px" width="30%"><asp:textbox id="txtFromClientId" onchange="CopyTo(this.value,'txtToClientId');" tabIndex="1"
							runat="server" CssClass="inputtext" Width="75px" Columns="14" Height="20px" MaxLength="8"></asp:textbox>&nbsp;&nbsp;&nbsp;&nbsp; 
						To
						<asp:textbox id="txtToClientId" tabIndex="1" runat="server" CssClass="inputtext" Width="75px"
							Columns="14" Height="20px" MaxLength="8"></asp:textbox></TD>
				</TR>
				<TR>
					<TD style="HEIGHT: 12px" width="15%">
						Date From</TD>
					<TD style="HEIGHT: 12px" width="30%">
						<INPUT class="inputtext" id="txtFromDate" style="WIDTH: 77px; HEIGHT: 20px" tabIndex="2"
							type="text" maxLength="10" size="7" value="dd/mm/yyyy" name="txtFromDate" runat="server">&nbsp;<FONT color="red">*</FONT>&nbsp; 
						To <INPUT class="inputtext" id="txtToDate" style="WIDTH: 77px; HEIGHT: 20px" tabIndex="3"
							type="text" maxLength="10" size="7" value="dd/mm/yyyy" name="txtToDate" runat="server">&nbsp;<FONT color="red">*</FONT>
						<BUTTON class="InputButton" id="cmdBillPeriodDetails" style="WIDTH: 20px; HEIGHT: 20px"
							onclick="ShowBillDetailsPeriods('REPORT','GN','txtFromDate,txtToDate');" tabIndex="5" name="cmdBillPeriodDetails" type="button"
							value="Save">...</BUTTON> <INPUT id="hdnSessionUserId" type="hidden" size="1" name="Hidden1" runat="server"></TD>
				</TR>
				<TR>
					<TD style="HEIGHT: 21px">Transaction Type</TD>
					<TD style="HEIGHT: 21px"><INPUT id="OptAll" tabIndex="4" type="radio" CHECKED value=" " name="OptTranType" runat="server">All&nbsp;
						<INPUT id="OptBillable" tabIndex="5" type="radio" value="Y" name="OptTranType" runat="server">Billable
						<INPUT id="OptNonBillable" tabIndex="6" type="radio" value="N" name="OptTranType" runat="server">Non 
						Billable</TD>
				</TR>
				<TR>
					<TD style="HEIGHT: 21px" align="right" colSpan="2">&nbsp;
						<asp:CheckBox id="chkTextFile" runat="server" Width="68px" Checked="True" Text="Text File"></asp:CheckBox>
						<asp:button id="cmdView" accessKey="V" tabIndex="7" runat="server" CssClass="inputbutton" Width="80px"
							Height="20px" Text="View Report"></asp:button>
						<INPUT class="inputButton" id="cmdConfig" style="WIDTH: 80px; HEIGHT: 20px" accessKey="F"
							onclick="configOnclick()" tabIndex="8" type="button" value="Configure" name="cmdConfig">
						<INPUT class="InputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="C"
							onclick="cmdClear_onClick()" tabIndex="9" type="button" value="Clear" name="cmdClear"></TD>
				</TR>
				<TR>
					<TD></TD>
					<TD><INPUT id="hdnPrintedStny" style="HEIGHT: 19px" type="hidden" maxLength="2" size="1" value="N"
							name="hdnPrintedStny" runat="server"> <INPUT id="hdnCharsPerRow" style="HEIGHT: 19px" type="hidden" maxLength="2" size="1" value="85"
							name="hdnCharsPerRow" runat="server"> <INPUT id="hdnLinesPerPage" style="HEIGHT: 19px" type="hidden" maxLength="2" size="1" value="70"
							name="hdnLinesPerPage" runat="server"> <INPUT id="hdnLeftMargin" style="HEIGHT: 19px" type="hidden" maxLength="2" size="1" value="0"
							name="hdnLeftMargin" runat="server"> <INPUT id="hdnTopMargin" style="HEIGHT: 19px" type="hidden" maxLength="2" size="1" value="0"
							name="hdnTopMargin" runat="server"> <INPUT id="hdnBottomMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="0" name="hdnBottomMargin" runat="server"> <INPUT id="hdnRightMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="0" name="hdnRightMargin" runat="server"> <INPUT id="hdnFormFeed" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
							value="Y" name="hdnFormFeed" runat="server"> <INPUT id="DisplayType" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
							name="DisplayType" runat="server" value="VIEW"><INPUT id="ExportType" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
							value="PDF" name="ExportType" runat="server"></TD>
				</TR>
			</TABLE>
		</form>
	</body>
</HTML>
