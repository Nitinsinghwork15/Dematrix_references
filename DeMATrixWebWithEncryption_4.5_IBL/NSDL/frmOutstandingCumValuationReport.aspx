<%@ Page language="c#" Codebehind="frmOutstandingCumValuationReport.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.frmOutstandingCumValuationReport" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>Outstanding Cum Valuation Report</title>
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
		<script language="javascript">
	/// Search Branch	
		function cmdSearchBranch_onclick()
		{
		var oArg = null;
		var retVal = window.showModalDialog("FrameBranchHelpList.htm",oArg);			
		if (retVal != null)
			{				
				document.all("txtBranch").value =retVal.BranchCode;
			}
		}
	/// Bill Scheme 
		function cmdSearchScheme_OnClick()
		{ 
			var retVal; 
			retVal = window.showModalDialog("FrameBillSchemeHelpList.htm"); 
			if (retVal != null)
				document.all("txtScheme").value=retVal.SchemeCode;
			return;
		}
	/// Config  Settings
		function configOnclick() 
  		{
			var oArg = new Object();	
			var oArgType= new Object();		
			if(document.all("chkTextFile").checked)
			{
			/// default values  								
				oArg.topMargin   = document.all("hdnTopMargin").value ;
				oArg.leftMargin  = document.all("hdnLeftMargin").value  ;
				oArg.colPerLine  = document.all("hdnCharsPerRow").value ;
				oArg.linesPerPage= document.all("hdnLinesPerPage").value  ;																												
				oArg.bottomMargin = document.all("hdnBottomMargin").value ;				
				oArg.RightMargin = document.all("hdnRightMargin").value ;
				oArg.formFeed = document.all("hdnFormFeed").value  ;								
				oArg.printedStationary = document.all("hdnPrintedStny").value ;						
					
			/// max value 
				oArg.charsPerRow = 90; 
				oArg.linesPerPageMax = 75;				
				oArg.topMarginMax  = 15;			
			
				
				oArg.leftMarginMax = 15;													
				oArg.bottomMarginMax = 11 ;
				oArg.RightMarginMax = 15;
				
			/// min value 
				oArg.charsPerRow = 1; 
				oArg.linesPerPageMin = 75;				
				oArg.topMarginMin  = 5;					 
			     //new 
				oArg.leftMarginMin = 5;													
				oArg.bottomMarginMin= 0 ;
				oArg.RightMarginMin = 0;							
			
				oArgType.ExportType=1//"PDF"
				var oRetValue = window.showModalDialog("../core/POP_RPT_Config.aspx",oArg,"dialogWidth:400px;dialogHeight:300px");
				SetReportConfig(oRetValue);
				document.all("DisplayType").value=oRetValue.DisplayType;	
			}
			else
			{
				var oReturnValue= window.showModalDialog("../nsdl/RPT_ExportType.aspx",oArgType,"dialogWidth:400px;dialogHeight:300px");
				SetReportConfig(oRetValue);
				//SetReportTypeConfig(oReturnValue);
				document.all("ExportType").value= oReturnValue.ExportType;
				document.all("DisplayType").value=oReturnValue.Download;
			}
		}
	
	/// Clear Search Filter
		function ClearFilter()
		{
			document.all("txtFromClientId").value="";
			document.all("txtToClientId").value="";
			document.all("txtScheme").value="";
			document.all("txtAsonDate").value="dd/mm/yyyy";
			
			document.all("txtAmountLessGreater").value="";
		    document.all("txtAmountRangeFrom").value="";
		    document.all("txtAmountRangeTO").value="";
		    document.all("txtBranch").value="";
		    document.all("txtValuationFrom").value="";
			document.all("txtValuationLessGreater").value="";
			document.all("txtValuationTo").value="";
			document.all("rdbAllAmount").checked=true;
			document.all("rdbAmountGreater").checked=false;
			document.all("rdbAmountLess").checked=false;
			document.all("rdbAmountRange").checked=false;			
			document.all("rdbValuationAll").checked=true;
			document.all("rdbValuationGreater").checked=false;
			document.all("rdbValuationLess").checked=false;
			document.all("rdbValuationRange").checked=false;
			
		}
	/// Validate Input
		function addhandlers(f)
		{
			for(var i = 0; i < f.length; i++)
			{
				var e = f[i];          
				if (e.name == "txtAsonDate") 
				{  			
					e.onkeydown = new Function("date_onkeydown();");								
				}        
 				else if (e.name == "txtFromClientId" ||	e.name == "txtToClientId" || e.name == "txtBranch" ||
 						 e.name == "txtAmountLessGreater" ||	e.name == "txtAmountRangeFrom" || 
						 e.name == "txtAmountRangeTO" || e.name == "txtValuationFrom" ||
						 e.name == "txtValuationLessGreater" ||e.name == "txtValuationTo")				
				{ 				
					e.onkeypress = new Function ("eventHandler('NUMBER')") ;
				}    
				else if (e.name == "txtScheme")
				{
					e.onkeypress = new Function ("eventHandler('SLIP')");	
				} 
			}  
			return true ;
		}
	/// Body Onload
		function body_onload()
		{
			var businessdate = window.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;
			if(document.all("txtAsonDate").value == "dd/mm/yyyy")
				document.all("txtAsonDate").value =businessdate ;		
			
			if(document.all("rdbAllAmount").checked)	
			{
				rdbAllAmount_OnClick()
			}
			else if(document.all("rdbAmountGreater").checked || document.all("rdbAmountLess").checked)	
			{
				document.all("txtAmountRangeFrom").value="";
				document.all("txtAmountRangeTO").value="";
				document.all("txtAmountLessGreater").disabled=false;
				document.all("txtAmountLessGreater").focus();
				document.all("txtAmountRangeFrom").disabled=true;
				document.all("txtAmountRangeTO").disabled=true;
			}
			else if(document.all("rdbAmountRange").checked)
			{	
				document.all("txtAmountLessGreater").value="";
				document.all("txtAmountLessGreater").disabled=true;
				document.all("txtAmountRangeFrom").disabled=false;
				document.all("txtAmountRangeFrom").focus();
				document.all("txtAmountRangeTO").disabled=false;
			}

			if(document.all("rdbValuationAll").checked)	
			{
				rdbValuationAll_OnClick()
			}
			else if(document.all("rdbValuationGreater").checked || document.all("rdbValuationLess").checked)
			{
				document.all("txtValuationFrom").value="";
				document.all("txtValuationTo").value="";
				document.all("txtValuationLessGreater").disabled=false;
				document.all("txtValuationLessGreater").focus();
				document.all("txtValuationFrom").disabled=true;
				document.all("txtValuationTo").disabled=true;
			}
			else if(document.all("rdbValuationRange").checked)	
			{
				document.all("txtValuationLessGreater").disabled=true;
				document.all("txtValuationLessGreater").value="";
				document.all("txtValuationFrom").disabled=false;
				document.all("txtValuationFrom").focus();
				document.all("txtValuationTo").disabled=false;
			}
		}
		function rdbAllAmount_OnClick()
		{
			document.all("txtAmountLessGreater").value="";
			document.all("txtAmountRangeFrom").value="";
			document.all("txtAmountRangeTO").value="";
			document.all("txtAmountLessGreater").disabled=true;
			document.all("txtAmountRangeFrom").disabled=true;
			document.all("txtAmountRangeTO").disabled=true;
		}
		function rdbValuationAll_OnClick()
		{
			document.all("txtValuationLessGreater").value="";
			document.all("txtValuationFrom").value="";
			document.all("txtValuationTo").value="";
			document.all("txtValuationLessGreater").disabled=true;
			document.all("txtValuationFrom").disabled=true;
			document.all("txtValuationTo").disabled=true;
		}
		
		function rdbAmountGreater_OnClick()
		{	
			document.all("txtAmountRangeFrom").value="";
			document.all("txtAmountRangeTO").value="";
			document.all("txtAmountLessGreater").value="";
			document.all("txtAmountLessGreater").disabled=false;
			document.all("txtAmountLessGreater").focus();
			document.all("txtAmountRangeFrom").disabled=true;
			document.all("txtAmountRangeTO").disabled=true;
			
		}
		function rdbAmountLess_OnClick()
		{
			document.all("txtAmountLessGreater").value="";
			document.all("txtAmountRangeFrom").value="";
			document.all("txtAmountRangeTO").value="";
			document.all("txtAmountLessGreater").disabled=false;
			document.all("txtAmountLessGreater").focus();
			document.all("txtAmountRangeFrom").disabled=true;
			document.all("txtAmountRangeTO").disabled=true;
		}
		function rdbAmountRange_OnClick()
		{	
			document.all("txtAmountLessGreater").value="";
			document.all("txtAmountRangeFrom").value="";
			document.all("txtAmountRangeTO").value="";
			document.all("txtAmountLessGreater").disabled=true;
			document.all("txtAmountRangeFrom").disabled=false;
			document.all("txtAmountRangeFrom").focus();
			document.all("txtAmountRangeTO").disabled=false;
		}				
		function rdbValuationGreater_OnClick()
		{	
			document.all("txtValuationLessGreater").value="";
			document.all("txtValuationFrom").value="";
			document.all("txtValuationTo").value="";
			document.all("txtValuationLessGreater").disabled=false;
			document.all("txtValuationLessGreater").focus();
			document.all("txtValuationFrom").disabled=true;
			document.all("txtValuationTo").disabled=true;
		}
		function rdbValuationLess_OnClick()
		{	
			document.all("txtValuationLessGreater").value="";
			document.all("txtValuationFrom").value="";
			document.all("txtValuationTo").value="";
			document.all("txtValuationLessGreater").disabled=false;
			document.all("txtValuationLessGreater").focus();
			document.all("txtValuationFrom").disabled=true;
			document.all("txtValuationTo").disabled=true;
		}				
		function rdbValuationRange_OnClick()
		{	
			document.all("txtValuationFrom").value="";
			document.all("txtValuationTo").value="";
			document.all("txtValuationLessGreater").value="";
			document.all("txtValuationLessGreater").disabled=true;
			document.all("txtValuationFrom").disabled=false;
			document.all("txtValuationFrom").focus();
			document.all("txtValuationTo").disabled=false;
		}
			
		/// Validate Form
		function ViewReport_OnClick()
		{
			var sError="";
	 		var AsOnDate = document.all("txtAsonDate").value;

			if(!ValidateDate(AsOnDate))
			{
				sError = sError +" Invalid As On Date";
			}						
			if(AsOnDate == "dd/mm/yyyy" )
			{
				sError = sError +"Enter Valid As On Date";
			}			
				
			if((document.all("txtFromClientId").value != "") && (document.all("txtToClientId").value != ""))
			{
				if((document.all("txtFromClientId").value.length < 8) || (document.all("txtToClientId").value.length < 8))
				{
					sError = sError + "Enter 8 digits Client ID\n";
					document.all("txtFromClientId").focus();
				 }
				else if(document.all("txtFromClientId").value > document.all("txtToClientId").value)
				 {
					sError = sError + "From client Id should be less than To client id.\n";
				}
			}	  
			if(document.all("txtBranch").value != "")
			{
				if((document.all("txtBranch").value.length < 6) )
				{									
					sError = sError + "Please Enter 6 digits Branch Code.\n";
				}
			}
			if(document.all("rdbAmountGreater").checked==true ||document.all("rdbAmountLess").checked==true)
			{
				if(document.all("txtAmountLessGreater").value.length==0)
				{
					sError = sError + "Please Enter Amount.\n";					
				}
			}
			if(document.all("rdbValuationGreater").checked==true ||document.all("rdbValuationLess").checked==true)
			{
				if(document.all("txtValuationLessGreater").value.length==0)
				{
					sError = sError + "Please Enter Valuation.\n";					
				}
			}					
			if(document.all("rdbAmountRange").checked==true)
			{
				if(document.all("txtAmountRangeFrom").value.length==0 || document.all("txtAmountRangeTO").value.length==0)
				{
					sError = sError + "Please Enter Range of Amount.\n";					
				}
			}
			
			if(document.all("rdbValuationRange").checked==true)
			{
				if(document.all("txtValuationFrom").value.length==0 || document.all("txtValuationTo").value.length==0)
				{
					sError = sError + "Please Enter Range of Valuation.\n";					
				}
			}
					
			if(sError !="")
			{
				alert(sError);
				return false;
			}
			//else
			//{						
			//	return true;	
			//}
			var ExpType="";
			ExpType=document.all("ExportType").value;
			var xml1="";
			var FClientDesc="";
			var TClientDesc="";
			var FClientId="";
			var TClientId="";
			var TDate="";
			var CrDr="";
			var PrintZeroBal="";
			var Printed="";
			var DateDesc="";
			var BranchCode="";
			var Scheme="";
			var BeneStatus="";
			var sChkInd="";
			var sChkCorp="";
			var sChkCM="";
			var OSAmtCriteria="";
			var OSAmtLessGreater="";
			var FromOSAmt="";
			var ToOSAmt="";
			var ValCriteria="";
			var ValLessGreater="";
			var FromVal="";
			var ToVal="";
			
			Display=document.all("DisplayType").value;
			
			if(document.all("txtFromClientId").value!="")
			{
				FClientId= document.all("txtFromClientId").value;
			}
			else
			{
				FClientId="NULL";
				//AcctIdDesc ="ALL";
			}
			
			if(document.all("txtToClientId").value!="")
			{
				TClientId= document.all("txtToClientId").value;
				//FClientDesc=document.all("txtFromClientId").value;
			}
			else
			{
				TClientId="NULL";
				//FClientDesc="ALL";
			}
			if(document.all("txtAsonDate").value!="dd/mm/yyyy")
			{
				TDate= document.all("txtAsonDate").value;
				//TClientDesc=document.all("txtToClientId").value;
			}
			else
			{
				TDate="NULL";
				//TClientDesc="ALL";
			}
			if(document.all("chkZeroBalance").checked == true)
			{
				PrintZeroBal ="Y";
				//PANDesc="ALL";
			}
			else
			{
				PrintZeroBal ="NULL";
				//PANDesc =document.all("txtPAN").value;
			}
			
			if(document.all("chkUnprintedBalance").checked == true)
			{
				Printed="Y";
				//DateFromDesc="ALL";
			}
			else
			{
				Printed="NULL";
				//DateFromDesc=document.all("txtFromDate").value;
			}
			if(document.all("txtBranch").value =="")
			{
				BranchCode="ALL";
				//DateToDesc="ALL";
			}
			else
			{
				BranchCode=document.all("txtBranch").value;
				//DateToDesc =document.all("txtToDate").value;
			}
			
			if(document.all("txtScheme").value=="")
			{
				Scheme="NULL";
				//IPVTypeDesc="ALL";
			}
			else
			{
				Scheme=document.all("txtScheme").value;
				//IPVTypeDesc=document.all("lstIPVType").options[document.all("lstIPVType").selectedIndex].text;
				
			}
			
			if(document.all("lstBeneficiaryStatus").value=="0")
			{
				BeneStatus="NULL";
			}
			else
			{
				BeneStatus=document.all("lstBeneficiaryStatus").value
			}
			if(document.all("chkLstAcctType_0").checked)
			{
				sChkInd="1";
			}
			else
			{
				sChkInd="0";
			}
			if(document.all("chkLstAcctType_1").checked)
			{
				sChkCorp="1";
			}
			else
			{
				sChkCorp="0";
			}
			if(document.all("chkLstAcctType_2").checked)
			{
				sChkCM="1";
			}
			else
			{
				sChkCM="0";
			}
			if(document.all("OptBothBalance").checked)
			{
				CrDr="A";
			}
			if(document.all("OptWithCreditBalance").checked)
			{
				CrDr="C";
			}
			if(document.all("OptWithDebitBalance").checked)
			{
				CrDr="D";
			}
			if(document.all("rdbAllAmount").checked)
			{
				OSAmtCriteria="ALL";
				OSAmtLessGreater="NULL";
				FromOSAmt="NULL";
				ToOSAmt="NULL";
			}
			if(document.all("rdbAmountGreater").checked)
			{
				OSAmtCriteria="G";
				OSAmtLessGreater=document.all("txtAmountLessGreater").value;
				FromOSAmt="NULL";
				ToOSAmt="NULL";
			}
			if(document.all("rdbAmountLess").checked)
			{
				OSAmtCriteria="L";
				OSAmtLessGreater=document.all("txtAmountLessGreater").value;
				FromOSAmt="NULL";
				ToOSAmt="NULL";
			}
			if(document.all("rdbAmountRange").checked)
			{
				OSAmtCriteria="R";
				OSAmtLessGreater="NULL";
				FromOSAmt= document.all("txtAmountRangeFrom").value;
				ToOSAmt= document.all("txtAmountRangeTO").value;
			}
			
			if(document.all("rdbValuationAll").checked)
			{
				ValCriteria="ALL";
				ValLessGreater="NULL";
				FromVal="NULL";
				ToVal="NULL";
			}
			if(document.all("rdbValuationGreater").checked)
			{
				ValCriteria="G";
				ValLessGreater=document.all("txtValuationLessGreater").value;
				FromVal="NULL";
				ToVal="NULL";
			}
			if(document.all("rdbValuationLess").checked)
			{
				ValCriteria="L";
				ValLessGreater=document.all("txtValuationLessGreater").value;
				FromVal="NULL";
				ToVal="NULL";
			}
			if(document.all("rdbValuationRange").checked)
			{
				ValCriteria="R";
				ValLessGreater="NULL";
				FromVal= document.all("txtValuationFrom").value;
				ToVal= document.all("txtValuationTo").value;
			}
			
			
			xml1 += "<REQUEST>";
			xml1 += "<REPORT REPORTNAME=\"XYZ\" EXPORTTYPE=\"";
			if(ExpType=="EXCEL")
			{
				ExpType="EXCELRECORD";
			}
			xml1 +=ExpType;
			if(ExpType=="EXCELRECORD")
			{
				xml1 +="\" RPTNAME=\"RPT_OutstandingCumValuationExcel.rpt\">";
			}
			else
			{
				xml1 +="\" RPTNAME=\"RPT_OutstandingCumValuation.rpt\">";
			}
			
			xml1 += "<PARAMETERS>";
			xml1 += "<PARAM NAME=\"@FromClient\" VALUE=\"" + FClientId + "\" TYPE=\"INT\" SIZE=\"4\" />";
		    xml1 += "<PARAM NAME=\"@ToClient\" VALUE=\"" + TClientId + "\" TYPE=\"INT\" SIZE=\"4\" />";
		    xml1 += "<PARAM NAME=\"@Tdate\" VALUE=\"" + TDate + "\" TYPE=\"DATETIME\" SIZE=\"10\" />";
			xml1 += "<PARAM NAME=\"@CrDr\" VALUE=\"" + CrDr + "\" TYPE=\"STRING\" SIZE=\"1\" />";
		    xml1 += "<PARAM NAME=\"@PrintZeroBal\" VALUE=\"" + PrintZeroBal + "\" TYPE=\"STRING\" SIZE=\"1\" />";
		    xml1 += "<PARAM NAME=\"@Printed\" VALUE=\"" + Printed + "\" TYPE=\"STRING\" SIZE=\"1\" />";
			xml1 += "<PARAM NAME=\"@Branch_Code\" VALUE=\"" + BranchCode + "\" TYPE=\"STRING\" SIZE=\"6\" />";
			xml1 += "<PARAM NAME=\"@BillScheme\" VALUE=\"" + Scheme + "\" TYPE=\"STRING\" SIZE=\"2\" />";
			xml1 += "<PARAM NAME=\"@BenefStatus\" VALUE=\"" + BeneStatus + "\" TYPE=\"INT\" SIZE=\"4\" />";
			xml1 += "<PARAM NAME=\"@ind\" VALUE=\"" + sChkInd + "\" TYPE=\"INT\" SIZE=\"4\" />";
			xml1 += "<PARAM NAME=\"@corp\" VALUE=\"" + sChkCorp + "\" TYPE=\"INT\" SIZE=\"4\" />";
			xml1 += "<PARAM NAME=\"@cm\" VALUE=\"" + sChkCM + "\" TYPE=\"INT\" SIZE=\"4\" />";
			xml1 += "<PARAM NAME=\"@OSAMOUNT_CRITERIA\" VALUE=\"" + OSAmtCriteria + "\" TYPE=\"STRING\" SIZE=\"3\" />";
			xml1 += "<PARAM NAME=\"@OSAMOUNT_LESSGREATER\" VALUE=\"" + OSAmtLessGreater + "\" TYPE=\"INT\" SIZE=\"4\" />";
			xml1 += "<PARAM NAME=\"@FROM_OSAMOUNT\" VALUE=\"" + FromOSAmt + "\" TYPE=\"INT\" SIZE=\"4\" />";
			xml1 += "<PARAM NAME=\"@TO_OSAMOUNT\" VALUE=\"" + ToOSAmt + "\" TYPE=\"INT\" SIZE=\"4\" />";
			xml1 += "<PARAM NAME=\"@Valuation_CRITERIA\" VALUE=\"" + ValCriteria + "\" TYPE=\"STRING\" SIZE=\"4\" />";
			xml1 += "<PARAM NAME=\"@Valuation_LESSGREATER\" VALUE=\"" + ValLessGreater + "\" TYPE=\"INT\" SIZE=\"4\" />";
			xml1 += "<PARAM NAME=\"@FROM_Valuation\" VALUE=\"" + FromVal + "\" TYPE=\"INT\" SIZE=\"4\" />";
			xml1 += "<PARAM NAME=\"@TO_Valuation\" VALUE=\"" + ToVal + "\" TYPE=\"INT\" SIZE=\"4\" />";
			 
			
			
			
			xml1 += "</PARAMETERS>";
			xml1 += "<FORMULAFIELDS>";
			
		
			/*xml1 += "<FRMFLD NAME=\"a0\" VALUE=\""+address0+"\" />";
			xml1 += "<FRMFLD NAME=\"a1\" VALUE=\""+address1+"\" />";
			xml1 += "<FRMFLD NAME=\"a2\" VALUE=\""+address2+"\" />";
			xml1 += "<FRMFLD NAME=\"a3\" VALUE=\""+address3+"\" />";
			xml1 += "<FRMFLD NAME=\"sFClientId\" VALUE=\""+FClientDesc+"\" />";
			xml1 += "<FRMFLD NAME=\"sTClientId\" VALUE=\""+TClientDesc+"\" />";
			xml1 += "<FRMFLD NAME=\"sDateFrom\" VALUE=\""+DateFromDesc+"\" />";
			xml1 += "<FRMFLD NAME=\"sToDate\" VALUE=\""+DateToDesc+"\" />";
			xml1 += "<FRMFLD NAME=\"sIPVType\" VALUE=\""+IPVTypeDesc+"\" />";
			xml1 += "<FRMFLD NAME=\"sPAN\" VALUE=\""+PANDesc+"\" />"; 
			xml1 += "<FRMFLD NAME=\"sAcctId\" VALUE=\""+AcctIdDesc+"\" />"; */
			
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
	<body language="javascript" onload="InitializeMenuArea();addhandlers(document.all);body_onload();">
		<DIV style="LEFT: 50px; VISIBILITY: visible; WIDTH: 85%; POSITION: absolute; TOP: 5px; HEIGHT: 125px">
			<form id="frmOutstandingCumValuationReport" method="post" runat="server">
				<TABLE id="Table1" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; WIDTH: 80%; BORDER-BOTTOM: 1px solid; HEIGHT: 152px"
					cellSpacing="0" cellPadding="1" border="0">
					<TR>
						<TD style="HEIGHT: 22px" colSpan="2"><asp:label id="lblTitle" runat="server" CssClass="pagetitle" Width="216px" BackColor="Transparent"> Outstanding Cum Valuation</asp:label><asp:label id="lblMessage" runat="server" CssClass="LabelError" Width="424px"></asp:label></TD>
					</TR>
					<TR>
						<TD></TD>
						<TD>
							<P><INPUT id="chkUnprintedBalance" disabled tabIndex="1" type="checkbox" CHECKED name="chkUnprintedBalance"
									runat="server" Width="68px">&nbsp;Print Unprinted Balance&nbsp;&nbsp;<INPUT id="chkZeroBalance" tabIndex="2" type="checkbox" name="chkZeroBalance" runat="server"
									Width="68px">Print Client Wise Zero Balance</P>
						</TD>
					</TR>
					<TR>
						<TD>Balances</TD>
						<TD><INPUT id="OptBothBalance" tabIndex="3" type="radio" value="Radio1" name="BothBalance"
								runat="server"> &nbsp;Both (Db/Cr) Balance&nbsp;&nbsp;&nbsp; <INPUT id="OptWithDebitBalance" tabIndex="4" type="radio" CHECKED value="OptWithDebitBalance"
								name="BothBalance" runat="server">&nbsp;With Debit Balance &nbsp; <INPUT id="OptWithCreditBalance" tabIndex="5" type="radio" value="OptWithCreditBalance"
								name="BothBalance" runat="server">&nbsp;With Credit Balance
						</TD>
					</TR>
					<TR>
						<TD>As on Date</TD>
						<TD><INPUT class="InputText" id="txtAsonDate" style="HEIGHT: 20px" tabIndex="6" type="text"
								maxLength="10" size="12" value="dd/mm/yyyy" name="txtAsonDate" runat="server"><FONT color="red">*</FONT></TD>
					</TR>
					<TR>
						<TD>Branch</TD>
						<TD><INPUT class="inputText" id="txtBranch" style="WIDTH: 86px; HEIGHT: 20px" tabIndex="7"
								type="text" maxLength="6" size="9" name="txtBranch" runat="server">&nbsp;<INPUT class="inputbutton" id="cmdSearchBranchCode" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchBranch_onclick();"
								tabIndex="8" type="button" value="..." name="cmdSearchBranchCode">&nbsp;</TD>
					</TR>
					<TR>
						<TD>Client id From</TD>
						<TD><INPUT class="inputText" id="txtFromClientId" style="WIDTH: 87px; HEIGHT: 20px" tabIndex="9"
								type="text" maxLength="8" onchange="CopyTo(this.value,'txtToClientId')" size="9" name="txtFromClientId"
								runat="server">&nbsp;To&nbsp; <INPUT class="inputText" id="txtToClientId" style="WIDTH: 85px; HEIGHT: 20px" tabIndex="10"
								type="text" maxLength="8" size="8" name="txtToClientId" runat="server"></TD>
					</TR>
					<TR>
						<TD>Bill Scheme</TD>
						<TD><INPUT class="InputText" id="txtScheme" style="WIDTH: 88px; HEIGHT: 20px" tabIndex="11"
								type="text" maxLength="2" size="9" name="txtScheme" runat="server">&nbsp;<INPUT class="InputButton" id="cmdSearchScheme" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchScheme_OnClick();"
								tabIndex="12" type="button" value="..." name="cmdSearchScheme" runat="server">
						</TD>
					<TR>
					<TR>
						<TD style="HEIGHT: 15px">Beneficiary Status</TD>
						<TD style="HEIGHT: 15px">
							<P><asp:dropdownlist id="lstBeneficiaryStatus" tabIndex="13" runat="server" Width="131px"></asp:dropdownlist>&nbsp;&nbsp;&nbsp;&nbsp;</P>
						</TD>
					<TR>
						<TD>Beneficiary Category</TD>
						<TD><asp:checkboxlist id="chkLstAcctType" tabIndex="14" runat="server" Width="424px" RepeatColumns="3"
								RepeatDirection="Horizontal"></asp:checkboxlist></TD>
					</TR>
					<TR>
						<TD></TD>
						<TD>
							<FIELDSET style="WIDTH: 40%; HEIGHT: 176px" tabIndex="15"><LEGEND title="Outstanding">Outstanding</LEGEND>
								<TABLE id="Table6" style="WIDTH: 100%; HEIGHT: 176px" tabIndex="15" cellSpacing="0" cellPadding="0"
									width="184" border="0">
									<TR>
										<TD><INPUT id="rdbAllAmount" onclick="rdbAllAmount_OnClick()" tabIndex="16" type="radio" CHECKED
												value="rdbAllAmount" name="Amount" runat="server">&nbsp;All</TD>
									</TR>
									<TR>
										<TD><INPUT id="rdbAmountGreater" onclick="rdbAmountGreater_OnClick()" tabIndex="17" type="radio"
												value="rdbAmountGreater" name="Amount" runat="server">&nbsp;Greater than 
											and equal&nbsp;to</TD>
									</TR>
									<TR>
										<TD><INPUT id="rdbAmountLess" onclick="rdbAmountLess_OnClick()" tabIndex="18" type="radio"
												value="rdbAmountLess" name="Amount" runat="server">&nbsp;Less than and 
											equal to</TD>
									</TR>
									<TR>
										<TD>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<INPUT class="InputText" id="txtAmountLessGreater" style="WIDTH: 112px; HEIGHT: 20px" tabIndex="19"
												type="text" maxLength="8" size="13" name="txtAmountLessGreater" runat="server" Height="20px" WIDTH="271px"></TD>
									</TR>
									<TR>
										<TD><INPUT id="rdbAmountRange" onclick="rdbAmountRange_OnClick()" tabIndex="20" type="radio"
												value="rdbAmountRange" name="Amount" runat="server">&nbsp;Within Range</TD>
									</TR>
									<TR>
										<TD>From <INPUT class="InputText" id="txtAmountRangeFrom" style="WIDTH: 112px; HEIGHT: 20px" tabIndex="21"
												type="text" maxLength="8" size="13" name="txtAmountRangeFrom" runat="server" Height="20px"
												WIDTH="271px"></TD>
									</TR>
									<TR>
										<TD>To&nbsp;&nbsp;&nbsp;&nbsp; <INPUT class="InputText" id="txtAmountRangeTO" style="WIDTH: 112px; HEIGHT: 20px" tabIndex="22"
												type="text" maxLength="8" size="13" name="txtAmountRangeTO" runat="server" Height="20px" WIDTH="271px"></TD>
									</TR>
								</TABLE>
							</FIELDSET>
							<FIELDSET style="WIDTH: 40%; HEIGHT: 176px" tabIndex="23"><LEGEND>Valuation</LEGEND>
								<TABLE id="Table7" style="WIDTH: 100%; HEIGHT: 176px" cellSpacing="0" cellPadding="0" width="184"
									border="0">
									<TR>
										<TD><INPUT id="rdbValuationAll" onclick="rdbValuationAll_OnClick()" tabIndex="24" type="radio"
												CHECKED value="rdbValuationAll" name="Valuation" runat="server">&nbsp;All</TD>
									</TR>
									<TR>
										<TD style="HEIGHT: 22px"><INPUT id="rdbValuationGreater" onclick="rdbValuationGreater_OnClick()" tabIndex="25" type="radio"
												value="rdbValuationGreater" name="Valuation" runat="server">&nbsp;Greater 
											than and equal to&nbsp;</TD>
									</TR>
									<TR>
										<TD><INPUT id="rdbValuationLess" onclick="rdbValuationLess_OnClick()" tabIndex="26" type="radio"
												value="rdbValuationLess" name="Valuation" runat="server">&nbsp;Less than 
											and equal to</TD>
									</TR>
									<TR>
										<TD>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<INPUT class="InputText" id="txtValuationLessGreater" style="WIDTH: 112px; HEIGHT: 20px"
												tabIndex="27" type="text" maxLength="8" size="13" name="txtBankAcct" runat="server" Height="20px" WIDTH="271px"></TD>
									</TR>
									<TR>
										<TD><INPUT id="rdbValuationRange" onclick="rdbValuationRange_OnClick()" tabIndex="28" type="radio"
												value="rdbValuationRange" name="Valuation" runat="server">&nbsp;Within 
											Range</TD>
									</TR>
									<TR>
										<TD style="HEIGHT: 24px">From&nbsp; <INPUT class="InputText" id="txtValuationFrom" style="WIDTH: 112px; HEIGHT: 20px" tabIndex="29"
												type="text" maxLength="8" size="13" name="txtValuationFrom" runat="server" Height="20px" WIDTH="271px"></TD>
									</TR>
									<TR>
										<TD>To&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; <INPUT class="InputText" id="txtValuationTo" style="WIDTH: 112px; HEIGHT: 20px" tabIndex="30"
												type="text" maxLength="8" size="13" name="txtValuationTo" runat="server" Height="20px" WIDTH="271px"></TD>
									</TR>
								</TABLE>
							</FIELDSET>
						</TD>
					</TR>
					<TR>
						<TD align="right" colSpan="2"><INPUT id="RptXml" style="WIDTH: 32px; HEIGHT: 19px" type="hidden" size="1" name="RptXml"
								runat="server"> <INPUT id="ExportType" style="WIDTH: 19px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="PDF" name="ExportType" runat="server"><INPUT id="hdnLeftMargin" style="WIDTH: 14px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnLeftMargin" runat="server"> <INPUT id="hdnLinesPerPage" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="75" name="hdnLinesPerPage" runat="server"> <INPUT id="hdnPrintedStny" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="N" name="hdnPrintedStny" runat="server"> <INPUT id="hdnCharsPerRow" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="90" name="hdnCharsPerRow" runat="server"> <INPUT id="hdnTopMargin" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="2" name="hdnTopMargin" runat="server"> <INPUT id="hdnBottomMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnBottomMargin" runat="server"> <INPUT id="hdnRightMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnRightMargin" runat="server"> <INPUT id="hdnFormFeed" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="Y" name="hdnFormFeed" runat="server"> <INPUT id="DisplayType" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="Y" name="DisplayType" runat="server">
							<asp:checkbox id="chkTextFile" runat="server" Width="68px" Enabled="False" Text="Text File"></asp:checkbox>&nbsp;
							<INPUT class="inputButton" id="cmdViewReport" style="WIDTH: 80px; HEIGHT: 20px" accessKey="V"
								onclick="return ViewReport_OnClick();" type="submit" value="View Report" name="cmdViewReport"
								runat="server">&nbsp;<INPUT class="inputButton" id="cmdConfig" style="WIDTH: 80px; HEIGHT: 20px" accessKey="F"
								onclick="configOnclick()" type="button" value="Configure" name="cmdConfig"> <INPUT class="inputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="C"
								onclick="ClearFilter()" type="button" value="Clear" name="cmdClear"></TD>
					</TR>
				</TABLE>
			</form>
		</DIV>
	</body>
</HTML>
