<%@ Page language="c#" Codebehind="FRM_RPT_DTS_DTSReports.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.Reports.FRM_RPT_DTS_DTSReports" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>FRM_RPT_DTS_DTSReports</title>
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="../css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="../css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../../Core/Scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../Scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../Script/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../../Core/Scripts/maskcontrols.js"></SCRIPT>
		<script language="javascript">
		
		function chkCompleteEnableDisable()
		{
		/*	if(document.all("cmbReportType").value != 18 && document.all("cmbReportType").value != 19 )
			{
				if(document.all("txtDispatchSrNo").value.length==0)
				{
					document.all("ckkComplete").checked=false;		
					document.all("ckkComplete").disabled=true;
				}
				else
				{
					document.all("ckkComplete").disabled=false;	
					//document.all("ckkComplete").checked=true;		
				}
			}
		*/
		}
		function cmdClearOnclick()
		{
		
			document.all("txtISINNo").value = "";
			document.all("txtISINShortName").value = "";
			document.all("txtFromDRN").value = "";
			document.all("txtToDRN").value = "";
			document.all("txtBatchFrom").value = "";
			document.all("txtBatchTo").value = "";
			document.all("txtPendingDays").value = "";
			document.all("txtReminderNo").value = "";
			document.all("txtDispatchSrNoTo").value = "";
			document.all("txtDispatchSrNo").value = "";
			document.all("txtInstIDFrom").value = "";
			document.all("txtInstIDTo").value = "";
			document.all("txtFromClient").value = "";
			document.all("txtToClient").value = "";
			document.all("txtFromDate").value = "dd/mm/yyyy";
			document.all("txtToDate").value = "dd/mm/yyyy";
			//document.all("cmbReportType").selectedIndex = 0 ;
			document.all("cmbStatus").selectedIndex = 0 ;
			document.all("txtFromKRA").value="";
			document.all("txtToKRA").value="";
			document.all("txtFromKRABatch").value="";
			document.all("txtToKRABatch").value="";
			document.all("txtFromRefNo").value="";
			document.all("txtToRefNo").value="";
			document.all("txtFromInstID_Inst").value="";
			document.all("txtFromInstID_Inst").value="";
			document.all("txtToInstID_Inst").value="";
			document.all("txtBranch_Inst").value="";
			document.all("ckkComplete").checked=false;
			document.all("txtFromAcctID").value="";
			document.all("txtToAcctID").value="";
			document.all("txtBranch").value="";
			return ;
		}

		function submitMe()
		{
			var sErrors = "";
			var sFromDate = document.all("txtFromDate").value;
			var sToDate = document.all("txtToDate").value;
			var sFromBatch = document.all("txtBatchFrom").value;
			var sToBatch = document.all("txtBatchTo").value;
			var sFromClient = document.all("txtFromClient").value;
			var sToClient = document.all("txtToClient").value;
			var sFromInstID = document.all("txtInstIDFrom").value;
			var sToInstID = document.all("txtInstIDTo").value;
			var sFromDispatch = document.all("txtDispatchSrNo").value;
			var sToDispatch= document.all("txtDispatchSrNoTo").value;
			var sFromDrn = document.all("txtFromDRN").value;
			var sToDrn = document.all("txtToDRN").value;
			var sFromKRA = document.all("txtFromKRA").value;
			var sToKRA = document.all("txtToKRA").value;
			var sFromKRABatch = document.all("txtFromKRABatch").value;
			var sToKRABatch = document.all("txtToKRABatch").value;
			var sFromInstID2 = document.all("txtFromInstID_Inst").value;
			var sToInstID2 = document.all("txtToInstID_Inst").value;
			var sInput;
			
			if (((sFromBatch.length != 0) && (sToBatch.length == 0)) ||  ((sFromBatch.length == 0) && (sToBatch.length != 0)))
			{
				sErrors+="Enter valid Batch range"+"\n";
			}
			
			if (((sFromDate != "dd/mm/yyyy") && (sToDate == "dd/mm/yyyy")) ||  ((sFromDate == "dd/mm/yyyy") && (sToDate != "dd/mm/yyyy")))
			{
				sErrors+="Enter valid Date range"+"\n";
			}
			
			if (((sFromClient.length != 0) && (sToClient.length == 0)) ||  ((sFromClient.length == 0) && (sToClient.length != 0)))
			{
				sErrors+="Enter valid Client range"+"\n";
			}
			
			if (((sFromInstID.length != 0) && (sToInstID.length == 0)) ||  ((sFromInstID.length == 0) && (sToInstID.length != 0)))
			{
				sErrors+="Enter valid INST ID range"+"\n";
			}
			
			if (((sFromInstID2.length != 0) && (sToInstID2.length == 0)) ||  ((sFromInstID2.length == 0) && (sToInstID2.length != 0)))
			{
				sErrors+="Enter valid INST ID range"+"\n";
			}
			
			if (((sFromDispatch.length != 0) && (sToDispatch.length == 0)) ||  ((sFromDispatch.length == 0) && (sToDispatch.length != 0)))
			{
				sErrors+="Enter valid Dispatch No range"+"\n";
			}
			
			if (((sFromDrn.length != 0) && (sToDrn.length == 0)) ||  ((sFromDrn.length == 0) && (sToDrn.length != 0)))
			{
				sErrors+="Enter valid DRN range"+"\n";
			}
			
			if(sFromClient!="" && sToClient!="")
			{
				if(sFromClient * 1 > sToClient * 1)
					{
						sErrors+="From Client ID cannot be greater than Client ID"+"\n";	
					}	
			}
			
			if(sFromDispatch!="" && sToDispatch!="")
			{
				if(sFromDispatch * 1 > sToDispatch * 1)
					{
						sErrors+="From Dispatch NO cannot be greater than Dispatch NO"+"\n";	
					}	
			}
			
			
			if(sFromDrn!="" && sToDrn!="")
			{
				if(sFromDrn * 1 > sToDrn * 1)
					{
						sErrors+="From DRN cannot be greater than DRN"+"\n";	
					}	
			}
			
			if(sFromInstID2!="" &&  sToInstID2!="")
			{
				if(sFromInstID2 * 1 > sToInstID2 * 1)
					{
						sErrors+="From Inst Id cannot be greater than To Inst Id"+"\n";	
					}	
			}
			
			if(sFromBatch!="" && sToBatch!="")
			{
				if (sFromBatch * 1 > sToBatch * 1)
				{
					sErrors+="From Batch No cannot be greater than To Batch No"+"\n";
				}
			}
			
			if(sFromKRA!="" && sToKRA!="")
			{
				if(sFromKRA * 1 > sToKRA * 1)
					{
						sErrors+="From KRA No cannot be greater than To KRA"+"\n";	
					}	
			}
			
			if(sFromKRABatch!="" && sToKRABatch!="")
			{
				if (sFromKRABatch * 1 > sToKRABatch * 1)
				{
					sErrors+="From KRA Batch No cannot be greater than To KRA Batch No"+"\n";
				}
			}
			if(document.all("cmbReportType").value == "0" || document.all("cmbReportType").value == "4" || document.all("cmbReportType").value == "5" || document.all("cmbReportType").value == "21")
			{
				if(document.all("txtInstIDFrom").value=="" && document.all("txtInstIDTo").value=="" && document.all("txtISINNo").value=="" && document.all("txtFromDRN").value == "" && document.all("txtToDRN").value == "" && document.all("txtBatchFrom").value == "" && document.all("txtBatchTo").value == "" && document.all("txtDispatchSrNo").value == "" && document.all("txtDispatchSrNoTo").value == "" && document.all("txtFromDate").value == "dd/mm/yyyy" && document.all("txtToDate").value == "dd/mm/yyyy" && document.all("txtFromClient").value == "" && document.all("txtToClient").value == "")
				{
					sErrors+="Please insert atleast one search criteria"+"\n";
				}
			}
			
			if(document.all("cmbReportType").value == "1" || document.all("cmbReportType").value == "2" )
			{
				if(document.all("txtISINNo").value=="" && document.all("txtPendingDays").value=="" && document.all("txtReminderNo").value=="" && document.all("txtInstIDFrom").value=="" && document.all("txtInstIDTo").value=="" && document.all("txtFromDRN").value == "" && document.all("txtToDRN").value == "" && document.all("txtPendingDays").value == "" && document.all("txtReminderNo").value == "" && document.all("txtDispatchSrNo").value == "" && document.all("txtDispatchSrNoTo").value == "" && document.all("txtFromDate").value == "dd/mm/yyyy" && document.all("txtToDate").value == "dd/mm/yyyy" && document.all("txtFromClient").value == "" && document.all("txtToClient").value == "")
				{
					sErrors+="Please insert atleast one search criteria"+"\n";
				}
			}
			
			if(document.all("cmbReportType").value == "3")
			{
				if(document.all("txtISINNo").value=="" && document.all("txtFromDRN").value == "" &&
				 document.all("txtToDRN").value == "" && document.all("cmbStatus").value == "-1" && 
				 document.all("txtFromDate").value == "dd/mm/yyyy" && document.all("txtToDate").value == "dd/mm/yyyy" 
				 && document.all("txtFromClient").value == "" && document.all("txtToClient").value == "")
				{
					sErrors+="Please insert atleast one search criteria"+"\n";
				}			
			}
			
			/*
			if(document.all("txtToDRN").value == "")
			{
				sErrors+="DRN To cannot be empty"+"\n";
			}
			*/
			retVal = isDate(sFromDate,"dd/mm/yyyy") 
					&& isDate(sToDate,"dd/mm/yyyy");
			
			try
			{
				if((sFromDate != "dd/mm/yyyy") && (sToDate !="dd/mm/yyyy"))
				{
					var retValCompare = compareDates(sFromDate,sToDate);
					if(!retValCompare)
					{
					sErrors+="From Date is greater than To Date."+"\n";
					}
				}
			}
			catch(ex)
			{
				sErrors+="Invalid Date"+"\n";
			}

			//alert(document.all("cmbReportType").value);
			// alert(document.all("cmbStatus").value);
			if(sErrors=="")
				// Code For KRA dispatch letters
			{
			    
						if(document.all("cmbReportType").value == 18 || document.all("cmbReportType").value == 19)
						{
							var ExpType="";
							var Display="";
							ExpType=document.all("ExportType").value;
							var xml1="";
							var DOCUMENT_TYPE=document.all("cmbReportType").value;  
							var DISPATCH_MODE ="NULL"; 
							var COURIER_CODE ="NULL";   
							var KRA_ACK_ID_FROM="";  
							var KRA_ACK_ID_TO="";  
							var CSV_KRA_ACK_ID ="NULL";  
							var DISPATCH_SR_NO_FROM="";  
							var DISPATCH_SR_NO_TO=""; 
							var DISPATCH_DATE_FROM=""; 
							var DISPATCH_DATE_TO=""; 
							var BATCH_FROM="";
							var BATCH_TO="";
							var BO_REF_NO_FROM="";	
							var BO_REF_NO_TO="";
			
			
							if(document.all("txtFromKRABatch").value != "")
								BATCH_FROM=document.all("txtFromKRABatch").value;
							else
								BATCH_FROM="NULL";
								
							if(document.all("txtToKRABatch").value != "")
								BATCH_TO=document.all("txtToKRABatch").value;
							else
								BATCH_TO="NULL";
						
							if(document.all("txtFromRefNo").value != "")
								BO_REF_NO_FROM=document.all("txtFromRefNo").value;
							else
								BO_REF_NO_FROM="NULL";
								
							if(document.all("txtToRefNo").value != "")
								BO_REF_NO_TO=document.all("txtToRefNo").value;
							else
								BO_REF_NO_TO="NULL";
								
							if(document.all("txtFromKRA").value != "")
								KRA_ACK_ID_FROM=document.all("txtFromKRA").value;
							else
								KRA_ACK_ID_FROM="NULL";
								
							if(document.all("txtToKRA").value != "")
								KRA_ACK_ID_TO=document.all("txtToKRA").value;
							else
								KRA_ACK_ID_TO="NULL";
								
							if(document.all("txtDispatchSrNo").value != "")
								DISPATCH_SR_NO_FROM=document.all("txtDispatchSrNo").value;
							else
								DISPATCH_SR_NO_FROM="NULL";
								
							if(document.all("txtDispatchSrNoTo").value != "")
								DISPATCH_SR_NO_TO=document.all("txtDispatchSrNoTo").value;
							else
								DISPATCH_SR_NO_TO="NULL";
								
							if(document.all("txtFromDate").value != "dd/mm/yyyy")
								DISPATCH_DATE_FROM=document.all("txtFromDate").value;
							else
								DISPATCH_DATE_FROM="NULL";
								
							if(document.all("txtToDate").value != "dd/mm/yyyy")
								DISPATCH_DATE_TO=document.all("txtToDate").value;
							else
								DISPATCH_DATE_TO="NULL";
					
							Display=document.all("DisplayType").value;
							
							
							xml1 += "<REQUEST>";
							xml1 += "<REPORT REPORTNAME=\"XYZ\" EXPORTTYPE=\"";
							if(ExpType=="EXCEL")
							{
								ExpType="EXCELRECORD";
							}
							xml1 +=ExpType;
							xml1 +="\" RPTNAME=\"RPT_KYC_DispatchtLetters.rpt\">";
							xml1 += "<PARAMETERS>";
							
							xml1 += "<PARAM NAME=\"@DOCUMENT_TYPE\" VALUE=\"" + DOCUMENT_TYPE + "\" TYPE=\"INT\" SIZE=\"4\" />";
							xml1 += "<PARAM NAME=\"@KRA_ACK_ID_FROM\" VALUE=\"" + KRA_ACK_ID_FROM + "\" TYPE=\"STRING\" SIZE=\"16\" />";
							xml1 += "<PARAM NAME=\"@KRA_ACK_ID_TO\" VALUE=\"" + KRA_ACK_ID_TO + "\" TYPE=\"STRING\" SIZE=\"16\" />";
							xml1 += "<PARAM NAME=\"@CSV_KRA_ACK_ID\" VALUE=\"" + CSV_KRA_ACK_ID + "\" TYPE=\"STRING\" SIZE=\"8000\" />";
							xml1 += "<PARAM NAME=\"@BO_REF_NO_FROM\" VALUE=\"" + BO_REF_NO_FROM + "\" TYPE=\"STRING\" SIZE=\"35\" />";
							xml1 += "<PARAM NAME=\"@BO_REF_NO_TO\" VALUE=\"" + BO_REF_NO_TO + "\" TYPE=\"STRING\" SIZE=\"35\" />";
							xml1 += "<PARAM NAME=\"@DISPATCH_SR_NO_FROM\" VALUE=\"" + DISPATCH_SR_NO_FROM + "\" TYPE=\"INT\" SIZE=\"4\" />";
							xml1 += "<PARAM NAME=\"@DISPATCH_SR_NO_TO\" VALUE=\"" + DISPATCH_SR_NO_TO + "\" TYPE=\"INT\" SIZE=\"4\" />";
							xml1 += "<PARAM NAME=\"@BATCH_FROM\" VALUE=\"" + BATCH_FROM + "\" TYPE=\"INT\" SIZE=\"4\" />";
							xml1 += "<PARAM NAME=\"@BATCH_TO\" VALUE=\"" + BATCH_TO + "\" TYPE=\"INT\" SIZE=\"4\" />";
							xml1 += "<PARAM NAME=\"@DISPATCH_DATE_FROM\" VALUE=\"" + DISPATCH_DATE_FROM + "\" TYPE=\"DATETIME\" SIZE=\"4\" />";
							xml1 += "<PARAM NAME=\"@DISPATCH_DATE_TO\" VALUE=\"" + DISPATCH_DATE_TO + "\" TYPE=\"DATETIME\" SIZE=\"4\" />";
						
							xml1 += "</PARAMETERS>";
							xml1 += "<FORMULAFIELDS>";
							xml1 += "</FORMULAFIELDS>";
							xml1 += "<DISPLAYSETTING TYPE=\""+Display+"\" />";
							xml1 += "</REPORT>";
							xml1 += "</REQUEST>";
							// alert(xml1);
							document.all("Rptxml").value = escape(xml1);
							
							return true	;
				}
				else if(document.all("cmbReportType").value == "3")
				{
							var ExpType="";
							var Display="";
							ExpType=document.all("ExportType").value;
							var xml1="";
							var DOCUMENT_TYPE=document.all("cmbReportType").value;  
							var ISIN ="ALL"; 
							var DRN_FROM="-1";  
							var DRN_TO="-1";  
							var STATUS ="";  
							var DISPATCH_DATE_FROM=""; 
							var DISPATCH_DATE_TO=""; 
							
							if(document.all("txtISINNo").value != "")
								ISIN=document.all("txtISINNo").value;
							else
								ISIN="ALL";
								
							if(document.all("txtToKRABatch").value != "")
								BATCH_TO=document.all("txtToKRABatch").value;
							else
								BATCH_TO="NULL";
						
							if(document.all("txtFromDRN").value != "")
								DRN_FROM=document.all("txtFromDRN").value;
							else
								DRN_FROM="-1";
								
							if(document.all("txtToDRN").value != "")
								DRN_TO=document.all("txtToDRN").value;
							else
								DRN_TO="-1";
								
							if(document.all("cmbStatus").selectedIndex != 0)
							{
								STATUS=document.all("cmbStatus").value;
							}
							else
							{
								STATUS=-1;
							}
							
								
							if(document.all("txtFromDate").value != "dd/mm/yyyy")
								DISPATCH_DATE_FROM=document.all("txtFromDate").value;
							else
								DISPATCH_DATE_FROM="NULL";
								
							if(document.all("txtToDate").value != "dd/mm/yyyy")
								DISPATCH_DATE_TO=document.all("txtToDate").value;
							else
								DISPATCH_DATE_TO="NULL";
								
					
							Display=document.all("DisplayType").value;
							
							
							xml1 += "<REQUEST>";
							xml1 += "<REPORT REPORTNAME=\"XYZ\" EXPORTTYPE=\"";
							if(ExpType=="EXCEL")
							{
								ExpType="EXCELRECORD";
							}
							xml1 +=ExpType;
							xml1 +="\" RPTNAME=\"RPT_DTS_DematStatusDetails.rpt\">";
							xml1 += "<PARAMETERS>";
							
							xml1 += "<PARAM NAME=\"@ISIN\" VALUE=\"" + ISIN + "\" TYPE=\"STRING\" SIZE=\"12\" />";
							xml1 += "<PARAM NAME=\"@FROM_DATE\" VALUE=\"" + DISPATCH_DATE_FROM + "\" TYPE=\"DATETIME\" SIZE=\"4\" />";
							xml1 += "<PARAM NAME=\"@TO_DATE\" VALUE=\"" + DISPATCH_DATE_TO + "\" TYPE=\"DATETIME\" SIZE=\"4\" />";
							xml1 += "<PARAM NAME=\"@FROM_DRN\" VALUE=\"" + DRN_FROM + "\" TYPE=\"INT\" SIZE=\"4\" />";
							xml1 += "<PARAM NAME=\"@TO_DRN\" VALUE=\"" + DRN_TO + "\" TYPE=\"INT\" SIZE=\"4\" />";
							xml1 += "<PARAM NAME=\"@STATUS\" VALUE=\"" + STATUS + "\" TYPE=\"INT\" SIZE=\"4\" />";
							xml1 += "</PARAMETERS>";
							xml1 += "<FORMULAFIELDS>";
							xml1 += "</FORMULAFIELDS>";
							xml1 += "<DISPLAYSETTING TYPE=\""+Display+"\" />";
							xml1 += "</REPORT>";
							xml1 += "</REQUEST>";
							document.all("Rptxml").value = escape(xml1);
							//alert(xml1);
						return true;	
				}
				else if (document.all("cmbReportType").value == 0 || document.all("cmbReportType").value == 1 || document.all("cmbReportType").value == 2 || document.all("cmbReportType").value == 4 || document.all("cmbReportType").value == 10 || document.all("cmbReportType").value == 11 || document.all("cmbReportType").value == 12 || document.all("cmbReportType").value == 21 || document.all("cmbReportType").value == 23 || document.all("cmbReportType").value == 24 || document.all("cmbReportType").value == 26 || document.all("cmbReportType").value == 27 || document.all("cmbReportType").value == 28 || document.all("cmbReportType").value == 29 || document.all("cmbReportType").value==30)
				{
					 
							var ExpType="";
							var Display="";
							ExpType=document.all("ExportType").value;
							var xml1="";
							var ISIN ="ALL"; 
							var DRN_FROM="-1";  
							var DRN_TO="-1";  
							var INST_ID_FROM ="";  
							var INST_ID_TO ="";  
							var INST_ID_FROM_INST ="";  
							var INST_ID_TO_INST =""; 
							var DISPATCH_SRNO_FROM ="";  
							var DISPATCH_SRNO_TO ="";  
							var DISPATCH_DATE_FROM=""; 
							var DISPATCH_DATE_TO=""; 
							var FROM_BATCH=""; 
							var TO_BATCH=""; 
							var ISCC=""; 
							var ISCOMPLETEREC=""; 
							var ISMF=""; 
							var PENDING_DAYS="-1"; 
							var REMINDER_NO="-1";
							var FROM_CLIENTID="-1";
							var TO_CLIENTID="-1";
							var FROM_ACCT_ID="-1";
							var TO_ACCT_ID="-1";
							var BRANCH="-1";
							var BRANCH_INST="-1";
							var INST_TYPE="ALL";
							var DOCUMENT_TYPE=0;  
				 
							if(document.all("cmbReportType").value=="0")
								DOCUMENT_TYPE=2;
							if(document.all("cmbReportType").value=="21")
								DOCUMENT_TYPE=21;
							if(document.all("cmbReportType").value=="1")
								DOCUMENT_TYPE=3;
							if(document.all("cmbReportType").value=="2")
								DOCUMENT_TYPE=4;
							if(document.all("cmbReportType").value=="4")
								DOCUMENT_TYPE=5;
							if(document.all("cmbReportType").value=="28")
								DOCUMENT_TYPE=28;	
							if(document.all("cmbReportType").value=="10")
								DOCUMENT_TYPE=10;
							if(document.all("cmbReportType").value=="11")
								DOCUMENT_TYPE=11;
							if(document.all("cmbReportType").value=="12")
								DOCUMENT_TYPE=12;
							if(document.all("cmbReportType").value=="29")
								DOCUMENT_TYPE=29;
							if(document.all("cmbReportType").value=="23")
								DOCUMENT_TYPE=23;
							if(document.all("cmbReportType").value=="24")
								DOCUMENT_TYPE=24;
							if(document.all("cmbReportType").value=="26")
								DOCUMENT_TYPE=26;
							if(document.all("cmbReportType").value=="27")
							    DOCUMENT_TYPE = 27;
							if (document.all("cmbReportType").value == "30")
							    DOCUMENT_TYPE = 30;
										
							if(document.all("txtISINNo").value != "")
								ISIN=document.all("txtISINNo").value;
							else
								ISIN="ALL";
								
							if(document.all("txtFromDRN").value != "")
								DRN_FROM=document.all("txtFromDRN").value;
							else
								DRN_FROM="-1";
								
							if(document.all("txtToDRN").value != "")
								DRN_TO=document.all("txtToDRN").value;
							else
								DRN_TO="-1";
								
					
							if(document.all("txtFromDate").value != "dd/mm/yyyy")
								DISPATCH_DATE_FROM=document.all("txtFromDate").value;
							else
								DISPATCH_DATE_FROM="NULL";
								
							if(document.all("txtToDate").value != "dd/mm/yyyy")
								DISPATCH_DATE_TO=document.all("txtToDate").value;
							else
								DISPATCH_DATE_TO="NULL";
								
							if(document.all("txtInstIDFrom").value != "")
								INST_ID_FROM=document.all("txtInstIDFrom").value;
							else
								INST_ID_FROM="-1";
								
							if(document.all("txtInstIDTo").value != "")
								INST_ID_TO=document.all("txtInstIDTo").value;
							else
								INST_ID_TO="-1";
				 
							if(document.all("txtFromInstID_Inst").value != "")
								INST_ID_FROM_INST=document.all("txtFromInstID_Inst").value;
							else
								INST_ID_FROM_INST="-1";
								
							if(document.all("txtToInstID_Inst").value != "")
								INST_ID_TO_INST=document.all("txtToInstID_Inst").value;
							else
								INST_ID_TO_INST="-1";
								
							if(document.all("txtDispatchSrNo").value != "")
								DISPATCH_SRNO_FROM=document.all("txtDispatchSrNo").value;
							else
								DISPATCH_SRNO_FROM="-1";
								
							if(document.all("txtDispatchSrNoTo").value != "")
								DISPATCH_SRNO_TO=document.all("txtDispatchSrNoTo").value;
							else
								DISPATCH_SRNO_TO="-1";
		
							if(document.all("txtFromClient").value != "")
								FROM_CLIENTID=document.all("txtDpId1").value +''+ document.all("txtFromClient").value;
							else
								FROM_CLIENTID="-1";
								
							if(document.all("txtToClient").value != "")
								TO_CLIENTID=document.all("txtDpId2").value +''+ document.all("txtToClient").value;
							else
								TO_CLIENTID="-1";
		 	
							if(document.all("txtBatchFrom").value != "")
								FROM_BATCH=document.all("txtBatchFrom").value;
							else
								FROM_BATCH="-1";
								
							if(document.all("txtBatchTo").value != "")
								TO_BATCH=document.all("txtBatchTo").value;
							else
								TO_BATCH="-1";
								
							if(document.all("txtPendingDays").value != "")
								PENDING_DAYS=document.all("txtPendingDays").value;
							else
								PENDING_DAYS="-1";
								
							if(document.all("txtReminderNo").value != "")
								REMINDER_NO=document.all("txtReminderNo").value;
							else
								REMINDER_NO="-1";
								
						if(DOCUMENT_TYPE==2 || DOCUMENT_TYPE==3 || DOCUMENT_TYPE==4)
						{
							if(document.all("optMainLetter").checked == true)
								ISCC= "M";
							else
								ISCC="C";
						}
						else
						{
							if(document.all("chkPrintCC").checked == true)
								ISCC= "Y";
							else
								ISCC="N";
						}
						
							if(document.all("ckkComplete").checked == true)
								ISCOMPLETEREC="1";
							else
								ISCOMPLETEREC="0";
							
							if(document.all("chkMF").checked == true)
								ISMF="Y";
							else
								ISMF="N";
								
							if(document.all("txtFromAcctID").value != "")
								FROM_ACCT_ID=document.all("txtFromAcctID").value;
							else
								FROM_ACCT_ID="-1";
							
							if(document.all("txtToAcctID").value != "")
								TO_ACCT_ID=document.all("txtToAcctID").value;
							else
								TO_ACCT_ID="-1";
							
							if(document.all("txtBranch").value != "")
								BRANCH=document.all("txtBranch").value;
							else
								BRANCH="-1";
							
							if(document.all("txtBranch_Inst").value != "")
								BRANCH_INST=document.all("txtBranch_Inst").value;
							else
								BRANCH_INST="-1";
							
							/*if(document.all("lstDocumentType").value != "0")
								INST_TYPE=document.all("lstDocumentType").value;
							else
							*/
							INST_TYPE="All";					
						
							Display=document.all("DisplayType").value;
							
					
							xml1 += "<REQUEST>";
							xml1 += "<REPORT REPORTNAME=\"XYZ\" EXPORTTYPE=\"";
							if(ExpType=="EXCEL")
							{
								ExpType="EXCELRECORD";
							}
							xml1 +=ExpType;
							
							if(DOCUMENT_TYPE=="2")
							{
								xml1 +="\" RPTNAME=\"RPT_DTS_RTALetterForDematRequest.rpt\">";
							}
							if(DOCUMENT_TYPE=="21")
							{
								xml1 +="\" RPTNAME=\"RPT_DTS_RTALetterForRematRequest.rpt\">";
							}
							if(DOCUMENT_TYPE=="3")
							{
								xml1 +="\" RPTNAME=\"RPT_DTS_RTAFollowupLetterForDematRequest.rpt\">";
							}
							if(DOCUMENT_TYPE=="4")
							{
								xml1 +="\" RPTNAME=\"RPT_DTS_RTAFollowupLetterForDematRejections.rpt\">";
							}
							if(DOCUMENT_TYPE=="5")
							{
								xml1 +="\" RPTNAME=\"RPT_DTS_ClientLetterForDematRejection.rpt\">";
							}
							if(DOCUMENT_TYPE=="28")
							{
								xml1 +="\" RPTNAME=\"RPT_DTS_ClientLetterForRematRejection.rpt\">";
							}
							if(DOCUMENT_TYPE=="10")
							{
								xml1 +="\" RPTNAME=\"RPT_DTS_ClientLetterForAcctRejection.rpt\">";
							}
							if(DOCUMENT_TYPE=="11")
							{
								xml1 +="\" RPTNAME=\"RPT_DTS_ClientLetterForInstRejection.rpt\">";
							}
							if(DOCUMENT_TYPE=="12")
							{
								xml1 +="\" RPTNAME=\"RPT_DTS_Dispatch_Slip_Books.rpt\">";
							}
							if(DOCUMENT_TYPE=="29")
							{
								xml1 +="\" RPTNAME=\"RPT_DTS_Dispatch_Slip_Books_Requisition_Rejection.rpt\">";
							}
							if(DOCUMENT_TYPE=="23")
							{
								xml1 +="\" RPTNAME=\"RPT_DTS_ClientLetterForCounterRejection.rpt\">";
							}
							if(DOCUMENT_TYPE=="24")
							{
								xml1 +="\" RPTNAME=\"RPT_DTS_RTAFollowupLetterForRematRequest.rpt\">";
							}
							if(DOCUMENT_TYPE=="26")
							{
								xml1 +="\" RPTNAME=\"RPT_COVERINGLETTERFOR_PLEDGE_SETUP_REQUEST.rpt\">";
							}
							if(DOCUMENT_TYPE=="27")
							{
								xml1 +="\" RPTNAME=\"RPT_COVERINGLETTERFOR_UNPLEDGE_SETUP_REQUEST.rpt\">";
							}
							if (DOCUMENT_TYPE == "30")
							{
							    xml1 += "\" RPTNAME=\"RPT_DTS_RTALetterForMinortoMajor.rpt\">";
							}
							xml1 += "<PARAMETERS>";
 
							if(DOCUMENT_TYPE =="2" || DOCUMENT_TYPE =="3" || DOCUMENT_TYPE =="4" || DOCUMENT_TYPE =="5" || DOCUMENT_TYPE =="28") 
							{ 
								xml1 += "<PARAM NAME=\"@DOCUMENT_TYPE\" VALUE=\"" + DOCUMENT_TYPE + "\" TYPE=\"INT\" SIZE=\"4\" />";
								xml1 += "<PARAM NAME=\"@ISIN\" VALUE=\"" + ISIN + "\" TYPE=\"STRING\" SIZE=\"12\" />";
								xml1 += "<PARAM NAME=\"@FROM_DATE\" VALUE=\"" + DISPATCH_DATE_FROM + "\" TYPE=\"DATETIME\" SIZE=\"4\" />";
								xml1 += "<PARAM NAME=\"@TO_DATE\" VALUE=\"" + DISPATCH_DATE_TO + "\" TYPE=\"DATETIME\" SIZE=\"4\" />";
								xml1 += "<PARAM NAME=\"@FROM_DRN\" VALUE=\"" + DRN_FROM + "\" TYPE=\"INT\" SIZE=\"4\" />";
								xml1 += "<PARAM NAME=\"@TO_DRN\" VALUE=\"" + DRN_TO + "\" TYPE=\"INT\" SIZE=\"4\" />";
								xml1 += "<PARAM NAME=\"@FROM_DISP_SR_NO\" VALUE=\"" + DISPATCH_SRNO_FROM + "\" TYPE=\"INT\" SIZE=\"4\" />";
								xml1 += "<PARAM NAME=\"@TO_DISP_SR_NO\" VALUE=\"" + DISPATCH_SRNO_TO + "\" TYPE=\"INT\" SIZE=\"4\" />";
								xml1 += "<PARAM NAME=\"@ISCC\" VALUE=\"" + ISCC + "\" TYPE=\"CHAR\" SIZE=\"1\" />";
								xml1 += "<PARAM NAME=\"@ISCOMPLETEREC\" VALUE=\"" + ISCOMPLETEREC + "\" TYPE=\"INT\" SIZE=\"4\" />";
								xml1 += "<PARAM NAME=\"@ISMF\" VALUE=\"" + ISMF + "\" TYPE=\"STRING\" SIZE=\"1\" />";
								
							}
							if(DOCUMENT_TYPE =="21" || DOCUMENT_TYPE =="24") //For Remat
							{ 
								xml1 += "<PARAM NAME=\"@DOCUMENT_TYPE\" VALUE=\"" + DOCUMENT_TYPE + "\" TYPE=\"INT\" SIZE=\"4\" />";
								xml1 += "<PARAM NAME=\"@ISIN\" VALUE=\"" + ISIN + "\" TYPE=\"STRING\" SIZE=\"12\" />";
								xml1 += "<PARAM NAME=\"@FROM_DATE\" VALUE=\"" + DISPATCH_DATE_FROM + "\" TYPE=\"DATETIME\" SIZE=\"4\" />";
								xml1 += "<PARAM NAME=\"@TO_DATE\" VALUE=\"" + DISPATCH_DATE_TO + "\" TYPE=\"DATETIME\" SIZE=\"4\" />";
								xml1 += "<PARAM NAME=\"@FROM_RRN\" VALUE=\"" + DRN_FROM + "\" TYPE=\"INT\" SIZE=\"4\" />";
								xml1 += "<PARAM NAME=\"@TO_RRN\" VALUE=\"" + DRN_TO + "\" TYPE=\"INT\" SIZE=\"4\" />";
								xml1 += "<PARAM NAME=\"@FROM_DISP_SR_NO\" VALUE=\"" + DISPATCH_SRNO_FROM + "\" TYPE=\"INT\" SIZE=\"4\" />";
								xml1 += "<PARAM NAME=\"@TO_DISP_SR_NO\" VALUE=\"" + DISPATCH_SRNO_TO + "\" TYPE=\"INT\" SIZE=\"4\" />";
								xml1 += "<PARAM NAME=\"@ISCC\" VALUE=\"" + ISCC + "\" TYPE=\"CHAR\" SIZE=\"1\" />";
								xml1 += "<PARAM NAME=\"@ISCOMPLETEREC\" VALUE=\"" + ISCOMPLETEREC + "\" TYPE=\"INT\" SIZE=\"4\" />";
								xml1 += "<PARAM NAME=\"@ISMF\" VALUE=\"" + ISMF + "\" TYPE=\"STRING\" SIZE=\"1\" />";
							}
							if(DOCUMENT_TYPE=="5" || DOCUMENT_TYPE=="2" || DOCUMENT_TYPE=="3" || DOCUMENT_TYPE=="4" || DOCUMENT_TYPE =="21" || DOCUMENT_TYPE =="24" || DOCUMENT_TYPE =="28")
							{ 
								xml1 += "<PARAM NAME=\"@FROM_BATCH\" VALUE=\"" + FROM_BATCH + "\" TYPE=\"INT\" SIZE=\"4\" />";
								xml1 += "<PARAM NAME=\"@TO_BATCH\" VALUE=\"" + TO_BATCH + "\" TYPE=\"INT\" SIZE=\"4\" />";
								xml1 += "<PARAM NAME=\"@FROM_INSTID\" VALUE=\"" + INST_ID_FROM + "\" TYPE=\"STRING\" SIZE=\"14\" />";
								xml1 += "<PARAM NAME=\"@TO_INSTID\" VALUE=\"" + INST_ID_TO + "\" TYPE=\"STRING\" SIZE=\"14\" />";
							}
							if(DOCUMENT_TYPE=="3" || DOCUMENT_TYPE=="4")
							{
								xml1 += "<PARAM NAME=\"@PENDING_DAYS\" VALUE=\"" + PENDING_DAYS + "\" TYPE=\"INT\" SIZE=\"4\" />";
								xml1 += "<PARAM NAME=\"@REMINDER_NO\" VALUE=\"" + REMINDER_NO + "\" TYPE=\"INT\" SIZE=\"4\" />";
							} 
							if(DOCUMENT_TYPE=="5" )
							{
								xml1 += "<PARAM NAME=\"@FROM_BATCH\" VALUE=\"" + FROM_BATCH + "\" TYPE=\"INT\" SIZE=\"4\" />";
								xml1 += "<PARAM NAME=\"@TO_BATCH\" VALUE=\"" + TO_BATCH + "\" TYPE=\"INT\" SIZE=\"4\" />";
								xml1 += "<PARAM NAME=\"@FROM_INSTID\" VALUE=\"" + INST_ID_FROM + "\" TYPE=\"STRING\" SIZE=\"14\" />";
								xml1 += "<PARAM NAME=\"@TO_INSTID\" VALUE=\"" + INST_ID_TO + "\" TYPE=\"STRING\" SIZE=\"14\" />";
							} 
							if(DOCUMENT_TYPE=="10")
							{	
								xml1 += "<PARAM NAME=\"@DOCUMENT_TYPE\" VALUE=\"" + DOCUMENT_TYPE + "\" TYPE=\"INT\" SIZE=\"4\" />";
								xml1 += "<PARAM NAME=\"@FROM_DISP_SR_NO\" VALUE=\"" + DISPATCH_SRNO_FROM + "\" TYPE=\"INT\" SIZE=\"4\" />";
								xml1 += "<PARAM NAME=\"@TO_DISP_SR_NO\" VALUE=\"" + DISPATCH_SRNO_TO + "\" TYPE=\"INT\" SIZE=\"4\" />";
								xml1 += "<PARAM NAME=\"@FROM_DATE\" VALUE=\"" + DISPATCH_DATE_FROM + "\" TYPE=\"DATETIME\" SIZE=\"4\" />";
								xml1 += "<PARAM NAME=\"@TO_DATE\" VALUE=\"" + DISPATCH_DATE_TO + "\" TYPE=\"DATETIME\" SIZE=\"4\" />";
								xml1 += "<PARAM NAME=\"@FROM_ACCT_ID\" VALUE=\"" + FROM_ACCT_ID + "\" TYPE=\"STRING\" SIZE=\"14\" />";
								xml1 += "<PARAM NAME=\"@TO_ACCT_ID\" VALUE=\"" + TO_ACCT_ID + "\" TYPE=\"STRING\" SIZE=\"14\" />";
								xml1 += "<PARAM NAME=\"@BRANCH\" VALUE=\"" + BRANCH + "\" TYPE=\"CHAR\" SIZE=\"6\" />";
							}
							
							if (DOCUMENT_TYPE == "30") {
							    xml1 += "<PARAM NAME=\"@DOCUMENT_TYPE\" VALUE=\"" + DOCUMENT_TYPE + "\" TYPE=\"INT\" SIZE=\"4\" />";
							    xml1 += "<PARAM NAME=\"@FROM_DISPATCH_SERIAL_NO\" VALUE=\"" + DISPATCH_SRNO_FROM + "\" TYPE=\"INT\" SIZE=\"4\" />";
							    xml1 += "<PARAM NAME=\"@TO_DISPATCH_SERIAL_NO\" VALUE=\"" + DISPATCH_SRNO_TO + "\" TYPE=\"INT\" SIZE=\"4\" />";
							    xml1 += "<PARAM NAME=\"@FROM_DATE\" VALUE=\"" + DISPATCH_DATE_FROM + "\" TYPE=\"DATETIME\" SIZE=\"4\" />";
							    xml1 += "<PARAM NAME=\"@TO_DATE\" VALUE=\"" + DISPATCH_DATE_TO + "\" TYPE=\"DATETIME\" SIZE=\"4\" />";
							    xml1 += "<PARAM NAME=\"@FROM_CLIENT_ID\" VALUE=\"" + FROM_ACCT_ID + "\" TYPE=\"STRING\" SIZE=\"14\" />";
							    xml1 += "<PARAM NAME=\"@TO_CLIENT_ID\" VALUE=\"" + TO_ACCT_ID + "\" TYPE=\"STRING\" SIZE=\"14\" />";
							    xml1 += "<PARAM NAME=\"@BRANCH_CODE\" VALUE=\"" + BRANCH + "\" TYPE=\"CHAR\" SIZE=\"6\" />";
							}
							if(DOCUMENT_TYPE=="11" || DOCUMENT_TYPE=="23")
							{	
								xml1 += "<PARAM NAME=\"@DOCUMENT_TYPE\" VALUE=\"" + DOCUMENT_TYPE + "\" TYPE=\"INT\" SIZE=\"4\" />";
								xml1 += "<PARAM NAME=\"@FROM_DISP_SR_NO\" VALUE=\"" + DISPATCH_SRNO_FROM + "\" TYPE=\"INT\" SIZE=\"4\" />";
								xml1 += "<PARAM NAME=\"@TO_DISP_SR_NO\" VALUE=\"" + DISPATCH_SRNO_TO + "\" TYPE=\"INT\" SIZE=\"4\" />";
								xml1 += "<PARAM NAME=\"@FROM_DATE\" VALUE=\"" + DISPATCH_DATE_FROM + "\" TYPE=\"DATETIME\" SIZE=\"4\" />";
								xml1 += "<PARAM NAME=\"@TO_DATE\" VALUE=\"" + DISPATCH_DATE_TO + "\" TYPE=\"DATETIME\" SIZE=\"4\" />";
								xml1 += "<PARAM NAME=\"@BRANCH\" VALUE=\"" + BRANCH_INST + "\" TYPE=\"CHAR\" SIZE=\"6\" />";
								xml1 += "<PARAM NAME=\"@FROM_INSTID\" VALUE=\"" + INST_ID_FROM_INST + "\" TYPE=\"STRING\" SIZE=\"14\" />";
								xml1 += "<PARAM NAME=\"@TO_INSTID\" VALUE=\"" + INST_ID_TO_INST + "\" TYPE=\"STRING\" SIZE=\"14\" />";
								xml1 += "<PARAM NAME=\"@INST_TYPE\" VALUE=\"" + INST_TYPE + "\" TYPE=\"CHAR\" SIZE=\"3\" />";
							}
							if(DOCUMENT_TYPE=="12" || DOCUMENT_TYPE=="29")
							{
								xml1 += "<PARAM NAME=\"@DOCUMENT_TYPE\" VALUE=\"" + DOCUMENT_TYPE + "\" TYPE=\"INT\" SIZE=\"4\" />";
								xml1 += "<PARAM NAME=\"@FROM_DATE\" VALUE=\"" + DISPATCH_DATE_FROM + "\" TYPE=\"DATETIME\" SIZE=\"4\" />";
								xml1 += "<PARAM NAME=\"@TO_DATE\" VALUE=\"" + DISPATCH_DATE_TO + "\" TYPE=\"DATETIME\" SIZE=\"4\" />";
								xml1 += "<PARAM NAME=\"@FROM_DISP_SR_NO\" VALUE=\"" + DISPATCH_SRNO_FROM + "\" TYPE=\"INT\" SIZE=\"4\" />";
								xml1 += "<PARAM NAME=\"@TO_DISP_SR_NO\" VALUE=\"" + DISPATCH_SRNO_TO + "\" TYPE=\"INT\" SIZE=\"4\" />";
								xml1 += "<PARAM NAME=\"@FROM_CLIENT_ID\" VALUE=\"" + FROM_CLIENTID + "\" TYPE=\"STRING\" SIZE=\"16\" />";
								xml1 += "<PARAM NAME=\"@TO_CLIENT_ID\" VALUE=\"" + TO_CLIENTID + "\" TYPE=\"STRING\" SIZE=\"16\" />";
								xml1 += "<PARAM NAME=\"@CALLERCONTEXT\" VALUE=\"" + "NULL" + "\" TYPE=\"INT\" SIZE=\"4\" />";
							} 
							if(DOCUMENT_TYPE =="26" || DOCUMENT_TYPE =="27") //For Pledge and Unpledge setup request
							{ 
								xml1 += "<PARAM NAME=\"@DOCUMENT_TYPE\" VALUE=\"" + DOCUMENT_TYPE + "\" TYPE=\"INT\" SIZE=\"4\" />";
								xml1 += "<PARAM NAME=\"@FROM_DATE\" VALUE=\"" + DISPATCH_DATE_FROM + "\" TYPE=\"DATETIME\" SIZE=\"4\" />";
								xml1 += "<PARAM NAME=\"@TO_DATE\" VALUE=\"" + DISPATCH_DATE_TO + "\" TYPE=\"DATETIME\" SIZE=\"4\" />";
								xml1 += "<PARAM NAME=\"@FROM_DISP_SR_NO\" VALUE=\"" + DISPATCH_SRNO_FROM + "\" TYPE=\"INT\" SIZE=\"4\" />";
								xml1 += "<PARAM NAME=\"@TO_DISP_SR_NO\" VALUE=\"" + DISPATCH_SRNO_TO + "\" TYPE=\"INT\" SIZE=\"4\" />";
								xml1 += "<PARAM NAME=\"@ISIN\" VALUE=\"" + ISIN + "\" TYPE=\"STRING\" SIZE=\"12\" />";
								xml1 += "<PARAM NAME=\"@FROM_INSTID\" VALUE=\"" + INST_ID_FROM + "\" TYPE=\"STRING\" SIZE=\"14\" />";
								xml1 += "<PARAM NAME=\"@TO_INSTID\" VALUE=\"" + INST_ID_TO + "\" TYPE=\"STRING\" SIZE=\"14\" />";
								xml1 += "<PARAM NAME=\"@FROM_PLEDGE_NO\" VALUE=\"" + DRN_FROM + "\" TYPE=\"INT\" SIZE=\"4\" />";
								xml1 += "<PARAM NAME=\"@TO_PLEDGE_NO\" VALUE=\"" + DRN_TO + "\" TYPE=\"INT\" SIZE=\"4\" />";
								xml1 += "<PARAM NAME=\"@FROM_BATCH_NO\" VALUE=\"" + FROM_BATCH + "\" TYPE=\"INT\" SIZE=\"4\" />";
								xml1 += "<PARAM NAME=\"@TO_BATCH_NO\" VALUE=\"" + TO_BATCH + "\" TYPE=\"INT\" SIZE=\"4\" />";
							}
							if(DOCUMENT_TYPE=="2" || DOCUMENT_TYPE=="3" || DOCUMENT_TYPE=="4" || DOCUMENT_TYPE=="5" || DOCUMENT_TYPE=="23" || DOCUMENT_TYPE=="26" || DOCUMENT_TYPE=="27" || DOCUMENT_TYPE=="21" || DOCUMENT_TYPE =="28")
							{
								xml1 += "<PARAM NAME=\"@CALLERCONTEXT\" VALUE=\"" + "NULL" + "\" TYPE=\"INT\" SIZE=\"4\" />";
								xml1 += "<PARAM NAME=\"@FROM_CLIENTID\" VALUE=\"" + FROM_CLIENTID + "\" TYPE=\"STRING\" SIZE=\"16\" />";
								xml1 += "<PARAM NAME=\"@TO_CLIENTID\" VALUE=\"" + TO_CLIENTID + "\" TYPE=\"STRING\" SIZE=\"16\" />";
							}
							
							xml1 += "</PARAMETERS>";
							xml1 += "<FORMULAFIELDS>";
							xml1 += "</FORMULAFIELDS>";
							xml1 += "<DISPLAYSETTING TYPE=\""+Display+"\" />";
							xml1 += "</REPORT>";
							xml1 += "</REQUEST>";							
							document.all("Rptxml").value = escape(xml1);
							
						return true;	
				}
				else
				{
					
					return true;
				}
				}
			else
			{
				alert(sErrors);
				return false;
			}
		}
		function configOnclick() 
		{
		
			if(document.all("chkTextFile").checked==true)
			{
				var oArg = new Object();		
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
				oArg.colPerLineMax = 130; 
				oArg.linesPerPageMax = 75;				
				oArg.topMarginMax  = 15;			
				
				oArg.leftMarginMax = 15;													
				oArg.bottomMarginMax = 11 ;
				oArg.RightMarginMax = 15;
			
			 //min value 
				oArg.colPerLineMin = 80; 
				oArg.linesPerPageMin = 75;				
				oArg.topMarginMin  = 0;					 
			     //new 
				oArg.leftMarginMin = 0;													
				oArg.bottomMarginMin= 0 ;
				oArg.RightMarginMin = 0;	
							
				var oRetValue = window.showModalDialog("../../core/POP_RPT_Config.aspx",oArg,"dialogWidth:400px;dialogHeight:300px");		  								
				SetReportConfig(oRetValue);	
				document.all("DisplayType").value=oRetValue.DisplayType;
				
				}
				else
				{
					var oArg = new Object();
					var oArgType= new Object();	
					
						oArgType.ExportType=document.all("ExportType").value;
						var oReturnValue= window.showModalDialog("../../nsdl/RPT_ExportType.aspx",oArgType,"dialogWidth:400px;dialogHeight:300px");
						//SetReportConfig(oRetValue);
						//SetReportConfig(oReturnValue);
						//SetReportTypeConfig(oReturnValue);
						
						document.all("ExportType").value= oReturnValue.ExportType;
						document.all("DisplayType").value= oReturnValue.Download;
				}
		}
		
 	/*	function submitMe()
			{
			 
				var retVal = false;
				var sFromDate = document.all("txtFromDate").value;
				var sToDate = document.all("txtToDate").value;

				if(sFromDate == "dd/mm/yyyy") 
				{
					//alert("Enter From Date")
					retVal=false;
				}
				if(sFromDate == "dd/mm/yyyy") 
				{
					//alert("Enter To Date")
					retVal=false;
				}
				
				if(
				retVal = isDate(sFromDate,"dd/MM/yyyy") 
					&& isDate(sToDate,"dd/MM/yyyy");
					
				if(!retVal) 
				{
					alert("Enter valid date range")
				}
				if(retVal) 
				{
				var retValCompare = compareDates(sFromDate,sToDate);
					if(!retValCompare)
					{
					alert("Error, From Date is greater than To Date.");
					return(retValCompare);
					}
				}
				
				return(retVal);

			}*/
	function cmbReportType_onchange() 
	{  
		switch(document.all("cmbReportType").value)  
		{
		case "0":
			document.all("pnlISIN").style.display="block";		
			document.all("pnlDRN").style.display="block";
			document.all("txtBatchFrom").readOnly=false;
			document.all("txtBatchTo").readOnly=false;
			document.all("pnlBatch").style.display="block";		 
			document.all("pnlDispSrNo").style.display="block";
			document.all("pnlInstId").style.display="block"; 
			document.all("pnlPendingDays").style.display="none";  
			document.all("pnlRemNo").style.display="none";  
			document.all("pnlStatus").style.display="none";  
			document.all("pnlClient").style.display="none"; 
			document.all("chkMF").disabled=false;
			document.all("pnlKRA").style.display="none";
			document.all("pnlKRABatch").style.display="none";
			document.all("chkTextFile").checked=false;
			document.all("chkTextFile").disabled=true;
			document.all("chkPrintCC").style.display="none";
			document.all("lblPrintCCOnyl").innerText="";
			document.all("pnlAcctID").style.display="none";
			document.all("pnlInstInfo").style.display="none";
			document.all("pnlInstType").style.display="none";
			document.all("lblDateFrom").innerText="Disp Entry On From";
			document.all("lblPrintMainLetter").innerText="Print Main Letter";
			document.all("lblPrintCCLetter").innerText="Print CC Letter";
			document.all("optMainLetter").style.display="inline";
			document.all("lblPrintMainLetter").style.display="inline";
			document.all("optCCLetter").style.display="inline";
			document.all("lblPrintCCLetter").style.display="inline";
			document.all("ckkComplete").style.display="none";
			document.all("lblDRNRRN").innerText="DRN From";
			break;
		case "21":
			document.all("pnlISIN").style.display="block";		
			document.all("pnlDRN").style.display="block";
			document.all("txtBatchFrom").readOnly=false;
			document.all("txtBatchTo").readOnly=false;
			document.all("pnlBatch").style.display="block";		 
			document.all("pnlDispSrNo").style.display="block";
			document.all("pnlInstId").style.display="block"; 
			document.all("pnlPendingDays").style.display="none";  
			document.all("pnlRemNo").style.display="none";  
			document.all("pnlStatus").style.display="none";  
			document.all("chkPrintCC").disabled=false;   
			document.all("pnlClient").style.display="none"; 
			document.all("chkMF").disabled=false;
			document.all("pnlKRA").style.display="none";
			document.all("pnlKRABatch").style.display="none";
			document.all("chkTextFile").checked=false;
			document.all("chkTextFile").disabled=true;
			document.all("chkPrintCC").disabled=false;
			document.all("chkPrintCC").style.display="inline";
			document.all("lblPrintCCOnyl").innerText="Print CC Only";
			document.all("pnlAcctID").style.display="none";
			document.all("pnlInstInfo").style.display="none";
			document.all("pnlInstType").style.display="none";
			document.all("lblDateFrom").innerText="Disp Entry On From";
			document.all("optMainLetter").style.display="none";
			document.all("lblPrintMainLetter").style.display="none";
			document.all("optCCLetter").style.display="none";
			document.all("lblPrintCCLetter").style.display="none";
			document.all("lblPrintMainLetter").innerText="";
			document.all("lblPrintCCLetter").innerText="";
			document.all("ckkComplete").style.display="none";
			document.all("lblDRNRRN").innerText="RRN From";
			break;
		case "24":
			document.all("pnlISIN").style.display="block";		
			document.all("pnlDRN").style.display="block";
			document.all("txtBatchFrom").readOnly=false;
			document.all("txtBatchTo").readOnly=false;
			document.all("pnlBatch").style.display="block";		 
			document.all("pnlDispSrNo").style.display="block";
			document.all("pnlInstId").style.display="block"; 
			document.all("pnlPendingDays").style.display="none";  
			document.all("pnlRemNo").style.display="none";  
			document.all("pnlStatus").style.display="none";  
			document.all("chkPrintCC").disabled=false;   
			document.all("pnlClient").style.display="none"; 
			document.all("chkMF").disabled=false;
			document.all("pnlKRA").style.display="none";
			document.all("pnlKRABatch").style.display="none";
			document.all("chkTextFile").checked=false;
			document.all("chkTextFile").disabled=true;
			document.all("chkPrintCC").disabled=false;
			document.all("chkPrintCC").style.display="inline";
			document.all("lblPrintCCOnyl").innerText="Print CC Only";
			document.all("pnlAcctID").style.display="none";
			document.all("pnlInstInfo").style.display="none";
			document.all("pnlInstType").style.display="none";
			document.all("lblDateFrom").innerText="Disp Entry On From";
			document.all("optMainLetter").style.display="none";
			document.all("lblPrintMainLetter").style.display="none";
			document.all("optCCLetter").style.display="none";
			document.all("lblPrintCCLetter").style.display="none";
			document.all("lblPrintMainLetter").innerText="";
			document.all("lblPrintCCLetter").innerText="";
			document.all("ckkComplete").style.display="none";
			document.all("lblDRNRRN").innerText="RRN From";
			break;
		case "1":
			document.all("pnlISIN").style.display="block";		
			document.all("pnlDRN").style.display="block";	
			document.all("txtBatchFrom").readOnly=false;
			document.all("txtBatchTo").readOnly=false;
			document.all("pnlBatch").style.display="none";		 
			document.all("pnlDispSrNo").style.display="block";
			document.all("pnlInstId").style.display="none"; 
			document.all("pnlPendingDays").style.display="block";  
			document.all("pnlRemNo").style.display="block";  
			document.all("pnlStatus").style.display="none"; 
			document.all("pnlClient").style.display="block"; 
			document.all("chkMF").disabled=false;
			document.all("pnlKRA").style.display="none";
			document.all("pnlKRABatch").style.display="none";
			document.all("chkTextFile").checked=false;
			document.all("chkTextFile").disabled=true;
			document.all("chkPrintCC").disabled=false;
			document.all("chkPrintCC").style.display="none";
			document.all("lblPrintCCOnyl").innerText="";
			document.all("pnlAcctID").style.display="none";
			document.all("pnlInstInfo").style.display="none";
			document.all("pnlInstType").style.display="none";
			document.all("lblDateFrom").innerText="Disp Entry On From";
			document.all("lblPrintMainLetter").innerText="Print Main Letter";
			document.all("lblPrintCCLetter").innerText="Print CC Letter";
			document.all("optMainLetter").style.display="inline";
			document.all("lblPrintMainLetter").style.display="inline";
			document.all("optCCLetter").style.display="inline";
			document.all("lblPrintCCLetter").style.display="inline";
			document.all("ckkComplete").style.display="none";
			document.all("lblDRNRRN").innerText="DRN From";
			break;
		case "2":
			document.all("pnlISIN").style.display="block";		
			document.all("pnlDRN").style.display="block";	
			document.all("txtBatchFrom").readOnly=false;
			document.all("txtBatchTo").readOnly=false;
			document.all("pnlBatch").style.display="none";		 
			document.all("pnlDispSrNo").style.display="block";
			document.all("pnlInstId").style.display="none"; 
			document.all("pnlPendingDays").style.display="block";  
			document.all("pnlRemNo").style.display="block";  
			document.all("pnlStatus").style.display="none"; 
			document.all("chkPrintCC").checked=false;
			document.all("chkPrintCC").disabled=false;  
			document.all("pnlClient").style.display="block";  
			document.all("chkMF").disabled=false;
			document.all("pnlKRA").style.display="none";
			document.all("pnlKRABatch").style.display="none";
			document.all("chkTextFile").checked=false;
			document.all("chkTextFile").disabled=true;
			document.all("chkPrintCC").disabled=false;
			document.all("chkPrintCC").style.display="none";
			document.all("lblPrintCCOnyl").innerText="";
			document.all("pnlAcctID").style.display="none";
			document.all("pnlInstInfo").style.display="none";
			document.all("pnlInstType").style.display="none";
			document.all("lblDateFrom").innerText="Disp Entry On From";
			document.all("lblPrintMainLetter").innerText="Print Main Letter";
			document.all("lblPrintCCLetter").innerText="Print CC Letter";
			document.all("optMainLetter").style.display="inline";
			document.all("lblPrintMainLetter").style.display="inline";
			document.all("optCCLetter").style.display="inline";
			document.all("lblPrintCCLetter").style.display="inline";
			document.all("ckkComplete").style.display="none";
			document.all("lblDRNRRN").innerText="DRN From";
			break;			
		case "3":
			document.all("pnlISIN").style.display="block";		
			document.all("pnlDRN").style.display="block";	
			document.all("txtBatchFrom").readOnly=false;
			document.all("txtBatchTo").readOnly=false;
			document.all("pnlBatch").style.display="none";		 
			document.all("pnlDispSrNo").style.display="none";
			document.all("pnlInstId").style.display="none"; 
			document.all("pnlPendingDays").style.display="none";  
			document.all("pnlRemNo").style.display="none";  
			document.all("pnlStatus").style.display="block";
			document.all("chkPrintCC").checked=false;
			document.all("chkPrintCC").disabled=true;   
			document.all("pnlClient").style.display="none";  
			document.all("chkMF").checked=false;  
			document.all("chkMF").disabled=true;
			document.all("pnlKRA").style.display="none";
			document.all("pnlKRABatch").style.display="none";
			document.all("chkTextFile").checked=false;
			document.all("chkTextFile").disabled=true;
			document.all("chkPrintCC").disabled=false;
			document.all("chkPrintCC").style.display="inline";
			document.all("lblPrintCCOnyl").innerText="Print CC Only";
			document.all("pnlAcctID").style.display="none";
			document.all("pnlInstInfo").style.display="none";
			document.all("pnlInstType").style.display="none";
			document.all("lblDateFrom").innerText="Demat Entry Date From";
			document.all("optMainLetter").style.display="none";
			document.all("lblPrintMainLetter").style.display="none";
			document.all("optCCLetter").style.display="none";
			document.all("lblPrintCCLetter").style.display="none";
			document.all("lblPrintMainLetter").innerText="";
			document.all("lblPrintCCLetter").innerText="";
			document.all("ckkComplete").style.display="none";
			document.all("lblDRNRRN").innerText="DRN From";
			break;		
		case "4":
			document.all("pnlISIN").style.display="block";		
			document.all("pnlDRN").style.display="block";
			document.all("txtBatchFrom").value="";
			document.all("txtBatchTo").value="";
			document.all("txtBatchFrom").readOnly=false;
			document.all("txtBatchTo").readOnly=false;
			document.all("pnlBatch").style.display="block";		 
			document.all("pnlDispSrNo").style.display="block";
			document.all("pnlInstId").style.display="block"; 
			document.all("pnlPendingDays").style.display="none";  
			document.all("pnlRemNo").style.display="none";  
			document.all("pnlStatus").style.display="none"; 
			document.all("chkPrintCC").checked=false;
			document.all("chkPrintCC").disabled=true;  
			document.all("pnlClient").style.display="block";  
			document.all("pnlKRA").style.display="none";
			document.all("chkMF").disabled=false;
			document.all("pnlKRABatch").style.display="none";
			document.all("chkTextFile").checked=false;
			document.all("chkTextFile").disabled=true;
			document.all("chkPrintCC").style.display="none";
			document.all("lblPrintCCOnyl").innerText="";
			document.all("pnlAcctID").style.display="none";
			document.all("pnlInstInfo").style.display="none";
			document.all("pnlInstType").style.display="none";
			document.all("lblDateFrom").innerText="Disp Entry On From";
			document.all("optMainLetter").style.display="none";
			document.all("lblPrintMainLetter").style.display="none";
			document.all("optCCLetter").style.display="none";
			document.all("lblPrintCCLetter").style.display="none";
			document.all("lblPrintMainLetter").innerText="";
			document.all("lblPrintCCLetter").innerText="";
			document.all("ckkComplete").style.display="none";
			document.all("lblDRNRRN").innerText="DRN From";
			break;
			
		case "28":
			document.all("pnlISIN").style.display="block";		
			document.all("pnlDRN").style.display="block";
			document.all("txtBatchFrom").value="";
			document.all("txtBatchTo").value="";
			document.all("txtBatchFrom").readOnly=false;
			document.all("txtBatchTo").readOnly=false;
			document.all("pnlBatch").style.display="block";		 
			document.all("pnlDispSrNo").style.display="block";
			document.all("pnlInstId").style.display="block"; 
			document.all("pnlPendingDays").style.display="none";  
			document.all("pnlRemNo").style.display="none";  
			document.all("pnlStatus").style.display="none"; 
			document.all("chkPrintCC").checked=false;
			document.all("chkPrintCC").disabled=true;  
			document.all("pnlClient").style.display="block";  
			document.all("pnlKRA").style.display="none";
			document.all("chkMF").disabled=false;
			document.all("pnlKRABatch").style.display="none";
			document.all("chkTextFile").checked=false;
			document.all("chkTextFile").disabled=true;
			document.all("chkPrintCC").style.display="none";
			document.all("lblPrintCCOnyl").innerText="";
			document.all("pnlAcctID").style.display="none";
			document.all("pnlInstInfo").style.display="none";
			document.all("pnlInstType").style.display="none";
			document.all("lblDateFrom").innerText="Disp Entry On From";
			document.all("optMainLetter").style.display="none";
			document.all("lblPrintMainLetter").style.display="none";
			document.all("optCCLetter").style.display="none";
			document.all("lblPrintCCLetter").style.display="none";
			document.all("lblPrintMainLetter").innerText="";
			document.all("lblPrintCCLetter").innerText="";
			document.all("ckkComplete").style.display="none";
			document.all("lblDRNRRN").innerText="RRN From";
			break;	
		case "5"://This documnet type is removed
			document.all("pnlKRA").style.display="none";
			document.all("txtBatchFrom").value="";
			document.all("pnlClient").style.display="none"; 
			document.all("txtBatchTo").value="";
			document.all("txtBatchFrom").readOnly=true;
			document.all("txtBatchTo").readOnly=true;
			document.all("pnlBatch").style.display="block";		 
			document.all("pnlDispSrNo").style.display="block";
			document.all("pnlInstId").style.display="block";  
			document.all("pnlPendingDays").style.display="none";  
			document.all("pnlRemNo").style.display="none";  
			document.all("pnlStatus").style.display="none"; 
			document.all("chkPrintCC").checked=false;
			document.all("chkPrintCC").disabled=true;   
			document.all("chkMF").checked=false;  
			document.all("chkMF").disabled=true;
			document.all("pnlKRABatch").style.display="none";
			document.all("chkTextFile").checked=false;
			document.all("chkTextFile").disabled=true;
			document.all("chkPrintCC").style.display="inline";
			document.all("lblPrintCCOnyl").innerText="Print CC Only";
			document.all("pnlAcctID").style.display="none";
			document.all("pnlInstInfo").style.display="none";
			document.all("pnlInstType").style.display="none";
			document.all("lblDateFrom").innerText="Disp Entry On From";
			document.all("optMainLetter").style.display="none";
			document.all("lblPrintMainLetter").style.display="none";
			document.all("optCCLetter").style.display="none";
			document.all("lblPrintCCLetter").style.display="none";
			document.all("lblPrintMainLetter").innerText="";
			document.all("lblPrintCCLetter").innerText="";
			document.all("ckkComplete").style.display="none";
			document.all("lblDRNRRN").innerText="DRN From";
			break;	
				// For KRA dispatch letters
		case "18":
			//document.all("txtBatchFrom").readOnly=false;
			//document.all("txtBatchTo").readOnly=false;
			document.all("pnlKRA").style.display="block";	
			document.all("pnlISIN").style.display="none";		
			document.all("pnlDRN").style.display="none";		  	 
			document.all("pnlDispSrNo").style.display="block";
			document.all("pnlClient").style.display="none";
			//document.all("pnlInstId").style.display="none"; 
			document.all("pnlPendingDays").style.display="none";  
			document.all("pnlRemNo").style.display="none";  
			document.all("pnlStatus").style.display="none"; 
			document.all("chkMF").disabled=true;
			document.all("ckkComplete").disabled=true;
			document.all("chkTextFile").checked=false;
			document.all("pnlBatch").style.display="none";
			document.all("pnlKRABatch").style.display="inline";
			document.all("chkPrintCC").style.display="none";
			document.all("lblPrintCCOnyl").innerText="";
			document.all("pnlAcctID").style.display="none";
			document.all("pnlInstInfo").style.display="none";
			document.all("pnlInstType").style.display="none";
			document.all("lblDateFrom").innerText="Disp Entry On From";
			document.all("optMainLetter").style.display="none";
			document.all("lblPrintMainLetter").style.display="none";
			document.all("optCCLetter").style.display="none";
			document.all("lblPrintCCLetter").style.display="none";
			document.all("lblPrintMainLetter").innerText="";
			document.all("lblPrintCCLetter").innerText="";
			document.all("ckkComplete").style.display="none";
			document.all("lblDRNRRN").innerText="";
			break;
			
		case "19":
			//document.all("txtBatchFrom").readOnly=false;
			//document.all("txtBatchTo").readOnly=false;
			document.all("pnlKRA").style.display="block";	
			document.all("pnlISIN").style.display="none";		
			document.all("pnlDRN").style.display="none";		  	 
			document.all("pnlDispSrNo").style.display="block";
			document.all("pnlClient").style.display="none";
			//document.all("pnlInstId").style.display="none"; 
			document.all("pnlPendingDays").style.display="none";  
			document.all("pnlRemNo").style.display="none";  
			document.all("pnlStatus").style.display="none"; 
			document.all("chkMF").disabled=true;
			document.all("chkPrintCC").disabled=true;
			document.all("chkPrintCC").style.display="none";
			document.all("lblPrintCCOnyl").innerText="";
			document.all("chkTextFile").checked=false;
			document.all("pnlBatch").style.display="none";
			document.all("pnlKRABatch").style.display="inline";
			document.all("ckkComplete").disabled=true;
			document.all("pnlAcctID").style.display="none";
			document.all("pnlInstInfo").style.display="none";
			document.all("pnlInstType").style.display="none";
			//document.all("chkCompleteEnableDisable").disabled=true
			document.all("lblDateFrom").innerText="Disp Entry On From";
			document.all("optMainLetter").style.display="none";
			document.all("lblPrintMainLetter").style.display="none";
			document.all("optCCLetter").style.display="none";
			document.all("lblPrintCCLetter").style.display="none";
			document.all("lblPrintMainLetter").innerText="";
			document.all("lblPrintCCLetter").innerText="";
			document.all("ckkComplete").style.display="none";
			document.all("lblDRNRRN").innerText="";
			break;			
			
	 	case "10":
			document.all("pnlISIN").style.display="none";		
			document.all("pnlDRN").style.display="none";
 			document.all("pnlBatch").style.display="none";		 
			document.all("pnlDispSrNo").style.display="block";
			document.all("pnlInstId").style.display="none"; 
			document.all("pnlPendingDays").style.display="none";  
			document.all("pnlRemNo").style.display="none";  
			document.all("pnlStatus").style.display="none";  
		  	document.all("pnlClient").style.display="none"; 
			document.all("chkMF").disabled=true;
			document.all("pnlKRA").style.display="none";
			document.all("pnlKRABatch").style.display="none";
			document.all("chkTextFile").checked=false;
			document.all("chkTextFile").disabled=true;
			document.all("chkPrintCC").disabled=true;
			document.all("chkPrintCC").style.display="none";
			document.all("lblPrintCCOnyl").innerText="";
			document.all("pnlAcctID").style.display="inline";
			document.all("pnlInstInfo").style.display="none";
			document.all("pnlInstType").style.display="none";
			document.all("txtBranch").value="";
			document.all("lblDateFrom").innerText="Disp Entry On From";
			document.all("optMainLetter").style.display="none";
			document.all("lblPrintMainLetter").style.display="none";
			document.all("optCCLetter").style.display="none";
			document.all("lblPrintCCLetter").style.display="none";
			document.all("lblPrintMainLetter").innerText="";
			document.all("lblPrintCCLetter").innerText="";
			document.all("ckkComplete").style.display="none";
			document.all("lblDRNRRN").innerText="";
			break;		
		
		    case "30":
		        document.all("pnlISIN").style.display = "none";
		        document.all("pnlDRN").style.display = "none";
		        document.all("pnlBatch").style.display = "none";
		        document.all("pnlDispSrNo").style.display = "block";
		        document.all("pnlInstId").style.display = "none";
		        document.all("pnlPendingDays").style.display = "none";
		        document.all("pnlRemNo").style.display = "none";
		        document.all("pnlStatus").style.display = "none";
		        document.all("pnlClient").style.display = "none";
		        document.all("chkMF").disabled = true;
		        document.all("pnlKRA").style.display = "none";
		        document.all("pnlKRABatch").style.display = "none";
		        document.all("chkTextFile").checked = false;
		        document.all("chkTextFile").disabled = true;
		        document.all("chkPrintCC").disabled = true;
		        document.all("chkPrintCC").style.display = "none";
		        document.all("lblPrintCCOnyl").innerText = "";
		        document.all("pnlAcctID").style.display = "inline";
		        document.all("pnlInstInfo").style.display = "none";
		        document.all("pnlInstType").style.display = "none";
		        document.all("txtBranch").value = "";
		        document.all("lblDateFrom").innerText = "Disp Entry On From";
		        document.all("optMainLetter").style.display = "none";
		        document.all("lblPrintMainLetter").style.display = "none";
		        document.all("optCCLetter").style.display = "none";
		        document.all("lblPrintCCLetter").style.display = "none";
		        document.all("lblPrintMainLetter").innerText = "";
		        document.all("lblPrintCCLetter").innerText = "";
		        document.all("ckkComplete").style.display = "none";
		        document.all("lblDRNRRN").innerText = "";
		        break;
		case "11":
			document.all("pnlISIN").style.display="none";		
			document.all("pnlDRN").style.display="none";
 			document.all("pnlBatch").style.display="none";		 
			document.all("pnlDispSrNo").style.display="block";
			document.all("pnlInstId").style.display="none"; 
			document.all("pnlPendingDays").style.display="none";  
			document.all("pnlRemNo").style.display="none";  
			document.all("pnlStatus").style.display="none";  
		  	document.all("pnlClient").style.display="none"; 
			document.all("chkMF").disabled=true;
			document.all("pnlKRA").style.display="none";
			document.all("pnlKRABatch").style.display="none";
			document.all("chkTextFile").checked=false;
			document.all("chkTextFile").disabled=true;
			document.all("chkPrintCC").disabled=true;
			document.all("chkPrintCC").style.display="none";
			document.all("lblPrintCCOnyl").innerText="";
			document.all("pnlAcctID").style.display="none";
			document.all("pnlInstInfo").style.display="inline";
			document.all("pnlInstType").style.display="none";
			document.all("txtBranch_Inst").value="";
			document.all("lblDateFrom").innerText="Disp Entry On From";
			document.all("optMainLetter").style.display="none";
			document.all("lblPrintMainLetter").style.display="none";
			document.all("optCCLetter").style.display="none";
			document.all("lblPrintCCLetter").style.display="none";
			document.all("lblPrintMainLetter").innerText="";
			document.all("lblPrintCCLetter").innerText="";
			document.all("ckkComplete").style.display="none";
			document.all("lblDRNRRN").innerText="";
			break;	 	
		case "23":
			document.all("pnlISIN").style.display="none";		
			document.all("pnlDRN").style.display="none";
 			document.all("pnlBatch").style.display="none";		 
			document.all("pnlDispSrNo").style.display="block";
			document.all("pnlInstId").style.display="none"; 
			document.all("pnlPendingDays").style.display="none";  
			document.all("pnlRemNo").style.display="none";  
			document.all("pnlStatus").style.display="none";  
		  	document.all("pnlClient").style.display="none"; 
			document.all("chkMF").disabled=true;
			document.all("pnlKRA").style.display="none";
			document.all("pnlKRABatch").style.display="none";
			document.all("chkTextFile").checked=false;
			document.all("chkTextFile").disabled=true;
			document.all("chkPrintCC").disabled=true;
			document.all("chkPrintCC").style.display="none";
			document.all("lblPrintCCOnyl").innerText="";
			document.all("pnlAcctID").style.display="none";
			document.all("pnlInstInfo").style.display="inline";
			document.all("pnlInstType").style.display="none";
			document.all("txtBranch_Inst").value="";
			document.all("lblDateFrom").innerText="Disp Entry On From";
			document.all("optMainLetter").style.display="none";
			document.all("lblPrintMainLetter").style.display="none";
			document.all("optCCLetter").style.display="none";
			document.all("lblPrintCCLetter").style.display="none";
			document.all("lblPrintMainLetter").innerText="";
			document.all("lblPrintCCLetter").innerText="";
			document.all("ckkComplete").style.display="none";
			document.all("lblDRNRRN").innerText="";
			break;	 	
		case "12":
			document.all("pnlISIN").style.display="none";		
			document.all("pnlDRN").style.display="none";
 			document.all("pnlBatch").style.display="none";		 
			document.all("pnlDispSrNo").style.display="block";
			document.all("pnlInstId").style.display="none"; 
			document.all("pnlPendingDays").style.display="none";  
			document.all("pnlRemNo").style.display="none";  
			document.all("pnlStatus").style.display="none";  
		  	document.all("pnlClient").style.display="inline"; 
			document.all("chkMF").disabled=true;
			document.all("pnlKRA").style.display="none";
			document.all("pnlKRABatch").style.display="none";
			document.all("chkTextFile").checked=false;
			document.all("chkTextFile").disabled=true;
			document.all("chkPrintCC").disabled=true;
			document.all("chkPrintCC").style.display="none";
			document.all("lblPrintCCOnyl").innerText="";
			document.all("pnlAcctID").style.display="none";
			document.all("pnlInstInfo").style.display="none";
			document.all("pnlInstType").style.display="none";
			document.all("txtBranch_Inst").value="";
			document.all("lblDateFrom").innerText="Disp Entry On From";
			document.all("optMainLetter").style.display="none";
			document.all("lblPrintMainLetter").style.display="none";
			document.all("optCCLetter").style.display="none";
			document.all("lblPrintCCLetter").style.display="none";
			document.all("lblPrintMainLetter").innerText="";
			document.all("lblPrintCCLetter").innerText="";
			document.all("ckkComplete").style.display="none";
			document.all("lblDRNRRN").innerText="";
			break;	
			case "29":
			document.all("pnlISIN").style.display="none";		
			document.all("pnlDRN").style.display="none";
 			document.all("pnlBatch").style.display="none";		 
			document.all("pnlDispSrNo").style.display="block";
			document.all("pnlInstId").style.display="none"; 
			document.all("pnlPendingDays").style.display="none";  
			document.all("pnlRemNo").style.display="none";  
			document.all("pnlStatus").style.display="none";  
		  	document.all("pnlClient").style.display="inline"; 
			document.all("chkMF").disabled=true;
			document.all("pnlKRA").style.display="none";
			document.all("pnlKRABatch").style.display="none";
			document.all("chkTextFile").checked=false;
			document.all("chkTextFile").disabled=true;
			document.all("chkPrintCC").disabled=true;
			document.all("chkPrintCC").style.display="none";
			document.all("lblPrintCCOnyl").innerText="";
			document.all("pnlAcctID").style.display="none";
			document.all("pnlInstInfo").style.display="none";
			document.all("pnlInstType").style.display="none";
			document.all("txtBranch_Inst").value="";
			document.all("lblDateFrom").innerText="Disp Entry On From";
			document.all("optMainLetter").style.display="none";
			document.all("lblPrintMainLetter").style.display="none";
			document.all("optCCLetter").style.display="none";
			document.all("lblPrintCCLetter").style.display="none";
			document.all("lblPrintMainLetter").innerText="";
			document.all("lblPrintCCLetter").innerText="";
			document.all("ckkComplete").style.display="none";
			document.all("lblDRNRRN").innerText="";
			break;	
			case "26":
			document.all("pnlISIN").style.display="block";		
			document.all("pnlDRN").style.display="block";
			document.all("txtBatchFrom").readOnly=false;
			document.all("txtBatchTo").readOnly=false;
			document.all("pnlBatch").style.display="block";		 
			document.all("pnlDispSrNo").style.display="block";
			document.all("pnlInstId").style.display="block"; 
			document.all("pnlPendingDays").style.display="none";  
			document.all("pnlRemNo").style.display="none";  
			document.all("pnlStatus").style.display="none";  
			document.all("chkPrintCC").disabled=false;   
			document.all("pnlClient").style.display="none"; 
			document.all("chkMF").disabled=false;
			document.all("pnlKRA").style.display="none";
			document.all("pnlKRABatch").style.display="none";
			document.all("chkTextFile").checked=false;
			document.all("chkTextFile").disabled=true;
			document.all("chkPrintCC").disabled=false;
			document.all("chkPrintCC").style.display="none";
			document.all("lblPrintCCOnyl").innerText="";
			document.all("pnlAcctID").style.display="none";
			document.all("pnlInstInfo").style.display="none";
			document.all("pnlInstType").style.display="none";
			document.all("lblDateFrom").innerText="Disp Entry On From";
			document.all("optMainLetter").style.display="none";
			document.all("lblPrintMainLetter").style.display="none";
			document.all("optCCLetter").style.display="none";
			document.all("lblPrintCCLetter").style.display="none";
			document.all("lblPrintMainLetter").innerText="";
			document.all("lblPrintCCLetter").innerText="";
			document.all("ckkComplete").style.display="none";
			document.all("lblDRNRRN").innerText="Pledge No From";
			document.all("chkMF").disabled=true;
			break; 	
			case "27":
			document.all("pnlISIN").style.display="block";		
			document.all("pnlDRN").style.display="block";
			document.all("txtBatchFrom").readOnly=false;
			document.all("txtBatchTo").readOnly=false;
			document.all("pnlBatch").style.display="block";		 
			document.all("pnlDispSrNo").style.display="block";
			document.all("pnlInstId").style.display="block"; 
			document.all("pnlPendingDays").style.display="none";  
			document.all("pnlRemNo").style.display="none";  
			document.all("pnlStatus").style.display="none";  
			document.all("chkPrintCC").disabled=false;   
			document.all("pnlClient").style.display="none"; 
			document.all("chkMF").disabled=false;
			document.all("pnlKRA").style.display="none";
			document.all("pnlKRABatch").style.display="none";
			document.all("chkTextFile").checked=false;
			document.all("chkTextFile").disabled=true;
			document.all("chkPrintCC").disabled=false;
			document.all("chkPrintCC").style.display="none";
			document.all("lblPrintCCOnyl").innerText="";
			document.all("pnlAcctID").style.display="none";
			document.all("pnlInstInfo").style.display="none";
			document.all("pnlInstType").style.display="none";
			document.all("lblDateFrom").innerText="Disp Entry On From";
			document.all("optMainLetter").style.display="none";
			document.all("lblPrintMainLetter").style.display="none";
			document.all("optCCLetter").style.display="none";
			document.all("lblPrintCCLetter").style.display="none";
			document.all("lblPrintMainLetter").innerText="";
			document.all("lblPrintCCLetter").innerText="";
			document.all("ckkComplete").style.display="none";
			document.all("lblDRNRRN").innerText="Unpledge No From";
			document.all("chkMF").disabled=true;
			break;
		
		}	
	}
	
	function cmdSearchClient_OnClick(Dest)
	{ 
		var retVal; 
		retVal = window.showModalDialog("../FrameBOClientHelpList.htm"); 
		if (retVal != null && Dest == "FROM")
			document.all("txtFromClientId").value=retVal.ClientId;
		else if (retVal != null && Dest == "TO")
			document.all("txtToClientId").value=retVal.ClientId;
		return;
	}

	function cmdSearchISIN_onclick()
	{
		var retVal; 
		retVal = window.showModalDialog("../FrameISINHelpList.htm"); 
		if(retVal != null)
		{
		document.all("txtISINNo").value=retVal.Isin;
		document.all("txtISINShortName").value = retVal.IsinShortName;
		}
		return;
	}
	function txtISINNo_onChange()
	{
		document.all("txtISINShortName").value="";	
		if(document.all("txtISINNo").value!=="")
		{
			//GET_DECRIPTION_FOR_CODE('DEMAT','ISIN',document.all("txtISINNo").value,'txtISINShortName');
			//commented because insted of window.parent required window.parent.parent in util.js
		}
	}
	function cmdSearchBranch_onclick()
	{
		var retVal; 
		retVal = window.showModalDialog("../FrameBranchHelpList.htm"); 
		if(retVal != null)
		{
		document.all("txtBranch").value=retVal.BranchCode;
		document.all("txtBranch_Inst").value=retVal.BranchCode;
		}
		return;
	}
