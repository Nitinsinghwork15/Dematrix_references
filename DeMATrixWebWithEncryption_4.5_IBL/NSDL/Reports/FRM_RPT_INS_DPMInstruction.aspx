<%@ Page language="c#" Codebehind="FRM_RPT_INS_DPMInstruction.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.Reports.FRM_RPT_INS_DPMInstruction" %>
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
		function cmdClearOnclick()
		{
			document.all("lstInstructionType").selectedIndex = 0 ; 
			document.all("txtFromInstrNo").value  = "";
			document.all("txtToInstrNo").value  = "";
			document.all("txtFromBatch").value  ="";
			document.all("txtToBatch").value  ="";
			document.all("txtFromDate").value  ="dd/mm/yyyy";
			document.all("txtToDate").value  ="dd/mm/yyyy";
			document.all("txtFromInstrID").value  ="";
			document.all("txtToInstrID").value  ="";
			document.all("txtLocation").value  ="";
			document.all("txtUserId").value  ="";
		}
function cmdSearchUsers_onclick()
{
	var retVal;
	retVal = window.showModalDialog("../../Core/frameUserList.htm"); 
	
	if(retVal == null)
		return;
	
	document.all("txtUserId").value=retVal.UserId;
}
		function cmdSearchLocations_onclick() 
		{
			var retVal;
			retVal = window.showModalDialog("../../Core/frameLocationHelpList.htm"); 
			if(retVal != null)
			{	
			document.all("txtLocation").value=retVal.LocationId; 
			}
 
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
				oArg.linesPerPageMin = 50;				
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
				var oReturnValue= window.showModalDialog("../../nsdl/RPT_ExportType.aspx",oArgType,"dialogWidth:400px;dialogHeight:300px");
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
				alert("Please enter alteast one from \nDate,Batch,Instr No or Instr ID \ninput parameters")
				return false;
			}
			
			retVal = true;
			return(retVal);
			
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
		
		function SetBusinessDate()
		{		
		var businessdate=window.parent.parent.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;
		
		if(document.all("txtFromDate").value == "dd/mm/yyyy")
			document.all("txtFromDate").value = businessdate ;
			
		if(document.all("txtToDate").value == "dd/mm/yyyy")
			document.all("txtToDate").value =businessdate ;
		}
		</script>
	</HEAD>
	<body onload="addhandlers(document.all);SetBusinessDate()" ms_positioning="GridLayout">
		<form id="FRM_RPT_INS_DPMInstruction" method="post" target="framex" runat="server">
			<table style="WIDTH: 373px">
				<TR>
					<TD style="HEIGHT: 20px" colSpan="3"><asp:label id="lblTitle" runat="server" CssClass="pagetitle" Width="264px">DPM Instructions</asp:label></TD>
				</TR>
				<TR>
					<TD style="HEIGHT: 20px" colSpan="3"><asp:label id="lblMessage" runat="server" CssClass="LabelError" Width="131px"></asp:label><INPUT id="hdnSessionUserId" style="WIDTH: 16px; HEIGHT: 20px" type="hidden" size="1" name="Hidden1"
							runat="server"></TD>
				</TR>
			</table>
			<TABLE style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; BORDER-BOTTOM: 1px solid">
				<TR>
					<TD>Instruction &nbsp;
					</TD>
					<td><SELECT id="lstInstructionType" style="WIDTH: 173px; HEIGHT: 20px" name="lstInstructionType"
							runat="server"></SELECT>&nbsp;</td>
					<td>Inst Id&nbsp;From</td>
					<TD style="WIDTH: 107px"><INPUT class="inputtext" id="txtFromInstrID" style="WIDTH: 104px; HEIGHT: 20px" type="text"
							maxLength="14" onchange="CopyTo(this.value,'txtToInstrID');" size="12" runat="server">&nbsp;</TD>
					<TD>To&nbsp;</TD>
					<TD><INPUT class="inputtext" id="txtToInstrID" style="WIDTH: 104px; HEIGHT: 20px" type="text"
							maxLength="14" size="12" runat="server">&nbsp;</TD>
				</TR>
				<TR>
					<TD>Location</TD>
					<TD><INPUT class="inputtext" id="txtLocation" style="WIDTH: 108px; HEIGHT: 20px" type="text"
							maxLength="15" size="12" name="txtLocation" runat="server"> <INPUT class="inputbutton" id="cmdSearchLocations" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchLocations_onclick()"
							type="button" value="..." name="cmdSearchLocations" runat="server">&nbsp;</TD>
					<TD>Instr No From
					</TD>
					<TD style="WIDTH: 107px"><INPUT class="inputtext" id="txtFromInstrNo" style="WIDTH: 78px; HEIGHT: 20px" type="text"
							maxLength="14" onchange="CopyTo(this.value,'txtToInstrNo');" size="7" name="txtFromInstrNo" runat="server"></TD>
					<TD>To</TD>
					<TD><INPUT class="inputtext" id="txtToInstrNo" style="WIDTH: 78px; HEIGHT: 20px" type="text"
							maxLength="14" size="7" name="txtToInstrNo" runat="server"></TD>
				</TR>
				<TR>
					<TD style="HEIGHT: 25px">Branch Code</TD>
					<TD style="HEIGHT: 25px" colSpan="1"><INPUT class="inputtext" id="txtBranch" onblur="addZerosToLeft(this)" style="WIDTH: 108px; HEIGHT: 20px"
							type="text" maxLength="6" size="11" name="Text2" runat="server">&nbsp;<INPUT class="inputbutton" id="cmdSearchBranch" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchBranch_onclick();"
							type="button" value="..." name="Button1" runat="server">&nbsp;&nbsp;</TD>
					<TD style="HEIGHT: 25px">Batch No From</TD>
					<TD style="WIDTH: 107px; HEIGHT: 25px"><INPUT class="inputtext" id="txtFromBatch" style="WIDTH: 78px; HEIGHT: 20px" type="text"
							maxLength="9" onchange="CopyTo(this.value,'txtToBatch');" size="7" name="txtFromBatch" runat="server"></TD>
					<TD style="HEIGHT: 25px">To</TD>
					<TD style="HEIGHT: 25px"><INPUT class="inputtext" id="txtToBatch" style="WIDTH: 78px; HEIGHT: 20px" type="text"
							maxLength="9" size="7" name="txtToBatch" runat="server"></TD>
				</TR>
				<TR>
					<TD>Entry By</TD>
					<TD><INPUT class="InputText" id="txtUserId" style="WIDTH: 108px; HEIGHT: 20px" maxLength="8"
							size="12" name="txtUserId" runat="server">&nbsp;<BUTTON class="InputButton" id="txtSearchUser" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchUsers_onclick();"
							name="cmdSaveBtn" type="button" runat="server">...</BUTTON></TD>
					<TD>Export Date&nbsp;From&nbsp;&nbsp;</TD>
					<TD style="WIDTH: 107px"><INPUT class="inputtext" id="txtFromDate" style="WIDTH: 78px; HEIGHT: 20px" type="text"
							maxLength="10" size="7" value="dd/mm/yyyy" name="Text1" runat="server"><font color="red">*</font></TD>
					<TD>To</TD>
					<TD><INPUT class="InputText" id="txtToDate" style="WIDTH: 78px; HEIGHT: 20px" type="text" maxLength="10"
							size="7" value="dd/mm/yyyy" name="Text2" runat="server"><font color="red">*</font></TD>
				</TR>
				<TR>
					<TD></TD>
					<TD>
						<asp:checkbox id="ChkBranchwise" runat="server" Width="160px" Text="Branchwise Report"></asp:checkbox></TD>
					<TD></TD>
					<TD style="WIDTH: 107px"></TD>
					<TD></TD>
					<TD></TD>
				</TR>
				<TR>
					<TD></TD>
					<TD></TD>
					<TD></TD>
					<TD style="WIDTH: 107px"></TD>
					<TD></TD>
					<TD></TD>
				</TR>
				<TR>
					<TD align="right" colSpan="6">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; <INPUT id="hdnLeftMargin" style="WIDTH: 21px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="0" name="hdnLeftMargin" runat="server"> <INPUT id="hdnLinesPerPage" style="WIDTH: 29px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="75" name="hdnLinesPerPage" runat="server"> <INPUT id="hdnPrintedStny" style="WIDTH: 24px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="N" name="hdnPrintedStny" runat="server"> <INPUT id="hdnCharsPerRow" style="WIDTH: 27px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="100" name="hdnCharsPerRow" runat="server"> <INPUT id="hdnTopMargin" style="WIDTH: 25px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="0" name="hdnTopMargin" runat="server">&nbsp; <INPUT id="hdnBottomMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="0" name="hdnBottomMargin" runat="server"> <INPUT id="hdnRightMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="0" name="hdnRightMargin" runat="server"> <INPUT id="hdnFormFeed" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
							value="Y" name="hdnFormFeed" runat="server"> <INPUT id="DisplayType" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
							name="DisplayType" runat="server" value="VIEW"><INPUT id="ExportType" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
							name="ExportType" runat="server" value="PDF">
						<asp:checkbox id="chkTextFile" runat="server" Width="68px" Checked="True" Text="Text File"></asp:checkbox>&nbsp;
						<asp:button id="cmdView" accessKey="v" runat="server" CssClass="inputbutton" Width="80px" Text="View Report"
							Height="20px"></asp:button>
						<INPUT class="inputButton" id="cmdConfig" style="WIDTH: 80px; HEIGHT: 20px" accessKey="f"
							onclick="configOnclick()" type="button" value="Configure" name="cmdConfig"> <INPUT class="inputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="C"
							onclick="cmdClearOnclick()" type="button" value="Clear" name="cmdClear"></TD>
				</TR>
			</TABLE>
		</form>
		<IFRAME style="DISPLAY: none; Z-INDEX: 102; LEFT: 20px; WIDTH: 300px; POSITION: absolute; TOP: 235px; HEIGHT: 75px"
			name="framex"></IFRAME>
	</body>
</HTML>
