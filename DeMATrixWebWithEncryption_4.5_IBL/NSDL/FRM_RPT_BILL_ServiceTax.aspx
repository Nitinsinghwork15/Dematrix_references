<%@ Page language="c#" Codebehind="FRM_RPT_BILL_ServiceTax.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.FRM_RPT_BILL_ServiceTax" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>FRM_RPT_BILL_BrwisechrgSummary</title>
		<meta name="GENERATOR" Content="Microsoft Visual Studio 7.0">
		<meta name="CODE_LANGUAGE" Content="C#">
		<meta name="vs_defaultClientScript" content="JavaScript">
		<meta name="vs_targetSchema" content="http://schemas.microsoft.com/intellisense/ie5">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../nsdl/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<script language="javascript">
		function cmdClear_onClick()
		{
			document.all("txtFromDate").value="dd/mm/yyyy"; 
			document.all("txtToDate").value="dd/mm/yyyy";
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
							  								
				var oRetValue = window.showModalDialog("../core/POP_RPT_Config.aspx",oArg,"dialogWidth:400px;dialogHeight:300px");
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
		var oArg = new Object();
		oArg.IsFranchisee ="Y"
		var retVal = window.showModalDialog("./FrameBranchHelpList.htm",oArg);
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
	<body onload="InitializeMenuArea();addhandlers(document.all)">
		<DIV style="BORDER-TOP-WIDTH: 1px; BORDER-LEFT-WIDTH: 1px; BORDER-LEFT-COLOR: white; LEFT: 50px; VISIBILITY: visible; BORDER-BOTTOM-WIDTH: 1px; BORDER-BOTTOM-COLOR: white; WIDTH: 95%; BORDER-TOP-COLOR: white; POSITION: absolute; TOP: 5px; BORDER-RIGHT-WIDTH: 1px; BORDER-RIGHT-COLOR: white">
			<form id="FRM_RPT_BILL_ServiceTax" method="post" runat="server">
				<table>
					<TR>
						<TD>
							<asp:Label id="lblTitle" runat="server" Width="213px" CssClass="pagetitle" BackColor="Transparent">Service Tax Report</asp:Label>
						</TD>
					</TR>
					<TR>
						<TD>
							<asp:Label id="lblMessage" runat="server" Width="131px" CssClass="LabelError"></asp:Label></TD>
					</TR>
				</table>
				<TABLE id="Table1" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; Z-INDEX: 101; LEFT: 8px; BORDER-LEFT: 1px solid; BORDER-BOTTOM: 1px solid"
					cellSpacing="0" cellPadding="1" width="60%" border="0">
					<TR>
						<TD style="HEIGHT: 21px"></TD>
						<TD style="HEIGHT: 21px" colSpan="3"><input type="radio" id="rdoSummary" name="RadioSel" runat="server" checked>
							Summary Report&nbsp;<input type="radio" id="rdoDetails" name="RadioSel" runat="server">
							Detail Report
						</TD>
					</TR>
					<TR>
						<TD>
							<asp:Label id="Label1" runat="server">Branch</asp:Label></TD>
						<TD colSpan="3">
							<asp:textbox id="txtBranch" tabIndex="1" runat="server" CssClass="inputtext" Width="52px" Height="20px"
								MaxLength="6"></asp:textbox>&nbsp; <INPUT class="inputbutton" id="cmdSearchBranch" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchBranch_onclick();"
								type="button" value="..." name="cmdSearchBranch"></TD>
					</TR>
					<tr>
						<TD>
							Date From</TD>
						<TD colSpan="3">
							<INPUT class="inputtext" id="txtFromDate" style="WIDTH: 77px; HEIGHT: 20px" type="text"
								maxLength="10" size="7" value="dd/mm/yyyy" name="txtFromDate" runat="server">
							<FONT color="red">*</FONT>&nbsp;&nbsp;To <INPUT class="inputtext" id="txtToDate" style="WIDTH: 77px; HEIGHT: 20px" type="text" maxLength="10"
								size="7" value="dd/mm/yyyy" name="txtToDate" runat="server">&nbsp;<FONT color="red">*<BUTTON class="InputButton" id="cmdBillPeriodDetails" style="WIDTH: 20px; HEIGHT: 20px"
									onclick="ShowBillDetailsPeriods('NSDL','GN','txtFromDate,txtToDate');" tabIndex="5" name="cmdBillPeriodDetails" type="button" value="Save">...</BUTTON></FONT>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</TD>
					</tr>
					<TR>
						<TD colSpan="5" align="right">
							<INPUT id="hdnPrintedStny" style="WIDTH: 22px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="N" name="hdnPrintedStny" runat="server"> <INPUT id="hdnTopMargin" style="WIDTH: 23px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnTopMargin" runat="server"> <INPUT id="hdnLeftMargin" style="WIDTH: 21px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnLeftMargin" runat="server"> <INPUT id="hdnLinesPerPage" style="WIDTH: 27px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="70" name="hdnLinesPerPage" runat="server"> <INPUT id="hdnCharsPerRow" style="WIDTH: 25px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="80" name="hdnCharsPerRow" runat="server"> <INPUT id="hdnBottomMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnBottomMargin" runat="server"> <INPUT id="hdnRightMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnRightMargin" runat="server"><INPUT id="ExportType" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="PDF" name="ExportType" runat="server"> <INPUT id="hdnFormFeed" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="Y" name="hdnFormFeed" runat="server">&nbsp;<asp:CheckBox id="chkTextFile" runat="server" Width="68px" Text="Text File" Checked="True"></asp:CheckBox>
							<asp:button id="cmdView" runat="server" CssClass="inputbutton" Text="View Report" Height="20px"
								Width="80px" accessKey="V"></asp:button>
							<INPUT class="inputButton" id="cmdConfig" style="WIDTH: 80px; HEIGHT: 20px" accessKey="F"
								onclick="configOnclick()" type="button" value="Configure" name="cmdConfig"> <INPUT class="InputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="C"
								onclick="cmdClear_onClick()" type="button" value="Clear" name="cmdClear"> <INPUT id="hdnSessionUserId" type="hidden" size="1" name="Hidden1" runat="server">
							<INPUT id="DisplayType" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								name="DisplayType" runat="server" value="VIEW"></TD>
					</TR>
				</TABLE>
			</form>
		</DIV>
	</body>
</HTML>
