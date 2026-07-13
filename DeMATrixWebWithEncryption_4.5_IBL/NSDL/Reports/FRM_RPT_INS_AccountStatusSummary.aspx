<%@ Page language="c#" Codebehind="FRM_RPT_INS_AccountStatusSummary.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.Reports.FRM_RPT_INS_AccountStatusSummary" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>FRM_RPT_INS_PendingFax</title>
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
		<SCRIPT language="Javascript" src="../../core/scripts/maskcontrols.js"></SCRIPT>
		<script language="javascript">
		function configOnclick()
		{
			var oArg = new Object();		 				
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

		function ClearFilter()
		{
			document.all("txtBranch").value = "";
			document.all("txtFromDate").value ="dd/mm/yyyy"; 
			document.all("txtToDate").value ="dd/mm/yyyy";
		}
		
		function chkTillDate_onClick()
		{ 
		  if(document.all("chkTillDate").checked) 
		  {
		  var businessdate=window.parent.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;
		  document.all("txtFromDate").value = businessdate;
		  document.all("txtToDate").value = businessdate;
		  document.all("txtToDate").disabled = true;
		  document.all("txtFromDate").disabled = true;
		  document.all("hdnTillDate").value = businessdate;
		  }
		  else
		  {
		  document.all("txtFromDate").value = "dd/mm/yyyy";
		  document.all("txtToDate").value = "dd/mm/yyyy";
		  document.all("txtToDate").disabled = false;
		  document.all("txtFromDate").disabled = false;
		  }
		}
		
		
		function addhandlers(f)
		{
		
		for(var i = 0; i < f.length; i++){
         var e = f[i];      
         
        // Dates      
               if (e.name == "txtFromDate" ||  
				 e.name == "txtToDate") 
			{        
				//old event e.onkeypress = new Function ("eventHandler('DATE')") ;		
				e.onkeydown = new Function("date_onkeydown();");								
			}        
 
			else if (e.name == "txtBranch")
			{        
				e.onkeypress = new Function ("eventHandler('NUMBER')") ;	
			}    
		 }  
		 return true ;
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
        
 		function submitMe()
			{
			 
				var retVal = false;
				var sFromDate = document.all("txtFromDate").value;
				var sToDate = document.all("txtToDate").value;

				if(sFromDate == "dd/mm/yyyy") 
				{
					//alert("Enter From Date")
					retVal=false;
				}
				if(sFromDate == "dd/mm/yyyy") 
				{
					//alert("Enter To Date")
					retVal=false;
				}
				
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
				if(retVal)
				{
				var businessdate = window.parent.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;
				var retValCompare1 = compareDates(sFromDate,businessdate);
				if(!retValCompare1)
					{
					alert("Error, From Date should be greater than Business Date.");
					return(retValCompare1);
					}
				
				}
				return(retVal);
			}

			function optReportType_onClick()
			{
                if(document.all("optSummary").checked)
                {                                   
					document.all("chkWithDPTotal").checked = false ;
					document.all("chkWithDPTotal").disabled = true ;
					document.all("chkTillDate").checked = false ;
					document.all("chkTillDate").disabled = true ;
					document.all("txtToDate").disabled = false;
					document.all("txtFromDate").disabled = false;
                  
                }
                else
                {
					document.all("chkWithDPTotal").checked = false ;
					document.all("chkWithDPTotal").disabled = false ;
					document.all("chkTillDate").checked = false ;
					document.all("chkTillDate").disabled = false ;    
					chkTillDate_onClick();              
               }   
            }
		</script>
	</HEAD>
	<body onload="addhandlers(document.all)" ms_positioning="GridLayout">
		<form id="Form1" method="post" target="framex" runat="server">
			<table>
				<TR>
					<TD colSpan="3"><asp:label id="lblTitle" runat="server" Width="264px" CssClass="pagetitle">Account Status Summary Report</asp:label><INPUT id="hdnSessionUserId" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="hdnSessionUserId"
							runat="server"></TD>
				</TR>
				<TR>
					<TD colSpan="3">
						<asp:label id="lblMessage" runat="server" Width="366px" CssClass="LabelError"></asp:label></TD>
				</TR>
			</table>
			<TABLE id="Table1" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; Z-INDEX: 101; LEFT: 8px; BORDER-LEFT: 1px solid; WIDTH: 420px; BORDER-BOTTOM: 1px solid; HEIGHT: 87px"
				cellSpacing="0" cellPadding="0" width="370" border="0">
				<TR>
					<TD style="HEIGHT: 21px"></TD>
					<TD style="HEIGHT: 21px">&nbsp;Type</TD>
					<TD style="HEIGHT: 21px" colSpan="2"><input type="radio" id="optSummary" name="ReportType" runat="server" VALUE="optSummary"
							onclick="optReportType_onClick();">Summary for Accounts opened closed 
						during the period
					</TD>
				</TR>
				<TR>
					<TD style="HEIGHT: 21px"></TD>
					<TD style="HEIGHT: 21px">&nbsp;</TD>
					<TD style="HEIGHT: 21px" colSpan="2">
						<input type="radio" id="optDetail" name="ReportType" runat="server" VALUE="optDetail" onclick="optReportType_onClick();"
							CHECKED> Process Status-wise Summary
					</TD>
				</TR>
				<TR>
					<TD style="HEIGHT: 21px"></TD>
					<TD style="HEIGHT: 21px"></TD>
					<TD style="HEIGHT: 21px" colSpan="2"><INPUT id="optBeneficiary" onclick="optReportType_onClick();" type="radio" value="optBeneficiary"
							name="ReportType" runat="server">Beneficiary Account Subtype-wise Summary</TD>
				</TR>
				<TR>
					<TD style="HEIGHT: 12px">
						<P>&nbsp;</P>
					</TD>
					<TD style="HEIGHT: 12px">&nbsp;Branch&nbsp;&nbsp;&nbsp;</TD>
					<TD style="HEIGHT: 12px">
						<INPUT class="inputtext" id="txtBranch" style="WIDTH: 128px; HEIGHT: 20px" type="text"
							maxLength="6" size="16" name="txtBranch" runat="server">&nbsp; <INPUT class="inputbutton" id="cmdSearchBranch" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchBranch_onclick()"
							type="button" value="..." name="cmdSearchLocations" runat="server"></TD>
				</TR>
				<TR>
					<TD style="HEIGHT: 11px"></TD>
					<TD style="HEIGHT: 11px">&nbsp;Date&nbsp;From
					</TD>
					<TD style="HEIGHT: 11px">
						<INPUT class="InputText" id="txtFromDate" style="WIDTH: 80px; HEIGHT: 20px" type="text"
							maxLength="10" size="8" value="dd/mm/yyyy" name="txtFromDate" runat="server">&nbsp;To&nbsp;
						<INPUT class="InputText" id="txtToDate" style="WIDTH: 81px; HEIGHT: 20px" type="text" maxLength="10"
							size="8" value="dd/mm/yyyy" name="txtToDate" runat="server">&nbsp;<input type="checkbox" name="chkTillDate" id="chkTillDate" runat="server" onclick="chkTillDate_onClick();">&nbsp; 
						Till Date</TD>
				</TR>
				<TR>
					<TD style="HEIGHT: 11px"></TD>
					<TD style="HEIGHT: 11px"></TD>
					<TD style="HEIGHT: 11px"><INPUT id="chkWithDPTotal" type="checkbox" name="chkWithDPTotal" runat="server">&nbsp;With&nbsp;Branch-wise 
						Details&nbsp;</TD>
				</TR>
				<TR>
					<TD height="10"></TD>
					<TD style="TEXT-ALIGN: right" colSpan="2" height="10">
						<asp:checkbox id="chkTextFile" runat="server" Width="68px" Enabled="False" Checked="True" Text="Text File"></asp:checkbox>
						<asp:button id="cmdView" accessKey="v" runat="server" CssClass="inputbutton" Width="80px" Text="View Report"
							Height="20px"></asp:button>
						<INPUT class="inputButton" id="cmdConfig" style="WIDTH: 80px; HEIGHT: 20px" accessKey="f"
							onclick="configOnclick()" type="button" value="Configure" name="cmdConfig"> <INPUT class="inputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="C"
							onclick="ClearFilter();" type="button" value="Clear" name="cmdClear"></TD>
				</TR>
				<TR>
					<TD height="10"></TD>
					<TD height="10"></TD>
					<TD align="left" height="10">
						<INPUT id="hdnLeftMargin" style="WIDTH: 22px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="2" name="hdnLeftMargin" runat="server"> <INPUT id="hdnLinesPerPage" style="WIDTH: 30px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="75" name="hdnLinesPerPage" runat="server"> <INPUT id="hdnPrintedStny" style="WIDTH: 25px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="N" name="hdnPrintedStny" runat="server"> <INPUT id="hdnCharsPerRow" style="WIDTH: 28px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="80" name="hdnCharsPerRow" runat="server"> <INPUT id="hdnTopMargin" style="WIDTH: 26px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="2" name="hdnTopMargin" runat="server"> <INPUT id="hdnBottomMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="0" name="hdnBottomMargin" runat="server"> <INPUT id="hdnRightMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="0" name="hdnRightMargin" runat="server"> <INPUT id="hdnFormFeed" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
							value="Y" name="hdnFormFeed" runat="server"> <INPUT id="DisplayType" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
							name="DisplayType" runat="server" value="VIEW"><input type="hidden" name="hdnTillDate" id="hdnTillDate" runat="server" style="WIDTH: 80px; HEIGHT: 19px"
							size="8"></TD>
				</TR>
			</TABLE>
		</form>
		<iframe name="framex" style="DISPLAY:none; Z-INDEX:102; LEFT:50px; WIDTH:300px; POSITION:absolute; TOP:225px; HEIGHT:52px">
		</iframe>
	</body>
</HTML>