function body_onload()
{
	document.all("pnlBatch").style.display="block";		 
	document.all("pnlDispSrNo").style.display="block";
	document.all("pnlInstId").style.display="block"; 
	document.all("pnlClient").style.display="none"; 
	document.all("pnlPendingDays").style.display="none";  
	document.all("pnlRemNo").style.display="none";  
	document.all("pnlStatus").style.display="none";
	document.all("ckkComplete").checked=false;		
	document.all("ckkComplete").disabled=true;   
	document.all("pnlKRABatch").style.display="none";	
	document.all("pnlKRA").style.display="none"; 
	var businessdate = window.parent.parent.frames("Header").document.all('lblCDSLBusinessDate').innerText;
	if(document.all("txtFromDate").value=="dd/mm/yyyy")
		document.all("txtFromDate").value = businessdate;
	if(document.all("txtToDate").value=="dd/mm/yyyy")
		document.all("txtToDate").value = businessdate;  
	
}

function addhandlers(f)
		{
		for(var i = 0; i < f.length; i++){
         var e = f[i];      
         
        // Dates      
            if (e.name == "txtFromDate" ||  
				e.name == "txtToDate") 

			{        
			e.onkeydown = new Function("date_onkeydown();");								
			}            
			else if (e.name == "txtDispatchSrNo" ||
					e.name == "txtDispatchSrNoTo" ||
					e.name == "txtBatchFrom" ||
					e.name == "txtBatchTo" ||
					e.name == "txtFromDRN" ||
					e.name == "txtToDRN" ||
					e.name == "txtFromClient" ||
					e.name == "txtToClient" ||					
					e.name == "txtPendingDays" ||
					e.name == "txtReminderNo" ||
					e.name == "txtFromKRA" || e.name == "txtToKRA" ||
					e.name == "txtFromKRABatch" || e.name == "txtToKRABatch"
				)
			{        
				e.onkeypress = new Function ("eventHandler('NUMBER')") ;	
			} 
			else if (e.name == "txtISINNo") 
			{
				e.onkeypress = new Function ("eventHandler('ISIN')");	
			} 
			else
			{	 
					e.onkeypress = new Function ("eventHandler('STRING1')") ;	
			} 
		}  
		 return true ;
	}

		
		</script>
	</HEAD>
	<BODY onload="body_onload();addhandlers(document.all);cmbReportType_onchange()">
		<form id="FRM_RPT_DTS_DTSReports" method="post" runat="server">
			<DIV align="left">
				<table>
					<TR>
						<TD><asp:label id="lblTitle" runat="server" Width="104px" CssClass="pagetitle">DTS Reports</asp:label></TD>
					</TR>
					<TR>
						<TD><INPUT id="hdnSessionUserId" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="hdnSessionUserId"
								runat="server">
							<asp:label id="lblMessage" runat="server" CssClass="LabelError"></asp:label></TD>
					</TR>
				</table>
				<TABLE id="Table1" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; LEFT: 8px; BORDER-LEFT: 1px solid; BORDER-BOTTOM: 1px solid; POSITION: absolute"
					cellSpacing="0" cellPadding="1" width="100%" align="right" border="0">
					<TR>
						<TD style="WIDTH: 121px">Report Type</TD>
						<TD style="WIDTH: 452px" colSpan="6"><SELECT language="javascript" id="cmbReportType" style="WIDTH: 424px" onchange="return cmbReportType_onchange()"
								name="cmbReportType" runat="server">
								<OPTION value="0" selected>Covering Letter to Registrar for Demat request</OPTION>
								<OPTION value="21">Covering Letter to Registrar for Remat request</OPTION>
								<OPTION value="4">Covering Letter to Client for Demat Rejection</OPTION>
								<OPTION value="28">Covering Letter to Client for Remat Rejection</OPTION>
								<OPTION value="10">Covering Letter to Client for Account Rejection</OPTION>
								<OPTION value="11">Covering Letter to Client for Instruction Rejection</OPTION>
								<OPTION value="12">Covering Letter to Client for Dispatch Slip Book</OPTION>
								<OPTION value="29">Covering Letter to Client for Dispatch Slip Book Requisition 
									Rejection</OPTION>
								<OPTION value="23">Covering Letter to Client for Counter Rejection</OPTION>
								<OPTION value="24">Reminder to Registrar for Unsettled Remat Request</OPTION>
								<OPTION value="1">Reminder to Registrar for Unsettled Demat Request</OPTION>
								<OPTION value="2">Reminder to Registrar for Rejected Demat Request</OPTION>
								<OPTION value="3">Demat Dispatch Status Details</OPTION>
								<%--<OPTION value="5">Covering Letter to Branch for Demat Rejection</OPTION>--%>
								<OPTION value="18">Covering Letter to KRA for Registration</OPTION>
								<OPTION value="19">Covering Letter to KRA for Modification</OPTION>
								<OPTION value="26">Covering Letter to Client for Pleadge Setup Request</OPTION>
								<OPTION value="27">Covering Letter to Client for UnPleadge Setup Request</OPTION>
                                <OPTION value="30">Covering Letter to Client Attaining Minor to Major</OPTION>
							</SELECT>&nbsp;</TD>
						<td><INPUT id="chkMF" type="checkbox" name="chkMF" runat="server">MF</td>
					</TR>
					<TR id="pnlISIN">
						<TD style="WIDTH: 121px">ISIN</TD>
						<TD style="WIDTH: 141px"><INPUT class="inputtext" id="txtISINNo" onblur="txtISINNo_onChange()" style="WIDTH: 90px; HEIGHT: 20px"
								type="text" maxLength="12" size="9" name="txtISINNo" runat="server">&nbsp;&nbsp;
						</TD>
						<td style="WIDTH: 39px"><INPUT class="inputbutton" id="cmdSearchISIN" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchISIN_onclick()"
								type="button" value="..." name="cmdSearchISIN" runat="server">&nbsp;&nbsp;</td>
						<TD style="WIDTH: 281px" colSpan="4"><INPUT class="InputText" id="txtISINShortName" style="WIDTH: 241px; HEIGHT: 20px" tabIndex="-1"
								readOnly type="text" size="34" name="txtISINShortName" runat="server" Height="20px" WIDTH="273px"></TD>
						<td></td>
					</TR>
					<TR id="pnlDRN">
						<TD style="WIDTH: 121px"><asp:label id="lblDRNRRN" Runat="server"></asp:label></TD>
						<TD style="WIDTH: 141px"><INPUT class="InputText" id="txtFromDRN" style="WIDTH: 90px; HEIGHT: 20px" type="text"
								maxLength="8" onchange="addZerosToLeft(this);CopyTo(this.value,'txtToDRN');" size="9" name="txtFromDRN"
								runat="server">&nbsp;&nbsp;</TD>
						<TD style="WIDTH: 39px">To</TD>
						<TD style="WIDTH: 137px"><INPUT class="InputText" id="txtToDRN" style="WIDTH: 90px; HEIGHT: 20px" type="text" maxLength="8"
								size="7" name="txtDRNTo" runat="server"></TD>
						<TD style="WIDTH: 101px"></TD>
						<TD style="WIDTH: 128px">&nbsp;</TD>
						<TD style="WIDTH: 39px"></TD>
						<TD>&nbsp;
						</TD>
					</TR>
					<TR id="pnlClient">
						<TD style="WIDTH: 121px; HEIGHT: 15px">Client ID</TD>
						<TD style="WIDTH: 141px; HEIGHT: 15px"><INPUT class="InputText" id="txtDpId1" style="WIDTH: 59px; HEIGHT: 20px" readOnly type="text"
								maxLength="8" onchange="addZerosToLeft(this);CopyTo(this.value,'txtDpId2');" size="4" name="txtDpId1" runat="server">&nbsp;<INPUT class="inputtext" id="txtFromClient" style="WIDTH: 65px; HEIGHT: 20px" type="text"
								maxLength="8" onchange="addZerosToLeft(this);CopyTo(this.value,'txtToClient');" size="5" name="txtFromClient" runat="server"></TD>
						<TD style="HEIGHT: 15px">To&nbsp;</TD>
						<TD style="HEIGHT: 15px" colSpan="3"><INPUT class="InputText" id="txtDpId2" style="WIDTH: 59px; HEIGHT: 20px" readOnly type="text"
								maxLength="8" size="4" name="txtDpId2" runat="server">&nbsp;<INPUT class="inputtext" id="txtToClient" style="WIDTH: 65px; HEIGHT: 20px" type="text"
								maxLength="8" onchange="addZerosToLeft(this);" size="5" name="txtToClient" runat="server"></TD>
						<TD style="HEIGHT: 15px"></TD>
						<TD style="HEIGHT: 15px"></TD>
					</TR>
					<TR id="pnlKRA">
						<TD style="WIDTH: 121px; HEIGHT: 7px">KRA Ack Id From</TD>
						<TD style="WIDTH: 141px; HEIGHT: 7px"><INPUT class="InputText" id="txtFromKRA" style="WIDTH: 120px; HEIGHT: 20px" type="text"
								maxLength="16" onchange="CopyTo(this.value,'txtToKRA');" size="9" name="txtFromKRA" runat="server"></TD>
						<TD style="WIDTH: 39px; HEIGHT: 7px">To</TD>
						<TD style="WIDTH: 137px; HEIGHT: 7px"><INPUT class="InputText" id="txtToKRA" style="WIDTH: 120px; HEIGHT: 20px" type="text" maxLength="16"
								size="9" name="txtToKRA" runat="server"></TD>
						<TD style="WIDTH: 101px; HEIGHT: 7px"></TD>
						<TD style="HEIGHT: 7px"></TD>
						<TD style="HEIGHT: 7px"></TD>
						<TD style="HEIGHT: 7px"></TD>
					</TR>
					<TR id="pnlBatch">
						<TD style="WIDTH: 121px">Batch From</TD>
						<TD style="WIDTH: 141px"><INPUT class="InputText" id="txtBatchFrom" style="WIDTH: 90px; HEIGHT: 20px" type="text"
								maxLength="8" onchange="addZerosToLeft(this);CopyTo(this.value,'txtBatchTo');" size="9" name="txtBatchFrom"
								runat="server">&nbsp;</TD>
						<TD style="WIDTH: 39px">To</TD>
						<TD style="WIDTH: 137px"><INPUT class="InputText" id="txtBatchTo" style="WIDTH: 90px; HEIGHT: 20px" type="text"
								maxLength="8" size="7" name="txtBatchTo" runat="server"></TD>
						<TD id="pnlInstId" style="WIDTH: 101px">&nbsp;Inst ID</TD>
						<TD style="WIDTH: 128px">&nbsp;<INPUT class="InputText" id="txtInstIDFrom" style="WIDTH: 120px; HEIGHT: 20px" type="text"
								maxLength="14" onchange="CopyTo(this.value,'txtInstIDTo');" size="14" name="txtInstIDFrom" runat="server"></TD>
						<TD style="WIDTH: 39px">To&nbsp;&nbsp;</TD>
						<TD align="left"><INPUT class="InputText" id="txtInstIDTo" style="WIDTH: 112px; HEIGHT: 20px" type="text"
								maxLength="14" size="13" name="txtInstIDTo" runat="server"></TD>
					</TR>
					<TR id="pnlKRABatch">
						<TD style="WIDTH: 121px">Batch No From</TD>
						<TD style="WIDTH: 141px"><INPUT class="InputText" id="txtFromKRABatch" style="WIDTH: 90px; HEIGHT: 20px" type="text"
								maxLength="10" onchange="CopyTo(this.value,'txtToKRABatch');" size="9" name="txtFromKRABatch" runat="server"></TD>
						<TD style="WIDTH: 39px">To</TD>
						<TD style="WIDTH: 137px"><INPUT class="InputText" id="txtToKRABatch" style="WIDTH: 90px; HEIGHT: 20px" type="text"
								maxLength="10" size="9" name="txtToKRABatch" runat="server"></TD>
						<TD style="WIDTH: 101px">&nbsp;BO Ref No</TD>
						<TD>&nbsp;<INPUT class="InputText" id="txtFromRefNo" style="WIDTH: 120px; HEIGHT: 20px" type="text"
								maxLength="35" onchange="CopyTo(this.value,'txtToRefNo');" size="14" name="txtFromRefNo"
								runat="server"></TD>
						<TD>To</TD>
						<TD align="left"><INPUT class="InputText" id="txtToRefNo" style="WIDTH: 112px; HEIGHT: 20px" type="text"
								maxLength="35" size="13" name="txtToRefNo" runat="server"></TD>
					</TR>
					<TR id="pnlPendingDays">
						<TD style="WIDTH: 121px">No of Days Pending</TD>
						<TD style="WIDTH: 141px"><INPUT class="InputText" id="txtPendingDays" style="WIDTH: 90px; HEIGHT: 20px" type="text"
								maxLength="3" size="9" name="txtPendingDays" runat="server"></TD>
						<TD id="pnlRemNo" style="WIDTH: 39px">Reminder No</TD>
						<TD style="WIDTH: 137px"><INPUT class="InputText" id="txtReminderNo" style="WIDTH: 90px; HEIGHT: 20px" type="text"
								maxLength="2" size="7" name="txtReminderNo" runat="server">&nbsp;</TD>
						<td style="WIDTH: 101px"></td>
						<td style="WIDTH: 128px"></td>
						<td style="WIDTH: 39px"></td>
						<td></td>
					</TR>
					<TR id="pnlDispSrNo">
						<TD style="WIDTH: 121px">Dispatch Sr No From</TD>
						<TD style="WIDTH: 141px"><INPUT class="InputText" id="txtDispatchSrNo" onblur="chkCompleteEnableDisable();" style="WIDTH: 90px; HEIGHT: 20px"
								type="text" maxLength="5" onchange="CopyTo(this.value,'txtDispatchSrNoTo');" size="9" name="txtDispatchSrNo"
								runat="server"></TD>
						<td style="WIDTH: 39px">To</td>
						<td style="WIDTH: 137px"><INPUT class="InputText" id="txtDispatchSrNoTo" style="WIDTH: 90px; HEIGHT: 20px" type="text"
								maxLength="5" size="9" name="txtDispatchSrNo" runat="server"></td>
						<td style="WIDTH: 101px"><INPUT id="chkPrintCC" type="checkbox" name="chkPrintCC" runat="server"><asp:label id="lblPrintCCOnyl" Runat="server"></asp:label>
						</td>
						<td colSpan="3"><INPUT id="ckkComplete" type="checkbox" name="ckkComplete" runat="server">
							<div style="PADDING-LEFT: 3px"><INPUT id="optMainLetter" style="WIDTH: 16px; HEIGHT: 20px" type="radio" CHECKED value="optMainLetter"
									name="optLetter" runat="server"><asp:label id="lblPrintMainLetter" Runat="server"></asp:label>
								&nbsp;<INPUT id="optCCLetter" style="WIDTH: 16px; HEIGHT: 20px" type="radio" value="optCCLetter"
									name="optLetter" runat="server"><asp:label id="lblPrintCCLetter" Runat="server"></asp:label>
							</div>
						</td>
					</TR>
					<TR id="pnlStatus">
						<TD style="WIDTH: 121px">Status</TD>
						<TD style="WIDTH: 443px" colSpan="5"><SELECT id="cmbStatus" style="WIDTH: 294px" name="cmbStatus" runat="server">
								<OPTION value="-1" selected>--ALL--</OPTION>
								<OPTION value="0">Pending for Processing</OPTION>
								<OPTION value="1">Pending for Dispatch</OPTION>
								<OPTION value="2">Pending for Confirmation</OPTION>
								<OPTION value="3">Rejected not Returned</OPTION>
								<OPTION value="4">Rejected not Processed</OPTION>
								<OPTION value="5">Rejected Request</OPTION>
								<OPTION value="6">Settled Request</OPTION>
							</SELECT></TD>
						<td style="WIDTH: 39px"></td>
						<td></td>
					</TR>
					<tr id="pnlAcctID">
						<TD style="WIDTH: 121px">Acct ID</TD>
						<TD style="WIDTH: 141px"><INPUT class="InputText" id="txtFromAcctID" style="WIDTH: 90px; HEIGHT: 20px" type="text"
								maxLength="14" onchange="CopyTo(this.value,'txtToAcctID');" size="9" name="txtFromAcctID" runat="server"></TD>
						<TD style="WIDTH: 39px">To</TD>
						<TD style="WIDTH: 137px"><INPUT class="InputText" id="txtToAcctID" style="WIDTH: 90px; HEIGHT: 20px" type="text"
								maxLength="14" size="13" name="txtToAcctID" runat="server"></TD>
						<TD style="WIDTH: 101px">&nbsp;Branch</TD>
						<TD>&nbsp;<INPUT class="InputText" id="txtBranch" style="WIDTH: 73px; HEIGHT: 20px" type="text" maxLength="6"
								size="6" name="txtBranch" runat="server">&nbsp;<INPUT class="inputbutton" id="cmdSearchBranch" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchBranch_onclick()"
								type="button" value="..." name="cmdSearchBranch" runat="server"></TD>
						<TD></TD>
						<TD></TD>
					</tr>
					<TR id="pnlInstType">
						<TD style="WIDTH: 121px">Instruction</TD>
						<TD style="WIDTH: 380px" colSpan="3"><SELECT id="lstDocumentType" style="WIDTH: 294px" disabled name="lstDocumentType" runat="server">
								<OPTION value="0" selected>--All--</OPTION>
							</SELECT></TD>
						<TD style="WIDTH: 101px"></TD>
						<TD></TD>
						<TD></TD>
						<TD></TD>
					</TR>
					<TR id="pnlInstInfo">
						<TD style="WIDTH: 121px">Inst ID From</TD>
						<TD style="WIDTH: 141px"><INPUT class="InputText" id="txtFromInstID_Inst" style="WIDTH: 90px; HEIGHT: 20px" type="text"
								maxLength="14" onchange="CopyTo(this.value,'txtToInstID_Inst');" size="10" name="txtFromInstID_Inst" runat="server"></TD>
						<TD style="WIDTH: 39px">To</TD>
						<TD style="WIDTH: 137px"><INPUT class="InputText" id="txtToInstID_Inst" style="WIDTH: 90px; HEIGHT: 20px" type="text"
								maxLength="14" size="13" name="txtToInstID_Inst" runat="server"></TD>
						<TD style="WIDTH: 101px">&nbsp;Branch</TD>
						<TD>&nbsp;<INPUT class="InputText" id="txtBranch_Inst" style="WIDTH: 72px; HEIGHT: 20px" type="text"
								maxLength="6" size="6" name="txtBranch_Inst" runat="server">&nbsp;<INPUT class="inputbutton" id="cmdSearchBranch_Inst" style="WIDTH: 20px; HEIGHT: 20px"
								onclick="cmdSearchBranch_onclick()" type="button" value="..." name="cmdSearchBranch_Inst" runat="server"></TD>
						<TD></TD>
						<TD></TD>
					</TR>
					<TR>
						<TD style="WIDTH: 121px; HEIGHT: 28px"><asp:label id="lblDateFrom" Runat="server">Disp Entry On From</asp:label></ASP:ADROTATOR></TD>
						<TD style="WIDTH: 141px; HEIGHT: 28px"><INPUT class="InputText" id="txtFromDate" style="WIDTH: 90px; HEIGHT: 20px" type="text"
								maxLength="10" size="8" value="dd/mm/yyyy" name="txtFromDate" runat="server"></TD>
						<TD style="WIDTH: 39px; HEIGHT: 28px">To</TD>
						<TD style="WIDTH: 137px; HEIGHT: 28px"><INPUT class="InputText" id="txtToDate" style="WIDTH: 90px; HEIGHT: 20px" type="text" maxLength="10"
								size="8" value="dd/mm/yyyy" name="txtToDate" runat="server"></TD>
						<TD style="WIDTH: 101px; HEIGHT: 28px"></TD>
						<TD style="WIDTH: 128px; HEIGHT: 28px"></TD>
						<td style="WIDTH: 39px; HEIGHT: 28px"></td>
						<td style="HEIGHT: 28px" align="right"></td>
					</TR>
					<TR>
						<TD align="right" colSpan="8"><INPUT id="ExportType" style="WIDTH: 19px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="PDF" name="ExportType" runat="server"><INPUT id="RptXml" style="WIDTH: 32px; HEIGHT: 19px" type="hidden" size="1" name="RptXml"
								runat="server"><INPUT id="hdnReportName" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" name="hdnBottomMargin" runat="server"><INPUT id="hdnTopMargin" style="WIDTH: 25px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="2" name="hdnTopMargin" runat="server"> <INPUT id="hdnCharsPerRow" style="WIDTH: 27px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="91" name="hdnCharsPerRow" runat="server"> <INPUT id="hdnPrintedStny" style="WIDTH: 24px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="N" name="hdnPrintedStny" runat="server"> <INPUT id="hdnLinesPerPage" style="WIDTH: 29px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="75" name="hdnLinesPerPage" runat="server"> <INPUT id="hdnLeftMargin" style="WIDTH: 21px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="2" name="hdnLeftMargin" runat="server"> <INPUT id="hdnFormFeed" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="Y" name="hdnFormFeed" runat="server"> <INPUT id="hdnRightMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="2" name="hdnRightMargin" runat="server"> <INPUT id="hdnBottomMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="2" name="hdnBottomMargin" runat="server"><INPUT id="DisplayType" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="VIEW" name="DisplayType" runat="server">&nbsp;&nbsp;&nbsp;&nbsp;
							<asp:checkbox id="chkTextFile" runat="server" Width="68px" Text="Text File"></asp:checkbox>&nbsp;
							<asp:button id="cmdView" accessKey="v" runat="server" Width="80px" CssClass="inputbutton" Height="20px"
								Text="View Report"></asp:button>&nbsp;<INPUT class="inputButton" id="cmdConfig" style="WIDTH: 80px; HEIGHT: 20px" accessKey="f"
								onclick="configOnclick()" type="button" value="Configure" name="cmdConfig"> <INPUT class="inputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="C"
								onclick="cmdClearOnclick()" type="button" value="Clear" name="cmdClear"></TD>
					</TR>
				</TABLE>
			</DIV>
		</form>
	</BODY>
</HTML>
