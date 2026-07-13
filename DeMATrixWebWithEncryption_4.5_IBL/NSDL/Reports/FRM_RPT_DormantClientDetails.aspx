<%@ Page language="c#" Codebehind="FRM_RPT_DormantClientDetails.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.Reports.FRM_RPT_DormantClientDetails" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>FRM_RPT_INS_InstructionDetails</title>
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="../css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="../css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../../core/scripts/Masking.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../../nsdl/scripts/util.js"></SCRIPT>
		<script language="javascript">
		
		function lstInstructionCode_onchange()
		{
		var inst_code = document.all("lstInstructionCode").value;
		if((inst_code == 'A')|| (inst_code == 'B')|| (inst_code == 'W'))
			document.all("hdnCharsPerRow").value = 90;
		else
			document.all("hdnCharsPerRow").value = 120;
		}
		function cmdClearOnclick()
		{		
			document.all("lstInstructionCode").selectedIndex = 0;
			document.all("lstStatus").selectedIndex  =  0;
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
				
							  								
				var oRetValue = window.showModalDialog("../../core/POP_RPT_Config.aspx",oArg,"dialogWidth:400px;dialogHeight:300px");
				SetReportConfig(oRetValue);
		}
		function cmdSearchLocations_onclick() 
		{
			var sUserId; 
			sUserId = document.all("hdnSessionUserId").value; 
			var retVal;
			retVal = window.showModalDialog("../../Core/frameLocationHelpList.htm"); 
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
			
			var sFromDate = document.all("txtFromDate").value;
			var sToDate = document.all("txtToDate").value;
			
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
			retVal = window.showModalDialog("../FrameBOClientHelpList.htm"); 
			if (retVal != null && Dest == "FROM")
				document.all("txtFromClient").value=retVal.ClientId;
			else if (retVal != null && Dest == "TO")
				document.all("txtToClient").value=retVal.ClientId;
			return;
		}
		</script>
	</HEAD>
	<body leftMargin="30" topMargin="2" onload="addhandlers(document.all)">
		<form id="FRM_RPT_INS_InstructionDetails" method="post" runat="server">
			<table>
				<TR>
					<TD><asp:label id="Label3" runat="server" CssClass="pagetitle" Width="264px">  Dormant Clients Detailed Report</asp:label></TD>
				</TR>
				<TR>
					<TD><asp:label id="lblMsg" runat="server" Width="199px" ForeColor="Black"></asp:label></TD>
				</TR>
			</table>
			<TABLE id="Table1" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; BORDER-BOTTOM: 1px solid"
				cellSpacing="0" cellPadding="1" width="80%" border="0">
				<TR>
					<TD>Instr Code&nbsp;</TD>
					<TD><SELECT id="lstInstructionCode" style="WIDTH: 167px" onchange="lstInstructionCode_onchange()"
							name="lstInstructionCode" runat="server">
							<OPTION selected></OPTION>
						</SELECT></TD>
					<TD>Business Date From</TD>
					<TD><INPUT class="inputtext" id="txtFromBusinessDate" onkeydown="date_onkeydown()" style="WIDTH: 78px; HEIGHT: 20px"
							type="text" maxLength="10" size="7" value="dd/mm/yyyy" runat="server"></TD>
					<TD>To</TD>
					<TD><INPUT class="inputtext" id="txtToBusinessDate" onkeydown="date_onkeydown()" style="WIDTH: 78px; HEIGHT: 20px"
							type="text" maxLength="10" value="dd/mm/yyyy" runat="server"></TD>
				</TR>
				<TR>
					<TD>Status</TD>
					<TD><asp:dropdownlist id=lstStatus runat="server" Width="168px" DataSource="<%# oDVTransactionStatus %>" DataTextField="DESCRIPTION" DataValueField="STATUS_CODE" Height="20px">
						</asp:dropdownlist><INPUT id="hdnSessionUserId" style="WIDTH: 21px; HEIGHT: 20px" type="hidden" size="1" name="Hidden1"
							runat="server"></TD>
					<TD>Execution Date From</TD>
					<TD><INPUT class="inputtext" id="txtFromExeDate" onkeydown="date_onkeydown()" style="WIDTH: 78px; HEIGHT: 20px"
							type="text" maxLength="10" value="dd/mm/yyyy" runat="server">
					</TD>
					<TD>To</TD>
					<TD><INPUT class="inputtext" id="txtToExeDate" onkeydown="date_onkeydown()" style="WIDTH: 78px; HEIGHT: 20px"
							type="text" maxLength="10" value="dd/mm/yyyy" runat="server"></TD>
				</TR>
				<TR>
					<TD>Clients From</TD>
					<TD><INPUT class="InputText" id="txtFromClient" style="WIDTH: 60px; HEIGHT: 20px" accessKey="txtFromClient"
							type="text" maxLength="8" onchange="CopyTo(this.value,'txtToClient');" size="4" name="txtFromClient"
							runat="server"> <INPUT class="InputButton" id="cmdSearchFromClient" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchClient_OnClick('FROM');"
							type="button" value="..." name="cmdSearchFromClient" runat="server"> To <INPUT class="InputText" id="txtToClient" style="WIDTH: 60px; HEIGHT: 20px" type="text"
							maxLength="8" size="3" name="txtToClient" runat="server"> <INPUT class="InputButton" id="cmdSearchToClient" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchClient_OnClick('TO');"
							type="button" value="..." name="cmdSearchToClient" runat="server"></TD>
				</TR>
				<TR>
					<TD>Location</TD>
					<td><asp:textbox id="txtLocation" tabIndex="1" runat="server" CssClass="inputtext" Width="79px" Height="20px"
							MaxLength="6"></asp:textbox><INPUT class="inputbutton" id="cmdSearchLocation" style="WIDTH: 20px; HEIGHT: 20px" accessKey="cmdSearchLocation"
							onclick="cmdSearchLocations_onclick();" type="button" value="..." name="Button1" runat="server"></td>
					<TD><INPUT class="inputText" id="txtEntryBy" style="DISPLAY: none; WIDTH: 68px; HEIGHT: 20px"
							type="text" size="6" name="txtEntryBy" runat="server"> <INPUT class="InputButton" id="cmdSearchUser" style="DISPLAY: none" onclick="cmdSearchUsers_onclick();"
							type="button" size="50" value="..." name="cmdSearchUser"></TD>
					<TD></TD>
				</TR>
				<TR>
					<TD align="right" colSpan="6">&nbsp;&nbsp; <INPUT id="hdnBottomMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="0" name="hdnBottomMargin" runat="server"> <INPUT id="hdnRightMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="0" name="hdnRightMargin" runat="server"> <INPUT id="hdnFormFeed" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
							value="Y" name="hdnFormFeed" runat="server">&nbsp; <INPUT id="hdnLeftMargin" style="WIDTH: 21px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="0" name="hdnLeftMargin" runat="server">&nbsp; <INPUT id="hdnLinesPerPage" style="WIDTH: 29px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="75" name="hdnLinesPerPage" runat="server">&nbsp; <INPUT id="hdnPrintedStny" style="WIDTH: 24px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="N" name="hdnPrintedStny" runat="server"> <INPUT id="hdnCharsPerRow" style="WIDTH: 27px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="120" name="hdnCharsPerRow" runat="server"> <INPUT id="hdnTopMargin" style="WIDTH: 25px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="0" name="hdnTopMargin" runat="server">
						<asp:button id="cmdView" accessKey="v" runat="server" CssClass="inputbutton" Width="80px" Height="20px"
							Text="View Report"></asp:button><INPUT class="inputButton" id="cmdConfig" style="WIDTH: 80px; HEIGHT: 20px" accessKey="f"
							onclick="configOnclick()" type="button" value="Configure" name="cmdConfig"> <INPUT class="inputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="C"
							onclick="cmdClearOnclick()" type="button" value="Clear" name="cmdClear"></TD>
				</TR>
			</TABLE>
			&nbsp;
		</form>
		<iframe style="DISPLAY: none" name="framex"></iframe>
	</body>
</HTML>
