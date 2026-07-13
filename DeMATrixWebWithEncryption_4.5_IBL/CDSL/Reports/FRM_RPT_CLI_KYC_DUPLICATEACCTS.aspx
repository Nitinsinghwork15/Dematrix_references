<%@ Page language="c#" Codebehind="FRM_RPT_CLI_KYC_DUPLICATEACCTS.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.Reports.FRM_CLI_KYC_DUPLICATEACCTS" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
  <HEAD>
		<title>FRM_CLI_KYC_DUPLICATEACCTS</title>
		<meta content="False" name="vs_snapToGrid">
		<meta content="True" name="vs_showGrid">
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="../css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="../css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../../core/scripts/maskcontrols.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../../cdsl/scripts/util.js"></SCRIPT>
		<script language="javascript">
		
		var address0="";
		var address1="";
		var address2="";
		var address3="";
		var address4="";
		var address5="";
		var MISFlag="";
		
		function cmdClear_Onclick()
		{
			document.all("txtCount").value="";
			document.all("txtFromDate").value="dd/mm/yyyy";
			document.all("txtToDate").value="dd/mm/yyyy";
			document.all("txtBranch").value="";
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
				if (e.name == "txtCount")
				{   
					e.onkeypress = new Function ("eventHandler('NUMBER')");		
				} 
				else if (e.name == "txtBranch")
				{   
					e.onkeypress = new Function ("eventHandler('STRING')");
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
		var sRetValue = true 
		var txtFromEntry = document.all("txtFromDate").value ;
		var txtToEntry  = document.all("txtToDate").value ;
		var sError="" ;
		
			try
			{
			
				if((txtFromEntry == 'dd/mm/yyyy') && (txtToEntry == 'dd/mm/yyyy'))
					sError = sError + "\n Please Enter Account Opening Date Range";

				if(!ValidateDate(txtFromEntry))
					sError = sError + "\n Invalid Account Opening From Date";
						
				if(!ValidateDate(txtToEntry))
					sError = sError + "\n Invalid Account Opening To Date";	
				
				if((txtFromEntry=="dd/mm/yyyy" && txtToEntry!= "dd/mm/yyyy") || (txtToEntry=="dd/mm/yyyy" && txtFromEntry!= "dd/mm/yyyy"))
				{
					sError = sError +"\n Enter valid Account Opening date range";
				}
				
				if(txtFromEntry != "dd/mm/yyyy" && txtToEntry != "dd/mm/yyyy")
				{
					if((isDate(txtFromEntry,'dd/mm/yyyy')) && isDate(txtToEntry,'dd/mm/yyyy'))		
					{
						if(!compareDates(txtFromEntry,txtToEntry))
						{
						sError = sError +"\n Account Opening To date must be greater than Account Opening From date";
						
						} 
					}
					else
					{
						return false;
					}
				}
			}
			catch(err)
			{
				alert("Invalid Date");
				return false;
			}
			
		if(sError!="")
		{
			alert(sError);
			return false;
		}
		else
		{
		
			Get_DP_DetailsForReport();
			
			var ExpType="";
			ExpType="PDF";
			//alert(ExpType);
			var xml1="";
			
			//added new
			
			var Branch="";
			var MatchCriteria="";
			var MatchCount="10";
			var FromDate="NULL";
			var ToDate="NULL";
			var Display ="DOWNLOAD";
			
			if(document.all("txtCount").value=="" || document.all("txtCount").value==null)
			{
				MatchCount= "1";
			}
			else
			{
				MatchCount= document.all("txtCount").value;
			}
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
			
			
			
			
			if (document.all("OptAddressLocal").checked==true)
			{
				MatchCriteria="local_add";
			}
			else if (document.all("OptAddressCorr").checked==true)
			{
				MatchCriteria="corr_add";
			}
			else if (document.all("OptPAN").checked==true)
			{
				MatchCriteria="pan";
			}
			else if (document.all("OptBank").checked==true)
			{
				MatchCriteria="bank_no";
			}
			else if (document.all("optName").checked==true)
			{
				MatchCriteria="first_name";
			}
			
			else if (document.all("optEmail").checked==true)
			{
				MatchCriteria="first_email";
			}
			else if (document.all("optMobile").checked==true)
			{
				MatchCriteria="first_mobile";
			}
			
			Display=document.all("DisplayType").value;
		
			xml1 += "<REQUEST>";
			//xml1 += "<REPORT REPORTNAME=\"XYZ\" USER_ID = \"winsa\" EXPORTTYPE=\"";
			xml1 += "<REPORT REPORTNAME=\"XYZ\" EXPORTTYPE=\"";
			xml1 +=ExpType;
			xml1 +="\" RPTNAME=\"RPT_CLI_KYCDuplicateAccts.rpt\">";
			xml1 += "<PARAMETERS>";
			xml1 += "<PARAM NAME=\"@Branch\" VALUE=\"" +Branch+ "\" TYPE=\"STRING\" SIZE=\"6\" />";
			xml1 += "<PARAM NAME=\"@MatchCriteria\" VALUE=\"" +MatchCriteria+ "\" TYPE=\"STRING\" SIZE=\"40\" />";
			xml1 += "<PARAM NAME=\"@MatchCount\" VALUE=\"" +MatchCount+ "\" TYPE=\"INT\" SIZE=\"50\" />";
			xml1 += "<PARAM NAME=\"@FromDate\" VALUE=\"" +FromDate+ "\" TYPE=\"DATETIME\" SIZE=\"2\" />";
			xml1 += "<PARAM NAME=\"@ToDate\" VALUE=\"" +ToDate+ "\" TYPE=\"DATETIME\" SIZE=\"0\" />";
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
			//alert(document.all("Rptxml").value);
			return true;
		}
	}
		
		
		function cmdGenerate_onclick()
		{
			Get_DP_DetailsForReport();
			
			var ExpType="";
			ExpType="PDF";
			alert(ExpType);
			var xml1="";
			
			
			Display=document.all("DisplayType").value;
		
			xml1 += "<REQUEST>";
			//xml1 += "<REPORT REPORTNAME=\"XYZ\" USER_ID = \"winsa\" EXPORTTYPE=\"";
			xml1 += "<REPORT REPORTNAME=\"XYZ\" EXPORTTYPE=\"";
			xml1 +=ExpType;
			xml1 +="\" RPTNAME=\"CM_Receipt.rpt\">";
			xml1 += "<PARAMETERS>";
			//xml1 += "<PARAM NAME=\"@Branch\" VALUE=\"" +Branch+ "\" TYPE=\"STRING\" SIZE=\"6\" />";
			//xml1 += "<PARAM NAME=\"@MatchCriteria\" VALUE=\"" +MatchCriteria+ "\" TYPE=\"STRING\" SIZE=\"40\" />";
			xml1 += "<PARAM NAME=\"@ClientID\" VALUE=\"" + "10510982" + "\" TYPE=\"STRING\" SIZE=\"8\" />";
			//xml1 += "<PARAM NAME=\"@ClientIDTo\" VALUE=\"" + "10510982" + "\" TYPE=\"STRING\" SIZE=\"8\" />";
			xml1 += "<PARAM NAME=\"@SettlementNo\" VALUE=\"" + "0708121" + "\" TYPE=\"STRING\" SIZE=\"7\" />";
			xml1 += "<PARAM NAME=\"@Market_Type\" VALUE=\"" + "5" + "\" TYPE=\"INT\" SIZE=\"50\" />";
			//xml1 += "<PARAM NAME=\"@ToClient\" VALUE=\"" + "10000158" + "\" TYPE=\"INT\" SIZE=\"50\" />";
			//xml1 += "<PARAM NAME=\"@From_Date\" VALUE=\"" + "31/12/2006" + "\" TYPE=\"DATETIME\" SIZE=\"2\" />";
			//xml1 += "<PARAM NAME=\"@ToDate\" VALUE=\"" +ToDate+ "\" TYPE=\"DATETIME\" SIZE=\"0\" />";
			xml1 += "</PARAMETERS>";
			//xml1 += "<FORMULAFIELDS>";
			//xml1 += "<FRMFLD NAME=\"a0\" VALUE=\""+address0+"\" />";
			//xml1 += "<FRMFLD NAME=\"a1\" VALUE=\""+address1+"\" />";
			//xml1 += "<FRMFLD NAME=\"a2\" VALUE=\""+address2+"\" />";
			//xml1 += "<FRMFLD NAME=\"a3\" VALUE=\""+address3+"\" />";
			//xml1 += "</FORMULAFIELDS>";
			xml1 += "<DISPLAYSETTING TYPE=\""+Display+"\" />";
			xml1 += "</REPORT>";
			xml1 += "</REQUEST>";
		
			//ended
			
			alert(xml1);
			document.all("Rptxml").value = escape(xml1);
			alert("True");
			return true;
		}
		
		
		</script>
</HEAD>
	<body onload="addhandlers(document.all);" ms_positioning="GridLayout">
		<form id="FRM_RPT_CLI_KYC_DUPLICATEACCTS" method="post" runat="server">
			<table>
				<tr>
					<td><asp:label id="lblTitle" runat="server" BackColor="Transparent" CssClass="pagetitle" Width="264px">KYC DUPLICATE DETAILS</asp:label><INPUT id="hdnSessionUserId" style="WIDTH: 16px; HEIGHT: 20px" type="hidden" size="1" name="Hidden1"
							runat="server">
					</td>
				</tr>
				<tr>
					<td><asp:label id="lblMessage" runat="server" CssClass="LabelError" Width="131px"></asp:label></td>
				</tr>
			</table>
			<TABLE id="Table1" style="BORDER-RIGHT: black 1px solid; BORDER-TOP: black 1px solid; BORDER-LEFT: black 1px solid; WIDTH: 624px; BORDER-BOTTOM: black 1px solid; HEIGHT: 120px"
				cellSpacing="0" cellPadding="0" width="624" border="0">
				<TR>
					<TD colSpan="3"></TD>
				</TR>
				<TR>
					<TD style="WIDTH: 591px; HEIGHT: 28px" width="591"><INPUT id="OptAddressLocal" type="radio" CHECKED value="OptAddressLocal" name="OptDupAcct"
							runat="server">&nbsp;Address Local&nbsp;&nbsp;&nbsp; <INPUT id="OptAddressCorr" type="radio" value="OptAddressCorr" name="OptDupAcct" runat="server">&nbsp;Address 
						Corr.&nbsp;&nbsp;&nbsp; <INPUT id="OptPAN" type="radio" value="OptPAN" name="OptDupAcct" runat="server">&nbsp;PAN&nbsp;&nbsp;&nbsp;
						<INPUT id="OptBank" type="radio" value="OptBank" name="OptDupAcct" runat="server">&nbsp; 
						BANK&nbsp;&nbsp;&nbsp;<INPUT id="optName" type="radio" value="optName" name="OptDupAcct" runat="server">&nbsp; 
      Name <INPUT id=optEmail type=radio value=optEmail name=OptDupAcct 
      runat="server">&nbsp;Email <INPUT id=optMobile type=radio value=optMobile 
      name=OptDupAcct runat="server">&nbsp;Mobile 
						No.</TD>
				</TR>
				<TR>
					<TD style="WIDTH: 591px; HEIGHT: 22px" width="591">&nbsp;Count&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 
						&nbsp;
						<asp:textbox id="txtCount" tabIndex="1" runat="server" CssClass="inputtext" Width="81px" Height="20px"
							MaxLength="6"></asp:textbox>&nbsp;&nbsp; &nbsp;Branch&nbsp;&nbsp;
						<asp:textbox id="txtBranch" tabIndex="1" runat="server" CssClass="inputtext" Width="78px" Height="20px"
							MaxLength="6"></asp:textbox>&nbsp;<INPUT class="inputbutton" id="cmdSearchBranch" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchBranch_onclick();"
							type="button" value="..." name="cmdSearchBranch"></TD>
				</TR>
				<TR>
					<TD style="WIDTH: 591px; HEIGHT: 8px">&nbsp;A/C Open Date From&nbsp; &nbsp;&nbsp;<INPUT class="inputtext" id="txtFromDate" style="WIDTH: 78px; HEIGHT: 20px" type="text"
							maxLength="10" size="7" value="dd/mm/yyyy" name="txtFromDate" runat="server">&nbsp;<FONT color="red">*&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 
							&nbsp;&nbsp;</FONT>To&nbsp;<INPUT class="inputtext" id="txtToDate" style="WIDTH: 77px; HEIGHT: 20px" type="text" maxLength="10"
							size="7" value="dd/mm/yyyy" name="txtToDate" runat="server">&nbsp;&nbsp;<FONT color="red">*</FONT></TD>
				</TR>
				<TR>
					<TD style="WIDTH: 591px"><INPUT id="chkTextFile" disabled accessKey="chkTextFile" type="checkbox" name="chkTextFile"
							runat="server">
						<DIV style="DISPLAY: inline; WIDTH: 88px; HEIGHT: 15px" ms_positioning="FlowLayout">Text 
							File</DIV>
						<INPUT class="InputButton" id="cmdView" style="WIDTH: 88px; HEIGHT: 20px" onclick="return cmdView_onclick();"
							type="submit" value="View Report" name="cmdView" runat="server"> <INPUT class="InputButton" id="cmdConfig" style="WIDTH: 80px; HEIGHT: 20px" onclick="configOnclick();"
							type="button" value="Config" name="cmdConfig"> <INPUT class="InputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" onclick="cmdClear_Onclick();"
							type="button" value="Clear" name="cmdClear"><INPUT id="hdnReportName" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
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
							value="Y" name="DisplayType" runat="server">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</TD>
					<TD>&nbsp;&nbsp;</TD>
				</TR>
			</TABLE>
			&nbsp;</form>
	</body>
</HTML>
