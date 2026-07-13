<%@ Page language="c#" Codebehind="FRM_RPT_LoanRequestReport.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.Reports.FRM_RPT_LoanRequestReport" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>FRM_RPT_LoanRequestReport</title>
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../nsdl/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<script language="javascript">
		function configOnclick()
		{
			var oArg = new Object();		 				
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
				var oRetValue = window.showModalDialog("../core/POP_RPT_Config.aspx",oArg,"dialogWidth:400px;dialogHeight:300px");
				SetReportConfig(oRetValue); 
				document.all("DisplayType").value= oRetValue.DisplayType;
							  								
		}
		function cmdClear_onClick()
		{
			//document.all("lstAcType").selectedIndex = 0;
			document.all("txtFromClientId").value="";
			document.all("txtToClientId").value=""; 
			
			document.all("txtFromLoanAcctNo").value="";
			document.all("txtToLoanAcctNo").value=""; 
			
			document.all("txtFromAcctNo").value="";
			document.all("txtToAcctNo").value=""; 
		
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
				else if (e.name == "txtHoldDate")
				{   
					e.onkeydown = new Function("date_onkeydown();");
				} 
			}
			
			return true;
		}
		
		function cmdSearchClient_OnClick(Dest,Type)
		{ 
			var retVal; 
			retVal = window.showModalDialog("FrameBOClientHelpList.htm"); 
			if (retVal != null && Dest == "FROM")
				document.all("txtFromClientId").value=retVal.ClientId.substring(8,16);
			else if (retVal != null && Dest == "TO")
				document.all("txtToClientId").value=retVal.ClientId.substring(8,16);
			return;
		}
		function submitMe()
		{
			var retVal = false;
			var sFromDate = document.all("txtHoldDate").value;
			var sFromClient = document.all("txtFromClientId").value;
			var sToClient = document.all("txtToClientId").value;
			var sDateInput;
			retVal = isDate(sFromDate,"dd/MM/yyyy") 
			if(sFromDate.length == 0) 
				sDateInput=false;
			else
				sDateInput=true;
			if (sDateInput)
			{
				if(!retVal) 
				{
					alert("Enter valid date ")
					return(retVal)
				}
			}
			if (((sFromClient.length != 0) && (sToClient.length == 0)) ||  ((sFromClient.length == 0) && (sToClient.length != 0)))
			{
				alert("Enter valid Client Id range")
				return false;
			}
			if (sFromClient * 1 > sToClient * 1)
			{
				alert("From Client ID cannot be greater than To Client ID")
				return false;
			}
			retVal = true;
			return(retVal);		
		}
		
		function Body_OnLoad()
		{
			var CdslDpId = window.parent.parent.frames("Header").document.all('lblCDSLDpId').innerText;
			document.all("txtFromClientDPID").value = CdslDpId;
			document.all("txtToClientDPID").value = CdslDpId;
			document.all("hdnFromDPID").value = CdslDpId;
			document.all("hdnToDPID").value = CdslDpId;
		}
		
		</script>
	</HEAD>
	<body language="javascript" onload="InitializeMenuArea();Body_OnLoad();addhandlers(document.all)">
		<DIV style="Z-INDEX: 1; LEFT: 50px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 5px">
			<form id="FRM_RPT_LoanRequestReport" method="post" runat="server">
				<table width="100%">
					<TR>
						<TD><asp:label id="lblTitle" runat="server" Width="264px" CssClass="pagetitle" BackColor="Transparent">Loan ISIN Valuation Report</asp:label><INPUT id="hdnSessionUserId" style="WIDTH: 16px; HEIGHT: 20px" type="hidden" size="1" name="Hidden1"
								runat="server">
						</TD>
					</TR>
					<tr>
						<TD><asp:label id="lblMessage" runat="server" Width="131px" CssClass="LabelError"></asp:label></TD>
					</tr>
				</table>
				<TABLE id="Table1" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; WIDTH: 512px; BORDER-BOTTOM: 1px solid; HEIGHT: 187px"
					cellSpacing="0" cellPadding="1" width="512" border="0">
					<TR>
						<TD style="HEIGHT: 20px">&nbsp;Holding Date&nbsp;&nbsp;&nbsp;</TD>
						<TD style="WIDTH: 186px; HEIGHT: 20px"><INPUT class="inputtext" id="txtHoldDate" style="WIDTH: 78px; HEIGHT: 20px" type="text"
								maxLength="10" size="7" value="dd/mm/yyyy" name="txtHoldDate" runat="server">&nbsp;<font color="red">*</font></TD>
						<TD style="HEIGHT: 20px"></TD>
						<TD style="HEIGHT: 20px" colSpan="2"></TD>
					</TR>
					<TR>
						<TD style="HEIGHT: 17px">&nbsp;From&nbsp;Client&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</TD>
						<TD style="WIDTH: 186px; HEIGHT: 17px"><INPUT class="inputtext" id="txtFromClientDPID" style="WIDTH: 63px; HEIGHT: 20px" disabled
								readOnly type="text" maxLength="16" size="5" name="txtFromDPID" runat="server">&nbsp;<INPUT class="InputText" id="txtFromClientId" style="WIDTH: 77px; HEIGHT: 20px" type="text"
								maxLength="8" onchange="CopyTo(this.value,'txtToClientId');" size="7" name="txtFromClientId" runat="server">
							<INPUT class="InputButton" id="cmdFromSearchClient" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchClient_OnClick('FROM');"
								type="button" value="..." name="cmdFromSearchClient">&nbsp;&nbsp;&nbsp;&nbsp;
						</TD>
						<TD style="HEIGHT: 17px">To
						</TD>
						<TD style="HEIGHT: 17px" colSpan="2"><INPUT class="inputtext" id="txtToClientDPID" style="WIDTH: 62px; HEIGHT: 20px" disabled
								readOnly type="text" maxLength="16" size="5" name="txtToClientDPID" runat="server">&nbsp;<INPUT class="InputText" id="txtToClientId" style="WIDTH: 77px; HEIGHT: 20px" type="text"
								maxLength="8" name="txtToClientId" runat="server"> <INPUT class="InputButton" id="cmdToSearchClient" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchClient_OnClick('TO');"
								type="button" value="..." name="cmdToSearchClient"></TD>
					</TR>
					<TR>
						<TD style="HEIGHT: 16px">&nbsp;From Loan A/C No</TD>
						<TD style="WIDTH: 186px; HEIGHT: 16px"><INPUT class="InputText" id="txtFromLoanAcctNo" style="WIDTH: 77px; HEIGHT: 20px" type="text"
								maxLength="8" onchange="CopyTo(this.value,'txtToLoanAcctNo');" size="7" name="txtFromLoanAcctNo" runat="server">
							To&nbsp;<INPUT class="InputText" id="txtToLoanAcctNo" style="WIDTH: 77px; HEIGHT: 20px" type="text"
								maxLength="8" onchange="CopyTo(this.value,'txtToLoanAcctNo');" size="7" name="txtToLoanAcctNo"
								runat="server"></TD>
						<TD style="HEIGHT: 16px"></TD>
						<TD style="HEIGHT: 16px" colSpan="2"></TD>
					</TR>
					<TR>
						<TD style="HEIGHT: 16px">&nbsp;From A/C No</TD>
						<TD style="WIDTH: 186px; HEIGHT: 16px"><INPUT class="InputText" id="txtFromAcctNo" style="WIDTH: 77px; HEIGHT: 20px" type="text"
								maxLength="8" onchange="CopyTo(this.value,'txtToAcctNo');" size="7" name="txtFromAcctNo" runat="server">&nbsp;To
							<INPUT class="InputText" id="txtToAcctNo" style="WIDTH: 77px; HEIGHT: 20px" type="text"
								maxLength="8" onchange="CopyTo(this.value,'txtToAcctNo');" size="7" name="txtToAcctNo"
								runat="server"></TD>
						<TD style="HEIGHT: 16px"></TD>
						<TD style="HEIGHT: 16px" colSpan="2"></TD>
					</TR>
					<TR>
						<TD style="HEIGHT: 20px" align="right" colSpan="5">&nbsp;&nbsp;&nbsp;<INPUT id="optSummary" type="radio" value="Summary" name="RadioGroup" runat="server">Summary
							<INPUT id="optDetailed" type="radio" value="Detailed" name="RadioGroup" runat="server"
								checked>&nbsp;Detailed&nbsp; <INPUT id="chkTextFile" disabled accessKey="chkTextFile" type="checkbox" name="chkTextFile"
								runat="server">&nbsp;
							<DIV style="DISPLAY: inline; WIDTH: 50px; HEIGHT: 15px" ms_positioning="FlowLayout">Text 
								File</DIV>
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; <INPUT class="InputButton" id="cmdView" style="WIDTH: 80px; HEIGHT: 20px" accessKey="V"
								onclick="return submitMe();" type="submit" value="View Report" name="cmdView" runat="server">
							<INPUT class="inputButton" id="cmdConfig" style="WIDTH: 80px; HEIGHT: 20px" accessKey="F"
								onclick="configOnclick()" type="button" value="Configure" name="cmdConfig"> <INPUT class="InputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="C"
								onclick="cmdClear_onClick()" type="button" value="Clear" name="cmdClear" DESIGNTIMEDRAGDROP="100"></TD>
					</TR>
					<TR>
						<TD align="right" colSpan="5"><INPUT id="hdnFromDPID" style="WIDTH: 23px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="0" name="hdnFromDPID" runat="server"><INPUT id="hdnToDPID" style="WIDTH: 23px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="0" name="hdnToDPID" runat="server"><INPUT id="hdnTopMargin" style="WIDTH: 23px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnTopMargin" runat="server"> <INPUT id="hdnLeftMargin" style="WIDTH: 21px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnLeftMargin" runat="server"> <INPUT id="hdnCharsPerRow" style="WIDTH: 25px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="80" name="hdnCharsPerRow" runat="server"> <INPUT id="hdnLinesPerPage" style="WIDTH: 27px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="70" name="hdnLinesPerPage" runat="server"> <INPUT id="hdnPrintedStny" style="WIDTH: 22px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="N" name="hdnPrintedStny" runat="server"> <INPUT id="hdnBottomMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnBottomMargin" runat="server"> <INPUT id="hdnRightMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnRightMargin" runat="server"> <INPUT id="hdnFormFeed" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="Y" name="hdnFormFeed" runat="server"> <INPUT id="ExportType" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="PDF" name="ExportType" runat="server"> <INPUT id="DisplayType" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="VIEW" name="DisplayType" runat="server"></TD>
					</TR>
				</TABLE>
				&nbsp;</form>
			<iframe style="DISPLAY: none" name="rptFrame"></iframe>
		</DIV>
	</body>
</HTML>
