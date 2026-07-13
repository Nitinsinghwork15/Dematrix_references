<%@ Page language="c#" Codebehind="FRM_RPT_INS_CDASImportExportStaticstics.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.Reports.FRM_RPT_INS_CDASImportExportStaticstics" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>FRM_RPT_INS_DPMInstruction</title>
		<meta name="GENERATOR" content="Microsoft Visual Studio 7.0">
		<meta name="CODE_LANGUAGE" content="C#">
		<meta name="vs_defaultClientScript" content="JavaScript">
		<meta name="vs_targetSchema" content="http://schemas.microsoft.com/intellisense/ie5">
		<LINK rel="stylesheet" type="text/css" href="../css/eDPBOSS.css">
		<LINK rel="stylesheet" type="text/css" href="../css/menu.css">
		<LINK rel="stylesheet" type="text/css" href="css/tabsheet.css">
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
			
			retVal=true;		
			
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
			if ((sFromBatch.length != 0) && (sToBatch.length != 0))
			{
				if(sFromBatch == 0 || sToBatch== 0)
				{
				alert("Enter valid Batch range,Batch No cannot be 0.")
				return false;
				}
			}
			
			/*if (document.all("chkInstrcuction").checked==false)
			  if(document.all("chkAccount").checked==false)
			    if(document.all("chkSignature").checked==false)
			      if(document.all("chkAccModification").checked==false)
			        {
			            alert("Select one option to show report");
			            return false;
			        }*/
			var cnt=0;
			if (document.all("chkInstrcuction").checked==true)
			   ++cnt;
			if(document.all("chkAccount").checked==true)
			   ++cnt;
			if(document.all("chkSignature").checked==true)
			   ++cnt;
			if(document.all("chkAccModification").checked==true)
			   ++cnt;
			if(document.all("chkSlipIssuance").checked==true)
			   ++cnt;
			if(document.all("chkSlipBlocking").checked==true)
			   ++cnt;
			   
			if(cnt>1)
			{
			   alert("select only one option from \n Client,Instruction,Slip Issuance,Slip Blocking,Client Modification,Signature Modification to show report")
				return false;
			}
			if(cnt<1)
			{
			  alert("Select at lease one option from \n Client,Instruction,Slip Issuance,Slip Blocking,Client Modification,Signature Modification to show report");
			            return false;
			}
			/*if(document.all("chkInstrcuction").checked==true && document.all("chkAccount").checked==true)
			{
				alert("Can Select Either Instruction Or Client Master")
				return false;
			}*/
			if ((sFromBatch.length != 0) && (sToBatch.length != 0) && isDate(sFromDate,"dd/mm/yyyy") && isDate(sToDate,"dd/mm/yyyy"))
			{
				alert("Can Enter either Date Range or batch no. Range");
				return false;
			}
			if ((sFromBatch.length != 0) && (sToBatch.length != 0))
			{
				//alert("can Enter either Date Range or batch no. Range");
				//return false;
			}
			else
			{
			retVal = isDate(sFromDate,"dd/mm/yyyy") 
				&& isDate(sToDate,"dd/mm/yyyy");
			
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
		<form id="FRM_RPT_INS_DPMInstruction" method="post" runat="server">
			<table>
				<TR>
					<TD style="HEIGHT: 20px" colSpan="3"><asp:label id="lblTitle" runat="server" Width="264px" CssClass="pagetitle">CDAS Import Export Statistics</asp:label></TD>
				</TR>
				<TR>
					<TD style="HEIGHT: 20px" colSpan="3"><asp:label id="lblMessage" runat="server" Width="142px" CssClass="LabelError"></asp:label><INPUT style="WIDTH: 16px; HEIGHT: 20px" id="hdnSessionUserId" size="1" type="hidden" name="Hidden1"
							runat="server"></TD>
				</TR>
			</table>
			<TABLE style="BORDER-BOTTOM: 1px solid; BORDER-LEFT: 1px solid; WIDTH: 656px; HEIGHT: 145px; BORDER-TOP: 1px solid; BORDER-RIGHT: 1px solid"
				id="Table2" border="0" cellSpacing="0" cellPadding="1">
				<TR>
					<TD style="WIDTH: 130px; HEIGHT: 23px">Report Type</TD>
					<TD style="WIDTH: 309px; HEIGHT: 23px"><INPUT id="OPtSum" CHECKED type="radio" name="OPtRpt" runat="server">Summary
						<INPUT id="OPtDtl" type="radio" name="OPtRpt" runat="server">Detail
					</TD>
					<TD style="WIDTH: 8px; HEIGHT: 23px"></TD>
					<TD style="HEIGHT: 23px"></TD>
				</TR>
				<TR>
					<TD style="WIDTH: 130px; HEIGHT: 23px">Instruction</TD>
					<TD style="WIDTH: 309px; HEIGHT: 23px"><SELECT style="WIDTH: 167px" id="lstInstructionType" name="lstInstructionType" runat="server">
							<OPTION selected></OPTION>
						</SELECT>
					</TD>
					<TD style="WIDTH: 8px; HEIGHT: 23px"></TD>
					<TD style="HEIGHT: 23px"></TD>
				</TR>
				<TR>
					<TD style="WIDTH: 130px; HEIGHT: 23px">Batch No From</TD>
					<TD style="WIDTH: 309px; HEIGHT: 23px"><INPUT style="WIDTH: 75px; HEIGHT: 20px" id="txtFromBatch" class="inputtext" onchange=";CopyTo(this.value,'txtToBatch');"
							maxLength="9" name="txtFromBatch" runat="server">To <INPUT style="WIDTH: 75px; HEIGHT: 20px" id="txtToBatch" class="inputtext" maxLength="9"
							name="txtToBatch" runat="server">
					</TD>
					<TD style="WIDTH: 8px; HEIGHT: 23px"></TD>
					<TD style="HEIGHT: 23px"></TD>
				</TR>
				<TR>
					<TD style="WIDTH: 130px; HEIGHT: 3px">Export Date From</TD>
					<TD style="WIDTH: 309px; HEIGHT: 3px">
						<INPUT style="WIDTH: 77px; HEIGHT: 20px" id="txtFromDate" class="inputtext" value="dd/mm/yyyy"
							maxLength="10" size="7" name="txtFromDate" runat="server"> <FONT color="#003333">
							<FONT color="#ff9966"><FONT color="#ff9966">*</FONT></FONT> To&nbsp; <INPUT style="WIDTH: 77px; HEIGHT: 20px" id="txtToDate" class="InputText" value="dd/mm/yyyy"
								maxLength="10" size="7" name="txtToDate" runat="server"><FONT color="#ff9966"><FONT color="#ff9966">*</FONT></FONT></FONT></TD>
					<TD style="WIDTH: 8px; HEIGHT: 3px"></TD>
					<TD style="WIDTH: 164px; HEIGHT: 3px"><font color="#ff9966"><FONT color="#ff9966"></FONT></font></TD>
				</TR>
				<TR>
					<TD style="HEIGHT: 3px"><INPUT id="chkAccount" type="checkbox" name="chkAccount" runat="server">
						Client Master</TD>
					<TD style="HEIGHT: 3px"><INPUT id="chkInstrcuction" CHECKED type="checkbox" name="chkInstrcuction" runat="server">Instruction&nbsp;<INPUT style="Z-INDEX: 0" id="chkSlipIssuance" type="checkbox" name="chkSlipIssuance" runat="server">&nbsp;Slip 
						Issuance&nbsp;&nbsp;<INPUT style="Z-INDEX: 0" id="chkSlipBlocking" type="checkbox" name="chkSlipBlocking" runat="server">&nbsp;Slip 
						Blocking
					</TD>
					<TD style="HEIGHT: 3px"><input id="chkSignature" type="checkbox" name="chkSignature" runat="server">Signature 
						Modification
					</TD>
					<TD style="HEIGHT: 3px"><input id="chkAccModification" type="checkbox" name="chkAccModification" runat="server">Client 
						Modification <INPUT style="Z-INDEX: 0" id="ExportType" value="PDF" maxLength="2" size="1" type="hidden"
							name="ExportType" runat="server">
					</TD>
				</TR>
				<TR>
					<TD style="WIDTH: 130px; HEIGHT: 3px"><INPUT id="chkAccptRecords" CHECKED type="checkbox" name="chkAccptRecords" runat="server">&nbsp;Accepted 
						Records</TD>
					<TD style="WIDTH: 309px; HEIGHT: 3px"><INPUT id="chkRejRecords" CHECKED type="checkbox" name="chkRejRecords" runat="server">&nbsp;Rejected 
						Records&nbsp;&nbsp;<INPUT id="chkPartiallyAccpt" CHECKED type="checkbox" name="chkPartiallyAccpt" runat="server">&nbsp;Partially 
						Accepted Records</TD>
					<TD style="WIDTH: 8px; HEIGHT: 3px"><INPUT id="chkResPending" CHECKED type="checkbox" name="chkResPending" runat="server"></TD>
					<TD style="WIDTH: 164px; HEIGHT: 3px">&nbsp;Response Pending</TD>
				</TR>
				<TR>
				</TR>
				<TR>
					<TD colSpan="8" align="right"><INPUT style="WIDTH: 20px; HEIGHT: 19px" id="hdnBottomMargin" value="0" maxLength="2" size="1"
							type="hidden" name="hdnBottomMargin" runat="server"> <INPUT style="WIDTH: 20px; HEIGHT: 19px" id="hdnRightMargin" value="0" maxLength="2" size="1"
							type="hidden" name="hdnRightMargin" runat="server"> <INPUT style="WIDTH: 20px; HEIGHT: 19px" id="hdnFormFeed" value="Y" maxLength="2" size="1"
							type="hidden" name="hdnFormFeed" runat="server"> <INPUT style="WIDTH: 25px; HEIGHT: 19px" id="hdnTopMargin" value="0" maxLength="2" size="1"
							type="hidden" name="hdnTopMargin" runat="server"> <INPUT style="WIDTH: 27px; HEIGHT: 19px" id="hdnCharsPerRow" value="112" maxLength="2"
							size="1" type="hidden" name="hdnCharsPerRow" runat="server"> <INPUT style="WIDTH: 24px; HEIGHT: 19px" id="hdnPrintedStny" value="Y" maxLength="2" size="1"
							type="hidden" name="hdnPrintedStny" runat="server"> <INPUT style="WIDTH: 29px; HEIGHT: 19px" id="hdnLinesPerPage" value="70" maxLength="2"
							size="1" type="hidden" name="hdnLinesPerPage" runat="server"> <INPUT style="WIDTH: 21px; HEIGHT: 19px" id="hdnLeftMargin" value="0" maxLength="2" size="1"
							type="hidden" name="hdnLeftMargin" runat="server"><INPUT style="WIDTH: 15px; HEIGHT: 19px" id="DisplayType" value="VIEW" maxLength="2" size="1"
							type="hidden" name="DisplayType" runat="server">&nbsp;&nbsp;
						<asp:checkbox id="chkTextFile" runat="server" Width="68px" Text="Text File" Checked="True"></asp:checkbox>&nbsp;
						<asp:button accessKey="V" id="cmdView" runat="server" Width="80px" CssClass="inputbutton" Text="View Report"
							Height="20px"></asp:button>&nbsp;<INPUT accessKey="f" style="WIDTH: 80px; HEIGHT: 20px" id="cmdConfig" class="inputButton"
							onclick="configOnclick()" value="Configure" type="button" name="cmdConfig"> <INPUT class="inputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="C"
							onclick="cmdClear_onclick()" type="button" value="Clear" name="cmdClear"></TD>
				</TR>
			</TABLE>
		</form>
	</body>
</HTML>
