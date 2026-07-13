<%@ Page language="c#" Codebehind="FRM_RPT_RevenueSharingReports.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.FRM_RPT_RevenueSharingReports" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
  <HEAD>
		<title>FRM_RPT_RevenueSharingReports</title>
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
		<script language="javascript">

		function configOnclick() 
  		{
  			var oArg = new Object();
			var oArgType= new Object();	
			oArgType.ExportType=document.all("ExportType").value;
			var oReturnValue= window.showModalDialog("../nsdl/RPT_ExportType.aspx",oArgType,"dialogWidth:400px;dialogHeight:300px");
			document.all("ExportType").value= oReturnValue.ExportType;
			document.all("DisplayType").value= oReturnValue.Download;
		}
		
		function ClearFilter()
		{
			document.all("txtBillScheme").value="";
			document.all("txtFromDate").value="dd/mm/yyyy";
			document.all("txtToDate").value="dd/mm/yyyy";
			document.all("txtEventCode").value="";
			document.all("txtFranchiseCode").value="";
			document.all("txtFranchiseName").value="";
			document.all("optSummary").checked=true;
			document.all("lstBreakUp").selectedIndex=0;
			document.all("chkCSVFile").checked=false;
			EnableDisable();
		}
		
		function addhandlers(f)
		{
			for(var i = 0; i < f.length; i++)
			{
				var e = f[i]; 
 				
 				if (e.name == "txtFromDate" || e.name == "txtToDate")
				{        
					e.onkeydown = new Function("date_onkeydown();");								
				}
				else if(e.name == "txtEventCode"  || e.name == "txtFranchiseCode" )
				{
					e.onkeypress = new Function ("eventHandler('NUMBER')");	
				}
				else
				{
					e.onkeypress = new Function ("eventHandler('STRING')");	
				}
				
			}  
			 return true ;
		}
	
	function IsSelected(Command)
		{
	
			var chkAuthFlag = 0;
			
			for(var i = 0; i < document.getElementsByName("chkStatus").length; i++)
			{
				if(document.getElementsByName("chkStatus").item(i).checked )
				{
					chkAuthFlag = 1;
					break;
				}	
				
			}
			
			
			if(chkAuthFlag == 0 )
			{
				alert("Please select records.");
				return false;	
			}
			if(Command=='C')//if confirm
			{
				if((EntryBy.toUpperCase()==CurrUserId.toUpperCase()) && (BoStatus=="1001" || BoStatus=="1002"))
				{	
					alert('Maker Checker Can Not Be Same'); 
					return false
				}
			}			
			return true;
		}
	
	function cmdView_onClick()
	{
		var sError = "";
		
		
		if((document.all("txtFromDate").value !="dd/mm/yyyy") && (document.all("txtToDate").value !="dd/mm/yyyy"))
		{
		if((isDate(document.all("txtFromDate").value,'dd/mm/yyyy')) && isDate(document.all("txtToDate").value,'dd/mm/yyyy'))	
			{
				var retValCompare = compareDates(document.all("txtFromDate").value,document.all("txtToDate").value);
				if(!retValCompare)
				{
					sError = sError + "From Date is greater than To Date.\n";
				}
			}
			else
			{
				return false;
			}
		}
		
		if ((document.all("txtFromDate").value =="dd/mm/yyyy") && (document.all("txtToDate").value !="dd/mm/yyyy"))
		{
			sError = sError +"Enter valid date range.\n";
		}
		if ((document.all("txtFromDate").value !="dd/mm/yyyy") && (document.all("txtToDate").value =="dd/mm/yyyy"))
		{
			sError = sError +"Enter valid date range.\n";
		}
		
		if(sError != "")
		{
			alert(sError);
			return false;
		}
			Get_DP_Details();
			
			var ExpType="";
			ExpType=document.all("ExportType").value;
			var xml1="";
			var ReportCriteria="";
			var ReportTypeDesc="";
			var FromDate="";
			var FromDateDesc="";
			var ToDate="";
			var ToDateDesc="";
			var FranchiseCode="";
			var BillSchemeCodeCode="";
			var EventCode="";
			
			Display=document.all("DisplayType").value;
			
			
			if(document.all("txtFromDate").value =="dd/mm/yyyy")
			{
				FromDate="NULL";
				FromDateDesc="ALL";
			}
			else
			{
				FromDate=document.all("txtFromDate").value;
				FromDateDesc=document.all("txtFromDate").value;
			}
			if(document.all("txtToDate").value =="dd/mm/yyyy")
			{
				ToDate="NULL";
				ToDateDesc="ALL";
			}
			else
			{
				ToDate=document.all("txtToDate").value;
				ToDateDesc =document.all("txtToDate").value;
			}
			if(document.all("txtFranchiseCode").value =="")
			{
				FranchiseCode="ALL";
			}
			else
			{
				FranchiseCode=document.all("txtFranchiseCode").value;
			}
			
			if(document.all("txtBillScheme").value =="")
			{
				BillSchemeCodeCode="NULL";
			}
			else
			{
				BillSchemeCodeCode=document.all("txtBillScheme").value;
			}
			
			if(document.all("txtEventCode").value =="")
			{
				EventCode="NULL";
			}
			else
			{
				EventCode=document.all("txtEventCode").value;
			}
			
			if(document.all("optSummary").checked)
			{
				ReportCriteria=document.all("lstBreakUp").value;
				ReportTypeDesc=document.all("lstBreakUp").options[document.all("lstBreakUp").selectedIndex].text;
			}
			else
			{
				ReportCriteria=document.all("lstBreakUpDetails").value;
				ReportTypeDesc=document.all("lstBreakUpDetails").options[document.all("lstBreakUpDetails").selectedIndex].text;
			}
			xml1 += "<REQUEST>";
			xml1 += "<REPORT REPORTNAME=\"XYZ\" EXPORTTYPE=\"";
			if(ExpType=="EXCEL")
			{
				ExpType="EXCELRECORD";
			}
			xml1 +=ExpType;
			
			if(ReportCriteria == "1")
			{
				xml1 +="\" RPTNAME=\"RPT_FranchisewiseSummary.rpt\">";
			}
			else if(ReportCriteria == "2")
			{
				xml1 +="\" RPTNAME=\"RPT_FranchisewiseBillSchemewiseRevenue.rpt\">";
			}
			else if(ReportCriteria == "3")
			{
				xml1 +="\" RPTNAME=\"RPT_FranchisewiseBillSchemewiseTransHeadwiseRevenue.rpt\">";
			}
			else if(ReportCriteria == "5")
			{
				xml1 +="\" RPTNAME=\"RPT_FranchisewiseBillClientwiseRevenue.rpt\">";
			}
			else
			{
				xml1 +="\" RPTNAME=\"RPT_DetailedRevenue.rpt\">";
			}
			xml1 += "<PARAMETERS>";
			xml1 += "<PARAM NAME=\"@FROM_DATE\" VALUE=\"" + FromDate + "\" TYPE=\"DATETIME\" SIZE=\"8\" />";
		    xml1 += "<PARAM NAME=\"@TO_DATE\" VALUE=\"" + ToDate + "\" TYPE=\"DATETIME\" SIZE=\"8\" />";
			xml1 += "<PARAM NAME=\"@FRANCHISE_CODE\" VALUE=\"" + FranchiseCode + "\" TYPE=\"STRING\" SIZE=\"5\" />";
			xml1 += "<PARAM NAME=\"@BILL_SCHEME_CODE\" VALUE=\"" + BillSchemeCodeCode + "\" TYPE=\"STRING\" SIZE=\"2\" />";
			xml1 += "<PARAM NAME=\"@EVENT_CODE\" VALUE=\"" + EventCode + "\" TYPE=\"INT\" SIZE=\"4\" />";
			xml1 += "<PARAM NAME=\"@REPORT_TYPE\" VALUE=\"" + ReportCriteria + "\" TYPE=\"INT\" SIZE=\"4\" />";
			xml1 += "</PARAMETERS>";
			xml1 += "<FORMULAFIELDS>";
			
		/*
			xml1 += "<FRMFLD NAME=\"a0\" VALUE=\""+address0+"\" />";
			xml1 += "<FRMFLD NAME=\"a1\" VALUE=\""+address1+"\" />";
			xml1 += "<FRMFLD NAME=\"a2\" VALUE=\""+address2+"\" />";
			xml1 += "<FRMFLD NAME=\"a3\" VALUE=\""+address3+"\" />";
			*/
			xml1 += "<FRMFLD NAME=\"sReportName\" VALUE=\""+ReportTypeDesc+"\" />";
			xml1 += "<FRMFLD NAME=\"sFDate\" VALUE=\""+FromDateDesc+"\" />";
			xml1 += "<FRMFLD NAME=\"sTDate\" VALUE=\""+ToDateDesc+"\" />";
			xml1 += "<FRMFLD NAME=\"sFranchiseCode\" VALUE=\""+FranchiseCode+"\" />"; 
			
			
			xml1 += "</FORMULAFIELDS>";
		    xml1 += "<DISPLAYSETTING TYPE=\""+Display+"\" />";
			xml1 += "</REPORT>";
			xml1 += "</REQUEST>";
			//alert(xml1);
			document.all("Rptxml").value = escape(xml1);
			return true	;
	}
	

	function EnableDisable()
	{
		if(document.all("optSummary").checked)
		{	
			document.all("tdSummary").style.display="inline";
			document.all("tdDetails").style.display="none";
			//document.all("trBillScheme").style.display="none";
			if(document.all("lstBreakUp").value== "1")
			{
				document.all("trBillScheme").style.display="none";
				document.all("trEventCode").style.display="none";
			}
			else if(document.all("lstBreakUp").value== "2")
			{
				document.all("trBillScheme").style.display="inline";
				document.all("trEventCode").style.display="none";
			}
			else if(document.all("lstBreakUp").value== "3")
			{
				document.all("trBillScheme").style.display="none";
				document.all("trEventCode").style.display="inline";
			}
			else
			{
				document.all("trBillScheme").style.display="inline";
				document.all("trEventCode").style.display="none";
			}
		}
		else
		{
			document.all("tdSummary").style.display="none";
			document.all("tdDetails").style.display="inline";
			document.all("trBillScheme").style.display="inline";
			document.all("trEventCode").style.display="inline";
		}
		
	}
	
	
	function chkCSVFile_OnClick()
	{
		if(document.all("chkCSVFile").checked)
			{
				document.all("cmdConfig").disabled=true
			}
			else
			{
			document.all("cmdConfig").disabled=false;
			}
	}
	function bodyOnLoad()
	{
		//document.all("optSummary").checked=true;
		EnableDisable();
	}
	
	function cmdSearchFranchise_onclick() 
		{
		var oArg = new Object();
		var retVal; 
		retVal = window.showModalDialog("FrameFranchiseHelpList.htm",oArg); 
			if(retVal != null)
			{
			document.all("txtFranchiseCode").value=retVal.FranchiseCode;
			document.all("txtFranchiseName").value=retVal.FranchiseName;
			}
		}
	
		</script>
