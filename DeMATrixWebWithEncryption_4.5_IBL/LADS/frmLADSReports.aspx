<%@ Page language="c#" Codebehind="frmLADSReports.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.LADS.frmLADSReports" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>Map DP Clients with LADS Account</title>
		<meta content="Microsoft Visual Studio .NET 7.1" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/tabsheet.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/IndividualAccnt.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<SCRIPT language="Javascript">
		
		var address0="";
		var address1="";
		var address2="";
		var address3="";
		var address4="";
		var address5="";
		var MISFlag="";
		function cmdSearchBranch_onclick()
		{
			var oArg = null;
			var retVal = window.showModalDialog("../NSDL/FrameBranchHelpList.htm",oArg);			
			if (retVal != null)
			{				
				document.all("txtStatisticBranchCode").value =retVal.BranchCode;
			}
		}
		function cmdClear_onclick()
		{
			document.all("lstOutStandingDrPower").selectedIndex=0;
			document.all("txtBranchCode").value ="";
			document.all("txtFromClient").value ="";
			document.all("txtToClient").value ="";
			document.all("lstStatus").selectedIndex=0;
			document.all("lstAcctCategory").selectedIndex=0;
			document.all("txtOutstanding").value ="";
			

			document.all("txtFromLADSACCTID").value ="";
			document.all("txtToLADSACCTID").value ="";
			document.all("txtHolderName").value ="";
			document.all("txtISIN").value ="";
			document.all("txtFromReqID").value ="";
			document.all("txtToReqID").value ="";
			document.all("txtFromLoanDate").value ="";
			document.all("txtLVBranch").value ="";
			document.all("lstSort").selectedIndex=0;

			document.all("txtADFromLACCTID").value ="";
			document.all("txtADToLACCTID").value ="";
			document.all("txtADFromOdBankAcno").value ="";
			document.all("txtADToOdBankAcno").value ="";
			document.all("txtADFromClientID").value ="";
			document.all("txtADToClientID").value ="";
			document.all("txtADFromLoanDate").value ="";
			document.all("txtADToLoanDate").value ="";

			document.all("txtMISBranch").value ="";
			document.all("lstMISReportType").selectedIndex=0;
			document.all("txtMISValDate").value ="";

			document.all("lstScripReportType").selectedIndex=0;
			document.all("lstScripCategory").selectedIndex=0;
			document.all("txtScripIsin").value ="";
			document.all("txtScripName").value ="";
			document.all("txtFromMargin").value ="";
			document.all("txtToMargin").value ="";

			document.all("lstStatisticReportType").selectedIndex=0;
			document.all("txtStatisticBranchCode").value ="";
			document.all("txtStatisticsFromDate").value ="";
			document.all("txtStatisticsToDate").value ="";

			document.all("txtScripWISIN").value ="";
			document.all("txtScripWBranchName").value ="";
			document.all("txtScripWFromAcctID").value ="";
			document.all("txtScripWToAcctID").value ="";
		}
		
		function configOnclick()
		{
			var oArg = new Object();
			var oArgType= new Object();	
			oArgType.ExportType=document.all("ExportType").value;
			var oReturnValue= window.showModalDialog("../nsdl/RPT_ExportType.aspx",oArgType,"dialogWidth:400px;dialogHeight:300px");
			document.all("ExportType").value= oReturnValue.ExportType;
			document.all("DisplayType").value= oReturnValue.Download;
		}
		
		function cmdSearchBranchLadsOutstanding_onclick()
		{
			var oArg = null;
			var retVal = window.showModalDialog("../NSDL/FrameBranchHelpList.htm",oArg);			
			if (retVal != null)
			{				
				document.all("txtBranchCode").value =retVal.BranchCode;
			}
		}
		function cmdLVSerachBranch_onclick()
		{
			var oArg = null;
			var retVal = window.showModalDialog("../NSDL/FrameBranchHelpList.htm",oArg);			
			if (retVal != null)
			{				
				document.all("txtLVBranch").value =retVal.BranchCode;
			}
		}
		
		function cmdSearchBranchMIS_onclick()
		{
			var oArg = null;
			var retVal = window.showModalDialog("../NSDL/FrameBranchHelpList.htm",oArg);			
			if (retVal != null)
			{				
				document.all("txtMISBranch").value =retVal.BranchCode;
			}
		}
		function cmdSearchBranchScrip_onclick()
		{
			var oArg = null;
			var retVal = window.showModalDialog("../NSDL/FrameBranchHelpList.htm",oArg);			
			if (retVal != null)
			{				
				document.all("txtScripWBranchName").value =retVal.BranchCode;
			}
		}
		function On_BodyLoad()
		{
			var lstRptName="";
			//lstRptName=document.all("lstReportName").value;
			lstRptName=document.all("hdnReportName").value;
			//alert(lstRptName);
			if (lstRptName=="OutStanding")
			{
				document.all("pnlOutStanding").style.display="inline";
				document.all("pnlLoanValuation").style.display="none";
				document.all("pnlLADSAccountDetails").style.display="none";
				document.all("pnlScripReport").style.display="none";
				document.all("pnlStatisticReport").style.display="none";
				document.all("pnlScripWeightage").style.display="none";
				document.all("pnlMISReport").style.display="none";
				document.all("lblTitle").innerText="OutStanding Report";
				
			}
			else if (lstRptName=="LoanValuation")
			{
				document.all("pnlLoanValuation").style.display="inline";
				document.all("pnlOutStanding").style.display="none";
				document.all("pnlLADSAccountDetails").style.display="none";
				document.all("pnlScripReport").style.display="none";
				document.all("pnlStatisticReport").style.display="none";
				document.all("pnlScripWeightage").style.display="none";
				document.all("pnlMISReport").style.display="none";
				document.all("lblTitle").innerText="Loan Valuation Report";
			}
			else if (lstRptName=="AccountDetails")
			{
				document.all("pnlLADSAccountDetails").style.display="inline";
				document.all("pnlLoanValuation").style.display="none";
				document.all("pnlOutStanding").style.display="none";
				document.all("pnlScripReport").style.display="none";
				document.all("pnlStatisticReport").style.display="none";
				document.all("pnlScripWeightage").style.display="none";
				document.all("pnlMISReport").style.display="none";
				document.all("lblTitle").innerText="LADS Account Details Report";
			}
			else if (lstRptName=="MIS")
			{
				document.all("pnlLADSAccountDetails").style.display="none";
				document.all("pnlLoanValuation").style.display="none";
				document.all("pnlOutStanding").style.display="none";
				document.all("pnlScripReport").style.display="none";
				document.all("pnlStatisticReport").style.display="none";
				document.all("pnlScripWeightage").style.display="none";
				document.all("pnlMISReport").style.display="inline";
				document.all("lblTitle").innerText="MIS Report";
				MISFlag="MIS";
			}
			else if (lstRptName=="SCRIP")
			{
				document.all("pnlLADSAccountDetails").style.display="none";
				document.all("pnlLoanValuation").style.display="none";
				document.all("pnlOutStanding").style.display="none";
				document.all("pnlMISReport").style.display="none";
				document.all("pnlStatisticReport").style.display="none";
				document.all("pnlScripReport").style.display="inline";
				document.all("pnlScripWeightage").style.display="none";
				document.all("lblTitle").innerText="Scrip Master Report";
			}
			else if (lstRptName=="STATISTICS")
			{
				document.all("pnlLADSAccountDetails").style.display="none";
				document.all("pnlLoanValuation").style.display="none";
				document.all("pnlOutStanding").style.display="none";
				document.all("pnlMISReport").style.display="none";
				document.all("pnlScripReport").style.display="none";
				document.all("pnlStatisticReport").style.display="inline";
				document.all("pnlScripWeightage").style.display="none";
				document.all("lblTitle").innerText="Account Statistics Report";
			}
			else if (lstRptName=="SCRIPWTGE" || lstRptName=="SCRIPEXPSR")
			{
				document.all("pnlLADSAccountDetails").style.display="none";
				document.all("pnlLoanValuation").style.display="none";
				document.all("pnlOutStanding").style.display="none";
				document.all("pnlMISReport").style.display="none";
				document.all("pnlScripReport").style.display="none";
				document.all("pnlStatisticReport").style.display="none";
				document.all("pnlScripWeightage").style.display="inline";
				if (lstRptName=="SCRIPWTGE")
				{
					document.all("lblTitle").innerText="Scrip Weightage Report";
				}else if (lstRptName=="SCRIPEXPSR")
				{
					document.all("lblTitle").innerText="Scrip Exposure Report";
				}
			}
			getAcctDetails();
		}
		function getAcctDetails()
		{
			BranchCode = window.parent.frames("Header").document.all('lblBranch').innerText
			var BranchCodeLen = BranchCode.length;
			BranchCode = BranchCode.substring(BranchCodeLen-3, BranchCodeLen );
			addhandlers(document.all);
			document.all("txtSeqFrom").value="L801"+BranchCode;
			//document.all("txtSeqFrom").readOnly=true;
			document.all("txtSeqTo").value="L801"+BranchCode;
			//document.all("txtSeqTo").readOnly=true;
			document.all("txtLVSeqFrom").value="L801"+BranchCode;
			//document.all("txtLVSeqFrom").readOnly=true;
			document.all("txtLVSeqTo").value="L801"+BranchCode;
			//document.all("txtLVSeqTo").readOnly=true;
			document.all("txtADSeqFrom").value="L801"+BranchCode;
			//document.all("txtADSeqFrom").readOnly=true;
			document.all("txtADSeqTo").value="L801"+BranchCode;
			//document.all("txtADSeqTo").readOnly=true;
			document.all("txtScripWSeqFrom").value="L801"+BranchCode;
			//document.all("txtScripWSeqFrom").readOnly=true;
			document.all("txtScripWSeqTo").value="L801"+BranchCode;
			//document.all("txtScripWSeqTo").readOnly=true;
		}
		function cmdView_onclick()
		{
			
			/*if(document.all("hdnReportName").value=="MIS")
			{
				if(document.all("lstMISMargin").value=="NULL" &&  document.all("lstMISReportType").value=="NULL")
				{
					alert("please select atleast one option from Margin or Report Type")
					return false;
				}
				if(document.all("lstMISMargin").value!="NULL" &&  document.all("lstMISReportType").value!="NULL")
				{
					alert("please select atleast one option from Margin or Report Type")
					return false;
				}
			}*/
			
			//alert("2");
			
			
			Get_DP_Details();
			
			//return false;
			var lstRptName="";
			//lstRptName=document.all("lstReportName").value;
			lstRptName=document.all("hdnReportName").value;
			//alert(lstRptName);
			var ExpType="";
			ExpType=document.all("ExportType").value;
			//alert(ExpType);
			var xml1="";
			if (lstRptName=="OutStanding")
			{
				var Flag="";
				var FromClID="";
				var ToClID="";
				var BrCode="";
				var sts="";
				var AcctCat="";
				var OutStanding="";
				var BrwiseSummary="";
				
				
				
				if(document.all("lstOutStandingDrPower").value=="")
				{
					Flag= "null";
				}
				else
				{
					Flag= document.all("lstOutStandingDrPower").value;
				}
				if(document.all("txtFromClient").value=="")
				{
					FromClID= "null";
				}
				else
				{
					FromClID = document.all("txtSeqFrom").value + document.all("txtFromClient").value;
				}
				if(document.all("txtToClient").value=="")
				{
					ToClID= "null";
				}
				else
				{
					ToClID= document.all("txtSeqTo").value + document.all("txtToClient").value;
				}
				if(document.all("txtBranchCode").value=="")
				{
					BrCode= "null";
				}
				else
				{
					BrCode= document.all("txtBranchCode").value;
				}
				if(document.all("lstStatus").value=="ALL")
				{
					sts= "null";
				}
				else
				{
					sts = document.all("lstStatus").value;
				}
				if(document.all("lstAcctCategory").value=="")
				{
					AcctCat= "null";
				}
				else
				{
					AcctCat = document.all("lstAcctCategory").value;
				}
				if(document.all("txtOutstanding").value=="")
				{
					OutStanding= "null";
				}
				else
				{
					OutStanding = document.all("txtOutstanding").value;
				}
				if(document.all("chkBrwiseSummary").checked==false)
				{
					BrwiseSummary= "N";
				}
				else
				{
					BrwiseSummary = "Y";
				}
				
				xml1 += "<REQUEST>";
				xml1 += "<REPORT REPORTNAME=\"XYZ\" EXPORTTYPE=\"";
				xml1 +=ExpType;
				xml1 +="\" RPTNAME=\"Outstanding_report.rpt\">";
				xml1 += "<PARAMETERS>";
				xml1 += "<PARAM NAME=\"@Flag\" VALUE=\""+ Flag + "\" TYPE=\"STRING\" SIZE=\"1\" />";
				xml1 += "<PARAM NAME=\"@FromClID\" VALUE=\""+ FromClID +"\" TYPE=\"STRING\" SIZE=\"14\" />";
				xml1 += "<PARAM NAME=\"@ToClID\" VALUE=\""+ToClID+"\" TYPE=\"STRING\" SIZE=\"14\" />";
				xml1 += "<PARAM NAME=\"@BrCode\" VALUE=\""+BrCode+"\" TYPE=\"STRING\" SIZE=\"6\" />";
				xml1 += "<PARAM NAME=\"@Sts\" VALUE=\""+sts+"\" TYPE=\"STRING\" SIZE=\"10\" />";
				xml1 += "<PARAM NAME=\"@AcctCat\" VALUE=\""+AcctCat+"\" TYPE=\"STRING\" SIZE=\"2\" />";
				xml1 += "<PARAM NAME=\"@OutStanding\" VALUE=\""+OutStanding+"\" TYPE=\"DECIMAL\" SIZE=\"0\" />";
				xml1 += "<PARAM NAME=\"@BrwiseSummary\" VALUE=\""+BrwiseSummary+"\" TYPE=\"STRING\" SIZE=\"1\" />";
				xml1 += "</PARAMETERS>";
				xml1 += "<FORMULAFIELDS>";
				xml1 += "<FRMFLD NAME=\"a0\" VALUE=\""+address0+"\" />";
				xml1 += "<FRMFLD NAME=\"a1\" VALUE=\""+address1+"\" />";
				xml1 += "<FRMFLD NAME=\"a2\" VALUE=\""+address2+"\" />";
				xml1 += "<FRMFLD NAME=\"a3\" VALUE=\""+address3+"\" />";
				xml1 += "<FRMFLD NAME=\"a4\" VALUE=\""+address4+"\" />";
				xml1 += "<FRMFLD NAME=\"a5\" VALUE=\""+address5+"\" />";
				xml1 += "</FORMULAFIELDS>";
				xml1 += "<DISPLAYSETTING TYPE=\"DOWNLOAD\" />";
				xml1 += "</REPORT>";
				xml1 += "</REQUEST>";
			}	
			else if (lstRptName=="LoanValuation")
			{
				var FromLADSACCTID="";
				var ToLADSACCTID="";
				var HolderName="";
				var ISIN="";
				var FromReqID="";
				var ToReqID="";
				var AsOnDate="";
				var Branch="";
				var Sort="";
				
				if(document.all("txtFromLADSACCTID").value=="" || document.all("txtFromLADSACCTID").value==null)
				{
					FromLADSACCTID= "null";
				}
				else
				{
					FromLADSACCTID= document.all("txtLVSeqFrom").value + document.all("txtFromLADSACCTID").value;
				}
				if(document.all("txtToLADSACCTID").value=="")
				{
					ToLADSACCTID= "null";
				}
				else
				{
					ToLADSACCTID = document.all("txtLVSeqTo").value + document.all("txtToLADSACCTID").value;
				}
				if(document.all("txtHolderName").value=="" || document.all("txtHolderName").value==null)
				{
					HolderName= "null";
					//alert(HolderName);
				}
				else
				{
					HolderName= document.all("txtHolderName").value;
					HolderName="%" + HolderName + "%";
				}
				if(document.all("txtISIN").value=="")
				{
					ISIN= "null";
				}
				else
				{
					ISIN= document.all("txtISIN").value;
				}
				if(document.all("txtFromReqID").value=="")
				{
					FromReqID= "null";
				}
				else
				{
					FromReqID = document.all("txtFromReqID").value;
				}
				if(document.all("txtToReqID").value=="")
				{
					ToReqID= "null";
				}
				else
				{
					ToReqID = document.all("txtToReqID").value;
				}
				if(document.all("txtFromLoanDate").value=="dd/mm/yyyy")
				{
					AsOnDate= "null";
				}
				else
				{
					AsOnDate = document.all("txtFromLoanDate").value;
				}
				if(document.all("txtLVBranch").value=="")
				{
					Branch= "null";
				}
				else
				{
					Branch = document.all("txtToLoanDate").value;
				}
				if(document.all("lstSort").value=="")
				{
					Sort= "R";
				}
				else
				{
					Sort = document.all("lstSort").value;
				}
			
				xml1 += "<REQUEST>";
				xml1 += "<REPORT REPORTNAME=\"XYZ\" EXPORTTYPE=\"";
				xml1 +=ExpType;
				xml1 +="\" RPTNAME=\"RPT_LADS_LoanValuation.rpt\">";
				xml1 += "<PARAMETERS>";
				xml1 += "<PARAM NAME=\"@From_LadsAcctID\" VALUE=\"" +FromLADSACCTID+ "\" TYPE=\"STRING\" SIZE=\"14\" />";
				xml1 += "<PARAM NAME=\"@To_LadsAcctID\" VALUE=\"" +ToLADSACCTID+ "\" TYPE=\"STRING\" SIZE=\"14\" />";
				xml1 += "<PARAM NAME=\"@HolderName\" VALUE=\"" +HolderName+ "\" TYPE=\"STRING\" SIZE=\"50\" />";
				xml1 += "<PARAM NAME=\"@From_RequestID\" VALUE=\"" +FromReqID+ "\" TYPE=\"STRING\" SIZE=\"12\" />";
				xml1 += "<PARAM NAME=\"@To_RequestID\" VALUE=\"" +ToReqID+ "\" TYPE=\"STRING\" SIZE=\"12\" />";
				xml1 += "<PARAM NAME=\"@AsOnDate\" VALUE=\"" +AsOnDate+ "\" TYPE=\"DATETIME\" SIZE=\"2\" />";
				xml1 += "<PARAM NAME=\"@Branch\" VALUE=\"" +Branch+ "\" TYPE=\"STRING\" SIZE=\"6\" />";
				xml1 += "<PARAM NAME=\"@ISIN\" VALUE=\"" +ISIN+ "\" TYPE=\"STRING\" SIZE=\"12\" />";
				xml1 += "<PARAM NAME=\"@SORT\" VALUE=\"" +Sort+ "\" TYPE=\"STRING\" SIZE=\"1\" />";
				xml1 += "</PARAMETERS>";
				xml1 += "<FORMULAFIELDS>";
				xml1 += "<FRMFLD NAME=\"ReportName\" VALUE=\"LADS Loav Valuation\" />";
				xml1 += "<FRMFLD NAME=\"a0\" VALUE=\""+address0+"\" />";
				xml1 += "<FRMFLD NAME=\"a1\" VALUE=\""+address1+"\" />";
				xml1 += "<FRMFLD NAME=\"a2\" VALUE=\""+address2+"\" />";
				xml1 += "<FRMFLD NAME=\"a3\" VALUE=\""+address3+"\" />";
				xml1 += "<FRMFLD NAME=\"a4\" VALUE=\""+address4+"\" />";
				xml1 += "<FRMFLD NAME=\"a5\" VALUE=\""+address5+"\" />";
				xml1 += "</FORMULAFIELDS>";
				xml1 += "<DISPLAYSETTING TYPE=\"DOWNLOAD\" />";
				xml1 += "</REPORT>";
				xml1 += "</REQUEST>";
				
			}
			else if (lstRptName=="AccountDetails")
			{
				var FromACCTID="";
				var ToACCTID="";
				var AcctName="";
				var FromClientID="";
				var ToClientID="";
				var FromOdBankAcno="";
				var ToOdBankAcno="";
				var FromDate="";
				var ToDate="";
				
				if(document.all("txtADFromLACCTID").value=="")
				{
					FromACCTID= "null";
				}
				else
				{
					FromACCTID= document.all("txtADSeqFrom").value + document.all("txtADFromLACCTID").value;
				}
				if(document.all("txtADToLACCTID").value=="")
				{
					ToACCTID= "null";
				}
				else
				{
					ToACCTID = document.all("txtADSeqTo").value + document.all("txtADToLACCTID").value;
				}
				if(document.all("txtAcctName").value=="")
				{
					AcctName= "null";
				}
				else
				{
					AcctName= document.all("txtAcctName").value;
				}
				if(document.all("txtADFromClientID").value=="")
				{
					FromClientID= "null";
				}
				else
				{
					FromClientID= document.all("txtADFromClientID").value;
				}
				if(document.all("txtADToClientID").value=="")
				{
					ToClientID= "null";
				}
				else
				{
					ToClientID = document.all("txtADToClientID").value;
				}
				if(document.all("txtADFromOdBankAcno").value=="")
				{
					FromOdBankAcno= "null";
				}
				else
				{
					FromOdBankAcno = document.all("txtADFromOdBankAcno").value;
				}
				if(document.all("txtADToOdBankAcno").value=="")
				{
					ToOdBankAcno= "null";
				}
				else
				{
					ToOdBankAcno = document.all("txtADToOdBankAcno").value;
				}
				if(document.all("txtADFromLoanDate").value=="dd/mm/yyyy")
				{
					FromDate= "null";
				}
				else
				{
					FromDate = document.all("txtADFromLoanDate").value;
				}
				if(document.all("txtADToLoanDate").value=="dd/mm/yyyy")
				{
					ToDate= "null";
				}
				else
				{
					ToDate = document.all("txtADToLoanDate").value;
				}
				
				xml1 += "<REQUEST>";
				xml1 += "<REPORT REPORTNAME=\"XYZ\" EXPORTTYPE=\"";
				xml1 +=ExpType;
				xml1 +="\" RPTNAME=\"RPT_LADS_CLIENT_ACCT_DETAILS.rpt\">";
				xml1 += "<PARAMETERS>";
				xml1 += "<PARAM NAME=\"@FromAcctId\" VALUE=\"" +FromACCTID+ "\" TYPE=\"STRING\" SIZE=\"14\" />";
				xml1 += "<PARAM NAME=\"@ToAcctId\" VALUE=\"" +ToACCTID+ "\" TYPE=\"STRING\" SIZE=\"14\" />";
				xml1 += "<PARAM NAME=\"@AcctName\" VALUE=\"" +AcctName+ "\" TYPE=\"STRING\" SIZE=\"50\" />";
				xml1 += "<PARAM NAME=\"@FromClientID\" VALUE=\"" +FromClientID+ "\" TYPE=\"INT\" SIZE=\"8\" />";
				xml1 += "<PARAM NAME=\"@ToClientID\" VALUE=\"" +ToClientID+ "\" TYPE=\"INT\" SIZE=\"8\" />";
				xml1 += "<PARAM NAME=\"@FromOdBankAcno\" VALUE=\"" +FromOdBankAcno+ "\" TYPE=\"STRING\" SIZE=\"2\" />";
				xml1 += "<PARAM NAME=\"@ToOdBankAcno\" VALUE=\"" +ToOdBankAcno+ "\" TYPE=\"STRING\" SIZE=\"0\" />";
				xml1 += "<PARAM NAME=\"@FromDate\" VALUE=\"" +FromDate+ "\" TYPE=\"DATETIME\" SIZE=\"12\" />";
				xml1 += "<PARAM NAME=\"@ToDate\" VALUE=\"" +ToDate+ "\" TYPE=\"DATETIME\" SIZE=\"1\" />";
				xml1 += "</PARAMETERS>";
				xml1 += "<FORMULAFIELDS>";
				xml1 += "<FRMFLD NAME=\"ReportName\" VALUE=\"LADS Client Account Details\" />";
				xml1 += "<FRMFLD NAME=\"a0\" VALUE=\""+address0+"\" />";
				xml1 += "<FRMFLD NAME=\"a1\" VALUE=\""+address1+"\" />";
				xml1 += "<FRMFLD NAME=\"a2\" VALUE=\""+address2+"\" />";
				xml1 += "<FRMFLD NAME=\"a3\" VALUE=\""+address3+"\" />";
				xml1 += "<FRMFLD NAME=\"a4\" VALUE=\""+address4+"\" />";
				xml1 += "<FRMFLD NAME=\"a5\" VALUE=\""+address5+"\" />";
				xml1 += "</FORMULAFIELDS>";
				xml1 += "<DISPLAYSETTING TYPE=\"DOWNLOAD\" />";
				xml1 += "</REPORT>";
				xml1 += "</REQUEST>";
			}
			else if (lstRptName=="MIS")
			{
				var MISBranch="";
				var MISValDate="";
				var MISMargin="";
				var MISReportType="";
				var ReportName="";
				var rptName="";
				if(document.all("txtMISBranch").value=="")
				{
					MISBranch= "null";
				}
				else
				{
					MISBranch= document.all("txtMISBranch").value;
				}
				if(document.all("txtMISValDate").value=="dd/mm/yyyy")
				{
					MISValDate= "null";
				}
				else
				{
					MISValDate = document.all("txtMISValDate").value;
				}
				/*
				if(document.all("lstMISMargin").value=="NULL")
				{
					MISMargin= "null";
				}
				else
				{
					MISMargin= document.all("lstMISMargin").value;
				}
				*/
				if(document.all("lstMISReportType").value=="NULL")
				{
					MISReportType= "null";
				}
				else
				{
					MISReportType= document.all("lstMISReportType").value;
				}
				if(MISReportType=="GL" || MISReportType=="IN" || MISReportType=="ST")
				{
					MISMargin=MISReportType;
					MISReportType= "null";
				}
				else
				{
					MISMargin= "null";
				}
				if(MISMargin!="null")
				{
					ReportName="DangerMargin.rpt";
					if(MISMargin=="GL")
					{
						rptName="Outstanding loan Report For Global Margin";
					}else if(MISMargin=="IN")
					{
						rptName="Outstanding loan Report For Trigger Margin";
					}else
					{
						rptName="Outstanding loan Report For Danger Margin";
					}
					
				}
				else if(MISReportType=="OV")
				{
					ReportName="MIS3.rpt";
					rptName="List Of Accounts Over Drawn";
				}
				else
				{
					ReportName="MIS1.rpt";
					rptName="Sanction Limits";
				}
				xml1 += "<REQUEST>";
				xml1 += "<REPORT REPORTNAME=\"XYZ\" EXPORTTYPE=\"";
				xml1 +=ExpType;
				xml1 +="\" RPTNAME=\""+ReportName+"\">";
				xml1 += "<PARAMETERS>";
				xml1 += "<PARAM NAME=\"@BRANCH_CODE\" VALUE=\"" +MISBranch+ "\" TYPE=\"STRING\" SIZE=\"6\" />";
				xml1 += "<PARAM NAME=\"@MARGIN\" VALUE=\"" +MISMargin+ "\" TYPE=\"STRING\" SIZE=\"2\" />";
				xml1 += "<PARAM NAME=\"@RPT_TYPE\" VALUE=\"" +MISReportType+ "\" TYPE=\"STRING\" SIZE=\"2\" />";
				xml1 += "<PARAM NAME=\"@VALDATE\" VALUE=\"" +MISValDate+ "\" TYPE=\"DATETIME\" SIZE=\"10\" />";
				xml1 += "</PARAMETERS>";
				xml1 += "<FORMULAFIELDS>";
				xml1 += "<FRMFLD NAME=\"ReportName\" VALUE=\""+rptName+"\" />";
				xml1 += "<FRMFLD NAME=\"a0\" VALUE=\""+address0+"\" />";
				xml1 += "<FRMFLD NAME=\"a1\" VALUE=\""+address1+"\" />";
				xml1 += "<FRMFLD NAME=\"a2\" VALUE=\""+address2+"\" />";
				xml1 += "<FRMFLD NAME=\"a3\" VALUE=\""+address3+"\" />";
				xml1 += "<FRMFLD NAME=\"a4\" VALUE=\""+address4+"\" />";
				xml1 += "<FRMFLD NAME=\"a5\" VALUE=\""+address5+"\" />";
				xml1 += "</FORMULAFIELDS>";
				xml1 += "<DISPLAYSETTING TYPE=\"DOWNLOAD\" />";
				xml1 += "</REPORT>";
				xml1 += "</REQUEST>";
			}	
			else if (lstRptName=="SCRIP")
			{
				var ReportType="";
				var ScripCategory="";
				var ISIN="";
				var ScripName="";
				var FromMargin="";
				var ToMargin="";
				
				if(document.all("lstScripReportType").value=="" )
				{
					ReportType= "null";
					//alert(1);
				}
				else
				{
					//alert(2);
					ReportType= document.all("lstScripReportType").value;
				}
				if(document.all("lstScripCategory").value=="")
				{
					ScripCategory= "null";
				}
				else
				{
					ScripCategory = document.all("lstScripCategory").value;
				}
				if(document.all("txtScripIsin").value=="" || document.all("txtScripIsin").value==null)
				{
					ISIN= "null";
					//alert(HolderName);
				}
				else
				{
					ISIN= document.all("txtScripIsin").value;
				}
				if(document.all("txtScripName").value=="" || document.all("txtScripName").value==null)
				{
					ScripName= "null";
				}
				else
				{
					ScripName= document.all("txtScripName").value;
				}
				if(document.all("txtFromMargin").value=="")
				{
					FromMargin= "null";
				}
				else
				{
					FromMargin = document.all("txtFromMargin").value;
				}
				if(document.all("txtToMargin").value=="")
				{
					ToMargin= "null";
				}
				else
				{
					ToMargin = document.all("txtToMargin").value;
				}
				
			
				xml1 += "<REQUEST>";
				xml1 += "<REPORT REPORTNAME=\"XYZ\" EXPORTTYPE=\"";
				xml1 +=ExpType;
				xml1 +="\" RPTNAME=\"RPT_LADS_SCRIP_MASTER.rpt\">";
				xml1 += "<PARAMETERS>";
				xml1 += "<PARAM NAME=\"@ISIN\" VALUE=\"" +ISIN+ "\" TYPE=\"STRING\" SIZE=\"12\" />";
				xml1 += "<PARAM NAME=\"@SCRIPNAME\" VALUE=\"" +ScripName+ "\" TYPE=\"STRING\" SIZE=\"140\" />";
				xml1 += "<PARAM NAME=\"@CATEGORY\" VALUE=\"" +ScripCategory+ "\" TYPE=\"STRING\" SIZE=\"1\" />";
				xml1 += "<PARAM NAME=\"@MARGINS\" VALUE=\"" +FromMargin+ "\" TYPE=\"DECIMAL\" SIZE=\"8\" />";
				/*
				xml1 += "<PARAM NAME=\"@FROMMARGIN\" VALUE=\"" +FromMargin+ "\" TYPE=\"DECIMAL\" SIZE=\"8\" />";
				xml1 += "<PARAM NAME=\"@TOMARGIN\" VALUE=\"" +ToMargin+ "\" TYPE=\"DECIMAL\" SIZE=\"8\" />";
				*/
				xml1 += "</PARAMETERS>";
				xml1 += "<FORMULAFIELDS>";
				xml1 += "<FRMFLD NAME=\"ReportName\" VALUE=\"LADS Scrip Report\" />";
				xml1 += "<FRMFLD NAME=\"a0\" VALUE=\""+address0+"\" />";
				xml1 += "<FRMFLD NAME=\"a1\" VALUE=\""+address1+"\" />";
				xml1 += "<FRMFLD NAME=\"a2\" VALUE=\""+address2+"\" />";
				xml1 += "<FRMFLD NAME=\"a3\" VALUE=\""+address3+"\" />";
				xml1 += "<FRMFLD NAME=\"a4\" VALUE=\""+address4+"\" />";
				xml1 += "<FRMFLD NAME=\"a5\" VALUE=\""+address5+"\" />";
				xml1 += "</FORMULAFIELDS>";
				xml1 += "<DISPLAYSETTING TYPE=\"DOWNLOAD\" />";
				xml1 += "</REPORT>";
				xml1 += "</REQUEST>";
				
			}
			else if (lstRptName=="STATISTICS")
			{
				var StatBranchCode="";
				var StatFromDate="";
				var StatToDate="";
				var StatRepoName="";
				
				
				if(document.all("txtStatisticBranchCode").value=="" )
				{
					StatBranchCode= "null";
					//alert(1);
				}
				else
				{
					//alert(2);
					StatBranchCode= document.all("txtStatisticBranchCode").value;
				}
				if(document.all("txtStatisticsFromDate").value=="dd/mm/yyyy")
				{
					StatFromDate= "null";
				}
				else
				{
					StatFromDate = document.all("txtStatisticsFromDate").value;
				}
				if(document.all("txtStatisticsToDate").value=="dd/mm/yyyy")
				{
					StatToDate= "null";
					//alert(HolderName);
				}
				else
				{
					StatToDate= document.all("txtStatisticsToDate").value;
				}
				
				
				xml1 += "<REQUEST>";
				xml1 += "<REPORT REPORTNAME=\"XYZ\" EXPORTTYPE=\"";
				xml1 +=ExpType;
				xml1 +="\" RPTNAME=\"RPT_LADS_ACCT_STAT.rpt\">";
				xml1 += "<PARAMETERS>";
				xml1 += "<PARAM NAME=\"@BRANCH_CODE\" VALUE=\"" +StatBranchCode+ "\" TYPE=\"STRING\" SIZE=\"12\" />";
				xml1 += "<PARAM NAME=\"@FROM_DATE\" VALUE=\"" +StatFromDate+ "\" TYPE=\"DATETIME\" SIZE=\"10\" />";
				xml1 += "<PARAM NAME=\"@TO_DATE\" VALUE=\"" +StatToDate+ "\" TYPE=\"DATETIME\" SIZE=\"10\" />";
				xml1 += "</PARAMETERS>";
				xml1 += "<FORMULAFIELDS>";
				xml1 += "<FRMFLD NAME=\"ReportName\" VALUE=\"Statistics Of LADS Applications\" />";
				xml1 += "<FRMFLD NAME=\"a0\" VALUE=\""+address0+"\" />";
				xml1 += "<FRMFLD NAME=\"a1\" VALUE=\""+address1+"\" />";
				xml1 += "<FRMFLD NAME=\"a2\" VALUE=\""+address2+"\" />";
				xml1 += "<FRMFLD NAME=\"a3\" VALUE=\""+address3+"\" />";
				xml1 += "<FRMFLD NAME=\"a4\" VALUE=\""+address4+"\" />";
				xml1 += "<FRMFLD NAME=\"a5\" VALUE=\""+address5+"\" />";
				xml1 += "</FORMULAFIELDS>";
				xml1 += "<DISPLAYSETTING TYPE=\"DOWNLOAD\" />";
				xml1 += "</REPORT>";
				xml1 += "</REQUEST>";
				
			}
			else if (lstRptName=="SCRIPWTGE" || lstRptName=="SCRIPEXPSR")
			{
				var SCRIPWBranchCode="";
				var SCRIPWFromAcctID="";
				var SCRIPWToAcctID="";
				var SCRIPWISIN="";
				var RPTFile="";
				var RName="";
				if (lstRptName=="SCRIPWTGE")
				{
				if(document.all("RdSummary").checked==true)
					{
						RPTFile="RPT_LADS_SCRIP_WAIGHTAGE_SUMMARY.rpt";
					}
					else
					{
						RPTFile="RPT_LADS_SCRIP_WAIGHTAGE.rpt";
					}
				}
				else if (lstRptName=="SCRIPEXPSR")
				{
					if(document.all("RdSummary").checked==true)
					{
						RPTFile="RPT_LADS_SCRIP_EXPOSURE_Summary.rpt";
					}
					else
					{
						RPTFile="RPT_LADS_SCRIP_EXPOSURE.rpt";
					}
				}
				
				if (lstRptName=="SCRIPWTGE")
				{
					
					if(document.all("RdSummary").checked==true)
					{
						RName="Scrip Weightage Summary Report";
					}
					else
					{
						RName="Scrip Weightage Detail Report";
					}
				}
				else if (lstRptName=="SCRIPEXPSR")
				{
					if(document.all("RdSummary").checked==true)
					{
						RName="Scrip Exposure Summary Report";
					}
					else
					{
						RName="Scrip Exposure Detail Report";
					}
				}
				if(document.all("txtScripWISIN").value=="" )
				{
					SCRIPWISIN= "null";
					//alert(1);
				}
				else
				{
					//alert(2);
					SCRIPWISIN= document.all("txtScripWISIN").value;
				}
				if(document.all("txtScripWBranchName").value=="" )
				{
					SCRIPWBranchCode= "null";
					//alert(1);
				}
				else
				{
					//alert(2);
					SCRIPWBranchCode= document.all("txtScripWBranchName").value;
				}
				if(document.all("txtScripWFromAcctID").value=="")
				{
					SCRIPWFromAcctID= "null";
				}
				else
				{
					SCRIPWFromAcctID = document.all("txtScripWSeqFrom").value + document.all("txtScripWFromAcctID").value;
				}
				if(document.all("txtScripWToAcctID").value=="")
				{
					SCRIPWToAcctID= "null";
					//alert(HolderName);
				}
				else
				{
					SCRIPWToAcctID= document.all("txtScripWSeqTo").value + document.all("txtScripWToAcctID").value;
				}
				
				
				xml1 += "<REQUEST>";
				xml1 += "<REPORT REPORTNAME=\"XYZ\" EXPORTTYPE=\"";
				xml1 +=ExpType;
				xml1 +="\" RPTNAME=\"" + RPTFile + "\">";
				xml1 += "<PARAMETERS>";
				xml1 += "<PARAM NAME=\"@ISIN\" VALUE=\"" +SCRIPWISIN+ "\" TYPE=\"STRING\" SIZE=\"12\" />";
				xml1 += "<PARAM NAME=\"@BRANCH_CODE\" VALUE=\"" +SCRIPWBranchCode+ "\" TYPE=\"STRING\" SIZE=\"6\" />";
				xml1 += "<PARAM NAME=\"@FROM_ACCT\" VALUE=\"" +SCRIPWFromAcctID+ "\" TYPE=\"STRING\" SIZE=\"14\" />";
				xml1 += "<PARAM NAME=\"@TO_ACCT\" VALUE=\"" +SCRIPWToAcctID+ "\" TYPE=\"STRING\" SIZE=\"14\" />";
				xml1 += "</PARAMETERS>";
				xml1 += "<FORMULAFIELDS>";
				xml1 += "<FRMFLD NAME=\"ReportName\" VALUE=\"" + RName + "\" />";
				xml1 += "<FRMFLD NAME=\"a0\" VALUE=\""+address0+"\" />";
				xml1 += "<FRMFLD NAME=\"a1\" VALUE=\""+address1+"\" />";
				xml1 += "<FRMFLD NAME=\"a2\" VALUE=\""+address2+"\" />";
				xml1 += "<FRMFLD NAME=\"a3\" VALUE=\""+address3+"\" />";
				xml1 += "<FRMFLD NAME=\"a4\" VALUE=\""+address4+"\" />";
				xml1 += "<FRMFLD NAME=\"a5\" VALUE=\""+address5+"\" />";
				xml1 += "</FORMULAFIELDS>";
				xml1 += "<DISPLAYSETTING TYPE=\"DOWNLOAD\" />";
				xml1 += "</REPORT>";
				xml1 += "</REQUEST>";
				
			}
			//alert(xml1);
			document.all("Rptxml").value = escape(xml1);
			//alert(document.all("Rptxml").value);
			return true;
		}
		
		function Get_DP_Details()
		{
			
			var str="Search";
			var Address=new Object;
			
			var objHTTP = new ActiveXObject("Microsoft.XMLHTTP")	
			
			var sURL = "frmLADSReports.aspx?MODE=DPInfo";  
			objHTTP.Open('POST',sURL,false)
			objHTTP.Send()
			var szReply = objHTTP.ResponseText;		
			//alert(2);
			//alert(szReply);
			if (objHTTP.status != 200)
			{
				//failure
				szReply = "";
				alert("Error in Processing Request. Status Code " + objHTTP.status);
				return null;
			}

			var objXmlDom = new ActiveXObject("Microsoft.XMLDOM");
			if (!objXmlDom.loadXML(szReply))
			{
				var sErr = "Response String is not valid" ;
				alert(sErr);		
				return null;
			}
			
			var nodeFHolder = objXmlDom.getElementsByTagName("ADDRESS/ADDRESS0");
			if(nodeFHolder.item(0).text=="No Records Found")
			{ 
				alert("No Records Found");
				return null;
			}
			
			
			address0 = objXmlDom.getElementsByTagName("ADDRESS/ADDRESS0").item(0).text;
			address1 = objXmlDom.getElementsByTagName("ADDRESS/ADDRESS1").item(0).text;
			address2 = objXmlDom.getElementsByTagName("ADDRESS/ADDRESS2").item(0).text;
			address3 = objXmlDom.getElementsByTagName("ADDRESS/ADDRESS3").item(0).text;
			address4 = objXmlDom.getElementsByTagName("ADDRESS/ADDRESS4").item(0).text;
			address5 = objXmlDom.getElementsByTagName("ADDRESS/ADDRESS5").item(0).text;
			//alert(address0);
			return true;
		}
	function addhandlers(f)
	{

		try{document.all("lstSearchInstType").focus();} 
		catch(e){}
		
		for(var i = 0; i < f.length; i++){
			var e = f[i];      
	         
		// numbers  
			if (e.name == "txtFromLoanDate"
				||e.name == "txtStatisticsFromDate"
				||e.name == "txtStatisticsToDate"
				||e.name == "txtMISValDate"
				||e.name == "txtADFromLoanDate"
				||e.name == "txtADToLoanDate"
				)
				{        
						e.onkeydown = new Function("date_onkeydown();");		
						continue;
				}
			else if (e.name == "txtIsin"
					|| e.name == "txtScripIsin"
					)
				{        
					//e.onkeypress = new Function ("eventHandler('ISIN')");								
				} 
			else if (e.name == "txtLadsAcctID"
					|| e.name == "txtScripName"	
					)
				{        
					e.onkeypress = new Function ("eventHandler('STRING')") ;
				} 
			else if (e.name == "txtStatisticBranchCode"	|| e.name == "txtLVBranch")
				{        
					e.onkeypress = new Function ("eventHandler('NUMBER','')") ;
				} 	
			else if (e.name == "txtFromMargin"
					|| e.name == "txtToMargin"
					)
				{        
					e.onkeypress = new Function ("eventHandler('QUANTITY')") ;
				} 	
			}      
			return true ;
	}
		
		</SCRIPT>
	</HEAD>
	<BODY onload="InitializeMenuArea();On_BodyLoad();addhandlers(document.all);">
		<form id="frmLADSReports" method="post" runat="server">
			<DIV style="Z-INDEX: 1; LEFT: 50px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 10px">
				<table id="OuterFrame" width="100%" align="center" border="0" valign="top">
					<TR>
						<TD vAlign="top"><asp:label id="lblTitle" runat="server" Font-Bold="True" Width="413px" Font-Size="X-Small"
								CssClass="pageTitle">LADS Reports</asp:label></TD>
					</TR>
					<TR>
						<TD vAlign="top"><asp:label id="lblMessage" runat="server" CssClass="cslmsg" ForeColor="#C00000" WIDTH="526px"
								EnableViewState="False"></asp:label></TD>
					</TR>
					<TR>
						<TD vAlign="top">
							<table style="WIDTH: 680px; HEIGHT: 498px">
								<TR>
									<TD style="WIDTH: 680px; HEIGHT: 12px" vAlign="top"><SELECT id="lstReportName" style="DISPLAY: none; VISIBILITY: hidden; WIDTH: 160px; HEIGHT: 20px"
											name="lstReportName" runat="server"><OPTION value="OT" selected>OutStanding</OPTION>
											<OPTION value="LV">Loan Valuation</OPTION>
											<OPTION value="LAD">LADS Account Details</OPTION>
											<OPTION value="MIS">MIS Reports</OPTION>
											<OPTION value="SCRIP">Scrip Report</OPTION>
											<OPTION value="SCRIP">Statistics Report</OPTION>
										</SELECT></TD>
								</TR>
								<TR>
									<TD style="WIDTH: 680px; HEIGHT: 5px" vAlign="top"></TD>
								</TR>
								<TR>
									<TD style="WIDTH: 681px; HEIGHT: 90px" vAlign="top" width="681">
										<table width="100%">
											<tr>
												<TD vAlign="top" width="100%">
													<table id="pnlOutStanding" width="672" valign="top">
														<tr>
															<TD style="WIDTH: 146px; HEIGHT: 17px" vAlign="top">OutStanding / Drawing Power</TD>
															<TD style="WIDTH: 193px; HEIGHT: 17px" vAlign="top"><SELECT id="lstOutStandingDrPower" style="WIDTH: 96px; HEIGHT: 20px" name="lstOutStandingDrPower"
																	runat="server"><OPTION value="O" selected>Out Standing</OPTION>
																	<OPTION value="D">Drawing Power</OPTION>
																</SELECT></TD>
															<TD style="WIDTH: 141px; HEIGHT: 17px" vAlign="top">Branch Code</TD>
															<TD style="HEIGHT: 17px" vAlign="top"><INPUT class="inputtext" id="txtBranchCode" style="WIDTH: 104px; HEIGHT: 20px" type="text"
																	maxLength="6" size="12" name="txtBranchCode">&nbsp;<INPUT class="inputbutton" id="cmdSearchBranchLadsOutstanding" style="WIDTH: 20px; HEIGHT: 20px"
																	onclick="cmdSearchBranchLadsOutstanding_onclick();" type="button" value="..." name="cmdSearchBranchLadsOutstanding" runat="server"></TD>
														</tr>
														<tr>
															<TD style="WIDTH: 146px; HEIGHT: 25px" vAlign="top">From LADS Acct ID</TD>
															<TD style="WIDTH: 193px; HEIGHT: 25px" vAlign="top"><INPUT class="inputtext" id="txtSeqFrom" style="WIDTH: 57px; HEIGHT: 20px" type="text"
																	maxLength="7" onchange="CopyTo(this.value,'txtSeqTo');" size="4" name="txtSeqFrom" runat="server">&nbsp;<INPUT class="inputtext" id="txtFromClient" style="HEIGHT: 20px" type="text" maxLength="7"
																	onchange="addZerosToLeft(this);CopyTo(this.value,'txtToClient');" size="7" name="txtFromClient">&nbsp;<BUTTON class="InputButton" id="cmdOTSearchFAcctID" style="WIDTH: 20px; HEIGHT: 20px" onclick="ShowLadsAcctHelpList('txtSeqFrom','txtFromClient',null,null,null,null);"
																	type="button" runat="server" value="Save">...</BUTTON></TD>
															<TD style="WIDTH: 141px; HEIGHT: 25px" vAlign="top">To LADS Acct ID</TD>
															<TD style="HEIGHT: 25px" vAlign="top"><INPUT class="inputtext" id="txtSeqTo" style="WIDTH: 57px; HEIGHT: 20px" type="text" maxLength="7"
																	size="4" name="txtSeqTo" runat="server">&nbsp;<INPUT class="inputtext" id="txtToClient" style="HEIGHT: 20px" type="text" maxLength="7"
																	onchange="addZerosToLeft(this);" size="7" name="txtToClient">&nbsp;<BUTTON class="InputButton" id="cmdOTSearchTAcctID" style="WIDTH: 20px; HEIGHT: 20px" onclick="ShowLadsAcctHelpList('txtSeqTo','txtToClient',null,null,null,null);"
																	type="button" runat="server" value="Save">...</BUTTON></TD>
														</tr>
														<TR>
															<TD style="WIDTH: 146px" vAlign="top">Status</TD>
															<TD style="WIDTH: 193px" vAlign="top"><SELECT id="lstStatus" style="WIDTH: 168px; HEIGHT: 20px" disabled name="lstStatus" runat="server"></SELECT></TD>
															<TD style="WIDTH: 141px" vAlign="top">Account Category</TD>
															<TD vAlign="top"><SELECT id="lstAcctCategory" style="WIDTH: 250px; HEIGHT: 20px" tabIndex="3" name="lstAcctCategory"
																	runat="server"></SELECT></TD>
														</TR>
														<TR>
															<TD style="WIDTH: 146px; HEIGHT: 11px" vAlign="top">Branch wise Summary</TD>
															<TD style="WIDTH: 193px; HEIGHT: 11px" vAlign="top"><asp:checkbox id="chkBrwiseSummary" runat="server" Width="128px" Enabled="False"></asp:checkbox></TD>
															<TD style="WIDTH: 141px; HEIGHT: 11px" vAlign="top">Outstanding</TD>
															<TD style="HEIGHT: 11px" vAlign="top"><INPUT class="inputtext" id="txtOutstanding" style="WIDTH: 160px; HEIGHT: 20px; visible: false"
																	type="text" maxLength="20" size="21" name="txtOutstanding">
															</TD>
														</TR>
													</table>
												</TD>
											</tr>
											<TR>
												<TD vAlign="top">
													<TABLE id="pnlLoanValuation" style="DISPLAY: none" width="100%" vAlign="top">
														<TR>
															<TD style="WIDTH: 124px" vAlign="top">From LADS Acct ID</TD>
															<TD vAlign="top"><INPUT class="inputtext" id="txtLVSeqFrom" style="WIDTH: 57px; HEIGHT: 20px" type="text"
																	maxLength="7" size="4" name="txtLVSeqFrom" runat="server">&nbsp;<INPUT class="inputtext" id="txtFromLADSACCTID" style="HEIGHT: 20px" type="text" maxLength="7"
																	onchange="addZerosToLeft(this);CopyTo(this.value,'txtToLADSACCTID');" size="7" name="txtFromLADSACCTID">&nbsp;<BUTTON class="InputButton" id="cmdLVSearchFAcctID" style="WIDTH: 20px; HEIGHT: 20px" onclick="ShowLadsAcctHelpList('txtLVSeqFrom','txtFromLADSACCTID',null,null,null,null);"
																	type="button" runat="server" value="Save">...</BUTTON></TD>
															<TD vAlign="top">To LADS Acct ID</TD>
															<TD vAlign="top"><INPUT class="inputtext" id="txtLVSeqTo" style="WIDTH: 57px; HEIGHT: 20px" type="text"
																	maxLength="7" size="4" name="txtLVSeqTo" runat="server">&nbsp;&nbsp;<INPUT class="inputtext" id="txtToLADSACCTID" style="HEIGHT: 20px" type="text" maxLength="7"
																	onchange="addZerosToLeft(this);" size="7" name="txtToLADSACCTID">&nbsp;<BUTTON class="InputButton" id="cmdLVSearchTAcctID" style="WIDTH: 20px; HEIGHT: 20px" onclick="ShowLadsAcctHelpList('txtLVSeqTo','txtToLADSACCTID',null,null,null,null);"
																	type="button" runat="server" value="Save">...</BUTTON></TD>
														</TR>
														<TR>
															<TD style="WIDTH: 124px" vAlign="top">Holder Name</TD>
															<TD vAlign="top"><INPUT class="inputtext" id="txtHolderName" style="WIDTH: 160px; HEIGHT: 20px" type="text"
																	maxLength="50" size="21" name="txtHolderName"></TD>
															<TD vAlign="top">ISIN</TD>
															<TD vAlign="top"><INPUT class="inputtext" id="txtISIN" style="WIDTH: 136px; HEIGHT: 20px" type="text" maxLength="12"
																	size="17" name="txtISIN">&nbsp;<BUTTON class="InputButton" id="cmdLVSearchISIN" style="WIDTH: 20px; HEIGHT: 20px" onclick="ShowLadsScripHelpList('txtISIN',null,null,null);"
																	type="button" runat="server" value="Save">...</BUTTON></TD>
														</TR>
														<TR>
															<TD style="WIDTH: 124px" vAlign="top">From Request ID</TD>
															<TD vAlign="top"><INPUT class="inputtext" id="txtFromReqID" style="WIDTH: 160px; HEIGHT: 20px" type="text"
																	maxLength="12" size="21" name="txtFromReqID"></TD>
															<TD vAlign="top">To Request ID</TD>
															<TD vAlign="top"><INPUT class="inputtext" id="txtToReqID" style="WIDTH: 160px; HEIGHT: 20px" type="text"
																	maxLength="12" size="21" name="txtToReqID"></TD>
														</TR>
														<TR>
															<TD style="WIDTH: 124px" vAlign="top">As On&nbsp;Date
															</TD>
															<TD vAlign="top"><INPUT class="inputtext" id="txtFromLoanDate" style="WIDTH: 160px; HEIGHT: 20px" type="text"
																	maxLength="10" size="21" value="dd/mm/yyyy" name="txtFromLoanDate"></TD>
															<TD vAlign="top">Branch Code</TD>
															<TD vAlign="top"><INPUT class="inputtext" id="txtLVBranch" style="WIDTH: 56px; HEIGHT: 20px" type="text"
																	maxLength="6" size="4" name="txtLVBranch">&nbsp;<BUTTON class="InputButton" id="cmdLVSerachBranch" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdLVSerachBranch_onclick();"
																	type="button" runat="server" value="Save">...</BUTTON></TD>
														</TR>
														<TR>
															<TD style="WIDTH: 124px" vAlign="top">Sort</TD>
															<TD vAlign="top"><SELECT id="lstSort" style="WIDTH: 170px; HEIGHT: 20px" name="lstSort" runat="server"><OPTION value="R" selected>Loan 
																		Request</OPTION>
																	<OPTION value="I">ISIN</OPTION>
																</SELECT></TD>
															<TD vAlign="top"></TD>
															<TD vAlign="top"></TD>
														</TR>
													</TABLE>
												</TD>
											</TR>
											<TR>
												<TD vAlign="top">
													<TABLE id="pnlLADSAccountDetails" style="DISPLAY: none" width="100%" vAlign="top">
														<TR>
															<TD style="WIDTH: 124px" vAlign="top">From LADS Acct ID</TD>
															<TD vAlign="top"><INPUT class="inputtext" id="txtADSeqFrom" style="WIDTH: 57px; HEIGHT: 20px" type="text"
																	maxLength="7" size="4" name="txtADSeqFrom" runat="server">&nbsp;<INPUT class="inputtext" id="txtADFromLACCTID" style="HEIGHT: 20px" type="text" maxLength="7"
																	onchange="addZerosToLeft(this);CopyTo(this.value,'txtADToLACCTID');" size="7" name="txtADFromLACCTID">&nbsp;<BUTTON class="InputButton" id="cmdADSearchFAcctID" style="WIDTH: 20px; HEIGHT: 20px" onclick="ShowLadsAcctHelpList('txtADSeqFrom','txtADFromLACCTID',null,null,null,null);"
																	type="button" runat="server" value="Save">...</BUTTON></TD>
															<TD vAlign="top">To LADS Acct ID</TD>
															<TD vAlign="top"><INPUT class="inputtext" id="txtADSeqTo" style="WIDTH: 57px; HEIGHT: 20px" type="text"
																	maxLength="7" size="4" name="txtADSeqTo" runat="server">&nbsp;<INPUT class="inputtext" id="txtADToLACCTID" style="HEIGHT: 20px" type="text" maxLength="7"
																	onchange="addZerosToLeft(this);" size="7" name="txtADToLACCTID">&nbsp;<BUTTON class="InputButton" id="cmdADSearchTAcctID" style="WIDTH: 20px; HEIGHT: 20px" onclick="ShowLadsAcctHelpList('txtADSeqTo','txtADToLACCTID',null,null,null,null);"
																	type="button" runat="server" value="Save">...</BUTTON></TD>
														</TR>
														<TR>
															<TD style="WIDTH: 124px" vAlign="top">From OD Bank Acct No</TD>
															<TD vAlign="top"><INPUT class="inputtext" id="txtADFromOdBankAcno" style="WIDTH: 160px; HEIGHT: 20px" type="text"
																	maxLength="50" size="21" name="txtADFromOdBankAcno"></TD>
															<TD vAlign="top">To&nbsp;OD Bank Acct No</TD>
															<TD vAlign="top"><INPUT class="inputtext" id="txtADToOdBankAcno" style="WIDTH: 160px; HEIGHT: 20px" type="text"
																	maxLength="50" size="21" name="txtADToOdBankAcno"></TD>
														</TR>
														<TR>
															<TD style="WIDTH: 124px" vAlign="top">From&nbsp;Client ID</TD>
															<TD vAlign="top"><INPUT class="inputtext" id="txtADFromClientID" style="WIDTH: 160px; HEIGHT: 20px" type="text"
																	maxLength="14" size="21" name="txtADFromClientID"></TD>
															<TD vAlign="top">To ClientID</TD>
															<TD vAlign="top"><INPUT class="inputtext" id="txtADToClientID" style="WIDTH: 160px; HEIGHT: 20px" type="text"
																	maxLength="14" size="21" name="txtADToClientID"></TD>
														</TR>
														<TR>
															<TD style="WIDTH: 124px" vAlign="top">From Loan Date
															</TD>
															<TD vAlign="top"><INPUT class="inputtext" id="txtADFromLoanDate" style="WIDTH: 160px; HEIGHT: 20px" type="text"
																	maxLength="10" size="21" value="dd/mm/yyyy" name="txtADFromLoanDate"></TD>
															<TD vAlign="top">To Loan Date</TD>
															<TD vAlign="top"><INPUT class="inputtext" id="txtADToLoanDate" style="WIDTH: 160px; HEIGHT: 20px" type="text"
																	maxLength="10" size="21" value="dd/mm/yyyy" name="txtADToLoanDate"></TD>
														</TR>
														<TR>
															<TD style="WIDTH: 124px" vAlign="top">Account Name</TD>
															<TD vAlign="top"><INPUT class="inputtext" id="txtAcctName" style="WIDTH: 160px; HEIGHT: 20px" type="text"
																	maxLength="50" size="21" name="txtAcctName"></TD>
															<TD vAlign="top"></TD>
															<TD vAlign="top"></TD>
														</TR>
													</TABLE>
												</TD>
											</TR>
											<TR>
												<TD vAlign="top">
													<TABLE id="pnlMISReport" style="DISPLAY: none" width="100%" valign="top">
														<TR>
															<TD style="WIDTH: 124px; HEIGHT: 23px" vAlign="top">Branch Code</TD>
															<TD style="WIDTH: 186px; HEIGHT: 23px" vAlign="top"><INPUT class="inputtext" id="txtMISBranch" style="WIDTH: 160px; HEIGHT: 20px" type="text"
																	maxLength="6" size="21" name="txtMISBranch">&nbsp;<INPUT class="inputbutton" id="cmdMISSearchBranch" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchBranchMIS_onclick();"
																	type="button" value="..." name="cmdSearchBranch" runat="server"></TD>
															<TD style="HEIGHT: 23px" vAlign="top">Report Type</TD>
															<TD style="HEIGHT: 23px" vAlign="top"><SELECT id="lstMISReportType" style="WIDTH: 170px; HEIGHT: 20px" name="lstMISReportType"
																	runat="server"><OPTION value="OV" selected>Over Drawn</OPTION>
																	<OPTION value="SL">Sanction Limit</OPTION>
																	<OPTION value="GL">Margin - Global</OPTION>
																	<OPTION value="IN">Margin - Trigger</OPTION>
																	<OPTION value="ST">Margin - Danger</OPTION>
																</SELECT></TD>
														</TR>
														<TR>
															<TD style="WIDTH: 124px" vAlign="top">Valuation Date</TD>
															<TD style="WIDTH: 186px" vAlign="top"><INPUT class="inputtext" id="txtMISValDate" style="WIDTH: 160px; HEIGHT: 20px" type="text"
																	maxLength="10" size="21" value="dd/mm/yyyy" name="txtMISValDate"></TD>
															<TD vAlign="top"></TD>
															<TD vAlign="top"><SELECT id="lstMISMargin" style="DISPLAY: none; VISIBILITY: hidden; WIDTH: 170px; HEIGHT: 20px"
																	name="lstMISMargin" runat="server"><OPTION value="NULL" selected>NULL</OPTION>
																	<OPTION value="GL">Global Margin</OPTION>
																	<OPTION value="IN">Trigger Margin</OPTION>
																	<OPTION value="ST">Danger Margin</OPTION>
																</SELECT></TD>
														</TR>
													</TABLE>
												</TD>
											</TR>
											<TR>
												<TD vAlign="top">
													<TABLE id="pnlScripReport" style="DISPLAY: none" width="100%" valign="top">
														<TR>
															<TD style="WIDTH: 115px">Report Type</TD>
															<TD style="WIDTH: 175px"><SELECT id="lstScripReportType" style="WIDTH: 120px; HEIGHT: 20px" name="lstScripReportType"
																	runat="server">
																	<OPTION value="A" selected>Active Scrip</OPTION>
																</SELECT>
															</TD>
															<TD style="WIDTH: 115px">Category</TD>
															<TD><SELECT id="lstScripCategory" style="WIDTH: 120px; HEIGHT: 20px" name="lstScripCategory"
																	runat="server">
																	<OPTION value="A" selected>Approved</OPTION>
																	<OPTION value="U">Unapproved</OPTION>
																</SELECT></TD>
														</TR>
														<TR>
															<TD>ISIN</TD>
															<TD style="WIDTH: 175px"><INPUT class="inputtext" id="txtScripIsin" style="WIDTH: 136px; HEIGHT: 20px" type="text"
																	maxLength="12" size="17" name="txtScripIsin">&nbsp;<BUTTON class="InputButton" id="cmdSCRIPSearchISIN" style="WIDTH: 20px; HEIGHT: 20px" onclick="ShowLadsScripHelpList('txtScripIsin',null,null,null);"
																	type="button" runat="server" value="Save">...</BUTTON></TD>
															<TD>Scrip Name</TD>
															<TD><INPUT class="inputtext" id="txtScripName" style="WIDTH: 160px; HEIGHT: 20px" type="text"
																	maxLength="20" size="21" name="txtScripName"></TD>
														</TR>
														<TR>
															<TD>
																Margin</TD>
															<TD style="WIDTH: 175px"><INPUT class="inputtext" id="txtFromMargin" style="WIDTH: 136px; HEIGHT: 20px" type="text"
																	maxLength="22" size="17" name="txtFromMargin"></TD>
															<TD></TD>
															<TD><INPUT class="inputtext" id="txtToMargin" style="DISPLAY: none; WIDTH: 160px; HEIGHT: 20px"
																	type="text" maxLength="22" size="21" name="txtToMargin"></TD>
														</TR>
													</TABLE>
												</TD>
											</TR>
											<TR>
												<TD vAlign="top">
													<TABLE id="pnlStatisticReport" style="DISPLAY: none" width="100%" valign="top">
														<TR>
															<TD style="WIDTH: 115px">Report Type</TD>
															<TD style="WIDTH: 137px"><SELECT id="lstStatisticReportType" style="WIDTH: 160px; HEIGHT: 20px" name="lstScripReportType"
																	runat="server">
																	<OPTION value="A" selected>Account Statistics</OPTION>
																</SELECT></TD>
															<TD style="WIDTH: 115px">Branch Code</TD>
															<TD style="WIDTH: 207px"><INPUT class="inputtext" id="txtStatisticBranchCode" style="WIDTH: 56px; HEIGHT: 20px"
																	type="text" maxLength="6" size="4" name="txtStatisticBranchCode">&nbsp; <INPUT class="inputbutton" id="cmdSearchBranch" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchBranch_onclick();"
																	type="button" value="..." name="cmdSearchBranch" runat="server"></TD>
														</TR>
														<TR>
															<TD>From Date</TD>
															<TD style="WIDTH: 137px"><INPUT class="inputtext" id="txtStatisticsFromDate" style="WIDTH: 80px; HEIGHT: 20px" type="text"
																	maxLength="10" size="8" value="dd/mm/yyyy" name="txtStatisticsFromDate"></TD>
															<TD>To Date</TD>
															<TD><INPUT class="inputtext" id="txtStatisticsToDate" style="WIDTH: 80px; HEIGHT: 20px" type="text"
																	maxLength="10" size="8" value="dd/mm/yyyy" name="txtStatisticsToDate"></TD>
														</TR>
													</TABLE>
												</TD>
											</TR>
											<TR>
												<TD vAlign="top">
													<TABLE id="pnlScripWeightage" style="DISPLAY: none" width="100%" valign="top">
														<TR>
															<TD style="HEIGHT: 24px">
																<P>Report Type</P>
															</TD>
															<TD style="WIDTH: 175px; HEIGHT: 24px">
																<asp:RadioButton id="RdSummary" runat="server" GroupName="Type" Text="Summary" Checked="True"></asp:RadioButton></TD>
															<TD style="HEIGHT: 24px">
																<asp:RadioButton id="RdDetail" runat="server" GroupName="Type" Text="Detail"></asp:RadioButton></TD>
															<TD style="HEIGHT: 24px"></TD>
														</TR>
														<TR>
															<TD style="HEIGHT: 24px">ISIN</TD>
															<TD style="WIDTH: 175px; HEIGHT: 24px"><INPUT class="inputtext" id="txtScripWISIN" style="WIDTH: 136px; HEIGHT: 20px" type="text"
																	maxLength="12" size="17" name="txtScripWISIN">&nbsp;<BUTTON class="InputButton" id="cmdSWSearchISIN" style="WIDTH: 20px; HEIGHT: 20px" onclick="ShowLadsScripHelpList('txtScripWISIN',null,null,null);"
																	type="button" runat="server" value="Save">...</BUTTON></TD>
															<TD style="HEIGHT: 24px">Branch&nbsp;Code</TD>
															<TD style="HEIGHT: 24px"><INPUT class="inputtext" id="txtScripWBranchName" style="WIDTH: 136px; HEIGHT: 20px" type="text"
																	maxLength="6" size="17" name="txtScripWBranchName">&nbsp;<INPUT class="inputbutton" id="cmdSearchBranchCodeScrip" style="WIDTH: 20px; HEIGHT: 20px"
																	onclick="cmdSearchBranchScrip_onclick();" type="button" value="..." name="cmdSearchBranch" runat="server"></TD>
														</TR>
														<TR>
															<TD>From Acct ID</TD>
															<TD style="WIDTH: 175px"><INPUT class="inputtext" id="txtScripWSeqFrom" style="WIDTH: 57px; HEIGHT: 20px" type="text"
																	maxLength="7" size="4" name="txtScripWSeqFrom" runat="server">&nbsp;<INPUT class="inputtext" id="txtScripWFromAcctID" style="HEIGHT: 20px" type="text" maxLength="7"
																	onchange="addZerosToLeft(this);CopyTo(this.value,'txtScripWToAcctID');" size="7" name="txtScripWFromAcctID">&nbsp;<BUTTON class="InputButton" id="cmdSWESearchFAcctID" style="WIDTH: 20px; HEIGHT: 20px" onclick="ShowLadsAcctHelpList('txtScripWSeqFrom','txtScripWFromAcctID',null,null,null,null);"
																	type="button" runat="server" value="Save">...</BUTTON></TD>
															<TD>To Acct ID</TD>
															<TD><INPUT class="inputtext" id="txtScripWSeqTo" style="WIDTH: 57px; HEIGHT: 20px" type="text"
																	maxLength="7" size="4" name="txtScripWSeqTo" runat="server">&nbsp;<INPUT class="inputtext" id="txtScripWToAcctID" style="HEIGHT: 20px" type="text" maxLength="7"
																	onchange="addZerosToLeft(this);" size="7" name="txtScripWToAcctID">&nbsp;<BUTTON class="InputButton" id="cmdSWESearchTAcctID" style="WIDTH: 20px; HEIGHT: 20px" onclick="ShowLadsAcctHelpList('txtScripWSeqTo','txtScripWToAcctID',null,null,null,null);"
																	type="button" runat="server" value="Save">...</BUTTON></TD>
														</TR>
													</TABLE>
												</TD>
											</TR>
										</table>
									</TD>
								</TR>
								<TR>
									<TD style="WIDTH: 680px" vAlign="top" align="right">
										<asp:checkbox id="chkTextFile" runat="server" Width="68px" Text="Text File" Visible="False"></asp:checkbox><input id="RptXml" style="WIDTH: 32px; HEIGHT: 19px" type="hidden" size="1" name="RptXml"
											runat="server"> <INPUT id="hdnBottomMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
											size="1" value="0" name="hdnBottomMargin" runat="server"><INPUT id="hdnRightMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
											size="1" value="0" name="hdnRightMargin" runat="server"><INPUT id="hdnFormFeed" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
											value="Y" name="hdnFormFeed" runat="server"><INPUT id="hdnLeftMargin" style="WIDTH: 21px; HEIGHT: 19px" type="hidden" maxLength="2"
											size="1" value="2" name="hdnLeftMargin" runat="server"><INPUT id="hdnLinesPerPage" style="WIDTH: 29px; HEIGHT: 19px" type="hidden" maxLength="2"
											size="1" value="75" name="hdnLinesPerPage" runat="server"><INPUT id="hdnPrintedStny" style="WIDTH: 24px; HEIGHT: 19px" type="hidden" maxLength="2"
											size="1" value="N" name="hdnPrintedStny" runat="server"><INPUT id="hdnCharsPerRow" style="WIDTH: 27px; HEIGHT: 19px" type="hidden" maxLength="2"
											size="1" value="80" name="hdnCharsPerRow" runat="server"><INPUT id="hdnTopMargin" style="WIDTH: 25px; HEIGHT: 19px" type="hidden" maxLength="2"
											size="1" value="2" name="hdnTopMargin" runat="server"><INPUT id="DisplayType" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
											value="VIEW" name="DisplayType" runat="server"><INPUT id="ExportType" style="WIDTH: 25px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
											value="PDF" name="ExportType" runat="server"><INPUT id="hdnReportName" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
											size="1" name="hdnBottomMargin" runat="server"> <input class="inputbutton" id="cmdView" style="WIDTH: 80px; HEIGHT: 20px" onclick="return cmdView_onclick();"
											type="submit" value="View Report" name="cmdView" runat="server" Width="80px">
										<INPUT class="inputButton" id="cmdConfig" style="WIDTH: 80px; HEIGHT: 20px" accessKey="f"
											type="button" onclick="configOnclick();" value="Configure" name="cmdConfig">&nbsp;<INPUT class="inputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="C"
											type="button" onclick="cmdClear_onclick();" value="Clear" name="cmdClear">
									</TD>
								</TR>
							</table>
						</TD>
					</TR>
				</table>
			</DIV>
			<div id="DivToggleErros" style="DISPLAY: none; Z-INDEX: 102; LEFT: 550px; COLOR: #ff0033; POSITION: absolute; TOP: 5px; BACKGROUND-COLOR: gainsboro"
				runat="server"><span id="s1" style="CURSOR: hand" onclick="HideErrors();" runat="server"><u>Hide 
						Errors</u></span>
			</div>
			<div id="divErrors" style="DISPLAY: none; Z-INDEX: 102; LEFT: 550px; COLOR: #ff0033; POSITION: absolute; TOP: 18px; BACKGROUND-COLOR: gainsboro"
				runat="server"></SPAN></div>
		</form>
	</BODY>
</HTML>
