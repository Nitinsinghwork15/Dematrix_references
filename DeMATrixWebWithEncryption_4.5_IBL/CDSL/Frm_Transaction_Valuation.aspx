<%@ Page language="c#" Codebehind="Frm_Transaction_Valuation.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.Reports.Frm_Transaction_Valuation" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>Frm_Transaction_Valuation</title>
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
		
		function cmdSearchBranchCode_Onclick()
		{
			var oArg = null;
			var retVal; 
			retVal =  window.showModalDialog("../CDSL/FrameBranchHelpList.htm",oArg);			
			if (retVal 	!= null) 
			{ 
				document.all("txtBranchCode").value=retVal.BranchCode; 
				document.all("txtBranchName").value=retVal.BranchName; 
			} 
			return;
		}
		
		function cmdClearOnclick()
		{
			document.all("rdoBranchwiseSummaryReport").checked  =true; 
			document.all("rdoDebitTransaction").checked  =true;
			document.all("txtFromDate").value  ="dd/mm/yyyy";
			document.all("txtToDate").value  ="dd/mm/yyyy";
			document.all("txtFromClientId").value  ="";
			document.all("TxtToClientId").value  ="";
			document.all("txtBranchCode").value  ="";
			document.all("txtBranchName").value  ="";
			document.all("txtScheme").value  ="";
			document.all("txtSchemeDesc").value  ="";
		}

		function configOnclick() 
		{
		var oArg = new Object();
			var oArgType= new Object();	
			/*if(document.all("chkTextFile").checked)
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
							  								
				var oRetValue = window.showModalDialog("../core/POP_RPT_Config.aspx",oArg,"dialogWidth:400px;dialogHeight:300px");
				SetReportConfig(oRetValue);
				document.all("DisplayType").value=oRetValue.DisplayType;
			}
			else 
			{*/
				oArgType.ExportType=document.all("ExportType").value;
				var oReturnValue= window.showModalDialog("../NSDL/RPT_ExportType.aspx",oArgType,"dialogWidth:400px;dialogHeight:300px");
				document.all("ExportType").value= oReturnValue.ExportType;
				document.all("DisplayType").value= oReturnValue.Download;
				
			//}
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
				if (e.name == "txtBranchCode") 
				{
					e.onkeypress = new Function ("eventHandler('STRING')");	
				} 
				if (e.name == "txtFromClientId" ||e.name == "TxtToClientId" )
				{   
					e.onkeypress = new Function ("eventHandler('NUMBER')");		
				} 
			}
			return true;
		}
		
		function cmdSearchSourceClient_Onclick()
		{
			var retVal; 
			var oArg = null;
			var oArg = new Object();
			oArg.AcctType="NonCM";
			retVal = window.showModalDialog("FrameBOClientHelpList.htm",oArg); 
			if(retVal == null)
			{
				return;
			}	
			document.all("txtFromClientId").value=retVal.ClientId.substring(8,16);
			//document.all("txtCMName").value=retVal.FirstHolderName;
			//document.all("lstCcInfo").value = retVal.CcId;
			//lstCcInfo_onchange();
		}
		function cmdSearchToClient_Onclick()
		{
			var retVal;
			var oArg = null;
			var oArg = new Object();
			oArg.AcctType="NonCM";
			retVal = window.showModalDialog("FrameBOClientHelpList.htm",oArg); 
			if(retVal == null)
			{
				return;
			}	
			document.all("TxtToClientId").value=retVal.ClientId.substring(8,16);
			//document.all("lstCcInfo").value = retVal.CcId;
			//lstCcInfo_onchange();
		}
		
		function cmdSearchScheme_onclick()
		{
			var oArg = null;
			var retVal = window.showModalDialog("../CDSL/frameBillSchemeHelpList.htm",oArg,"dialogHeight:400px");
			if (retVal != null)
				{				
					document.all("txtScheme").value =retVal.SchemeCode;
					document.all("txtSchemeDesc").value =retVal.SchemeDesc;
				}
		}
		
		function txtFromClientId_onChange()
		{ 
			var sClient_ID = document.all("txtFromClientId").value;
			if(sClient_ID!="")
				if(sClient_ID.length < 8 )
				{
					sError="Enter 8 digit Client ID";
					alert(sError);
					document.all("txtFromClientId").value="";
					document.all("txtFromClientId").focus();
					return false;
				}
				if(sClient_ID!="")
				{
					document.all("TxtToClientId").value=sClient_ID;
				}
			
		}
		function TxtToClientId_onChange()
		{ 
			var sClient_ID = document.all("TxtToClientId").value;
			if(sClient_ID!="")
				if(sClient_ID.length < 8 )
				{
					sError="Enter 8 digit Client ID";
					alert(sError);
					document.all("TxtToClientId").value="";
					document.all("TxtToClientId").focus();
					return false;
				}
				
		}
		function showHideControl()
		{
				if(document.all("rdoBranchwiseSummaryReport").checked==true)
				{
					document.all("trClientIdRange").style.display="none";
				}
				if(document.all("rdoClientwiseSummaryReport").checked==true)
				{
					document.all("trClientIdRange").style.display="inline"; 
				}
				if(document.all("rdoClientwiseTransactionDetailedReport").checked==true)
				{
					 document.all("trClientIdRange").style.display="inline";
				}
				document.all("txtDpId1").readOnly=true;
				document.all("txtDpId2").readOnly=true;
		}
		function cmdView_onclick()
		{
			var sFromClient = document.all("txtFromClientId").value;
			var sToClient = document.all("TxtToClientId").value;
			
			if(submitMe()!=true)
			{
				return false;
			}
			else
			{
			
				if(document.all("txtFromClientId").value*1 > document.all("TxtToClientId").value*1)
				{
					alert("From Client ID is greater than To Client ID");
					return false;
				}	
				//if(Get_DP_DetailsForReport()!=true)
				//{
				//	return false;
				//}
				
				var ExpType="";
					ExpType=ExpType=document.all("ExportType").value;
				
				//if(ExpType=="EXCEL")
				//{
				//	ExpType="EXCELRECORD";
				//}
				var xml1="";
				
				//added new
				var RPTName="";
				var FromDate="NULL";
				var oDate="NULL";
				var creditDebitIndicator="";
				var ReportType="";
				var FromClient="";
				var ToClient="";
				var BranchCode="";
				var BillSchemeCode="";
				var Display ="DOWNLOAD";
							
							
				if(document.all("rdoBranchwiseSummaryReport").checked==true)
				{
					RPTName="RPT_TRN_BRANCHWISETXNVALUATION.rpt";
					ReportType="BRANCHWISESUMMARY";
				}
				if(document.all("rdoClientwiseSummaryReport").checked==true)
				{
					RPTName="RPT_TRN_CLIENTWISETXNVALUATION.rpt";
					ReportType="CLIENTWISESUMMARY";
				}
				if(document.all("rdoClientwiseTransactionDetailedReport").checked==true)
				{
					RPTName="RPT_TRN_CLIENTWISE_DETAILED_TXNVALUATION.rpt";
					ReportType="TXNWISEDETAILED";
				}
				
				if(document.all("rdoDebitTransaction").checked==true)
				{
					creditDebitIndicator="D";
				}
				if(document.all("rdoCreditTransaction").checked==true)
				{
					creditDebitIndicator="C";
				}
				if(document.all("rdoBothTransaction").checked==true)
				{
					creditDebitIndicator="B";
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
				
				if(document.all("txtFromClientId").value=="")
				{
					FromClient= "null";
				}
				else
				{
					FromClient = document.all("txtDpId1").value+""+document.all("txtFromClientId").value;
				}
				
				if(document.all("TxtToClientId").value=="")
				{
					ToClient= "null";
				}
				else
				{
					ToClient = document.all("txtDpId2").value+""+document.all("TxtToClientId").value;
				}
				
				if(document.all("txtBranchCode").value=="")
				{
					BranchCode= "null";
				}
				else
				{
					BranchCode = document.all("txtBranchCode").value;
				}
				
				if(document.all("txtScheme").value=="")
				{
					BillSchemeCode= "null";
				}
				else
				{
					BillSchemeCode = document.all("txtScheme").value;
				}
					
				Display=document.all("DisplayType").value;
			
				xml1 += "<REQUEST>";
				//xml1 += "<REPORT REPORTNAME=\"XYZ\" USER_ID = \"winsa\" EXPORTTYPE=\"";
				xml1 += "<REPORT REPORTNAME=\"XYZ\" EXPORTTYPE=\"";
				xml1 +=ExpType;
				xml1 +="\" RPTNAME=\"";
				xml1 +=RPTName;
				xml1 +="\">";
				xml1 += "<PARAMETERS>";
				xml1 += "<PARAM NAME=\"@ReportType\" VALUE=\"" + ReportType + "\" TYPE=\"STRING\" SIZE=\"20\" />";
				xml1 += "<PARAM NAME=\"@CreditDebitIndicator\" VALUE=\"" + creditDebitIndicator+ "\" TYPE=\"CHAR\" SIZE=\"1\" />";
				xml1 += "<PARAM NAME=\"@FromDate\" VALUE=\"" + FromDate+ "\" TYPE=\"DATETIMECHAR\" SIZE=\"12\" />";
				xml1 += "<PARAM NAME=\"@ToDate\" VALUE=\"" + ToDate+ "\" TYPE=\"DATETIMECHAR\" SIZE=\"12\" />";
				xml1 += "<PARAM NAME=\"@FromClient\" VALUE=\"" + FromClient+ "\" TYPE=\"INT\" SIZE=\"8\" />";
				xml1 += "<PARAM NAME=\"@ToClient\" VALUE=\"" + ToClient+ "\" TYPE=\"INT\" SIZE=\"8\" />";
				xml1 += "<PARAM NAME=\"@BranchCode\" VALUE=\"" + BranchCode+ "\" TYPE=\"CHAR\" SIZE=\"6\" />";
				xml1 += "<PARAM NAME=\"@BillSchemeCode\" VALUE=\"" + BillSchemeCode+ "\" TYPE=\"CHAR\" SIZE=\"2\" />";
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
				if(sFromClient!="" && sToClient!="")
					{
						return ValidateClientId(sFromClient,sToClient);
					}
				return true;
				
			}
		}
		function submitMe()
		{
			var Errors ="";
			var FromDate = document.all("txtFromDate").value; 
			var ToDate = document.all("txtToDate").value;
			var sFromClient = document.all("txtFromClientId").value;
			var sToClient = document.all("TxtToClientId").value;
			
		try
		{	
				if((FromDate == 'dd/mm/yyyy') || (ToDate == 'dd/mm/yyyy'))
				Errors = Errors + "\n Please Enter Transaction Date Range";

				if(!ValidateDate(FromDate))
					Errors = Errors + "\n Invalid Serach Filter From Date";
						
				if(!ValidateDate(ToDate))
					Errors = Errors + "\n Invalid Serach Filter To Date";	
					
				if(FromDate != "dd/mm/yyyy" && ToDate != "dd/mm/yyyy")
				{
						var	retValCompare = compareDates(FromDate,ToDate);
						if(!retValCompare)
						{
							Errors ="FromDate is greater than ToDate";						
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
			}
		}
		</script>
	</HEAD>
	<body language="javascript" onload="InitializeMenuArea();addhandlers(document.all);showHideControl();">
		<DIV style="Z-INDEX: 1; LEFT: 50px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 5px">
			<form id="FRM_RPT_LOG_PROCESSDETAIL" method="post" runat="server">
				<table style="WIDTH: 373px">
					<TR>
						<TD style="HEIGHT: 20px" colSpan="3"><asp:label id="lblTitle" runat="server" CssClass="pagetitle" Width="264px">Transaction Valuation Report</asp:label></TD>
					</TR>
					<TR>
						<TD style="HEIGHT: 20px" colSpan="3"><asp:label id="lblMessage" runat="server" CssClass="LabelError" Width="131px"></asp:label><INPUT id="hdnSessionUserId" style="WIDTH: 16px; HEIGHT: 20px" type="hidden" size="1" name="Hidden1"
								runat="server"></TD>
					</TR>
				</table>
				<TABLE style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; WIDTH: 712px; BORDER-BOTTOM: 1px solid; HEIGHT: 221px">
					<TR>
						<TD style="WIDTH: 154px">Report Type&nbsp;</TD>
						<TD><INPUT id="rdoBranchwiseSummaryReport" type="radio" value="rdoBranchwiseSummaryReport"
								onclick="showHideControl();" name="TransactionValuation" runat="server">&nbsp;Branch 
							wise Summary<INPUT id="rdoClientwiseSummaryReport" type="radio" value="rdoClientwiseSummaryReport"
								onclick="showHideControl();" name="TransactionValuation" runat="server" CHECKED>&nbsp;Client 
							wise Summary&nbsp;&nbsp;&nbsp;<INPUT id="rdoClientwiseTransactionDetailedReport" type="radio" value="rdoClientwiseTransactionDetailedReport"
								onclick="showHideControl();" name="TransactionValuation" runat="server">&nbsp;Client 
							wise Transaction Details</TD>
					</TR>
					<TR>
						<TD style="WIDTH: 154px; HEIGHT: 21px">Type Of Transaction</TD>
						<TD style="HEIGHT: 22px"><INPUT id="rdoDebitTransaction" type="radio" CHECKED value="rdoDebitTransaction" name="TransactionType"
								runat="server">&nbsp;Only Debit Transaction<INPUT id="rdoCreditTransaction" type="radio" value="rdoCreditTransaction" name="TransactionType"
								runat="server">&nbsp;Only Credit Transaction<INPUT id="rdoBothTransaction" type="radio" value="rdoBothTransaction" name="TransactionType"
								runat="server">&nbsp;Both Debit and Credit Transaction</TD>
					</TR>
					<TR>
						<TD style="WIDTH: 154px; HEIGHT: 2px"></TD>
						<TD style="HEIGHT: 2px"></TD>
					</TR>
					<TR>
						<TD style="WIDTH: 154px">Transaction Date Range&nbsp;</TD>
						<TD style="HEIGHT: 23px">&nbsp;<INPUT class="inputtext" id="txtFromDate" style="WIDTH: 78px; HEIGHT: 20px" type="text"
								maxLength="10" size="7" value="dd/mm/yyyy" name="Text1" runat="server"><FONT color="red">*</FONT>
							To&nbsp; <INPUT class="InputText" id="txtToDate" style="WIDTH: 78px; HEIGHT: 20px" type="text" maxLength="10"
								size="7" value="dd/mm/yyyy" name="Text2" runat="server"><FONT color="red">*</FONT></TD>
					</TR>
					<TR id="trClientIdRange">
						<TD style="WIDTH: 154px; HEIGHT: 27px">Client Id From</TD>
						<TD style="HEIGHT: 27px">&nbsp;<INPUT class="InputText" id="txtDpId1" style="WIDTH: 59px; HEIGHT: 20px" readOnly type="text"
								maxLength="8" size="4" name="txtDpId1" runat="server"><INPUT class="InputText" id="txtFromClientId" style="WIDTH: 76px; HEIGHT: 20px" type="text"
								onblur="return txtFromClientId_onChange();" maxLength="8" onchange="addZerosToLeft(this);CopyTo(this.value,'TxtToClientId');" size="7" name="Text8"
								runat="server">&nbsp; <BUTTON class="InputButton" id="cmdSearchSourceClient" style="WIDTH: 20px; HEIGHT: 20px"
								onclick="cmdSearchSourceClient_Onclick();" type="button" runat="server" value="Save">
								...</BUTTON>&nbsp;To<INPUT class="InputText" id="txtDpId2" style="WIDTH: 59px; HEIGHT: 20px" readOnly type="text"
								maxLength="8" size="4" name="txtDpId2" runat="server"><INPUT class="InputText" id="TxtToClientId" onchange="addZerosToLeft(this)" style="WIDTH: 75px; HEIGHT: 20px"
								type="text" maxLength="8" size="7" name="Text8" runat="server">&nbsp;<BUTTON class="InputButton" id="cmdSearchToClient" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchToClient_Onclick();"
								type="button" runat="server" value="Save">...</BUTTON>
						</TD>
					</TR>
					<TR>
						<TD style="WIDTH: 154px">Branch Code</TD>
						<TD>&nbsp;<INPUT class="inputText" id="txtBranchCode" style="HEIGHT: 20px" type="text" maxLength="6"
								size="6" name="txtBranchCode" runat="server">&nbsp;<INPUT class="inputbutton" id="cmdSearchBranchCode" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchBranchCode_Onclick();"
								type="button" value="..." name="cmdSearchBranchCode" runat="server">&nbsp;<INPUT class="inputText" id="txtBranchName" style="WIDTH: 264px; HEIGHT: 20px" type="text"
								maxLength="45" size="38" name="txtBranchName" runat="server" readOnly></TD>
					</TR>
					<TR>
						<TD style="WIDTH: 154px">Bill Scheme</TD>
						<TD>&nbsp;<INPUT class="inputtext" id="txtScheme" style="WIDTH: 90px; HEIGHT: 20px" type="text" maxLength="2"
								size="9" name="txtScheme" runat="server">&nbsp;<INPUT class="inputbutton" id="cmdSearchScheme" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchScheme_onclick();"
								type="button" value="..." name="cmdSearchScheme" runat="server">&nbsp;<INPUT class="inputText" id="txtSchemeDesc" style="WIDTH: 224px; HEIGHT: 20px" type="text"
								size="32" name="txtSchemeDesc" runat="server" readOnly></TD>
					</TR>
					<TR>
						<TD style="WIDTH: 154px; HEIGHT: 16px"></TD>
						<TD style="HEIGHT: 16px"></TD>
					</TR>
					<TR>
						<TD style="WIDTH: 154px; HEIGHT: 3px"></TD>
						<TD style="HEIGHT: 3px">&nbsp;<INPUT class="inputbutton" id="cmdView" style="WIDTH: 80px; HEIGHT: 20px" accessKey="v"
								onclick="return cmdView_onclick();" type="submit" value="View Report" name="cmdView" runat="server">&nbsp;<INPUT class="inputButton" id="cmdConfig" style="WIDTH: 80px; HEIGHT: 20px" accessKey="f"
								onclick="configOnclick()" type="button" value="Configure" name="cmdConfig">&nbsp;<INPUT class="inputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="C"
								onclick="cmdClearOnclick()" type="button" value="Clear" name="cmdClear"></TD>
					</TR>
					<TR>
						<TD align="right" colSpan="2">&nbsp;&nbsp;<INPUT id="RptXml" type="hidden" size="1" name="RptXml" runat="server">&nbsp;&nbsp;
							<INPUT id="hdnLeftMargin" style="WIDTH: 21px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnLeftMargin" runat="server"> <INPUT id="hdnLinesPerPage" style="WIDTH: 29px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="75" name="hdnLinesPerPage" runat="server"> <INPUT id="hdnPrintedStny" style="WIDTH: 24px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="N" name="hdnPrintedStny" runat="server"> <INPUT id="hdnCharsPerRow" style="WIDTH: 27px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="80" name="hdnCharsPerRow" runat="server"> <INPUT id="hdnTopMargin" style="WIDTH: 25px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnTopMargin" runat="server">&nbsp; <INPUT id="hdnBottomMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnBottomMargin" runat="server"> <INPUT id="hdnRightMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnRightMargin" runat="server"> <INPUT id="hdnFormFeed" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="Y" name="hdnFormFeed" runat="server"><INPUT id="DisplayType" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="VIEW" name="DisplayType" runat="server">&nbsp;&nbsp;&nbsp; <INPUT id="ExportType" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="PDF" name="ExportType" runat="server"></TD>
					</TR>
				</TABLE>
			</form>
		</DIV>
	</body>
</HTML>
