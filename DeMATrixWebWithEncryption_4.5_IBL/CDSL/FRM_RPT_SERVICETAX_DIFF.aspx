<%@ Page language="c#" Codebehind="FRM_RPT_SERVICETAX_DIFF.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.Reports.FRM_RPT_SERVICETAX_DIFF" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>FRM_RPT_SERVICETAX_DIFF</title>
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<script language="javascript">
		
		function addhandlers(f)
		{
			for(var i = 0; i < f.length; i++)
			{
				var e = f[i];      
				if (e.name == "txtFromDate" || e.name == "txtToDate") 
				{   
					e.onkeydown = new Function("date_onkeydown();");
				} 
				if (e.name == "txtUserId") 
				{
					e.onkeypress = new Function ("eventHandler('STRING')");	
				} 
				if (e.name == "txtProcessName") 
				{   
					e.onkeypress = new Function ("eventHandler('FILTER')");	
				} 
			}
			return true;
		}
		
		function cmdClearOnclick()
		{
			document.all("txtFromDate").value  ="dd/mm/yyyy";
			document.all("txtToDate").value  ="dd/mm/yyyy";
		}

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
				var oRetValue = window.showModalDialog("../core/POP_RPT_Config.aspx",oArg,"dialogWidth:400px;dialogHeight:300px");
				SetReportConfig(oRetValue); 
				document.all("DisplayType").value=oRetValue.DisplayType;	
			}
			else
			{
				oArgType.ExportType=document.all("ExportType").value;
				var oReturnValue= window.showModalDialog("../nsdl/RPT_ExportType.aspx",oArgType,"dialogWidth:400px;dialogHeight:300px");
				
				document.all("ExportType").value= oReturnValue.ExportType;
				document.all("DisplayType").value= oReturnValue.Download;
				
			}
		}	
		function hideControls()
		{
			if(document.all("rdoServiceTaxActual").checked==true)
			{
				//document.all("trBillType").style.display="none";
				document.all("chkTextFile").checked=false;
			}
			else
			{
				//document.all("trBillType").style.display="inline";
				document.all("chkTextFile").checked=true;
			}
		}
		
		function cmdView_onclick()
		{
			if(submitMe()!=true)
			{
				return false;
			}
			else
			{
				if(document.all("rdoServiceTaxActual").checked==true)
				{
					//if(Get_DP_DetailsForReport()!=true)
					//{
					//	return false;
					//}
					
					var ExpType="";
					ExpType="PDF";
					//alert(ExpType);
					var xml1="";
					
					//added new
					var RPTName="";
					var FromDate="NULL";
					var oDate="NULL";
					var Display ="DOWNLOAD";
													
					if(document.all("txtFromDate").value=="dd/mm/yyyy")
					{
						FromDate= "null";
					}
					else
					{
						FromDate = document.all("txtFromDate").value;
					}
					
					if(document.all("txtToDate").value=="dd/mm/yyyy")
					{
						ToDate= "null";
					}
					else
					{
						ToDate = document.all("txtToDate").value;
					}
					
					
					RPTName="RPT_BILL_SERVICETAXRECO.rpt";
					
					Display=document.all("DisplayType").value;
				
					xml1 += "<REQUEST>";
					//xml1 += "<REPORT REPORTNAME=\"XYZ\" USER_ID = \"winsa\" EXPORTTYPE=\"";
					xml1 += "<REPORT REPORTNAME=\"XYZ\" EXPORTTYPE=\"";
					xml1 +=ExpType;
					xml1 +="\" RPTNAME=\"";
					xml1 +=RPTName;
					xml1 +="\">";
					xml1 += "<PARAMETERS>";
					xml1 += "<PARAM NAME=\"@FromDate\" VALUE=\"" + FromDate+ "\" TYPE=\"DATETIMECHAR\" SIZE=\"12\" />";
					xml1 += "<PARAM NAME=\"@ToDate\" VALUE=\"" + ToDate+ "\" TYPE=\"DATETIMECHAR\" SIZE=\"12\" />";
					xml1 += "</PARAMETERS>";
					/*
					xml1 += "<FORMULAFIELDS>";
					xml1 += "<FRMFLD NAME=\"a0\" VALUE=\""+address0+"\" />";
					xml1 += "<FRMFLD NAME=\"a1\" VALUE=\""+address1+"\" />";
					xml1 += "<FRMFLD NAME=\"a2\" VALUE=\""+address2+"\" />";
					xml1 += "<FRMFLD NAME=\"a3\" VALUE=\""+address3+"\" />";
					xml1 += "</FORMULAFIELDS>";
					*/
					xml1 += "<DISPLAYSETTING TYPE=\""+Display+"\" />";
					xml1 += "</REPORT>";
					xml1 += "</REQUEST>";
				
					//alert(xml1);
					document.all("Rptxml").value = escape(xml1);
					//alert(document.all("Rptxml").value);
					return true;
				}
			}
		}
		
	function submitMe()
	{
		var Errors ="";
			var FromDate = document.all("txtFromDate").value; 
			var ToDate = document.all("txtToDate").value;
		try
		{	
				if((FromDate == 'dd/mm/yyyy') || (ToDate == 'dd/mm/yyyy'))
				Errors = Errors + "\n Please Enter Date Range";

				if(!ValidateDate(FromDate))
					Errors = Errors + "\n Invalid From Date";
						
				if(!ValidateDate(ToDate))
					Errors = Errors + "\n Invalid To Date";	
					
				if(FromDate != "dd/mm/yyyy" && ToDate != "dd/mm/yyyy")
				{
						var	retValCompare = compareDates(FromDate,ToDate);
						if(!retValCompare)
						{
							Errors ="From Date is greater than To Date";						
						}
				}		
			
				if(Errors != "")
				{
					alert(Errors);
					return false;
				}
				else
				{
				return true;
				}
				}
			catch(err)
			{
				alert("Invalid Date");
				return false;
			}
	}
	
		</script>
	</HEAD>
	<body language="javascript" onload="InitializeMenuArea();addhandlers(document.all);hideControls();">
		<DIV style="Z-INDEX: 1; LEFT: 50px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 5px">
			<form id="FRM_RPT_SERVICETAX_DIFF" method="post" runat="server">
				<table style="WIDTH: 373px">
					<TR>
						<TD style="HEIGHT: 20px" colSpan="3"><asp:label id="lblTitle" runat="server" CssClass="pagetitle" Width="264px">Service Tax Reconciliation</asp:label></TD>
					</TR>
					<TR>
						<TD style="HEIGHT: 20px" colSpan="3"><asp:label id="lblMessage" runat="server" CssClass="LabelError" Width="131px"></asp:label><INPUT id="hdnSessionUserId" style="WIDTH: 16px; HEIGHT: 20px" type="hidden" size="1" name="Hidden1"
								runat="server"></TD>
					</TR>
				</table>
				<TABLE style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; BORDER-BOTTOM: 1px solid">
					<TR>
						<TD></TD>
						<TD></TD>
					</TR>
					<TR>
						<TD>Event Type</TD>
						<TD style="MARGIN-LEFT: 5px"><INPUT id="rdoServiceTaxActual" onclick="hideControls();" type="radio" CHECKED value="rdoServiceTaxActual"
								name="ServiceTax" runat="server">Service Tax at Actual &nbsp;&nbsp; <INPUT id="rdoServiceTaxOnDifference" onclick="hideControls();" type="radio" value="rdoServiceTaxOnDifference"
								name="ServiceTax" runat="server">Service Tax on difference
						</TD>
					</TR>
					<TR id="trBillType" style="DISPLAY: none">
						<TD>Bill Type&nbsp;</TD>
						<TD><SELECT id="cmbBillType" style="WIDTH: 106px" name="cmbBillType" runat="server">
								<OPTION value="GN" selected>General</OPTION>
							</SELECT></TD>
					</TR>
					<TR>
						<TD>Date&nbsp;From&nbsp;&nbsp;</TD>
						<TD><INPUT class="inputtext" id="txtFromDate" style="WIDTH: 78px; HEIGHT: 20px" type="text"
								maxLength="10" size="7" value="dd/mm/yyyy" name="Text1" runat="server">&nbsp;<FONT color="red">*</FONT>
							To <INPUT class="InputText" id="txtToDate" style="WIDTH: 78px; HEIGHT: 20px" type="text" maxLength="10"
								size="7" value="dd/mm/yyyy" name="Text2" runat="server">&nbsp;<FONT color="red">*<BUTTON class="InputButton" id="cmdBillPeriodDetails" style="WIDTH: 20px; HEIGHT: 20px"
									onclick="ShowBillDetailsPeriods('CDSL',document.all('cmbBillType').value,'txtFromDate,txtToDate');" tabIndex="5" name="cmdBillPeriodDetails" type="button" value="Save">...</BUTTON></FONT></TD>
					</TR>
					<TR>
						<TD></TD>
						<TD></TD>
					</TR>
					<TR>
						<TD align="right" colSpan="2">&nbsp;&nbsp;&nbsp;&nbsp; <INPUT id="hdnLeftMargin" style="WIDTH: 21px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnLeftMargin" runat="server"> <INPUT id="hdnLinesPerPage" style="WIDTH: 29px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="75" name="hdnLinesPerPage" runat="server"> <INPUT id="hdnPrintedStny" style="WIDTH: 24px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="N" name="hdnPrintedStny" runat="server"> <INPUT id="hdnCharsPerRow" style="WIDTH: 27px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="80" name="hdnCharsPerRow" runat="server"> <INPUT id="hdnTopMargin" style="WIDTH: 25px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnTopMargin" runat="server">&nbsp; <INPUT id="hdnBottomMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnBottomMargin" runat="server"> <INPUT id="hdnRightMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnRightMargin" runat="server"> <INPUT id="hdnFormFeed" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="Y" name="hdnFormFeed" runat="server"><INPUT id="RptXml" type="hidden" size="1" name="RptXml" runat="server">
							<INPUT id="ExportType" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="PDF" name="ExportType" runat="server"><INPUT id="DisplayType" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="Y" name="DisplayType" runat="server">
							<asp:checkbox id="chkTextFile" runat="server" Width="68px" Text="Text File" Enabled="False"></asp:checkbox>&nbsp;&nbsp;
							<INPUT class="inputButton" id="cmdView" style="WIDTH: 80px; HEIGHT: 20px" accessKey="V"
								onclick="return cmdView_onclick();" type="submit" value="View Report" name="cmdView"
								runat="server">&nbsp; 
							<INPUT class="inputButton" id="cmdConfig" style="WIDTH: 80px; HEIGHT: 20px" accessKey="f"
								onclick="configOnclick()" type="button" value="Configure" name="cmdConfig"> 
							<INPUT class="inputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="C"
								onclick="cmdClearOnclick()" type="button" value="Clear" name="cmdClear"></TD>
					</TR>
				</TABLE>
			</form>
		</DIV>
	</body>
</HTML>
