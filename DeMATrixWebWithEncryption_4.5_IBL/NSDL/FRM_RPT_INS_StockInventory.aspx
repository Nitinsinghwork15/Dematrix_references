<%@ Page language="c#" Codebehind="FRM_RPT_INS_StockInventory.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.FRM_RPT_INS_StockInventory" %>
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
		
		function addhandlers(f)
		{			
			if ( f.name == "txtLocationID" )
			{         
				f.onkeypress = new Function ("eventHandler('NUMBER','.')") ;				
			} 
		}
		function eventHandler(type, maskChars)
		{  		 
			switch(type)  
			{
				case "NUMBER":
					if ((event.keyCode >= 48 && event.keyCode <= 57) || event.keyCode == 46 )
					{// valid input char
						if (maskChars.length > 0) 
						mask(maskChars)	;								
					} 
					else
					{// invalid character
						event.keyCode = 0; 
					}
				break;
				case "STRING":
					// to upper 
					//alert("["+event.srcElement.id+"]");		
					if(event.keyCode >= 97 && event.keyCode <= 123)
					{	
						event.keyCode = event.keyCode - 97  + 65;
					}
					if (maskChars.length > 0) 
					mask(maskChars)	;
				break;	
			}			
			return;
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
				oArg.printedStationary = document.all("hdnPrintedStny").value ;
				oArg.bottomMargin = document.all("hdnBottomMargin").value ;				
				oArg.RightMargin = document.all("hdnRightMargin").value ;
				oArg.formFeed = document.all("hdnFormFeed").value  ;								
				oArg.DisplayType= document.all("DisplayType").value;							
				oArg.colPerLineMax = 100; 
				oArg.linesPerPageMax = 50 ;				
				oArg.topMarginMax  = 5;					 
				oArg.leftMarginMax = 5;	
				// new 		 			
				oArg.leftMarginMax = 15;													
				oArg.bottomMarginMax = 11 ;
				oArg.RightMarginMax = 15;
				
				
				oArg.colPerLineMin = 85; 
				oArg.linesPerPageMin = 75 ;				
				oArg.topMarginMin = 0;					 
				oArg.leftMarginMin = 0;							
				oArg.bottomMarginMin= 0 ;
				oArg.RightMarginMin = 0;				
							  								
				var oRetValue = window.showModalDialog("../core/POP_RPT_Config.aspx",oArg,"dialogWidth:400px;dialogHeight:300px");
				SetReportConfig(oRetValue);
				document.all("DisplayType").value=oRetValue.DisplayType;
			}
			else
			{
				oArgType.ExportType=document.all("ExportType").value;
				var oReturnValue= window.showModalDialog("../nsdl/RPT_ExportType.aspx",oArgType,"dialogWidth:400px;dialogHeight:300px");
				
				document.all("ExportType").value= oReturnValue.ExportType;
				document.all("DisplayType").value= oReturnValue.Download;
			}	  								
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
	function cmdClearOnclick()
		{
			document.all("txtLocationID").value  = "";
			document.all("txtLocationName").value  = "";
			document.all("ddlInstCodeSearch").selectedIndex  = 0;
		}
	
		</script>
</HEAD>
	<body language="javascript" onload="InitializeMenuArea()">
		<DIV style="Z-INDEX: 1; LEFT: 50px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 5px">
			<form id="RPT_CLI_INS_StockInventory" method="post" target="framex" runat="server">
				<table width="100%">
					<TR>
						<TD><asp:label id="lblTitle" runat="server" Width="213px" CssClass="pagetitle">Stock Inventory Report</asp:label></TD>
					</TR>
					<TR>
						<TD><asp:label id="lblMessage" runat="server" Width="131px" CssClass="LabelError"></asp:label></TD>
					</TR>
				</table>
				<TABLE id="Table1" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; BORDER-BOTTOM: 1px solid"
					cellSpacing="0" cellPadding="1" width="70%" border="0">
					<TR>
						<TD>Location
						</TD>
						<TD><INPUT class="inputtext" id="txtLocationID" onkeypress="addhandlers(txtLocationID)" style="WIDTH: 109px; HEIGHT: 20px"
								type="text" maxLength="6" size="12" runat="server">&nbsp;<INPUT class="inputbutton" id="Button1" style="WIDTH: 20px; HEIGHT: 20px" accessKey="cmdSearchLocation"
								onclick="cmdSearchLocation_onclick();" type="button" value="..." name="Button1" runat="server">&nbsp;
							<INPUT class="inputtext" id="txtLocationName" style="HEIGHT: 20px" readOnly type="text"
								maxLength="15" size="33" name="txtLocationID" runat="server"></TD>
					</TR>
					<TR>
						<TD>
							Instruction&nbsp;&nbsp;
						</TD>
						<TD><asp:dropdownlist id="ddlInstCodeSearch" runat="server" Width="216px" Height="20px"></asp:dropdownlist><INPUT id="hdnUserId" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="hdnUserId"
								runat="server"> <INPUT id="hdnPrintedStny" style="WIDTH: 18px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="Y" name="hdnPrintedStny" runat="server"> <INPUT id="hdnLinesPerPage" style="WIDTH: 19px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="70" name="hdnLinesPerPage" runat="server"> <INPUT id="hdnCharsPerRow" style="WIDTH: 18px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="80" name="hdnCharsPerRow" runat="server"> <INPUT id="hdnTopMargin" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="2" name="hdnTopMargin" runat="server"> <INPUT id="hdnLeftMargin" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="2" name="hdnLeftMargin" runat="server"> <INPUT id="hdnRightMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnRightMargin" runat="server"> <INPUT id="hdnBottomMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnBottomMargin" runat="server"><INPUT id="ExportType" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="PDF" name="ExportType" runat="server"> <INPUT id="DisplayType" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								name="DisplayType" runat="server" value="VIEW"></TD>
					</TR>
					<TR>
						<TD align="right" colSpan="2">
							<INPUT id="hdnFormFeed" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="Y" name="hdnFormFeed" runat="server"> <INPUT id="Hidden1" style="WIDTH: 27px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="70" name="hdnLinesPerPage" runat="server"> <INPUT id="Hidden2" style="WIDTH: 25px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="85" name="hdnCharsPerRow" runat="server">&nbsp;
							<asp:checkbox id="chkTextFile" runat="server" Width="68px" Text="Text File" Checked="True"></asp:checkbox>
							<INPUT class="inputButton" id="cmdView" style="WIDTH: 80px; HEIGHT: 20px" accessKey="v"
								type="button" value="View Report" name="cmdView" runat="server"> <INPUT class="inputButton" id="cmdConfig" style="WIDTH: 80px; HEIGHT: 20px" accessKey="f"
								onclick="configOnclick()" type="button" value="Configure" name="cmdConfig"> <INPUT class="inputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="C"
								onclick="cmdClearOnclick();" type="button" value="Clear" name="cmdClear"></TD>
					</TR>
				</TABLE>
				<iframe style="DISPLAY: none; WIDTH: 300px; HEIGHT: 40px" name="framex"></iframe>
			</form>
		</DIV>
	</body>
</HTML>
