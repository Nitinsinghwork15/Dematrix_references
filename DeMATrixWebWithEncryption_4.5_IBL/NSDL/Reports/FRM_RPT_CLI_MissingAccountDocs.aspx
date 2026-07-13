<%@ Page language="c#" Codebehind="FRM_RPT_CLI_MissingAccountDocs.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.Reports.FRM_RPT_CLI_MissingAccountDocs" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>FRM_RPT_CLI_MissingAccountDocs</title>
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="../css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="../css/menu.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../../core/scripts/maskcontrols.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../../nsdl/scripts/util.js"></SCRIPT>
		<script language="javascript">
		function cmdClearOnclick()
		{
			document.all("txtBranch").value = "";
			document.all("txtFromRefNo").value = "";
			document.all("txtToRefNo").value = "";
			document.all("txtToDate").value = "dd/mm/yyyy";
			document.all("txtFromDate").value = "dd/mm/yyyy";
		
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
				oArg.bottomMargin = document.all("hdnBottomMargin").value ;				
				oArg.RightMargin = document.all("hdnRightMargin").value ;
				oArg.formFeed = document.all("hdnFormFeed").value  ;
				oArg.DisplayType= document.all("DisplayType").value;								
				if (document.all("hdnPrintedStny").checked)
					oArg.printedStationary   =  "Y";
				else 
					oArg.printedStationary   =  "N";
				///oArg.printedStationaryMax = 'N' ;
				oArg.topMarginMax  = 10;
				oArg.leftMarginMax = 10;			
				
				oArg.colPerLineMin = 90; 
				oArg.linesPerPageMin = 70 ;				
				///oArg.printedStationaryMax = 'N' ;
				oArg.topMarginMin  = 0;
				oArg.leftMarginMin = 0;							
				var oRetValue = window.showModalDialog("../../core/POP_RPT_Config.aspx",oArg,"dialogWidth:400px;dialogHeight:300px");
				SetReportConfig(oRetValue); 
				document.all("DisplayType").value=oRetValue.DisplayType;
			}
			else
			{
				oArgType.ExportType=document.all("ExportType").value;
				var oReturnValue= window.showModalDialog("../../nsdl/RPT_ExportType.aspx",oArgType,"dialogWidth:400px;dialogHeight:300px");
				//SetReportConfig(oRetValue);
				//SetReportConfig(oReturnValue);
				//SetReportTypeConfig(oReturnValue);
				
				document.all("ExportType").value= oReturnValue.ExportType;
				document.all("DisplayType").value= oReturnValue.Download;
				
				//document.all("ExportType").value = "EXCEL";
				//alert(document.all("ExportType").value);	
			}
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
				if (e.name == "txtFromRefNo" 
					|| e.name == "txtToRefNo" 
					|| e.name == "txtBranch" 
					)
				{   
					e.onkeypress = new Function ("eventHandler('NUMBER')");		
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
				
				if(sFromDate == "dd/mm/yyyy" && sToDate =="dd/mm/yyyy")
				{
					alert("Enter date range");
					retVal = false;
					return(retVal);
				}
				
				if (sFromDate !="dd/mm/yyyy" && sToDate !="dd/mm/yyyy")
				{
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
				}
				else
				{
					retVal = true;
				}
				return(retVal);
			}
		</script>
	</HEAD>
	<body onload="addhandlers(document.all)" MS_POSITIONING="GridLayout">
		<form id="FRM_RPT_CLI_MissingAccountDocs" method="post" target="framex" runat="server">
			<table>
				<tr>
					<td>
						<asp:label id="lblTitle" runat="server" Width="264px" CssClass="pagetitle" BackColor="Transparent">Missing Account Documents</asp:label></td>
				</tr>
				<tr>
					<td>
						<asp:Label id="lblMessage" runat="server" Width="131px"></asp:Label></td>
				</tr>
			</table>
			<table style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; BORDER-BOTTOM: 1px solid">
				<tr>
					<td>Branch&nbsp;</td>
					<td colSpan="3">
						<asp:textbox id="txtBranch" tabIndex="1" runat="server" CssClass="inputtext" Width="74px" MaxLength="6"
							Height="20px"></asp:textbox>
						<INPUT class="inputbutton" id="cmdSearchBranch" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchBranch_onclick();"
							type="button" value="..." tabIndex="2"></td>
				</tr>
				<TR>
					<TD>Acct ID&nbsp;From</TD>
					<TD><asp:textbox id="txtFromRefNo" onchange="CopyTo(this.value,'txtToRefNo');" tabIndex="3" runat="server"
							Height="20px" Columns="14" MaxLength="6" CssClass="inputtext" Width="105px"></asp:textbox></TD>
					<TD>To</TD>
					<TD>
						<asp:textbox id="txtToRefNo" tabIndex="4" runat="server" Height="20px" Columns="14" MaxLength="6"
							CssClass="inputtext" Width="105px"></asp:textbox></TD>
				</TR>
				<TR>
					<TD>Date From</TD>
					<TD>
						<INPUT class="inputtext" id="txtFromDate" style="WIDTH: 75px; HEIGHT: 20px" type="text"
							maxLength="10" value="dd/mm/yyyy" name="Text1" runat="server" tabIndex="5"><FONT color="red">*</FONT></TD>
					<TD>To</TD>
					<TD>
						<INPUT class="inputtext" id="txtToDate" style="WIDTH: 75px; HEIGHT: 20px" type="text" maxLength="10"
							value="dd/mm/yyyy" name="Text2" runat="server" tabIndex="6"><FONT color="red">*</FONT></TD>
				</TR>
				<TR>
					<TD align="right" colSpan="4">&nbsp;&nbsp;&nbsp;&nbsp; <INPUT id="hdnBottomMargin" style="WIDTH: 14px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="0" name="hdnBottomMargin" runat="server"> <INPUT id="hdnRightMargin" style="WIDTH: 12px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="0" name="hdnRightMargin" runat="server"> <INPUT id="hdnFormFeed" style="WIDTH: 14px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
							value="Y" name="hdnFormFeed" runat="server" DESIGNTIMEDRAGDROP="98">&nbsp; <INPUT id="hdnLeftMargin" style="WIDTH: 21px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="2" name="hdnLeftMargin" runat="server"> <INPUT id="hdnLinesPerPage" style="WIDTH: 29px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="75" name="hdnLinesPerPage" runat="server"> <INPUT id="hdnPrintedStny" style="WIDTH: 24px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="N" name="hdnPrintedStny" runat="server"> <INPUT id="hdnCharsPerRow" style="WIDTH: 27px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="80" name="hdnCharsPerRow" runat="server"> <INPUT id="hdnTopMargin" style="WIDTH: 25px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="2" name="hdnTopMargin" runat="server"><INPUT id="ExportType" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
							value="PDF" name="ExportType" runat="server"> <INPUT id="DisplayType" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
							name="DisplayType" runat="server" value="VIEW"> <INPUT id="chkTextFile" type="checkbox" name="chkTextFile" runat="server" tabIndex="7">
						<DIV style="DISPLAY: inline; WIDTH: 58px; HEIGHT: 15px" ms_positioning="FlowLayout">Text 
							File&nbsp;&nbsp;</DIV>
						<asp:button id="cmdView" accessKey="v" runat="server" CssClass="inputbutton" Width="80px" Height="20px"
							Text="View Report" tabIndex="8"></asp:button>
						<INPUT class="inputButton" id="cmdConfig" style="WIDTH: 80px; HEIGHT: 20px" accessKey="f"
							onclick="configOnclick()" type="button" value="Configure" name="cmdConfig" tabIndex="9">
						<INPUT class="inputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="C"
							onclick="cmdClearOnclick()" type="button" value="Clear" name="&#9;" tabIndex="10"></TD>
				</TR>
			</table>
		</form>
		<iframe name="framex" style="DISPLAY:none; Z-INDEX:101; LEFT:12px; WIDTH:300px; POSITION:absolute; TOP:167px; HEIGHT:55px">
		</iframe>
	</body>
</HTML>
