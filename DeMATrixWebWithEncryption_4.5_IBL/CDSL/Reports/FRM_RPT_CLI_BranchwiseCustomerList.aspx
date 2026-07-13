<%@ Page language="c#" Codebehind="FRM_RPT_CLI_BranchwiseCustomerList.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.Reports.FRM_RPT_CLI_BranchwiseCustomerList" %>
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
		<SCRIPT language="Javascript" src="../../nsdl/scripts/util.js"></SCRIPT>
		<script language="javascript">
		function cmdClear_onclick()
		{	
			document.all("txtBranch").value = "";
			document.all("txtFromDate").value = "dd/mm/yyyy";
			document.all("txtToDate").value = "dd/mm/yyyy";
			return ;
		}


		function configOnclick() 
		{
				var oArg = new Object();
			var oArgType= new Object();	
			if(document.all("chkTextFile").checked)
			{	 		
			// default values  								
				oArg.topMargin   = document.all("hdnTopMargin").value ;
				oArg.leftMargin  = document.all("hdnLeftMargin").value  ;
				oArg.colPerLine  = document.all("hdnCharsPerRow").value ;
				oArg.linesPerPage= document.all("hdnLinesPerPage").value  ;																												
				oArg.bottomMargin = document.all("hdnBottomMargin").value ;				
				oArg.RightMargin = document.all("hdnRightMargin").value ;
				oArg.formFeed = document.all("hdnFormFeed").value  ;								
				oArg.printedStationary = document.all("hdnPrintedStny").value ;						

			  //max value 
				oArg.colPerLineMax = 90; 
				oArg.linesPerPageMax = 75;				
				oArg.topMarginMax  = 15;			
				
				oArg.leftMarginMax = 15;													
				oArg.bottomMarginMax = 11 ;
				oArg.RightMarginMax = 15;
			
			 //min value 
				oArg.colPerLineMin = 80; 
				oArg.linesPerPageMin = 75;				
				oArg.topMarginMin  = 0;					 
			     //new 
				oArg.leftMarginMin = 0;													
				oArg.bottomMarginMin= 0 ;
				oArg.RightMarginMin = 0;	
							
				var oRetValue = window.showModalDialog("../../core/POP_RPT_Config.aspx",oArg,"dialogWidth:400px;dialogHeight:300px");		  								
				SetReportConfig(oRetValue);	
				document.all("DisplayType").value=oRetValue.DisplayType ;	
			}
			else
			{
				oArgType.ExportType=document.all("ExportType").value;
				var oReturnValue= window.showModalDialog("../../nsdl/RPT_ExportType.aspx",oArgType,"dialogWidth:400px;dialogHeight:300px");
				SetReportConfig(oRetValue);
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
			
		function body_onload()
		{
			var businessDate = window.parent.parent.frames("Header").document.all('lblcdslBusinessDate').innerText;
			if(document.all("txtFromDate").value == "dd/mm/yyyy")
			{
				document.all("txtFromDate").value =  businessDate;
				document.all("txtToDate").value= businessDate;
			}
		}
			
		</script>
</HEAD>
	<body onload="addhandlers(document.all);body_onload()" ms_positioning="GridLayout">
		<form id="RPT_CLI_AccountDetails" method="post" runat="server">
			<table>
				<TR>
					<TD><asp:label id="lblTitle" runat="server" CssClass="pagetitle" Width="264px">Branchwise Customer Details Report</asp:label></TD>
				</TR>
				<TR>
					<TD><asp:label id="lblMessage" runat="server" CssClass="LabelError" Width="208px"></asp:label></TD>
				</TR>
			</table>
			<TABLE id="Table1" border="0" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; BORDER-BOTTOM: 1px solid"
				width="50%">
				<TR>
					<TD>Branch&nbsp;&nbsp;</TD>
					<TD>
						<asp:textbox id="txtBranch" tabIndex="1" runat="server" CssClass="inputtext" Height="20px" MaxLength="6"
							Width="75px"></asp:textbox>&nbsp; <INPUT class="inputbutton" style="WIDTH: 20px; HEIGHT: 20px" accessKey="cmdSearchBranch"
							onclick="cmdSearchBranch_onclick();" type="button" value="..."></TD>
				</TR>
				<TR>
					<TD>Date</TD>
					<TD>
						<INPUT class="inputtext" id="txtFromDate" style="WIDTH: 75px; HEIGHT: 20px" type="text"
							maxLength="10" value="dd/mm/yyyy" name="Text1" runat="server">&nbsp; To <INPUT class="inputtext" id="txtToDate" style="WIDTH: 75px; HEIGHT: 20px" type="text" maxLength="10"
							value="dd/mm/yyyy" name="Text2" runat="server"></TD>
				</TR>
				<TR>
					<TD align="right" colSpan="2"><INPUT id="ExportType" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
							value="PDF" name="ExportType" runat="server"> 
							<INPUT id="DisplayType" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
							value="VIEW" name="DisplayType" runat="server">
							
							<INPUT id="hdnLinesPerPage" style="WIDTH: 19px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="70" name="hdnLinesPerPage" runat="server"> <INPUT id="hdnLeftMargin" style="WIDTH: 22px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="2" name="hdnLeftMargin" runat="server"> <INPUT id="hdnCharsPerRow" style="WIDTH: 22px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="80" name="hdnCharsPerRow" runat="server"> <INPUT id="hdnTopMargin" style="WIDTH: 17px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="2" name="hdnTopMargin" runat="server"> <INPUT id="hdnPrintedStny" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="Y" name="hdnPrintedStny" runat="server"> <INPUT id="hdnFormFeed" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
							value="Y" name="hdnFormFeed" runat="server"> <INPUT id="hdnRightMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="0" name="hdnRightMargin" runat="server"> <INPUT id="hdnBottomMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="0" name="hdnBottomMargin" runat="server">
						<asp:checkbox id="chkTextFile" runat="server" Width="68px" Text="Text File" Checked="True"></asp:checkbox>
						<asp:button id="cmdView" accessKey="V" runat="server" Width="80px" CssClass="inputbutton" Height="20px"
							Text="View Report"></asp:button>
						<INPUT class="inputButton" id="cmdConfig" style="WIDTH: 80px; HEIGHT: 20px" accessKey="F"
							onclick="configOnclick()" type="button" value="Configure" name="cmdConfig"> <INPUT class="inputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="C"
							onclick="cmdClear_onclick()" type="button" value="Clear" name="cmdClear"></TD>
				</TR>
			</TABLE>
		</form>
	</body>
</HTML>
