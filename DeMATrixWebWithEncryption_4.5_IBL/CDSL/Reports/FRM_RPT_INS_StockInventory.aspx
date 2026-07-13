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
		<LINK href="../css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="../css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../../core/scripts/maskcontrols.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../../nsdl/scripts/util.js"></SCRIPT>
		<script language="javascript">
	function cmdClear_onclick()	
		{
		document.all("txtLocationID").value = "";
		document.all("ddlInstCodeSearch").selectedIndex = 0;
		}	
	function configOnclick() 
		{
			var oArg = new Object();		 								
				oArg.topMargin = document.all("hdnTopMargin").value 
				oArg.leftMargin = document.all("hdnLeftMargin").value  
				oArg.colPerLine = document.all("hdnCharsPerRow").value 
				oArg.linesPerPage  = document.all("hdnLinesPerPage").value  
				if (document.all("hdnPrintedStny").checked)
					oArg.printedStationary   =  "Y";
				else 
					oArg.printedStationary   =  "N";
												
				oArg.colPerLineMax = 90; 
				oArg.linesPerPageMax = 75 ;				
				oArg.topMarginMax  = 5;					 
				oArg.leftMarginMax = 5;	
				
				oArg.colPerLineMin = 90; 
				oArg.linesPerPageMin = 75 ;				
				oArg.topMarginMin = 1;					 
				oArg.leftMarginMin = 1;							
							  								
				var oRetValue = window.showModalDialog("../../core/POP_RPT_Config.aspx",oArg,"dialogWidth:400px;dialogHeight:300px");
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

function cmdSearchLocation_onclick()
{
	var sUserId;
	sUserId = document.all("hdnUserId").value;
	var retVal;
	retVal = window.showModalDialog("../../Core/frameLocationHelpList.htm"); 
	if(retVal == null)
		return;
	document.all("txtLocationId").value=retVal.LocationId;
	//document.all("txtLocationName").value=retVal.LocationName;
}
		</script>
	</HEAD>
	<body>
		<form id="RPT_CLI_INS_StockInventory" method="post" target="RptFrame" runat="server">
			<TABLE id="Table1" style="BORDER-RIGHT: #000000 1px solid; BORDER-TOP: #000000 1px solid; Z-INDEX: 101; LEFT: 8px; BORDER-LEFT: #000000 1px solid; BORDER-BOTTOM: #000000 1px solid; POSITION: absolute; TOP: 8px" cellSpacing="0" cellPadding="0" width="90%" border="0">
				<TR>
					<TD colSpan="3"><asp:label id="lblTitle" runat="server" Width="213px" CssClass="pagetitle" BackColor="PapayaWhip">Stock Inventory Report</asp:label></TD>
					<TD align="right" colSpan="1"><asp:label id="lblMessage" runat="server" Width="131px" CssClass="LabelError"></asp:label></TD>
				</TR>
				<TR>
					<TD style="HEIGHT: 24px">
						<P>Location :</P>
					</TD>
					<TD style="HEIGHT: 24px"><INPUT class="inputtext" id="txtLocationID" style="WIDTH: 160px; HEIGHT: 20px" type="text" maxLength="50" size="21" runat="server">&nbsp;<INPUT class="inputbutton" id="Button1" style="WIDTH: 20px; HEIGHT: 20px" accessKey="cmdSearchLocation" onclick="cmdSearchLocation_onclick();" type="button" value="..." name="Button1" runat="server"></TD>
					<TD style="HEIGHT: 24px">Instruction Type :<asp:dropdownlist id="ddlInstCodeSearch" runat="server" Width="110px" Height="20px"></asp:dropdownlist>&nbsp;
						<INPUT id="hdnUserId" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="hdnUserId" runat="server"></TD>
					<TD style="HEIGHT: 24px"><asp:checkbox id="chkTextFile" runat="server" Width="68px" Text="Text File" Enabled="False" Checked="True"></asp:checkbox></TD>
				</TR>
				<TR>
					<TD></TD>
					<TD colSpan="3">&nbsp;&nbsp;&nbsp; <INPUT id="hdnLeftMargin" style="WIDTH: 21px; HEIGHT: 19px" type="hidden" maxLength="2" size="1" value="2" name="hdnLeftMargin" runat="server">
						<INPUT id="hdnLinesPerPage" style="WIDTH: 29px; HEIGHT: 19px" type="hidden" maxLength="2" size="1" value="75" name="hdnLinesPerPage" runat="server">
						<INPUT id="hdnPrintedStny" style="WIDTH: 24px; HEIGHT: 19px" type="hidden" maxLength="2" size="1" value="N" name="hdnPrintedStny" runat="server">
						<INPUT id="hdnCharsPerRow" style="WIDTH: 27px; HEIGHT: 19px" type="hidden" maxLength="2" size="1" value="80" name="hdnCharsPerRow" runat="server">
						<INPUT id="hdnTopMargin" style="WIDTH: 25px; HEIGHT: 19px" type="hidden" maxLength="2" size="1" value="2" name="hdnTopMargin" runat="server">
						<INPUT class="inputButton" id="cmdView" style="WIDTH: 90px; HEIGHT: 20px" type="button" value="View Report" name="cmdView" runat="server">&nbsp;
						<INPUT class="inputButton" id="cmdConfig" style="WIDTH: 90px; HEIGHT: 20px" onclick="configOnclick()" type="button" value="Configure" name="cmdConfig">&nbsp;
						<INPUT class="inputButton" id="cmdClear" style="WIDTH: 90px; HEIGHT: 20px" accessKey="C" type="button" value="Clear" name="cmdClear"></TD>
				</TR>
			</TABLE>
		</form>
	</body>
</HTML>
