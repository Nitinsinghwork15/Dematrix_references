<%@ Page language="c#" Codebehind="RPT_CLI_NomineeRgCnLetter.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.Reports.RPT_CLI_NomineeRgCnLetter" %>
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
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<!--SCRIPT language="Javascript" src="../cdsl/scripts/util.js"></SCRIPT-->
		<script language="javascript">
		function cmdClear_onclick()
		{
			document.all("txtFromBusinessDate").value  ="dd/mm/yyyy";
			document.all("txtToBusinessDate").value ="dd/mm/yyyy";
			document.all("txtFromClientId").value = "";
			document.all("txtBranch").value = "";
			document.all("txtToClientId").value= "";			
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
		var oArg = null;
		var retVal = window.showModalDialog("FrameBranchHelpList.htm",oArg);			
		if (retVal != null)
			{				
				document.all("txtBranch").value =retVal.BranchCode;
			}
		}
		
		function configOnclick() 
		{
				var oArg = new Object();		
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
							
				var oRetValue = window.showModalDialog("../core/POP_RPT_Config.aspx",oArg,"dialogWidth:400px;dialogHeight:300px");		  								
				SetReportConfig(oRetValue);	
				document.all("DisplayType").value=oRetValue.DisplayType ;
		}
		/*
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
		*/
		function OpenPrintWin()
		{
			window.open("PrintFile.aspx");	
		}
		function submitMe()
		{
			var retVal = false;
			
			var sFromDate = document.all("txtFromBusinessDate").value;
			var sToDate = document.all("txtFromBusinessDate").value;
			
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
		function cmdSearchClient_OnClick(Dest)
		{ 
			var retVal; 
			retVal = window.showModalDialog("FrameBOClientHelpList.htm"); 
			if (retVal != null && Dest == "FROM")
				document.all("txtFromClientId").value=retVal.ClientId.substring(8,16);
			else if (retVal != null && Dest == "TO")
				document.all("txtToClientId").value=retVal.ClientId.substring(8,16);
			return;
		}
		
		function body_onload()
		{
		
		
			var businessDate = window.parent.parent.frames("Header").document.all('lblcdslBusinessDate').innerText;
			
			if(document.all("txtFromBusinessDate").value == "dd/mm/yyyy")
			{
				document.all("txtFromBusinessDate").value =  businessDate;
				document.all("txtToBusinessDate").value= businessDate;
			}
			
		}
		
		</script>
</HEAD>
	<body topMargin="2" onload="InitializeMenuArea();addhandlers(document.all);body_onload();"
		ms_positioning="GridLayout">
		<DIV style="Z-INDEX: 101; LEFT: 40px; VISIBILITY: visible; WIDTH: 87.26%; POSITION: absolute; TOP: 2px; HEIGHT: 211px">
			<form id="RPT_CLI_NomineeRgCnLetter" method="post" target="tmpFrame" runat="server">
				<table>
					<TR>
						<TD><asp:label id="lblTitle" runat="server" CssClass="pagetitle" Width="376px">Letter For Nominee Registration /Cancellation</asp:label></TD>
					</TR>
					<TR>
						<TD><asp:label id="lblMsg" runat="server" Width="265px" ForeColor="Black"></asp:label></TD>
					</TR>
				</table>
				<table style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; BORDER-BOTTOM: 1px solid"
					cellPadding="1">
					<TR>
						<TD width="20%"></TD>
						<TD width="37%"></TD>
						<TD width="7%"></TD>
						<TD></TD>
					</TR>
					<TR>
						<TD style="HEIGHT: 28px">Branch</TD>
						<TD style="HEIGHT: 28px"><asp:textbox id="txtBranch" tabIndex="1" runat="server" CssClass="inputtext" Width="75px" Height="20px"
								MaxLength="6"></asp:textbox><INPUT class="inputbutton" id="cmdSearchBranch" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchBranch_onclick();"
								type="button" value="..." name="cmdSearchBranch"></TD>
						<TD style="HEIGHT: 28px">&nbsp;</TD>
					</TR>
					<tr>
						<td>Date</td>
						<td><INPUT class="inputtext" id="txtFromBusinessDate" onkeydown="date_onkeydown()" style="WIDTH: 78px; HEIGHT: 20px"
								type="text" maxLength="10" size="8" value="dd/mm/yyyy" name="txtFromBusinessDate" runat="server"></td>
						<td>To</td>
						<td><INPUT class="inputtext" id="txtToBusinessDate" onkeydown="date_onkeydown()" style="WIDTH: 78px; HEIGHT: 20px"
								type="text" maxLength="10" size="7" value="dd/mm/yyyy" name="txtToBusinessDate" runat="server"></td>
					</tr>
					<TR>
						<TD>Client Id</TD>
						<TD><INPUT class="InputText" id="txtDpId1" style="WIDTH: 68px; HEIGHT: 20px" readOnly type="text"
								maxLength="8" size="6" name="txtDpId1" runat="server"><INPUT class="InputText" id="txtFromClientId" style="WIDTH: 69px; HEIGHT: 20px" type="text"
								maxLength="8" size="6" name="txtFromClientId" runat="server"> <INPUT class="InputButton" id="cmdFromSearchClient" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchClient_OnClick('FROM');"
								type="button" value="..." name="cmdFromSearchClient"></TD>
						<TD>To</TD>
						<TD><INPUT class="InputText" id="txtDpId2" style="WIDTH: 68px; HEIGHT: 20px" readOnly type="text"
								maxLength="8" size="6" name="txtDpId2" runat="server"><INPUT class="InputText" id="txtToClientId" style="WIDTH: 69px; HEIGHT: 20px" type="text"
								maxLength="8" size="6" name="txtToClientId" runat="server"> <INPUT class="InputButton" id="cmdToSearchClient" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchClient_OnClick('TO');"
								type="button" value="..." name="cmdToSearchClient"></TD>
					</TR>
					<TR>
						<TD>Letter Type&nbsp;&nbsp;</TD>
						<TD colSpan="3"><INPUT id="optCancelLetter" type="radio" value="" name="optLetterType"
								runat="server">&nbsp;Cancellation&nbsp; <INPUT id="optRegisterLetter" style="WIDTH: 24px; HEIGHT: 20px" type="radio" value=""
								name="optLetterType" runat="server" CHECKED>&nbsp;Registration&nbsp;&nbsp;&nbsp;&nbsp;</TD>
					</TR>
					<TR>
						<TD>Nomination Type</TD>
						<td COLSPAN="3"><INPUT id="optWithNomination" type="radio" CHECKED value="" name="NominationType" runat="server">With 
							Nomination&nbsp;&nbsp;<INPUT id="optNegativeNomination" type="radio" value="" name="NominationType" runat="server">Negative 
							Nomination&nbsp; <INPUT id="optBoth" type="radio" value="" name="NominationType" runat="server">Both&nbsp;
						</td>
					</TR>
					<TR>
						<TD align="right" colSpan="4"><INPUT id="hdnTopMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="2" name="hdnTopMargin" runat="server"> <INPUT id="hdnCharsPerRow" style="WIDTH: 27px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="100" name="hdnCharsPerRow" runat="server"> <INPUT id="hdnPrintedStny" style="WIDTH: 24px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="N" name="hdnPrintedStny" runat="server"> <INPUT id="hdnLinesPerPage" style="WIDTH: 29px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="70" name="hdnLinesPerPage" runat="server"> <INPUT id="hdnLeftMargin" style="WIDTH: 21px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="2" name="hdnLeftMargin" runat="server"> <INPUT id="hdnSessionUserId" style="WIDTH: 21px; HEIGHT: 20px" type="hidden" size="1" name="Hidden1"
								runat="server"> <INPUT id="hdnRightMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnRightMargin" runat="server"> <INPUT id="hdnBottomMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnBottomMargin" runat="server"> <INPUT id="hdnFormFeed" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="Y" name="hdnFormFeed" runat="server"> <INPUT id="DisplayType" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="VIEW" name="DisplayType" runat="server">
							<asp:button id="cmdView" accessKey="v" runat="server" CssClass="inputbutton" Width="80px" Height="20px"
								Text="View Report"></asp:button><INPUT class="inputButton" id="cmdConfig" style="WIDTH: 80px; HEIGHT: 20px" accessKey="f"
								onclick="configOnclick()" type="button" value="Configure" name="cmdConfig"> <INPUT class="inputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="c"
								onclick="cmdClear_onclick()" type="button" value="Clear" name="cmdClear"></TD>
					</TR>
				</table>
				&nbsp;
			</form>
			<DIV></DIV>
		</DIV>
		<IFRAME id="tmpFrame" style="DISPLAY: none; Z-INDEX: 102; LEFT: 43px; WIDTH: 353px; POSITION: absolute; TOP: 183px; HEIGHT: 16px"
			name="tmpFrame"></IFRAME>
	</body>
</HTML>
