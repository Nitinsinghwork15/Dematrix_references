<%@ Page language="c#" Codebehind="FRM_RPT_FA_JV_Rectification.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.Reports.FRM_RPT_FA_JV_Rectification" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
  <HEAD>
		<title>FRM_RPT_FA_JV_Rectification</title>
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
        <script language="Javascript" src="Scripts/util.js"></script>
		<script language="javascript">
		
		function cmdClearOnclick()
		{
			document.all("txtClient").value  = "";
			document.all("txtClientName").value  = "";
			document.all("txtFromDate").value  = "dd/mm/yyyy";
			document.all("txtToDate").value  = "dd/mm/yyyy";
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
	 function addhandlers(f)
     {
			var sTradingIdLen = getKeyValueSetting('TRADING_ID_LENGTH','NSDL') ;
			document.all("txtTradingId").maxLength=sTradingIdLen;
			for(var i = 0; i < f.length; i++)
			{
				var e = f[i];      
				if (e.name == "txtFromDate"|| e.name == "txtToDate") 
				{   
					e.onkeydown = new Function("date_onkeydown();");
				} 
			}
			return true;
		}
		
		function cmdSearchLocations_onclick() 
		{
			var sUserId; 
			sUserId = document.all("hdnSessionUserId").value; 
			var retVal; 
			retVal = window.showModalDialog("FrameBOClientHelpList.htm"); 
			if(retVal != null)
			{	
				document.all("txtClient").value=retVal.ClientId; 
				document.all("txtClientName").value=retVal.FirstHolderName; 
			}
    }
        
 		function submitMe()
			{
				var retValEntry = true;
				var retValExe = true;
				
				var sFromDate = document.all("txtFromDate").value;
				var sToDate = document.all("txtToDate").value;
				if(sFromDate == "dd/mm/yyyy" && sToDate == "dd/mm/yyyy")
				{
						retValEntry=false;
						alert("Enter Voucher Posting Date Range.");
						return(retValEntry);
				}
				if (!(sFromDate == "dd/mm/yyyy" && sToDate == "dd/mm/yyyy"))
				{
					//Entry 
					if(sFromDate == "dd/mm/yyyy") 
					{
						retValEntry=false;
						alert("Enter Voucher Posting From Date");
						return(retValEntry);
					}
					if(sToDate == "dd/mm/yyyy") 
					{
						retValEntry=false;
						alert("Enter Voucher Posting To Date");
						return(retValEntry);
					}
				
					retValEntry = isDate(sFromDate,"dd/MM/yyyy") 
						&& isDate(sToDate,"dd/MM/yyyy");
					
					if(!retValEntry) 
					{
						alert("Enter valid entry date range")
					}
					if(retValEntry) 
					{
					var retValCompare = compareDates(sFromDate,sToDate);
						if(!retValCompare)
						{
						alert("Error, From Date is greater than To Date.");
						return(retValCompare);
						}
					}
				}
			return(retValEntry);
				
			}

		</script>
</HEAD>
	<body language="javascript" onload="InitializeMenuArea();addhandlers(document.all)">
		<DIV style="LEFT: 50px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 5px">
			<FORM id="FRM_RPT_INS_LateInstructions" method="post" target="RptFrame" runat="server">
				<table width="100%">
					<TR>
						<TD><asp:label id="lblTitle" runat="server" Width="264px" CssClass="pagetitle">JV Export Errors</asp:label></TD>
					</TR>
					<TR>
						<TD><asp:label id="lblMessage" runat="server" Width="131px" CssClass="LabelError"></asp:label></TD>
					</TR>
				</table>
				<table id="Table1" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; BORDER-BOTTOM: 1px solid"
					cellSpacing="0" cellPadding="1" width="78%" border="0">
					<TR>
						<TD style="HEIGHT: 24px"></TD>
						<TD style="WIDTH: 135px; HEIGHT: 24px">Client ID</TD>
						<TD style="HEIGHT: 24px"><INPUT class="inputtext" id="txtClient"  maxlength="8" style="WIDTH: 96px; HEIGHT: 20px" type="text"
								onchange="ClearDescription('txtClientName');" size="10" name="txtClient" runat="server">&nbsp;
							<INPUT class="inputbutton" id="cmdSearchLocations" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchLocations_onclick()"
								type="button" value="..." name="cmdSearchLocations" runat="server">&nbsp; <INPUT class="inputtext" id="txtClientName" style="WIDTH: 248px; HEIGHT: 20px" readOnly type="text" maxLength="15" size="36" name="txtClient" runat="server"></TD>
					</TR>
					<TR>
						<TD style="HEIGHT: 24px"></TD>
						<TD style="WIDTH: 135px; HEIGHT: 24px">Trading ID</TD>
						<TD style="HEIGHT: 24px"><INPUT class="inputtext" id="txtTradingId" style="WIDTH: 96px; HEIGHT: 20px" type="text"
								maxLength="5" size="10" name="txtTradingId" runat="server">&nbsp;
						</TD>
					</TR>
					<TR>
						<TD></TD>
						<TD style="WIDTH: 135px">Voucher&nbsp;Posting&nbsp;Date&nbsp;From</TD>
						<TD><INPUT class="InputText" id="txtFromDate" style="WIDTH: 80px; HEIGHT: 20px" type="text"
								maxLength="10" size="8" value="dd/mm/yyyy" runat="server">&nbsp;<FONT 
      color=red>*&nbsp;</FONT>&nbsp;To&nbsp;
							<INPUT class="InputText" id="txtToDate" style="WIDTH: 81px; HEIGHT: 20px" type="text" maxLength="10"
								size="8" value="dd/mm/yyyy" runat="server">&nbsp;<FONT 
      color=red>* </FONT></TD>
					</TR>
					<TR>
						<TD></TD>
						<TD style="WIDTH: 135px"></TD>
						<TD><INPUT id="hdnPrintedStny" style="WIDTH: 18px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="N" name="hdnPrintedStny" runat="server"> <INPUT id="hdnLinesPerPage" style="WIDTH: 19px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="70" name="hdnLinesPerPage" runat="server"> <INPUT id="hdnCharsPerRow" style="WIDTH: 18px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="80" name="hdnCharsPerRow" runat="server"> <INPUT id="hdnLeftMargin" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnLeftMargin" runat="server"> <INPUT id="hdnTopMargin" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnTopMargin" runat="server"> <INPUT id="hdnSessionUserId" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="hdnSessionUserId"
								runat="server">&nbsp; <INPUT id="hdnBottomMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnBottomMargin" runat="server"> <INPUT id="hdnRightMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnRightMargin" runat="server"> <INPUT id="hdnFormFeed" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="Y" name="hdnFormFeed" runat="server"> <INPUT id="DisplayType" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="VIEW" name="DisplayType" runat="server">&nbsp;</TD>
					</TR>
					<TR>
						<TD></TD>
						<TD style="WIDTH: 135px"></TD>
						<TD align="right">&nbsp;&nbsp;<asp:button id="cmdView" accessKey="v" runat="server" Width="80px" CssClass="inputbutton" Text="View Report"
								Height="20px"></asp:button>
							<INPUT class="inputButton" id="cmdConfig" style="WIDTH: 80px; HEIGHT: 20px" accessKey="f"
								onclick="configOnclick()" type="button" value="Configure" name="cmdConfig"> <INPUT class="inputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="c"
								onclick="cmdClearOnclick();" type="button" value="Clear" name="cmdClear"></TD>
					</TR>
				</table>
				<iframe id="RptFrame" style="DISPLAY: none; LEFT: 10px; WIDTH: 100%; POSITION: absolute; TOP: 510px; HEIGHT: 10px"
					name="RptFrame" width="100%" scrolling="yes"></iframe>
			</FORM>
		</DIV>
	</body>
</HTML>
