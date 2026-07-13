<%@ Page language="c#" Codebehind="FRM_RPT_INS_ExceptionalTransaction.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.Reports.FRM_RPT_INS_ExceptionalTransaction" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>FRM_RPT_INS_ExceptionalTransaction</title>
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="../css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="../css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../../core/scripts/Masking.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../../nsdl/scripts/util.js"></SCRIPT>
		<script language="javascript">
		var address0="";
		var address1="";
		var address2="";
		var address3="";
		var address4="";
		var address5="";
		
		
		function cmdView_onclick()
		{
debugger;
			Get_DP_DetailsForReport();
			//return false;
			var lstRptName="";
			//lstRptName=document.all("lstReportName").value;
			lstRptName="Exceptional Transaction Report";
			//alert(lstRptName);
			var ExpType="";
			ExpType=document.all("ExportType").value;
			//alert(ExpType);
			if(document.all("optExcel").checked==true)
			{
				ExpType="EXCEL";
			}
			var xml1="";
			
			var InstrType="";
			var FromExeDate="";
			var ToExeDate="";
			var FromBusinessDate="";
			var ToBusinessDate="";
			var BrCode="";
			var ClientIDFrom="";
			var ClientIDTo="";
			var HighValue="";
			var DormantClients="";
			var NonDPTransfer="";
			var ReportDoubleAuth="";
			var formulaExecutionDateRange="";
			var formulaBusinessDateRange="";
			
			InstrType= document.all("lstInstructionCode").value;
			
			if(document.all("chkHighValue").checked==true)
			{
				HighValue= "Y";
			}
			else
			{
				HighValue= "N";
			}
			if(document.all("chkDormant").checked==true)
			{
				DormantClients= "Y";
			}
			else
			{
				DormantClients= "N";
			}
			if(document.all("chkNonDpTransfer").checked==true)
			{
				NonDPTransfer= "Y";
			}
			else
			{
				NonDPTransfer= "N";
			}
			if(document.all("ChkReportDoubleAuth").checked==true)
			{
				ReportDoubleAuth= "Y";
			}
			else
			{
				ReportDoubleAuth= "N";
			}
			
			if(document.all("txtFromExeDate").value=="dd/mm/yyyy")
			{
				FromExeDate= "null";
				formulaExecutionDateRange="ALL";
			}
			else
			{
				FromExeDate = document.all("txtFromExeDate").value;
				formulaExecutionDateRange= "From " + document.all("txtFromExeDate").value + " To " + document.all("txtToExeDate").value;
			}
			
			if(document.all("txtToExeDate").value=="dd/mm/yyyy")
			{
				ToExeDate= "null";
			}
			else
			{
				ToExeDate = document.all("txtToExeDate").value;
			}
			
			if(document.all("txtFromBusinessDate").value=="dd/mm/yyyy")
			{
				FromBusinessDate= "null";
				formulaBusinessDateRange="ALL";
			}
			else
			{
				FromBusinessDate = document.all("txtFromBusinessDate").value;
				formulaBusinessDateRange = "From " + document.all("txtFromBusinessDate").value + " To " + document.all("txtToBusinessDate").value;
			}
			
			if(document.all("txtToBusinessDate").value=="dd/mm/yyyy")
			{
				ToBusinessDate= "null";
			}
			else
			{
				ToBusinessDate = document.all("txtToBusinessDate").value;
			}
			
			if(document.all("txtClientIDFrom").value=="")
			{
				ClientIDFrom= "null";
			}
			else
			{
				ClientIDFrom = document.all("txtClientIDFrom").value;
			}
			if(document.all("txtClientIDTo").value=="")
			{
				ClientIDTo= "null";
			}
			else
			{
				ClientIDTo= document.all("txtClientIDTo").value;
			}
			if(document.all("txtBranch").value=="")
			{
				BrCode= "null";
			}
			else
			{
				BrCode= document.all("txtBranch").value;
			}
			
			
			xml1 += "<REQUEST>";
			xml1 += "<REPORT REPORTNAME=\"XYZ\" EXPORTTYPE=\"";
			xml1 +=ExpType;
			xml1 +="\" RPTNAME=\"RPT_CLI_ExceptionalTransaction.rpt\">";
			xml1 += "<PARAMETERS>";
			xml1 += "<PARAM NAME=\"@BRANCH_CODE\" VALUE=\""+ BrCode + "\" TYPE=\"STRING\" SIZE=\"6\" />";
			xml1 += "<PARAM NAME=\"@INST\" VALUE=\""+ InstrType +"\" TYPE=\"STRING\" SIZE=\"3\" />";
			xml1 += "<PARAM NAME=\"@FROMCLIENTID\" VALUE=\""+ClientIDFrom+"\" TYPE=\"INT\" SIZE=\"8\" />";
			xml1 += "<PARAM NAME=\"@TOCLIENTID\" VALUE=\""+ClientIDTo+"\" TYPE=\"INT\" SIZE=\"8\" />";
			xml1 += "<PARAM NAME=\"@BUSINESSFDATE\" VALUE=\""+FromBusinessDate+"\" TYPE=\"DATETIME\" SIZE=\"10\" />";
			xml1 += "<PARAM NAME=\"@BUSINESSTDATE\" VALUE=\""+ToBusinessDate+"\" TYPE=\"DATETIME\" SIZE=\"2\" />";
			xml1 += "<PARAM NAME=\"@EXECUTIONFDATE\" VALUE=\""+FromExeDate+"\" TYPE=\"DATETIME\" SIZE=\"0\" />";
			xml1 += "<PARAM NAME=\"@EXECUTIONTDATE\" VALUE=\""+ToExeDate+"\" TYPE=\"DATETIME\" SIZE=\"1\" />";
			xml1 += "<PARAM NAME=\"@HIGHVALUE\" VALUE=\""+HighValue+"\" TYPE=\"STRING\" SIZE=\"1\" />";
			xml1 += "<PARAM NAME=\"@DORMANTCLIENT\" VALUE=\""+DormantClients+"\" TYPE=\"STRING\" SIZE=\"1\" />";
			xml1 += "<PARAM NAME=\"@NONDPTRANSFER\" VALUE=\""+NonDPTransfer+"\" TYPE=\"STRING\" SIZE=\"1\" />";
			xml1 += "<PARAM NAME=\"@REPORTDUBBLEAUTHORIZATION\" VALUE=\""+ReportDoubleAuth+"\" TYPE=\"STRING\" SIZE=\"1\" />";
			
			xml1 += "</PARAMETERS>";
			xml1 += "<FORMULAFIELDS>";
			xml1 += "<FRMFLD NAME=\"a0\" VALUE=\""+address0+"\" />";
			xml1 += "<FRMFLD NAME=\"a1\" VALUE=\""+address1+"\" />";
			xml1 += "<FRMFLD NAME=\"a2\" VALUE=\""+address2+"\" />";
			xml1 += "<FRMFLD NAME=\"a3\" VALUE=\""+address3+"\" />";
			xml1 += "<FRMFLD NAME=\"ExecDateRange\" VALUE=\""+formulaExecutionDateRange+"\" />";
			xml1 += "<FRMFLD NAME=\"BusinessDateRange\" VALUE=\""+formulaBusinessDateRange+"\" />";
			
			xml1 += "</FORMULAFIELDS>";
			xml1 += "<DISPLAYSETTING TYPE=\"DOWNLOAD\" />";
			xml1 += "</REPORT>";
			xml1 += "</REQUEST>";
			//alert(xml1);
			document.all("Rptxml").value = escape(xml1);
			//alert(document.all("Rptxml").value);
			return true;
		}
		
		function body_onload()
		{
		
		
		var businessdate = window.parent.parent.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;
		
		document.all("txtFromBusinessDate").value = businessdate ;
		document.all("txtToBusinessDate").value =businessdate ;
		document.all("txtFromExeDate").value = businessdate ;
		document.all("txtToExeDate").value =businessdate ;
		}
		
		function cmdClearOnclick()
		{		
			document.all("lstInstructionCode").selectedIndex = 0;
			document.all("txtBranch").value =  "";
			document.all("txtClientIDFrom").value =  "";
			document.all("txtClientIDTo").value =  "";
			document.all("txtFromBusinessDate").value =  "dd/mm/yyyy";
			document.all("txtToBusinessDate").value =  "dd/mm/yyyy";
			document.all("txtFromExeDate").value = "dd/mm/yyyy" ;  
			document.all("txtToExeDate").value =  "dd/mm/yyyy" ;
		}
		
		function configOnclick() 
		{
			var oArg = new Object();		 								
			if (document.all("optPDF").checked==false)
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
					
								  								
					var oRetValue = window.showModalDialog("../../core/POP_RPT_Config.aspx",oArg,"dialogWidth:400px;dialogHeight:300px");
					SetReportConfig(oRetValue);
					document.all("DisplayType").value=oRetValue.DisplayType;
				}
				else
				{
					oArg.ExportType=document.all("ExportType").value;
					var oReturnValue= window.showModalDialog("../../nsdl/RPT_ExportType.aspx",oArg,"dialogWidth:400px;dialogHeight:300px");
					//SetReportConfig(oRetValue);
					//SetReportConfig(oReturnValue);
					//SetReportTypeConfig(oReturnValue);
					
					document.all("ExportType").value= oReturnValue.ExportType;
					document.all("DisplayType").value= oReturnValue.Download;
					
					//document.all("ExportType").value = "EXCEL";
					//alert(document.all("ExportType").value);	
				}
		}
		
		
		function submitMe()
		{
	debugger;
			cmdView_onclick();
			
			var retVal = false;
			var retValCompare = false;
			var sFromDate = document.all("txtFromExeDate").value;
			var sToDate = document.all("txtToExeDate").value;
			
			var sBFromDate  = document.all("txtFromBusinessDate").value;
			var sBToDate = document.all("txtToBusinessDate").value;
			
				if(sBFromDate =="dd/mm/yyyy" && sBToDate=="dd/mm/yyyy")
					{
						var inst_code = document.all("lstInstructionCode").value;
						if((inst_code == 'A')|| (inst_code == 'B')|| (inst_code == 'W'))
						{
							alert("Enter Business Date");
							return false;
						}
						if(sFromDate =="dd/mm/yyyy" && sToDate=="dd/mm/yyyy")
						{
							alert("Enter either Business Date or Execution Date");				 
							return false;
						}
					}
			 
			
			if(sFromDate == "dd/mm/yyyy" && sToDate == "dd/mm/yyyy" && sBFromDate == "dd/mm/yyyy" && sBToDate == "dd/mm/yyyy")
			 {
			   alert("Enter Either Business Date or Execution Date.");
			   return false;			 
			 }	
			 
			 if(sFromDate != "dd/mm/yyyy" || sToDate != "dd/mm/yyyy")
			 {
			  if (sFromDate == "dd/mm/yyyy")
				{
					alert("Enter valid Execution From Date")
					return false;
				}
				if (sToDate == "dd/mm/yyyy")
				{
					alert("Enter valid Execution To Date")
					return false;
				}
			 }
			if(sFromDate != "dd/mm/yyyy" && sToDate != "dd/mm/yyyy")
			 {				
			  	retValCompare = compareDates(sFromDate,sToDate);
				if(!retValCompare)
				{
				alert("From Execution Date is greater than To Date.");
				return(retValCompare);
				} 
			}		 		
			if(sBFromDate != "dd/mm/yyyy" || sBToDate != "dd/mm/yyyy")
			{
				if (sBFromDate == "dd/mm/yyyy")
				{
					alert("Enter valid From Business Date")
					return false;
				}
				if (sBToDate == "dd/mm/yyyy")
				{
					alert("Enter valid Business To Date")
					return false;
				}
			
			}
			if(sBFromDate != "dd/mm/yyyy" && sBToDate != "dd/mm/yyyy")
			 {
				if (sBFromDate == "dd/mm/yyyy")
				{
					alert("Enter valid From Business Date")
					return false;
				}
				if (sBToDate == "dd/mm/yyyy")
				{
					alert("Enter valid Business To Date")
					return false;
				}
					
			  	retValCompare = compareDates(sBFromDate,sBToDate);
				if(!retValCompare)
				{
				alert("From Business Date is greater than To Date.");
				return(retValCompare);
				} 
			}	
			if(sBFromDate =="dd/mm/yyyy" && sBToDate=="dd/mm/yyyy" && sFromDate =="dd/mm/yyyy" && sToDate=="dd/mm/yyyy")
			{
				alert("Enter Business date or Execution date.")
				return false;
			}
			if(document.all("chkHighValue").checked==false && document.all("chkDormant").checked==false && document.all("chkNonDpTransfer").checked==false && document.all("ChkReportDoubleAuth").checked==false)
			{
				alert("Enter atleast one type of Share Transfer.")
				return false;
			}
		}
		function optText_Click()
		{
			if(document.all("optText").checked==false)
				document.all("cmdConfig").disabled= true;
			else
				document.all("cmdConfig").disabled= false;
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
					e.onkeypress = new Function ("eventHandler('SLIP')");						
				}
				else if (e.name == "txtFromBusinessDate"
						|| e.name == "txtToBusinessDate"
						|| e.name == "txtFromExeDate"
						|| e.name == "txtToExeDate"
						) 
				{   
					e.onkeydown = new Function("date_onkeydown();");	
				} 
				else if (e.name == "txtClientIDFrom" 
					|| e.name == "txtClientIDTo" 
					)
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
		</script>
	</HEAD>
	<body leftMargin="30" topMargin="2" onload="addhandlers(document.all); body_onload()">
		<form id="FRM_RPT_INS_ExceptionalTransaction" method="post" target="framex" runat="server">
			<table>
				<TR>
					<TD><asp:label id="lblTitle" runat="server" CssClass="pagetitle" Width="264px"> Exceptional Transaction Report</asp:label></TD>
				</TR>
				<TR>
					<TD><asp:label id="lblMsg" runat="server" Width="199px" ForeColor="Black"></asp:label></TD>
				</TR>
			</table>
			<TABLE id="Table1" style="BORDER-BOTTOM: 1px solid; BORDER-LEFT: 1px solid; WIDTH: 424px; HEIGHT: 384px; BORDER-TOP: 1px solid; BORDER-RIGHT: 1px solid"
				cellSpacing="0" cellPadding="1" width="424" border="0">
				<TR>
					<TD width="30%">Branch</TD>
					<TD width="70%"><INPUT class="inputtext" id="txtBranch" onblur="addZerosToLeft(this)" style="WIDTH: 78px; HEIGHT: 20px"
							maxLength="6" size="7" name="Text2" runat="server">&nbsp;<INPUT class="inputbutton" id="cmdSearchBranch" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchBranch_onclick();"
							type="button" value="..." name="Button1" runat="server"></TD>
				</TR>
				<TR>
					<TD width="30%">Instruction Code&nbsp;</TD>
					<TD width="70%"><SELECT id="lstInstructionCode" style="WIDTH: 200px" name="lstInstructionCode" runat="server">
							<OPTION value="ALL" selected>ALL</OPTION>
							<OPTION value="E">Account Transfer (904)</OPTION>
							<OPTION value="D">Inter Depository Delivery (925)</OPTION>
						</SELECT></TD>
				</TR>
				<TR>
					<TD width="30%">Client ID from</TD>
					<TD width="70%"><asp:textbox id="txtClientIDFrom" tabIndex="1" runat="server" CssClass="inputtext" Width="79px"
							MaxLength="8" Height="20px"></asp:textbox>&nbsp;&nbsp; 
						&nbsp;To&nbsp;&nbsp;&nbsp;<asp:textbox id="txtClientIDTo" tabIndex="1" runat="server" CssClass="inputtext" Width="79px"
							MaxLength="8" Height="20px"></asp:textbox></TD>
				</TR>
				<TR>
					<TD width="30%">Business Date From</TD>
					<TD width="70%"><INPUT class="inputtext" id="txtFromBusinessDate" onkeydown="date_onkeydown()" style="WIDTH: 78px; HEIGHT: 20px"
							maxLength="10" size="7" value="dd/mm/yyyy" name="txtFromBusinessDate" runat="server">&nbsp;&nbsp;&nbsp; 
						To&nbsp; &nbsp;<INPUT class="inputtext" id="txtToBusinessDate" onkeydown="date_onkeydown()" style="WIDTH: 78px; HEIGHT: 20px"
							maxLength="10" value="dd/mm/yyyy" name="txtToBusinessDate" runat="server"></TD>
				</TR>
				<TR>
					<TD width="30%">Execution Date From</TD>
					<TD width="70%"><INPUT class="inputtext" id="txtFromExeDate" onkeydown="date_onkeydown()" style="WIDTH: 78px; HEIGHT: 20px"
							maxLength="10" value="dd/mm/yyyy" name="txtFromExeDate" runat="server">&nbsp;&nbsp;&nbsp; 
						To&nbsp; &nbsp;<INPUT class="inputtext" id="txtToExeDate" onkeydown="date_onkeydown()" style="WIDTH: 78px; HEIGHT: 20px"
							maxLength="10" value="dd/mm/yyyy" name="txtToExeDate" runat="server"></TD>
				</TR>
				<TR>
					<TD align="left" colSpan="2">&nbsp;</TD>
				</TR>
				<TR>
					<TD align="left" colSpan="2" style="HEIGHT: 14px"><B>Type Of Share Transfer (At-least 
							one option is mandatory)</B></TD>
				</TR>
				<TR>
					<TD align="left" colSpan="2"><INPUT id="chkHighValue" type="checkbox" value="Electronic" name="chkElectronic" runat="server">&nbsp;First 
						time High value Off market transaction</TD>
				</TR>
				<TR>
					<TD align="left" colSpan="2"><INPUT id="chkDormant" type="checkbox" value="Electronic" name="chkElectronic" runat="server">
						Dormant Clients Instructions</TD>
				</TR>
				<TR>
					<TD align="left" colSpan="2"><INPUT id="chkNonDpTransfer" type="checkbox" value="POA" name="chkPOA" runat="server">&nbsp;High 
						Value Market transfers to Non Kotak Clearing Member Accounts</TD>
				</TR>
				<TR>
					<TD align="left" colSpan="2"><INPUT id="ChkReportDoubleAuth" type="checkbox" value="RDA" name="chkRDA" runat="server">&nbsp;Instruction 
						Gone For Report Double Authorization</TD>
				</TR>
				<TR>
					<TD align="left" colSpan="2">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Report Type : <INPUT id="optText" onclick="optText_Click();" type="radio" CHECKED value="optClientsAll"
							name="optReports" runat="server"> &nbsp;Text&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<INPUT id="optCSV" onclick="optText_Click();" type="radio" value="optClientsGrouped" name="optReports"
							runat="server"> &nbsp;CSV&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<INPUT id="optPDF" dataSrc="optClientsNonGrouped" onclick="optText_Click();" type="radio"
							value="optClientsNonGrouped" name="optReports" runat="server">&nbsp;PDF&nbsp;&nbsp;&nbsp;&nbsp; 
						&nbsp; <INPUT id="optExcel" dataSrc="optClientsNonGrouped" onclick="optText_Click();" type="radio"
							value="optClientsNonGrouped" name="optReports" runat="server">&nbsp;Excel
					</TD>
				</TR>
				<TR>
					<TD width="30%"></TD>
					<TD align="right" width="70%"><asp:button id="cmdView" accessKey="v" runat="server" CssClass="inputbutton" Width="80px" Height="20px"
							Text="View Report"></asp:button>&nbsp;<INPUT class="inputButton" id="cmdConfig" style="WIDTH: 80px; HEIGHT: 20px" accessKey="f"
							onclick="configOnclick()" type="button" value="Configure" name="cmdConfig">&nbsp;<INPUT class="inputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="C"
							onclick="cmdClearOnclick()" type="button" value="Clear" name="cmdClear"></TD>
				</TR>
				<TR style="DISPLAY: none">
					<TD align="left" colSpan="2">&nbsp;&nbsp; <INPUT id="hdnBottomMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="0" name="hdnBottomMargin" runat="server"> <INPUT id="hdnRightMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="0" name="hdnRightMargin" runat="server"> <INPUT id="hdnFormFeed" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
							value="Y" name="hdnFormFeed" runat="server">&nbsp; <INPUT id="hdnLeftMargin" style="WIDTH: 21px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="0" name="hdnLeftMargin" runat="server">&nbsp; <INPUT id="hdnLinesPerPage" style="WIDTH: 29px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="75" name="hdnLinesPerPage" runat="server">&nbsp; <INPUT id="hdnPrintedStny" style="WIDTH: 24px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="N" name="hdnPrintedStny" runat="server"> <INPUT id="hdnCharsPerRow" style="WIDTH: 27px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="138" name="hdnCharsPerRow" runat="server"> <INPUT id="hdnTopMargin" style="WIDTH: 25px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="0" name="hdnTopMargin" runat="server"><INPUT id="DisplayType" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
							value="VIEW" name="DisplayType" runat="server">&nbsp;&nbsp;<INPUT id="ExportType" style="WIDTH: 25px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
							value="PDF" name="ExportType" runat="server">&nbsp; <INPUT id="RptXml" style="WIDTH: 32px; HEIGHT: 19px" type="hidden" size="1" name="RptXml"
							runat="server">
					</TD>
				</TR>
			</TABLE>
			&nbsp;
		</form>
		<IFRAME style="DISPLAY: none" name="framex"></IFRAME>
	</body>
</HTML>
