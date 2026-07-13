<%@ Page language="c#" Codebehind="FRM_RPT_AMCRefund.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.FRM_RPT_AMCRefund" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>FRM_RPT_AMCRefund</title>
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
			document.all("txtBranch").value="";
			document.all("txtFromDate").value="dd/mm/yyyy";
			document.all("txtToDate").value="dd/mm/yyyy";
			document.all("optAll").checked=true;
			document.all("optBranch").checked=true;
			//document.all("chkIPVPerformed").checked=false;
		}
		
		function cmdSearchBranch_onclick()
		{
		var oArg = null;
		var retVal = window.showModalDialog("FrameBranchHelpList.htm",oArg);			
		if (retVal != null)
			{				
				document.all("txtBranch").value =retVal.BranchCode;
			}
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
				else if(e.name == "txtBranch")
				{
					e.onkeypress = new Function ("eventHandler('STRING')");	
				}
				
			}  
			 return true ;
		}
	
	
	
	function cmdView_onClick()
	{
		var sError = "";
		
		if((document.all("txtFromDate").value =="dd/mm/yyyy") && (document.all("txtToDate").value =="dd/mm/yyyy"))
		{
				sError = sError + "Enter Bill period.\n";
		}
		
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
		}
		
		if ((document.all("txtFromDate").value =="dd/mm/yyyy") && (document.all("txtToDate").value !="dd/mm/yyyy"))
		{
			sError = sError +"Enter valid Bill period range.\n";
		}
		if ((document.all("txtFromDate").value !="dd/mm/yyyy") && (document.all("txtToDate").value =="dd/mm/yyyy"))
		{
			sError = sError +"Enter valid Bill period range.\n";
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
			var ReportCriteriaDesc="";
			var FromDate="";
			var DateFromDesc="";
			var ToDate="";
			var Branch="";
			var BranchDesc="";
			var SortBy="";
            var SortByDesc = "";
            var ReportType = "PDF";
			
			
			Display=document.all("DisplayType").value;
			
			if(document.all("optAll").checked)
			{
				ReportCriteria="ALL";
				ReportCriteriaDesc="All Closed Clients";
			}
			else if (document.all("optRefund").checked)
			{
				ReportCriteria="REFUND";
				ReportCriteriaDesc="Closed Clients applicable for Refund";
			}
			else if (document.all("optNoRefund").checked)
			{
				ReportCriteria="NOREFUND";
				ReportCriteriaDesc="Closed Clients not applicable for Refund";
			}
			
			
			if(document.all("txtBranch").value =="")
			{
				Branch ="NULL";
				BranchDesc="All";
			}
			else
			{
				Branch =document.all("txtBranch").value;
				BranchDesc =document.all("txtBranch").value;
			}
			
			if(document.all("txtFromDate").value =="dd/mm/yyyy")
			{
				FromDate="NULL";
				DateFromDesc="ALL";
			}
			else
			{
				FromDate=document.all("txtFromDate").value;
				DateFromDesc=document.all("txtFromDate").value;
			}
			if(document.all("txtToDate").value =="dd/mm/yyyy")
			{
				ToDate="NULL";
				DateToDesc="ALL";
			}
			else
			{
				ToDate=document.all("txtToDate").value;
				DateToDesc =document.all("txtToDate").value;
			}
			if(document.all("optClientId").checked)
			{
				SortBy="CLIENTID";
				SortByDesc="Client Id wise";
			}
			else if(document.all("optBranch").checked)
			{
				SortBy="BRANCH";
				SortByDesc="Branch wise";
			}
			else if (document.all("optBillPeriodwise").checked)
			{
				SortBy="BILLPERIOD";
				SortByDesc="Bill Period wise";
			}
			else if (document.all("optAcCloserDate").checked)
			{
				SortBy="ACCLOSERDATE";
				SortByDesc="AC Closer date wise";
			}
			else
			{
				SortBy="AMT";
				SortByDesc="Amount wise";
			}
			xml1 += "<REQUEST>";
			xml1 += "<REPORT REPORTNAME=\"XYZ\" EXPORTTYPE=\"";
			if(ExpType=="EXCEL")
			{
				ExpType="EXCELRECORD";
			}
			xml1 +=ExpType;
			xml1 +="\" RPTNAME=\"Rpt_Bill_AMCRefund.rpt\">";
            xml1 += "<PARAMETERS>";
            xml1 += "<PARAM NAME=\"@REPORTTYPE\" VALUE=\"" + ReportType + "\" TYPE=\"STRING\" SIZE=\"20\" />";
			xml1 += "<PARAM NAME=\"@REPORTCRITERIA\" VALUE=\"" + ReportCriteria + "\" TYPE=\"STRING\" SIZE=\"20\" />";
		    xml1 += "<PARAM NAME=\"@BILLDATEFROM\" VALUE=\"" + FromDate + "\" TYPE=\"DATETIME\" SIZE=\"8\" />";
			xml1 += "<PARAM NAME=\"@BILLDATETO\" VALUE=\"" + ToDate + "\" TYPE=\"DATETIME\" SIZE=\"8\" />";
			xml1 += "<PARAM NAME=\"@BRANCH\" VALUE=\"" + Branch + "\" TYPE=\"STRING\" SIZE=\"6\" />";
			xml1 += "<PARAM NAME=\"@SORTBY\" VALUE=\"" + SortBy + "\" TYPE=\"STRING\" SIZE=\"20\" />";
			xml1 += "</PARAMETERS>";
			xml1 += "<FORMULAFIELDS>";
			
		
			xml1 += "<FRMFLD NAME=\"a0\" VALUE=\""+address0+"\" />";
			xml1 += "<FRMFLD NAME=\"a1\" VALUE=\""+address1+"\" />";
			xml1 += "<FRMFLD NAME=\"a2\" VALUE=\""+address2+"\" />";
			xml1 += "<FRMFLD NAME=\"a3\" VALUE=\""+address3+"\" />";
			xml1 += "<FRMFLD NAME=\"sReportCriteria\" VALUE=\""+ReportCriteriaDesc+"\" />";
			xml1 += "<FRMFLD NAME=\"sBranch\" VALUE=\""+BranchDesc+"\" />";
			xml1 += "<FRMFLD NAME=\"sSortBy\" VALUE=\""+SortByDesc+"\" />"; 
			
			xml1 += "</FORMULAFIELDS>";
		    xml1 += "<DISPLAYSETTING TYPE=\""+Display+"\" />";
			xml1 += "</REPORT>";
			xml1 += "</REQUEST>";
			//alert(xml1);
			document.all("Rptxml").value = escape(xml1);
			return true	;
	}
	
		</script>
	</HEAD>
	<body language="javascript" onload="InitializeMenuArea();addhandlers(document.all)">
		<DIV style="LEFT: 50px; VISIBILITY: visible; WIDTH: 73.4%; POSITION: absolute; TOP: 5px; HEIGHT: 163px">
			<form id="FRM_RPT_AMCRefund" method="post" runat="server">
				<TABLE width="100%">
					<TR>
						<TD><asp:label id="lblTitle" runat="server" CssClass="pagetitle" Width="416px" BackColor="Transparent"> Report on AMC refund for closed accounts</asp:label></TD>
					</TR>
					<TR>
						<TD><asp:label id="lblMessage" runat="server" CssClass="LabelError" Width="131px"></asp:label></TD>
					</TR>
				</TABLE>
				<TABLE id="Table1" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; WIDTH: 712px; BORDER-BOTTOM: 1px solid; HEIGHT: 114px"
					cellSpacing="0" cellPadding="1" width="712" border="0">
					<TR>
						<TD style="WIDTH: 99px; HEIGHT: 23px"></TD>
						<TD id="txtAcctId" colSpan="5"><INPUT id="optAll" style="WIDTH: 16px; HEIGHT: 20px" tabIndex="1" type="radio" CHECKED
								value="optAll" name="optAMCCriteria" runat="server">&nbsp;All Closed 
							Clients&nbsp; <INPUT id="optRefund" style="WIDTH: 16px; HEIGHT: 20px" tabIndex="2" type="radio" value="optRefund"
								name="optAMCCriteria" runat="server">&nbsp;Closed Clients applicable for 
							refund <INPUT id="optNoRefund" style="WIDTH: 16px; HEIGHT: 20px" tabIndex="3" type="radio" value="optNoRefund"
								name="optAMCCriteria" runat="server">&nbsp;Closed Clients not applicable 
							for refund</TD>
					</TR>
					<TR>
						<TD style="WIDTH: 99px; HEIGHT: 23px">Bill Period From</TD>
						<TD><INPUT class="inputtext" id="txtFromDate" style="WIDTH: 78px; HEIGHT: 20px" tabIndex="4"
								type="text" maxLength="10" value="dd/mm/yyyy" name="txtFromDate" runat="server">
							To <INPUT class="inputtext" id="txtToDate" style="WIDTH: 78px; HEIGHT: 20px" tabIndex="5"
								type="text" maxLength="10" value="dd/mm/yyyy" name="txtToDate" runat="server">&nbsp;<BUTTON class="InputButton" id="cmdBillPeriodDetails" style="WIDTH: 20px; HEIGHT: 20px"
								onclick="ShowBillDetailsPeriods('CDSL','GN','txtFromDate,txtToDate');" tabIndex="5" name="cmdBillPeriodDetails" type="button" value="Save">...</BUTTON><FONT color="red">*</FONT></TD>
						<TD style="WIDTH: 3px; HEIGHT: 23px" colSpan="3"></TD>
						<TD style="HEIGHT: 23px"></TD>
					</TR>
					<TR>
						<TD style="WIDTH: 99px; HEIGHT: 25px">Branch</TD>
						<TD style="WIDTH: 223px; HEIGHT: 25px"><INPUT class="InputText" id="txtBranch" style="WIDTH: 80px; HEIGHT: 20px" tabIndex="6"
								type="text" maxLength="6" size="8" name="txtBranch" runat="server">&nbsp;<INPUT class="InputButton" id="cmdSearchBranch" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchBranch_onclick();"
								tabIndex="7" type="button" value="..." name="cmdSearchBranch" runat="server"></TD>
						<TD style="WIDTH: 3px; HEIGHT: 25px" colSpan="3"></TD>
						<TD style="HEIGHT: 25px"></TD>
					</TR>
					<TR>
						<TD style="WIDTH: 99px; HEIGHT: 28px">Sort By</TD>
						<TD style="HEIGHT: 28px"><INPUT id="optClientId" style="WIDTH: 16px; HEIGHT: 20px" tabIndex="8" type="radio" CHECKED
								value="optClientId" name="optSortBy" runat="server">&nbsp;Client Id wise<INPUT id="optBranch" style="WIDTH: 16px; HEIGHT: 20px" tabIndex="8" type="radio" value="optBranch"
								name="optSortBy" runat="server">&nbsp;Branch wise&nbsp;&nbsp; <INPUT id="optBillPeriodwise" style="WIDTH: 16px; HEIGHT: 20px" tabIndex="9" type="radio"
								value="optBillPeriodwise" name="optSortBy" runat="server">&nbsp;Bill Period 
							wise <INPUT id="optAcCloserDate" style="WIDTH: 16px; HEIGHT: 20px" tabIndex="10" type="radio"
								value="optAcCloserDate" name="optSortBy" runat="server">&nbsp;AC Closed 
							Date wise <INPUT id="optAmount" style="WIDTH: 16px; HEIGHT: 20px" tabIndex="11" type="radio" value="optAmount"
								name="optSortBy" runat="server">&nbsp;Amount wise</TD>
						<TD style="WIDTH: 3px; HEIGHT: 26px" colSpan="3"></TD>
						<TD style="HEIGHT: 26px"></TD>
					</TR>
					<TR>
						<TD align="right" colSpan="6">
                            <asp:CheckBox ID="chkTextReport" runat="server" Text="Text Report" />&nbsp;
                            <INPUT id="HdnDpId" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								name="HdnDpId" runat="server"><INPUT id="hdnReportName" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" name="hdnBottomMargin" runat="server"><INPUT id="RptXml" style="WIDTH: 32px; HEIGHT: 19px" type="hidden" size="1" name="RptXml"
								runat="server"><INPUT id="ExportType" style="WIDTH: 19px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="PDF" name="ExportType" runat="server"><INPUT id="DisplayType" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="Y" name="DisplayType" runat="server"> <INPUT class="InputButton" id="cmdView" style="WIDTH: 88px; HEIGHT: 20px" accessKey="v"
								onclick="return cmdView_onClick();" tabIndex="12" type="submit" value="View Report" name="cmdView" runat="server">&nbsp;<INPUT class="InputButton" id="cmdConfig" style="WIDTH: 80px; HEIGHT: 20px" onclick="configOnclick();"
								tabIndex="13" type="button" value="Config" name="cmdConfig" accessKey="f">&nbsp;<INPUT class="inputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="C"
								onclick="ClearFilter()" tabIndex="14" type="button" value="Clear" name="cmdClear">
						</TD>
					</TR>
				</TABLE>
			</form>
		</DIV>
	</body>
</HTML>
