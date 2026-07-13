<%@ Page language="c#" Codebehind="FRM_RPT_FA_OutstandingCumValuation.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.FRM_RPT_FA_OutstandingCumValuation" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>FRM_RPT_FA_OutstandingCumValuation</title>
		<meta content="Microsoft Visual Studio .NET 7.1" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<script language="javascript">
		function configOnclick() 
  		{
			var oArg = new Object();		
			// default values  		
			var oArgType= new Object();	
				
			if(document.all("chkTextFile").checked)
			{						
				oArg.topMargin   = document.all("hdnTopMargin").value ;
				oArg.leftMargin  = document.all("hdnLeftMargin").value  ;
				oArg.colPerLine  = document.all("hdnCharsPerRow").value ;
				oArg.linesPerPage= document.all("hdnLinesPerPage").value  ;																												
				oArg.bottomMargin = document.all("hdnBottomMargin").value ;				
				oArg.RightMargin = document.all("hdnRightMargin").value ;
				oArg.formFeed = document.all("hdnFormFeed").value  ;								
				oArg.printedStationary = document.all("hdnPrintedStny").value ;						
					
			  //max value 
				oArg.charsPerRow = 90; 
				oArg.linesPerPageMax = 75;				
				oArg.topMarginMax  = 15;			
			
				
				oArg.leftMarginMax = 15;													
				oArg.bottomMarginMax = 11 ;
				oArg.RightMarginMax = 15;
				
			 //min value 
				oArg.charsPerRow = 1; 
				oArg.linesPerPageMin = 75;				
				oArg.topMarginMin  = 5;					 
			     //new 
				oArg.leftMarginMin = 5;													
				oArg.bottomMarginMin= 0 ;
				oArg.RightMarginMin = 0;				
				var oRetValue = window.showModalDialog("../core/POP_RPT_Config.aspx",oArg,"dialogWidth:400px;dialogHeight:300px");
				SetReportConfig(oRetValue);
				}
			else
			{
				oArgType.ExportType=document.all("ExportType").value;
				var oReturnValue= window.showModalDialog("../nsdl/RPT_ExportType.aspx",oArgType,"dialogWidth:400px;dialogHeight:300px");
				SetReportConfig(oRetValue);
				//SetReportTypeConfig(oReturnValue);
				document.all("ExportType").value= oReturnValue.ExportType;
				document.all("DisplayType").value= oReturnValue.Download;
			}
		}
		function cmdClear_Onclick()
		{
			document.all("txtFromClientId").value="";
			document.all("txtToClientId").value="";
			document.all("txtBussinessDate").value="dd/mm/yyyy";
			document.all("txtAsonDate").value="dd/mm/yyyy";
			document.all("txtBranch").value=""; 
		}
		
		function cmdBranchSearch_onClick()
		{
		var oArg = null;
		var retVal = window.showModalDialog("FrameBranchHelpList.htm",oArg);			
		if (retVal != null)
			{				
				document.all("txtBranch").value =retVal.BranchCode;
			}
		}


		function addhandlers(f)
		{
		for(var i = 0; i < f.length; i++){
         var e = f[i];      
         
        // Dates      
               if (e.name == "txtBussinessDate" ||  
				 e.name == "txtAsonDate") 
			{        
				//old event e.onkeypress = new Function ("eventHandler('DATE')") ;		
				e.onkeydown = new Function("date_onkeydown();");								
			}        
 		 else if (e.name == "txtFromClientId" ||
		 e.name == "txtToClientId" || e.name == "txtGroupId")
			{        
				e.onkeypress = new Function ("eventHandler('NUMBER')") ;
			}    
		}  
		 return true ;
	}
		
	function enableGroupID()
	{
		var sReportFor;
		var sGroupCmd;
		sReportFor = document.all("optClientsGrouped");
		sGroupCmd = document.all("cmdGroupIdSearch");
		sGroup = document.all("txtGroupId");
		if (sReportFor.checked == true)
		{
			sGroup.readOnly = false;
			sGroupCmd.disabled=false;
			
		}
		else
		{
			sGroup.readOnly = true;
			sGroupCmd.disabled=true;
			sGroup.value = "";
			
		}
			
	}
	function submitMe()
	{ 
	 if(document.all("optClientsGrouped").checked==true && document.all("txtGroupId").value=="")
	 {
	  alert("Please enter group id, if group is selected");
	  return false;
	 }
	 return true;
	}
	function cmdGroupIdSearch_onclick()
	{
		var oArg = null;
		var retVal = window.showModalDialog("FrameGroupHelpList.htm",oArg);			
		if (retVal != null)
		{						
			document.all("txtGroupId").value = retVal.GroupId;		
		}
	}
	function showHideGroupRow()
	{
		if(document.all("chkReportFormat").checked==true)
			document.all("trGroup").style.display='inline';
		else
			document.all("trGroup").style.display='none';
	}
	function body_onload()
	{
		var businessdate = window.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;
		if(document.all("txtAsonDate").value=="dd/mm/yyyy")
		{
			document.all("txtAsonDate").value =businessdate ;
		}
	}
		</script>
	</HEAD>
	<body language="javascript" onload="body_onload();InitializeMenuArea();addhandlers(document.all);enableGroupID();">
		<DIV style="LEFT: 50px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 5px; HEIGHT: 179px">
			<form id="Form1" method="post" runat="server">
				<table>
					<TR>
						<TD><asp:label id="lblTitle" runat="server" CssClass="pagetitle" Width="264px" BackColor="Transparent"> Outstanding Cum Valuation</asp:label></TD>
					</TR>
					<TR>
						<TD><asp:label id="lblMessage" runat="server" CssClass="LabelError" Width="131px"></asp:label></TD>
					</TR>
				</table>
				<TABLE id="Table1" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; WIDTH: 648px; BORDER-BOTTOM: 1px solid; HEIGHT: 164px"
					cellSpacing="0" cellPadding="1" border="0">
					<TR>
						<TD style="HEIGHT: 15px" colSpan="3"><asp:radiobutton id="RdAllClients" runat="server" Checked="True" GroupName="ALLClient" Text="All Clients"></asp:radiobutton>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 
							&nbsp;&nbsp;
							<asp:radiobutton id="RdHavingOutstandingOnly" runat="server" GroupName="ALLClient" Text="Clients Having Outstanding"></asp:radiobutton>&nbsp;</TD>
					</TR>
					<TR>
						<TD style="WIDTH: 115px; HEIGHT: 17px">Branch Code</TD>
						<TD style="HEIGHT: 17px"><INPUT class="inputText" id="txtBranch" style="WIDTH: 110px; HEIGHT: 20px" type="text"
								maxLength="6" size="6" name="txtBranch" runat="server">&nbsp;<INPUT class="inputbutton" id="cmdSearchBranchCode" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdBranchSearch_onClick();"
								type="button" value="..." name="cmdSearchBranchCode"></TD>
					</TR>
					<TR>
						<TD style="WIDTH: 115px; HEIGHT: 20px">Financial Date</TD>
						<TD style="HEIGHT: 20px">
							<P><INPUT class="InputText" id="txtBussinessDate" style="WIDTH: 80px; HEIGHT: 20px" type="text"
									maxLength="10" size="8" value="dd/mm/yyyy" name="txtBussinessDate" runat="server">&nbsp; 
								As on Date&nbsp;<INPUT class="InputText" id="txtAsonDate" style="HEIGHT: 20px" type="text" maxLength="10"
									size="12" value="dd/mm/yyyy" name="txtAsonDate" runat="server">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</P>
						</TD>
					<TR>
						<TD style="WIDTH: 115px; HEIGHT: 16px">From Client ID
						</TD>
						<TD style="HEIGHT: 16px">
							<P><INPUT class="inputText" id="txtFromDPId" style="WIDTH: 81px; HEIGHT: 20px" readOnly type="text"
									maxLength="8" size="8" name="txtFromDPId" runat="server"><INPUT class="inputText" id="txtFromClientId" style="WIDTH: 81px; HEIGHT: 20px" type="text"
									maxLength="8" onchange="addZerosToLeft(this);CopyTo(this.value,'txtToClientId')" size="8" name="txtFromClientId" runat="server">
								&nbsp;&nbsp;&nbsp;To&nbsp; <INPUT class="inputText" id="txtToDPId" style="WIDTH: 85px; HEIGHT: 20px" readOnly type="text"
									maxLength="8" size="8" name="txtToDPId" runat="server"><INPUT class="inputText" id="txtToClientId" style="WIDTH: 88px; HEIGHT: 20px" type="text"
									maxLength="8" onchange="addZerosToLeft(this);" size="9" name="txtToClientId" runat="server">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</P>
						</TD>
					</TR>
					<TR id="trGroup">
						<TD style="WIDTH: 115px">Group</TD>
						<TD>
							<INPUT id="optClientsAll" onclick="enableGroupID();" type="radio" CHECKED value="optClientsAll"
								name="optGroup" runat="server">
							<DIV style="DISPLAY: inline" ms_positioning="FlowLayout">All &nbsp;</DIV>
							<INPUT id="optClientsNonGrouped" dataSrc="optClientsNonGrouped" onclick="enableGroupID();"
								type="radio" value="optClientsNonGrouped" name="optGroup" runat="server">
							<DIV style="DISPLAY: inline" ms_positioning="FlowLayout">Non Grouped
							</DIV>
							&nbsp;<INPUT id="optClientsGrouped" onclick="enableGroupID();" type="radio" value="optClientsGrouped"
								name="optGroup" runat="server">
							<DIV style="DISPLAY: inline" ms_positioning="FlowLayout">Grouped</DIV>
							&nbsp; <span>Group ID <INPUT class="inputtext" id="txtGroupId" style="WIDTH: 76px; HEIGHT: 20px" readOnly type="text"
									maxLength="7" size="7" name="txtGroupId" runat="server">&nbsp;<INPUT class="InputButton" id="cmdGroupIdSearch" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdGroupIdSearch_onclick();"
									type="button" value="..." name="cmdGroupIdSearch" disabled> </span>
						</TD>
					</TR>
					<TR>
						<TD align="right" colSpan="2">
							<asp:checkbox id="chkReportFormat" runat="server" Width="256px" Text="Report Format with Group"
								OnCheck="showHideGroupRow();"></asp:checkbox><INPUT id="hdnLeftMargin" style="WIDTH: 14px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnLeftMargin" runat="server"> <INPUT id="hdnLinesPerPage" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="75" name="hdnLinesPerPage" runat="server"> <INPUT id="hdnPrintedStny" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="N" name="hdnPrintedStny" runat="server"> <INPUT id="hdnCharsPerRow" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="90" name="hdnCharsPerRow" runat="server"> <INPUT id="hdnTopMargin" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="2" name="hdnTopMargin" runat="server"> <INPUT id="hdnBottomMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnBottomMargin" runat="server"> <INPUT id="hdnRightMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnRightMargin" runat="server"> <INPUT id="hdnFormFeed" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="Y" name="hdnFormFeed" runat="server">
							<asp:checkbox id="chkTextFile" runat="server" Width="68px" Text="Text File" Enabled="False"></asp:checkbox>
							<asp:button id="cmdView" accessKey="V" runat="server" CssClass="inputbutton" Width="80px" Text="View Report"
								Height="20px"></asp:button>
							<INPUT class="inputButton" id="cmdConfig" style="WIDTH: 80px; HEIGHT: 20px" accessKey="F"
								onclick="configOnclick()" type="button" value="Configure" name="cmdConfig"> <INPUT id="ExportType" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								name="ExportType" runat="server" value="PDF"> <INPUT class="inputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="C"
								onclick="cmdClear_Onclick()" type="button" value="Clear" name="cmdClear"><INPUT id="DisplayType" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="Y" name="DisplayType" runat="server"></TD>
					</TR>
				</TABLE>
			</form>
		</DIV>
	</body>
</HTML>
