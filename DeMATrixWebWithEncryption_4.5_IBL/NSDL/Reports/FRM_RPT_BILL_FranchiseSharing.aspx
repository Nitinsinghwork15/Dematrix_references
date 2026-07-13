<%@ Page language="c#" Codebehind="FRM_RPT_BILL_FranchiseSharing.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.Reports.FRM_RPT_BILL_FranchiseSharing" %>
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
		<SCRIPT language="Javascript" src="../../nsdl/scripts/util.js"></SCRIPT>
		<script language="javascript">
		function cmdClear_onClick()
		{
			document.all("txtFromDate").value="dd/mm/yyyy"
			document.all("txtToDate").value="dd/mm/yyyy" 
			document.all("txtBranch").value=""
			document.all("chkWithPostal").checked=0;
			document.all("chkWithServiceTax").checked=0;
		}
		function submitMe2()
		{
			/*	alert("ddds");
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
				alert(retVal);
				return(retVal);*/
				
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
				oArg.printedStationary = document.all("hdnPrintedStny").value ;
				oArg.bottomMargin = document.all("hdnBottomMargin").value ;				
				oArg.RightMargin = document.all("hdnRightMargin").value ;
				oArg.formFeed = document.all("hdnFormFeed").value  ;								
				oArg.DisplayType= document.all("DisplayType").value;							
				oArg.colPerLineMax = 100; 
				oArg.linesPerPageMax = 50 ;				
				oArg.topMarginMax  = 5;					 
				oArg.leftMarginMax = 5;	
				// new 		 			
				oArg.leftMarginMax = 15;													
				oArg.bottomMarginMax = 11 ;
				oArg.RightMarginMax = 15;
				
				
				oArg.colPerLineMin = 85; 
				oArg.linesPerPageMin = 75 ;				
				oArg.topMarginMin = 0;					 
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
				//SetReportConfig(oRetValue);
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
				if (e.name == "txtFromClientId" || e.name == "txtToClientId" )
				{   
					e.onkeypress = new Function ("eventHandler('NUMBER')");		
				}        
				else if (e.name == "txtFromDate" || e.name == "txtToDate" ) 
				{   
					e.onkeydown = new Function("date_onkeydown();");
				} 
				else if (e.name == "txtBranch")
				{
					e.onkeypress = new Function ("eventHandler('NUMBER')");	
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
			/*var retVal; 
			retVal = window.showModalDialog("../FrameBOClientHelpList.htm"); 
			if (retVal != null && Dest == "FROM")
				document.all("txtFromClientId").value=retVal.ClientId;
			else if (retVal != null && Dest == "TO")
				document.all("txtToClientId").value=retVal.ClientId;*/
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

			 
				var retVal = false;
				var sYear = new String()
				var sFromDate = document.all("txtFromDate").value;
				var sToDate = document.all("txtToDate").value;
				
				retVal = isDate(sFromDate,"dd/MM/yyyy")	&& isDate(sToDate,"dd/MM/yyyy") ;
						
				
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
	<body onload="addhandlers(document.all)" ms_positioning="GridLayout">
		<form id="FRM_RPT_BILL_BrwisechrgSummary" target="RptFrame" method="post" runat="server">
			<TABLE id="Table1">
				<TR>
					<TD>
						<asp:Label id="lblTitle" runat="server" Width="221px" CssClass="pagetitle">Franchise Sharing Report</asp:Label></TD>
				</TR>
				<TR>
					<TD>
						<asp:Label id="lblMessage" runat="server" CssClass="LabelError" Width="131px"></asp:Label></TD>
				</TR>
			</TABLE>
			<TABLE id="Table2" cellSpacing="0" cellPadding="1" width="60%" border="0" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; BORDER-BOTTOM: 1px solid">
				<TR>
					<TD>Branch&nbsp;&nbsp;&nbsp;&nbsp;</TD>
					<TD>
						<asp:textbox id="txtBranch" tabIndex="1" runat="server" Width="52px" CssClass="inputtext" Height="20px"
							MaxLength="6"></asp:textbox>
						<INPUT class="inputbutton" id="cmdSearchBranch" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchBranch_onclick();"
							type="button" value="..."></TD>
				</TR>
				<TR>
					<TD></TD>
					<TD>
						<asp:CheckBox id="chkWithPostal" runat="server" Text="With Postal"></asp:CheckBox>
						<asp:CheckBox id="chkWithServiceTax" runat="server" Text="With Service Tax"></asp:CheckBox></TD>
				</TR>
				<TR>
					<TD>Date From</TD>
					<TD>
						<INPUT class="inputtext" id="txtFromDate" style="WIDTH: 77px; HEIGHT: 20px" type="text"
							maxLength="10" value="dd/mm/yyyy" name="txtFromDate" runat="server" size="7">&nbsp;<FONT color="red">*</FONT>To
						<INPUT class="inputtext" id="txtToDate" style="WIDTH: 76px; HEIGHT: 20px" type="text" maxLength="10"
							value="dd/mm/yyyy" name="txtToDate" runat="server" size="7">&nbsp;<FONT color="red">*<BUTTON class="InputButton" id="cmdBillPeriodDetails" style="WIDTH: 20px; HEIGHT: 20px"
								onclick="ShowBillDetailsPeriods('REPORT','GN','txtFromDate,txtToDate');" tabIndex="5" name="cmdBillPeriodDetails" type="button" value="Save">...</BUTTON></FONT></TD>
				</TR>
				<TR>
					<TD align="right" colSpan="2">&nbsp; <INPUT id="hdnCharsPerRow" style="WIDTH: 21px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="85" name="hdnCharsPerRow" runat="server"> <INPUT id="hdnPrintedStny" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="N" name="hdnPrintedStny" runat="server"> <INPUT id="hdnLeftMargin" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="0" name="hdnLeftMargin" runat="server"> <INPUT id="hdnLinesPerPage" style="WIDTH: 21px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="70" name="hdnLinesPerPage" runat="server"> <INPUT id="hdnSessionUserId" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="Hidden1"
							runat="server"> <INPUT id="hdnTopMargin" style="WIDTH: 17px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="0" name="hdnTopMargin" runat="server"> <INPUT id="hdnBottomMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="0" name="hdnBottomMargin" runat="server"> <INPUT id="hdnRightMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="0" name="hdnRightMargin" runat="server"> <INPUT id="hdnFormFeed" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
							value="Y" name="hdnFormFeed" runat="server"> <INPUT id="ExportType" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
							value="PDF" name="ExportType" runat="server"><INPUT id="DisplayType" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
							name="DisplayType" runat="server" value="VIEW">
                        <input id="chkTextFile1"  onclick="DisableTieUpBank()" type="checkbox" name="chkTextFile1" runat="server">Text File&nbsp;
                        <input type="button" class="InputButton" id="cmdTieupBank" name="cmdTieupBank" value="Tieup Bank" onclick="submitMe();" runat="server" />                      
						<INPUT class="InputButton" id="cmdView" style="WIDTH: 80px; HEIGHT: 20px" accessKey="V"
							type="submit" onclick="submitMe();" value="Franchise" name="cmdView" runat="server">
						<INPUT class="inputButton" id="cmdConfig" style="WIDTH: 80px; HEIGHT: 20px" accessKey="F"
							onclick="configOnclick()" type="button" value="Configure" name="cmdConfig"> <INPUT class="InputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="C"
							onclick="cmdClear_onClick()" type="button" value="Clear" name="cmdClear"></TD>
				</TR>
			</TABLE>
		</form>
	</body>
</HTML>
