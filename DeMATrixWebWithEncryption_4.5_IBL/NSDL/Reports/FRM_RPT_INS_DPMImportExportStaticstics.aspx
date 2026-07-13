<%@ Page language="c#" Codebehind="FRM_RPT_INS_DPMImportExportStaticstics.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.Reports.FRM_RPT_INS_DPMImportExportStaticstics" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>FRM_RPT_INS_DPMInstruction</title>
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
			document.all("txtFromBatch").value = "";	
			document.all("txtToBatch").value = "";						
			document.all("txtFromDate").value = "dd/mm/yyyy";						
			document.all("txtToDate").value = "dd/mm/yyyy";						
			return ;
		}
			function configOnclick() 
		{
			var oArg = new Object();
			var oArgType= new Object();	
				
			if(document.all("chkTextFile").checked)
			{	
			// default values  								
				oArg.topMargin   = document.all("hdnTopMargin").value ;
				oArg.leftMargin  = document.all("hdnLeftMargin").value  ;
				oArg.colPerLine  = document.all("hdnCharsPerRow").value ;
				oArg.linesPerPage= document.all("hdnLinesPerPage").value  ;																												
				oArg.bottomMargin = document.all("hdnBottomMargin").value ;				
				oArg.RightMargin = document.all("hdnRightMargin").value ;
				oArg.formFeed = document.all("hdnFormFeed").value  ;								
				oArg.printedStationary = document.all("hdnPrintedStny").value ;						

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
				document.all("DisplayType").value=oRetValue.DisplayType;		
			}
			else
			{
				oArgType.ExportType=document.all("ExportType").value;
				var oReturnValue= window.showModalDialog("../RPT_ExportType.aspx",oArgType,"dialogWidth:400px;dialogHeight:300px");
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
			}
			return true;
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
			var sInput;
			
			retVal = isDate(sFromDate,"dd/MM/yyyy") 
				&& isDate(sToDate,"dd/MM/yyyy");
			
			if((sFromDate == "dd/mm/yyyy") && (sToDate ="dd/mm/yyyy"))
			{
				alert("Enter Valid Date Range");
				return false;
			}
		
					var retValCompare = compareDates(sFromDate,sToDate);
					if(!retValCompare)
					{
					alert("From Date is greater than To Date.");
					return(retValCompare);
					}
					var DateDiff;
					DateDiff=getDateDiff(sFromDate,sToDate);  
					if(DateDiff > 7)
					{
					alert("Date difference can not be greater than 7 days");
					return(false);
					}
				
				
		
			
			
			if (((sFromBatch.length != 0) && (sToBatch.length == 0)) ||  ((sFromBatch.length == 0) && (sToBatch.length != 0)))
			{
				alert("Enter valid Batch range")
				return false;
			}
			
			if (sFromBatch  > sToBatch )
			{
				alert("From Batch No cannot be greater than To Batch No")
				return false;
			}
			
			if ((sFromBatch.length == 0) && (sToBatch.length == 0) && !sInput)
				sInput=false;
			else
				sInput=true;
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
			
			var cnt=0;
			if (document.all("chkInstrcuction").checked==true)
			   ++cnt;
			if(document.all("chkAccount").checked==true)
			   ++cnt;
			if(document.all("chkSlipIssuance").checked==true)
			   ++cnt;
			if(document.all("chkSlipBlocking").checked==true)
			   ++cnt;
			   
			if(cnt>1)
			{
			   alert("select only one option from \n Client Master,Instruction,Slip Issuance,Slip Blocking to show report")
				return false;
			}
			if(cnt<1)
			{
			  alert("Select at lease one option from \n Client Master,Instruction,Slip Issuance,Slip Blocking to show report");
			            return false;
			}
			return(retVal);
			//return true;
			
		}
		
		 
		function body_onload()
		{
			
			var businessDate = window.parent.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;
			if(document.all("txtFromDate").value == "dd/mm/yyyy")
			{
				document.all("txtFromDate").value =  businessDate;
				document.all("txtToDate").value= businessDate;
			}
		}
		
		
		</script>
	</HEAD>
	<body onload="addhandlers(document.all);body_onload()">
		<form id="FRM_RPT_INS_DPMInstruction" method="post" runat="server">
			<table>
				<TR>
					<TD style="HEIGHT: 20px" colSpan="3"><asp:label id="lblTitle" runat="server" CssClass="pagetitle" Width="264px">DPM Import Export Statistics</asp:label></TD>
				</TR>
				<TR>
					<TD style="HEIGHT: 20px" colSpan="3"><asp:label id="lblMessage" runat="server" CssClass="LabelError" Width="142px"></asp:label><INPUT id="hdnSessionUserId" style="WIDTH: 16px; HEIGHT: 20px" type="hidden" size="1" name="Hidden1"
							runat="server"></TD>
				</TR>
			</table>
			<TABLE id="Table2" style="BORDER-BOTTOM: 1px solid; BORDER-LEFT: 1px solid; WIDTH: 656px; HEIGHT: 145px; BORDER-TOP: 1px solid; BORDER-RIGHT: 1px solid"
				cellSpacing="0" cellPadding="1" border="0">
				<TR>
					<TD style="WIDTH: 130px; HEIGHT: 23px">Report Type</TD>
					<TD style="WIDTH: 309px; HEIGHT: 23px"><INPUT id="OPtSum" type="radio" name="OPtRpt" runat="server">Summary
						<INPUT id="OPtDtl" type="radio" CHECKED name="OPtRpt" runat="server">&nbsp;Detail</TD>
					<TD style="WIDTH: 8px; HEIGHT: 23px"></TD>
					<TD style="HEIGHT: 23px"></TD>
				</TR>
				<TR>
					<TD style="WIDTH: 130px; HEIGHT: 23px">Instruction</TD>
					<TD style="WIDTH: 309px; HEIGHT: 23px"><SELECT id="lstInstructionType" style="WIDTH: 256px; HEIGHT: 20px" name="lstInstructionType"
							runat="server"></SELECT></TD>
					<TD style="WIDTH: 8px; HEIGHT: 23px"></TD>
					<TD style="HEIGHT: 23px"></TD>
				</TR>
				<TR>
					<TD style="WIDTH: 130px; HEIGHT: 23px">Batch No From</TD>
					<TD style="WIDTH: 309px; HEIGHT: 23px"><INPUT class="inputtext" id="txtFromBatch" style="WIDTH: 75px; HEIGHT: 20px" maxLength="9"
							onchange=";CopyTo(this.value,'txtToBatch');" name="txtFromBatch" runat="server">&nbsp;To
						<INPUT class="inputtext" id="txtToBatch" style="WIDTH: 75px; HEIGHT: 20px" maxLength="9"
							name="txtToBatch" runat="server"></TD>
					<TD style="WIDTH: 8px; HEIGHT: 23px"></TD>
					<TD style="HEIGHT: 23px"></TD>
				</TR>
				<TR>
					<TD style="WIDTH: 130px; HEIGHT: 3px">Export Date From</TD>
					<TD style="WIDTH: 309px; HEIGHT: 3px"><INPUT class="inputtext" id="txtFromDate" style="WIDTH: 77px; HEIGHT: 20px" maxLength="10"
							size="7" value="dd/mm/yyyy" name="txtFromDate" runat="server"><FONT color="#333333"><FONT color="#ff9966"><FONT color="#ff9966">*</FONT></FONT>
							To&nbsp;<INPUT class="InputText" id="txtToDate" style="WIDTH: 77px; HEIGHT: 20px" maxLength="10"
								size="7" value="dd/mm/yyyy" name="txtToDate" runat="server"><FONT color="#ff9966"><FONT color="#ff9966">*</FONT></FONT></FONT></TD>
					<TD style="WIDTH: 8px; HEIGHT: 3px"></TD>
					<TD style="WIDTH: 164px; HEIGHT: 3px"><font color="#ff9966"><FONT color="#ff9966"></FONT></font></TD>
				</TR>
				<TR>
					<TD style="WIDTH: 130px; HEIGHT: 3px"><INPUT id="chkAccount" type="checkbox" name="chkAccount" runat="server">
						&nbsp;Client Master</TD>
					<TD style="WIDTH: 309px; HEIGHT: 3px"><INPUT id="chkInstrcuction" type="checkbox" name="chkInstrcuction" runat="server" CHECKED>&nbsp;Instruction&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<INPUT id="chkSlipIssuance" type="checkbox" name="chkSlipIssuance" runat="server">&nbsp;Slip 
						Issuance</TD>
					<TD style="WIDTH: 8px; HEIGHT: 3px"><INPUT style="Z-INDEX: 0" id="chkSlipBlocking" type="checkbox" name="chkSlipBlocking" runat="server"></TD>
					<TD style="WIDTH: 164px; HEIGHT: 3px">&nbsp;Slip Blocking <INPUT id="ExportType" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
							value="PDF" name="ExportType" runat="server"></TD>
				</TR>
				<TR>
					<TD style="WIDTH: 130px; HEIGHT: 3px"><INPUT id="chkAccptRecords" type="checkbox" name="chkAccptRecords" runat="server" CHECKED>&nbsp;Accepted 
						Records</TD>
					<TD style="WIDTH: 309px; HEIGHT: 3px"><INPUT id="chkRejRecords" type="checkbox" name="chkRejRecords" runat="server" CHECKED>&nbsp;Rejected 
						Records&nbsp;&nbsp;<INPUT id="chkPartiallyAccpt" type="checkbox" name="chkPartiallyAccpt" runat="server" CHECKED>&nbsp;Partially 
						Accepted Records</TD>
					<TD style="WIDTH: 8px; HEIGHT: 3px"><INPUT id="chkResPending" type="checkbox" name="chkResPending" runat="server" CHECKED></TD>
					<TD style="WIDTH: 164px; HEIGHT: 3px">&nbsp;Response Pending</TD>
				</TR>
				<TR>
				</TR>
				<TR>
					<TD align="right" colSpan="8"><INPUT id="hdnBottomMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="0" name="hdnBottomMargin" runat="server"> <INPUT id="hdnRightMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="0" name="hdnRightMargin" runat="server"> <INPUT id="hdnFormFeed" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
							value="Y" name="hdnFormFeed" runat="server"> <INPUT id="hdnTopMargin" style="WIDTH: 25px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="0" name="hdnTopMargin" runat="server"> <INPUT id="hdnCharsPerRow" style="WIDTH: 27px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="90" name="hdnCharsPerRow" runat="server"> <INPUT id="hdnPrintedStny" style="WIDTH: 24px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="Y" name="hdnPrintedStny" runat="server"> <INPUT id="hdnLinesPerPage" style="WIDTH: 29px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="70" name="hdnLinesPerPage" runat="server"> <INPUT id="hdnLeftMargin" style="WIDTH: 21px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="0" name="hdnLeftMargin" runat="server"><INPUT id="DisplayType" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
							value="VIEW" name="DisplayType" runat="server">&nbsp;&nbsp;
						<asp:checkbox id="chkTextFile" runat="server" Width="68px" Checked="True" Text="Text File"></asp:checkbox>&nbsp;
						<asp:button id="cmdView" accessKey="V" runat="server" CssClass="inputbutton" Width="80px" Text="View Report"
							Height="20px"></asp:button><INPUT class="inputButton" id="cmdConfig" style="WIDTH: 80px; HEIGHT: 20px" accessKey="f"
							onclick="configOnclick()" type="button" value="Configure" name="cmdConfig"> <INPUT class="inputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="C"
							onclick="cmdClear_onclick()" type="button" value="Clear" name="cmdClear"></TD>
				</TR>
			</TABLE>
		</form>
	</body>
</HTML>
