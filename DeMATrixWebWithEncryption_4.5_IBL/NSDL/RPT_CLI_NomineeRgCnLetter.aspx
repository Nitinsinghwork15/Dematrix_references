<%@ Page language="c#" Codebehind="RPT_CLI_NomineeRgCnLetter.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.Reports.RPT_CLI_NomineeRgCnLetter" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>FRM_RPT_INS_InstructionDetails</title>
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../core/scripts/Masking.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../cdsl/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<!--SCRIPT language="Javascript" src="../cdsl/scripts/util.js"></SCRIPT-->
		<script language="javascript">
		function cmdClear_onclick() 
		{
			document.all("txtFromBusinessDate").value  ="dd/mm/yyyy";
			document.all("txtToBusinessDate").value ="dd/mm/yyyy";
			document.all("txtFromClientId").value = "";
			document.all("txtToClientId").value= "";
			document.all("txtBranch").value= "";				
		}
		function cmdSearchLocations_onclick() 
		{
			var sUserId; 
			sUserId = document.all("hdnSessionUserId").value; 
			var retVal;
			retVal = window.showModalDialog("../Core/frameLocationHelpList.htm"); 
			if(retVal != null)
			{	document.all("txtLocation").value=retVal.LocationId; 
			}
 
		}
		
		function cmdSearchBranch_onclick() 
		{
			var sUserId; 
			sUserId = document.all("hdnSessionUserId").value; 
			var retVal;
			retVal = window.showModalDialog("../NSDL/FrameBranchHelpList.htm"); 
			
			if(retVal != null)
			{	document.all("txtBranch").value=retVal.BranchCode; 
			}
 		}
		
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
				
				oArg.colPerLineMin = 90; 
				oArg.linesPerPageMin = 70 ;				
				///oArg.printedStationaryMax = 'N' ;
				oArg.topMarginMin  = 0;
				oArg.leftMarginMin = 0;							
				var oRetValue = window.showModalDialog("../core/POP_RPT_Config.aspx",oArg,"dialogWidth:400px;dialogHeight:300px");
				SetReportConfig(oRetValue); 
				document.all("DisplayType").value=oRetValue.DisplayType;
		}

		function cmdSearchLocations_onclick() 
		{
			var sUserId; 
			sUserId = document.all("hdnSessionUserId").value; 
			var retVal;
			retVal = window.showModalDialog("../Core/frameLocationHelpList.htm"); 
			if(retVal != null)
			{	document.all("txtLocation").value=retVal.LocationId; 
			}
 
		}
		function OpenPrintWin()
		{
			window.open("PrintFile.aspx");	
		}
		function submitMe()
		{
			var retVal = false;
			
			var sFromDate = document.all("txtFromBusinessDate").value;
			var sToDate = document.all("txtToBusinessDate").value;
			
			if (sFromDate.length == 0)
			{
				alert("Enter valid From Date")
				return retVal;
			}
			if (sToDate.length == 0)
			{
				alert("Enter valid To Date")
				return retVal;
			}
			retVal = isDate(sFromDate,"dd-MM-yyyy") 
				&& isDate(sToDate,"dd-MM-yyyy");
			
			if((sFromDate.length == 0) && (sToDate.length == 0))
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
		function cmdSearchClient_OnClick(Dest,Type)
		{ 
			var retVal; 
			retVal = window.showModalDialog("FrameBOClientHelpList.htm"); 
			if (retVal != null && Dest == "FROM")
				document.all("txtFromClientId").value=retVal.ClientId;
			else if (retVal != null && Dest == "TO")
				document.all("txtToClientId").value=retVal.ClientId;
			return;
		}
		</script>
	</HEAD>
	<body topMargin="2" onload="InitializeMenuArea();addhandlers(document.all)" ms_positioning="GridLayout">
		<DIV style="Z-INDEX: 101; POSITION: absolute; WIDTH: 73.31%; HEIGHT: 190px; VISIBILITY: visible; TOP: 2px; LEFT: 40px">
			<form id="RPT_CLI_NomineeRgCnLetter" method="post" runat="server">
				<table>
					<tr>
						<td>
							<asp:label id="lblTitle" runat="server" CssClass="pagetitle" Width="376px">Letter for Nominee Registration /Cancellation</asp:label>&nbsp;</td>
					</tr>
					<tr>
						<td>&nbsp;
							<asp:label id="lblMsg" runat="server" Width="265px" ForeColor="Black"></asp:label></td>
					</tr>
				</table>
				<table cellPadding="1" width="448" style="BORDER-BOTTOM: 1px solid; BORDER-LEFT: 1px solid; WIDTH: 448px; HEIGHT: 162px; BORDER-TOP: 1px solid; BORDER-RIGHT: 1px solid">
					<TR>
						<TD>Branch&nbsp;&nbsp;</TD>
						<TD colSpan="3">
							<asp:textbox id="txtBranch" tabIndex="1" runat="server" CssClass="inputtext" Width="83px" MaxLength="6"
								Height="20px"></asp:textbox>&nbsp; <INPUT class="inputbutton" id="cmdSearchBranch" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchBranch_onclick();"
								type="button" value="..." name="Button1" runat="server"><INPUT style="Z-INDEX: 0; WIDTH: 14px; HEIGHT: 19px" id="hdnFormFeed" value="N" maxLength="2"
								size="1" type="hidden" name="hdnFormFeed" runat="server"></TD>
					</TR>
					<TR>
						<TD width="25%" style="HEIGHT: 16px">Client From</TD>
						<TD width="30%" style="HEIGHT: 16px">
							<INPUT class="InputText" id="txtFromClientId" onchange="CopyTo(this.value,'txtToClientId');"
								style="WIDTH: 81px; HEIGHT: 20px" maxLength="8" size="8" name="txtFromDate" runat="server">&nbsp;<INPUT style="Z-INDEX: 0; WIDTH: 20px; HEIGHT: 20px" id="cmdFromSearchClient" class="InputButton"
								onclick="cmdSearchClient_OnClick('FROM');" value="..." type="button" name="Button1"></TD>
						<TD width="10%" style="HEIGHT: 16px">To</TD>
						<TD style="HEIGHT: 16px">
							<INPUT class="InputText" id="txtToClientId" style="WIDTH: 77px; HEIGHT: 20px" maxLength="8"
								size="7" name="txtFromDate" runat="server">&nbsp;<INPUT style="Z-INDEX: 0; WIDTH: 20px; HEIGHT: 20px" id="cmdToSearchClient" class="InputButton"
								onclick="cmdSearchClient_OnClick('TO');" value="..." type="button" name="Button2">
							<INPUT id="hdnTopMargin" style="WIDTH: 14px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="2" name="hdnTopMargin" runat="server"> <INPUT id="hdnCharsPerRow" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="80" name="hdnCharsPerRow" runat="server"></TD>
					</TR>
					<tr>
						<td style="HEIGHT: 10px">Date&nbsp;From</td>
						<td style="HEIGHT: 10px">
							<INPUT class="inputtext" id="txtFromBusinessDate" onkeydown="date_onkeydown()" style="WIDTH: 82px; HEIGHT: 20px"
								maxLength="10" size="8" value="dd/mm/yyyy" name="txtFromBusinessDate" runat="server">&nbsp;</td>
						<td style="HEIGHT: 10px">To</td>
						<td style="HEIGHT: 10px">
							<INPUT class="inputtext" id="txtToBusinessDate" onkeydown="date_onkeydown()" style="WIDTH: 78px; HEIGHT: 20px"
								maxLength="10" size="7" value="dd/mm/yyyy" name="txtToBusinessDate" runat="server">
							<INPUT id="hdnPrintedStny" style="WIDTH: 14px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="N" name="hdnPrintedStny" runat="server"> <INPUT id="hdnLinesPerPage" style="WIDTH: 14px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="70" name="hdnLinesPerPage" runat="server"> <INPUT id="hdnLeftMargin" style="WIDTH: 11px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="2" name="hdnLeftMargin" runat="server"></td>
					</tr>
					<TR>
						<TD style="HEIGHT: 15px">Letter Type&nbsp;</TD>
						<TD colSpan="3" style="HEIGHT: 15px">
							<INPUT id="optCancelLetter" type="radio" CHECKED name="optLetterType" runat="server">&nbsp;Cancellation&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
							<INPUT id="optRegisterLetter" style="WIDTH: 24px; HEIGHT: 20px" type="radio" name="optLetterType"
								runat="server">&nbsp;Registration <INPUT id="hdnSessionUserId" style="WIDTH: 13px; HEIGHT: 20px" type="hidden" size="1" name="Hidden1"
								runat="server"> <INPUT id="hdnBottomMargin" style="WIDTH: 14px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnBottomMargin" runat="server"> <INPUT id="hdnRightMargin" style="WIDTH: 12px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnRightMargin" runat="server"><INPUT id="DisplayType" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								name="DisplayType" runat="server" value="VIEW"></TD>
					</TR>
					<TR>
						<TD>Nomination Type</TD>
						<td COLSPAN="5"><INPUT id="optWithNomination" type="radio" CHECKED value="" name="NominationType" runat="server">With 
							Nomination&nbsp;&nbsp;<INPUT id="optWithoutNomination" type="radio" value="" name="NominationType" runat="server">Negative 
							Nomination <INPUT id="optBoth" type="radio" value="" name="NominationType" runat="server">Both&nbsp;
						</td>
					</TR>
					<TR>
						<TD align="left" colSpan="4">&nbsp; <INPUT id="chkText" disabled type="checkbox" CHECKED runat="server">&nbsp;&nbsp;Text&nbsp;Report&nbsp;
							<asp:button id="cmdView" accessKey="V" runat="server" Width="90px" CssClass="inputbutton" Height="20px"
								Text="View Report"></asp:button>
							<INPUT class="inputButton" id="cmdConfig" style="WIDTH: 90px; HEIGHT: 20px" accessKey="F"
								onclick="configOnclick()" type="button" value="Configure" name="cmdConfig"> <INPUT class="inputButton" id="cmdClear" style="WIDTH: 90px; HEIGHT: 20px" accessKey="c"
								onclick="cmdClear_onclick()" type="button" value="Clear" name="cmdClear"></TD>
					</TR>
				</table>
				&nbsp;
			</form>
			<DIV><IFRAME id="tmpFrame" style="WIDTH: 300px; DISPLAY: none; HEIGHT: 39px" name="tmpFrame">
				</IFRAME>
			</DIV>
		</DIV>
	</body>
</HTML>
