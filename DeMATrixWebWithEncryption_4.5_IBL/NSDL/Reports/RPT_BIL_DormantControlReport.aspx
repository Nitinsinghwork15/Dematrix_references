<%@ Page language="c#" Codebehind="RPT_BIL_DormantControlReport.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.Reports.RPT_BIL_DormantControlReport" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>RPT_BIL_DormantControlReport</title>
		<meta name="vs_snapToGrid" content="False">
		<meta name="vs_showGrid" content="True">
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
		
		var address0="";
		var address1="";
		var address2="";
		var address3="";
		var address4="";
		var address5="";
		var MISFlag="";
		
		function submitMe()
	{
	 var FClient_id;
	 var TClient_id;
	 var sError="";
	 
	 	var FromDate = document.all("txtFromDate").value;
		var ToDate = document.all("txtToDate").value;

		if(!ValidateDate(FromDate))
		{
			sError = sError +"Invalid Serach Filter From Date \n";
		}
		
		if(!ValidateDate(ToDate))
		{
			sError = sError +" Invalid Serach Filter To Date \n";
		}
		
		
		if(FromDate=="dd/mm/yyyy" && ToDate=="dd/mm/yyyy" )
		{
			sError = sError +"Enter Valid Date Range"+"\n";
		}
		if((FromDate=="dd/mm/yyyy" && ToDate!= "dd/mm/yyyy") || (ToDate=="dd/mm/yyyy" && FromDate!= "dd/mm/yyyy"))
		{
			sError = sError +"Enter Valid Date Range \n";
		}

		if((isDate(FromDate,'dd/mm/yyyy')) && isDate(ToDate,'dd/mm/yyyy'))		
		{
			if(!compareDates(FromDate,ToDate))
			{
			sError = sError +"To Date Must be Greater than From Date \n";
			
			}
		}
			if(sError=="")
				return true;
			else
			{
			alert(sError);
			return false;
			}
	 
	}
		
		function cmdClear_Onclick()
		{
			document.all("txtFromDate").value="dd/mm/yyyy";
			document.all("txtToDate").value="dd/mm/yyyy";
			document.all("txtBranch").value="";
			document.all("OptUnprinted").checked=true;
			document.all("OptBranchwise").checked=true;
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
					
			  //max value 
				oArg.charsPerRow = 90; 
				oArg.linesPerPageMax = 75;				
				oArg.topMarginMax  = 15;			
			
				
				oArg.leftMarginMax = 15;													
				oArg.bottomMarginMax = 11 ;
				oArg.RightMarginMax = 15;
				
			 //min value 
				oArg.charsPerRow = 1; 
				oArg.linesPerPageMin = 75;				
				oArg.topMarginMin  = 5;					 
			     //new 
				oArg.leftMarginMin = 5;													
				oArg.bottomMarginMin= 0 ;
				oArg.RightMarginMin = 0;				
				var oRetValue = window.showModalDialog("../core/POP_RPT_Config.aspx",oArg,"dialogWidth:400px;dialogHeight:300px");
				SetReportConfig(oRetValue);
				}
			else
			{
			
				oArgType.ExportType=document.all("ExportType").value;
				var oReturnValue= window.showModalDialog("../RPT_ExportType.aspx",oArgType,"dialogWidth:400px;dialogHeight:300px");
				SetReportConfig(oRetValue);
				document.all("ExportType").value= oReturnValue.ExportType;
				document.all("DisplayType").value= oReturnValue.Download;
				//alert(document.all("DisplayType").value);
			}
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
		
		function addhandlers(f)
		{
			for(var i = 0; i < f.length; i++)
			{
				var e = f[i];      
				if (e.name == "txtBranch")
				{   
					e.onkeypress = new Function ("eventHandler('NUMBER')");
				}        
				else if (e.name == "txtFromDate"
				|| e.name == "txtToDate")
				{   
					e.onkeydown = new Function("date_onkeydown();");
				} 
			}
			return true;
		}
		function cmdView_onclick()
		{
			
	 
			Get_DP_DetailsForReport();
			
			var ExpType="";
			ExpType="PDF";
			//alert(ExpType);
			var xml1="";
			
			//added new
			
			var Branch="";
			var UnprintDormant="";
			var BranchMonth="";
			var ReportName="";
			var FromDate="NULL";
			var ToDate="NULL";
			var Display ="DOWNLOAD";
			
			if(document.all("txtBranch").value=="")
			{
				Branch= "ALL";
			}
			else
			{
				Branch = document.all("txtBranch").value;
			}
			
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
			
			if (document.all("OptUnprinted").checked==true)
			{
				UnprintDormant="U";
			}
			else if (document.all("OptDormant").checked==true)
			{
				UnprintDormant="D";
			}
			else if (document.all("OptBothDormantUnprinted").checked==true)
			{
				UnprintDormant="A";
			}
			
			if (document.all("OptBranchwise").checked==true)
			{
				BranchMonth="B";
			}
			else if (document.all("OptMonthwise").checked==true)
			{
				BranchMonth="M";
			}
			else
			{
				BranchMonth="A";
			}
			
			if(BranchMonth=="B")
			{
				ReportName="RPT_bil_DormantcontrolreportBranchwise.rpt";
			}
			else if(BranchMonth=="M")
			{
				ReportName="RPT_bil_DormantcontrolreportMonthwise.rpt";
			}
			else
			{
				ReportName="RPT_bil_DormantcontrolreportMonthwise.rpt";
			}
			
			Display=document.all("DisplayType").value;
		
			xml1 += "<REQUEST>";
			//xml1 += "<REPORT REPORTNAME=\"XYZ\" USER_ID = \"winsa\" EXPORTTYPE=\"";
			xml1 += "<REPORT REPORTNAME=\"XYZ\" EXPORTTYPE=\"";
			xml1 +=ExpType;
			xml1 +="\" RPTNAME=\"";
			xml1 +=ReportName;
			xml1 +="\">";
			xml1 += "<PARAMETERS>";
			xml1 += "<PARAM NAME=\"@Branch_code\" VALUE=\"" +Branch+ "\" TYPE=\"STRING\" SIZE=\"6\" />";
			xml1 += "<PARAM NAME=\"@Unprint_Dormant\" VALUE=\"" +UnprintDormant+ "\" TYPE=\"STRING\" SIZE=\"40\" />";
			xml1 += "<PARAM NAME=\"@Branch_Month\" VALUE=\"" +BranchMonth+ "\" TYPE=\"STRING\" SIZE=\"50\" />";
			xml1 += "<PARAM NAME=\"@from_date\" VALUE=\"" +FromDate+ "\" TYPE=\"DATETIME\" SIZE=\"2\" />";
			xml1 += "<PARAM NAME=\"@to_date\" VALUE=\"" +ToDate+ "\" TYPE=\"DATETIME\" SIZE=\"0\" />";
			xml1 += "</PARAMETERS>";
			xml1 += "<FORMULAFIELDS>";
			xml1 += "<FRMFLD NAME=\"a0\" VALUE=\""+address0+"\" />";
			xml1 += "<FRMFLD NAME=\"a1\" VALUE=\""+address1+"\" />";
			xml1 += "<FRMFLD NAME=\"a2\" VALUE=\""+address2+"\" />";
			xml1 += "<FRMFLD NAME=\"a3\" VALUE=\""+address3+"\" />";
			xml1 += "</FORMULAFIELDS>";
			xml1 += "<DISPLAYSETTING TYPE=\""+Display+"\" />";
			xml1 += "</REPORT>";
			xml1 += "</REQUEST>";
		
		
			//ended
			
			
			
			
		
			//alert(xml1);
			document.all("Rptxml").value = escape(xml1);
			//Validate Date
			
			var FClient_id;
			var TClient_id;
			var sError="";
			 
	 			var FromDate = document.all("txtFromDate").value;
				var ToDate = document.all("txtToDate").value;

				if(!ValidateDate(FromDate))
				{
					sError = sError +"Invalid Serach Filter From Date \n";
				}
				
				if(!ValidateDate(ToDate))
				{
					sError = sError +" Invalid Serach Filter To Date \n";
				}
				
				
				if(FromDate=="dd/mm/yyyy" && ToDate=="dd/mm/yyyy" )
				{
					sError = sError +"Enter Valid Date Range"+"\n";
				}
				if((FromDate=="dd/mm/yyyy" && ToDate!= "dd/mm/yyyy") || (ToDate=="dd/mm/yyyy" && FromDate!= "dd/mm/yyyy"))
				{
					sError = sError +"Enter Valid Date Range \n";
				}

				if((isDate(FromDate,'dd/mm/yyyy')) && isDate(ToDate,'dd/mm/yyyy'))		
				{
					if(!compareDates(FromDate,ToDate))
					{
					sError = sError +"To Date Must be Greater than From Date \n";
					
					}
				}
					if(sError=="")
						return true;
					else
					{
					alert(sError);
					return false;
					}
			
			return true;
		}
				
		</script>
	</HEAD>
	<body onload="addhandlers(document.all);" ms_positioning="GridLayout">
		<form id="FRM_RPT_CLI_KYC_DUPLICATEACCTS" method="post" runat="server">
			<table tabIndex="-1">
				<tr>
					<td><asp:label id="lblTitle" runat="server" BackColor="Transparent" CssClass="pagetitle" Width="264px"
							tabIndex="-1">Dormant Control Report</asp:label><INPUT id="hdnSessionUserId" style="WIDTH: 16px; HEIGHT: 20px" type="hidden" size="1" name="Hidden1"
							runat="server">
					</td>
				</tr>
				<tr>
					<td><asp:label id="lblMessage" runat="server" CssClass="LabelError" Width="131px" tabIndex="-1"></asp:label></td>
				</tr>
			</table>
			<TABLE id="Table1" style="BORDER-RIGHT: black 1px solid; BORDER-TOP: black 1px solid; BORDER-LEFT: black 1px solid; WIDTH: 624px; BORDER-BOTTOM: black 1px solid; HEIGHT: 120px"
				cellSpacing="0" cellPadding="0" width="624" border="0" tabIndex="-1">
				<TR>
					<TD colSpan="3" tabIndex="-1"></TD>
				</TR>
				<TR>
					<TD style="WIDTH: 591px; HEIGHT: 28px" width="591">&nbsp;Type&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<INPUT id="OptUnprinted" type="radio" CHECKED value="OptAddressLocal" name="OptDormantUnprinted"
							runat="server" tabIndex="1">&nbsp;Unprinted&nbsp;Bills&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 
						&nbsp; <INPUT id="OptDormant" type="radio" value="OptAddressCorr" name="OptDormantUnprinted" runat="server"
							tabIndex="2">&nbsp;Dormant&nbsp;Bills&nbsp;&nbsp;&nbsp;&nbsp; &nbsp; <INPUT id="OptBothDormantUnprinted" type="radio" value="OptPAN" name="OptDormantUnprinted"
							runat="server" tabIndex="3">&nbsp;&nbsp;Both</TD>
				</TR>
				<TR>
					<TD style="WIDTH: 591px; HEIGHT: 28px" width="591">&nbsp;Group&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<INPUT id="OptBranchwise" type="radio" CHECKED value="OptAddressLocal" name="OptBranchMonthwise"
							runat="server" tabIndex="4">&nbsp;Branch Wise&nbsp;&nbsp;&nbsp; 
						&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; <INPUT id="OptMonthwise" type="radio" value="OptAddressCorr" name="OptBranchMonthwise"
							runat="server" tabIndex="5">&nbsp;Month 
						Wise&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; <INPUT id="OptBranchMonthwise" type="radio" value="OptPAN" name="OptBranchMonthwise" runat="server"
							tabIndex="6">&nbsp;&nbsp;Both</TD>
				</TR>
				<TR>
					<TD style="WIDTH: 591px; HEIGHT: 22px" width="591">&nbsp;Branch&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
						<asp:textbox id="txtBranch" tabIndex="7" runat="server" CssClass="inputtext" Width="78px" Height="20px"
							MaxLength="6"></asp:textbox>&nbsp;<INPUT class="inputbutton" id="cmdSearchBranch" style="WIDTH: 20px; HEIGHT: 20px" type="button"
							value="..." onclick="cmdSearchBranch_onclick();" name="cmdSearchBranch" tabIndex="8"></TD>
				</TR>
				<TR>
					<TD style="WIDTH: 591px; HEIGHT: 22px">
						&nbsp;Date From&nbsp; &nbsp;&nbsp;<INPUT class="inputtext" id="txtFromDate" style="WIDTH: 78px; HEIGHT: 20px" type="text"
							maxLength="10" size="7" value="dd/mm/yyyy" name="txtFromDate" runat="server" tabIndex="9">&nbsp;<FONT color="red">*&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 
							&nbsp;&nbsp;</FONT>To&nbsp;<INPUT class="inputtext" id="txtToDate" style="WIDTH: 77px; HEIGHT: 20px" type="text" maxLength="10"
							size="7" value="dd/mm/yyyy" name="txtToDate" runat="server" tabIndex="10">&nbsp;&nbsp;<FONT color="red">*<BUTTON class="InputButton" id="cmdBillPeriodDetails" style="WIDTH: 20px; HEIGHT: 20px"
								onclick="ShowBillDetailsPeriods('REPORT','GN','txtFromDate,txtToDate');" tabIndex="5" name="cmdBillPeriodDetails" type="button" value="Save">...</BUTTON></FONT></TD>
				</TR>
				<TR>
					<TD style="WIDTH: 591px; HEIGHT: 22px"></TD>
				</TR>
				<TR>
					<TD style="WIDTH: 591px"><INPUT id="chkTextFile" disabled accessKey="chkTextFile" type="checkbox" name="chkTextFile"
							runat="server" tabIndex="14">
						<DIV style="DISPLAY: inline; WIDTH: 88px; HEIGHT: 15px" ms_positioning="FlowLayout">Text 
							File</DIV>
						<INPUT class="InputButton" id="cmdView" style="WIDTH: 88px; HEIGHT: 20px" onclick="return cmdView_onclick();"
							type="submit" value="View Report" name="cmdView" runat="server" tabIndex="11">
						<INPUT class="InputButton" id="cmdConfig" style="WIDTH: 80px; HEIGHT: 20px" type="button"
							value="Config" name="cmdConfig" onclick="configOnclick();" tabIndex="12"> <INPUT class="InputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" type="button"
							value="Clear" onclick="cmdClear_Onclick();" name="cmdClear" tabIndex="13"><INPUT id="hdnReportName" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" name="hdnBottomMargin" runat="server"><INPUT id="hdnTopMargin" style="WIDTH: 25px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="2" name="hdnTopMargin" runat="server"><INPUT id="hdnCharsPerRow" style="WIDTH: 27px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="80" name="hdnCharsPerRow" runat="server"><INPUT id="hdnPrintedStny" style="WIDTH: 24px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="N" name="hdnPrintedStny" runat="server"><INPUT id="hdnLinesPerPage" style="WIDTH: 29px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="75" name="hdnLinesPerPage" runat="server"><INPUT id="hdnLeftMargin" style="WIDTH: 21px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="2" name="hdnLeftMargin" runat="server"><INPUT id="hdnFormFeed" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
							value="Y" name="hdnFormFeed" runat="server"><INPUT id="hdnRightMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="0" name="hdnRightMargin" runat="server"><INPUT id="hdnBottomMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="0" name="hdnBottomMargin" runat="server"><INPUT id="RptXml" style="WIDTH: 32px; HEIGHT: 19px" type="hidden" size="1" name="RptXml"
							runat="server"><INPUT id="ExportType" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
							value="PDF" name="ExportType" runat="server"><INPUT id="DisplayType" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
							value="Y" name="DisplayType" runat="server"></TD>
					<TD>&nbsp;&nbsp;</TD>
				</TR>
			</TABLE>
			&nbsp;</form>
	</body>
</HTML>
