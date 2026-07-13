<%@ Page language="c#" Codebehind="frmClientDetails.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.ClientDetails" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>Client Details</title>
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/tabsheet.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/IndividualAccnt.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
		<script>
		function body_onload()
		{		
			//alert("hi");	
			
			
					try
					{
						addhandlers(document.all);
							var sTradingIdLen = getKeyValueSetting('TRADING_ID_LENGTH','NSDL') ;
							document.all("txtTradingID").maxLength=sTradingIdLen;
						//alert(document.all("txtLedgerOut").value);
						if(document.all("txtIntOnOutstanding").value.substring(0,1) == "-")
						{
						document.all("txtLedgerOut").value = document.all("txtIntOnOutstanding").value.replace("-","") +  " Dr";
						}
						document.all("txtIntOnOutstanding").value = 0;
						//alert(oArgrequest.clientid);
						if(document.all("hdnFrmSubOnload").value == "true")
						{
							var oArgrequest = window.dialogArguments;						
							document.all("txtClientIdSearch").value=oArgrequest.clientid;						
							document.forms[0].submit(); 				
						}
						return false;
					}
					catch(err)
					{					
						return false;
					}
		}
		function getSignatureClientId()
		{
			return document.all("txtClientId").value;
		}
		
		function cmdSearchSourceClient_Onclick()
		{
			var retVal; 
			var oArg = null;
			var oArg = new Object();
			
			retVal = window.showModalDialog("../NSDL/FrameBOClientHelpList.htm"); 	
			if(retVal == null)
			{
				return;
			}	
			document.all("txtClientIdSearch").value=retVal.ClientId;
		}
		
		function ClearDetails()
		{
				document.all("txtClientIdSearch").value="";
				document.all("txtClientId").value="";
				document.all("txtClientFirstName").value="";
				document.all("txtClientSecondName").value="";
				document.all("txtClientThirdName").value="";
				document.all("txtBenType").value="";
				document.all("txtBenCat").value="";
				document.all("txtStatus").value="";
				document.all("txtKycComp").value="";
				document.all("txtReason").value="";
				document.all("txtAvlNomi").value="";
				document.all("txtBillScheme").value="";
				document.all("txtLastTrnDate").value="";
				document.all("txtLastBillAmt").value="";
				document.all("txtForDate").value="";
				document.all("txtTodate").value="";
				document.all("txtTempBillAmt").value="";
				document.all("txttempForDate").value="";
				document.all("txttempToDate").value="";
				document.all("txtDorBillAmt").value="";
				document.all("txtUnprintBillAmt").value="";
				document.all("txtLedgerOut").value="";
				document.all("txtDues").value="";
				document.all("txtTradingID").value="";
				document.all("txtHoldingAvailable").value="";	
				document.all("txtBSDAFlag").value="";	
				document.all("txtRGESSFlag").value="";	
				document.all("txtExcludeTrading").value="";	
				document.all("txtIntOnOutstanding").value="";	
				document.all("txtLedgerOutAsOn").value="";	
				document.all("txtECSFlag").value="";	
				document.all("txtECSRemark").value="";	
				document.all("txtbranchcode").value="";
				document.all("txtbranchname").value=""; 
				document.all("txtDormancyStatus").value="";
                document.all("txtDues1").value = "";
                document.all("txtAccountFreezeStatus").value ="";
                document.all("txtAccountFreezeReason").value = "";
                document.all("txtAccountClosingDate").value = ""; 
				document.getElementById("BtnBillSchemePDF").disabled = true;

				//document.all("BtnBillSchemePDF").enable = false;
				return false;
		}
		
		function validSearch()
		{
				//alert("hi");
				if(document.all("txtClientIdSearch").value=="")
					{
						alert("Please Enter Client ID");
						return false;
					}
				/*else if(!isFinite(document.all("txtClientIdSearch").value))
					{
						alert("Client id should be numeric.");
						return false;
					}*/
				else if(document.all("txtClientIdSearch").value.length < 8)
					{
						alert("Invalid Client ID");
						return false;
					}
				else
					{
						return true;
				}
		}
		
		function SetReport(RName)
		{		
			var xml1  = "";
			var ExpType = "PDF";
			var ClientID=document.all("txtClientId").value
			Get_DP_Details();
			
			if(ClientID=="")
			{
				alert("Search Is Not Complete.");
				return false;
			}			
			else if(ClientID.length < 8)
			{
				alert("Enter 8 digits Client ID");
				return false;
			}
			
			    ///ledger report
			if(RName == "LedgerStatement")
			{		
				var RPTFile  = "RPT_FA_LedgerStatemenTClients.rpt";						
				
				if(document.all("hdnFyStartDate").value == "")
				{
					alert("Financial year start date not supplied.");
					return false;
				}

				var vtype = "Clients" ;
                var fdate = document.all("txtForDate").value;
				var tdate = document.all("hdnCurrentDate").value;
				var f_id  =ClientID;
				var t_id =ClientID;
				var DrillDown = "N";

				xml1 += "<REQUEST>";
				xml1 += "<REPORT REPORTNAME=\"XYZ\" EXPORTTYPE=\"";
				xml1 +=ExpType;
				xml1 +="\" RPTNAME=\"" + RPTFile + "\">";
				xml1 += "<PARAMETERS>";
				xml1 += "<PARAM NAME=\"@vtype\" VALUE=\"" +vtype+ "\" TYPE=\"STRING\" SIZE=\"12\" />";
				xml1 += "<PARAM NAME=\"@fdate\" VALUE=\"" +fdate+ "\" TYPE=\"DATETIME\" SIZE=\"2\" />";
				xml1 += "<PARAM NAME=\"@tdate\" VALUE=\"" +tdate+ "\" TYPE=\"DATETIME\" SIZE=\"2\" />";
				xml1 += "<PARAM NAME=\"@f_id\" VALUE=\"" +f_id + "\" TYPE=\"STRING\" SIZE=\"8\" />";
				xml1 += "<PARAM NAME=\"@t_id\" VALUE=\"" +t_id+ "\" TYPE=\"STRING\" SIZE=\"8\" />";
				xml1 += "<PARAM NAME=\"@DrillDown\" VALUE=\"" +DrillDown+ "\" TYPE=\"STRING\" SIZE=\"1\" />";
				xml1 += "</PARAMETERS>";
				xml1 += "<FORMULAFIELDS>";
				xml1 += "<FRMFLD NAME=\"a0\" VALUE=\""+ address0 +"\" />";
				xml1 += "<FRMFLD NAME=\"a1\" VALUE=\""+ address1 +"\" />";
				xml1 += "<FRMFLD NAME=\"a2\" VALUE=\""+ address2 +"\" />";
				xml1 += "<FRMFLD NAME=\"a3\" VALUE=\""+ address3 +"\" />";
				xml1 += "<FRMFLD NAME=\"f_date\" VALUE=\""+ fdate +"\" />";
				xml1 += "<FRMFLD NAME=\"t_date\" VALUE=\""+ tdate +"\" />";
				xml1 += "<FRMFLD NAME=\"ff_vtype\" VALUE=\""+"0"+"\" />";
				xml1 += "</FORMULAFIELDS>";
				xml1 += "<DISPLAYSETTING TYPE=\"VIEW\" />";
				xml1 += "</REPORT>";
				xml1 += "</REQUEST>";
				
				//alert(xml1);
				document.all("Rptxml").value = escape(xml1);						
				return true;
			}
				
			if(RName == "BillStatement")
			{
				var RPTFile  = "RPT_BIL_CLIENTBILL_DETAILS.rpt";						
				if(document.all("txtForDate").value == "" || document.all("txtTodate").value == "")
				{
					alert("Bill details not available.");
					return false;
				}

				var BillType = "GN" ;
				var Branch = "NULL";
				var Scheme = "NULL";
				var FromDate  = document.all("txtForDate").value;
				var ToDate = document.all("txtTodate").value;
				var FromClient = ClientID;
				var ToClient  =ClientID;
				var GroupId = "NULL";
				var PrintClosedAc = "Y";
				var DPEvent = "N";
				var MultipleBill = "N";
				var VoucherBalance = "1";
				var ClientList = "NULL";
				var NsdlCharges = "N";
				
			
				xml1 += "<REQUEST>";
				xml1 += "<REPORT REPORTNAME=\"XYZ\" EXPORTTYPE=\"";
				xml1 +=ExpType;
				xml1 +="\" RPTNAME=\"" + RPTFile + "\">";
				xml1 += "<PARAMETERS>";
				xml1 += "<PARAM NAME=\"@BillType\" VALUE=\"" +BillType+ "\" TYPE=\"STRING\" SIZE=\"2\" />";
				xml1 += "<PARAM NAME=\"@Branch\" VALUE=\"" +Branch+ "\" TYPE=\"STRING\" SIZE=\"6\" />";
				xml1 += "<PARAM NAME=\"@Scheme\" VALUE=\"" +Scheme+ "\" TYPE=\"STRING\" SIZE=\"3\" />";
				xml1 += "<PARAM NAME=\"@FromDate\" VALUE=\"" +FromDate + "\" TYPE=\"DATETIME\" SIZE=\"8\" />";
				xml1 += "<PARAM NAME=\"@ToDate\" VALUE=\"" +ToDate+ "\" TYPE=\"DATETIME\" SIZE=\"8\" />";
				xml1 += "<PARAM NAME=\"@FromClient\" VALUE=\"" +FromClient+ "\" TYPE=\"INT\" SIZE=\"1\" />";
				xml1 += "<PARAM NAME=\"@ToClient\" VALUE=\"" +ToClient+ "\" TYPE=\"INT\" SIZE=\"1\" />";
				xml1 += "<PARAM NAME=\"@GroupId\" VALUE=\"" +GroupId+ "\" TYPE=\"STRING\" SIZE=\"10\" />";
				xml1 += "<PARAM NAME=\"@PrintClosedAc\" VALUE=\"" +PrintClosedAc+ "\" TYPE=\"STRING\" SIZE=\"1\" />";
				xml1 += "<PARAM NAME=\"@DPEvent\" VALUE=\"" +DPEvent+ "\" TYPE=\"STRING\" SIZE=\"1\" />";
				xml1 += "<PARAM NAME=\"@MultipleBill\" VALUE=\"" +MultipleBill+ "\" TYPE=\"STRING\" SIZE=\"1\" />";
				xml1 += "<PARAM NAME=\"@VoucherBalance\" VALUE=\"" +VoucherBalance+ "\" TYPE=\"STRING\" SIZE=\"1\" />";
				xml1 += "<PARAM NAME=\"@ClientList\" VALUE=\"" +ClientList+ "\" TYPE=\"STRING\" SIZE=\"1000\" />";
				xml1 += "<PARAM NAME=\"@NsdlCharges\" VALUE=\"" +NsdlCharges+ "\" TYPE=\"STRING\" SIZE=\"1\" />";
				xml1 += "</PARAMETERS>";
				xml1 += "<FORMULAFIELDS>";
				xml1 += "<FRMFLD NAME=\"a0\" VALUE=\""+ address0 +"\" />";
				xml1 += "<FRMFLD NAME=\"a1\" VALUE=\""+ address1 +"\" />";
				xml1 += "<FRMFLD NAME=\"a2\" VALUE=\""+ address2 +"\" />";
				xml1 += "<FRMFLD NAME=\"a3\" VALUE=\""+ address3 +"\" />";
				xml1 += "<FRMFLD NAME=\"FromDate\" VALUE=\""+ FromDate +"\" />";
				xml1 += "<FRMFLD NAME=\"ToDate\" VALUE=\""+ ToDate +"\" />";
				//xml1 += "<FRMFLD NAME=\"b_date\" VALUE=\""+"1000"+"\" />";
				xml1 += "</FORMULAFIELDS>";
				xml1 += "<DISPLAYSETTING TYPE=\"VIEW\" />";
				xml1 += "</REPORT>";
				xml1 += "</REQUEST>";
				
				//alert(xml1);
				document.all("Rptxml").value = escape(xml1);						
				return true;	
			}
				
			if(RName == "TempStatement")
			{
				var RPTFile  = "RPT_BIL_CLIENTBILL_DETAILS.rpt";					
				
				if(document.all("txttempForDate").value == "" || document.all("txttempToDate").value == "")
				{
					alert("Temporary Bill details not available.");
					return false;
				}

				var BillType = "TM" ;
				var Branch = "NULL";
				var Scheme = "NULL";
				var FromDate  = document.all("txttempForDate").value;
				var ToDate = document.all("txttempToDate").value;
				var FromClient = ClientID;
				var ToClient  =ClientID;
				var GroupId = "NULL";
				var PrintClosedAc = "Y";
				var DPEvent = "Y";
				var MultipleBill = "N";
				var VoucherBalance = "1";
				var ClientList = "NULL";
				var NsdlCharges = "N";
				
			
				xml1 += "<REQUEST>";
				xml1 += "<REPORT REPORTNAME=\"XYZ\" EXPORTTYPE=\"";
				xml1 +=ExpType;
				xml1 +="\" RPTNAME=\"" + RPTFile + "\">";
				xml1 += "<PARAMETERS>";
				xml1 += "<PARAM NAME=\"@BillType\" VALUE=\"" +BillType+ "\" TYPE=\"STRING\" SIZE=\"2\" />";
				xml1 += "<PARAM NAME=\"@Branch\" VALUE=\"" +Branch+ "\" TYPE=\"STRING\" SIZE=\"6\" />";
				xml1 += "<PARAM NAME=\"@Scheme\" VALUE=\"" +Scheme+ "\" TYPE=\"STRING\" SIZE=\"3\" />";
				xml1 += "<PARAM NAME=\"@FromDate\" VALUE=\"" +FromDate + "\" TYPE=\"DATETIME\" SIZE=\"8\" />";
				xml1 += "<PARAM NAME=\"@ToDate\" VALUE=\"" +ToDate+ "\" TYPE=\"DATETIME\" SIZE=\"8\" />";
				xml1 += "<PARAM NAME=\"@FromClient\" VALUE=\"" +FromClient+ "\" TYPE=\"INT\" SIZE=\"1\" />";
				xml1 += "<PARAM NAME=\"@ToClient\" VALUE=\"" +ToClient+ "\" TYPE=\"INT\" SIZE=\"1\" />";
				xml1 += "<PARAM NAME=\"@GroupId\" VALUE=\"" +GroupId+ "\" TYPE=\"STRING\" SIZE=\"10\" />";
				xml1 += "<PARAM NAME=\"@PrintClosedAc\" VALUE=\"" +PrintClosedAc+ "\" TYPE=\"STRING\" SIZE=\"1\" />";
				xml1 += "<PARAM NAME=\"@DPEvent\" VALUE=\"" +DPEvent+ "\" TYPE=\"STRING\" SIZE=\"1\" />";
				xml1 += "<PARAM NAME=\"@MultipleBill\" VALUE=\"" +MultipleBill+ "\" TYPE=\"STRING\" SIZE=\"1\" />";
				xml1 += "<PARAM NAME=\"@VoucherBalance\" VALUE=\"" +VoucherBalance+ "\" TYPE=\"STRING\" SIZE=\"1\" />";
				xml1 += "<PARAM NAME=\"@ClientList\" VALUE=\"" +ClientList+ "\" TYPE=\"STRING\" SIZE=\"1000\" />";
				xml1 += "<PARAM NAME=\"@NsdlCharges\" VALUE=\"" +NsdlCharges+ "\" TYPE=\"STRING\" SIZE=\"1\" />";
				xml1 += "</PARAMETERS>";
				xml1 += "<FORMULAFIELDS>";
				xml1 += "<FRMFLD NAME=\"a0\" VALUE=\""+ address0 +"\" />";
				xml1 += "<FRMFLD NAME=\"a1\" VALUE=\""+ address1 +"\" />";
				xml1 += "<FRMFLD NAME=\"a2\" VALUE=\""+ address2 +"\" />";
				xml1 += "<FRMFLD NAME=\"a3\" VALUE=\""+ address3 +"\" />";
				xml1 += "<FRMFLD NAME=\"FromDate\" VALUE=\""+ FromDate +"\" />";
				xml1 += "<FRMFLD NAME=\"ToDate\" VALUE=\""+ ToDate +"\" />";
				//xml1 += "<FRMFLD NAME=\"b_date\" VALUE=\""+"1000"+"\" />";
				xml1 += "</FORMULAFIELDS>";
				xml1 += "<DISPLAYSETTING TYPE=\"VIEW\" />";
				xml1 += "</REPORT>";
				xml1 += "</REQUEST>";
				
				//alert(xml1);
				document.all("Rptxml").value = escape(xml1);						
				return true;
			}
				
			if(RName == "DormantStatement")
			{
				var RPTFile  = "RPT_BIL_DormantBill.rpt";						
				var sClientid="";
				if(document.all("txtClientIdSearch").value=="")
			{
				sClientid= "ALL";
			}
			else
			{
				sClientid= document.all("txtClientIdSearch").value;
			}
				//var vtype = "Clients" ;
				//var fdate = "01/04/2007";
				//var tdate = "31/03/2008";
				//var f_id  =ClientID;
				//var t_id =ClientID;
				//var DrillDown = "N";

				xml1 += "<REQUEST>";
				xml1 += "<REPORT REPORTNAME=\"XYZ\" EXPORTTYPE=\"";
				xml1 +=ExpType;
				xml1 +="\" RPTNAME=\"" + RPTFile + "\">";
				xml1 += "<PARAMETERS>";
				
				xml1 += "<PARAM NAME=\"@ClientId\" VALUE=\"" +sClientid+ "\" TYPE=\"INT\" SIZE=\"8\" />";
				//xml1 += "<PARAM NAME=\"@fdate\" VALUE=\"" +fdate+ "\" TYPE=\"DATETIME\" SIZE=\"2\" />";
				//xml1 += "<PARAM NAME=\"@tdate\" VALUE=\"" +tdate+ "\" TYPE=\"DATETIME\" SIZE=\"2\" />";
				//xml1 += "<PARAM NAME=\"@f_id\" VALUE=\"" +f_id + "\" TYPE=\"STRING\" SIZE=\"8\" />";
				//xml1 += "<PARAM NAME=\"@t_id\" VALUE=\"" +t_id+ "\" TYPE=\"STRING\" SIZE=\"8\" />";
				//xml1 += "<PARAM NAME=\"@DrillDown\" VALUE=\"" +DrillDown+ "\" TYPE=\"STRING\" SIZE=\"1\" />";
				xml1 += "</PARAMETERS>";
				xml1 += "<DISPLAYSETTING TYPE=\"VIEW\" />";
				xml1 += "</REPORT>";
				xml1 += "</REQUEST>";
				
				//alert(xml1);
				document.all("Rptxml").value = escape(xml1);
				return true;		
			}
				
			if(RName == "ClientMstrStatement")
			{
				var RPTFile  = "RPT_CLI_AccountDetails.rpt";						
				//var RName = "LedgerStatement";

				var C_fd = ClientID;
				var C_td = ClientID;
				var branch = "ALL";
				var fdate  ="NULL";
				var tdate ="NULL";
				var Pan_No = "NULL";
				

				xml1 += "<REQUEST>";
				xml1 += "<REPORT REPORTNAME=\"XYZ\" EXPORTTYPE=\"";
				xml1 +=ExpType;
				xml1 +="\" RPTNAME=\"" + RPTFile + "\">";
				xml1 += "<PARAMETERS>";
				xml1 += "<PARAM NAME=\"@C_fd\" VALUE=\"" +C_fd+ "\" TYPE=\"INT\" SIZE=\"12\" />";
				xml1 += "<PARAM NAME=\"@C_td\" VALUE=\"" +C_td+ "\" TYPE=\"INT\" SIZE=\"2\" />";
				xml1 += "<PARAM NAME=\"@branch\" VALUE=\"" +branch+ "\" TYPE=\"STRING\" SIZE=\"6\" />";
				xml1 += "<PARAM NAME=\"@fdate\" VALUE=\"" +fdate + "\" TYPE=\"STRING\" SIZE=\"12\" />";
				xml1 += "<PARAM NAME=\"@tdate\" VALUE=\"" +tdate+ "\" TYPE=\"STRING\" SIZE=\"12\" />";
				xml1 += "<PARAM NAME=\"@Pan_No\" VALUE=\"" +Pan_No+ "\" TYPE=\"STRING\" SIZE=\"10\" />";
				xml1 += "<PARAM NAME=\"@CALLER\" VALUE=\"" +"DM"+ "\" TYPE=\"STRING\" SIZE=\"255\" />";
				xml1 += "<PARAM NAME=\"@ClientList\" VALUE=\"" +C_fd+ "\" TYPE=\"STRING\" SIZE=\"8000\" />";
				xml1 += "</PARAMETERS>";
				xml1 += "<FORMULAFIELDS>";
				xml1 += "<FRMFLD NAME=\"a0\" VALUE=\""+ address0 +"\" />";
				xml1 += "<FRMFLD NAME=\"a1\" VALUE=\""+ address1 +"\" />";
				xml1 += "<FRMFLD NAME=\"a2\" VALUE=\""+ address2 +"\" />";
				xml1 += "<FRMFLD NAME=\"a3\" VALUE=\""+ address3 +"\" />";
				//xml1 += "<FRMFLD NAME=\"b_date\" VALUE=\""+"1000"+"\" />";
				xml1 += "</FORMULAFIELDS>";
				xml1 += "<DISPLAYSETTING TYPE=\"VIEW\" />";
				xml1 += "</REPORT>";
				xml1 += "</REQUEST>";
				
				//alert(xml1);
				document.all("Rptxml").value = escape(xml1);
				return true;	
			}
				
			if(RName == "PendingStatement")
			{
				var RPTFile  = "RPT_PendingSlips.rpt";						
				
				var sClientId="";
				sClientId=document.all("txtClientIdSearch").value;
				xml1 += "<REQUEST>";
				xml1 += "<REPORT REPORTNAME=\"XYZ\" EXPORTTYPE=\"";
				xml1 +=ExpType;
				xml1 +="\" RPTNAME=\"" + RPTFile + "\">";
				xml1 += "<PARAMETERS>";
				xml1 += "<PARAM NAME=\"@InstCode\" VALUE=\"" +"ALL"+ "\" TYPE=\"STRING\" SIZE=\"10\" />";
				xml1 += "<PARAM NAME=\"@ClientId\" VALUE=\"" +sClientId+ "\" TYPE=\"INT\" SIZE=\"10\" />";
				//xml1 += "<PARAM NAME=\"@tdate\" VALUE=\"" +tdate+ "\" TYPE=\"DATETIME\" SIZE=\"2\" />";
				//xml1 += "<PARAM NAME=\"@f_id\" VALUE=\"" +f_id + "\" TYPE=\"STRING\" SIZE=\"8\" />";
				//xml1 += "<PARAM NAME=\"@t_id\" VALUE=\"" +t_id+ "\" TYPE=\"STRING\" SIZE=\"8\" />";
				//xml1 += "<PARAM NAME=\"@DrillDown\" VALUE=\"" +DrillDown+ "\" TYPE=\"STRING\" SIZE=\"1\" />";
				xml1 += "</PARAMETERS>";
				xml1 += "<DISPLAYSETTING TYPE=\"VIEW\" />";
				xml1 += "</REPORT>";
				xml1 += "</REQUEST>";
				
				//alert(xml1);
				document.all("Rptxml").value = escape(xml1);
				return true;	
			}
				
			if(RName == "HoldingStatement")
			{
				var RPTFile  = "RPT_NSDL_TRN_STATEMENT_HOLDING.rpt";						
				var defaultNotes = "Any discrepancy in the statement should be brought to the notice of within one month from the date of the statement.";
				var strUserID = document.all("hdnUser").value;
				var sClientid = document.all("txtClientIdSearch").value;
				if(document.all("hdnHoldDate").value == "")
				{
					alert("Holding date not supplied.");
					return false;
				}
				
				var isTransORHold="HOLD";
				var sValueCSV=document.all('hdnHoldDate').value +","+ document.all('hdnHoldDate').value +","+ sClientid +","+ sClientid +","+ isTransORHold;
				if(!GET_DECRIPTION_FOR_CODE('','HOLDINGRECO',sValueCSV,''))
				{
					return false;
				}	
				
				var ClientType = "SC" ;
				var Branch = "ALL";
				var HoldDate = document.all("HDate").value;
				var FClient  = ClientID;
				var TClient = ClientID;
				var GroupClient = "A";
				var GroupID  = -1;
				var Scheme = "ALL";
				var SortOrder = "";
				var UserID  = strUserID;
				var SKIPCLOSED = 0;
				var SETTLEMENT_NO = "ALL";
				var Market_Type = -1;
				var ISIN  ="ALL";
				var AC_TYPE = -1;
				var PAN_NO = "NULL";
				var AcctType = "NULL",AcctSubtype = "NULL",SortBy = "CLIENT_ID";
				xml1 += "<REQUEST>";
				xml1 += "<REPORT REPORTNAME=\"XYZ\" EXPORTTYPE=\"";
				xml1 +=ExpType;
				xml1 +="\" RPTNAME=\"" + RPTFile + "\">";
				xml1 += "<PARAMETERS>";
				xml1 += "<PARAM NAME=\"@ClientType\" VALUE=\"" +ClientType+ "\" TYPE=\"STRING\" SIZE=\"2\" />";
				xml1 += "<PARAM NAME=\"@Branch\" VALUE=\"" +Branch+ "\" TYPE=\"STRING\" SIZE=\"6\" />";
				xml1 += "<PARAM NAME=\"@HoldDate\" VALUE=\"" +HoldDate+ "\" TYPE=\"STRING\" SIZE=\"10\" />";
				xml1 += "<PARAM NAME=\"@FClient\" VALUE=\"" +FClient + "\" TYPE=\"INT\" SIZE=\"8\" />";
				xml1 += "<PARAM NAME=\"@TClient\" VALUE=\"" +TClient+ "\" TYPE=\"INT\" SIZE=\"8\" />";
				xml1 += "<PARAM NAME=\"@GroupClient\" VALUE=\"" +GroupClient+ "\" TYPE=\"STRING\" SIZE=\"1\" />";
				xml1 += "<PARAM NAME=\"@GroupID\" VALUE=\"" +GroupID+ "\" TYPE=\"INT\" SIZE=\"1\" />";
				xml1 += "<PARAM NAME=\"@Scheme\" VALUE=\"" +Scheme+ "\" TYPE=\"STRING\" SIZE=\"5\" />";
				xml1 += "<PARAM NAME=\"@SortOrder\" VALUE=\"" +SortOrder+ "\" TYPE=\"STRING\" SIZE=\"2\" />";
				xml1 += "<PARAM NAME=\"@UserID\" VALUE=\"" +UserID+ "\" TYPE=\"STRING\" SIZE=\"8\" />";
				xml1 += "<PARAM NAME=\"@SKIPCLOSED\" VALUE=\"" +SKIPCLOSED+ "\" TYPE=\"INT\" SIZE=\"1\" />";
				xml1 += "<PARAM NAME=\"@SETTLEMENT_NO\" VALUE=\"" +SETTLEMENT_NO+ "\" TYPE=\"STRING\" SIZE=\"7\" />";
				xml1 += "<PARAM NAME=\"@Market_Type\" VALUE=\"" +Market_Type+ "\" TYPE=\"INT\" SIZE=\"1\" />";
				xml1 += "<PARAM NAME=\"@ISIN\" VALUE=\"" +ISIN+ "\" TYPE=\"STRING\" SIZE=\"12\" />";
				xml1 += "<PARAM NAME=\"@AC_TYPE\" VALUE=\"" +AC_TYPE+ "\" TYPE=\"INT\" SIZE=\"1\" />";
				xml1 += "<PARAM NAME=\"@PAN_NO\" VALUE=\"" +PAN_NO+ "\" TYPE=\"STRING\" SIZE=\"10\" />";
				xml1 += "<PARAM NAME=\"@CallerContext\" VALUE=\"" + -1 + "\" TYPE=\"INT\" SIZE=\"1\" />";
				xml1 += "<PARAM NAME=\"@ACCT_TYPE\" VALUE=\"" + AcctType + "\" TYPE=\"INT\" SIZE=\"1\" />";
				xml1 += "<PARAM NAME=\"@ACCT_SUBTYPE\" VALUE=\"" + AcctSubtype + "\" TYPE=\"INT\" SIZE=\"1\" />";
				xml1 += "<PARAM NAME=\"@SORT_BY\" VALUE=\"" + SortBy + "\" TYPE=\"STRING\" SIZE=\"50\" />";
				
				xml1 += "</PARAMETERS>";
				xml1 += "<FORMULAFIELDS>";
				xml1 += "<FRMFLD NAME=\"a0\" VALUE=\""+"abc"+"\" />";
				xml1 += "<FRMFLD NAME=\"a1\" VALUE=\""+"abc"+"\" />";
				xml1 += "<FRMFLD NAME=\"a2\" VALUE=\""+"abc"+"\" />";
				xml1 += "<FRMFLD NAME=\"a3\" VALUE=\""+"abc"+"\" />";
				xml1 += "<FRMFLD NAME=\"b_date\" VALUE=\""+"1000"+"\" />";
				xml1 += "<FRMFLD NAME=\"Footer\" VALUE=\""+defaultNotes+"\" />";
				xml1 += "</FORMULAFIELDS>";
				xml1 += "<DISPLAYSETTING TYPE=\"VIEW\" />";
				xml1 += "</REPORT>";
				xml1 += "</REQUEST>";
				
				//alert(xml1);
				document.all("Rptxml").value = escape(xml1);
				return true;	
			}
		
		}
		
		function addhandlers(f)
			{
			
				for(var i = 0; i < f.length; i++)
				{
					var e = f[i];  
					if (e.name == "txtClientIdSearch")
					{        
			        
						e.onkeypress = new Function ("eventHandler('NUMBER')") ;	
						return true;
					}	
				}
				return true ;
	      }

		</script>
	    <style type="text/css">
            .auto-style1 {
                height: 26px;
                width: 859px;
            }
            .auto-style4 {
                width: 1261px;
            }
            .auto-style5 {
                height: 20px;
                width: 1261px;
            }
            .auto-style7 {
                height: 20px;
            }
            .auto-style9 {
                width: 169px;
                height: 20px;
            }
            .auto-style10 {
                height: 17px;
            }
            .auto-style13 {
                height: 11px;
            }
            .auto-style15 {
                height: 11px;
                width: 1261px;
            }
            .auto-style18 {
                width: 829px;
            }
            .auto-style19 {
                width: 829px;
                height: 20px;
            }
            .auto-style20 {
                height: 17px;
                width: 829px;
            }
            .auto-style21 {
                height: 11px;
                width: 829px;
            }
            .auto-style22 {
                width: 859px;
            }
            .auto-style23 {
                width: 859px;
                height: 20px;
            }
            .auto-style24 {
                height: 17px;
                width: 859px;
            }
            .auto-style25 {
                height: 11px;
                width: 859px;
            }
            .auto-style26 {
                height: 17px;
                width: 1261px;
            }
            .auto-style27 {
                height: 26px;
                width: 774px;
            }
            .auto-style28 {
                width: 774px;
            }
            .auto-style29 {
                width: 774px;
                height: 20px;
            }
            .auto-style30 {
                height: 17px;
                width: 774px;
            }
            .auto-style31 {
                height: 11px;
                width: 774px;
            }
        </style>
	</HEAD>
	<body onload="InitializeMenuArea();body_onload();return addhandlers(document.all);">
		<DIV style="Z-INDEX: 1; POSITION: absolute; WIDTH: 96.48%; VISIBILITY: visible; TOP: 5px; LEFT: 40px">
			<form id="ClientDetails" method="post" runat="server">
				<table id="tbl" style="BORDER-BOTTOM: black 1px solid; BORDER-LEFT: black 1px solid; BORDER-TOP: black 1px solid; BORDER-RIGHT: black 1px solid"
					borderColor="white" cellSpacing="0" cellPadding="0" width="100%" border="0">
					<TR>
						<TD colspan="2"><asp:label id="lblTitle" runat="server" Font-Bold="True" Font-Size="X-Small" CssClass="pagetitle"
								Height="8px">Client Details Master</asp:label></TD>
					</TR>
					<TR>
						<TD><asp:label id="lblMessage" runat="server" WIDTH="526px" ForeColor="Red"></asp:label></TD>
					</TR>
					<tr>
						<td><STRONG>&nbsp;Input Criteria</STRONG>&nbsp;&nbsp;&nbsp;&nbsp;Client ID :&nbsp; <INPUT class="InputText" id="txtClientIdSearch" style="WIDTH: 96px; HEIGHT: 20px" tabIndex="1"
								maxLength="8" size="10" name="txtClientIdSearch" runat="server">&nbsp;<BUTTON class="InputButton" id="cmdSearchSourceClient" style="WIDTH: 20px; HEIGHT: 20px"
								accessKey="S" onclick="cmdSearchSourceClient_Onclick();" tabIndex="2" runat="server" value="Save">...</BUTTON>&nbsp;
							<INPUT class="inputbutton" id="cmdSearch" style="WIDTH: 74px; HEIGHT: 20px" accessKey="E"
								onclick="return validSearch();" tabIndex="3" type="submit" value="Search" name="cmdSearch"
								runat="server">&nbsp; <INPUT class="inputbutton" id="cmdCancel" style="WIDTH: 74px; HEIGHT: 20px" accessKey="C"
								onclick="return ClearDetails();" tabIndex="4" type="submit" value="Cancel" name="cmdCancel" runat="server">
							<INPUT id="hdnHoldDate" style="WIDTH: 22px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="N" name="hdnHoldDate" runat="server"><INPUT id="hdnFyStartDate" style="WIDTH: 22px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="N" name="hdnFyStartDate" runat="server"><INPUT id="hdnCurrentDate" style="WIDTH: 22px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="N" name="hdnCurrentDate" runat="server"> <INPUT id="hdnUser" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								name="hdnBottomMargin" runat="server"> <INPUT id="HDate" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								name="HDate" runat="server">
						</td>
					</tr>
				</table>
				<TABLE id="tblClientDetails" style="BORDER-LEFT: black 1px solid; BORDER-RIGHT: black 1px solid"
					borderColor="white" cellSpacing="0" cellPadding="0" width="100%" border="0">
					<tr style="PADDING-BOTTOM:5px;PADDING-TOP:5px">
						<td colspan="2"><strong>&nbsp;Client Account Info.</strong></td>
					</tr>
					<tr>
						<td style="WIDTH: 1079px; HEIGHT: 26px">Client ID</td>
						<td class="auto-style1">
							<INPUT class="InputText" id="txtClientId" style="WIDTH: 80px; HEIGHT: 20px" tabIndex="3"
								readOnly maxLength="8" size="8" name="txtClientId" runat="server">
						</td>
                        <td class="auto-style4">Account Opening Date</td>
                        <TD class="auto-style18"><INPUT class="InputText" id="txtACopeningDate" style="WIDTH: 127px; HEIGHT: 20px" tabIndex="10"
								readOnly name="txtACopeningDate" runat="server" Height="20" value="dd/mm/yyyy" WIDTH="271"></TD>
                         <td class="auto-style4">Account Closing Date</td>
                        <TD class="auto-style18"><INPUT class="InputText" id="txtAccountClosingDate" style="WIDTH: 127px; HEIGHT: 20px" tabIndex="10"
								readOnly name="txtAccountClosingDate" runat="server" Height="20" value="dd/mm/yyyy" WIDTH="271"></TD>
						
					</tr>
					<tr>
						<td style="WIDTH: 1079px">
							First Holder
						</td>
						<td class="auto-style22"><INPUT class="InputText" id="txtClientFirstName" style="WIDTH: 224px; HEIGHT: 20px" tabIndex="4"
								readOnly size="32" name="txtClientFirstName" runat="server" Height="20" WIDTH="271">
						</td>
                        <TD class="auto-style4">First Holder PAN</TD>
                        <TD class="auto-style18"><INPUT class="InputText" id="txt1stHoldPAN" style="WIDTH: 127px; HEIGHT: 20px" tabIndex="8"
								readOnly size="38" name="txt1stHoldPAN" runat="server" Height="20"></TD>

                        <td class="auto-style27">Branch
						</td>
						<td style="HEIGHT: 26px"><INPUT class="InputText" id="txtbranchcode" style="WIDTH: 60px; HEIGHT: 20px" tabIndex="11"
								maxlength="6" size="38" name="txtbranchcode" runat="server" Height="20" WIDTH="271">&nbsp;
							<INPUT class="InputText" id="txtbranchname" style="WIDTH: 180px; HEIGHT: 20px" tabIndex="11"
								size="38" name="txtbranchname" runat="server" Height="20" WIDTH="271">
						</td>
						
					</tr>
					<tr>
						<td style="WIDTH: 1079px">Second Holder
						</td>
						<td class="auto-style22">
							<INPUT class="InputText" id="txtClientSecondName" style="WIDTH: 224px; HEIGHT: 20px" tabIndex="5"
								readOnly size="32" name="txtClientSecondName" runat="server">
						</td>
                        <TD class="auto-style4">Second Holder PAN</TD>
                        <TD class="auto-style18"><INPUT class="InputText" id="txt2ndHoldPAN" style="WIDTH: 127px; HEIGHT: 20px" tabIndex="10"
								readOnly name="2ndHoldPAN" runat="server" Height="20" WIDTH="271">
						</TD>
                        <TD class="auto-style28">KYC Compliance
						</TD>
						<TD><INPUT class="InputText" id="txtKycComp" style="WIDTH: 100px; HEIGHT: 20px" tabIndex="12"
								readOnly size="38" name="txtKycComp" runat="server" Height="20" WIDTH="271">
						</TD>
					</tr>
					<tr>
						<td style="WIDTH: 1079px">Third Holder
						</td>
						<td class="auto-style22"><INPUT class="InputText" id="txtClientThirdName" style="WIDTH: 224px; HEIGHT: 20px" tabIndex="6"
								readOnly size="32" name="txtClientThirdName" runat="server" Height="20" WIDTH="271">
						</td>
                        <TD class="auto-style4">Third Holder PAN</TD>
                        <TD class="auto-style18"><INPUT class="InputText" id="txt3rdHoldPAN" style="WIDTH: 127px; HEIGHT: 20px" tabIndex="12"
								readOnly size="38" name="txt3rdHoldPAN" runat="server" Height="20">
						</TD>
                        <TD class="auto-style28">If no then Reason
						</TD>
						<TD><INPUT class="InputText" id="txtReason" style="WIDTH: 222px; HEIGHT: 20px" tabIndex="13"
								readOnly size="31" name="txtReason" runat="server" Height="20" WIDTH="271">
						</TD>
					</tr>
					<TR>
						<TD>Beneficiary Category
						</TD>
						<TD class="auto-style22" ><INPUT class="InputText" id="txtBenCat" style="WIDTH: 200px; HEIGHT: 20px" tabIndex="9"
								readOnly size="38" name="txtBenCat" runat="server" Height="20" WIDTH="271">
						</TD>
						<TD class="auto-style4" >BSDA Flag</TD>
						<TD class="auto-style18" ><INPUT class="InputText" id="txtBSDAFlag" style="WIDTH: 127px; HEIGHT: 20px" tabIndex="12"
								readOnly maxLength="5" size="38" name="txtBSDAFlag" runat="server" Height="20"></TD>
                        <TD class="auto-style28">Exclude Trading
						</TD>
						<TD style="WIDTH: 169px"><INPUT class="InputText" id="txtExcludeTrading" style="WIDTH: 100px; HEIGHT: 20px" tabIndex="12"
								readOnly size="38" name="txtExcludeTrading" runat="server" Height="20" WIDTH="271">
						</TD>
					</TR>
					<TR>
						<TD class="auto-style7">ECS Flag</TD>
						<TD class="auto-style23"><INPUT class="InputText" id="txtECSFlag" runat="server" style="WIDTH: 125px; HEIGHT: 20px"
								size="8"></TD>
						
						<TD class="auto-style29">Trading ID
						</TD>
						<TD class="auto-style9"><INPUT class="InputText" id="txtTradingID" style="WIDTH: 100px; HEIGHT: 20px" tabIndex="12"
								readOnly size="38" name="txtKycComp" runat="server" Height="20" WIDTH="271">
						</TD>
                        <TD class="auto-style28">RGESS Flag</TD>
						<TD><INPUT class="InputText" id="txtRGESSFlag" style="WIDTH: 100px; HEIGHT: 20px" tabIndex="12"
								readOnly maxLength="5" size="38" name="txtRGESSFlag" runat="server" Height="20" WIDTH="271">
							<INPUT class="InputText" id="txtUnprintBillAmt" style="WIDTH: 80px; DISPLAY: none; HEIGHT: 20px"
								tabIndex="23" readOnly size="38" name="txtUnprintBillAmt" runat="server" Height="20"
								WIDTH="271">
						</TD>
                       
					</TR>
					<TR>
                        <TD class="auto-style10" >Beneficiary Type
						</TD>
						<TD class="auto-style24"><INPUT class="InputText" id="txtBenType" style="WIDTH: 125px; HEIGHT: 20px" tabIndex="7"
								readOnly size="38" name="txtBenType" runat="server" Height="20" WIDTH="271"></TD>			
                       
                        <TD class="auto-style30" >Beneficiary Status
						</TD>
						<TD class="auto-style10" ><INPUT class="InputText" id="txtStatus" style="WIDTH: 127px; HEIGHT: 20px" tabIndex="10"
								readOnly name="txtStatus" runat="server" Height="20" WIDTH="271">
						</TD>
                        <td class="auto-style5">Nominee Available
						</td>
						<td class="auto-style19"><INPUT class="InputText" id="txtAvlNomi" style="WIDTH: 127px; HEIGHT: 20px" tabIndex="11"
								readOnly size="38" name="txtAvlNomi" runat="server" Height="20">
						</td>
                        
					</TR>
                    <tr>
                     <TD class="auto-style13">Holding Available
						</TD>
						<TD class="auto-style25"><INPUT class="InputText" id="txtHoldingAvailable" style="WIDTH: 125px; HEIGHT: 20px" tabIndex="25"
								readOnly size="38" name="txtDues" runat="server" Height="20"></TD>

                          <td class="auto-style15">Digital Marking</td>

                        <TD class="auto-style21"><INPUT class="InputText" id="txtMarking" style="WIDTH: 127px; HEIGHT: 20px" tabIndex="10"
								readOnly name="txtMarking" runat="server" Height="20" WIDTH="271"></TD>
                         <TD class="auto-style26" >Sub Type</TD>
						<TD class="auto-style20"><INPUT class="InputText" id="txtSubType" style="WIDTH: 127px; HEIGHT: 20px" tabIndex="8"
								readOnly size="38" name="txtSubType" runat="server" Height="20"></TD>
                       
                    </tr>
                    <TD></TD>
    
                     <tr>
                     <TD class="auto-style13">Account Freeze Status 
						</TD>
						<TD class="auto-style25"><INPUT class="InputText" id="txtAccountFreezeStatus" style="WIDTH: 125px; HEIGHT: 20px" tabIndex="25"
								readOnly size="38" name="txtAccountFreezeStatus" runat="server" Height="20"></TD>
                    <td class="auto-style13">Account Freeze Reason 
						</td>
						<TD class="auto-style25"><INPUT class="InputText" id="txtAccountFreezeReason" style="WIDTH: 125px; HEIGHT: 20px" tabIndex="25"
								readOnly size="38" name="txtAccountFreezeReason" runat="server" Height="20"></TD>
                          <TD class="auto-style31">ECS Remark</TD>
						<TD vAlign="top" rowSpan="2" colspan="3">
							<TEXTAREA class="InputText" runat="server" id="txtECSRemark" style="WIDTH: 248px; HEIGHT: 40px">
							</TEXTAREA>
						</TD>

                          </tr>
                    <tr>
                      
                         <tr>
                        <td></td>
                      
                         </tr>

                    </tr>
					<TR>
						<td style="WIDTH: 1079px"><STRONG>Important Links :</STRONG></td>
						<td colspan="3">
							<span><INPUT class="inputbutton" id="cmdHoldDetails" style="WIDTH: 112px; HEIGHT: 20px" accessKey="S"
									onclick="return SetReport('HoldingStatement');" tabIndex="26" type="submit" value="Holding Details"
									name="cmdHoldDetails" runat="server"></span> <span><INPUT class="inputbutton" id="CmdPendingSlips" style="WIDTH: 110px; HEIGHT: 20px" accessKey="S"
									onclick="return SetReport('PendingStatement');" tabIndex="28" type="submit" value="Pending Slips" name="CmdPendingSlips" runat="server"></span>
							<span><INPUT class="inputbutton" id="CmdClientMstDetails" style="WIDTH: 131px; HEIGHT: 20px"
									accessKey="S" onclick="return SetReport('ClientMstrStatement');" tabIndex="27" type="submit"
									value="Client Master Details" name="CmdClientMstDetails" runat="server"> </span>
						</td>
					</TR>
				</TABLE>
				<table id="tblBillDetails" style="BORDER-BOTTOM: black 1px solid; BORDER-LEFT: black 1px solid; BORDER-TOP: black 1px solid; BORDER-RIGHT: black 1px solid"
					borderColor="white" cellSpacing="0" cellPadding="0" width="100%" border="0">
					<tr style="PADDING-BOTTOM:5px;PADDING-TOP:5px">
						<td colspan="2"><strong>Bill &amp; Other Details</strong></td>
					</tr>
					<tr>
						<td colspan="4" style="valign:center">
							<span style="MARGIN-RIGHT:8px">Bill Scheme </span><INPUT class="InputText" id="txtBillScheme" style="WIDTH: 125px; HEIGHT: 20px" tabIndex="15"
								readOnly size="38" name="txtBillScheme" runat="server" Height="20" WIDTH="271">&nbsp;<asp:Button ID="BtnBillSchemePDF" runat="server" Text="..." OnClick="BtnBillSchemePDF_Click" Enabled="False"  />
							<span style="MARGIN-LEFT:25px;MARGIN-RIGHT:8px">Last Transaction Date </span><INPUT class="InputText" id="txtLastTrnDate" style="WIDTH: 80px; HEIGHT: 20px" tabIndex="14"
								readOnly size="8" name="txtLastTrnDate" runat="server"> <span style="MARGIN-LEFT:25px;MARGIN-RIGHT:8px">
								Dormancy Status</span> <input class="InputText" id="txtDormancyStatus" style="WIDTH: 80px; HEIGHT: 20px" tabIndex="14"
								readOnly size="8" name="txtDormancyStatus" runat="server" Height="20" WIDTH="271">
						</td>
					</tr>
					<tr>
						<td style="HEIGHT: 22px">Last Bill Amount&nbsp; (A)
						</td>
						<td style="HEIGHT: 22px">
							<INPUT class="InputText" id="txtLastBillAmt" style="TEXT-ALIGN: right; WIDTH: 100px; HEIGHT: 20px"
								tabIndex="16" readOnly size="38" name="txtLastBillAmt" runat="server"> &nbsp; 
							For&nbsp; &nbsp;<INPUT class="InputText" id="txtForDate" style="WIDTH: 80px; HEIGHT: 20px" tabIndex="17"
								readOnly size="38" name="txtForDate" runat="server"> &nbsp; To &nbsp;<INPUT class="InputText" id="txtTodate" style="WIDTH: 80px; HEIGHT: 20px" tabIndex="18"
								readOnly size="38" name="txtTodate" runat="server">
						</td>
					</tr>
					<tr>
						<td>
							<P>Ledger Outstanding Balance (B)</P>
						</td>
						<td>
							<INPUT class="InputText" id="txtLedgerOut" style="TEXT-ALIGN: right; WIDTH: 100px; HEIGHT: 20px"
								tabIndex="24" readOnly size="38" name="txtLedgerOut" runat="server" Height="20" WIDTH="271">&nbsp;&nbsp; 
							For&nbsp; &nbsp;<INPUT class="InputText" id="txtLedgerOutAsOn" style="WIDTH: 80px; HEIGHT: 20px" tabIndex="18"
								readOnly size="38" name="txtTodate" runat="server" Height="20" WIDTH="271">
						</td>
						<td>
							<INPUT class="inputbutton" id="cmdBillDetails" style="WIDTH: 72px; HEIGHT: 20px" accessKey="S"
								onclick="return SetReport('BillStatement');" tabIndex="29" type="submit" value="Bill Details"
								name="cmdBillDetails" runat="server">
						</td>
					</tr>
					<TR>
						<TD>
							<P>Temporary Bill Amount (Including&nbsp; Holding Transfer Charges)&nbsp; (C)</P>
						</TD>
						<TD>
							<INPUT class="InputText" id="txtTempBillAmt" style="TEXT-ALIGN: right; WIDTH: 100px; HEIGHT: 20px"
								tabIndex="19" readOnly size="38" name="txtTempBillAmt" runat="server" Height="20" WIDTH="271">&nbsp;&nbsp; 
							For &nbsp; <INPUT class="InputText" style="WIDTH: 80px; HEIGHT: 20px" tabIndex="18" readOnly size="38"
								name="txtTodate" runat="server" Height="20" WIDTH="271" id="txttempForDate">&nbsp;&nbsp; 
							To &nbsp;<INPUT class="InputText" id="txttempToDate" style="WIDTH: 80px; HEIGHT: 20px" tabIndex="21"
								readOnly size="38" name="txttempToDate" runat="server" Height="20" WIDTH="271">
						</TD>
						<TD>
							<INPUT class="inputbutton" id="cmdTempBillDetails" style="WIDTH: 120px; HEIGHT: 20px" accessKey="S"
								onclick="return SetReport('TempStatement');" tabIndex="30" type="submit" value="Temp. Bill Details"
								name="cmdTempBillDetails" runat="server">
						</TD>
					</TR>
					<TR>
						<TD style="WIDTH: 517px">
							<P>Temporary Bill Amount (Excluding Holding Transfer Charges)&nbsp;(D)</P>
						</TD>
						<TD style="WIDTH: 459px"><INPUT class="InputText" id="txtTempBillAmtWH" style="TEXT-ALIGN: right; WIDTH: 100px; HEIGHT: 20px"
								tabIndex="19" readOnly size="38" name="txtTempBillAmtWH" runat="server" Height="20" WIDTH="271">&nbsp;&nbsp; 
							For&nbsp; &nbsp;<INPUT class="InputText" id="txttempFromDate1" style="WIDTH: 80px; HEIGHT: 20px" tabIndex="18"
								readOnly size="38" name="txtTodate" runat="server" Height="20" WIDTH="271">&nbsp; 
							&nbsp;To &nbsp;<INPUT class="InputText" id="txttempToDate1" style="WIDTH: 80px; HEIGHT: 20px" tabIndex="21"
								readOnly size="38" name="txttempToDate" runat="server" Height="20" WIDTH="271"></TD>
						<TD></TD>
					</TR>
					<TR>
						<td>Dormant Bill Amount For (Unbilled AMC + Tax) (E)
						</td>
						<td><INPUT class="InputText" id="txtDorBillAmt" style="TEXT-ALIGN: right; WIDTH: 100px; HEIGHT: 20px"
								tabIndex="22" readOnly size="38" name="txtDorBillAmt" runat="server" Height="20" WIDTH="271">&nbsp;&nbsp; 
							For&nbsp; &nbsp;<INPUT class="InputText" id="txtDorBillAmtFromDate" style="WIDTH: 80px; HEIGHT: 20px" tabIndex="18"
								readOnly size="38" name="txtTodate" runat="server" Height="20" WIDTH="271">&nbsp;&nbsp; 
							To&nbsp; <INPUT class="InputText" id="txtDorBillAmtToDate" style="WIDTH: 80px; HEIGHT: 20px" tabIndex="21"
								readOnly size="38" name="txttempToDate" runat="server" Height="20" WIDTH="271">
						</td>
						<TD><INPUT class="inputbutton" id="cmdDorBillDetail" style="WIDTH: 120px; HEIGHT: 20px" accessKey="S"
								onclick="return SetReport('DormantStatement');" tabIndex="31" type="submit" value="Dormant Bill Details"
								name="cmdDorBillDetail" runat="server"></TD>
					</TR>
					<tr>
						<td>
							<P>Possible Dues from Client (Including&nbsp; Holding Transfer Charges)(B+C+E)
							</P>
						</td>
						<td><INPUT class="InputText" id="txtDues" style="TEXT-ALIGN: right; WIDTH: 100px; HEIGHT: 20px"
								tabIndex="25" readOnly size="38" name="txtDues" runat="server" Height="20" WIDTH="271">
						</td>
						<TD><INPUT class="inputbutton" id="cmdLedgerBillDetail" style="WIDTH: 120px; HEIGHT: 20px"
								accessKey="S" onclick="return SetReport('LedgerStatement');" tabIndex="32" type="submit"
								value="Ledger Bill Details" name="cmdLedgerBillDetail" runat="server"></TD>
					</tr>
					<TR>
						<TD>
							<P style="Z-INDEX: 0">Possible Dues from Client (Excluding Holding Transfer 
								Charges)(B+D+E)</P>
						</TD>
						<TD><INPUT class="InputText" id="txtDues1" style="TEXT-ALIGN: right; WIDTH: 100px; HEIGHT: 20px"
								tabIndex="25" readOnly size="38" name="txtDues" runat="server" Height="20" WIDTH="271"></TD>
					</TR>
					<TR>
						<TD>
							<P>Interest On Outstanding</P>
						</TD>
						<TD><INPUT class="InputText" id="txtIntOnOutstanding" style="TEXT-ALIGN: right; WIDTH: 100px; HEIGHT: 20px"
								tabIndex="24" readOnly maxLength="12" size="38" name="txtIntOnOutstanding" runat="server"
								Height="20" WIDTH="271"></TD>
						<td></td>
					</TR>
				</table>
				<INPUT id="RptXml" style="WIDTH: 32px; HEIGHT: 19px" type="hidden" size="1" name="RptXml"
					runat="server"> <INPUT id="hdnFrmSubOnload" type="hidden" value="true" name="hdnFrmSubOnload" runat="server">
			</form>
		</DIV>
	</body>
</HTML>