</HEAD>
	<body language="javascript" onload="InitializeMenuArea();addhandlers(document.all);bodyOnLoad();">
		<DIV style="LEFT: 50px; VISIBILITY: visible; WIDTH: 63.61%; POSITION: absolute; TOP: 5px">
			<form id="FRM_RPT_RevenueSharingReports" method="post" runat="server">
				<TABLE id="tbConfirm" runat="server" cellSpacing="0" cellPadding="0" width="100%">
					<TR>
						<TD height="50"><asp:label id="lblTitle" runat="server" CssClass="pagetitle" Width="256px" BackColor="Transparent"> Revenue Sharing Confirmation</asp:label><asp:label id="lblMessage" runat="server" CssClass="LabelError" Width="216px"></asp:label></TD>
					</TR>
					<TR id="trPaging" runat="server">
						<TD style="HEIGHT: 15px"><asp:button id="cmdFirst" accessKey="(" tabIndex="24" runat="server" CssClass="InputButton"
								Width="20px" Text="<<" Height="18px"></asp:button><asp:button id="CmdPrev" accessKey="<" tabIndex="25" runat="server" CssClass="Inputbutton" Width="20px"
								Text="<" Height="18px" CausesValidation="False"></asp:button>Page&nbsp;
							<asp:label id="currentpg" runat="server" Width="21px">1</asp:label>&nbsp;Of 
							&nbsp;
							<asp:label id="TotalPg" runat="server" Width="23px">1</asp:label>&nbsp;&nbsp;
							<asp:button id="cmdNext" accessKey=">" tabIndex="26" runat="server" CssClass="Inputbutton" Width="20px"
								Text=">" Height="18px" CausesValidation="False"></asp:button><asp:button id="cmdLast" accessKey=")" tabIndex="27" runat="server" CssClass="InputButton" Width="20px"
								Text=">>" Height="18px"></asp:button><INPUT id="HdnSrNo" style="WIDTH: 24px; HEIGHT: 19px" type="hidden" size="1" name="HdnSrNo"
								runat="server">
							<asp:label id="Label2" runat="server" Width="200px" Height="8px" ForeColor="Red"></asp:label></TD>
					</TR>
					<TR>
						<TD style="HEIGHT: 15px">
							<DIV id="divResult" style="OVERFLOW: auto; WIDTH: 99.98%; HEIGHT: 72px"><asp:xml id="XMlRevenueDetails" runat="server" TransformSource="css/ViewRevenueDetails.xslt"></asp:xml></DIV>
						</TD>
					</TR>
					<TR>
						<TD align="right"><INPUT class="InputButton" id="cmdRecalculate" style="WIDTH: 88px; HEIGHT: 20px" onclick="return IsSelected('R');"
								tabIndex="13" type="submit" value="Recalculate" name="cmdRecalculate" runat="server">&nbsp;<INPUT class="InputButton" id="cmdConfirm" style="WIDTH: 88px; HEIGHT: 20px" onclick="return IsSelected('C');"
								tabIndex="13" type="submit" value="Confirm" name="cmdConfirm" runat="server"></TD>
					</TR>
				</TABLE>
				<TABLE id="tbReport" runat="server" cellSpacing="0" cellPadding="0" width="100%" border="0">
					<TR>
						<TD colspan="2" height="50"><asp:label id="Label1" runat="server" CssClass="pagetitle" Width="416px" BackColor="Transparent"> View Revenue Sharing details</asp:label></TD>
					</TR>
					<TR>
						<TD width="17%">Type</TD>
						<TD><INPUT id="optSummary" onclick="EnableDisable();" tabIndex="1" type="radio" CHECKED value="SUMMARY"
								name="optRptType" runat="server">&nbsp;Summary <INPUT id="optDetails" onclick="EnableDisable();" tabIndex="2" type="radio" value="DETAILS"
								name="optRptType" runat="server">&nbsp;Detailed</TD>
					</TR>
					<TR id="tdSummary">
						<TD>Breakup</TD>
						<TD style="WIDTH: 112px; HEIGHT: 17px" colSpan="3"><SELECT id="lstBreakUp" style="WIDTH: 432px" tabIndex="3" onchange="EnableDisable();" name="lstBreakUp"
								runat="server">
								<OPTION value="1" selected>Franchise Wise Total Revenue Shared</OPTION>
								<OPTION value="2">Franchise Wise Bill Scheme Wise Revenue Shared</OPTION>
								<OPTION value="3">Franchise Wise Bill Scheme Wise Transaction Head Wise Revenue 
									Shared</OPTION>
								<OPTION value="5">Franchise Wise Bill Client Wise Revenue Shared</OPTION>
							</SELECT></TD>
					</TR>
					<TR id="tdDetails">
						<TD>Breakup</TD>
						<TD style="WIDTH: 112px; HEIGHT: 17px" colSpan="3"><SELECT id="lstBreakUpDetails" style="WIDTH: 432px" tabIndex="4" onchange="EnableDisable();"
								name="lstBreakUpDetails" runat="server">
								<OPTION value="4" selected>Franchise Wise Bill Scheme Wise Transaction Wise Revenue 
									Shared</OPTION>
							</SELECT></TD>
					</TR>
					<TR>
						<TD>From Date</TD>
						<TD colSpan="3"><INPUT class="inputtext" id="txtFromDate" style="WIDTH: 78px; HEIGHT: 20px" tabIndex="10"
								type="text" maxLength="10" value="dd/mm/yyyy" name="txtFromDate" runat="server">&nbsp;To
							<INPUT class="inputtext" id="txtToDate" style="WIDTH: 78px; HEIGHT: 20px" tabIndex="11"
								type="text" maxLength="10" value="dd/mm/yyyy" name="txtToDate" runat="server"></TD>
					</TR>
					<TR>
						<TD>Franchise Code</TD>
						<TD style="HEIGHT: 8px" colSpan="3"><INPUT class="InputText" id="txtFranchiseCode" style="WIDTH: 88px; HEIGHT: 20px" tabIndex="5"
								type="text" maxLength="15" size="9" name="txtFranchiseCode" runat="server">&nbsp;<INPUT class="InputButton" id="cmdSearchFranchise" style="WIDTH: 20px; HEIGHT: 20px" tabIndex="6"
								onclick="cmdSearchFranchise_onclick();" type="button" value="..." name="cmdSearchFranchise" runat="server">&nbsp;<INPUT class="InputText" id="txtFranchiseName" style="WIDTH: 282px; HEIGHT: 20px" disabled tabIndex="7" type="text" maxLength="125" size="41" name="txtFranchiseName" runat="server"></TD>
					</TR>
					<TR id="trBillScheme">
						<TD>Bill Scheme</TD>
						<TD><INPUT class="InputText" id="txtBillScheme" style="WIDTH: 112px; HEIGHT: 20px" tabIndex="8"
								type="text" maxLength="2" size="13" name="txtBillScheme" runat="server"></TD>
						<TD style="HEIGHT: 18px" colSpan="2"></TD>
					</TR>
					<TR id="trEventCode">
						<TD>Event Code
						</TD>
						<TD style="WIDTH: 97px; HEIGHT: 3px"><INPUT class="InputText" id="txtEventCode" style="WIDTH: 112px; HEIGHT: 20px" tabIndex="9"
								type="text" maxLength="5" size="13" name="txtEventCode" runat="server"></TD>
						<TD style="HEIGHT: 3px" colSpan="2"></TD>
					</TR>
					<TR>
						<TD align="right" colSpan="6"><INPUT id="hdnUserId" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								name="hdnUserId" runat="server"><INPUT id="hdnReportName" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" name="hdnBottomMargin" runat="server"><INPUT id="RptXml" style="WIDTH: 32px; HEIGHT: 19px" type="hidden" size="1" name="RptXml"
								runat="server"><INPUT id="ExportType" style="WIDTH: 19px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="PDF" name="ExportType" runat="server"><INPUT id="DisplayType" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="Y" name="DisplayType" runat="server"> <INPUT id="chkCSVFile" onclick="chkCSVFile_OnClick();" tabIndex="12" type="checkbox" name="chkCSVFile"
								runat="server">CSV file <INPUT class="InputButton" id="cmdView" style="WIDTH: 88px; HEIGHT: 20px" accessKey="v"
								onclick="return cmdView_onClick();" tabIndex="13" type="submit" value="View Report" name="cmdView" runat="server">&nbsp;<INPUT class="InputButton" id="cmdConfig" style="WIDTH: 80px; HEIGHT: 20px" accessKey="f"
								onclick="configOnclick();" tabIndex="14" type="button" value="Config" name="cmdConfig">&nbsp;<INPUT class="inputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="C"
								onclick="ClearFilter()" tabIndex="15" type="button" value="Clear" name="cmdClear">
						</TD>
					</TR>
				</TABLE>
			</form>
		</DIV>
	</body>
</HTML>
