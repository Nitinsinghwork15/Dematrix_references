<%@ Page language="c#" Codebehind="FRM_RPT_SERVICETAX_DIFF.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.Reports.FRM_RPT_SERVICETAX_DIFF" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>FRM_RPT_SERVICETAX_DIFF</title>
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
		
		function cmdSearchBranchCode_Onclick()
		{
			var retVal; 
			retVal = window.showModalDialog("../NSDL/FrameBranchHelpList.htm"); 
			if (retVal 	!= null) 
			{ 
				document.all("txtBranchCode").value=retVal.BranchCode; 
				document.all("txtName").value=retVal.BranchName; 
			} 
			return;
		}
		
		function ValidateInputs()
		{
		alert();
		return false;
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
		
		function cmdClearOnclick()
		{
			document.all("txtFromDate").value  ="dd/mm/yyyy";
			document.all("txtToDate").value  ="dd/mm/yyyy";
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
			document.all("HideBranch").style.display="None";
			for(var i = 0; i < f.length; i++)
			{
				var e = f[i];      
				if (e.name == "txtFromDate" || e.name == "txtToDate") 
				{   
					e.onkeydown = new Function("date_onkeydown();");
				} 
				if (e.name == "txtUserId") 
				{
					e.onkeypress = new Function ("eventHandler('STRING')");	
				} 
				if (e.name == "txtBranchCode") 
				{
					e.onkeypress = new Function ("eventHandler('NUMBER')");	
				} 

				if (e.name == "txtProcessName") 
				{   
					e.onkeypress = new Function ("eventHandler('FILTER')");	
				} 
			}
			return true;
		}
		function submitMe()
		{
			return true;
		}
		</script>
	</HEAD>
	<body language="javascript" onload="InitializeMenuArea();addhandlers(document.all)">
		<DIV style="Z-INDEX: 1; LEFT: 50px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 5px">
			<form id="FRM_RPT_LOG_PROCESSDETAIL" method="post" runat="server">
				<table style="WIDTH: 373px">
					<TR>
						<TD style="HEIGHT: 20px" colSpan="3"><asp:label id="lblTitle" runat="server" Width="264px" CssClass="pagetitle">Service Tax Difference</asp:label></TD>
					</TR>
					<TR>
						<TD style="HEIGHT: 20px" colSpan="3"><asp:label id="lblMessage" runat="server" Width="131px" CssClass="LabelError"></asp:label><INPUT id="hdnSessionUserId" style="WIDTH: 16px; HEIGHT: 20px" type="hidden" size="1" name="Hidden1"
								runat="server"></TD>
					</TR>
				</table>
				<TABLE style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; BORDER-BOTTOM: 1px solid">
					<TR>
						<TD>Bill Type&nbsp;</TD>
						<TD><SELECT id="cmbBillType" style="WIDTH: 106px" name="cmbBillType" runat="server">
								<OPTION value="GN" selected>General</OPTION>
							</SELECT></TD>
					</TR>
					<TR id="HideBranch">
						<TD>Branch Code</TD>
						<TD><INPUT class="inputText" id="txtBranchCode" style="HEIGHT: 20px" type="text" maxLength="6"
								size="6" name="txtBranchCode" runat="server">&nbsp;<INPUT class="inputbutton" id="cmdSearchBranchCode" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchBranchCode_Onclick();"
								type="button" value="..." name="cmdSearchBranchCode" runat="server">&nbsp;<INPUT class="inputText" id="txtName" style="WIDTH: 282px; HEIGHT: 20px" type="text" maxLength="45"
								size="41" name="txtName" runat="server"></TD>
					</TR>
					<TR>
						<TD>Billing Date&nbsp;From&nbsp;&nbsp;</TD>
						<TD style="HEIGHT: 23px"><INPUT class="inputtext" id="txtFromDate" style="WIDTH: 78px; HEIGHT: 20px" type="text"
								maxLength="10" size="7" value="dd/mm/yyyy" name="Text1" runat="server">&nbsp;<FONT color="red">*</FONT>
							To&nbsp; <INPUT class="InputText" id="txtToDate" style="WIDTH: 78px; HEIGHT: 20px" type="text" maxLength="10"
								size="7" value="dd/mm/yyyy" name="Text2" runat="server">&nbsp;<FONT color="red">*<BUTTON class="InputButton" id="cmdBillPeriodDetails" style="WIDTH: 20px; HEIGHT: 20px"
									onclick="ShowBillDetailsPeriods('NSDL',document.all('cmbBillType').value,'txtFromDate,txtToDate');" tabIndex="5" name="cmdBillPeriodDetails" type="button" value="Save">...</BUTTON></FONT></TD>
					</TR>
					<TR>
						<TD style="HEIGHT: 3px"></TD>
						<TD style="HEIGHT: 3px"></TD>
					</TR>
					<TR>
						<TD align="right" colSpan="2">&nbsp;&nbsp;&nbsp;&nbsp; <INPUT id="hdnLeftMargin" style="WIDTH: 21px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnLeftMargin" runat="server"> <INPUT id="hdnLinesPerPage" style="WIDTH: 29px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="75" name="hdnLinesPerPage" runat="server"> <INPUT id="hdnPrintedStny" style="WIDTH: 24px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="N" name="hdnPrintedStny" runat="server"> <INPUT id="hdnCharsPerRow" style="WIDTH: 27px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="80" name="hdnCharsPerRow" runat="server"> <INPUT id="hdnTopMargin" style="WIDTH: 25px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnTopMargin" runat="server">&nbsp; <INPUT id="hdnBottomMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnBottomMargin" runat="server"> <INPUT id="hdnRightMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnRightMargin" runat="server"> <INPUT id="hdnFormFeed" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="Y" name="hdnFormFeed" runat="server"><INPUT id="DisplayType" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								name="DisplayType" runat="server" value="VIEW">
							<asp:checkbox id="chkTextFile" runat="server" Width="68px" Checked="True" Text="Text File"></asp:checkbox>&nbsp;
							<INPUT class="inputbutton" id="cmdView" style="WIDTH: 80px; HEIGHT: 20px" accessKey="v"
								onclick="return false;" type="submit" value="View Report" name="cmdView" runat="server">
							<INPUT id="ExportType" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="PDF" name="ExportType" runat="server"><INPUT class="inputButton" id="cmdConfig" style="WIDTH: 80px; HEIGHT: 20px" accessKey="f"
								onclick="configOnclick()" type="button" value="Configure" name="cmdConfig"><INPUT class="inputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="C"
								onclick="cmdClearOnclick()" type="button" value="Clear" name="cmdClear"></TD>
					</TR>
				</TABLE>
			</form>
		</DIV>
	</body>
</HTML>
