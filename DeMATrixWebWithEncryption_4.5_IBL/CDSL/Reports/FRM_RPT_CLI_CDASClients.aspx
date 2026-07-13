<%@ Page language="c#" Codebehind="FRM_RPT_CLI_CDASClients.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.Reports.FRM_RPT_CLI_CDASClients" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
  <HEAD>
		<title>FRM_RPT_CLI_DPMClients</title>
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
		 document.all("txtBranch").value = ""
		 document.all("txtFromDate").value = "dd/mm/yyyy"
		 document.all("txtToDate").value = "dd/mm/yyyy"
		 document.all("txtFromBatch").value = ""
		 document.all("txtToBatch").value = ""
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
				if (document.all("hdnPrintedStny").checked)
					oArg.printedStationary   =  "Y";
				else 
					oArg.printedStationary   =  "N";
												
				oArg.colPerLineMax = 90; 
				oArg.linesPerPageMax = 70 ;				
				oArg.topMarginMax  = 10;					 
				oArg.leftMarginMax = 10;	
					oArg.colPerLineMin = 90; 
				oArg.linesPerPageMin = 7 ;				
				oArg.topMarginMin = 1;					 
				oArg.leftMarginMin = 1;							
							  								
				var oRetValue = window.showModalDialog("../../core/POP_RPT_Config.aspx",oArg,"dialogWidth:400px;dialogHeight:300px");
				SetReportConfig(oRetValue); 
				document.all("DisplayType").value=oRetValue.DisplayType ;	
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
				
				/*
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
				*/
		}
		function addhandlers(f)
		{
			for(var i = 0; i < f.length; i++)
			{
				var e = f[i];      
				if (e.name == "txtFromBatch" 
					|| e.name == "txtToBatch" 
					)
				{   
					e.onkeypress = new Function ("eventHandler('NUMBER')");		
				}        
				else if (e.name == "txtFromDate"
						|| e.name == "txtToDate"
						) 
				{   
					e.onkeydown = new Function("date_onkeydown();");	
				} 
				else if (e.name == "txtBranch")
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
			var sFromBatch = document.all("txtFromBatch").value;
			var sToBatch = document.all("txtToBatch").value;
			var sDateInput;
			
			retVal = isDate(sFromDate,"dd/MM/yyyy") 
				&& isDate(sToDate,"dd/MM/yyyy");
			
			if((sFromDate == "dd/mm/yyyy") && (sToDate ="dd/mm/yyyy"))
				sDateInput=false;
			else
				sDateInput=true;
			if (sDateInput)
			{
				if(!retVal) 
				{
					alert("Enter valid date range")
					return(retVal)
				}
				if(retVal) 
				{
					var retValCompare = compareDates(sFromDate,sToDate);
					if(!retValCompare)
					{
					alert("From Date is greater than To Date.");
					return(retValCompare);
					}
				}
			}
			if (!sDateInput)
			{
				alert("Please enter date filter")
				return false;
			}
			if (((sFromBatch.length != 0) && (sToBatch.length == 0)) ||  ((sFromBatch.length == 0) && (sToBatch.length != 0)))
			{
				alert("Enter valid Batch range")
				return false;
			}
			if (sFromBatch * 1 > sToBatch * 1)
			{
				alert("From Batch No cannot be greater than To Batch No")
				return false;
			}
			retVal = true;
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
		<form id="FRM_RPT_CLI_DPMClients" method="post" runat="server">
			<table>
				<TR>
					<TD style="HEIGHT: 20px" colSpan="3"><asp:label id="lblTitle" runat="server" CssClass="pagetitle" Width="264px">CDAS Clients</asp:label></TD>
				</TR>
				<TR>
					<TD style="HEIGHT: 20px" colSpan="3"><asp:label id="lblMessage" runat="server" CssClass="LabelError" Width="131px"></asp:label><INPUT id="hdnSessionUserId" style="WIDTH: 16px; HEIGHT: 20px" type="hidden" size="1" name="Hidden1"
							runat="server"></TD>
				</TR>
			</table>
			<TABLE id="Table1" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; Z-INDEX: 101; LEFT: 8px; BORDER-LEFT: 1px solid; BORDER-BOTTOM: 1px solid"
				cellSpacing="0" cellPadding="1" width="60%" border="0">
				<TR>
					<TD>
						<P>Branch</P>
					</TD>
					<TD><asp:textbox id="txtBranch" tabIndex="1" runat="server" CssClass="inputtext" MaxLength="2" Height="20px"></asp:textbox>&nbsp;<INPUT class="inputbutton" style="WIDTH: 20px; HEIGHT: 20px" accessKey="cmdSearchBranch"
							onclick="cmdSearchBranch_onclick();" type="button" value="..."></TD>
				</TR>
				<TR>
					<TD>Date</TD>
					<TD>
						<INPUT class="inputtext" id="txtFromDate" style="WIDTH: 79px; HEIGHT: 20px" type="text"
							maxLength="10" value="dd/mm/yyyy" name="Text1" runat="server" size="7">&nbsp;
						<DIV style="DISPLAY: inline; WIDTH: 13px; COLOR: red; HEIGHT: 15px" ms_positioning="FlowLayout">*</DIV>
						&nbsp;To <INPUT class="inputtext" id="txtToDate" style="WIDTH: 79px; HEIGHT: 20px" type="text" maxLength="10"
							value="dd/mm/yyyy" name="Text2" runat="server" size="7">&nbsp;
						<DIV style="DISPLAY: inline; WIDTH: 13px; COLOR: red; HEIGHT: 15px" ms_positioning="FlowLayout">*</DIV>
					</TD>
				</TR>
				<TR>
					<TD>Batch No</TD>
					<TD><INPUT class="inputtext" id="txtFromBatch" onchange="CopyTo(this.value,'txtToBatch');"
							style="WIDTH: 79px; HEIGHT: 20px" type="text" maxLength="9" runat="server" size="7">&nbsp;&nbsp;&nbsp;&nbsp; 
						&nbsp;To <INPUT class="inputtext" id="txtToBatch" style="WIDTH: 79px; HEIGHT: 20px" type="text"
							maxLength="9" runat="server" size="7"></TD>
				</TR>
				<TR>
					<TD style="HEIGHT: 22px" align="right" colSpan="2">
						<INPUT id="hdnLeftMargin" style="WIDTH: 21px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="0" name="hdnLeftMargin" runat="server"> <INPUT id="hdnTopMargin" style="WIDTH: 23px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="0" name="hdnTopMargin" runat="server"> <INPUT id="hdnCharsPerRow" style="WIDTH: 25px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="90" name="hdnCharsPerRow" runat="server"> <INPUT id="hdnLinesPerPage" style="WIDTH: 27px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="68" name="hdnLinesPerPage" runat="server"> <INPUT id="hdnPrintedStny" style="WIDTH: 22px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="Y" name="hdnPrintedStny" runat="server"> <INPUT id="hdnBottomMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="0" name="hdnBottomMargin" runat="server"> <INPUT id="hdnRightMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="0" name="hdnRightMargin" runat="server"> 
							<INPUT id="ExportType" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
							value="PDF" name="ExportType" runat="server">
							<INPUT id="DisplayType" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
							value="VIEW" name="DisplayType" runat="server">
							
							<INPUT id="hdnFormFeed" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
							value="Y" name="hdnFormFeed" runat="server">&nbsp;
						<asp:CheckBox id="chkTextFile" runat="server" Width="68px" Text="Text File" Checked="True"></asp:CheckBox>&nbsp;
						<asp:button id="cmdView" accessKey="V" runat="server" Width="80px" CssClass="inputbutton" Height="20px"
							Text="View Report"></asp:button>
						<INPUT class="inputButton" id="cmdConfig" style="WIDTH: 80px; HEIGHT: 20px" accessKey="F"
							onclick="configOnclick()" type="button" value="Configure" name="cmdConfig"> <INPUT class="inputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="C"
							onclick="cmdClear_onclick()" type="button" value="Clear" name="cmdClear"></TD>
				</TR>
			</TABLE>
		</form>
	</body>
</HTML>
