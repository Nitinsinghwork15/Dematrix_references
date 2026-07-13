<%@ Page language="c#" Codebehind="FRM_RPT_INS_InstructionRejectionMemo.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.Reports.FRM_RPT_INS_InstructionRejectionMemo" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>FRM_RPT_INS_InstructionRejectionMemo</title>
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="../css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="../css/menu.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../../core/scripts/maskcontrols.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../../cdsl/scripts/util.js"></SCRIPT>
		<script language="javascript">
		
		function OptProcessRejection_onClick()
		{
			document.all("OptCounterRejection").checked = false;
			document.all("pnlClientId").style.display = "none";
			
		}
		function OptCounterRejection_onClick()
		{
			document.all("OptProcessRejection").checked = false;
			document.all("pnlClientId").style.display = "inline";
		}
		

		function cmdClear_onclick()
		{
			document.all("txtBranch").value = "";									
			document.all("txtToDate").value = "dd/mm/yyyy";	
			document.all("txtFromDate").value = "dd/mm/yyyy";
			document.all("lstInstructionType").selectedIndex  = 0 ;									
			document.all("txtClientIdFrom").value = "";									 
			document.all("txtClientIdTo").value = "";									 
			return ;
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
							
				var oRetValue = window.showModalDialog("../../core/POP_RPT_Config.aspx",oArg,"dialogWidth:400px;dialogHeight:300px");		  								
				SetReportConfig(oRetValue);	
				document.all("DisplayType").value=oRetValue.DisplayType ;
		}
		function addhandlers(f)
		{
			for(var i = 0; i < f.length; i++)
			{
				var e = f[i];      
				if (e.name == "txtFromDate"
						|| e.name == "txtToDate"
						) 
				{   
					e.onkeydown = new Function("date_onkeydown();");	
				} 
				else if (e.name == "txtBranch"
						|| e.name == "txtFromRefNo"
						|| e.name == "txtToRefNo")
				{
					e.onkeypress = new Function ("eventHandler('SLIP')");	
				}       
				else
				{
					e.onkeypress = new Function ("eventHandler('STRING')");	
				} 
			}
			return true;
		}
		function cmdSearchBranch_onclick()
		{
		var oArg = null;
		var retVal = window.showModalDialog("../FrameBranchHelpList.htm",oArg);			
		if (retVal != null)
			{				
				document.all("txtBranch").value =retVal.BranchCode;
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
				retVal = isDate(sFromDate,"dd/MM/yyyy") 
					&& isDate(sToDate,"dd/MM/yyyy");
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
			
		function cmdSearchClientTo_OnClick(Dest,Type)
		{ 
			var retVal; 			
			var oArg = new Object();
			if (Type != "CM") 
				Type = "NonCM";
			oArg.AcctType=Type;
			retVal = window.showModalDialog("../FrameBOClientHelpList.htm",oArg); 
			if (retVal != null && Dest == "FROM")
				document.all("txtClientIdTo").value=retVal.ClientId.substring(8,16);
			return;
			 
			
		}
		
		function cmdSearchClient_OnClick(Dest,Type)
		{ 
			var retVal; 			
			var oArg = new Object();
			if (Type != "CM") 
				Type = "NonCM";
			oArg.AcctType=Type;
			retVal = window.showModalDialog("../FrameBOClientHelpList.htm",oArg); 
			if (retVal != null && Dest == "FROM")
				document.all("txtClientIdFrom").value=retVal.ClientId.substring(8,16);
			return;
			 
		}
		
		function body_onload()
		{
			var businessDate = window.parent.parent.frames("Header").document.all('lblcdslBusinessDate').innerText;
			var mDpId = window.parent.parent.frames("Header").document.all('lblCDSLDpId').innerText;
	
			document.all("txtFromClientDPID").value =  mDpId ;
			document.all("txtToClientDPID").value =  mDpId ;
		//	document.all("txtRecievedOnFrom").value =  businessDate ;
		//	document.all("txtRecievedOnTo").value= businessDate;
			document.all("hdnFromDPID").value =  mDpId ;
			document.all("hdnToCliDpID").value =  mDpId ;
			
			if(document.all("txtFromDate").value == "dd/mm/yyyy")
			{
				document.all("txtFromDate").value =  businessDate;
				document.all("txtToDate").value= businessDate;
			}
			document.all("OptProcessRejection").checked =true;
			OptProcessRejection_onClick();
			
		}
		
		</script>
	</HEAD>
	<body onload="addhandlers(document.all);body_onload()">
		<form id="FRM_RPT_INS_InstructionRejectionMemo" method="post" runat="server">
			<table>
				<TR>
					<TD colSpan="2"><asp:label id="lblTitle" runat="server" CssClass="pagetitle" Width="192px">Instruction rejection Memo</asp:label></TD>
					<TD><asp:label id="lblMessage" runat="server" Width="131px" ForeColor="Red"></asp:label></TD>
				</TR>
			</table>
			<table>
				<tr>
					<td style="WIDTH: 99px" width="99">Branch</td>
					<td colSpan="2"><asp:textbox id="txtBranch" tabIndex="1" runat="server" CssClass="inputtext" MaxLength="2" Height="20px"></asp:textbox>&nbsp;<INPUT class="inputbutton" id="cmdSearchBranch" style="WIDTH: 24px; HEIGHT: 20px" onclick="cmdSearchBranch_onclick();"
							type="button" value="..."></td>
				</tr>
				<tr>
					<td style="WIDTH: 99px">Instruction</td>
					<td colSpan="2"><SELECT id="lstInstructionType" style="WIDTH: 132px" name="Select1" runat="server"></SELECT>&nbsp;<INPUT id="hdnSessionUserId" style="WIDTH: 11px; HEIGHT: 19px" type="hidden" size="1" name="hdnSessionUserId"
							runat="server"></td>
				</tr>
				<tr>
					<td style="WIDTH: 99px">Rejection Type</td>
					<td colSpan="2"><INPUT id="OptProcessRejection" onclick="OptProcessRejection_onClick();" type="radio" CHECKED
							value="OptRejectionType" name="OptProcessRejection" runat="server">Process <INPUT id="OptCounterRejection" onclick="OptCounterRejection_onClick();" type="radio" value="OptRejectionType"
							name="OptCounterRejection" runat="server">&nbsp;Counter</td>
				</tr>
				<tr>
					<td style="WIDTH: 99px">From Date</td>
					<td style="WIDTH: 250px" width="250"><INPUT class="inputtext" id="txtFromDate" style="WIDTH: 77px; HEIGHT: 20px" type="text"
							maxLength="10" size="7" value="dd/mm/yyyy" name="txtFromDate" runat="server">&nbsp;
						<DIV style="DISPLAY: inline; WIDTH: 9px; COLOR: red; HEIGHT: 15px" ms_positioning="FlowLayout">*</DIV>
						&nbsp;To <INPUT class="inputtext" id="txtToDate" style="WIDTH: 76px; HEIGHT: 20px" type="text" maxLength="10"
							size="7" value="dd/mm/yyyy" name="txtToDate" runat="server">
						<DIV style="DISPLAY: inline; WIDTH: 9px; COLOR: red; HEIGHT: 15px" ms_positioning="FlowLayout">*</DIV>
					</td>
					<td>&nbsp;
					</td>
				</tr>
				<TR id="pnlClientId">
					<TD style="WIDTH: 99px">Client Id</TD>
					<TD style="WIDTH: 250px"><INPUT class="inputtext" id="txtFromClientDPID" style="WIDTH: 70px; HEIGHT: 20px" readOnly
							type="text" maxLength="16" size="6" name="txtFromClientDPID" runat="server" disabled>&nbsp;<INPUT class="InputText" id="txtClientIdFrom" style="WIDTH: 107px; HEIGHT: 20px" type="text"
							maxLength="8" size="8" name="txtClientIdFrom" runat="server">&nbsp;<INPUT class="InputButton" id="cmdFromSearchClient" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchClient_OnClick('FROM','ALL');"
							type="button" value="..." name="Button2">&nbsp;To
					</TD>
					<td><INPUT class="inputtext" id="txtToClientDPID" style="WIDTH: 70px; HEIGHT: 20px" readOnly
							type="text" maxLength="16" size="6" name="txtToClientDPID" runat="server" disabled>&nbsp;<INPUT class="InputText" id="txtClientIdTo" style="WIDTH: 107px; HEIGHT: 20px" type="text"
							maxLength="8" size="8" name="txtClientIdTo" runat="server">&nbsp;<INPUT class="InputButton" id="cmdToSearchClient" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchClientTo_OnClick('FROM','ALL');"
							type="button" value="..." name="cmdToSearchClient"></td>
				</TR>
				<tr>
					<td align="right" colSpan="3"><INPUT id="hdnToCliDpID" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="0" name="hdnToCliDpID" runat="server"><INPUT id="hdnFromDPID" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
							value="0" name="hdnFromDPID" runat="server"><INPUT id="hdnBottomMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="0" name="hdnBottomMargin" runat="server"> <INPUT id="hdnRightMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="0" name="hdnRightMargin" runat="server"><INPUT id="hdnFormFeed" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
							value="Y" name="hdnFormFeed" runat="server">&nbsp;<INPUT id="DisplayType" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
							value="Y" name="DisplayType" runat="server"> <INPUT id="hdnTopMargin" style="WIDTH: 17px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="0" name="hdnTopMargin" runat="server"> <INPUT id="hdnCharsPerRow" style="WIDTH: 27px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="80" name="hdnCharsPerRow" runat="server"> <INPUT id="hdnPrintedStny" style="WIDTH: 24px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="Y" name="hdnPrintedStny" runat="server"> <INPUT id="hdnLinesPerPage" style="WIDTH: 29px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="70" name="hdnLinesPerPage" runat="server"> <INPUT id="hdnLeftMargin" style="WIDTH: 21px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="0" name="hdnLeftMargin" runat="server">&nbsp;
						<asp:button id="cmdView" accessKey="V" runat="server" CssClass="inputbutton" Width="80px" Height="20px"
							Text="View Report"></asp:button>&nbsp;<INPUT class="inputButton" id="cmdConfig" style="WIDTH: 80px; HEIGHT: 20px" accessKey="F"
							onclick="configOnclick()" type="button" value="Configure" name="cmdConfig"> <INPUT class="inputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="C"
							onclick="cmdClear_onclick()" type="button" value="Clear" name="cmdClear">
					</td>
				</tr>
			</table>
		</form>
	</body>
</HTML>
