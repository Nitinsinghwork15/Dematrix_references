<%@ Page language="c#" Codebehind="FRM_RPT_BILL_FranchiseSharing.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.Reports.FRM_RPT_BILL_FranchiseSharing" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>FRM_RPT_BILL_BrwisechrgSummary</title>
		<meta name="GENERATOR" Content="Microsoft Visual Studio 7.0">
		<meta name="CODE_LANGUAGE" Content="C#">
		<meta name="vs_defaultClientScript" content="JavaScript">
		<meta name="vs_targetSchema" content="http://schemas.microsoft.com/intellisense/ie5">
		<LINK href="../css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="../css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../../core/scripts/maskcontrols.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../../cdsl/scripts/util.js"></SCRIPT>
		<script language="javascript">
		function cmdClear_onClick()
		{
			document.all("txtFromDate").value="dd/mm/yyyy"
			document.all("txtToDate").value="dd/mm/yyyy"
			document.all("txtBranch").value=""
			document.all("chkWithPostal").checked=0;
		}
		function cmdView_onClick()
		{
				var retVal = false;
				var sYear = new String()
				var sFromDate = document.all("txtFromDate").value;
				var sToDate = document.all("txtToDate").value;
				
				retVal = isDate(sFromDate,"dd/MM/yyyy") 
						&& isDate(sToDate,"dd/MM/yyyy") ;
						
				
				if(!retVal) 
				{
					alert("Enter valid date range")
				}
				if(retVal) 
				{
					sYear = sFromDate;
					if (sYear.substr(6,4)*1 < 1753)
					{
						alert("Invalid From Date");
						return false;	
					}

					
				var retValCompare = compareDates(sFromDate,sToDate);
					if(!retValCompare)
					{
					alert("Error, From Date is greater than To Date.");
					return(retValCompare);
					}
				}
				return(retVal);
				
			}
		function configOnclick()
		{
		var oArg = new Object();
			var oArgType= new Object();	
			if(document.all("chkTextFile1").checked)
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
				
				
				oArg.colPerLineMin = 85; 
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
		/*
			var oArg = new Object();		 				
				//oArg.colPerLine = 80; 
				//oArg.linesPerPage = 70 ;				
				//oArg.printedStationary = 'N' ;
				//oArg.topMargin  = 2;
				//oArg.leftMargin = 2;		
								
				oArg.topMargin = document.all("hdnTopMargin").value 
				oArg.leftMargin = document.all("hdnLeftMargin").value  
				oArg.colPerLine = document.all("hdnCharsPerRow").value 
				oArg.linesPerPage  = document.all("hdnLinesPerPage").value  
				if (document.all("hdnPrintedStny").checked)
					oArg.printedStationary   =  "Y";
				else 
					oArg.printedStationary   =  "N";
												
				oArg.colPerLineMax = 100; 
				oArg.linesPerPageMax = 70 ;				
				///oArg.printedStationaryMax = 'N' ;
				oArg.topMarginMax  = 2;
				oArg.leftMarginMax = 2;			
				
				oArg.colPerLineMin = 85; 
				oArg.linesPerPageMin = 70 ;				
				///oArg.printedStationaryMax = 'N' ;
				oArg.topMarginMin  = 2;
				oArg.leftMarginMin = 2;							
							  								
							  								
							  								
				var oRetValue = window.showModalDialog("../../Core/POP_RPT_Config.aspx",oArg,"dialogWidth:400px;dialogHeight:300px");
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
				if (e.name == "txtFromClientId" 
					|| e.name == "txtToClientId" 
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
		function cmdSearchClient_OnClick(Dest)
		{ 
			var retVal; 
			retVal = window.showModalDialog("../FrameBOClientHelpList.htm"); 
			if (retVal != null && Dest == "FROM")
				document.all("txtFromClientId").value=retVal.ClientId;
			else if (retVal != null && Dest == "TO")
				document.all("txtToClientId").value=retVal.ClientId;
			return;
		}
		function cmdSearchBranch_onclick()
		{
		var oArg = new Object();
		oArg.IsFranchisee ="Y"
		var retVal = window.showModalDialog("../../Core/frameBankSearch.htm",oArg);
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
				return true;
					
				var retVal = false;
				var sYear = new String()
				var sFromDate = document.all("txtFromDate").value;
				var sToDate = document.all("txtToDate").value;
				
				retVal = isDate(sFromDate,"dd/MM/yyyy") 
						&& isDate(sToDate,"dd/MM/yyyy") ;
						
				
				if(!retVal) 
				{
					alert("Enter valid date range")
				}
				if(retVal) 
				{
					sYear = sFromDate;
					if (sYear.substr(6,4)*1 < 1753)
					{
						alert("Invalid From Date");
						return false;	
					}

					
				var retValCompare = compareDates(sFromDate,sToDate);
					if(!retValCompare)
					{
					alert("Error, From Date is greater than To Date.");
					return(retValCompare);
					}
				}
				
				return(retVal);
				
			}
			function DisableTieUpBank() {
			    if (document.all("chkTextFile1").checked == true) {
			        document.getElementById("cmdTieupBank").disabled = true;
			    }
			    else
			        document.getElementById("cmdTieupBank").disabled = false;
			}
		</script>
	</HEAD>
	<body onload="addhandlers(document.all)">
		<form id="FRM_RPT_BILL_BrwisechrgSummary" method="post" runat="server">
			<TABLE id="Table1" cellPadding="1" width="60%" border="0">
				<TR>
					<TD>
						<asp:Label id="lblTitle" runat="server" CssClass="pagetitle" Width="221px">Franchise Sharing Report</asp:Label></TD>
				</TR>
				<TR>
					<TD>
						<asp:Label id="lblMessage" runat="server" Width="131px" CssClass="LabelError"></asp:Label></TD>
				</TR>
			</TABLE>
			<TABLE id="Table3" cellPadding="1" width="60%" border="0" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; BORDER-BOTTOM: 1px solid">
				<TR>
					<TD>Branch</TD>
					<TD colSpan="3">
						<asp:textbox id="txtBranch" runat="server" Width="52px" CssClass="inputtext" Height="20px" MaxLength="6"></asp:textbox>
						<INPUT class="inputbutton" id="cmdSearchBranch" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchBranch_onclick();"
							type="button" value="..." name="cmdSearchBranch"></TD>
				</TR>
				<TR>
					<TD></TD>
					<TD colSpan="3">
						<asp:CheckBox id="chkWithPostal" runat="server" Text="With Postal"></asp:CheckBox>
						<asp:CheckBox id="chkWithServiceTax" runat="server" Text="With Service Tax"></asp:CheckBox>
						<asp:CheckBox id="chkWithOtherIncome" runat="server" Text="With Other Income"></asp:CheckBox>
						</TD>
				</TR>
				<TR>
					<TD width="20%">Date From</TD>
					<TD width="18%">
						<INPUT class="inputtext" id="txtFromDate" style="WIDTH: 77px; HEIGHT: 20px" type="text"
							maxLength="10" value="dd/mm/yyyy" name="txtFromDate" runat="server" size="7">&nbsp;
						<DIV style="DISPLAY: inline; WIDTH: 3px; COLOR: red; HEIGHT: 15px" ms_positioning="FlowLayout">*</DIV>
					</TD>
					<TD width="7%">&nbsp;To</TD>
					<TD>
						<INPUT class="inputtext" id="txtToDate" style="WIDTH: 76px; HEIGHT: 20px" type="text" maxLength="10"
							value="dd/mm/yyyy" name="txtToDate" runat="server" size="7">&nbsp;
						<DIV style="DISPLAY: inline; WIDTH: 3px; COLOR: red; HEIGHT: 15px" ms_positioning="FlowLayout">*</DIV>
						<BUTTON class="InputButton" id="cmdBillPeriodDetails" style="WIDTH: 20px; HEIGHT: 20px"
							onclick="ShowBillDetailsPeriods('REPORT','GN','txtFromDate,txtToDate');" tabIndex="0"
							name="cmdBillPeriodDetails" type="button" value="Save">...</BUTTON>
					</TD>
				</TR>
				<TR>
					<TD colSpan="4" align="right"><INPUT id="ExportType" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
							value="PDF" name="ExportType" runat="server"> <INPUT id="hdnCharsPerRow" style="WIDTH: 21px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="85" name="hdnCharsPerRow" runat="server"> <INPUT id="hdnPrintedStny" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="N" name="hdnPrintedStny" runat="server"> <INPUT id="hdnLeftMargin" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="0" name="hdnLeftMargin" runat="server"> <INPUT id="hdnLinesPerPage" style="WIDTH: 21px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="70" name="hdnLinesPerPage" runat="server"> <INPUT id="hdnSessionUserId" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="Hidden1"
							runat="server"> <INPUT id="hdnTopMargin" style="WIDTH: 17px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="0" name="hdnTopMargin" runat="server"> <INPUT id="hdnBottomMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="0" name="hdnBottomMargin" runat="server"> <INPUT id="hdnRightMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="0" name="hdnRightMargin" runat="server"> <INPUT id="hdnFormFeed" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
							value="Y" name="hdnFormFeed" runat="server"> <INPUT id="DisplayType" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
							name="DisplayType" runat="server" value="VIEW">
                        <input type="checkbox" id="chkTextFile1" name="chkTextFile1" runat="server" onclick="DisableTieUpBank()" />Text File
                        <input type="button" id="cmdTieupBank" name="cmdTieupBank" runat="server" value="Tieup Bank" />
						<INPUT class="InputButton" id="cmdView" style="WIDTH: 80px; HEIGHT: 20px" accessKey="V"
							type="submit" value="View Report" name="cmdView" runat="server" onclick="return cmdView_onClick();">
						<INPUT class="inputButton" id="cmdConfig" style="WIDTH: 80px; HEIGHT: 20px" accessKey="F"
							onclick="configOnclick()" type="button" value="Configure" name="cmdConfig"> <INPUT class="InputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="C"
							type="button" value="Clear" name="cmdClear" onclick="cmdClear_onClick()"></TD>
				</TR>
			</TABLE>
		</form>
	</body>
</HTML>
