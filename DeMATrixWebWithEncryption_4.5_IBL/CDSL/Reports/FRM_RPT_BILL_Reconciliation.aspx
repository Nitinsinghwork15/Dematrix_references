<%@ Page language="c#" Codebehind="FRM_RPT_BILL_Reconciliation.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.Reports.FRM_RPT_BILL_Reconciliation" %>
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
		
		function cmdClear_onClick()
		{
			document.all("txtFromDate").value = "dd/mm/yyyy"
			document.all("txtToDate").value = "dd/mm/yyyy"
			document.all("txtFromClientID").value = "";
			document.all("txtToClientID").value = "";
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
				document.all("txtFromClientId").value=retVal.ClientId.substring(8,16);
			else if (retVal != null && Dest == "TO")
				document.all("txtToClientId").value=retVal.ClientId.substring(8,16);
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

				var sFClient;
				var sTClient;
				sFClient=document.getElementById("txtFromClientId").value;
				sTClient=document.getElementById("txtToClientId").value;
				if(sFClient.length==0)
				{
					alert("Error, Invalid Client Range");
					return false;
				}
				if(sTClient.length==0)
				{
					alert("Error, Invalid Client Range");
					return false;
				}
				if((sTClient * 1) < (sFClient * 1))
				{
					alert("Error, From Client is greater than To Client.");
					return false;
				}
	/*			if((sTClient * 1) - (sFClient * 1) > 90000)
				{
					alert("Error, Client Id range should not exceed 90,000 clients");
					return false;
				}
	*/			
				var sYear = new String()
				var sFromDate = document.all("txtFromDate").value;
				var sToDate = document.all("txtToDate").value;
				
				retVal = isDate(sFromDate,"dd/MM/yyyy") 
						&& isDate(sToDate,"dd/MM/yyyy") ;
						
				
				if(!retVal) 
				{
					alert("Enter valid date range")
					return false;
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
		<form id="FRM_RPT_BILL_BillReconcile" method="post" target="RptFrame" runat="server">
			<TABLE id="Table2" cellSpacing="0" cellPadding="0" width="100%" border="0">
				<TR>
					<TD><asp:label id="lblTitle" runat="server" BackColor="Transparent" CssClass="pagetitle">Bill Reconcilation Report</asp:label></TD>
				</TR>
				<TR>
					<TD><asp:label id="lblMessage" runat="server" CssClass="LabelError"></asp:label></TD>
				</TR>
			</TABLE>
			<TABLE id="Table3" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; WIDTH: 456px; BORDER-BOTTOM: 1px solid; HEIGHT: 112px"
				cellSpacing="0" cellPadding="1" width="456" border="0">
				<TR>
					<TD>Client From</TD>
					<TD><INPUT class="InputText" id="txtFromClientDPID" style="WIDTH: 64px; HEIGHT: 20px" tabIndex="-1"
							readOnly maxLength="8" onchange="txtClientId_onChange()" size="5" name="txtFromClientDPID"
							runat="server" Height="20px">&nbsp;&nbsp; <INPUT class="inputtext" id="txtFromClientId" style="WIDTH: 64px; HEIGHT: 20px" type="text"
							maxLength="8" onchange="addZerosToLeft(this);CopyTo(this.value,'txtToClientId')" runat="server">&nbsp;<INPUT class="InputButton" id="cmdFromSearchClient" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchClient_OnClick('FROM');"
							type="button" value="..." name="Button2">
						<DIV style="DISPLAY: inline; WIDTH: 3px; COLOR: red; HEIGHT: 15px" ms_positioning="FlowLayout">*</DIV>
					</TD>
					<TD>To&nbsp;</TD>
					<TD><INPUT class="InputText" id="txtToClientDPID" style="WIDTH: 64px; HEIGHT: 20px" tabIndex="-1"
							readOnly maxLength="8" onchange="txtClientId_onChange()" size="5" name="txtToClientDPID"
							runat="server" Height="20px">&nbsp; <INPUT class="inputtext" id="txtToClientId" style="WIDTH: 64px; HEIGHT: 20px" type="text"
							maxLength="8" name="Text1" runat="server">&nbsp;<INPUT class="InputButton" id="cmdToSearchClient" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchClient_OnClick('TO');"
							type="button" value="..." name="cmdToSearchClient">
						<DIV style="DISPLAY: inline; WIDTH: 3px; COLOR: red; HEIGHT: 15px" ms_positioning="FlowLayout">*</DIV>
						&nbsp;</TD>
				</TR>
				<TR>
					<TD>Date From</TD>
					<TD><INPUT class="inputtext" id="txtFromDate" style="WIDTH: 80px; HEIGHT: 20px" type="text"
							maxLength="10" value="dd/mm/yyyy" name="txtFromDate" runat="server">
						<DIV style="DISPLAY: inline; WIDTH: 3px; COLOR: red; HEIGHT: 15px" ms_positioning="FlowLayout">*</DIV>
					</TD>
					<TD>To</TD>
					<TD><INPUT class="inputtext" id="txtToDate" style="WIDTH: 80px; HEIGHT: 20px" type="text" maxLength="10"
							value="dd/mm/yyyy" name="txtToDate" runat="server">
						<DIV style="DISPLAY: inline; WIDTH: 3px; COLOR: red; HEIGHT: 15px" ms_positioning="FlowLayout">*</DIV>
						<BUTTON class="InputButton" id="cmdBillPeriodDetails" style="WIDTH: 20px; HEIGHT: 20px"
							onclick="ShowBillDetailsPeriods('REPORT','GN','txtFromDate,txtToDate');" tabIndex="0"
							name="cmdBillPeriodDetails" type="button" value="Save">...</BUTTON>
					</TD>
				</TR>
				<TR>
					<TD align="right" colSpan="4"><INPUT id="hdnFormFeed" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
							value="Y" name="hdnFormFeed" runat="server"> <INPUT id="hdnRightMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="0" name="hdnRightMargin" runat="server"> <INPUT id="hdnBottomMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="0" name="hdnBottomMargin" runat="server"> <INPUT id="hdnPrintedStny" style="WIDTH: 22px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="N" name="hdnPrintedStny" runat="server"> <INPUT id="hdnCharsPerRow" style="WIDTH: 25px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="85" name="hdnCharsPerRow" runat="server"> <INPUT id="hdnLinesPerPage" style="WIDTH: 27px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="70" name="hdnLinesPerPage" runat="server"> <INPUT id="hdnLeftMargin" style="WIDTH: 21px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="0" name="hdnLeftMargin" runat="server"> <INPUT id="hdnTopMargin" style="WIDTH: 23px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="0" name="hdnTopMargin" runat="server"> <INPUT id="hdnSessionUserId" style="WIDTH: 9px; HEIGHT: 19px" type="hidden" size="1" name="Hidden1"
							runat="server"><INPUT id="ExportType" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
							value="PDF" name="ExportType" runat="server"><INPUT id="DisplayType" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
							value="VIEW" name="DisplayType" runat="server">
						<asp:checkbox id="chkTextFile" runat="server" Checked="True" Text="Text File" Width="75px"></asp:checkbox><asp:button id="cmdView" accessKey="V" runat="server" CssClass="inputbutton" Height="20px" Text="View Report"
							Width="80px"></asp:button><INPUT class="inputButton" id="cmdConfig" style="WIDTH: 80px; HEIGHT: 20px" accessKey="F"
							onclick="configOnclick()" type="button" value="Configure" name="cmdConfig"> <INPUT class="InputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="C"
							onclick="cmdClear_onClick()" type="button" value="Clear"></TD>
				</TR>
			</TABLE>
		</form>
	</body>
</HTML>
