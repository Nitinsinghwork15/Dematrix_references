<%@ Page language="c#" Codebehind="FRM_RPT_TransactionReports.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.FRM_RPT_TransactionReports" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>FRM_RPT_TransactionReports</title>
		<meta content="Microsoft Visual Studio .NET 7.1" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../nsdl/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
		<script language="javascript">
		
		var selectedCC ;
		var selectedMarket ;
		var sError="";	
		/*function getSignatureClientId()
		{
			return document.all("TxtClientId").value;
		}*/
		
		function configOnclick() 
  		{
			var oArg = new Object();		
			var oArgType= new Object();	
			oArgType.ExportType=document.all("ExportType").value;
			var oReturnValue= window.showModalDialog("RPT_ExportType.aspx",oArgType,"dialogWidth:400px;dialogHeight:300px");
			document.all("ExportType").value= oReturnValue.ExportType;
			document.all("DisplayType").value= oReturnValue.Download;
		}
		
		function showNotesDialog()
		{
			var InputVal = new Object();
			InputVal.Note1 =document.all("txtNote1").value;
			InputVal.Note2 =document.all("txtNote2").value;
			InputVal.Note3 =document.all("txtNote3").value;
			InputVal.Note4 =document.all("txtNote4").value;
			
			var retVal = window.showModalDialog("ReportNotes.htm",InputVal);
			document.all("txtNote1").value=(retVal.Note1);
			document.all("txtNote2").value=(retVal.Note2);
			document.all("txtNote3").value=(retVal.Note3);
			document.all("txtNote4").value=(retVal.Note4);
		}
		
		function cmdGroupIdSearch_onclick()
		{
			var oArg = null;
			var retVal = window.showModalDialog("FrameGroupHelpList.htm",oArg);			
			if (retVal != null)
			{						
				document.all("txtGroupId").value = retVal.GroupId;		
			}
		}
		
		function cmdSearchScheme_onclick()
		{
		var oArg = null;
		var retVal = window.showModalDialog("FrameBillSchemeHelpList.htm",oArg);			
		if (retVal != null)
			{				
				document.all("txtScheme").value =retVal.SchemeCode;
			}
		}
		
		function cmdSearchISIN_Onclick()
		{
			var retVal; 
			retVal = window.showModalDialog("FrameISINHelpList.htm"); 
			if (retVal != null)
			{
				document.all("txtIsinNo").value=retVal.Isin;
			}
			return;
		}
				
		
		function addhandlers(f)
		{
			for(var i = 0; i < f.length; i++)
			{
				var e = f[i];      
				if (e.name == "TxtClientId" ||e.name == "TxtToClientId" )
				{   
					e.onkeypress = new Function ("eventHandler('NUMBER')");		
				}        
				else if (e.name == "TxtfromDate" || e.name == "TxtToDate" ) 
				{   
					e.onkeydown = new Function("date_onkeydown();");
				} 
				else if (e.name == "TxtSettlementNo")
				{
					e.onkeypress = new Function ("eventHandler('NUMBER')");	
				}      
				//else if (e.name == "TxtCategory")
				//{
				//	e.onkeypress = new Function ("eventHandler('NUMBER')");	
				//}      
				//else if (e.name == "TxtMarketType")
				//{
				//	e.onkeypress = new Function ("eventHandler('NUMBER')");	
				//} 
				else if (e.name == "txtBranch")
				{   
					e.onkeypress = new Function ("eventHandler('STRING')");
				}            
				else
				{
					e.onkeypress = new Function ("eventHandler('STRING')");	
				} 
			}
			return true;
		}
		
		function cmdClear_onClick()
		{  
		    //document.all("CmbReportType").value="--Select Report Type --";
		    document.all("lstCcInfo").selectedIndex = 0 ;
		    document.all("TxtClientId").value="";
		    document.all("TxtToClientId").value="";
		    document.all("lstMarketType").selectedIndex=0;
		    document.all("TxtSettlementNo").value="";
		    document.all("TxtfromDate").value="dd/mm/yyyy";
			document.all("TxtToDate").value="dd/mm/yyyy";
			//document.all("TxtCategory").value="";
			document.all("lstBeneficiaryCategory").selectedIndex = 0 ;
			document.all("ChkDelOutFax").checked=false;
			document.all("txtBranch").value="";
			document.all("txtIsinNo").value="";
			document.all("txtScheme").value="";
			
			document.all("lstSortLevel1").selectedIndex=0;
			document.all("lstSortLevel2").selectedIndex=0;
			document.all("lstSortLevel3").selectedIndex=0;
			document.all("lstSortHoldingsBy").selectedIndex=0;
			document.all("chkHoldings").checked=false;
			EnableDisableHoldings();
		}
		function submitMe()
		{
			
			var retVal = false;
			var sFromClient = document.all("TxtClientId").value;
			var sToClient = document.all("TxtToClientId").value;
			var sFromDate =document.all("TxtfromDate").value;
			var sToDate =document.all("TxtToDate").value;
			var sError = "";
			
			try
			{
			if(document.all("CmbReportType").value=="TH")
			{
			  if(sFromClient * 1 > sToClient * 1)
			   {
					sError = sError + "From Client ID cannot be greater than To Client ID";
			   }
			}
			if(document.all("CmbReportType").value=="TR" || document.all("CmbReportType").value=="DO")
			{
				if(document.all("lstMarketType").value==0)
				{
					sError = sError + "\nPlease enter CC ID and market type.";
				}
				if(document.all("TxtSettlementNo").value=="")
				{
					sError = sError + "\nPlease enter settlement no.";
				}
			}
			if(document.all("CmbReportType").value=="AH" || document.all("CmbReportType").value=="TH"  || document.all("CmbReportType").value=="RA"  || document.all("CmbReportType").value=="PI" || document.all("CmbReportType").value=="RD")
			{
				if(sFromDate == "dd/mm/yyyy" && sToDate == "dd/mm/yyyy")
				{
					sError = sError + "\nPlease enter the date.";
				}
			}
			if(document.all("CmbReportType").value=="TH")
			{
				if(sFromDate == "dd/mm/yyyy" && sToDate != "dd/mm/yyyy")
				{
					sError = sError + "\nPlease enter the from date.";
				}
			}
			if(document.all("CmbReportType").value=="TH")
			{
				if(sToDate == "dd/mm/yyyy" && sFromDate != "dd/mm/yyyy")
				{
					sError = sError + "\nPlease enter the to date.";
				}
			}
			var retValCompare = false; 
			if(document.all("CmbReportType").value!="AH" && document.all("CmbReportType").value!="RA" && document.all("CmbReportType").value!="PI" && document.all("CmbReportType").value!="DO" && document.all("CmbReportType").value!="RD")
				if(sFromDate != "dd/mm/yyyy" && sToClient != "dd/mm/yyyy")
				{
					retValCompare = compareDates(sFromDate,sToDate);
				
					if(!retValCompare)
					{
						sError = sError + "\nFrom Date cannot be greater than To Date.";
						sFromDate.value="dd/mm/yyyy";
						sToDate.value="dd/mm/yyyy";
					}
				}
			}
			catch(err)
			{
				alert("Invalid Date");
			}
			
			
			
			return sError;
		}
		
		function cmdGenerate_onclick()
		{ 
			var sError = "";
			var sFromClient = document.all("TxtClientId").value;
			var sToClient = document.all("TxtToClientId").value;
			
			//alert(document.all("CmbReportType").value);
			
		 // if(document.all("CmbReportType").value=="TH")
			//{
			
			if(document.all("CmbReportType").value=="NS")
			{
				sError="Select Report Type"
				alert(sError);
				document.all("CmbReportType").focus();
				return false;
			}
			
			 if(sFromClient== "" && sToClient== "" && document.all("txtGroupId").value == "")
			  {
				sError = sError + "Enter Client ID.\n";
					
			  }
			  
			if(document.all("CmbReportType").value=="TH")
			{
				if(document.all("TxtfromDate").value == "dd/mm/yyyy" && document.all("TxtToDate").value  != "dd/mm/yyyy")
				{
					sError = sError + "\nPlease enter the from date.";
				}
			
			try{	
				var retValComp = false; 
		//	if(document.all("CmbReportType").value!="AH" && document.all("CmbReportType").value!="RA" && document.all("CmbReportType").value!="PI" && document.all("CmbReportType").value!="DO" && document.all("CmbReportType").value!="RD")
				if(document.all("TxtfromDate").value != "dd/mm/yyyy" && document.all("TxtToDate").value != "dd/mm/yyyy")
				{
					retValComp = compareDates(document.all("TxtfromDate").value,document.all("TxtToDate").value);
				
					if(!retValComp)
					{
						sError = sError + "\nFrom Date cannot be greater than To Date.";
						sFromDate.value="dd/mm/yyyy";
						sToDate.value="dd/mm/yyyy";
					}
				}
			}
			catch(err)
			{
			//	alert("Invalid Date");
			}
			}
			if(document.all("lstSortLevel2").value == "0" && document.all("lstSortLevel3").value != "0" )
			{
					sError = sError + "Invalid selection,Select Sort level 2.\n";
			}
			if((document.all("lstSortLevel1").value==document.all("lstSortLevel2").value) ||(document.all("lstSortLevel1").value==document.all("lstSortLevel3").value))
			{
				sError = sError + "Invalid selection,Two sort levels can not be same.\n";
			}
			if(document.all("lstSortLevel2").value !="0" &&document.all("lstSortLevel3").value != "0")
			{
				if((document.all("lstSortLevel2").value==document.all("lstSortLevel3").value))
				{
				 sError = sError + "Invalid selection,Two sort levels can not be same.\n";
				}
			}
			
				
			  if(sError == "")
			  {
				//return true;
			  }
			else
			 {
				alert(sError);
				document.all("TxtClientId").focus();
				return false;
				
			 }
			
			//} 
		    var sError = submitMe();
		   
		    if(sError == "")
			{
				//return true;
			}
			else
			{
				alert(sError);
				return false;
			}	
			
			if(document.all("CmbReportType").value=="TH" || document.all("CmbReportType").value=="AH")
			{
				var isTransORHold="";
				var sValueCSV="";
				if(document.all("CmbReportType").value=="TH")
				{
					isTransORHold="TRAN";
					if(sToClient=="")
						sToClient=document.all("TxtClientId").value;
					sValueCSV=document.all('TxtfromDate').value +","+document.all('TxtToDate').value+","+sFromClient+","+sToClient+","+isTransORHold;
				}
				else
				{
					isTransORHold="HOLD";
					sToClient=document.all("TxtClientId").value;
					sValueCSV=document.all('TxtfromDate').value +","+document.all('TxtfromDate').value+","+sFromClient+","+sToClient+","+isTransORHold;
				}
				if(!GET_DECRIPTION_FOR_CODE('','HOLDINGRECO',sValueCSV,''))
				{
					return false;
				}	
			}
				
			
			Get_DP_Details();
			var ExpType="";
			ExpType=document.all("ExportType").value;
			
			var xml1="";
			Display=document.all("DisplayType").value;
			var ClientId="";
			var ToClientId="";
			var FromDate="NULL";
			var ToDate="NULL";
			var SettlementNo="";
			var MarketType="";
			var Category="";
			var TypeOfFax=""
			var MarketTypeDesc="";
			var strUserID = "";
			var sCharFromDate = "";
			
			//New THV Filters
			var sISIN="";
			var sScheme="";
			var sPrint="";
			var sGroupId="";
			var sNoDataPrint="";
			var sSkipClosed="";
			var sSortOrder="";
			var sFrequency="";
			var sSortBy="";
			var sSortHoldingBy="";
			
			if(document.all("txtIsinNo").value == "")
				sISIN = "ALL";
			else
				sISIN = document.all("txtIsinNo").value;
				
			if(document.all("txtScheme").value == "")
				sScheme = "ALL";
			else
				sScheme = document.all("txtScheme").value;
			
			//sPrint = document.all("lstReportType").value ;
			if(document.all("chkTrans").checked && document.all("chkValuation").checked && document.all("chkHoldings").checked==false)
			{
				sPrint="OT";
			}
			else if(document.all("chkTrans").checked && document.all("chkValuation").checked && document.all("chkHoldings").checked
				&& document.all("optOnlyNonTrnsHoldings").checked && document.all("chkPrintOnlyTrnsClients").checked)
			{
				sPrint="TH";
			}
			else if(document.all("chkTrans").checked && document.all("chkValuation").checked && document.all("chkHoldings").checked
				&& document.all("optOnlyNonTrnsHoldings").checked && document.all("chkPrintOnlyTrnsClients").checked == false)
			{
				sPrint="B";
			}
			else if(document.all("chkTrans").checked && document.all("chkValuation").checked && document.all("chkHoldings").checked
				&& document.getElementById("optAllHoldings").checked && document.all("chkPrintOnlyTrnsClients").checked == false)
			{
				sPrint="TV";
			}
			else 
			{
				sPrint="HV";
			}
			
			if(document.all("txtGroupId").value == "")
				sGroupId = -1;
			else
				sGroupId = document.all("txtGroupId").value;
			
			if(document.all("chkNoData").checked)
				sNoDataPrint =  "Y";
			else
				sNoDataPrint =  "N";
				
			if(document.all("chkSkipClosed").checked)
				sSkipClosed =  "1";
			else
				sSkipClosed =  "0";
			
			if(document.all("chkGroupWiseSort").checked)
				sSortOrder =  "G";
			else if(document.all("chkPincodeWiseSort").checked)
				sSortOrder =  "P";
			else
				sSortOrder =  "N";
			
			if(document.all("chkFrequency").checked)
				sFrequency = "Y";
			else
				sFrequency = "N";
				
				if(document.all("lstSortLevel2").value !="0" && document.all("lstSortLevel3").value =="0")
				{
					sSortBy = document.all("lstSortLevel1").value +","+ document.all("lstSortLevel2").value;
				}
				else if(document.all("lstSortLevel2").value !="0" && document.all("lstSortLevel3").value !="0")
				{
					sSortBy = document.all("lstSortLevel1").value +","+ document.all("lstSortLevel2").value +","+ document.all("lstSortLevel3").value;
				}
				else
				{
					sSortBy = document.all("lstSortLevel1").value;
				}
				
			sSortHoldingBy=document.all("lstSortHoldingsBy").value
				
			
				
			sCharFromDate = document.all("TxtfromDate").value.substring(6,10) + "-" + document.all("TxtfromDate").value.substring(3,5) + "-" + document.all("TxtfromDate").value.substring(0,2); 
			//if(document.all("lstMarketType").value=="")
			//{
			//	MarketType= "ALL";
			//}
			//else
			//{
			//	MarketType = document.all("lstMarketType").value;
			//}
			strUserID = document.all("hdnUser").value;
			MarketType=document.all("lstMarketType").value;
			MarketTypeDesc=document.all("lstMarketType").options[document.all("lstMarketType").selectedIndex].text;
			
			if(MarketTypeDesc == "-- ALL --")
				MarketTypeDesc = "ALL";
			
			Category=document.all("lstBeneficiaryCategory").value;
			if(document.all("ChkDelOutFax").checked == true)
			{
				TypeOfFax= "T";
			}
			else
			{
				TypeOfFax= "F";
			}
			if(document.all("TxtClientId").value=="")
			{
				ClientId= "ALL";
			}
			else
			{
				ClientId = document.all("TxtClientId").value;
			}
			if(document.all("TxtToClientId").value=="")
			{
				ToClientId= "ALL";
			}
			else
			{
				ToClientId = document.all("TxtToClientId").value;
			}
			
			if(document.all("TxtSettlementNo").value=="")
			{
				SettlementNo= "ALL";
			}
			else
			{
				SettlementNo = document.all("TxtSettlementNo").value;
			}
			
			if(document.all("TxtfromDate").value=="dd/mm/yyyy")
			{
				FromDate= "null";
			}
			else
			{
				FromDate = document.all("TxtfromDate").value;
			}
			
			if(document.all("TxtToDate").value=="dd/mm/yyyy")
			{
				ToDate= "null";
			}
			else
			{
				ToDate = document.all("TxtToDate").value;
			}
			if(document.all("txtBranch").value=="")
			{
				Branch= "ALL";
			}
			else
			{
				Branch = document.all("txtBranch").value;
			}
		
		if(document.all("CmbReportType").value=="TR")
		{
		    xml1 += "<REQUEST>";
			xml1 += "<REPORT REPORTNAME=\"XYZ\" EXPORTTYPE=\"";
			xml1 +=ExpType;
			xml1 +="\" RPTNAME=\"CM_Receipt.rpt\">";
			xml1 += "<PARAMETERS>";
		    xml1 += "<PARAM NAME=\"@ClientID\" VALUE=\"" + ClientId + "\" TYPE=\"STRING\" SIZE=\"8\" />";
			xml1 += "<PARAM NAME=\"@SettlementNo\" VALUE=\"" + SettlementNo + "\" TYPE=\"STRING\" SIZE=\"7\" />";
			xml1 += "<PARAM NAME=\"@Market_Type\" VALUE=\"" + MarketType + "\" TYPE=\"INT\" SIZE=\"50\" />";
			xml1 += "</PARAMETERS>";
			xml1 += "<FORMULAFIELDS>";
			xml1 += "<FRMFLD NAME=\"a0\" VALUE=\""+address0+"\" />";
			xml1 += "<FRMFLD NAME=\"a1\" VALUE=\""+address1+"\" />";
			xml1 += "<FRMFLD NAME=\"a2\" VALUE=\""+address2+"\" />";
			xml1 += "<FRMFLD NAME=\"a3\" VALUE=\""+address3+"\" />";
			xml1 += "<FRMFLD NAME=\"ClientId\" VALUE=\""+ClientId+"\" />";
			xml1 += "<FRMFLD NAME=\"SettlementNo\" VALUE=\""+SettlementNo+"\" />";
			xml1 += "<FRMFLD NAME=\"market_type_desc\" VALUE=\""+MarketTypeDesc+"\" />";
			xml1 += "</FORMULAFIELDS>";
			xml1 += "<DISPLAYSETTING TYPE=\""+Display+"\" />";
			xml1 += "</REPORT>";
			xml1 += "</REQUEST>";
			}
			
			else if(document.all("CmbReportType").value=="PI")
			{
			xml1 += "<REQUEST>";
			xml1 += "<REPORT REPORTNAME=\"XYZ\" EXPORTTYPE=\"";
			xml1 +=ExpType;
			xml1 +="\" RPTNAME=\"Payin_Trn_CM.rpt\">";
			xml1 += "<PARAMETERS>";
			xml1 += "<PARAM NAME=\"@BRANCH\" VALUE=\"" + "ALL" + "\" TYPE=\"STRING\" SIZE=\"6\" />";
		    xml1 += "<PARAM NAME=\"@FROMCLIENTID\" VALUE=\"" + ClientId + "\" TYPE=\"INT\" SIZE=\"7\" />";
			xml1 += "<PARAM NAME=\"@ToCLIENTID\" VALUE=\"" + ClientId + "\" TYPE=\"INT\" SIZE=\"1\" />";
			xml1 += "<PARAM NAME=\"@FROMDATE\" VALUE=\"" + sCharFromDate + "\" TYPE=\"STRING\" SIZE=\"10\" />";
			xml1 += "<PARAM NAME=\"@ToDATE\" VALUE=\"" + sCharFromDate + "\" TYPE=\"STRING\" SIZE=\"10\" />";
			xml1 += "<PARAM NAME=\"@SCHEME\" VALUE=\"" + "ALL" + "\" TYPE=\"STRING\" SIZE=\"3\" />";
			xml1 += "<PARAM NAME=\"@ISIN\" VALUE=\"" + "ALL" + "\" TYPE=\"STRING\" SIZE=\"12\" />";
			xml1 += "<PARAM NAME=\"@GROUPCLIENT\" VALUE=\"" + "A" + "\" TYPE=\"STRING\" SIZE=\"1\" />";
			xml1 += "<PARAM NAME=\"@GROUPID\" VALUE=\"" + "-1" + "\" TYPE=\"INT\" SIZE=\"50\" />";
			xml1 += "<PARAM NAME=\"@HOLDDATE\" VALUE=\"" + sCharFromDate + "\" TYPE=\"STRING\" SIZE=\"10\" />";
			xml1 += "<PARAM NAME=\"@CHKFREQUENCY\" VALUE=\"" + "N" + "\" TYPE=\"STRING\" SIZE=\"1\" />";
			xml1 += "<PARAM NAME=\"@PRInt_TRANSHOLD\" VALUE=\"" + "OT" + "\" TYPE=\"STRING\" SIZE=\"2\" />";
			xml1 += "<PARAM NAME=\"@PRIntNODATACLIENTS\" VALUE=\"" + "N" + "\" TYPE=\"STRING\" SIZE=\"1\" />";
			xml1 += "<PARAM NAME=\"@SORToRDER\" VALUE=\"" + "N" + "\" TYPE=\"STRING\" SIZE=\"2\" />";
			xml1 += "<PARAM NAME=\"@USER\" VALUE=\"" + strUserID + "\" TYPE=\"STRING\" SIZE=\"8\" />";
			xml1 += "<PARAM NAME=\"@SKIPCLOSED\" VALUE=\"" + "0" + "\" TYPE=\"INT\" SIZE=\"50\" />";
			xml1 += "<PARAM NAME=\"@CLIENT_TYPE\" VALUE=\"" + "CM" + "\" TYPE=\"STRING\" SIZE=\"2\" />";
			xml1 += "<PARAM NAME=\"@SETTLEMENT_NO\" VALUE=\"" + "ALL" + "\" TYPE=\"STRING\" SIZE=\"7\" />";
			xml1 += "<PARAM NAME=\"@Market_Type\" VALUE=\"" + "-1" + "\" TYPE=\"INT\" SIZE=\"50\" />";
			xml1 += "<PARAM NAME=\"@excludeSpeedEclients\" VALUE=\"" + "N" + "\" TYPE=\"STRING\" SIZE=\"1\" />";
			//xml1 += "<PARAM NAME=\"@ClientCount\" VALUE=\"" + "1" + "\" TYPE=\"INT\" SIZE=\"10\" />";
			xml1 += "<PARAM NAME=\"@QRYMODE\" VALUE=\"" + "NULL" + "\" TYPE=\"STRING\" SIZE=\"10\" />";
			xml1 += "<PARAM NAME=\"@INVOICEMONTH\" VALUE=\"" + "NULL" + "\" TYPE=\"STRING\" SIZE=\"6\" />";
			xml1 += "<PARAM NAME=\"@INVOICELINKING\" VALUE=\"" + "NULL" + "\" TYPE=\"STRING\" SIZE=\"1\" />";
			xml1 += "<PARAM NAME=\"@ONLYINVOICEDCLIENTS\" VALUE=\"" + "NULL" + "\" TYPE=\"STRING\" SIZE=\"1\" />";
			xml1 += "<PARAM NAME=\"@Pan_No\" VALUE=\"" + "NULL" + "\" TYPE=\"STRING\" SIZE=\"10\" />";
			xml1 += "<PARAM NAME=\"@SORT_BY\" VALUE=\"" + "CLIENT_ID" + "\" TYPE=\"STRING\" SIZE=\"1\" />";
			xml1 += "<PARAM NAME=\"@LASTXTRANS\" VALUE=\"" + -1 + "\" TYPE=\"INT\" SIZE=\"50\" />";
			xml1 += "<PARAM NAME=\"@CallerContext\" VALUE=\"" + -1 + "\" TYPE=\"INT\" SIZE=\"50\" />";
			
			xml1 += "</PARAMETERS>";
			/*xml1 += "<FORMULAFIELDS>";
			xml1 += "<FRMFLD NAME=\"a0\" VALUE=\""+address0+"\" />";
			xml1 += "<FRMFLD NAME=\"a1\" VALUE=\""+address1+"\" />";
			xml1 += "<FRMFLD NAME=\"a2\" VALUE=\""+address2+"\" />";
			xml1 += "<FRMFLD NAME=\"a3\" VALUE=\""+address3+"\" />";
			xml1 += "<FRMFLD NAME=\"ClientId\" VALUE=\""+ClientId+"\" />";
			xml1 += "<FRMFLD NAME=\"SettlementNo\" VALUE=\""+SettlementNo+"\" />";
			xml1 += "<FRMFLD NAME=\"market_type_desc\" VALUE=\""+MarketTypeDesc+"\" />";
			xml1 += "</FORMULAFIELDS>";*/
			xml1 += "<DISPLAYSETTING TYPE=\""+Display+"\" />";
			xml1 += "</REPORT>";
			xml1 += "</REQUEST>";
			
			}
			else if(document.all("CmbReportType").value=="DO")
			{
			if(sCharFromDate == "yyyy-mm-dd")
				sCharFromDate = "BLANK";
				
			
			xml1 += "<REQUEST>";
			xml1 += "<REPORT REPORTNAME=\"XYZ\" EXPORTTYPE=\"";
			xml1 +=ExpType;
			xml1 +="\" RPTNAME=\"payout_fax_with_date.rpt\">";
			xml1 += "<PARAMETERS>";
			xml1 += "<PARAM NAME=\"@ClientID\" VALUE=\"" + ClientId + "\" TYPE=\"STRING\" SIZE=\"8\" />";
		    xml1 += "<PARAM NAME=\"@SettlementNo\" VALUE=\"" + SettlementNo + "\" TYPE=\"STRING\" SIZE=\"7\" />";
			xml1 += "<PARAM NAME=\"@Market_Type\" VALUE=\"" + MarketType + "\" TYPE=\"INT\" SIZE=\"50\" />";
			xml1 += "<PARAM NAME=\"@Category\" VALUE=\"" + "3" + "\" TYPE=\"INT\" SIZE=\"8\" />";
			xml1 += "<PARAM NAME=\"@PayoutDt\" VALUE=\"" + sCharFromDate + "\" TYPE=\"STRING\" SIZE=\"10\" />";
			xml1 += "<PARAM NAME=\"@CallerContext\" VALUE=\"" + -1 + "\" TYPE=\"INT\" SIZE=\"50\" />";
			xml1 += "</PARAMETERS>";
			xml1 += "<FORMULAFIELDS>";
			xml1 += "<FRMFLD NAME=\"Address1\" VALUE=\""+address0+"\" />";
			xml1 += "<FRMFLD NAME=\"Address2\" VALUE=\""+address1+"\" />";
			xml1 += "<FRMFLD NAME=\"Address3\" VALUE=\""+address2+"\" />";
			xml1 += "<FRMFLD NAME=\"Address4\" VALUE=\""+address3+"\" />";
			xml1 += "<FRMFLD NAME=\"Address5\" VALUE=\""+address4+"\" />";
			xml1 += "<FRMFLD NAME=\"client_id\" VALUE=\""+ClientId+"\" />";
			xml1 += "<FRMFLD NAME=\"PayoutDate\" VALUE=\""+ document.all("TxtfromDate").value + "\" />";
			xml1 += "<FRMFLD NAME=\"MarketType\" VALUE=\""+ MarketTypeDesc + "\" />";
			xml1 += "</FORMULAFIELDS>";
			xml1 += "<DISPLAYSETTING TYPE=\""+Display+"\" />";
			xml1 += "</REPORT>";
			xml1 += "</REQUEST>";
			//alert(xml1);
			}
		   
		    else if(document.all("CmbReportType").value=="RA")
			{
			xml1 += "<REQUEST>";
			xml1 += "<REPORT REPORTNAME=\"XYZ\" EXPORTTYPE=\"";
			xml1 +=ExpType;
			xml1 +="\" RPTNAME=\"RejectionAll.rpt\">";
			xml1 += "<PARAMETERS>";
			xml1 += "<PARAM NAME=\"@ClientID\" VALUE=\"" + ClientId + "\" TYPE=\"STRING\" SIZE=\"8\" />";
		    xml1 += "<PARAM NAME=\"@FromDate\" VALUE=\"" + FromDate + "\" TYPE=\"DATETIMEVAR\" SIZE=\"32\" />";
			xml1 += "<PARAM NAME=\"@ToDate\" VALUE=\"" +FromDate+ "\" TYPE=\"DATETIMEVAR\" SIZE=\"32\" />";
			xml1 += "<PARAM NAME=\"@CallerContext\" VALUE=\"" + -1 + "\" TYPE=\"INT\" SIZE=\"50\" />";
			xml1 += "</PARAMETERS>";
			xml1 += "<FORMULAFIELDS>";
			xml1 += "<FRMFLD NAME=\"a0\" VALUE=\""+address0+"\" />";
			xml1 += "<FRMFLD NAME=\"a1\" VALUE=\""+address1+"\" />";
			xml1 += "<FRMFLD NAME=\"a2\" VALUE=\""+address2+"\" />";
			xml1 += "<FRMFLD NAME=\"a3\" VALUE=\""+address3+"\" />";
			//xml1 += "<FRMFLD NAME=\"ClientId\" VALUE=\""+ClientId+"\" />";
			xml1 += "</FORMULAFIELDS>";
			xml1 += "<DISPLAYSETTING TYPE=\""+Display+"\" />";
			xml1 += "</REPORT>";
			xml1 += "</REQUEST>";
			}
			else if(document.all("CmbReportType").value=="RD")
			{
			    xml1 += "<REQUEST>";
				xml1 += "<REPORT REPORTNAME=\"XYZ\" EXPORTTYPE=\"";
				xml1 +=ExpType;
				xml1 +="\" RPTNAME=\"RejectionDelOut.rpt\">";
				xml1 += "<PARAMETERS>";
				xml1 += "<PARAM NAME=\"@ClientID\" VALUE=\"" + ClientId + "\" TYPE=\"STRING\" SIZE=\"8\" />";
				xml1 += "<PARAM NAME=\"@FromDate\" VALUE=\"" + FromDate + "\" TYPE=\"DATETIMEVAR\" SIZE=\"32\" />";
				xml1 += "<PARAM NAME=\"@ToDate\" VALUE=\"" +FromDate+ "\" TYPE=\"DATETIMEVAR\" SIZE=\"32\" />";
				xml1 += "<PARAM NAME=\"@TypeOfFax\" VALUE=\"" + TypeOfFax + "\" TYPE=\"BOOLEAN\" SIZE=\"1\" />";
				xml1 += "<PARAM NAME=\"@CallerContext\" VALUE=\"" + -1 + "\" TYPE=\"INT\" SIZE=\"4\" />";
				xml1 += "</PARAMETERS>";
				xml1 += "<FORMULAFIELDS>";
				xml1 += "<FRMFLD NAME=\"a0\" VALUE=\""+address0+"\" />";
				xml1 += "<FRMFLD NAME=\"a1\" VALUE=\""+address1+"\" />";
				xml1 += "<FRMFLD NAME=\"a2\" VALUE=\""+address2+"\" />";
				xml1 += "<FRMFLD NAME=\"a3\" VALUE=\""+address3+"\" />";
				xml1 += "<FRMFLD NAME=\"ClientId\" VALUE=\""+ClientId+"\" />";
				xml1 += "</FORMULAFIELDS>";
				xml1 += "<DISPLAYSETTING TYPE=\""+Display+"\" />";
				xml1 += "</REPORT>";
				xml1 += "</REQUEST>";
			}
			
			else if((document.all("CmbReportType").value=="TH") && (window.parent.frames("Header").document.all('lblNSDLDpId').innerText != 'IN301975'))
			{
				//alert(sPrint);
			    xml1 += "<REQUEST>";
				xml1 += "<REPORT REPORTNAME=\"XYZ\" EXPORTTYPE=\"";
				xml1 +=ExpType;
				if(sPrint == "TV" || sPrint == "HV")
				{
				xml1 +="\" RPTNAME=\"trn_hold_valNew.rpt\">";
				}
				else
				{
				xml1 +="\" RPTNAME=\"trn_hold_val.rpt\">";
				}
				xml1 += "<PARAMETERS>";
				xml1 += "<PARAM NAME=\"@BRANCH\" VALUE=\"" + Branch + "\" TYPE=\"STRING\" SIZE=\"600\" />";
				xml1 += "<PARAM NAME=\"@FROMCLIENTID\" VALUE=\"" + ClientId + "\" TYPE=\"STRING\" SIZE=\"8\" />";
				xml1 += "<PARAM NAME=\"@TOCLIENTID\" VALUE=\"" + ToClientId + "\" TYPE=\"STRING\" SIZE=\"8\" />";
				xml1 += "<PARAM NAME=\"@FROMDATE\" VALUE=\"" + FromDate + "\" TYPE=\"DATETIMEVAR\" SIZE=\"10\" />";
				xml1 += "<PARAM NAME=\"@TODATE\" VALUE=\"" +ToDate+ "\" TYPE=\"DATETIMEVAR\" SIZE=\"10\" />";
				xml1 += "<PARAM NAME=\"@SCHEME\" VALUE=\"" + sScheme + "\" TYPE=\"STRING\" SIZE=\"3\" />";
				xml1 += "<PARAM NAME=\"@ISIN\" VALUE=\"" + sISIN + "\" TYPE=\"STRING\" SIZE=\"12\" />";
				xml1 += "<PARAM NAME=\"@GROUPCLIENT\" VALUE=\"" +"A"+ "\" TYPE=\"STRING\" SIZE=\"1\" />";
				xml1 += "<PARAM NAME=\"@GROUPID\" VALUE=\"" + sGroupId + "\" TYPE=\"FLOAT\" SIZE=\"1\" />";
				xml1 += "<PARAM NAME=\"@HOLDDATE\" VALUE=\"" + FromDate + "\" TYPE=\"DATETIMEVAR\" SIZE=\"10\" />";
				xml1 += "<PARAM NAME=\"@CHKFREQUENCY\" VALUE=\"" + sFrequency + "\" TYPE=\"STRING\" SIZE=\"1\" />";
				xml1 += "<PARAM NAME=\"@PRINT_TRANSHOLD\" VALUE=\"" + sPrint + "\" TYPE=\"STRING\" SIZE=\"2\" />";
				xml1 += "<PARAM NAME=\"@PRINTNODATACLIENTS\" VALUE=\"" + sNoDataPrint + "\" TYPE=\"STRING\" SIZE=\"1\" />";
				xml1 += "<PARAM NAME=\"@SORTORDER\" VALUE=\"" + sSortOrder + "\" TYPE=\"STRING\" SIZE=\"2\" />";
				xml1 += "<PARAM NAME=\"@USER\" VALUE=\"" +"DEMO"+ "\" TYPE=\"STRING\" SIZE=\"8\" />";
				xml1 += "<PARAM NAME=\"@SKIPCLOSED\" VALUE=\"" + sSkipClosed + "\" TYPE=\"FLOAT\" SIZE=\"8\" />";
				xml1 += "<PARAM NAME=\"@CallerContext\" VALUE=\"" + -1 + "\" TYPE=\"INT\" SIZE=\"50\" />";
				xml1 += "<PARAM NAME=\"@SORT_BY\" VALUE=\"" + sSortBy + "\" TYPE=\"STRING\" SIZE=\"50\" />";
				xml1 += "<PARAM NAME=\"@SORT_HOLDINGS_BY\" VALUE=\"" + sSortHoldingBy + "\" TYPE=\"STRING\" SIZE=\"50\" />";
				xml1 += "</PARAMETERS>";
				xml1 += "<FORMULAFIELDS>";
				xml1 += "<FRMFLD NAME=\"a0\" VALUE=\""+address0+"\" />";
				xml1 += "<FRMFLD NAME=\"a1\" VALUE=\""+address1+"\" />";
				xml1 += "<FRMFLD NAME=\"a2\" VALUE=\""+address2+"\" />";
				xml1 += "<FRMFLD NAME=\"a3\" VALUE=\""+address3+"\" />";
				xml1 += "<FRMFLD NAME=\"hold_date\" VALUE=\""+FromDate+"\" />";
				xml1 += "<FRMFLD NAME=\"from_date\" VALUE=\""+FromDate+"\" />";
				xml1 += "<FRMFLD NAME=\"to_date\" VALUE=\""+ToDate+"\" />";
				xml1 += "<FRMFLD NAME=\"note1\" VALUE=\""+document.all("txtNote1").value+"\" />";
				xml1 += "<FRMFLD NAME=\"note2\" VALUE=\""+document.all("txtNote2").value+"\" />";
				xml1 += "<FRMFLD NAME=\"note3\" VALUE=\""+document.all("txtNote3").value+"\" />";
				xml1 += "<FRMFLD NAME=\"note4\" VALUE=\""+document.all("txtNote4").value+"\" />";
				xml1 += "</FORMULAFIELDS>";
				xml1 += "<DISPLAYSETTING TYPE=\""+Display+"\" />";
				xml1 += "</REPORT>";
				xml1 += "</REQUEST>";
				//alert(xml1)
			}
			    //Added by KAJAL on 10/08/2017
			else if ((document.all("CmbReportType").value == "TH") && (window.parent.frames("Header").document.all('lblNSDLDpId').innerText == 'IN301975')) {
			    //alert(sPrint);
			    xml1 += "<REQUEST>";
			    xml1 += "<REPORT REPORTNAME=\"XYZ\" EXPORTTYPE=\"";
			    xml1 += ExpType;
			    if (sPrint == "TV" || sPrint == "HV") {
			        if (document.all("chkLowerFont").checked == true) {
			            xml1 += "\" RPTNAME=\"trn_hold_valNew_IN301975LowerFont.rpt\">";
			        }
			        else {			           
			            xml1 += "\" RPTNAME=\"trn_hold_valNew_IN301975.rpt\">";
			        }
			    }
			    else {
			        if (document.all("chkLowerFont").checked == true) {
			            xml1 += "\" RPTNAME=\"trn_hold_val_IN301975LowerFont.rpt\">";
			        } else {
			            xml1 += "\" RPTNAME=\"trn_hold_val_IN301975.rpt\">";
			        }
			    }
			    xml1 += "<PARAMETERS>";
			    xml1 += "<PARAM NAME=\"@BRANCH\" VALUE=\"" + Branch + "\" TYPE=\"STRING\" SIZE=\"600\" />";
			    xml1 += "<PARAM NAME=\"@FROMCLIENTID\" VALUE=\"" + ClientId + "\" TYPE=\"STRING\" SIZE=\"8\" />";
			    xml1 += "<PARAM NAME=\"@TOCLIENTID\" VALUE=\"" + ToClientId + "\" TYPE=\"STRING\" SIZE=\"8\" />";
			    xml1 += "<PARAM NAME=\"@FROMDATE\" VALUE=\"" + FromDate + "\" TYPE=\"DATETIMEVAR\" SIZE=\"10\" />";
			    xml1 += "<PARAM NAME=\"@TODATE\" VALUE=\"" + ToDate + "\" TYPE=\"DATETIMEVAR\" SIZE=\"10\" />";
			    xml1 += "<PARAM NAME=\"@SCHEME\" VALUE=\"" + sScheme + "\" TYPE=\"STRING\" SIZE=\"3\" />";
			    xml1 += "<PARAM NAME=\"@ISIN\" VALUE=\"" + sISIN + "\" TYPE=\"STRING\" SIZE=\"12\" />";
			    xml1 += "<PARAM NAME=\"@GROUPCLIENT\" VALUE=\"" + "A" + "\" TYPE=\"STRING\" SIZE=\"1\" />";
			    xml1 += "<PARAM NAME=\"@GROUPID\" VALUE=\"" + sGroupId + "\" TYPE=\"FLOAT\" SIZE=\"1\" />";
			    xml1 += "<PARAM NAME=\"@HOLDDATE\" VALUE=\"" + FromDate + "\" TYPE=\"DATETIMEVAR\" SIZE=\"10\" />";
			    xml1 += "<PARAM NAME=\"@CHKFREQUENCY\" VALUE=\"" + sFrequency + "\" TYPE=\"STRING\" SIZE=\"1\" />";
			    xml1 += "<PARAM NAME=\"@PRINT_TRANSHOLD\" VALUE=\"" + sPrint + "\" TYPE=\"STRING\" SIZE=\"2\" />";
			    xml1 += "<PARAM NAME=\"@PRINTNODATACLIENTS\" VALUE=\"" + sNoDataPrint + "\" TYPE=\"STRING\" SIZE=\"1\" />";
			    xml1 += "<PARAM NAME=\"@SORTORDER\" VALUE=\"" + sSortOrder + "\" TYPE=\"STRING\" SIZE=\"2\" />";
			    xml1 += "<PARAM NAME=\"@USER\" VALUE=\"" + "DEMO" + "\" TYPE=\"STRING\" SIZE=\"8\" />";
			    xml1 += "<PARAM NAME=\"@SKIPCLOSED\" VALUE=\"" + sSkipClosed + "\" TYPE=\"FLOAT\" SIZE=\"8\" />";
			    xml1 += "<PARAM NAME=\"@CallerContext\" VALUE=\"" + -1 + "\" TYPE=\"INT\" SIZE=\"50\" />";
			    xml1 += "<PARAM NAME=\"@SORT_BY\" VALUE=\"" + sSortBy + "\" TYPE=\"STRING\" SIZE=\"50\" />";
			    xml1 += "<PARAM NAME=\"@SORT_HOLDINGS_BY\" VALUE=\"" + sSortHoldingBy + "\" TYPE=\"STRING\" SIZE=\"50\" />";
			    xml1 += "</PARAMETERS>";
			    xml1 += "<FORMULAFIELDS>";
			    xml1 += "<FRMFLD NAME=\"a0\" VALUE=\"" + address0 + "\" />";
			    xml1 += "<FRMFLD NAME=\"a1\" VALUE=\"" + address1 + "\" />";
			    xml1 += "<FRMFLD NAME=\"a2\" VALUE=\"" + address2 + "\" />";
			    xml1 += "<FRMFLD NAME=\"a3\" VALUE=\"" + address3 + "\" />";
			    xml1 += "<FRMFLD NAME=\"hold_date\" VALUE=\"" + FromDate + "\" />";
			    xml1 += "<FRMFLD NAME=\"from_date\" VALUE=\"" + FromDate + "\" />";
			    xml1 += "<FRMFLD NAME=\"to_date\" VALUE=\"" + ToDate + "\" />";
			    xml1 += "<FRMFLD NAME=\"note1\" VALUE=\"" + document.all("txtNote1").value + "\" />";
			    xml1 += "<FRMFLD NAME=\"note2\" VALUE=\"" + document.all("txtNote2").value + "\" />";
			    xml1 += "<FRMFLD NAME=\"note3\" VALUE=\"" + document.all("txtNote3").value + "\" />";
			    xml1 += "<FRMFLD NAME=\"note4\" VALUE=\"" + document.all("txtNote4").value + "\" />";
			    xml1 += "</FORMULAFIELDS>";
			    xml1 += "<DISPLAYSETTING TYPE=\"" + Display + "\" />";
			    xml1 += "</REPORT>";
			    xml1 += "</REQUEST>";
			    //alert(xml1)
			}
                //End
			else if(document.all("CmbReportType").value=="AH")
			{
				var sAgingDate ="";
				
				if(FromDate=="null")
				{
					sAgingDate ="";
				}
				else
				{
					sAgingDate =FromDate;
				}
			    xml1 += "<REQUEST>";
				xml1 += "<REPORT REPORTNAME=\"XYZ\" EXPORTTYPE=\"";
				xml1 +=ExpType;
				xml1 +="\" RPTNAME=\"Aging_Holding.rpt\">";
				xml1 += "<PARAMETERS>";
				xml1 += "<PARAM NAME=\"@Client_Id\" VALUE=\"" + ClientId + "\" TYPE=\"STRING\" SIZE=\"8\" />";
				xml1 += "<PARAM NAME=\"@From_Date\" VALUE=\"" + FromDate + "\" TYPE=\"DATETIMEVAR\" SIZE=\"2\" />";
				xml1 += "<PARAM NAME=\"@CallerContext\" VALUE=\"" + "-1" + "\" TYPE=\"INT\" SIZE=\"4\" />";
				xml1 += "</PARAMETERS>";
				xml1 += "<FORMULAFIELDS>";
				xml1 += "<FRMFLD NAME=\"a0\" VALUE=\""+address0+"\" />";
				xml1 += "<FRMFLD NAME=\"a1\" VALUE=\""+address1+"\" />";
				xml1 += "<FRMFLD NAME=\"a2\" VALUE=\""+address2+"\" />";
				xml1 += "<FRMFLD NAME=\"a3\" VALUE=\""+address3+"\" />";
				xml1 += "<FRMFLD NAME=\"aging_date\" VALUE=\""+sAgingDate+"\" />";
				
				xml1 += "</FORMULAFIELDS>";
				xml1 += "<DISPLAYSETTING TYPE=\""+Display+"\" />";
				xml1 += "</REPORT>";
				xml1 += "</REQUEST>";
			}
			//ended
			//alert(xml1);
			document.all("Rptxml").value = escape(xml1);
			
			if(sFromClient!="")
			{
				return ValidateFromClientId(sFromClient);
			}
			if(sFromClient!="" && sToClient!="")
			{
				return ValidateClientId(sFromClient,sToClient);
			}
			return true;
		}
		
		function cmdSearchSettlementNo_Onclick()
		{
		try
		{
			var CCId;
			var MarketType;
			var DeadLineDate;
			var BusinessDate = window.parent.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;
			CCId = document.all("lstCcInfo").value;
			MarketType= document.all("lstMarketType").value;
			DeadLineDate="GT"+BusinessDate; //non pay in
				if(MarketType=="")
				{
				alert("Please Select Market Type");
				}
				else
				{
				var retVal;	
				retVal = window.showModalDialog("../NSDL/SettlementNoHelpList.aspx?ccid="+CCId+"&markettype="+MarketType+"&deadlinedate="+DeadLineDate); 
					if(retVal == null)
						return;
				document.all("txtSettlementNo").value=retVal.SettlementNo;	
				}
			}
			catch(error)
			{
			alert("Error");
			}
			
		}
		function CmbReportType_OnChange()
		{
		
		if(document.all("CmbReportType").value!="NS")
		{	
			if(document.all("CmbReportType").value=="TR")
			{
				document.all("lblTitle").innerText = "TRANSACTION RECEIPT REPORT";
				document.all("ReportRow").style.display="none";
				document.all("trCAtegory").style.display="none";
				document.all("trDelOut").style.display="none";
				document.all("trBranch").style.display="none";
				document.all("trDate").style.display="none";
				document.all("LblClientTo").style.display="none";
				document.all("cmdSearchToClient").style.display="none";
				document.all("LblDate").style.display="none";
				document.all("Settlement").style.display="inline";
				document.all("CCId").style.display="inline";
				document.all("TxtToClientId").style.display="none"; 
				document.all("tdFromDate").innerText = "From Date";
				document.all("trPrint").style.display="none";
				document.all("trPrintHoldings").style.display="none";
				document.all("trPrintOnlyTrnsClients").style.display="none";
				document.all("trTHVFilters").style.display="none";
				document.all("trSortLevel").style.display="none";
				document.all("trSortHoldings").style.display="none";
				document.all("trISINScheme").style.display="none";
			}
			else if(document.all("CmbReportType").value=="PI")
			{
				document.all("lblTitle").innerText = "PAY IN TRANSACTION REPORT";
				/*document.all("ReportRow").style.display="none";
				document.all("trCategory").style.display="none";
				document.all("trDelOut").style.display="none";
				document.all("trBranch").style.display="none";
				document.all("trDate").style.display="none";
				document.all("TxtToClientId").style.display="none";
				document.all("Settlement").style.display="inline";
				document.all("LblClientTo").style.display="none";
				document.all("LblDate").style.display="none";
				document.all("cmdSearchToClient").style.display="none";
				document.all("CCId").style.display="inline"; */
				document.all("ReportRow").style.display="none";
				document.all("trCategory").style.display="none";
				document.all("trDelOut").style.display="none";
				document.all("trBranch").style.display="none";
				document.all("trDate").style.display="inline";
				document.all("Settlement").style.display="none";
				document.all("TxtToClientId").style.display="none";
				document.all("LblClientTo").style.display="none";
				document.all("TxtToDate").style.display="none";
				document.all("LblDate").style.display="none";
				document.all("cmdSearchToClient").style.display="none";
				document.all("CCId").style.display="none";
				document.all("tdFromDate").innerText = "Pay In Date";
				document.all("trPrint").style.display="inline";
				document.all("trPrintHoldings").style.display="none";
				document.all("trPrintOnlyTrnsClients").style.display="none";
				document.all("trTHVFilters").style.display="inline";
				document.all("trSortLevel").style.display="none";
				document.all("trSortHoldings").style.display="none";
			}
			else if(document.all("CmbReportType").value=="DO")
			{
				document.all("lblTitle").innerText = "DELIVERY OUT REJECTION REPORT";
				document.all("ReportRow").style.display="none";
				document.all("trCategory").style.display="none";
				document.all("trDelOut").style.display="none";
				document.all("trBranch").style.display="none";
				document.all("trDate").style.display="inline";
				document.all("TxtToClientId").style.display="none";
				document.all("LblClientTo").style.display="none";
				document.all("cmdSearchToClient").style.display="none";
				document.all("CCId").style.display="inline";
				document.all("Settlement").style.display="inline";
				document.all("TxtToDate").style.display="none";
				document.all("LblDate").style.display="none";
				//document.all("LblDate").style.display="none";
				document.all("tdFromDate").innerText = "Pay Out Date";
				document.all("trPrint").style.display="none";
				document.all("trPrintHoldings").style.display="none";
				document.all("trPrintOnlyTrnsClients").style.display="none";
				document.all("trTHVFilters").style.display="none";
				document.all("trSortLevel").style.display="none";
				document.all("trSortHoldings").style.display="none";
				document.all("trISINScheme").style.display="none";
			}
			else if(document.all("CmbReportType").value=="RA")
			{
				document.all("lblTitle").innerText = "REJECTION ALL";
				document.all("ReportRow").style.display="none";
				document.all("trCategory").style.display="none";
				document.all("trDelOut").style.display="none";
				document.all("trBranch").style.display="none";
				document.all("trDate").style.display="inline";
				document.all("Settlement").style.display="none";
				document.all("TxtToClientId").style.display="none";
				document.all("LblClientTo").style.display="none";
				document.all("TxtToDate").style.display="none";
				document.all("LblDate").style.display="none";
				document.all("cmdSearchToClient").style.display="none";
				document.all("CCId").style.display="none";
				document.all("tdFromDate").innerText = "From Date";
				document.all("trPrint").style.display="none";
				document.all("trPrintHoldings").style.display="none";
				document.all("trPrintOnlyTrnsClients").style.display="none";
				document.all("trTHVFilters").style.display="none";
				document.all("trSortLevel").style.display="none";
				document.all("trSortHoldings").style.display="none";
				document.all("trISINScheme").style.display="none";
			}
			else if(document.all("CmbReportType").value=="RD")
			{
				document.all("lblTitle").innerText = "REJECTIONS FOR DELIVERY OUT";
				document.all("ReportRow").style.display="none";
				document.all("Settlement").style.display="none";
				document.all("trCategory").style.display="none";
				document.all("trDelOut").style.display="inline";
				document.all("trBranch").style.display="none";
				document.all("trDate").style.display="inline";
				document.all("TxtToClientId").style.display="none";
				document.all("LblClientTo").style.display="none";
				document.all("LblDate").style.display="none";
				document.all("TxtToDate").style.display="none";
				document.all("cmdSearchToClient").style.display="none";
				document.all("CCId").style.display="none";
				document.all("tdFromDate").innerText = "From Date";
				document.all("trISINScheme").style.display="none";
				document.all("trPrint").style.display="none";
				document.all("trPrintHoldings").style.display="none";
				document.all("trPrintOnlyTrnsClients").style.display="none";
				document.all("trTHVFilters").style.display="none";
				document.all("trSortLevel").style.display="none";
				document.all("trSortHoldings").style.display="none";
			}
			  
			else if(document.all("CmbReportType").value=="AH")
			{
				document.all("lblTitle").innerText = "AGING HOLDING REPORT";
				document.all("ReportRow").style.display="none";
				document.all("CCId").style.display="none";
				document.all("Settlement").style.display="none";
				document.all("trCategory").style.display="none";
				document.all("trDelOut").style.display="none";
				document.all("trBranch").style.display="none";
				document.all("trDate").style.display="inline";
				document.all("TxtToClientId").style.display="none";
				document.all("TxtToDate").style.display="none";
				document.all("LblClientTo").style.display="none";
				document.all("LblDate").style.display="none";
				document.all("cmdSearchToClient").style.display="none"; 
				document.all("tdFromDate").innerText = "From Date";
				document.all("trPrint").style.display="none";
				document.all("trPrintHoldings").style.display="none";
				document.all("trPrintOnlyTrnsClients").style.display="none";
				document.all("trTHVFilters").style.display="none";
				document.all("trSortLevel").style.display="none";
				document.all("trSortHoldings").style.display="none";
				document.all("trISINScheme").style.display="none";
			}
			  
			else if(document.all("CmbReportType").value=="TH")
			{
				document.all("lblTitle").innerText = "TRANSACTION CUM HOLDING CUM VALUATION";
				document.all("ReportRow").style.display="none";
				document.all("CCId").style.display="none";
				document.all("Settlement").style.display="none";
				document.all("trCategory").style.display="none";
				document.all("trDelOut").style.display="none";
				document.all("trBranch").style.display="inline";
				document.all("trDate").style.display="inline";
				document.all("TxtToClientId").style.display="inline";
				document.all("TxtToDate").style.display="inline";
				document.all("LblClientTo").style.display="inline";
				document.all("cmdSearchToClient").style.display="inline";
				document.all("tdFromDate").innerText = "From Date";
				
				document.all("trISINScheme").style.display="inline";
				
				document.all("trPrint").style.display="inline";
				document.all("trPrintHoldings").style.display="inline";
				document.all("trPrintOnlyTrnsClients").style.display="inline";
				document.all("trTHVFilters").style.display="inline";
				document.all("trSortLevel").style.display="inline";
				document.all("trSortHoldings").style.display="inline";
			}
			else if(document.all("CmbReportType").value=="NS")
			{
				document.all("ReportRow").style.display="none";
			   	document.all("TxtClientId").style.display="none";
				document.all("TxtSettlementNo").style.display="none";
				document.all("lstMarketType").style.display="none";
				document.all("TxtfromDate").style.display="none";
				document.all("TxtToDate").style.display="none";
				document.all("ChkDelOutFax").checked=false;
				document.all("ChkDelOutFax").style.display="none";
				document.all("txtBranch").style.display="none";
				document.all("TxtToClientId").style.display="none";
				document.all("tdFromDate").innerText = "From Date";
				document.all("trPrint").style.display="none";
				document.all("trPrintHoldings").style.display="none";
				document.all("trPrintOnlyTrnsClients").style.display="none";
				document.all("trTHVFilters").style.display="none";
				document.all("trSortLevel").style.display="none";
				document.all("trSortHoldings").style.display="none";
				document.all("trISINScheme").style.display="none";
			}
		}
		}
		
		function TxtClientId_onChange()
		{ 
			var sClient_ID = document.all("TxtClientId").value;
			if(sClient_ID!="")
				if(sClient_ID.length < 8 )
				{
					sError="Enter 8 digit Client ID";
					alert(sError);
					document.all("TxtClientId").value="";
					document.all("TxtClientId").focus();
					return false;
				}
				if(sClient_ID!="" && document.all("CmbReportType").value=="TH")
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
		
		function TxtSettlementNo_onChange()
		{
		    var sSettlementNo = document.all("TxtSettlementNo").value;
			if(sSettlementNo!="")
			if(sSettlementNo.length < 7 )
			{
				sError="Enter 7 digit Settlement No";
				alert(sError);
				document.all("TxtSettlementNo").value="";
				document.all("TxtSettlementNo").focus();
				return false;
			}
		}
		function cmdSearchBranch_onclick()
		{
		var oArg = null;
		var retVal = window.showModalDialog("../NSDL/FrameBranchHelpList.htm",oArg);			
		if (retVal != null)
			{				
				document.all("txtBranch").value =retVal.BranchCode;
			}
		}
		
		function cmdSearchSourceClient_Onclick()
		{
			var retVal; 
			var oArg = null;
			var oArg = new Object();
			
			if(document.all("CmbReportType").value=="TH")
			{
				oArg.AcctType="NonCM";
				retVal = window.showModalDialog("../NSDL/FrameBOClientHelpList.htm",oArg); 
			}
			else if(document.all("CmbReportType").value=="RA")
			{
				retVal = window.showModalDialog("../NSDL/FrameBOClientHelpList.htm"); 	
			}
			else
			{
				oArg.AcctType="CM";
				retVal = window.showModalDialog("../NSDL/FrameBOClientHelpList.htm",oArg); 	
			}
			if(retVal == null)
			{
				return;
			}	
			document.all("TxtClientId").value=retVal.ClientId;
			//document.all("txtCMName").value=retVal.FirstHolderName;
			document.all("lstCcInfo").value = retVal.CcId;
			lstCcInfo_onchange();
		}
		function cmdSearchToClient_Onclick()
		{
			var retVal;
			var oArg = null;
			var oArg = new Object();
			oArg.AcctType="NonCM";
			retVal = window.showModalDialog("../NSDL/FrameBOClientHelpList.htm", oArg); 
			if(retVal == null)
			{
				return;
			}	
			document.all("TxtToClientId").value=retVal.ClientId;
			document.all("lstCcInfo").value = retVal.CcId;
			lstCcInfo_onchange();
		
		}
		function populatelstCcInfo()
		{			
			CmbReportType_OnChange();
			var objTypesXMLDOM = new ActiveXObject("Microsoft.XMLDOM");		
			if(!objTypesXMLDOM.loadXML(XMLCCMKT.xml))
			{		
			var Err = "XML string incorrect " ;
			alert(Err);		
			}
			else
			{
				var nodes = objTypesXMLDOM.getElementsByTagName("CC");						
				for(var i=0 ; i < nodes.length ; i++)
				{	
				newoption = document.createElement("OPTION");
				newoption.value = nodes.item(i).attributes.item(0).text ;
				newoption.text = nodes.item(i).attributes.item(1).text + " (" + newoption.value +")" ;
				document.getElementById("lstCcInfo").add(newoption);											
				}	
				if (selectedCC  != null)	
					{								
					document.getElementById("lstCcInfo").value=selectedCC;	
					}	
				lstCcInfo_onchange(); 
			}			
		lstCcInfo_onchange(); 
		document.all("trPincode").style.display="None";
		//document.all("trPincode").
	}
	
		function lstCcInfo_onchange()
		{
			var lstElement = document.getElementById("lstCcInfo")
			var selectedItem = lstElement.value;			
			var objTypesXMLDOM = new ActiveXObject("Microsoft.XMLDOM");	
			var OptionSize = document.getElementById("lstMarketType").options.length-1 ;
			// remove all items 
			for (var i= OptionSize; i>0; i--)		  
			document.getElementById("lstMarketType").remove(i);			
			
			if(!objTypesXMLDOM.loadXML(XMLCCMKT.xml ))
			{		
			var Err = "XML string incorrect " ;
			alert(Err);		
			}
			else
			{
			var nodes = objTypesXMLDOM.getElementsByTagName("CC_MKT/CC");						
			var listsize = document.getElementById("lstMarketType").options.length-1
				for(var i=0 ; i < nodes.length ; i++)
				{	
					if (nodes.item(i).attributes.item(0).text == selectedItem )
					{
						for(var j=0 ; j < nodes.item(i).childNodes.length ; j++)
						{
						newoption = document.createElement("OPTION");			
						newoption.value = nodes.item(i).childNodes.item(j).attributes(0).text;// nodes.item(i).attributes.item(0).text ;										
						newoption.text = nodes.item(i).childNodes.item(j).attributes(1).text  + " ("+ newoption.value + ")";//nodes.item(i).attributes.item(1).text  ;			
						document.getElementById("lstMarketType").add(newoption);				
						}
						if (selectedMarket != null)													
						document.all("lstMarketType").value= selectedMarket ;
					}			
				} 
			}
		}
	  
	  function EnableDisableHoldings()
	  {
		if(document.all("chkHoldings").checked)
		{
			document.getElementById("optAllHoldings").disabled=false;
			document.getElementById("optOnlyNonTrnsHoldings").disabled=false;
			document.all("lstSortHoldingsBy").disabled=false;
		}
		else
		{
			document.getElementById("optAllHoldings").disabled=true;
			document.getElementById("optOnlyNonTrnsHoldings").disabled=true;
			document.all("lstSortHoldingsBy").disabled=true;
		}
	  }
		
		
		</script>
	</HEAD>
	<body onload="InitializeMenuArea();populatelstCcInfo();addhandlers(document.all);EnableDisableHoldings();">
		<DIV style="Z-INDEX: 1; POSITION: absolute; WIDTH: 95%; VISIBILITY: visible; TOP: 5px; LEFT: 50px">
			<form id="FRM_RPT_TransactionReports" method="post" runat="server">
				<table width="100%">
					<TR>
						<TD><asp:label id="lblTitle" runat="server" Width="70%" CssClass="pagetitle" BackColor="Transparent">TRANSACTION REPORT DETAILS</asp:label><INPUT id="hdnSessionUserId" style="WIDTH: 16px" type="hidden" size="1" name="Hidden1"
								runat="server">
						</TD>
					</TR>
					<tr>
						<TD><asp:label id="lblMessage" runat="server" Width="131px" CssClass="LabelError"></asp:label></TD>
					</tr>
				</table>
				<TABLE id="Table1" cellSpacing="0" cellPadding="1" width="76%" border="1">
					<TR id="ReportRow" style="dsiplay: none">
						<TD style="WIDTH: 27.99%; HEIGHT: 24px">Report Name</TD>
						<TD style="WIDTH: 30%; HEIGHT: 24px" align="left"><SELECT id="CmbReportType" style="WIDTH: 224px; DISPLAY: none" onchange="CmbReportType_OnChange()"
								runat="server" NAME="CmbReportType" tabIndex="1">
								<OPTION value="NS" selected>--Select Report Type --</OPTION>
								<OPTION value="TR">Transaction Receipt Report for CM</OPTION>
								<OPTION value="PI">Pay In Transaction Report</OPTION>
								<OPTION value="DO">Delivery Out Rejection Report</OPTION>
								<OPTION value="RA">Rejection All</OPTION>
								<OPTION value="RD">Rejections for Delivery Out</OPTION>
								<OPTION value="TH">Transaction Cum Holding Cum Valuation</OPTION>
								<OPTION value="AH">Aging holding Report</OPTION>
							</SELECT></TD>
					</TR>
					<TR>
						<TD style="WIDTH: 10.84%; HEIGHT: 21px">Client Id
						</TD>
						<TD style="WIDTH: 70%; HEIGHT: 21px"><INPUT class="inputtext" id="TxtClientId" onblur="return TxtClientId_onChange();" style="WIDTH: 104px; HEIGHT: 19px"
								tabIndex="1" maxLength="8" size="12" name="TxtClientId" runat="server">&nbsp;<BUTTON class="InputButton" id="cmdSearchSourceClient" style="WIDTH: 20px; HEIGHT: 20px"
								onclick="cmdSearchSourceClient_Onclick();" tabIndex="2" runat="server" value="Save">...</BUTTON>
							<asp:label id="LblClientTo" runat="server" Width="8px">To</asp:label>&nbsp;<INPUT class="inputtext" id="TxtToClientId" onblur="return TxtToClientId_onChange();" style="WIDTH: 104px; HEIGHT: 19px"
								tabIndex="3" maxLength="8" size="12" name="TxtToClientId" runat="server">&nbsp;<BUTTON class="InputButton" id="cmdSearchToClient" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchToClient_Onclick();"
								tabIndex="4" runat="server" value="Save">...</BUTTON><FONT color="red"></FONT></TD>
					</TR>
					<TR id="CCId">
						<TD style="WIDTH: 10.84%; HEIGHT: 21px">CC Id</TD>
						<TD style="WIDTH: 70%; HEIGHT: 21px"><SELECT id="lstCcInfo" style="WIDTH: 292px" tabIndex="5" onchange="lstCcInfo_onchange()"
								name="lstCcInfo" runat="server">
								<OPTION value="0" selected>-- ALL --</OPTION>
							</SELECT></TD>
					</TR>
					<TR id="Settlement">
						<TD style="WIDTH: 10.84%; HEIGHT: 24px">Market Type&nbsp;</TD>
						<TD style="WIDTH: 70%; HEIGHT: 24px" align="left"><SELECT id="lstMarketType" style="WIDTH: 168px" tabIndex="6" name="lstMarketType" runat="server">
								<OPTION value="0" selected>-- ALL --</OPTION>
							</SELECT>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; Settlement No.<INPUT class="inputtext" id="TxtSettlementNo" onblur="return TxtSettlementNo_onChange();"
								style="WIDTH: 104px; HEIGHT: 19px" tabIndex="7" maxLength="7" size="12" name="TxtSettlementNo" runat="server">&nbsp;<BUTTON class="InputButton" id="cmdSearchSettlementNo" style="WIDTH: 20px; HEIGHT: 20px"
								accessKey="S" onclick="cmdSearchSettlementNo_Onclick();" tabIndex="8" runat="server">...</BUTTON></TD>
					</TR>
					<TR id="trDate">
						<TD id="tdFromDate" style="WIDTH: 10.84%; HEIGHT: 19px">From Date</TD>
						<TD style="WIDTH: 70%; HEIGHT: 19px">
							<INPUT class="inputtext" id="TxtfromDate" style="WIDTH: 80px; HEIGHT: 20px" tabIndex="8"
								maxLength="10" onchange="CopyTo(this.value,'txtToDate');" size="8" value="dd/mm/yyyy"
								name="TxtfromDate" runat="server">&nbsp;<FONT color="red">&nbsp;&nbsp;&nbsp; </FONT>
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
							<asp:label id="LblDate" runat="server">To</asp:label>&nbsp; <INPUT class="inputtext" id="TxtToDate" style="WIDTH: 79px; HEIGHT: 20px" tabIndex="9"
								maxLength="10" size="8" value="dd/mm/yyyy" name="TxtToDate" runat="server">&nbsp;
						</TD>
					</TR>
					<TR id="trBranch">
						<TD id="9" style="WIDTH: 10.84%; HEIGHT: 20px">Branch</TD>
						<TD id="10" align="left"><asp:textbox id="txtBranch" tabIndex="11" runat="server" Width="96px" CssClass="inputtext" MaxLength="6"
								Height="20px"></asp:textbox>&nbsp;<INPUT class="inputbutton" id="cmdSearchBranch" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchBranch_onclick();"
								tabIndex="12" type="button" value="..." name="cmdSearchBranch">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</TD>
					</TR>
					<TR id="trDelOut">
						<TD style="WIDTH: 10.84%; HEIGHT: 20px">Delivery out Fax</TD>
						<TD align="left"><INPUT id="ChkDelOutFax" style="WIDTH: 16px; HEIGHT: 20px" tabIndex="13" type="checkbox"
								name="ChkDelOutFax"></TD>
					</TR>
					<TR id="trCategory">
						<TD style="WIDTH: 10.84%; HEIGHT: 20px">Beneficiary Category</TD>
						<TD align="left"><SELECT id="lstBeneficiaryCategory" style="WIDTH: 168px" tabIndex="14" name="lstBeneficiaryCategory"
								runat="server">
								<OPTION value="3" selected>CM</OPTION>
							</SELECT></TD>
					</TR>
					<TR id="trISINScheme">
						<TD style="WIDTH: 10.84%; HEIGHT: 20px">ISIN</TD>
						<TD align="left"><INPUT class="inputtext" id="txtIsinNo" style="WIDTH: 90px; HEIGHT: 20px" tabIndex="15"
								maxLength="12" size="9" name="txtIsinNo" runat="server">&nbsp;<INPUT class="inputbutton" id="cmdSearchISIN" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchISIN_Onclick();"
								tabIndex="16" type="button" value="..." name="cmdSearchISIN"> &nbsp;&nbsp;&nbsp;&nbsp; 
							Scheme&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<INPUT class="inputtext" id="txtScheme" style="WIDTH: 90px; HEIGHT: 20px" tabIndex="17"
								maxLength="2" size="9" name="Text1" runat="server">&nbsp;<INPUT class="inputbutton" id="cmdSearchScheme" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchScheme_onclick();"
								tabIndex="18" type="button" value="..." name="cmdSearchScheme" runat="server">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Group 
							Id&nbsp;<INPUT class="inputtext" id="txtGroupId" style="WIDTH: 76px; HEIGHT: 20px" tabIndex="19"
								maxLength="7" size="7" name="txtGroupId" runat="server">&nbsp;<INPUT class="InputButton" id="cmdGroupIdSearch" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdGroupIdSearch_onclick();"
								tabIndex="20" type="button" value="...">
						</TD>
					</TR>
					<TR id="trPrint">
						<TD style="WIDTH: 10.84%; HEIGHT: 20px">Print
						</TD>
						<TD align="left"><INPUT id="chkTrans" style="WIDTH: 16px; HEIGHT: 20px" disabled tabIndex="21" type="checkbox"
								CHECKED name="chkTrans">&nbsp;Transaction&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
							<INPUT id="chkHoldings" style="WIDTH: 16px; HEIGHT: 20px" onclick="EnableDisableHoldings();"
								tabIndex="22" type="checkbox" name="chkHoldings" runat="server">&nbsp;Holdings&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
							<INPUT id="chkValuation" style="WIDTH: 16px; HEIGHT: 20px" disabled tabIndex="23" type="checkbox"
								CHECKED name="chkValuation">&nbsp;Valuation&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
							<INPUT id="chkLowerFont" style="WIDTH: 16px; HEIGHT: 20px" 
								tabIndex="22" type="checkbox" name="chkLowerFont" runat="server">&nbsp;With Lower Font</TD>
					</TR>
					<TR id="trPrintHoldings">
						<TD style="WIDTH: 10.84%; HEIGHT: 20px">Holdings</TD>
						<TD align="left"><INPUT id="optAllHoldings" tabIndex="24" type="radio" CHECKED value="Radio1" name="optAllHoldings"
								runat="server">&nbsp;All 
							Holdings&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
							<INPUT id="optOnlyNonTrnsHoldings" tabIndex="25" type="radio" value="Radio1" name="optAllHoldings"
								runat="server">&nbsp;Only Holdings for Non Transacted ISIN</TD>
					</TR>
					<TR id="trPrintOnlyTrnsClients">
						<TD style="WIDTH: 10.84%; HEIGHT: 20px">&nbsp;</TD>
						<TD align="left"><INPUT id="chkPrintOnlyTrnsClients" tabIndex="35" type="checkbox" name="chkPrintOnlyTrnsClients"
								runat="server">&nbsp;Print Only Transacted Clients</TD>
					</TR>
					<TR id="trSortLevel" runat="server">
						<TD style="WIDTH: 210px">Sort Level 1</TD>
						<TD align="left"><SELECT id="lstSortLevel1" style="WIDTH: 120px; HEIGHT: 20px" name="lstSortLevel1" runat="server"
								tabIndex="26">
								<OPTION value="Client_ID" selected>Client Id</OPTION>
								<OPTION value="FIRST_HOLDER_NAME">First Holder Name</OPTION>
								<OPTION value="BRANCH_CODE">Branch wise</OPTION>
								<OPTION value="CHARGE_BANK_ACCT_NO">Saving account wise</OPTION>
								<OPTION value="FIRST_HOLDER_PIN">Pin code wise</OPTION>
								<OPTION value="[GROUP]">Group wise</OPTION>
							</SELECT>&nbsp;&nbsp;&nbsp; Sort Level&nbsp;2&nbsp;
							<SELECT id="lstSortLevel2" style="WIDTH: 120px; HEIGHT: 20px" name="lstSortLevel2" runat="server"
								tabIndex="27">
								<OPTION value="0" selected>All</OPTION>
								<OPTION value="Client_ID">Client Id</OPTION>
								<OPTION value="FIRST_HOLDER_NAME">First Holder Name</OPTION>
								<OPTION value="BRANCH_CODE">Branch wise</OPTION>
								<OPTION value="CHARGE_BANK_ACCT_NO">Saving account wise</OPTION>
								<OPTION value="FIRST_HOLDER_PIN">Pin code wise</OPTION>
								<OPTION value="[GROUP]">Group wise</OPTION>
							</SELECT>&nbsp;&nbsp; Sort Level 3
							<SELECT id="lstSortLevel3" style="WIDTH: 120px; HEIGHT: 20px" name="lstSortLevel3" runat="server"
								tabIndex="28">
								<OPTION value="0" selected>All</OPTION>
								<OPTION value="Client_ID">Client Id</OPTION>
								<OPTION value="FIRST_HOLDER_NAME">First Holder Name</OPTION>
								<OPTION value="BRANCH_CODE">Branch wise</OPTION>
								<OPTION value="CHARGE_BANK_ACCT_NO">Saving account wise</OPTION>
								<OPTION value="FIRST_HOLDER_PIN">Pin code wise</OPTION>
								<OPTION value="[GROUP]">Group wise</OPTION>
							</SELECT></TD>
					</TR>
					<TR id="trSortHoldings" runat="server">
						<TD style="WIDTH: 10.79%; HEIGHT: 20px">Sort Holdings By</TD>
						<TD align="left"><SELECT id="lstSortHoldingsBy" style="WIDTH: 120px; HEIGHT: 20px" name="lstSortHoldingsBy"
								runat="server" tabIndex="29">
								<OPTION value="COMPANY_NAME" selected>Company Name</OPTION>
								<OPTION value="VALUATION">Valuation Ascending</OPTION>
								<OPTION value="VALUATION DESC">Valuation Descending</OPTION>
							</SELECT></TD>
					</TR>
					<TR id="trTHVFilters">
						<TD style="HEIGHT: 20px" colSpan="2"><INPUT id="chkNoData" checked tabIndex="30" type="checkbox" name="chkNoData" runat="server">
							No Data to print &nbsp;&nbsp; <INPUT id="chkSkipClosed" tabIndex="31" type="checkbox" name="chkSkipClosed" runat="server">Skip 
							Closed clients&nbsp;&nbsp;&nbsp;&nbsp; <INPUT id="chkFrequency" tabIndex="34" type="checkbox" name="chkFrequency" runat="server">
							Frequency
						</TD>
					</TR>
					<TR id="trPincode" runat="server">
						<TD style="HEIGHT: 20px" colSpan="2">
							<INPUT id="chkPincodeWiseSort" tabIndex="32" type="checkbox" name="chkPincodeWiseSort"
								runat="server">&nbsp;PinCode - Wise&nbsp;&nbsp;&nbsp;&nbsp; <INPUT id="chkGroupWiseSort" tabIndex="33" type="checkbox" name="chkGroupWiseSort" runat="server">
							Group - Wise&nbsp;&nbsp;&nbsp;
						</TD>
					</TR>
					<TR>
						<TD style="WIDTH: 10.71%; HEIGHT: 20px" align="right" colSpan="2"><INPUT id="txtNote4" type="hidden" size="1" name="txtNote4" runat="server"><INPUT id="txtNote3" type="hidden" size="1" name="txtNote3" runat="server"><INPUT id="txtNote2" type="hidden" size="1" name="txtNote2" runat="server"><INPUT id="txtNote1" type="hidden" size="1" name="txtNote1" runat="server">&nbsp;<INPUT class="inputbutton" id="cmdAddNotes" style="WIDTH: 80px; HEIGHT: 20px" accessKey="A"
								onclick="showNotesDialog();" type="button" value="Add Notes" name="cmdAddNotes" runat="server" tabIndex="36">&nbsp;<INPUT class="inputButton" id="CmdGenerate" style="HEIGHT: 20px" onclick="return cmdGenerate_onclick();"
								tabIndex="37" type="submit" value="Generate" runat="server" NAME="CmdGenerate">&nbsp;<INPUT class="inputButton" id="cmdConfig" style="WIDTH: 80px; DISPLAY: inline; HEIGHT: 20px"
								accessKey="f" onclick="configOnclick()" tabIndex="38" type="button" value="Configure" name="cmdConfig">&nbsp;<INPUT class="inputButton" id="CmdClear" style="WIDTH: 88px; HEIGHT: 20px" accessKey="C"
								onclick="cmdClear_onClick();" tabIndex="39" type="button" value="Clear" runat="server" NAME="CmdClear"></TD>
					</TR>
					<TR>
						<TD style="HEIGHT: 22px" align="left" colSpan="2"><INPUT id="hdnCharsPerRow" style="WIDTH: 21px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="85" name="hdnCharsPerRow" runat="server"><INPUT id="hdnPrintedStny" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="N" name="hdnPrintedStny" runat="server"><INPUT id="hdnLeftMargin" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnLeftMargin" runat="server"><INPUT id="hdnLinesPerPage" style="WIDTH: 24px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="70" name="hdnLinesPerPage" runat="server"><INPUT id="Hidden1" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="Hidden1"
								runat="server"><INPUT id="hdnTopMargin" style="WIDTH: 17px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnTopMargin" runat="server"><INPUT id="hdnBottomMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnBottomMargin" runat="server"><INPUT id="hdnRightMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnRightMargin" runat="server"><INPUT id="hdnFormFeed" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="Y" name="hdnFormFeed" runat="server"><INPUT id="ExportType" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="PDF" name="ExportType" runat="server"><INPUT id="DisplayType" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="VIEW" name="DisplayType" runat="server"><INPUT id="RptXml" style="WIDTH: 32px; HEIGHT: 19px" type="hidden" size="1" name="RptXml"
								runat="server"><INPUT id="Hidden2" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="PDF" name="ExportType" runat="server"><INPUT id="Hidden3" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="Y" name="DisplayType" runat="server"><INPUT id="hdnReportName" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" name="hdnBottomMargin" runat="server"><INPUT id="hdnUser" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								name="hdnBottomMargin" runat="server"></TD>
					</TR>
				</TABLE>
			</form>
		</DIV>
		&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
	</body>
</HTML>
