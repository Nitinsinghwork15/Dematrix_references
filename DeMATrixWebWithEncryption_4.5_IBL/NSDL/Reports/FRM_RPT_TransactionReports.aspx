<%@ Page language="c#" Codebehind="FRM_RPT_TransactionReports.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.Reports.FRM_RPT_TransactionReports" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
  <HEAD>
		<title>FRM_RPT_TransactionReports</title>
		<meta content="Microsoft Visual Studio .NET 7.1" name="GENERATOR">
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
		
		var selectedCC ;
		var selectedMarket ;
		var sError="";	
		
		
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
			if(document.all("CmbReportType").value=="TR")
			{
				if(document.all("lstMarketType").value==0)
				{
					sError = sError + "\nPlease enter market type.";
				}
				if(document.all("TxtSettlementNo").value=="")
				{
					sError = sError + "\nPlease enter settlement no.";
				}
			}
			if(document.all("CmbReportType").value=="AH" && document.all("CmbReportType").value=="TH")
			{
				if(sFromDate == "dd/mm/yyyy")
				{
					sError = sError + "\nPlease enter the date.";
				}
			}
			if(document.all("CmbReportType").value=="TH")
			{
				if(sFromDate == "dd/mm/yyyy")
				{
					sError = sError + "\nPlease enter the from date.";
				}
			}
			if(document.all("CmbReportType").value=="TH")
			{
				if(sToDate == "dd/mm/yyyy")
				{
					sError = sError + "\nPlease enter the to date.";
				}
			}
			
			var retValCompare = false; 
			if(document.all("CmbReportType").value!="AH" && document.all("CmbReportType").value!="RA" && document.all("CmbReportType").value!="RD")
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
		 // if(document.all("CmbReportType").value=="TH")
			//{
			
			if(document.all("CmbReportType").value=="NS")
			{
				sError="Select Report Type"
				alert(sError);
				document.all("CmbReportType").focus();
				return false;
			}
			
			 if(sFromClient== "" && sToClient== "" )
			  {
				sError = sError + "Enter Client ID";
					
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
			Get_DP_DetailsForReport();
			var ExpType="";
			ExpType="PDF";
			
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
			//if(document.all("lstMarketType").value=="")
			//{
			//	MarketType= "ALL";
			//}
			//else
			//{
			//	MarketType = document.all("lstMarketType").value;
			//}
			
			MarketType=document.all("lstMarketType").value;
			MarketTypeDesc=document.all("lstMarketType").options[document.all("lstMarketType").selectedIndex].text;
			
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
			xml1 +="\" RPTNAME=\"Pay_in.rpt\">";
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
			else if(document.all("CmbReportType").value=="DO")
			{
			xml1 += "<REQUEST>";
			xml1 += "<REPORT REPORTNAME=\"XYZ\" EXPORTTYPE=\"";
			xml1 +=ExpType;
			xml1 +="\" RPTNAME=\"payout_fax.rpt\">";
			xml1 += "<PARAMETERS>";
			xml1 += "<PARAM NAME=\"@ClientID\" VALUE=\"" + ClientId + "\" TYPE=\"STRING\" SIZE=\"8\" />";
		    xml1 += "<PARAM NAME=\"@SettlementNo\" VALUE=\"" + SettlementNo + "\" TYPE=\"STRING\" SIZE=\"7\" />";
			xml1 += "<PARAM NAME=\"@Market_Type\" VALUE=\"" + MarketType + "\" TYPE=\"INT\" SIZE=\"50\" />";
			xml1 += "<PARAM NAME=\"@Category\" VALUE=\"" + Category + "\" TYPE=\"INT\" SIZE=\"8\" />";
			xml1 += "</PARAMETERS>";
			xml1 += "<FORMULAFIELDS>";
			xml1 += "<FRMFLD NAME=\"Address1\" VALUE=\""+address0+"\" />";
			xml1 += "<FRMFLD NAME=\"Address2\" VALUE=\""+address1+"\" />";
			xml1 += "<FRMFLD NAME=\"Address3\" VALUE=\""+address2+"\" />";
			xml1 += "<FRMFLD NAME=\"Address4\" VALUE=\""+address3+"\" />";
			xml1 += "<FRMFLD NAME=\"Address5\" VALUE=\""+address4+"\" />";
			xml1 += "<FRMFLD NAME=\"client_id\" VALUE=\""+ClientId+"\" />";
			//xml1 += "<FRMFLD NAME=\"cc\" VALUE=\""+BP_Name + ' ' + BP_ID+"\" />";
			xml1 += "</FORMULAFIELDS>";
			xml1 += "<DISPLAYSETTING TYPE=\""+Display+"\" />";
			xml1 += "</REPORT>";
			xml1 += "</REQUEST>";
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
			
			else if(document.all("CmbReportType").value=="TH")
			{
			    xml1 += "<REQUEST>";
				xml1 += "<REPORT REPORTNAME=\"XYZ\" EXPORTTYPE=\"";
				xml1 +=ExpType;
				xml1 +="\" RPTNAME=\"trn_hold_val.rpt\">";
				xml1 += "<PARAMETERS>";
				xml1 += "<PARAM NAME=\"@BRANCH\" VALUE=\"" + Branch + "\" TYPE=\"STRING\" SIZE=\"600\" />";
				xml1 += "<PARAM NAME=\"@FROMCLIENTID\" VALUE=\"" + ClientId + "\" TYPE=\"STRING\" SIZE=\"8\" />";
				xml1 += "<PARAM NAME=\"@TOCLIENTID\" VALUE=\"" + ToClientId + "\" TYPE=\"STRING\" SIZE=\"8\" />";
				xml1 += "<PARAM NAME=\"@FROMDATE\" VALUE=\"" + FromDate + "\" TYPE=\"DATETIMEVAR\" SIZE=\"10\" />";
				xml1 += "<PARAM NAME=\"@TODATE\" VALUE=\"" +ToDate+ "\" TYPE=\"DATETIMEVAR\" SIZE=\"10\" />";
				xml1 += "<PARAM NAME=\"@SCHEME\" VALUE=\"" +"ALL"+ "\" TYPE=\"STRING\" SIZE=\"3\" />";
				xml1 += "<PARAM NAME=\"@ISIN\" VALUE=\"" +"ALL"+ "\" TYPE=\"STRING\" SIZE=\"12\" />";
				xml1 += "<PARAM NAME=\"@GROUPCLIENT\" VALUE=\"" +"N"+ "\" TYPE=\"STRING\" SIZE=\"1\" />";
				xml1 += "<PARAM NAME=\"@GROUPID\" VALUE=\"" +"-1"+ "\" TYPE=\"FLOAT\" SIZE=\"1\" />";
				xml1 += "<PARAM NAME=\"@HOLDDATE\" VALUE=\"" + FromDate + "\" TYPE=\"DATETIMEVAR\" SIZE=\"10\" />";
				xml1 += "<PARAM NAME=\"@CHKFREQUENCY\" VALUE=\"" +"N"+ "\" TYPE=\"STRING\" SIZE=\"1\" />";
				xml1 += "<PARAM NAME=\"@PRINT_TRANSHOLD\" VALUE=\"" +"B"+ "\" TYPE=\"STRING\" SIZE=\"2\" />";
				xml1 += "<PARAM NAME=\"@PRINTNODATACLIENTS\" VALUE=\"" +"N"+ "\" TYPE=\"STRING\" SIZE=\"1\" />";
				xml1 += "<PARAM NAME=\"@SORTORDER\" VALUE=\"" +"A"+ "\" TYPE=\"STRING\" SIZE=\"2\" />";
				xml1 += "<PARAM NAME=\"@USER\" VALUE=\"" +"DEMO"+ "\" TYPE=\"STRING\" SIZE=\"8\" />";
				xml1 += "<PARAM NAME=\"@SKIPCLOSED\" VALUE=\"" +"0"+ "\" TYPE=\"FLOAT\" SIZE=\"8\" />";
				xml1 += "</PARAMETERS>";
				xml1 += "<FORMULAFIELDS>";
				xml1 += "<FRMFLD NAME=\"a0\" VALUE=\""+address0+"\" />";
				xml1 += "<FRMFLD NAME=\"a1\" VALUE=\""+address1+"\" />";
				xml1 += "<FRMFLD NAME=\"a2\" VALUE=\""+address2+"\" />";
				xml1 += "<FRMFLD NAME=\"a3\" VALUE=\""+address3+"\" />";
				xml1 += "<FRMFLD NAME=\"hold_date\" VALUE=\""+FromDate+"\" />";
				xml1 += "<FRMFLD NAME=\"from_date\" VALUE=\""+FromDate+"\" />";
				xml1 += "<FRMFLD NAME=\"to_date\" VALUE=\""+ToDate+"\" />";
				xml1 += "</FORMULAFIELDS>";
				xml1 += "<DISPLAYSETTING TYPE=\""+Display+"\" />";
				xml1 += "</REPORT>";
				xml1 += "</REQUEST>";
			}
			else if(document.all("CmbReportType").value=="AH")
			{
			    xml1 += "<REQUEST>";
				xml1 += "<REPORT REPORTNAME=\"XYZ\" EXPORTTYPE=\"";
				xml1 +=ExpType;
				xml1 +="\" RPTNAME=\"Aging_Holding.rpt\">";
				xml1 += "<PARAMETERS>";
				xml1 += "<PARAM NAME=\"@Client_Id\" VALUE=\"" + ClientId + "\" TYPE=\"STRING\" SIZE=\"8\" />";
				xml1 += "<PARAM NAME=\"@From_Date\" VALUE=\"" + FromDate + "\" TYPE=\"DATETIMEVAR\" SIZE=\"2\" />";
				xml1 += "</PARAMETERS>";
				xml1 += "<FORMULAFIELDS>";
				xml1 += "<FRMFLD NAME=\"a0\" VALUE=\""+address0+"\" />";
				xml1 += "<FRMFLD NAME=\"a1\" VALUE=\""+address1+"\" />";
				xml1 += "<FRMFLD NAME=\"a2\" VALUE=\""+address2+"\" />";
				xml1 += "<FRMFLD NAME=\"a3\" VALUE=\""+address3+"\" />";
				xml1 += "<FRMFLD NAME=\"aging_date\" VALUE=\""+FromDate+"\" />";
				
				xml1 += "</FORMULAFIELDS>";
				xml1 += "<DISPLAYSETTING TYPE=\""+Display+"\" />";
				xml1 += "</REPORT>";
				xml1 += "</REQUEST>";
			}
			//ended
			//alert(xml1);
			document.all("Rptxml").value = escape(xml1);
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
				retVal = window.showModalDialog("../SettlementNoHelpList.aspx?ccid="+CCId+"&markettype="+MarketType+"&deadlinedate="+DeadLineDate); 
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
			}
			else if(document.all("CmbReportType").value=="PI")
			{
				document.all("trCategory").style.display="none";
				document.all("trDelOut").style.display="none";
				document.all("trBranch").style.display="none";
				document.all("trDate").style.display="none";
				document.all("TxtToClientId").style.display="none";
				document.all("Settlement").style.display="inline";
				document.all("LblClientTo").style.display="none";
				document.all("LblDate").style.display="none";
				document.all("cmdSearchToClient").style.display="none";
				document.all("CCId").style.display="inline"; 
			}
			else if(document.all("CmbReportType").value=="DO")
			{
				document.all("trCategory").style.display="inline";
				document.all("trDelOut").style.display="none";
				document.all("trBranch").style.display="none";
				document.all("trDate").style.display="none";
				document.all("TxtToClientId").style.display="none";
				document.all("LblClientTo").style.display="none";
				document.all("cmdSearchToClient").style.display="none";
				document.all("CCId").style.display="inline";
				document.all("Settlement").style.display="inline";
				//document.all("LblDate").style.display="none";
			}
			else if(document.all("CmbReportType").value=="RA")
			{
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
			}
			else if(document.all("CmbReportType").value=="RD")
			{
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
			}
			  
			else if(document.all("CmbReportType").value=="AH")
			{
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
			}
			  
			else if(document.all("CmbReportType").value=="TH")
			{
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
			}
			else if(document.all("CmbReportType").value=="NS")
			{
			   	document.all("TxtClientId").style.display="none";
				document.all("TxtSettlementNo").style.display="none";
				document.all("lstMarketType").style.display="none";
				document.all("TxtfromDate").style.display="none";
				document.all("TxtToDate").style.display="none";
				document.all("ChkDelOutFax").checked=false;
				document.all("ChkDelOutFax").style.display="none";
				document.all("txtBranch").style.display="none";
				document.all("TxtToClientId").style.display="none";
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
		var retVal = window.showModalDialog("../FrameBranchHelpList.htm",oArg);			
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
			oArg.AcctType="CM";
			if(document.all("CmbReportType").value!="TH")
				retVal = window.showModalDialog("../FrameBOClientHelpList.htm",oArg); 
			else
				retVal = window.showModalDialog("../FrameBOClientHelpList.htm"); 	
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
		   retVal = window.showModalDialog("../FrameBOClientHelpList.htm"); 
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
	  
		
		
		</script>
</HEAD>
	<body onload="populatelstCcInfo();addhandlers(document.all);">
		<form id="FRM_RPT_TransactionReports" method="post" runat="server">
			<table>
				<tr>
					<td><asp:label id="lblTitle" runat="server" BackColor="Transparent" CssClass="pagetitle" Width="264px">TRANSACTION REPORT DETAILS</asp:label><INPUT id="hdnSessionUserId" style="WIDTH: 16px; HEIGHT: 20px" type="hidden" size="1" name="Hidden1"
							runat="server">
					</td>
				</tr>
				<tr>
					<td><asp:label id="lblMessage" runat="server" CssClass="LabelError" Width="131px"></asp:label></td>
				</tr>
			</table>
			<TABLE id="Table1" style="Z-INDEX: 101; LEFT: 8px; POSITION: absolute; TOP: 64px" cellSpacing="1"
				cellPadding="1" border="1">
				<TR style="dsiplay:none">
					<TD style="WIDTH: 16.34%; HEIGHT: 22px">Report Name</TD>
					<TD style="WIDTH: 70%; HEIGHT: 22px" align="left"><SELECT id="CmbReportType" style="DISPLAY: none;WIDTH: 224px" onchange="CmbReportType_OnChange()" runat="server">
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
					<TD style="WIDTH: 12.22%; HEIGHT: 21px">Client Id
					</TD>
					<TD style="WIDTH: 70%; HEIGHT: 21px"><INPUT class="inputtext" id="TxtClientId" onblur="return TxtClientId_onChange();" style="WIDTH: 104px; HEIGHT: 19px"
							tabIndex="1" type="text" maxLength="8" size="12" name="TxtClientId" runat="server">&nbsp;<BUTTON class="InputButton" id="cmdSearchSourceClient" style="WIDTH: 20px; HEIGHT: 20px"
							accessKey="S" onclick="cmdSearchSourceClient_Onclick();" tabIndex="2" type="button" runat="server" value="Save">...</BUTTON>
						<asp:label id="LblClientTo" runat="server" Width="8px">To</asp:label>&nbsp;<INPUT class="inputtext" id="TxtToClientId" onblur="return TxtToClientId_onChange();" style="WIDTH: 104px; HEIGHT: 19px"
							tabIndex="3" type="text" maxLength="8" size="12" name="TxtToClientId" runat="server">&nbsp;<BUTTON class="InputButton" id="cmdSearchToClient" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchToClient_Onclick();"
							tabIndex="4" type="button" runat="server" value="Save">...</BUTTON></TD>
				</TR>
				<TR id="CCId">
					<TD style="WIDTH: 12.22%; HEIGHT: 21px">CC Id</TD>
					<TD style="WIDTH: 70%; HEIGHT: 21px"><SELECT id="lstCcInfo" style="WIDTH: 292px" tabIndex="5" onchange="lstCcInfo_onchange()"
							name="lstCcInfo" runat="server">
							<OPTION value="0" selected>-- ALL --</OPTION>
						</SELECT></TD>
				</TR>
				<TR id="Settlement">
					<TD style="WIDTH: 12.22%; HEIGHT: 24px">Market Type&nbsp;</TD>
					<TD style="WIDTH: 70%; HEIGHT: 24px" align="left"><SELECT id="lstMarketType" style="WIDTH: 168px" tabIndex="6" name="lstMarketType" runat="server">
							<OPTION value="0" selected>-- ALL --</OPTION>
						</SELECT>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; Settlement No.<INPUT class="inputtext" id="TxtSettlementNo" onblur="return TxtSettlementNo_onChange();"
							style="WIDTH: 104px; HEIGHT: 19px" tabIndex="7" type="text" maxLength="7" size="12" name="TxtSettlementNo" runat="server">&nbsp;<BUTTON class="InputButton" id="cmdSearchSettlementNo" style="WIDTH: 20px; HEIGHT: 20px"
							accessKey="S" onclick="cmdSearchSettlementNo_Onclick();" tabIndex="8" type="button" runat="server">...</BUTTON></TD>
				</TR>
				<TR id="trDate">
					<TD style="WIDTH: 12.22%; HEIGHT: 22px">From Date</TD>
					<TD style="WIDTH: 70%; HEIGHT: 22px"><INPUT class="inputtext" id="TxtfromDate" style="WIDTH: 104px; HEIGHT: 19px" tabIndex="9"
							type="text" maxLength="10" size="12" value="dd/mm/yyyy" name="TxtfromDate" runat="server">&nbsp;
						<asp:label id="LblDate" runat="server">To</asp:label>&nbsp; <INPUT class="inputtext" id="TxtToDate" style="WIDTH: 96px; HEIGHT: 19px" tabIndex="10"
							type="text" maxLength="10" value="dd/mm/yyyy" name="TxtToDate" runat="server">
					</TD>
				</TR>
				<TR id="trBranch">
					<TD id="9" style="WIDTH: 12.22%; HEIGHT: 20px">Branch</TD>
					<TD id="10" align="left"><asp:textbox id="txtBranch" tabIndex="11" runat="server" CssClass="inputtext" Width="96px" MaxLength="6"
							Height="20px"></asp:textbox>&nbsp;<INPUT class="inputbutton" id="cmdSearchBranch" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchBranch_onclick();"
							tabIndex="12" type="button" value="..." name="cmdSearchBranch">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</TD>
				</TR>
				<TR id="trDelOut">
					<TD style="WIDTH: 12.22%; HEIGHT: 20px">Delivery out Fax</TD>
					<TD align="left"><INPUT id="ChkDelOutFax" style="WIDTH: 16px; HEIGHT: 20px" tabIndex="13" type="checkbox"
							name="ChkDelOutFax"></TD>
				</TR>
				<TR id="trCategory">
					<TD style="WIDTH: 12.22%; HEIGHT: 20px">Beneficiary Category</TD>
					<TD align="left"><SELECT id="lstBeneficiaryCategory" style="WIDTH: 168px" tabIndex="6" name="lstBeneficiaryCategory"
							runat="server">
							<OPTION value="2" selected>
								Non CM</OPTION>
							<OPTION value="3">CM</OPTION>
						</SELECT></TD>
				</TR>
				<TR>
					<TD style="WIDTH: 10.71%; HEIGHT: 20px" align="right" colSpan="2"><INPUT id="CmdGenerate" style="HEIGHT: 20px" onclick="return cmdGenerate_onclick();" tabIndex="15"
							type="submit" size="20" value="Generate" runat="server">&nbsp;<INPUT id="CmdClear" style="WIDTH: 88px; HEIGHT: 20px" onclick="cmdClear_onClick();" tabIndex="16"
							type="submit" value="Clear" runat="server"></TD>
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
							size="1" name="hdnBottomMargin" runat="server"></TD>
				</TR>
			</TABLE>
		</form>
	</body>
</HTML>
