<%@ Page language="c#" Codebehind="FRM_RPT_BILL_Summary.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.Reports.FRM_RPT_BILL_Summary" %>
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
			document.all("txtFromDate").value="dd/mm/yyyy"; 
			document.all("txtToDate").value="dd/mm/yyyy";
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
				//SetReportConfig(oRetValue);
				//SetReportConfig(oReturnValue);
				//SetReportTypeConfig(oReturnValue);
				
				document.all("ExportType").value= oReturnValue.ExportType;
				document.all("DisplayType").value= oReturnValue.Download;
				
				//document.all("ExportType").value = "EXCEL";
				//alert(document.all("ExportType").value);	
			}
		/*
			var oArg = new Object();		 				
				oArg.colPerLine = 80; 
				oArg.linesPerPage = 70 ;				
				oArg.printedStationary = 'N' ;
				oArg.topMargin  = 2;
				oArg.leftMargin = 2;		
				
				oArg.topMargin = document.all("hdnTopMargin").value 
				oArg.leftMargin = document.all("hdnLeftMargin").value  
				oArg.colPerLine = document.all("hdnCharsPerRow").value 
				oArg.linesPerPage  = document.all("hdnLinesPerPage").value  
				if (document.all("hdnPrintedStny").checked)
					oArg.printedStationary   =  "Y";
				else 
					oArg.printedStationary   =  "N";
												
				oArg.colPerLineMax = 100; 
				oArg.linesPerPageMax = 70 ;				
				///oArg.printedStationaryMax = 'N' ;
				oArg.topMarginMax  = 2;
				oArg.leftMarginMax = 2;			
				
				oArg.colPerLineMin = 85; 
				oArg.linesPerPageMin = 70 ;				
				///oArg.printedStationaryMax = 'N' ;
				oArg.topMarginMin  = 2;
				oArg.leftMarginMin = 2;							
							  								
							  								
							  								
				var oRetValue = window.showModalDialog("../../core/POP_RPT_Config.aspx",oArg,"dialogWidth:400px;dialogHeight:300px");
				if(oRetValue == null)
				{							
					return ;
				}
				else 
				{					
				 	document.all("hdnTopMargin").value = oRetValue.topMargin ;
					document.all("hdnLeftMargin").value = oRetValue.leftMargin;
					document.all("hdnCharsPerRow").value = oRetValue.colPerLine;
					document.all("hdnLinesPerPage").value = oRetValue.linesPerPage;
					document.all("hdnPrintedStny").value = oRetValue.printedStationary;
					return ;
				}
				*/
		}

		</script>
