<%@ Page language="c#" Codebehind="FRM_RPT_DormantClientDetails.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.Reports.FRM_RPT_DormantClientDetails" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>FRM_RPT_DormantClientDetails</title>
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
			{
			document.all("hdnCharsPerRow").value = 90;
			}
		else
			{
			document.all("hdnCharsPerRow").value = 120;
			document.all("txtFromExeDate").value="dd/mm/yyyy"; 
			document.all("txtToExeDate").value="dd/mm/yyyy";
			document.all("txtFromExeDate").disabled = false ;  
			document.all("txtToExeDate").disabled =  false;
			}
			
			
		}
		function cmdClearOnclick()
		{		
			document.all("lstInstructionCode").selectedIndex = 0;
			document.all("lstStatus").selectedIndex  =  0;
			document.all("txtLocation").value =  "";
			document.all("txtToClient").value =  "";
			document.all("txtFromClient").value =  "";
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
			
			
		}
		
		function cmdSearchClient_OnClick(Dest)
		{ 
			var retVal; 
			retVal = window.showModalDialog("FrameBOClientHelpList.htm"); 
			var ClientId; 
			if (retVal != null && Dest == "FROM")
			{
				ClientId = retVal.ClientId;
				document.all("txtFromClient").value=ClientId.substring(8,16);
			}
			else if (retVal != null && Dest == "TO")
			{
				ClientId = retVal.ClientId;
				document.all("txtToClient").value=ClientId.substring(8,16);
			}
			return;
		}
		
			function ValidateInputs()
		{
		
			var retVal = false;
		
			var FromDate = document.all("txtFromBusinessDate").value;
			var ToDate = document.all("txtToBusinessDate").value;
					
			var eFromDate = document.all("txtFromExeDate").value;
			var eToDate = document.all("txtToExeDate").value;
			
			if(document.all("txtToClient").value != "" && document.all("txtFromClient").value == "")
			{
				alert("Enter valid Client Id Range");
				return false;	
			} 	
			if(document.all("txtFromClient").value != "" && document.all("txtToClient").value == "")
			{
				alert("Enter valid Client Id Range");
				return false;	
			} 	
			if(document.all("txtFromClient").value != "" && document.all("txtToClient").value != "")
			{
				if(document.all("txtToClient").value < document.all("txtFromClient").value)
				{
					alert("From ClientId should be less than To ClientId");
					return false;	
				}
			}   
			
			if(!ValidateDate(FromDate))
			{
			alert("Invalid Serach Filter From Date");
			return false;
			}
			
			if(!ValidateDate(ToDate))
			{
			alert(" Invalid Serach Filter To Date");
			return false;			
			}
	
			if((isDate(FromDate,'dd/mm/yyyy')) && isDate(ToDate,'dd/mm/yyyy'))		
			{
			if(!compareDates(FromDate,ToDate))
			{
			alert("To Date Must be Greater than From Date");
			document.all("txtFromBusinessDate").value="dd/mm/yyyy";
			document.all("txtToBusinessDate").value="dd/mm/yyyy";
			return false;
			}
			}
	
	
			if(!ValidateDate(eFromDate))
			{
			alert("Invalid Serach Filter From Date");
			return false;
			}
			
			if(!ValidateDate(eToDate))
			{
			alert(" Invalid Serach Filter To Date");
			return false;			
			}
	
			if((isDate(eFromDate,'dd/mm/yyyy')) && isDate(eToDate,'dd/mm/yyyy'))		
			{
			if(!compareDates(eFromDate,eToDate))
			{
			alert("To Date Must be Greater than From Date");
			document.all("txtFromExeDate").value="dd/mm/yyyy";
			document.all("txtToExeDate").value="dd/mm/yyyy";
			return false;
			}
			}
	
	
			}
		
		function onbodyload()
		{
            var NsdlDpId = window.parent.parent.frames("Header").document.all('lblNSDLDpId').innerText;
            //var CdslDpId = window.parent.parent.frames("Header").document.all('lblNSDLDpId').innerText;
			document.all("txtFromClientDPID").value = NsdlDpId;
			document.all("txtToClientDPID").value = NsdlDpId;
			document.all("hdnFromDPID").value = NsdlDpId;
			document.all("hdnToDPID").value = NsdlDpId;
			
			var businessdate = window.parent.frames("Header").document.all('lblCDSLBusinessDate').innerText;

			if(document.all("txtFromExeDate").value == "dd/mm/yyyy")
				document.all("txtFromExeDate").value = businessdate ;
			if(document.all("txtToExeDate").value == "dd/mm/yyyy")
				document.all("txtToExeDate").value =businessdate ;	
		}
		function addhandlers(f) {
		    for (var i = 0; i < f.length; i++) {
		        var e = f[i];
		        //txtSearchCompanyCode		
		        //txtSearchCompanyName                     

		        // Dates        
		        if (e.name == "txtFromBusinessDate" ||
                    e.name == "txtToBusinessDate" || e.name == "txtFromExeDate" || e.name == "txtToExeDate") {
		            //old event e.onkeypress = new Function ("eventHandler('DATE')") ;		
		            e.onkeydown = new Function("date_onkeydown();");
		        }
		        else if (e.name == "txtFromClient" || e.name == "txtToClient") {
		            e.onkeypress = new Function("eventHandler('NUMBER')");
		        }

		        else if (e.name == "txtLocation") {
		            e.onkeypress = new Function("eventHandler('STRING')");
		        }
		    }
		    return true;
		}
		function Validate_InstType()
		{
			var inst_code = document.all("lstInstructionCode").value;
			if((inst_code == 'A')|| (inst_code == 'B')|| (inst_code == 'W'))
			{
			alert("Execution Date is not applicable for this type of instruction.");
			document.all("txtFromExeDate").disabled = true ;  
			document.all("txtToExeDate").disabled =  true;
			return;
			}
			else
			{
			document.all("txtFromExeDate").disabled = false ;  
			document.all("txtToExeDate").disabled =  false;
			}
			
			
		}
		
		function SetBusinessDate()
		{		
		var businessdate=window.parent.parent.frames("Header").document.all('lblCDSLBusinessDate').innerText;
		if(document.all("txtFromBusinessDate").value == "dd/mm/yyyy")
			document.all("txtFromBusinessDate").value = businessdate ;
		if(document.all("txtToBusinessDate").value == "dd/mm/yyyy")
			document.all("txtToBusinessDate").value =businessdate ;
		}
		
		</script>
	</HEAD>
	<body topMargin="2" onload="addhandlers(document.all);InitializeMenuArea();SetBusinessDate();onbodyload();">
		<DIV style="Z-INDEX: 1; LEFT: 50px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 10px">
			<form id="FRM_RPT_INS_InstructionDetails" method="post" runat="server">
				<table>
					<TR>
						<TD><asp:label id="lblTitle" runat="server" CssClass="pagetitle" Width="272px">  Dormant Client Transactions Report</asp:label></TD>
					</TR>
					<TR>
						<TD><asp:label id="lblMsg" runat="server" Width="199px" ForeColor="Black"></asp:label></TD>
					</TR>
				</table>
				<TABLE id="Table1" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; BORDER-BOTTOM: 1px solid"
					cellSpacing="0" cellPadding="1" width="80%" border="0">
					<TR>
						<TD style="WIDTH: 63px">Instr Code&nbsp;</TD>
						<TD style="WIDTH: 194px"><SELECT id="lstInstructionCode" style="WIDTH: 167px" onchange="lstInstructionCode_onchange()"
								name="lstInstructionCode" runat="server">
								<OPTION selected></OPTION>
							</SELECT></TD>
						<TD>Business Date From</TD>
						<TD><INPUT class="inputtext" id="txtFromBusinessDate" onkeydown="date_onkeydown()" style="WIDTH: 78px; HEIGHT: 20px"
								type="text" maxLength="10" size="7" value="dd/mm/yyyy" runat="server"><font color="red">*</font>
						</TD>
						<TD>To</TD>
						<TD><INPUT class="inputtext" id="txtToBusinessDate" onkeydown="date_onkeydown()" style="WIDTH: 78px; HEIGHT: 20px"
								type="text" maxLength="10" value="dd/mm/yyyy" runat="server"><font color="red">*</font></TD>
					</TR>
					<TR>
						<TD style="WIDTH: 63px">Status</TD>
						<TD style="WIDTH: 194px"><asp:dropdownlist id=lstStatus runat="server" Width="168px" DataSource="<%# oDVTransactionStatus %>" DataTextField="DESCRIPTION" DataValueField="STATUS_CODE" Height="20px">
							</asp:dropdownlist><INPUT id="hdnSessionUserId" style="WIDTH: 21px; HEIGHT: 20px" type="hidden" size="1" name="Hidden1"
								runat="server"></TD>
						<TD>Execution Date From</TD>
						<TD><INPUT class="inputtext" id="txtFromExeDate" onkeydown="date_onkeydown()" style="WIDTH: 78px; HEIGHT: 20px"
								onclick="Validate_InstType()" type="text" maxLength="10" value="dd/mm/yyyy" runat="server">
						</TD>
						<TD>To</TD>
						<TD><INPUT class="inputtext" id="txtToExeDate" onkeydown="date_onkeydown()" style="WIDTH: 78px; HEIGHT: 20px"
								type="text" maxLength="10" value="dd/mm/yyyy" runat="server"></TD>
					</TR>
					<TR>
						<TD style="WIDTH: 63px; HEIGHT: 30px">Clients From</TD>
						<TD style="HEIGHT: 30px" colSpan="4"><INPUT class="inputtext" id="txtFromClientDPID" style="WIDTH: 70px; HEIGHT: 20px" readOnly
								type="text" maxLength="16" size="6" name="txtFromClientDPID" runat="server">&nbsp;<INPUT class="InputText" id="txtFromClient" style="WIDTH: 80px; HEIGHT: 20px" type="text"
								maxLength="8" onchange="addZerosToLeft(this);CopyTo(this.value,'txtToClient');" size="8" name="txtFromClient" runat="server">
							<INPUT class="InputButton" id="cmdSearchFromClient" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchClient_OnClick('FROM');"
								type="button" value="..." name="cmdSearchFromClient" runat="server">&nbsp;&nbsp;To&nbsp;<INPUT class="inputtext" id="txtToClientDPID" style="WIDTH: 70px; HEIGHT: 20px" readOnly
								type="text" maxLength="16" size="6" name="txtToClientDPID" runat="server"> <INPUT class="InputText" id="txtToClient" style="WIDTH: 80px; HEIGHT: 20px" type="text"
								maxLength="8" size="8" onchange="addZerosToLeft(this);" name="txtToClient" runat="server">
							<INPUT class="InputButton" id="cmdSearchToClient" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchClient_OnClick('TO');"
								type="button" value="..." name="cmdSearchToClient" runat="server"></TD>
					</TR>
					<TR>
						<TD style="WIDTH: 63px">Location</TD>
						<td style="WIDTH: 194px"><asp:textbox id="txtLocation" tabIndex="1" runat="server" CssClass="inputtext" Width="79px" Height="20px"
								MaxLength="6"></asp:textbox>&nbsp;<INPUT class="inputbutton" id="cmdSearchLocation" style="WIDTH: 20px; HEIGHT: 20px" accessKey="cmdSearchLocation"
								onclick="cmdSearchLocations_onclick();" type="button" value="..." name="Button1" runat="server"></td>
						<TD><INPUT class="inputText" id="txtEntryBy" style="DISPLAY: none; WIDTH: 68px; HEIGHT: 20px"
								type="text" size="6" name="txtEntryBy" runat="server"> <INPUT class="InputButton" id="cmdSearchUser" style="DISPLAY: none" onclick="cmdSearchUsers_onclick();"
								type="button" size="50" value="..." name="cmdSearchUser"></TD>
						<TD></TD>
					</TR>
					<TR>
						<TD align="right" colSpan="6"><INPUT id="hdnFromDPID" style="WIDTH: 23px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="0" name="hdnFromDPID" runat="server"><INPUT id="hdnToDPID" style="WIDTH: 23px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="0" name="hdnToDPID" runat="server">&nbsp;&nbsp; <INPUT id="hdnBottomMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnBottomMargin" runat="server"> <INPUT id="hdnRightMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnRightMargin" runat="server"> <INPUT id="hdnFormFeed" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="Y" name="hdnFormFeed" runat="server">&nbsp; <INPUT id="hdnLeftMargin" style="WIDTH: 21px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnLeftMargin" runat="server">&nbsp; <INPUT id="hdnLinesPerPage" style="WIDTH: 29px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="75" name="hdnLinesPerPage" runat="server">&nbsp; <INPUT id="hdnPrintedStny" style="WIDTH: 24px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="N" name="hdnPrintedStny" runat="server"> <INPUT id="hdnCharsPerRow" style="WIDTH: 27px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="120" name="hdnCharsPerRow" runat="server"> <INPUT id="hdnTopMargin" style="WIDTH: 25px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnTopMargin" runat="server"> <INPUT class="InputButton" id="cmdView" style="WIDTH: 80px; HEIGHT: 20px" accessKey="v"
								onclick="return ValidateInputs();" type="submit" value="View Report" name="cmdView" runat="server">&nbsp;<INPUT class="inputButton" id="cmdConfig" style="WIDTH: 80px; HEIGHT: 20px" accessKey="f"
								onclick="configOnclick()" type="button" value="Configure" name="cmdConfig"> <INPUT class="inputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="c"
								onclick="cmdClearOnclick()" type="button" value="Clear" name="cmdClear"> <INPUT id="DisplayType" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="VIEW" name="DisplayType" runat="server"></TD>
					</TR>
				</TABLE>
				&nbsp;
			</form>
			<iframe style="DISPLAY: none" name="framex"></iframe>
		</DIV>
	</body>
</HTML>
