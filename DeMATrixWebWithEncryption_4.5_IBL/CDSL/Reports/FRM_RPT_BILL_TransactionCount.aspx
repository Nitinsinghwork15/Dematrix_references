<%@ Page language="c#" Codebehind="FRM_RPT_BILL_TransactionCount.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.Reports.FRM_RPT_BILL_TransactionCount" %>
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
		<SCRIPT language="Javascript" src="../../cdsl/scripts/util.js"></SCRIPT>
		<script language="javascript">
		function cmdSearchClient_OnClick(Dest)
		{ 
			var retVal; 
			retVal = window.showModalDialog("../FrameBOClientHelpList.htm"); 
			if (retVal != null && Dest == "FROM")
				document.all("txtFromClientId").value=retVal.ClientId.substring(8,16);
			else if (retVal != null && Dest == "TO")
				document.all("txtToClientId").value=retVal.ClientId.substring(8,16);
			return;
		}
		
		function cmdClearOnclick()
		{
			document.all("txtFromClientId").value="";
			document.all("txtToClientId").value="";
			document.all("txtFromDate").value="dd/mm/yyyy";
			document.all("txtToDate").value="dd/mm/yyyy";
			document.all("OptBillable").checked=true;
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
		<form id="FRM_RPT_BILL_BrwisechrgSummary" target="RptFrame" method="post" runat="server">
			<table>
				<TR>
					<TD width="20%" colSpan="3">
						<asp:label id="lblTitle" runat="server" CssClass="pagetitle" Width="356px">Clientwise Transaction Count Report</asp:label>
						<asp:label id="lblMessage" runat="server" CssClass="LabelError"></asp:label></TD>
				</TR>
			</table>
			<TABLE id="Table1" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; Z-INDEX: 101; LEFT: 8px; BORDER-LEFT: 1px solid; WIDTH: 496px; BORDER-BOTTOM: 1px solid; HEIGHT: 112px"
				cellSpacing="1" cellPadding="0" border="0" width="496">
				<TR>
					<TD style="WIDTH: 109px">&nbsp;From Client</TD>
					<TD colSpan="2"><INPUT class="InputText" id="txtFromClientDPID" style="WIDTH: 60px; HEIGHT: 20px" tabIndex="-1"
							readOnly maxLength="8" size="4" name="txtFromClientDPID" runat="server" Height="20px">&nbsp;
						<INPUT class="InputText" id="txtFromClientId" onchange="addZerosToLeft(this);CopyTo(this.value,'txtToClientId');"
							style="WIDTH: 60px; HEIGHT: 20px" tabIndex="0" maxLength="8" size="4" name="txtFromClientDPID"
							runat="server" Height="20px">&nbsp;<INPUT class="InputButton" id="cmdFromSearchClient" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchClient_OnClick('FROM');"
							type="button" value="..." name="Button2">&nbsp; To <INPUT class="InputText" id="txtToClientDPID" style="WIDTH: 62px; HEIGHT: 20px" tabIndex="-1"
							readOnly maxLength="8" size="5" name="txtToClientDPID" runat="server" Height="20px">
						<INPUT class="InputText" id="txtToClientId" style="WIDTH: 60px; HEIGHT: 20px" tabIndex="0"
							maxLength="8" onchange="addZerosToLeft(this)" size="4" name="txtFromClientDPID" runat="server"
							Height="20px">&nbsp;<INPUT class="InputButton" id="cmdToSearchClient" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchClient_OnClick('TO');"
							type="button" value="..." name="cmdToSearchClient"></TD>
				</TR>
				<TR>
					<TD style="WIDTH: 109px">&nbsp;Date From&nbsp;</TD>
					<TD colSpan="2">
						<INPUT class="inputtext" id="txtFromDate" style="WIDTH: 77px; HEIGHT: 20px" type="text"
							maxLength="10" size="7" value="dd/mm/yyyy" name="txtFromDate" runat="server">&nbsp;&nbsp;<FONT color="red">*</FONT>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 
						To <INPUT class="inputtext" id="txtToDate" style="WIDTH: 77px; HEIGHT: 20px" type="text" maxLength="10"
							size="7" value="dd/mm/yyyy" name="txtToDate" runat="server">&nbsp;<FONT color="red">*<BUTTON class="InputButton" id="cmdBillPeriodDetails" style="WIDTH: 20px; HEIGHT: 20px"
								onclick="ShowBillDetailsPeriods('REPORT','GN','txtFromDate,txtToDate');" tabIndex="0" name="cmdBillPeriodDetails" type="button" value="Save">...</BUTTON></FONT></TD>
				</TR>
				<TR>
					<TD style="WIDTH: 109px">&nbsp;Transaction Type</TD>
					<TD colSpan="2">
						<INPUT id="OptAll" type="radio" value=" " name="OptTranType" runat="server">All&nbsp;
						<INPUT id="OptBillable" type="radio" value="Y" name="OptTranType" runat="server" CHECKED>Billable
						<INPUT id="OptNonBillable" type="radio" value="N" name="OptTranType" runat="server">Non 
						Billable&nbsp;&nbsp;&nbsp;</TD>
				</TR>
				<TR>
					<TD align="right" colSpan="3">
						<INPUT id="hdnPrintedStny" style="HEIGHT: 19px" type="hidden" maxLength="2" size="1" value="N"
							name="hdnPrintedStny" runat="server"> <INPUT id="hdnCharsPerRow" style="HEIGHT: 19px" type="hidden" maxLength="2" size="1" value="85"
							name="hdnCharsPerRow" runat="server"> <INPUT id="hdnLinesPerPage" style="HEIGHT: 19px" type="hidden" maxLength="2" size="1" value="70"
							name="hdnLinesPerPage" runat="server"> <INPUT id="hdnLeftMargin" style="HEIGHT: 19px" type="hidden" maxLength="2" size="1" value="0"
							name="hdnLeftMargin" runat="server"> <INPUT id="hdnTopMargin" style="HEIGHT: 19px" type="hidden" maxLength="2" size="1" value="0"
							name="hdnTopMargin" runat="server"> <INPUT id="hdnSessionUserId" type="hidden" size="1" name="Hidden1" runat="server">
						<INPUT id="hdnBottomMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="0" name="hdnBottomMargin" runat="server"> <INPUT id="hdnRightMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="0" name="hdnRightMargin" runat="server"> <INPUT id="ExportType" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
							value="PDF" name="ExportType" runat="server"> <INPUT id="DisplayType" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
							name="DisplayType" runat="server" value="VIEW"><INPUT id="hdnFormFeed" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
							value="Y" name="hdnFormFeed" runat="server">
						<asp:checkbox id="chkTextFile" runat="server" Checked="True" Enabled="False" Text="Text File"></asp:checkbox>
						<asp:button id="cmdView" accessKey="V" runat="server" Width="80px" CssClass="inputbutton" Height="20px"
							Text="View Report"></asp:button>
						<INPUT class="inputButton" id="cmdConfig" style="WIDTH: 80px; HEIGHT: 20px" accessKey="F"
							onclick="configOnclick()" type="button" value="Configure" name="cmdConfig"> <INPUT class="InputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="C"
							onclick="cmdClearOnclick()" type="button" value="Clear" name="cmdClear"></TD>
				</TR>
			</TABLE>
			<P>&nbsp;</P>
			<P>&nbsp;</P>
		</form>
	</body>
</HTML>