</HEAD>
	<body onload="addhandlers(document.all)">
		<form id="FRM_RPT_BILL_BrwisechrgSummary" method="post" target="RptFrame" runat="server">
			<TR>
				<TD style="HEIGHT: 22px" width="10%"><asp:label id="lblTitle" runat="server" BackColor="Transparent" CssClass="pagetitle" Width="213px">Bill Summary Report</asp:label></TD>
				<TD style="HEIGHT: 22px" width="30%"></TD>
			</TR>
			<TR>
				<TD style="HEIGHT: 22px" width="10%"><asp:label id="lblMessage" runat="server" CssClass="LabelError" Width="131px"></asp:label></TD>
				<TD style="HEIGHT: 22px" width="30%"></TD>
			</TR>
			<TABLE id="Table1" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; WIDTH: 584px; BORDER-BOTTOM: 1px solid; HEIGHT: 141px"
				cellSpacing="0" cellPadding="1" width="584" border="0">
				<TR>
					<TD style="WIDTH: 137px; HEIGHT: 22px" width="137">Date From</TD>
					<TD style="WIDTH: 486px; HEIGHT: 22px" width="486"><INPUT class="inputtext" id="txtFromDate" style="WIDTH: 77px; HEIGHT: 20px" type="text"
							maxLength="10" size="7" value="dd/mm/yyyy" name="txtFromDate" runat="server">
						<font color="red">*</font>&nbsp;To <INPUT class="inputtext" id="txtToDate" style="WIDTH: 76px; HEIGHT: 20px" type="text" maxLength="10"
							size="7" value="dd/mm/yyyy" name="txtToDate" runat="server"> <font color="red">*</font>
						<BUTTON class="InputButton" id="cmdBillPeriodDetails" style="WIDTH: 20px; HEIGHT: 20px"
							onclick="ShowBillDetailsPeriods('REPORT','GN','txtFromDate,txtToDate');" tabIndex="0"
							name="cmdBillPeriodDetails" type="button" value="Save">...</BUTTON> <INPUT id="hdnSessionUserId" type="hidden" size="1" name="Hidden1" runat="server"></TD>
				</TR>
				<tr>
					<TD style="WIDTH: 137px">Sort On</TD>
					<TD style="WIDTH: 486px"><INPUT id="optClientId" type="radio" CHECKED value="optClientId" name="optSortOn" runat="server">Client 
						ID
					</TD>
					<TD style="WIDTH: 513px"><INPUT id="optSETTLEMENT_FEES" type="radio" value="optSETTLEMENT_FEES" name="optSortOn"
							runat="server">Settlement Fees
					</TD>
				</tr>
				<TR>
					<TD style="WIDTH: 137px">Sort As</TD>
					<td style="WIDTH: 486px"><INPUT id="optASC" type="radio" CHECKED value="optASC" name="optSortMode" runat="server">Asc
					</td>
					<TD><INPUT id="optDESC" type="radio" value="optDESC" name="optSortMode" runat="server">Desc
					</TD>
				</TR>
				<tr>
					<TD style="WIDTH: 137px">Top
					</TD>
					<td style="WIDTH: 486px"><INPUT class="inputtext" id="txtRecordCount" style="WIDTH: 77px; HEIGHT: 20px" type="text"
							maxLength="10" CHECKED size="7" name="txtRecordCount" runat="server"> Records
					</td>
				</tr>
				<TR>
					<TD style="WIDTH: 137px" align="right" width="137"></TD>
					<TD style="WIDTH: 571px" align="right" width="571" colSpan="2"><INPUT id="ExportType" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
							value="PDF" name="ExportType" runat="server"> <INPUT id="hdnPrintedStny" style="WIDTH: 22px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="N" name="hdnPrintedStny" runat="server"> <INPUT id="hdnTopMargin" style="WIDTH: 23px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="0" name="hdnTopMargin" runat="server"> <INPUT id="hdnLeftMargin" style="WIDTH: 21px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="0" name="hdnLeftMargin" runat="server"> <INPUT id="hdnLinesPerPage" style="WIDTH: 27px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="70" name="hdnLinesPerPage" runat="server"> <INPUT id="hdnCharsPerRow" style="WIDTH: 25px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="80" name="hdnCharsPerRow" runat="server"> <INPUT id="hdnBottomMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="0" name="hdnBottomMargin" runat="server"> <INPUT id="hdnRightMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="0" name="hdnRightMargin" runat="server"> <INPUT id="hdnFormFeed" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
							value="Y" name="hdnFormFeed" runat="server"><INPUT id="DisplayType" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
							name="DisplayType" runat="server" value="VIEW">
						<asp:checkbox id="chkTextFile" runat="server" Width="68px" Checked="True" Text="Text File"></asp:checkbox>&nbsp;
						<asp:button id="cmdView" accessKey="V" runat="server" CssClass="inputbutton" Width="80px" Text="View Report"
							Height="20px"></asp:button>&nbsp;<INPUT class="inputButton" id="cmdConfig" style="WIDTH: 80px; HEIGHT: 20px" accessKey="F"
							onclick="configOnclick()" type="button" value="Configure" name="cmdConfig"> <INPUT class="InputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="C"
							onclick="cmdClear_onClick()" type="button" value="Clear" name="cmdClear"></TD>
				</TR>
			</TABLE>
		</form>
	</body>
</HTML>
