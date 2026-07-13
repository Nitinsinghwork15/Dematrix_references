<%@ Page language="c#" Codebehind="FRM_RPT_INS_StockInventory.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.Reports.FRM_RPT_INS_StockInventory" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>RPT_CLI_INS_StockInventory</title>
		<meta content="False" name="vs_showGrid">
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
	
	
	function cmdClear_onclick()	
		{
		document.all("txtLocationID").value = "";
		document.all("txtLocationName").value = "";
		document.all("ddlInstCodeSearch").selectedIndex = 0;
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
				oArg.DisplayType= document.all("DisplayType").value;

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
				document.all("DisplayType").value=oRetValue.DisplayType;		
		}

function cmdSearchLocation_onclick()
{
	var sUserId;
	sUserId = document.all("hdnUserId").value;
	var retVal;
	retVal = window.showModalDialog("../Core/frameLocationHelpList.htm"); 
	if(retVal == null)
		return;
	document.all("txtLocationId").value=retVal.LocationId;
	document.all("txtLocationName").value=retVal.LocationName;
}
		</script>
	</HEAD>
	<body language="javascript" onload="InitializeMenuArea()">
		<DIV style="Z-INDEX: 1; LEFT: 50px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 5px">
			<form id="RPT_CLI_INS_StockInventory" method="post" target="RptFrame" runat="server">
				<table>
					<TR>
						<TD><asp:label id="lblTitle" runat="server" Width="213px" CssClass="pagetitle" BackColor="Transparent">Stock Inventory Report</asp:label></TD>
					</TR>
					<TR>
						<TD><asp:label id="lblMessage" runat="server" Width="131px" CssClass="LabelError"></asp:label></TD>
					</TR>
				</table>
				<TABLE id="Table1" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; Z-INDEX: 101; LEFT: 8px; BORDER-LEFT: 1px solid; BORDER-BOTTOM: 1px solid"
					cellSpacing="0" cellPadding="1" width="70%" border="0">
					<TR>
						<TD>
							Location</TD>
						<TD><INPUT class="inputtext" id="txtLocationID" style="WIDTH: 130px; HEIGHT: 20px" type="text"
								maxLength="6" size="16" runat="server" onchange="ClearDescription('txtLocationName');">&nbsp;<INPUT class="inputbutton" id="Button1" style="WIDTH: 20px; HEIGHT: 20px" accessKey="cmdSearchLocation"
								onclick="cmdSearchLocation_onclick();" type="button" value="..." name="Button1" runat="server">&nbsp;
							<INPUT class="inputtext" id="txtLocationName" style="WIDTH: 208px; HEIGHT: 20px" type="text"
								maxLength="50" size="29" name="txtLocationName" runat="server" readOnly></TD>
					</TR>
					<TR>
						<TD>Instruction Type</TD>
						<TD>
							<asp:dropdownlist id="ddlInstCodeSearch" runat="server" Width="132px" Height="20px"></asp:dropdownlist>
							<INPUT id="hdnUserId" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="hdnUserId"
								runat="server"></TD>
					</TR>
					<TR>
						<TD></TD>
						<TD>
							<INPUT id="hdnLeftMargin" style="WIDTH: 13px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="2" name="hdnLeftMargin" runat="server"> <INPUT id="hdnLinesPerPage" style="WIDTH: 17px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="75" name="hdnLinesPerPage" runat="server"> <INPUT id="hdnPrintedStny" style="WIDTH: 13px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="N" name="hdnPrintedStny" runat="server"> <INPUT id="hdnCharsPerRow" style="WIDTH: 21px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="85" name="hdnCharsPerRow" runat="server"> <INPUT id="hdnTopMargin" style="WIDTH: 14px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="2" name="hdnTopMargin" runat="server">&nbsp; <INPUT id="hdnBottomMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnBottomMargin" runat="server"> <INPUT id="hdnRightMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnRightMargin" runat="server"> <INPUT id="hdnFormFeed" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="Y" name="hdnFormFeed" runat="server"><INPUT id="DisplayType" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								name="DisplayType" runat="server" value="VIEW"></TD>
					</TR>
					<TR>
						<TD></TD>
						<TD align="right">
							<asp:checkbox id="chkTextFile" runat="server" Width="68px" Checked="True" Enabled="False" Text="Text File"></asp:checkbox>&nbsp;&nbsp;
							<INPUT class="inputButton" id="cmdView" style="WIDTH: 80px; HEIGHT: 20px" type="button"
								value="View Report" name="cmdView" runat="server" accessKey="v"> <INPUT class="inputButton" id="cmdConfig" style="WIDTH: 80px; HEIGHT: 20px" onclick="configOnclick()"
								type="button" value="Configure" name="cmdConfig" accessKey="f"> <INPUT class="inputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="c"
								type="button" value="Clear" name="cmdClear" onclick="cmdClear_onclick();"></TD>
					</TR>
				</TABLE>
			</form>
		</DIV>
		<IFRAME style="DISPLAY: none; HEIGHT: 10px" name="RptFrame" id="RptFrame"></IFRAME>
	</body>
</HTML>
