<%@ Page language="c#" Codebehind="FRM_RPT_PayInDetails.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.FRM_RPT_PayInDetails" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>FRM_RPT_PayInDetails</title>
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/tabsheet.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/IndividualAccnt.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<script language="javascript">
		
		function lstInstructionCode_onchange()
		{
		var inst_code = document.all("lstInstructionCode").value;
		if((inst_code == 'A')|| (inst_code == 'B')|| (inst_code == 'W'))
			document.all("hdnCharsPerRow").value = 90;
		else
			document.all("hdnCharsPerRow").value = 260;
		}
		function cmdClearOnclick()
		{		
			document.all("lstInstructionCode").selectedIndex = 0;
			
			document.all("txtLocation").value =  "";
			document.all("txtFromBusinessDate").value =  "dd/mm/yyyy";
			document.all("txtToBusinessDate").value =  "dd/mm/yyyy";
			document.all("txtFromExeDate").value = "dd/mm/yyyy" ;  
			document.all("txtToExeDate").value =  "dd/mm/yyyy" ;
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
												
				oArg.colPerLineMax = 140; 
				oArg.linesPerPageMax = 50 ;				
				oArg.topMarginMax  = 5;					 
				oArg.leftMarginMax = 5;	
				// new 		 			
				oArg.leftMarginMax = 15;													
				oArg.bottomMarginMax = 11 ;
				oArg.RightMarginMax = 15;
				
				
				oArg.colPerLineMin = 90; 
				oArg.linesPerPageMin = 75 ;				
				oArg.topMarginMin = 0;					 
				oArg.leftMarginMin = 0;							
				oArg.bottomMarginMin= 0 ;
				oArg.RightMarginMin = 0;				
				
							  								
				var oRetValue = window.showModalDialog("./../core/POP_RPT_Config.aspx",oArg,"dialogWidth:400px;dialogHeight:300px");
				SetReportConfig(oRetValue);
				document.all("DisplayType").value=oRetValue.DisplayType;
		}
		function cmdSearchLocations_onclick() 
		{
			var sUserId; 
			sUserId = document.all("hdnSessionUserId").value; 
			var retVal;
			retVal = window.showModalDialog("./../core/frameLocationHelpList.htm"); 
			if(retVal != null)
			{	document.all("txtLocation").value=retVal.LocationId; 
			}
 
		}
		function OpenPrintWin()
		{
			window.open("PrintFile.aspx");	
		}
		
		function ValidateDates(sFromDate,sToDate)
		{
			var retVal = false;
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
				return(false);
				}
			}
			
			return(true);
		}
		function submitMe()
		{
			if(document.all("txtFromBusinessDate").value != "dd/mm/yyyy")
			{
			var sFromDate = document.all("txtFromBusinessDate").value;
			var sToDate = document.all("txtToBusinessDate").value;			
			if(!ValidateDates(sFromDate,sToDate))
			{
				return false;
			}
			}
			
			
			if(document.all("txtFromExeDate").value != "dd/mm/yyyy")
			{
			sFromDate=document.all("txtFromExeDate").value;
			sToDate = document.all("txtToExeDate").value;	
			if(!ValidateDates(sFromDate,sToDate))
			{
				return false;
			}
			}
			
			if(document.all("txtPayInDateFrom").value != "dd/mm/yyyy")
			{
			sFromDate=document.all("txtPayInDateFrom").value;
			sToDate = document.all("txtPayInDateTo").value;	
			if(!ValidateDates(sFromDate,sToDate))
			{
				return false;
			}
			}
			
			return true;
			
		}
		function cmdSearchBranch_onclick()
		{
			var oArg = null;
			var retVal = window.showModalDialog("./FrameBranchHelpList.htm",oArg);			
			if (retVal != null)
				{				
					document.all("txtBranch").value =retVal.BranchCode;
				}
		}
		
		function cmdSearchClient_OnClick(Dest)
		{ 
			var retVal; 
			retVal = window.showModalDialog("FrameBOClientHelpList.htm"); 
			if (retVal != null && Dest == "FROM")
				document.all("txtFromClient").value=retVal.ClientId;
			else if (retVal != null && Dest == "TO")
				document.all("txtToClient").value=retVal.ClientId;
			return;
		}
		function onbodyload()
		{	
			var businessdate = window.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;

			if(document.all("txtFromExeDate").value == "dd/mm/yyyy")	
			document.all("txtFromExeDate").value = businessdate ;
			if(document.all("txtToExeDate").value == "dd/mm/yyyy")
			document.all("txtToExeDate").value =businessdate ;	
		}
		function SetBusinessDate()
		{		
		var businessdate=window.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;
		if(document.all("txtFromBusinessDate").value == "dd/mm/yyyy")
			document.all("txtFromBusinessDate").value = businessdate ;
		if(document.all("txtToBusinessDate").value == "dd/mm/yyyy")
			document.all("txtToBusinessDate").value =businessdate ;
		}
		</script>
	</HEAD>
	<body topMargin="2" onload="InitializeMenuArea();SetBusinessDate();onbodyload();">
		<DIV style="Z-INDEX: 1; LEFT: 50px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 10px">
			<form id="FRM_RPT_INS_InstructionDetails" method="post" runat="server">
				<table>
					<TR>
						<TD><asp:label id="lblTitle" runat="server" CssClass="pagetitle" Width="272px">  Pay In Details </asp:label></TD>
					</TR>
					<TR>
						<TD><asp:label id="lblMsg" runat="server" Width="199px" ForeColor="Black"></asp:label></TD>
					</TR>
				</table>
				<TABLE id="Table1" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; WIDTH: 624px; BORDER-BOTTOM: 1px solid; HEIGHT: 88px"
					cellSpacing="0" cellPadding="1" width="624" border="0">
					<TR>
						<TD style="HEIGHT: 27px">Instr Code&nbsp;</TD>
						<TD style="WIDTH: 235px; HEIGHT: 27px"><SELECT id="lstInstructionCode" style="WIDTH: 242px" onchange="lstInstructionCode_onchange()"
								name="lstInstructionCode" runat="server">
								<OPTION value="E" selected>
									Account Transfer Delivery(904)</OPTION>
								<OPTION value="H">Account Transfer Delivery</OPTION>
								<OPTION value="P">Account Transfer Receipt (905)</OPTION>
								<OPTION value="V">CM Pool Transfer Delivery (934)</OPTION>
								<OPTION value="R">CM Pool Transfer Receipt (935)</OPTION>
								<OPTION value="G">Delivery Out (906)</OPTION>
								<OPTION value="D">Inter Depository Delivery (925)</OPTION>
								<OPTION value="Q">Inter Depository Receipt (926)</OPTION>
								<OPTION value="C">Inter Settlement (907)</OPTION>
							</SELECT></TD>
						<TD style="WIDTH: 125px; HEIGHT: 27px">Business Date From</TD>
						<TD style="HEIGHT: 27px"><INPUT class="inputtext" id="txtFromBusinessDate" onkeydown="date_onkeydown()" style="WIDTH: 78px; HEIGHT: 20px"
								type="text" maxLength="10" size="7" value="dd/mm/yyyy" runat="server"></TD>
						<TD style="WIDTH: 19px; HEIGHT: 27px">To</TD>
						<TD style="HEIGHT: 27px"><INPUT class="inputtext" id="txtToBusinessDate" onkeydown="date_onkeydown()" style="WIDTH: 78px; HEIGHT: 20px"
								type="text" maxLength="10" value="dd/mm/yyyy" runat="server"></TD>
					</TR>
					<TR>
						<TD style="WIDTH: 52px; HEIGHT: 27px">Status</TD>
						<TD style="HEIGHT: 27px"><asp:dropdownlist id=lstStatus runat="server" Width="176px" Height="24px" DataValueField="STATUS_CODE" DataTextField="DESCRIPTION" DataSource="<%# oDVTransactionStatus %>">
							</asp:dropdownlist></TD>
						<TD style="WIDTH: 125px; HEIGHT: 27px">Execution Date From</TD>
						<TD style="HEIGHT: 27px"><INPUT class="inputtext" id="txtFromExeDate" onkeydown="date_onkeydown()" style="WIDTH: 78px; HEIGHT: 20px"
								type="text" maxLength="10" value="dd/mm/yyyy" runat="server" NAME="txtFromExeDate">
						</TD>
						<TD style="WIDTH: 19px; HEIGHT: 27px">To</TD>
						<TD style="HEIGHT: 27px"><INPUT class="inputtext" id="txtToExeDate" onkeydown="date_onkeydown()" style="WIDTH: 78px; HEIGHT: 20px"
								type="text" maxLength="10" value="dd/mm/yyyy" runat="server" NAME="txtToExeDate"></TD>
					<TR>
						<TD>Clients From</TD>
						<TD style="WIDTH: 235px"><INPUT class="InputText" id="txtFromClient" style="WIDTH: 80px; HEIGHT: 20px" type="text"
								maxLength="8" onchange="CopyTo(this.value,'txtToClient');" size="8" name="txtFromClient" runat="server">&nbsp;<INPUT class="InputButton" id="cmdSearchFromClient" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchClient_OnClick('FROM');"
								type="button" value="..." name="cmdSearchFromClient" runat="server">&nbsp;To
							<INPUT class="InputText" id="txtToClient" style="WIDTH: 80px; HEIGHT: 20px" type="text"
								maxLength="8" size="8" name="txtToClient" runat="server">&nbsp;<INPUT class="InputButton" id="cmdSearchToClient" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchClient_OnClick('TO');"
								type="button" value="..." name="cmdSearchToClient" runat="server"></TD>
						<td style="WIDTH: 125px">Pay In Date From</td>
						<td>
							<INPUT class="inputtext" id="txtPayInDateFrom" onkeydown="date_onkeydown()" style="WIDTH: 78px; HEIGHT: 20px"
								type="text" maxLength="10" value="dd/mm/yyyy" runat="server" NAME="txtPayInDateFrom">
						</td>
						<td style="WIDTH: 19px">To</td>
						<td>
							<INPUT class="inputtext" id="txtPayInDateTo" onkeydown="date_onkeydown()" style="WIDTH: 78px; HEIGHT: 20px"
								type="text" maxLength="10" value="dd/mm/yyyy" runat="server" NAME="txtPayInDateTo">
						</td>
					</TR>
					<TR>
						<TD>
							Location</TD>
						<TD style="WIDTH: 235px">
							<asp:textbox id="txtLocation" tabIndex="1" runat="server" Width="79px" CssClass="inputtext" Height="20px"
								MaxLength="6"></asp:textbox>&nbsp;<INPUT class="inputbutton" id="cmdSearchLocation" style="WIDTH: 20px; HEIGHT: 20px" accessKey="cmdSearchLocation"
								onclick="cmdSearchLocations_onclick();" type="button" value="..." name="Button1" runat="server">&nbsp;&nbsp;</TD>
						<TD>Branch Code</TD>
						<TD style="WIDTH: 84px"><INPUT class="inputtext" id="txtBranch" style="HEIGHT: 20px" type="text" maxLength="6"
								name="Text2" runat="server" onblur="addZerosToLeft(this)" size="11"></TD>
						<TD colspan="3"><INPUT class="inputbutton" id="cmdSearchBranch" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchBranch_onclick();"
								type="button" value="..." name="Button1" runat="server">&nbsp;&nbsp;</TD>
					</TR>
					<TR>
						<TD align="right" colSpan="6"><INPUT id="hdnSessionUserId" style="WIDTH: 21px; HEIGHT: 20px" type="hidden" size="1" name="Hidden1"
								runat="server"><INPUT class="InputButton" id="cmdSearchUser" style="DISPLAY: none" onclick="cmdSearchUsers_onclick();"
								type="button" size="50" value="..." name="cmdSearchUser"><INPUT class="inputText" id="txtEntryBy" style="DISPLAY: none; WIDTH: 24px; HEIGHT: 20px"
								type="text" size="1" name="txtEntryBy" runat="server">&nbsp;&nbsp; <INPUT id="hdnBottomMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnBottomMargin" runat="server"> <INPUT id="hdnRightMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnRightMargin" runat="server"> <INPUT id="hdnFormFeed" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="Y" name="hdnFormFeed" runat="server">&nbsp; <INPUT id="hdnLeftMargin" style="WIDTH: 21px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnLeftMargin" runat="server">&nbsp; <INPUT id="hdnLinesPerPage" style="WIDTH: 29px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="75" name="hdnLinesPerPage" runat="server">&nbsp; <INPUT id="hdnPrintedStny" style="WIDTH: 24px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="N" name="hdnPrintedStny" runat="server"> <INPUT id="hdnCharsPerRow" style="WIDTH: 27px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="265" name="hdnCharsPerRow" runat="server"> <INPUT id="hdnTopMargin" style="WIDTH: 25px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnTopMargin" runat="server">
							<asp:button id="cmdView" accessKey="v" runat="server" CssClass="inputbutton" Width="80px" Height="20px"
								Text="View Report"></asp:button>&nbsp;<INPUT class="inputButton" id="cmdConfig" style="WIDTH: 80px; HEIGHT: 20px" accessKey="f"
								onclick="configOnclick()" type="button" value="Configure" name="cmdConfig"> <INPUT class="inputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="C"
								onclick="cmdClearOnclick()" type="button" value="Clear" name="cmdClear"> <INPUT id="DisplayType" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								name="DisplayType" runat="server" value="VIEW"></TD>
					</TR>
				</TABLE>
				&nbsp;
			</form>
			<iframe style="DISPLAY: none" name="framex"></iframe>
		</DIV>
	</body>
</HTML>
