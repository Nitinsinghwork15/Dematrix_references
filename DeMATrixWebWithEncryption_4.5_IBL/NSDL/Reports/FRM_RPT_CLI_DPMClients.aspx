<%@ Page language="c#" Codebehind="FRM_RPT_CLI_DPMClients.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.Reports.FRM_RPT_CLI_DPMClients" %>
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
		function cmdClearOnclick()
		{
			document.all("txtBranch").value =  "";
			document.all("txtFromDate").value = "dd/mm/yyyy"; 
			document.all("txtToDate").value =  "dd/mm/yyyy";
			document.all("txtFromBatch").value =  "";
			document.all("txtToBatch").value =  "";
			document.all("txtBranchName").value =  "";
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
				SetReportConfig(oRetValue);
				//SetReportTypeConfig(oReturnValue);
				document.all("ExportType").value= oReturnValue.ExportType;
				document.all("DisplayType").value= oReturnValue.Download;
			}
							  								
		}
		function addhandlers(f)
		{
			for(var i = 0; i < f.length; i++)
			{
				var e = f[i];      
				if (e.name == "txtFromBatch" 
					|| e.name == "txtToBatch" 
					|| e.name == "txtBranch"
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
				document.all("txtBranchName").value =retVal.BranchName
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
			if ((sFromBatch.length == 0) && (sToBatch.length == 0) && !sDateInput)
			{
				alert("Please enter alteast one from Date Or Batch input parameters")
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
		</script>
</HEAD>
	<body onload="addhandlers(document.all)" ms_positioning="GridLayout">
		<form id="FRM_RPT_CLI_DPMClients" method="post" target="framex" runat="server">
			<TABLE id="Table2" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; Z-INDEX: 102; LEFT: 8px; BORDER-LEFT: 1px solid; BORDER-BOTTOM: 1px solid; POSITION: absolute; TOP: 61px; HEIGHT: 75px"
				cellSpacing="0" cellPadding="1" width="60%" border="0">
				<tr>
					<td width="18%"></td>
					<td width="23%"></td>
					<td width="7%"></td>
					<td></td>
				</tr>
				<TR>
					<TD>Branch
					</TD>
					<TD colSpan="3"><asp:textbox id="txtBranch" tabIndex="1" runat="server" CssClass="inputtext" Width="70px" MaxLength="6"
							Height="20px"></asp:textbox>&nbsp; <INPUT class="inputbutton" style="WIDTH: 20px; HEIGHT: 20px" accessKey="cmdSearchBranch"
							onclick="cmdSearchBranch_onclick();" type="button" value="..." tabIndex=2>&nbsp; <INPUT class="InputText" id="txtBranchName" style="WIDTH: 230px; HEIGHT: 20px" readOnly type="text" size="33" name="txtBranchName" tabIndex=-1>&nbsp;</TD>
				</TR>
				<TR>
					<TD>Batch No</TD>
					<TD><INPUT class="inputtext" id="txtFromBatch" style="WIDTH: 75px; HEIGHT: 20px" type="text"
							maxLength="9" onchange="CopyTo(this.value,'txtToBatch');" runat="server" tabIndex=4></TD>
					<TD>To</TD>
					<TD><INPUT class="inputtext" id="txtToBatch" style="WIDTH: 75px; HEIGHT: 20px" type="text"
							maxLength="9" runat="server" tabIndex=5></TD>
				</TR>
				<TR>
					<TD>Date</TD>
					<TD><INPUT class="inputtext" id="txtFromDate" style="WIDTH: 75px; HEIGHT: 20px" type="text"
							maxLength="10" value="dd/mm/yyyy" name="Text1" runat="server" tabIndex=6></TD>
					<TD>To</TD>
					<TD><INPUT class="inputtext" id="txtToDate" style="WIDTH: 75px; HEIGHT: 20px" type="text" maxLength="10"
							value="dd/mm/yyyy" name="Text2" runat="server" tabIndex=7></TD>
				</TR>
				<TR>
					<TD align="right" colSpan="4"><INPUT id="hdnBottomMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="0" name="hdnBottomMargin" runat="server"> <INPUT id="hdnRightMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="0" name="hdnRightMargin" runat="server"> <INPUT id="hdnFormFeed" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
							value="Y" name="hdnFormFeed" runat="server"> <INPUT id="hdnLeftMargin" style="WIDTH: 21px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="2" name="hdnLeftMargin" runat="server"> <INPUT id="hdnLinesPerPage" style="WIDTH: 29px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="75" name="hdnLinesPerPage" runat="server"> <INPUT id="hdnPrintedStny" style="WIDTH: 24px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="N" name="hdnPrintedStny" runat="server"> <INPUT id="hdnCharsPerRow" style="WIDTH: 27px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="80" name="hdnCharsPerRow" runat="server"> <INPUT id="hdnTopMargin" style="WIDTH: 25px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="2" name="hdnTopMargin" runat="server"><INPUT id="DisplayType" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
							name="DisplayType" runat="server" value="VIEW">
						<asp:checkbox id="chkTextFile" runat="server" Width="75px" Checked="True" Text="Text File" tabIndex=8></asp:checkbox><INPUT id="ExportType" style="WIDTH: 25px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
							value="PDF" name="ExportType" runat="server">&nbsp;
						<asp:button id="cmdView" accessKey="v" runat="server" CssClass="inputbutton" Width="80px" Height="20px"
							Text="View Report" tabIndex=9></asp:button><INPUT class="inputButton" id="cmdConfig" style="WIDTH: 80px; HEIGHT: 20px" accessKey="f"
							onclick="configOnclick()" type="button" value="Configure" name="cmdConfig" tabIndex=10> <INPUT class="inputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="C"
							onclick="cmdClearOnclick()" type="button" value="Clear" name="cmdClear" tabIndex=11></TD>
				</TR>
			</TABLE>
			<TABLE>
				<TR>
					<TD style="HEIGHT: 20px" colSpan="3"><asp:label id="lblTitle" runat="server" CssClass="pagetitle" Width="264px">DPM Clients</asp:label></TD>
				</TR>
				<TR>
					<TD style="HEIGHT: 20px" align="right" colSpan="3"><asp:label id="lblMessage" runat="server" CssClass="LabelError" Width="131px"></asp:label><INPUT id="hdnSessionUserId" style="WIDTH: 16px; HEIGHT: 20px" type="hidden" size="1" name="Hidden1"
							runat="server">
					</TD>
				</TR>
			</TABLE>
		</form>
		<IFRAME style="DISPLAY: none; Z-INDEX: 101; LEFT: 11px; WIDTH: 300px; POSITION: absolute; TOP: 178px; HEIGHT: 22px"
			name="framex"></IFRAME>
	</body>
</HTML>
