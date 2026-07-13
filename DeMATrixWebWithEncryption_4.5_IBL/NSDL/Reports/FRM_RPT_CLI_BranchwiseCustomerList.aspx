<%@ Page language="c#" Codebehind="FRM_RPT_CLI_BranchwiseCustomerList.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.Reports.FRM_RPT_CLI_BranchwiseCustomerList" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>RPT_CLI_AccountDetails</title>
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="../css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="../css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../../core/scripts/maskcontrols.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../../core/scripts/util.js"></SCRIPT>
		<!--<SCRIPT language="Javascript" src="../../nsdl/scripts/util.js"></SCRIPT>-->
		<script language="javascript">
		function cmdClearOnclick()
		{
			document.all("txtBranch").value = "";
			document.all("txtFromDate").value  =  "dd/mm/yyyy";
			document.all("txtToDate").value = "dd/mm/yyyy";					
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
				
				oArg.colPerLineMin = 90; 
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
				else if (e.name == "txtBranch")
				{
					e.onkeypress = new Function ("eventHandler('NUMBER')");	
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
				
				var sFromDate = document.all("txtFromDate").value;
				var sToDate = document.all("txtToDate").value;
				
				retVal = isDate(sFromDate,"dd/MM/yyyy") 
					&& isDate(sToDate,"dd/MM/yyyy");
	
				if((sFromDate == "dd/mm/yyyy") && (sToDate ="dd/mm/yyyy"))
				{
					return true;
				}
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
	<body onload="addhandlers(document.all);" ms_positioning="GridLayout">
		<form id="RPT_CLI_AccountDetails" method="post" target="framex" runat="server">
			<table>
				<tr>
					<td>
						<asp:Label id="lblTitle" runat="server" Width="279px" CssClass="pagetitle" BackColor="Transparent">Branchwise Customer Details Report</asp:Label></td>
				</tr>
				<tr>
					<td>
						<asp:Label id="lblMessage" runat="server" Width="131px" CssClass="LabelError"></asp:Label></td>
				</tr>
			</table>
			<table style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; BORDER-BOTTOM: 1px solid"
				cellPadding="1">
				<TR>
					<TD>Branch</TD>
					<TD>
						<asp:textbox id="txtBranch" tabIndex="1" runat="server" CssClass="inputtext" Width="49px" MaxLength="6"
							Height="20px"></asp:textbox>
						<INPUT class="inputbutton" style="WIDTH: 20px; HEIGHT: 20px" accessKey="cmdSearchBranch"
							onclick="cmdSearchBranch_onclick();" type="button" value="..."></TD>
				</TR>
				<tr>
					<td>Date</td>
					<td>
						<INPUT class="inputtext" id="txtFromDate" style="WIDTH: 75px; HEIGHT: 20px" type="text"
							maxLength="10" value="dd/mm/yyyy" name="Text1" runat="server">&nbsp; To 
						&nbsp; <INPUT class="inputtext" id="txtToDate" style="WIDTH: 75px; HEIGHT: 20px" type="text" maxLength="10"
							value="dd/mm/yyyy" name="Text2" runat="server"></td>
				</tr>
				<TR>
					<TD colSpan="2">
						<INPUT id="hdnLeftMargin" style="WIDTH: 14px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="0" name="hdnLeftMargin" runat="server"> <INPUT id="hdnLinesPerPage" style="WIDTH: 18px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="75" name="hdnLinesPerPage" runat="server"> <INPUT id="hdnPrintedStny" style="WIDTH: 14px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="N" name="hdnPrintedStny" runat="server"> <INPUT id="hdnCharsPerRow" style="WIDTH: 19px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="85" name="hdnCharsPerRow" runat="server"> <INPUT id="hdnTopMargin" style="WIDTH: 12px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="0" name="hdnTopMargin" runat="server"> <INPUT id="hdnBottomMargin" style="WIDTH: 14px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="0" name="hdnBottomMargin" runat="server"> <INPUT id="hdnRightMargin" style="WIDTH: 12px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="0" name="hdnRightMargin" runat="server"> <INPUT id="hdnFormFeed" style="WIDTH: 14px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
							value="Y" name="hdnFormFeed" runat="server" DESIGNTIMEDRAGDROP="98"> <INPUT id="DisplayType" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
							name="DisplayType" runat="server" value="VIEW"> <INPUT id="ExportType" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
							value="PDF" name="ExportType" runat="server">
						<asp:CheckBox id="chkTextFile" runat="server" Width="68px" Text="Text File" Checked="True"></asp:CheckBox>&nbsp;
						<asp:button id="cmdView" accessKey="v" runat="server" CssClass="inputbutton" Width="80px" Height="20px"
							Text="View Report"></asp:button>
						<INPUT class="inputButton" id="cmdConfig" style="WIDTH: 80px; HEIGHT: 20px" accessKey="f"
							onclick="configOnclick()" type="button" value="Configure" name="cmdConfig"> <INPUT class="inputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="C"
							onclick="cmdClearOnclick()" type="button" value="Clear" name="cmdClear"></TD>
				</TR>
			</table>
		</form>
		<iframe name="framex" style="DISPLAY:none; Z-INDEX:101; LEFT:11px; WIDTH:300px; POSITION:absolute; TOP:152px; HEIGHT:23px">
		</iframe>
	</body>
</HTML>
