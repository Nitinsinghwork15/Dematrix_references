<%@ Page language="c#" Codebehind="FRM_RPT_INS_CDASInstruction.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.Reports.FRM_RPT_INS_CDASInstruction" %>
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

	function cmdSearchUsers_onclick()
	{
	var sUserId;
	var retVal;
	retVal = window.showModalDialog("../../Core/frameUserList.htm"); 
	
	if(retVal == null)
		return;
	
	document.all("txtUserId").value=retVal.UserId;
	}

		function cmdClear_onclick()
		{			
			document.all("lstInstructionType").selectedIndex = 0 ;						
			document.all("txtFromInstrNo").value = "";						
			document.all("txtToInstrNo").value = "";						
			document.all("txtFromBatch").value = "";	
			document.all("txtToBatch").value = "";						
			document.all("txtFromInstrID").value = "";						
			document.all("txtToInstrID").value = "";						
			document.all("txtFromDate").value = "dd/mm/yyyy";						
			document.all("txtToDate").value = "dd/mm/yyyy";						
			document.all("txtUserId").value = "";		
			document.all("txtLocation").value = "";		
							
			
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
				document.all("DisplayType").value=oRetValue.DisplayType;		
		}
		function addhandlers(f)
		{
			for(var i = 0; i < f.length; i++)
			{
				var e = f[i];      
				if (e.name == "txtFromBatch" 
					|| e.name == "txtToBatch"
					|| e.name == "txtFromInstrNo" 
					|| e.name == "txtToInstrNo" 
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
				else if (e.name == "txtBranch"
						 || e.name == "txtFromInstrID"
						 || e.name == "txtToInstrID"
						)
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
			var sFromInstrNo = document.all("txtFromInstrNo").value;
			var sToInstrNo = document.all("txtToInstrNo").value;
			var sFromInstrId = document.all("txtFromInstrID").value;
			var sToInstrId = document.all("txtToInstrID").value;
			var sInput;
			
			retVal = isDate(sFromDate,"dd/MM/yyyy") 
				&& isDate(sToDate,"dd/MM/yyyy");
			
			if((sFromDate == "dd/mm/yyyy") && (sToDate ="dd/mm/yyyy"))
				sInput=false;
			else
				sInput=true;
			if (sInput)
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
					var DateDiff;
					DateDiff=getDateDiff(sFromDate,sToDate);  
					if(DateDiff > 7)
					{
					alert("Date difference can not be greater than 7 days");
					return(false);
					}
					return(true);
				}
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
			if ((sFromInstrNo.length == 0) && (sToInstrNo.length == 0) && !sInput)
				sInput=false;
			else
				sInput=true;
			if (((sFromInstrNo.length != 0) && (sToInstrNo.length == 0)) ||  ((sFromInstrNo.length == 0) && (sToInstrNo.length != 0)))
			{
				alert("Enter valid Instruction No range")
				return false;
			}
			if (sFromInstrNo * 1 > sToInstrNo * 1)
			{
				alert("From Instruction No cannot be greater than To Instruction No")
				return false;
			}		
			if ((sFromInstrId.length == 0) && (sFromInstrId.length == 0) && !sInput)
				sInput=false;
			else
				sInput=true;
			if (((sFromInstrId.length != 0) && (sToInstrId.length == 0)) ||  ((sFromInstrId.length == 0) && (sToInstrId.length != 0)))
			{
				alert("Enter valid Instruction ID range")
				return false;
			}
			if (!sInput)
			{
				alert("Please enter atleast one from \nDate,Batch,Instr No or Instr ID \ninput parameters")
				return false;
			}
			
			retVal = true;
			return(retVal);
			
		}
		
function cmdSearchLocations_onclick()
{
	var sUserId;
	var retVal;
	retVal = window.showModalDialog("../../Core/frameLocationHelpList.htm"); 
	
	if(retVal == null)
		return;
	
	document.all("txtLocation").value=retVal.LocationId;
}

		function cmdSearchBranch_onclick()
		{
		var oArg = null;
		var retVal = window.showModalDialog("../FrameBranchHelpList.htm",oArg);			
		if (retVal != null)
			{				
				document.all("txtBranch").value =retVal.BranchCode;
			//	document.all("txtBranchName").value =retVal.BranchName;
			}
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
		<form id="FRM_RPT_INS_DPMInstruction" method="post" runat="server">
			<table>
				<TR>
					<TD style="HEIGHT: 20px" colSpan="3"><asp:label id="lblTitle" runat="server" Width="264px" CssClass="pagetitle">CDAS Instructions</asp:label></TD>
				</TR>
				<TR>
					<TD style="HEIGHT: 20px" colSpan="3"><asp:label id="lblMessage" runat="server" Width="142px" CssClass="LabelError"></asp:label><INPUT id="hdnSessionUserId" style="WIDTH: 16px; HEIGHT: 20px" type="hidden" size="1" name="Hidden1"
							runat="server"></TD>
				</TR>
			</table>
			<TABLE id="Table2" cellSpacing="0" cellPadding="1" width="720" border="0" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; WIDTH: 720px; BORDER-BOTTOM: 1px solid; HEIGHT: 137px">
				<TR>
					<TD style="WIDTH: 77px; HEIGHT: 5px">Instruction</TD>
					<TD style="WIDTH: 150px; HEIGHT: 5px">
						<SELECT id="lstInstructionType" style="WIDTH: 167px" name="lstInstructionType" runat="server">
							<OPTION selected></OPTION>
						</SELECT>
					</TD>
					<TD style="WIDTH: 111px; HEIGHT: 5px">Instr ID From</TD>
					<TD style="WIDTH: 164px; HEIGHT: 5px">
						<INPUT class="inputtext" id="txtFromInstrID" onchange="CopyTo(this.value,'txtToInstrID');"
							style="WIDTH: 144px; HEIGHT: 20px" type="text" size="18" name="txtFromInstrID" runat="server"
							maxLength="14"></TD>
					<TD style="HEIGHT: 5px">To</TD>
					<TD style="HEIGHT: 5px">
						<INPUT class="inputtext" id="txtToInstrID" style="WIDTH: 134px; HEIGHT: 20px" type="text"
							size="17" name="txtToInstrID" runat="server" maxLength="14"></TD>
				</TR>
				<TR>
					<TD style="WIDTH: 77px; HEIGHT: 8px">Location</TD>
					<TD style="WIDTH: 150px; HEIGHT: 8px">
						<INPUT class="inputtext" id="txtLocation" style="WIDTH: 108px; HEIGHT: 20px" type="text"
							maxLength="15" size="12" name="txtLocation" runat="server"> <INPUT class="inputbutton" id="cmdSearchLocations" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchLocations_onclick()"
							type="button" value="..." name="cmdSearchLocations" runat="server"></TD>
					<TD style="WIDTH: 111px; HEIGHT: 8px">Instr No From</TD>
					<TD style="WIDTH: 164px; HEIGHT: 8px">
						<INPUT class="inputtext" id="txtFromInstrNo" onchange="CopyTo(this.value,'txtToInstrNo');"
							style="WIDTH: 75px; HEIGHT: 20px" type="text" size="3" name="txtFromInstrNo" runat="server"
							maxLength="8"></TD>
					<TD style="HEIGHT: 8px">To&nbsp;</TD>
					<TD style="HEIGHT: 8px">
						<INPUT class="inputtext" id="txtToInstrNo" style="WIDTH: 74px; HEIGHT: 20px" type="text"
							size="7" name="txtToInstrNo" runat="server" maxLength="8"></TD>
				</TR>
				<TR>
					<TD style="WIDTH: 77px; HEIGHT: 3px">Branch Code</TD>
					<TD style="WIDTH: 150px; HEIGHT: 3px"><INPUT class="InputText" id="txtBranch" style="WIDTH: 108px; HEIGHT: 20px" maxLength="2"
							size="12" name="txtBranch" runat="server">&nbsp;<BUTTON class="InputButton" id="cmdBranchSearch" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchBranch_onclick();"
							name="cmdBranchSearch" type="button" runat="server">...</BUTTON></TD>
					<TD style="WIDTH: 111px; HEIGHT: 3px">Batch No From</TD>
					<TD style="WIDTH: 164px; HEIGHT: 3px"><INPUT class="inputtext" id="txtFromBatch" onchange=";CopyTo(this.value,'txtToBatch');"
							style="WIDTH: 75px; HEIGHT: 20px" type="text" maxLength="9" name="txtFromBatch" runat="server"></TD>
					<TD style="HEIGHT: 3px">To</TD>
					<TD style="HEIGHT: 3px">
						<INPUT class="inputtext" id="txtToBatch" style="WIDTH: 75px; HEIGHT: 20px" type="text"
							maxLength="9" name="txtToBatch" runat="server"></TD>
				</TR>
				<TR>
					<TD style="WIDTH: 77px; HEIGHT: 3px">Entry By</TD>
					<TD style="WIDTH: 150px; HEIGHT: 3px">
						<INPUT class="InputText" id="txtUserId" style="WIDTH: 108px; HEIGHT: 20px" maxLength="8"
							size="12" name="txtUserId" runat="server">&nbsp;<BUTTON class="InputButton" id="txtSearchUser" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchUsers_onclick();"
							name="cmdSaveBtn" type="button" runat="server">...</BUTTON></TD>
					<TD style="WIDTH: 111px; HEIGHT: 3px">Export Date From</TD>
					<TD style="WIDTH: 164px; HEIGHT: 3px"><INPUT class="inputtext" id="txtFromDate" style="WIDTH: 77px; HEIGHT: 20px" type="text"
							maxLength="10" value="dd/mm/yyyy" name="Text1" runat="server" size="7"><font color="#ff9966">*</font></TD>
					<TD style="HEIGHT: 3px">To</TD>
					<TD style="HEIGHT: 3px">
						<INPUT class="InputText" id="txtToDate" style="WIDTH: 77px; HEIGHT: 20px" type="text" maxLength="10"
							value="dd/mm/yyyy" name="Text2" runat="server" size="7"><font color="#ff9966">*</font></TD>
				</TR>
				<TR>
					<TD style="WIDTH: 77px"></TD>
					<TD style="WIDTH: 150px"></TD>
					<TD style="WIDTH: 111px"></TD>
					<TD style="WIDTH: 164px"></TD>
					<TD></TD>
					<TD></TD>
				</TR>
				<TR>
					<TD align="right" colSpan="8">
						<INPUT id="hdnBottomMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="0" name="hdnBottomMargin" runat="server"> <INPUT id="hdnRightMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="0" name="hdnRightMargin" runat="server"> <INPUT id="hdnFormFeed" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
							value="Y" name="hdnFormFeed" runat="server"> <INPUT id="hdnTopMargin" style="WIDTH: 25px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="0" name="hdnTopMargin" runat="server"> <INPUT id="hdnCharsPerRow" style="WIDTH: 27px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="80" name="hdnCharsPerRow" runat="server"> <INPUT id="hdnPrintedStny" style="WIDTH: 24px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="Y" name="hdnPrintedStny" runat="server"> <INPUT id="hdnLinesPerPage" style="WIDTH: 29px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="70" name="hdnLinesPerPage" runat="server"> <INPUT id="hdnLeftMargin" style="WIDTH: 21px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="0" name="hdnLeftMargin" runat="server"><INPUT id="DisplayType" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
							name="DisplayType" runat="server" value="VIEW">&nbsp;&nbsp;
						<asp:checkbox id="chkTextFile" runat="server" Width="68px" Text="Text File" Checked="True" Enabled="False"></asp:checkbox>&nbsp;
						<asp:button id="cmdView" accessKey="V" runat="server" CssClass="inputbutton" Width="80px" Text="View Report"
							Height="20px"></asp:button>
						<INPUT class="inputButton" id="cmdConfig" style="WIDTH: 80px; HEIGHT: 20px" accessKey="f"
							onclick="configOnclick()" type="button" value="Configure" name="cmdConfig"> <INPUT class="inputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="C"
							onclick="cmdClear_onclick()" type="button" value="Clear" name="cmdClear"></TD>
				</TR>
			</TABLE>
		</form>
	</body>
</HTML>
