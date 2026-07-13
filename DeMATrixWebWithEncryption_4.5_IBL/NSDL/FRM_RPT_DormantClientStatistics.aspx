<%@ Page language="c#" Codebehind="FRM_RPT_DormantClientStatistics.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.Reports.FRM_RPT_DormantClientStatics" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>FRM_RPT_DormantClientDetails</title>
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/tabsheet.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/IndividualAccnt.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<script language="javascript">
		
		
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
				oArg.printedStationary = document.all("hdnPrintedStny").value ;
				oArg.bottomMargin = document.all("hdnBottomMargin").value ;				
				oArg.RightMargin = document.all("hdnRightMargin").value ;
				oArg.formFeed = document.all("hdnFormFeed").value  ;								
				oArg.DisplayType= document.all("DisplayType").value;
												
				oArg.colPerLineMax = 140; 
				oArg.linesPerPageMax = 50 ;				
				oArg.topMarginMax  = 5;					 
				oArg.leftMarginMax = 5;	
				// new 		 			
				oArg.leftMarginMax = 15;													
				oArg.bottomMarginMax = 11 ;
				oArg.RightMarginMax = 15;
				
				
				oArg.colPerLineMin = 90; 
				oArg.linesPerPageMin = 75 ;				
				oArg.topMarginMin = 0;					 
				oArg.leftMarginMin = 0;							
				oArg.bottomMarginMin= 0 ;
				oArg.RightMarginMin = 0;	
				
				var oRetValue = window.showModalDialog("../core/POP_RPT_Config.aspx",oArg,"dialogWidth:400px;dialogHeight:300px");
				
				SetReportConfig(oRetValue);
				document.all("DisplayType").value=oRetValue.DisplayType;		
				}
				else
			{
				oArgType.ExportType=document.all("ExportType").value;
				var oReturnValue= window.showModalDialog("../nsdl/RPT_ExportType.aspx",oArgType,"dialogWidth:400px;dialogHeight:300px");
				SetReportConfig(oRetValue);
				//SetReportTypeConfig(oReturnValue);
				document.all("ExportType").value= oReturnValue.ExportType;
				document.all("DisplayType").value=oReturnValue.Download;		
				//document.all("ExportType").value = "EXCEL";
				//alert(document.all("ExportType").value);
			}
		}
		function cmdSearchBranch_onclick() 
		{
			var sUserId; 
			sUserId = document.all("hdnSessionUserId").value; 
			var retVal;
			retVal = window.showModalDialog("../nsdl/FrameBranchHelpList.htm"); 
			if (retVal != null)
			{				
				document.all("txtBranch").value =retVal.BranchCode;
				document.all("txtBranchName").value =retVal.BranchName;
			}
 
		}
		
		
		
	/*	function cmdSearchClient_OnClick(Dest)
		{ 
			var retVal; 
			retVal = window.showModalDialog("FrameBOClientHelpList.htm"); 
			if (retVal != null && Dest == "FROM")
				document.all("txtFromClient").value=retVal.ClientId;
			else if (retVal != null && Dest == "TO")
				document.all("txtToClient").value=retVal.ClientId;
			return;
		}
		*/
		
		function rdoDetailed_Onclick()
		{
		 document.all("rdoDetailed").checked = true;
		}
		function rdoSummary_Onclick()
		{
		 document.all("rdoSummary").checked = true;
		}
		
		function cmdClearOnclick()
		{
		  document.all("txtDateFrom").value = "dd/mm/yyyy";
		  document.all("txtDateTo").value = "dd/mm/yyyy";
		  document.all("chkWithNilHold").checked = false;
		  document.all("chkWithNilTran").checked = false;
		  document.all("txtBranch").value = "";
		  document.all("txtBranchName").value = "";
		}
			function ValidateInputs()
		{
		
			var retVal = false;
										
			var eFromDate = document.all("txtDateFrom").value;
			var eToDate = document.all("txtDateTo").value;
			
			if((eFromDate == "dd/mm/yyyy") && (eToDate == "dd/mm/yyyy"))
			{
			 alert("Enter From Date and To Date");
			 return false;
			}
			
			if(eFromDate == "dd/mm/yyyy")
			{
			 alert("Enter From Date");
			 return false;
			}
			
			if(eToDate == "dd/mm/yyyy")
			{
				alert("Enter To Date");
				return false;
			}
			
			if(!ValidateDate(eFromDate))
			{
				alert("Invalid Search Filter From Date");
				return false;
			}
			
			if(!ValidateDate(eToDate))
			{
				alert(" Invalid Search Filter To Date");
				return false;			
			}
	
			if((isDate(eFromDate,'dd/mm/yyyy')) && isDate(eToDate,'dd/mm/yyyy'))		
			{
				if(!compareDates(eFromDate,eToDate))
				{
					alert("To Date Must be Greater than From Date");
					document.all("txtDateFrom").value="dd/mm/yyyy";
					document.all("txtDateTo").value="dd/mm/yyyy";
					return false;
				}
			}	
			if(
			(document.all("chkWithNilHold").checked == false && document.all("chkWithNilTran").checked ==false )
				)
			 {
			  alert("Select aleast one of With Nil Holding and With Nil Transaction");
			  return false;
			 }
	         return true;
			}
		
				
		function addhandlers(f)
		{
			for(var i = 0; i < f.length; i++){
			var e = f[i];      
	         
					// Dates      
				if (e.name == "txtDateFrom" ||  
					e.name == "txtDateTo") 
				{        
					e.onkeydown = new Function("date_onkeydown();");								
				}        
	 
				else 
				{        
					e.onkeypress = new Function ("eventHandler('STRING')") ;	
				}    
			
			}  
			return true ;
		}
		
		</script>
	</HEAD>
	<body topMargin="2" onload="addhandlers(document.all);InitializeMenuArea();">
		<DIV style="Z-INDEX: 1; LEFT: 50px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 10px">
			<form id="FRM_RPT_INS_InstructionDetails" method="post" runat="server">
				<table>
					<TR>
						<TD><asp:label id="lblTitle" runat="server" CssClass="pagetitle" Width="272px">  Dormant Client Statistics</asp:label></TD>
					</TR>
					<TR>
						<TD><asp:label id="lblMsg" runat="server" Width="199px" ForeColor="Black"></asp:label></TD>
					</TR>
				</table>
				<TABLE id="Table1" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; WIDTH: 408px; BORDER-BOTTOM: 1px solid; HEIGHT: 113px"
					cellSpacing="0" cellPadding="1" width="408" border="0">
					<TR>
						<TD style="WIDTH: 81px; HEIGHT: 24px"></TD>
						<TD style="HEIGHT: 24px" colSpan="2"><input type="radio" id="rdoSummary" name="rdoSumDet" runat="server" CHECKED onclick="rdoSummary_Onclick();">&nbsp;Statistics 
							Summary&nbsp;<input type="radio" id="rdoDetailed" name="rdoSumDet" runat="server" onclick="rdoDetailed_Onclick()">&nbsp;Detailed
						</TD>
					</TR>
					<TR>
						<TD style="WIDTH: 81px; HEIGHT: 24px">Branch</TD>
						<td style="HEIGHT: 24px" colSpan="2"><INPUT class="inputtext" id="txtBranch" style="WIDTH: 78px; HEIGHT: 20px" type="text" maxLength="6"
								name="txtBranch" runat="server">&nbsp;<INPUT class="inputbutton" id="cmdSearchBranch" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchBranch_onclick();"
								type="button" value="..." name="Button1" runat="server">&nbsp;<input class="inputtext" id="txtBranchName" style="WIDTH: 194px; HEIGHT: 20px" readOnly
								type="text" size="27" name="txtBranchName" runat="server" Height="20px"></td>
					</TR>
					<TR>
						<TD style="WIDTH: 81px">Date From</TD>
						<TD><INPUT class="inputtext" id="txtDateFrom" onkeydown="date_onkeydown()" style="WIDTH: 78px; HEIGHT: 20px"
								type="text" maxLength="10" value="dd/mm/yyyy" name="txtDateFrom" runat="server"><font color="#ff0066">*</font>&nbsp;To&nbsp;
							<INPUT class="inputtext" id="txtDateTo" onkeydown="date_onkeydown()" style="WIDTH: 78px; HEIGHT: 20px"
								type="text" maxLength="10" value="dd/mm/yyyy" name="txtDateTo" runat="server"><font color="#ff0066">*</font></TD>
					</TR>
					<TR>
						<TD colSpan="2"><input id="chkWithNilHold" type="checkbox" name="chkWithNilHold" runat="server">&nbsp;With 
							Nil Holdings
						</TD>
					</TR>
					<TR>
						<TD colSpan="2"><input id="chkWithNilTran" type="checkbox" name="chkWithNilTran" runat="server">&nbsp;With 
							Nil Transactions
						</TD>
					</TR>
					<TR>
						<TD align="right" colSpan="6">&nbsp;&nbsp; <INPUT id="hdnBottomMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnBottomMargin" runat="server"> <INPUT id="hdnRightMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnRightMargin" runat="server"> <INPUT id="hdnFormFeed" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="Y" name="hdnFormFeed" runat="server">&nbsp; <INPUT id="hdnLeftMargin" style="WIDTH: 21px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnLeftMargin" runat="server">&nbsp; <INPUT id="hdnLinesPerPage" style="WIDTH: 29px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="75" name="hdnLinesPerPage" runat="server">&nbsp; <INPUT id="hdnPrintedStny" style="WIDTH: 24px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="N" name="hdnPrintedStny" runat="server"> <INPUT id="hdnCharsPerRow" style="WIDTH: 27px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="78" name="hdnCharsPerRow" runat="server"> <INPUT id="hdnTopMargin" style="WIDTH: 25px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnTopMargin" runat="server"><INPUT id="hdnSessionUserId" style="WIDTH: 25px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" name="hdnSessionUserId" runat="server"><INPUT id="ExportType" style="WIDTH: 25px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="PDF" name="ExportType" runat="server"><input id="chkTextFile" type="checkbox" CHECKED name="chkTextFile" runat="server">
							&nbsp;Text File <INPUT class="InputButton" id="cmdView" style="WIDTH: 80px; HEIGHT: 20px" accessKey="v"
								onclick="return ValidateInputs();" type="submit" value="View Report" name="cmdView" runat="server">&nbsp;<INPUT class="inputButton" id="cmdConfig" style="WIDTH: 80px; HEIGHT: 20px" accessKey="f"
								onclick="configOnclick()" type="button" value="Configure" name="cmdConfig"> <INPUT class="inputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="c"
								onclick="cmdClearOnclick()" type="button" value="Clear" name="cmdClear"> <INPUT id="DisplayType" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								name="DisplayType" runat="server" value="VIEW"></TD>
					</TR>
				</TABLE>
				&nbsp;
			</form>
			<iframe style="DISPLAY: none" name="framex"></iframe>
		</DIV>
	</body>
</HTML>
