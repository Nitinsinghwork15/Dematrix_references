<%@ Page language="c#" Codebehind="FRM_RPT_CLI_MissingAccountDocs.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.Reports.FRM_RPT_CLI_MissingAccountDocs" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>FRM_RPT_CLI_MissingAccountDocs</title>
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="../css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="../css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="../css/menu.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../../core/scripts/maskcontrols.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../../nsdl/scripts/util.js"></SCRIPT>
		<script language="javascript">		
		function cmdClear_onclick()
		{
			document.all("txtBranch").value = "" ;
			document.all("txtFromRefNo").value = "" ;
			document.all("txtToRefNo").value = "" ;
			document.all("txtFromDate").value = "dd/mm/yyyy" ;
			document.all("txtToDate").value = "dd/mm/yyyy" ;
			return ;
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
				oArg.printedStationary  = document.all("hdnPrintedStny").value ;
												
				oArg.colPerLineMax = 90; 
				oArg.linesPerPageMax = 70 ;				
				oArg.topMarginMax  = 10;					 
				oArg.leftMarginMax = 10;	
					oArg.colPerLineMin = 90; 
				oArg.linesPerPageMin = 7 ;				
				oArg.topMarginMin = 0 ;					 
				oArg.leftMarginMin = 0 ;
				
										
							  								
				var oRetValue = window.showModalDialog("../../core/POP_RPT_Config.aspx",oArg,"dialogWidth:400px;dialogHeight:300px");
				//SetReportConfig(oRetValue); 
				document.all("DisplayType").value=oRetValue.DisplayType ;
				/*
				document.all("hdnTopMargin").value = oRetValue.topMargin ;
					document.all("hdnLeftMargin").value = oRetValue.leftMargin;
					document.all("hdnCharsPerRow").value = oRetValue.colPerLine;
					document.all("hdnLinesPerPage").value = oRetValue.linesPerPage;
					document.all("hdnPrintedStny").value = oRetValue.printedStationary;		
					*/
			}
			else
			{
				oArgType.ExportType=document.all("ExportType").value;
				var oReturnValue= window.showModalDialog("../../nsdl/RPT_ExportType.aspx",oArgType,"dialogWidth:400px;dialogHeight:300px");
				SetReportConfig(oRetValue);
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
			
		function body_onload()
		{
			
			var businessDate = window.parent.parent.frames("Header").document.all('lblcdslBusinessDate').innerText;
			if(document.all("txtFromDate").value == "dd/mm/yyyy")
			{
				document.all("txtFromDate").value =  businessDate;
				document.all("txtToDate").value= businessDate;
			}
		}
		
		</script>
	</HEAD>
	<body onload="addhandlers(document.all);body_onload()">
		<form id="FRM_RPT_CLI_MissingAccountDocs" method="post" runat="server">
			<tr>
				<td><asp:Label id="lblTitle" runat="server" CssClass="pagetitle" Width="264px">Missing Account Documents </asp:Label>
				</td>
			</tr>
			<tr>
				<td><asp:Label id="lblMessage" runat="server" Width="243px"></asp:Label>
				</td>
			</tr>
			<TABLE id="Table1" width="560" border="0" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; BORDER-BOTTOM: 1px solid">
				<TR>
					<TD style="WIDTH: 62px">Branch</TD>
					<TD>
						<asp:textbox id="txtBranch" tabIndex="1" runat="server" CssClass="inputtext" Height="20" Width="93"
							MaxLength="2"></asp:textbox>
						<INPUT class="inputbutton" id="cmdSearchBranch" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchBranch_onclick();"
							type="button" value="..."></TD>
				</TR>
				<TR>
					<TD style="WIDTH: 62px">Ref No.</TD>
					<TD>
						<INPUT class="inputtext" id="txtFromRefNo" style="WIDTH: 93px; HEIGHT: 20px" type="text"
							maxLength="14" size="10" name="Text1" runat="server">&nbsp; To&nbsp; <INPUT class="inputtext" id="txtToRefNo" style="WIDTH: 93px; HEIGHT: 20px" type="text"
							maxLength="14" size="10" name="Text1" runat="server"></TD>
				</TR>
				<TR>
					<TD style="WIDTH: 62px">From Date</TD>
					<TD>
						<INPUT class="inputtext" id="txtFromDate" style="WIDTH: 75px; HEIGHT: 20px" type="text"
							maxLength="10" value="dd/mm/yyyy" name="Text1" runat="server"> &nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 
						To&nbsp; <INPUT class="inputtext" id="txtToDate" style="WIDTH: 75px; HEIGHT: 20px" type="text" maxLength="10"
							value="dd/mm/yyyy" name="Text2" runat="server">&nbsp;&nbsp;&nbsp;&nbsp;</TD>
				</TR>
				<TR>
					<TD style="WIDTH: 62px"><INPUT id="ExportType" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
							value="PDF" name="ExportType" runat="server"> <INPUT id="DisplayType" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
							value="VIEW" name="DisplayType" runat="server"></TD>
					<TD align="right">
						<INPUT id="hdnTopMargin" style="WIDTH: 25px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="0" name="hdnTopMargin" runat="server"> <INPUT id="hdnCharsPerRow" style="WIDTH: 27px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="90" name="hdnCharsPerRow" runat="server"> <INPUT id="hdnPrintedStny" style="WIDTH: 24px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="Y" name="hdnPrintedStny" runat="server"> <INPUT id="hdnLinesPerPage" style="WIDTH: 29px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="70" name="hdnLinesPerPage" runat="server"> <INPUT id="hdnLeftMargin" style="WIDTH: 21px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="0" name="hdnLeftMargin" runat="server">&nbsp; <INPUT id="chkTextFile" type="checkbox" CHECKED name="chkTextFile" runat="server">&nbsp;Text 
						File
						<asp:button id="cmdView" accessKey="V" runat="server" Width="80px" CssClass="inputbutton" Height="20px"
							Text="View Report"></asp:button>
						<INPUT class="inputButton" id="cmdConfig" style="WIDTH: 80px; HEIGHT: 20px" onclick="configOnclick()"
							type="button" value="Configure" name="cmdConfig" accessKey="f"> <INPUT class="inputButton" onclick="cmdClear_onclick()" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px"
							accessKey="C" type="button" value="Clear" name="cmdClear"></TD>
				</TR>
			</TABLE>
		</form>
	</body>
</HTML>
