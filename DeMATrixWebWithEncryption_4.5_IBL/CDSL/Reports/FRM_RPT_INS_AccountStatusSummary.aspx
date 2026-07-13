<%@ Page language="c#" Codebehind="FRM_RPT_INS_AccountStatusSummary.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.Reports.FRM_RPT_INS_AccountStatusSummary" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
  <HEAD>
		<title>FRM_RPT_INS_AccountStatusSummary</title>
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
				/*oArg.colPerLine = 80; 
				oArg.linesPerPage = 70 ;				
				oArg.printedStationary = 'N' ;
				oArg.topMargin  = 2;
				oArg.leftMargin = 2;		
				*/				
				oArg.topMargin = document.all("hdnTopMargin").value 
				oArg.leftMargin = document.all("hdnLeftMargin").value  
				oArg.colPerLine = document.all("hdnCharsPerRow").value 
				oArg.linesPerPage  = document.all("hdnLinesPerPage").value  
				if (document.all("hdnPrintedStny").checked)
					oArg.printedStationary   =  "Y";
				else 
					oArg.printedStationary   =  "N";												
				
				
				oArg.colPerLineMax = 90; 
				oArg.linesPerPageMax = 70 ;				
				oArg.topMarginMax  = 10;					 
				oArg.leftMarginMax = 10;				
							  								
				var oRetValue = window.showModalDialog("../../core/POP_RPT_Config.aspx",oArg,"dialogWidth:400px;dialogHeight:300px");
				document.all("DisplayType").value= oRetValue.DisplayType;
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
		}

		function cmdSearchBranch_onclick()
		{
			var oArg = null;
			var retVal = window.showModalDialog("../FrameBranchHelpList.htm",oArg);			
			if (retVal != null)
				{				
					document.all("txtBranch").value =retVal.BranchCode;
					document.all("txtBranchName").value =retVal.BranchName;
				}
		}
        
 		function submitMe()
			{
			 
				var retVal = false;
				var sFromDate = document.all("txtFromDate").value;
				var sToDate = document.all("txtToDate").value;

				if(sFromDate == "dd/mm/yyyy") 
				{
					//alert("Enter From Date")
					retVal=false;
				}
				if(sFromDate == "dd/mm/yyyy") 
				{
					//alert("Enter To Date")
					retVal=false;
				}
				
				retVal = isDate(sFromDate,"dd/MM/yyyy") 
					&& isDate(sToDate,"dd/MM/yyyy");
					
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
	<body onload="body_onload()">
		<form id="Form1" method="post" runat="server">
			<table>
				<TR>
					<TD colSpan="3"><asp:label id="lblTitle" runat="server" CssClass="pagetitle" Width="264px">Account Status Summary Report</asp:label><INPUT id="hdnSessionUserId" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="hdnSessionUserId"
							runat="server"></TD>
				</TR>
				<TR>
					<TD colSpan="3">&nbsp;
						<asp:label id="lblMessage" runat="server" CssClass="LabelError" Width="131px"></asp:label></TD>
				</TR>
			</table>
			<TABLE id="Table1" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; Z-INDEX: 101; LEFT: 8px; BORDER-LEFT: 1px solid; BORDER-BOTTOM: 1px solid"
				cellSpacing="1" cellPadding="1" width="60%" border="0">
				<TR>
					<TD style="HEIGHT: 21px"></TD>
					<TD style="HEIGHT: 21px" colSpan="2"><input type="radio" id="optSummary" name="ReportType" runat="server">Summary&nbsp;&nbsp;&nbsp;
						<input type="radio" id="optDetail" name="ReportType" runat="server" CHECKED>Detail 
						Report&nbsp; <INPUT id=optBeneficiary type=radio value=optBeneficiary name=ReportType runat="server">&nbsp;Beneficiary Account Subtype-wise Summary
					</TD>
				</TR>
				<TR>
					<TD>
						<P>&nbsp;Branch</P>
					</TD>
					<TD colSpan="2"><INPUT class="inputtext" id="txtBranch" style="WIDTH: 54px; HEIGHT: 20px" type="text" maxLength="6"
							onchange="ClearDescription('txtBranchName')" size="3" name="txtBranch" runat="server">
						<INPUT class="inputbutton" id="cmdSearchBranch" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchBranch_onclick()"
							type="button" value="..." name="cmdSearchLocations" runat="server">&nbsp;
						<asp:textbox id="txtBranchName" tabIndex="-1" runat="server" CssClass="inputtext" Width="246px"
							Height="20px" ReadOnly="True" MaxLength="2"></asp:textbox></TD>
				</TR>
				<TR>
					<TD>&nbsp;Date From</TD>
					<TD colSpan="2"><INPUT class="inputtext" id="txtFromDate" onkeydown="date_onkeydown();" style="WIDTH: 77px; HEIGHT: 20px"
							type="text" maxLength="10" size="7" value="dd/mm/yyyy" name="txtFromDate" runat="server">&nbsp;
						<DIV style="DISPLAY: inline; WIDTH: 10px; COLOR: red; HEIGHT: 15px" ms_positioning="FlowLayout">*</DIV>
						&nbsp;To <INPUT class="inputtext" id="txtToDate" onkeydown="date_onkeydown();" style="WIDTH: 77px; HEIGHT: 20px"
							type="text" maxLength="10" size="7" value="dd/mm/yyyy" name="txtToDate" runat="server">&nbsp;
						<DIV style="DISPLAY: inline; WIDTH: 10px; COLOR: red; HEIGHT: 15px" ms_positioning="FlowLayout">*</DIV>
					</TD>
				</TR>
				<TR>
					<TD align="right" colSpan="3"><INPUT id="hdnPrintedStny" style="WIDTH: 22px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="Y" name="hdnPrintedStny" runat="server"> <INPUT id="hdnLinesPerPage" style="WIDTH: 27px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="70" name="hdnLinesPerPage" runat="server"> <INPUT id="hdnCharsPerRow" style="WIDTH: 25px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="80" name="hdnCharsPerRow" runat="server"> <INPUT id="hdnLeftMargin" style="WIDTH: 21px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="0" name="hdnLeftMargin" runat="server"> <INPUT id="hdnTopMargin" style="WIDTH: 23px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="0" name="hdnTopMargin" runat="server">&nbsp; <INPUT id="hdnBottomMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="0" name="hdnBottomMargin" runat="server"> <INPUT id="hdnRightMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="0" name="hdnRightMargin" runat="server"> <INPUT id="hdnFormFeed" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
							value="Y" name="hdnFormFeed" runat="server"> <INPUT id="DisplayType" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
							value="VIEW" name="DisplayType" runat="server">
						<asp:checkbox id="chkTextFile" runat="server" Width="68px" Enabled="False" Checked="True" Text="Text File"></asp:checkbox><asp:button id="cmdView" accessKey="V" runat="server" CssClass="inputbutton" Width="80px" Text="View Report"
							Height="20px"></asp:button><INPUT class="inputButton" style="WIDTH: 80px; HEIGHT: 20px" accessKey="F" onclick="configOnclick()"
							type="button" value="Configure"> <INPUT class="inputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="C"
							onclick="cmdClear_onclick()" type="button" value="Clear" name="cmdClear"></TD>
				</TR>
			</TABLE>
		</form>
	</body>
</HTML>
