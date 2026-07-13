<%@ Page language="c#" Codebehind="DTS_DEMAT.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.DTS_DEMAT" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>DTS_DEMAT</title>
		<meta name="GENERATOR" content="Microsoft Visual Studio 7.0">
		<meta name="CODE_LANGUAGE" content="C#">
		<meta name="vs_defaultClientScript" content="JavaScript">
		<meta name="vs_targetSchema" content="http://schemas.microsoft.com/intellisense/ie5">
		<LINK rel="stylesheet" type="text/css" href="css/eDPBOSS.css">
		<LINK rel="stylesheet" type="text/css" href="css/menu.css">
		<LINK rel="stylesheet" type="text/css" href="css/tabsheet.css">
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/tabsheet.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/IndividualAccnt.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<script>
		
	function cmdSearchClient_OnClick(Dest)
		{ 
			var retVal; 
			retVal = window.showModalDialog("FrameBOClientHelpList.htm"); 
			if (retVal != null && Dest == "DEMATREQ_FROM")
				document.all("txtSearchFromClientId").value=retVal.ClientId.substring(8,16);
			else if (retVal != null && Dest == "DEMATREQ_TO")
				document.all("txtSearchToClientId").value=retVal.ClientId.substring(8,16);
			else if (retVal != null && Dest == "REJ_FROM")
				document.all("txtDmtRej_FromClientId").value=retVal.ClientId.substring(8,16);
			else if (retVal != null && Dest == "REJ_TO")
				document.all("txtDmtRej_ToClientId").value=retVal.ClientId.substring(8,16);
			else if (retVal != null && Dest == "FOLLOWUP_FROM")
				document.all("txtFollowUp_FromClientId").value=retVal.ClientId.substring(8,16);
			else if (retVal != null && Dest == "FOLLOWUP_TO")
				document.all("txtFollowUp_ToClientId").value=retVal.ClientId.substring(8,16);
			
			else if (retVal != null && Dest == "DISSLIP_FROM")
				document.all("txtSlipDispatch_FromClientId").value=retVal.ClientId.substring(8,16);
			else if (retVal != null && Dest == "DISSLIP_TO")
				document.all("txtSlipDispatch_ToClientId").value=retVal.ClientId.substring(8,16);
			else if (retVal != null && Dest == "ACCTLETTER_FROM")
				document.all("txtMClientIDFrom").value=retVal.ClientId.substring(8,16);
			else if (retVal != null && Dest == "ACCTLETTER_TO")
				document.all("txtMClientIDTo").value=retVal.ClientId.substring(8,16);
			return;
		}
		
	function getCourierDetails(courierCode)
	{
		//alert(courierCode);
		if(courierCode=="")
		{
			document.all("txtCourierName").value="";
			return true;
		}
		var objHTTP = new ActiveXObject("Microsoft.XMLHTTP")	
		var sURL = "../core/CourierMasterHelpList.aspx?MODE=GET&CourierCode="+courierCode;  
		objHTTP.Open('POST',sURL,false)
		objHTTP.Send()
		var szReply = objHTTP.ResponseText;		
		//alert(szReply);
		if (objHTTP.status != 200)
		{
			szReply = "";
			alert("Error in Processing Request. Status Code " + objHTTP.status);
			return false;
		}

		var objXmlDom = new ActiveXObject("Microsoft.XMLDOM");
		if (!objXmlDom.loadXML(szReply))
		{
			var sErr = "Response String is not valid" ;
			alert(sErr);		
			return false;
		}

		
		var nodes1=objXmlDom.getElementsByTagName("RES/Courier/Courier_Name");
		var nodes2=objXmlDom.getElementsByTagName("RES/Courier/PIN");
		var nodes4=objXmlDom.getElementsByTagName("RES/Courier/Courier_Code");
		
		if(nodes4.item(0).childNodes.item(0).text=="No Records Found")
		{
			alert("Invalid Courier ID");
			return false;
		}
		document.all("txtCourierName").value=nodes1.item(0).childNodes.item(0).text;
		document.all("hdnCourierPin").value=nodes2.item(0).childNodes.item(0).text;
		document.all("txtSelectionList").value="";
		document.all("txtNoOfRecSelected").value=0;
		
		var DispIdRange = document.all("hdnCourierPin").value;
		var DispIds = DispIdRange.split(",");
		
		var flag=0;
		if(document.all("chkUseCourierMap").checked==true)
		{
			if(document.all("txtCourier").value!="" && document.all("txtSearchPinCode").value!="")
			{
				//alert(DispIdRange);
				for (k = 0;k < DispIds.length-1 ;k++ )
				{
					//alert(DispIds[k]);
					if(DispIds[k]== document.all("txtSearchPinCode").value)
					{
						flag=1;
					}
				}
			}
			else
			{
				flag=1;
			}
			if(flag==0)
			{
					alert("Courier Pincode and pincode to search should be same");
					return false;
			}
		}	
		return true;
	}
	
		function cmdSearchDispatchLocations_onclick()
		{
			var sUserId;
			var retVal;
			retVal = window.showModalDialog("../Core/frameLocationHelpList.htm"); 
			if(retVal == null)
				return;
			document.all("txtSlipDispatch_LocationId").value=retVal.LocationId;
			//document.all("txtSearchLocationId").title=retVal.LocationName;
		}
		
		function cmdSearchLocation_Id_onclick()
		{
			var sUserId;
			var retVal;
			retVal = window.showModalDialog("../Core/frameLocationHelpList.htm"); 
			if(retVal == null)
				return;
			document.all("txtLocation_Id").value=retVal.LocationId;
			//document.all("txtSearchLocationId").title=retVal.LocationName;
		}
		function cmdBranch_Code_onclick()
		{
			var oArg = null;
			var retVal = window.showModalDialog("FrameBranchHelpList.htm",oArg);			
			if (retVal != null)
			{				
				document.all("txtBranch_Code").value =retVal.BranchCode;
			}
		}
		function cmdPrintLabels_Onclick()
		{
		var oArg = new Object();
		var DispIdRange = document.all("lblCsvDispatchNos").innerText;
		DispIdRange = DispIdRange.replace('To',',');
		var DispIds = DispIdRange.split(",");
		oArg.DispIdFrom = DispIds[0];
		oArg.DispIdTo = DispIds[1];
		
		var sFeatures="dialogHeight:250px;dialogWidth:780px;";
		window,showModalDialog("FramePrintLables.htm",oArg,sFeatures);
		}
		
		function cmdViewDispatch_onclick()
		{
		var oArg = new Object();
		var DispIdRange = document.all("lblCsvDispatchNos").innerText;
		DispIdRange = DispIdRange.replace('To',',');
		var DispIds = DispIdRange.split(",");
		oArg.DispIdFrom = DispIds[0];
		oArg.DispIdTo = DispIds[1];
		oArg.DispType = document.all("hdnDispatchMode").value;
		var sFeatures="dialogHeight:550px;dialogWidth:780px;";
		window,showModalDialog("FrameDispatchView.htm",oArg,sFeatures);
		}
		
		function cmdSearchBranch_onclick()
		{
		var oArg = null;
		var retVal = window.showModalDialog("FrameBranchHelpList.htm",oArg);			
		if (retVal != null)
			{				
				document.all("txtAcctRejBranch").value =retVal.BranchCode;
				document.all("txtInstRejBranch").value =retVal.BranchCode;
				document.all("txtModifiedClientBranch").value =retVal.BranchCode;
			}
		}
		function cmdSearch_onlick()
		{
			document.all("txtSelectionList").value="";
			document.all("txtNoOfRecSelected").value=0;
					
			var sErrors ="";
			var docType = document.all("lstDocumentType").value;
			if(document.all("txtModifiedFromdate").value.trim() != "dd/mm/yyyy" && document.all("txtModifiedTodate").value.trim() != "dd/mm/yyyy")
			{				
				if(!compareDates(document.all("txtModifiedFromdate").value,document.all("txtModifiedTodate").value))
				{
					if(docType =="15")
						sErrors = sErrors + "\n" + "Invalid Activation To Date, Must not be greater than Activation From Date";
					if(docType =="16")
						sErrors = sErrors + "\n" + "Invalid Modified To Date, Must not be greater than Modified From Date";
					if(docType =="17")
					    sErrors = sErrors + "\n" + "Invalid Closure To Date, Must not be greater than Closure From Date";
					if (docType == "30")
					    sErrors = sErrors + "\n" + "Invalid To Date, Must not be greater than From Date";
				}
			}
			
			if(docType =="12" ||docType=="29")
			{
			
				if(document.all("txtSlipDispatch_IssuedOnFrom").value.trim() == "dd/mm/yyyy" &&
				 document.all("txtSlipDispatch_IssuedOnTo").value.trim() == "dd/mm/yyyy")
				{	
					sErrors = sErrors + "\n" + "Enter Issued On Date Range.";
				}
				
				if(document.all("txtSlipDispatch_IssuedOnFrom").value.trim() != "dd/mm/yyyy" && document.all("txtSlipDispatch_IssuedOnTo").value.trim() != "dd/mm/yyyy")
				{	
					if((isDate(document.all("txtSlipDispatch_IssuedOnFrom").value,'dd/mm/yyyy')) && isDate(document.all("txtSlipDispatch_IssuedOnTo").value,'dd/mm/yyyy'))
					{		
						if(!compareDates(document.all("txtSlipDispatch_IssuedOnFrom").value,document.all("txtSlipDispatch_IssuedOnTo").value))
						{
						sErrors = sErrors + "\n" + "Invalid Issued On To Date, Must not be greater than Issued On From Date";
						}
					}
					else
					{
					return false;
					}
				}
				
				if(document.all("txtSlipDispatch_IssuedOnFrom").value.trim() == "dd/mm/yyyy" && 
				   document.all("txtSlipDispatch_IssuedOnTo").value.trim() != "dd/mm/yyyy")
				{
					sErrors = sErrors + "\n" + "Invalid Issued On Date range";
				}
				
				if(document.all("txtSlipDispatch_IssuedOnFrom").value.trim() != "dd/mm/yyyy" && 
				   document.all("txtSlipDispatch_IssuedOnTo").value.trim() == "dd/mm/yyyy")
				{
					sErrors = sErrors + "\n" + "Invalid Issued On Date range";
				}
			}
			if(document.all("txtMClientIDTo").value.trim() !="" && document.all("txtMClientIDFrom").value.trim() !="")
			{ 
				if(document.all("txtMClientIDTo").value < document.all("txtMClientIDFrom").value)
				{
					sErrors = sErrors + "\n" + "Client Id To should be greater than From Client Id.";
				}
			}
			if(document.all("txtMClientIDTo").value.trim() !="" )
			{
				if(document.all("txtMClientIDTo").value.trim().length <8)
				{
					sErrors = sErrors + "\n" + "Client Id To must be 8 digit number.";
				}
			}
			if(document.all("txtMClientIDFrom").value.trim() !="" )
			{
				if(document.all("txtMClientIDFrom").value.trim().length <8)
				{
					sErrors = sErrors + "\n" + "Client Id From must be 8 digit number.";
				}
			}
			
			if(document.all("txtSlipDispatch_ToClientId").value.trim() =="" &&
			 document.all("txtSlipDispatch_FromClientId").value.trim() !="")
			{
				sErrors = sErrors + "\n" + "Invalid Client Id range";
			}
			
			if(document.all("txtSlipDispatch_ToClientId").value.trim() !="" &&
			 document.all("txtSlipDispatch_FromClientId").value.trim() =="")
			{
				sErrors = sErrors + "\n" + "Invalid Client Id range";
			}
			
			if(document.all("txtSlipDispatch_ToClientId").value.trim() !="" && document.all("txtSlipDispatch_FromClientId").value.trim() !="")
			{
				if(document.all("txtSlipDispatch_ToClientId").value < document.all("txtSlipDispatch_FromClientId").value)
				{
					sErrors = sErrors + "\n" + "Client Id To should be greater than From Client Id.";
				}
			}
			if(document.all("txtSlipDispatch_ToClientId").value.trim() !="" )
			{
				if(document.all("txtSlipDispatch_ToClientId").value.trim().length <8)
				{
					sErrors = sErrors + "\n" + "Client Id To must be 8 digit number.";
				}
			}
			if(document.all("txtSlipDispatch_FromClientId").value.trim() !="" )
			{
				if(document.all("txtSlipDispatch_FromClientId").value.trim().length <8)
				{
					sErrors = sErrors + "\n" + "Client Id From must be 8 digit number.";
				}
			}
			
			if(document.all("txtModifiedClientBranch").value.trim() !="" || document.all("txtModifiedClientBranch").value.length !=0)
			{
				if(document.all("txtModifiedClientBranch").value.length <6)
				{
					sErrors = sErrors + "\n" + "Branch code must be 6 digit number.";
				}
			}
			
			if(docType =="5")
			{
				if(document.all("txtDmtRej_ToClientId").value.trim() =="" &&
				document.all("txtDmtRej_FromClientId").value.trim() !="")
				{
					sErrors = sErrors + "\n" + "Invalid Client Id range";
				}
				
				if(document.all("txtDmtRej_ToClientId").value.trim() !="" &&
				document.all("txtDmtRej_FromClientId").value.trim() =="")
				{
					sErrors = sErrors + "\n" + "Invalid Client Id range";
				}
				
				if(document.all("txtDmtRej_ToClientId").value.trim() !="" && document.all("txtDmtRej_FromClientId").value.trim() !="")
				{
					if(document.all("txtDmtRej_ToClientId").value < document.all("txtDmtRej_FromClientId").value)
					{
						sErrors = sErrors + "\n" + "To Client Id should be greater than From Client Id.";
					}
				}
				if(document.all("txtDmtRej_ToDrn").value.trim() !="" && document.all("txtDmtRej_FromDrn").value.trim() !="")
				{
					if(document.all("txtDmtRej_ToDrn").value * 1 < document.all("txtDmtRej_FromDrn").value * 1)
					{
						sErrors = sErrors + "\n" + "To DRN No should be greater than From DRN No.";
					}
				}
				if(document.all("txtDmtRej_ToInstId").value.trim() !="" && document.all("txtDmtRej_FromInstId").value.trim() !="")
				{
					if(document.all("txtDmtRej_ToInstId").value * 1 < document.all("txtDmtRej_FromInstId").value * 1)
					{
						sErrors = sErrors + "\n" + "To Inst Id should be greater than From Inst Id.";
					}
				}
				if(document.all("txtDmtRej_FromDate").value.trim() != "dd/mm/yyyy" && document.all("txtDmtRej_ToDate").value.trim() != "dd/mm/yyyy")
				{	
					if((isDate(document.all("txtDmtRej_FromDate").value,'dd/mm/yyyy')) && isDate(document.all("txtDmtRej_ToDate").value,'dd/mm/yyyy'))
					{		
						if(!compareDates(document.all("txtDmtRej_FromDate").value,document.all("txtDmtRej_ToDate").value))
						{
						sErrors = sErrors + "\n" + "Invalid Rejection To Date, Must be greater than Rejection From Date";
						}
					}
					else
					{
					return false;
					}
				}
			}
			if(document.all("txtFromAcctId").value.trim() !="" && document.all("txtToAcctId").value.trim() !="")
			{ 
				if(document.all("txtFromAcctId").value * 1 > document.all("txtToAcctId").value * 1)
				{
					sErrors = sErrors + "\n" + "From Acct Id should be greater than To Acct Id.";
				}
			}
			
			if(document.all("txtAcctRejFromDate").value.trim() != "dd/mm/yyyy" && document.all("txtAcctRejToDate").value.trim() != "dd/mm/yyyy")
			{	
				if((isDate(document.all("txtAcctRejFromDate").value,'dd/mm/yyyy')) && isDate(document.all("txtAcctRejToDate").value,'dd/mm/yyyy'))
				{		
					if(!compareDates(document.all("txtAcctRejFromDate").value,document.all("txtAcctRejToDate").value))
					{
					sErrors = sErrors + "\n" + "Invalid Account To Entry Date, Should be greater than Account From Entry Date";
					}
				}
				else
				{
				return false;
				}
			}
			if(document.all("txtAcctRejFromDate").value.trim() == "dd/mm/yyyy" && 
				document.all("txtAcctRejToDate").value.trim() != "dd/mm/yyyy")
			{
				sErrors = sErrors + "\n" + "Invalid Account Entry Date range";
			}
			
			if(document.all("txtAcctRejFromDate").value.trim() != "dd/mm/yyyy" && 
				document.all("txtAcctRejToDate").value.trim() == "dd/mm/yyyy")
			{
				sErrors = sErrors + "\n" + "Invalid Account Entry Date range";
			}
			
			if(document.all("txtFollowUp_FromDrn").value.trim() !="" && document.all("txtFollowUp_ToDrn").value.trim() !="")
			{
					if(document.all("txtFollowUp_FromDrn").value * 1 > document.all("txtFollowUp_ToDrn").value * 1)
					{
						sErrors = sErrors + "\n" + "To DRN No should be greater than From DRN No.";
					}
			}
			if(document.all("txtFollowUp_FromInstId").value.trim() !="" && document.all("txtFollowUp_ToInstId").value.trim() !="")
			{
					if(document.all("txtFollowUp_FromInstId").value * 1 > document.all("txtFollowUp_ToInstId").value * 1)
					{
						sErrors = sErrors + "\n" + "To Instruction No should be greater than From Instruction No.";
					}
			}
			if(document.all("txtFollowUp_FromClientId").value.trim() !="" && document.all("txtFollowUp_ToClientId").value.trim() !="")
			{
					if(document.all("txtFollowUp_FromClientId").value * 1 > document.all("txtFollowUp_ToClientId").value * 1)
					{
						sErrors = sErrors + "\n" + "To Client Id should be greater than From Client Id.";
					}
			}
			if(document.all("txtFollowUp_FromDate").value.trim() != "dd/mm/yyyy" && document.all("txtFollowUp_ToDate").value.trim() != "dd/mm/yyyy")
			{	
				if((isDate(document.all("txtFollowUp_FromDate").value,'dd/mm/yyyy')) && isDate(document.all("txtFollowUp_ToDate").value,'dd/mm/yyyy'))
				{		
					if(!compareDates(document.all("txtFollowUp_FromDate").value,document.all("txtFollowUp_ToDate").value))
					{
					sErrors = sErrors + "\n" + "Invalid DRN To Date, Should be greater than DRN From Date";
					}
				}
				else
				{
				return false;
				}
			}
			if(document.all("txtFollowUp_FromDate").value.trim() == "dd/mm/yyyy" && 
				document.all("txtFollowUp_ToDate").value.trim() != "dd/mm/yyyy")
			{
				sErrors = sErrors + "\n" + "Invalid DRN Date range";
			}
			
			if(document.all("txtFollowUp_FromDate").value.trim() != "dd/mm/yyyy" && 
				document.all("txtFollowUp_ToDate").value.trim() == "dd/mm/yyyy")
			{
				sErrors = sErrors + "\n" + "Invalid DRN Date range";
			}
			if(document.all("txtSearchFromInstId").value.trim() !="" && document.all("txtSearchToInstId").value.trim() !="")
			{
					if(document.all("txtSearchFromInstId").value * 1 > document.all("txtSearchToInstId").value * 1)
					{
						sErrors = sErrors + "\n" + "To Inst Id should be greater than From Inst Id.";
					}
			}
			if(document.all("txtSearchFromClientId").value.trim() !="" && document.all("txtSearchToClientId").value.trim() !="")
			{
					if(document.all("txtSearchFromClientId").value * 1 > document.all("txtSearchToClientId").value * 1)
					{
						sErrors = sErrors + "\n" + "To Client Id should be greater than From Client Id.";
					}
			}
			if(document.all("txtSearchFromDrn").value.trim() !="" && document.all("txtSearchToDrn").value.trim() !="")
			{
					if(document.all("txtSearchFromDrn").value * 1 > document.all("txtSearchToDrn").value * 1)
					{
						sErrors = sErrors + "\n" + "To DRN No should be greater than From DRN No.";
					}
			}
			if(document.all("txtSearchFromBatchNo").value.trim() !="" && document.all("txtSearchToBatchNo").value.trim() !="")
			{
					if(document.all("txtSearchFromBatchNo").value * 1 > document.all("txtSearchToBatchNo").value * 1)
					{
						sErrors = sErrors + "\n" + "To Batch No should be greater than From Batch No.";
					}
			}
			if(document.all("txtSearchFromDate").value.trim() != "dd/mm/yyyy" && document.all("txtSearchToDate").value.trim() != "dd/mm/yyyy")
			{	
				if((isDate(document.all("txtSearchFromDate").value,'dd/mm/yyyy')) && isDate(document.all("txtSearchToDate").value,'dd/mm/yyyy'))
				{		
					if(!compareDates(document.all("txtSearchFromDate").value,document.all("txtSearchToDate").value))
					{
					sErrors = sErrors + "\n" + "Invalid Demat Request To Entry Date, Should be greater than Demat Request From Entry Date";
					}
				}
				else
				{
				return false;
				}
			}
			if(document.all("txtSearchFromDate").value.trim() == "dd/mm/yyyy" && 
				document.all("txtSearchToDate").value.trim() != "dd/mm/yyyy")
			{
				sErrors = sErrors + "\n" + "Invalid Demat Request Entry Date range";
			}
			
			if(document.all("txtSearchFromDate").value.trim() != "dd/mm/yyyy" && 
				document.all("txtSearchToDate").value.trim() == "dd/mm/yyyy")
			{
				sErrors = sErrors + "\n" + "Invalid Demat Request Entry Date range";
			}
			
			if(document.all("txtInstrRejFromDate").value.trim() != "dd/mm/yyyy" && document.all("txtInstrRejToDate").value.trim() != "dd/mm/yyyy")
			{
				if((isDate(document.all("txtInstrRejFromDate").value,'dd/mm/yyyy')) && isDate(document.all("txtInstrRejToDate").value,'dd/mm/yyyy'))
				{		
					if(!compareDates(document.all("txtInstrRejFromDate").value,document.all("txtInstrRejToDate").value))
					{
					sErrors = sErrors + "\n" + "Invalid To Entry Date, Should be greater than From Entry Date";
					}
				}
				else
				{
				return false;
				}
			}
			if(document.all("txtInstrRejFromDate").value.trim() == "dd/mm/yyyy" && 
				document.all("txtInstrRejToDate").value.trim() != "dd/mm/yyyy")
			{
				sErrors = sErrors + "\n" + "Invalid Entry Date range";
			}
			
			if(document.all("txtInstrRejFromDate").value.trim() != "dd/mm/yyyy" && 
				document.all("txtInstrRejToDate").value.trim() == "dd/mm/yyyy")
			{
				sErrors = sErrors + "\n" + "Invalid Entry Date range";
			}
			
			
			if(sErrors =="")
				return true;
			else
			{
				alert(sErrors);
				return false;
			}

		}
		function chkRegistrar_onclick(RegistrarCode,ctrl)
		{
		
			if(ctrl.checked == false)
			{
			var RegCodes = document.all("txtRegistrarCode").value;
			RegCodes = RegCodes.replace(RegistrarCode,'');
			RegCodes = RegCodes.replace(',,',',');
			document.all("txtRegistrarCode").value= RegCodes ;
			
			}
		}
		
		function addRegistrarToList()
		{
			var RegistrarCode;
			docType = document.all("hdnDocType").value;
			if(docType=="2")
				RegistrarCode = trim(document.all("txtSearchRegistrarCode").value);
			else
				RegistrarCode = trim(document.all("txtFollowUp_Registrar").value); 
			
			if(RegistrarCode=="")
			{
				alert("Please enter Registrar Code");			
			}
			else
			{
				var strDivHtml = document.all("divRegistrarCodes").innerHTML;
				//strDivHtml = strDivHtml + "<br><input type='checkbox' name='chkRegistrar' name='id' value='" + RegistrarCode + "' checked onclick='chkRegistrar_onclick("+RegistrarCode+",this)'> "+RegistrarCode;
				strDivHtml = strDivHtml + "<br><input type='checkbox' name='chkRegistrar' name='id' value='" + RegistrarCode + "' checked onclick='chkRegistrar_onclick("+'"'+RegistrarCode+'"'+",this)'> "+RegistrarCode;
				document.all("divRegistrarCodes").innerHTML = strDivHtml;
				
				if(docType=="2")
				{
					document.all("txtSearchRegistrarCode").value ="";
					document.all("txtSearchRegistrarCode").focus();
				}
				else
				{
					document.all("txtFollowUp_Registrar").value="";
					document.all("txtFollowUp_Registrar").focus();
				}
		
			}
		}
		
		function cmdSearchRegistrar_Onclick()
		{
			var retVal; 
			var IsinRegistrarList;			
			var oArg = new Object();
			var RegCodes = document.all("txtRegistrarCode").value ; 
			oArg.IsinRegistrarList = RegCodes ;
			retVal = window.showModalDialog("FrameIsinRegistrarList.htm",oArg); 
			if(retVal != null)
			{
			IsinRegistrarList = retVal.IsinRegistrarList;
			BindRegistrarList(IsinRegistrarList);	
			if(document.all("lstDocumentType").value == 2)		
			{
			//document.all("txtSearchRegistrarCode").value= IsinRegistrarList;			
			}
			else
			document.all("txtFollowUp_Registrar").value= IsinRegistrarList;			
			}
			return;
		}		
		
		function BindRegistrarList(RegistrarList)
		{
			var ArrayRegistrar;
			var strDivHtml="";
			ArrayRegistrar = RegistrarList.split(",");
			var i=0;
			for(i=0;i<ArrayRegistrar.length ;i++)
			{
			if(ArrayRegistrar[i]!="")
				strDivHtml = strDivHtml + "<input type='checkbox' name='chkRegistrar' name='id' value='" + ArrayRegistrar[i] + "' checked onclick='chkRegistrar_onclick("+'"'+ArrayRegistrar[i]+'"'+",this)'> "+ArrayRegistrar[i]+"<br>";

			}
			document.all("divRegistrarCodes").innerHTML = strDivHtml;
		}

		function cmdSearchLocations_onclick()
		{
			var sUserId;
			var retVal;
			retVal = window.showModalDialog("../Core/frameLocationHelpList.htm"); 
			if(retVal == null)
				return;
			document.all("txtSearchLocationId").value=retVal.LocationId;
			//document.all("txtSearchLocationId").title=retVal.LocationName;
		}
		function cmdSearchISIN_Onclick(flag)
		{
			var retVal; 
			var oArg = new Object();	
			oArg.AcctType = 'ACTIVE';
			retVal = window.showModalDialog("FrameISINHelpList.htm",oArg); 
			if(retVal != null)
			{
				if(flag=="FollowUp")
				{
				document.all("txtFollowUp_ISIN").value=retVal.Isin;
				//document.all("txtFollowUp_ISIN").title = retVal.CompanyName +"[" + retVal.IsinShortName +"]";
				}
				else
				{
				document.all("txtSearchIsin").value=retVal.Isin;
				//document.all("txtSearchIsin").title = retVal.CompanyName +"[" + retVal.IsinShortName +"]";
				}
			}
			return;
		}

		function fnTabClick(TabNo)
		{
			document.all("Td1").className="clsTab";
			//document.all("Td2").className="clsTab";
			if(TabNo == 1)
			{
			document.all("RowToAddress").style.display="inline";
			document.all("RowCcAddress").style.display="none";
			document.all("Td1").className="clsTabSelected";
			document.all("pnlNavigationCc").style.display="none";
			document.all("pnlNavigationTo").style.display="inline";
			}
			if(TabNo == 2)
			{
			document.all("RowToAddress").style.display="none";
			document.all("RowCcAddress").style.display="inline";
			//document.all("Td2").className="clsTabSelected";
			document.all("pnlNavigationCc").style.display="inline";
			document.all("pnlNavigationTo").style.display="none";
			}
		}
		
		function AddRemoveSelection(Selection,chkFlag)
		{
			var NoOfRecSelected = trim(document.all("txtNoOfRecSelected").value);
			var SelectionList = document.all("txtSelectionList").value;
	
			//if(SelectionList.search(Selection)==0)
			//	NoOfRecSelected = (NoOfRecSelected * 1) - 1;
			//alert("SelectionList 0 :"+SelectionList);	
			SelectionList = SelectionList.replace(Selection + ',','');
			//alert("SelectionList 1 :"+SelectionList);
			if(chkFlag == true)
			{
			
			SelectionList = SelectionList + Selection + ',';
			//alert("SelectionList 2 :"+SelectionList);
			}
			else
			{
			SelectionList = SelectionList.replace(Selection + ',','');
			}
			document.all("txtSelectionList").value = SelectionList; 
			//alert("SelectionList 3 :"+SelectionList);
			var Selections = SelectionList.split(",");
			 
			var rowcount=document.all("txtNoOfRecSelected").value = Selections.length - 1;
			 
			 if(rowcount<=0)
			  {document.all("cmdSend").disabled=true;}
			 else
			  {document.all("cmdSend").disabled=false;}
			 
		}

		function GnrlCrspndTypeSelection(typ)
		{
			document.all("txtGnrl_FromClientId").value = "";
			document.all("txtGnrl_ToClientId").value = "";
			if(typ=="Client")
			{
			document.all("txtGnrl_DpId1").style.display="inline";
			document.all("txtGnrl_DpId2").style.display="inline";
			document.all("txtGnrl_FromClientId").onkeypress = new Function ("eventHandler('NUMBER')") ;	
			document.all("txtGnrl_ToClientId").onkeypress = new Function ("eventHandler('NUMBER')") ;	
			}
			else
			{
			document.all("txtGnrl_DpId1").style.display="none";
			document.all("txtGnrl_DpId2").style.display="none";
			document.all("txtGnrl_FromClientId").onkeypress = new Function ("eventHandler('SLIP')") ;	
			document.all("txtGnrl_ToClientId").onkeypress = new Function ("eventHandler('SLIP')") ;	
			}
		}
		
		function cmdBackGnrlCrspnd2_onclick()
		{
		
		}
		function ValidateSend()
		{
		var selection = document.all("txtSelectionList").value;
			if(selection == "0" || selection=="")
			{
			alert("No Records Selected");
			return false;
			}
			else
			{
			return true;
			}
		}
		function validate_Nsdl_Sebi_Dispatch()
		{
		document.all("txtSelectionList").value="";
		document.all("txtNoOfRecSelected").value=0;
		if((document.all("cmbNsdl").checked)|| (document.all("cmbSebi").checked))
		{
			var sErrors="";
	
			if(document.all("txtGnrl_NSDL_SEBI_ID").value.length == 0)
				sErrors = sErrors + "<LI>" + "Invalid Input, Missing Code";
								
			
			
			if(document.all("txtGnrl_NSDL_SEBI_NAME").value ==0)
				sErrors = sErrors + "<LI>" + "Invalid Input, Missing Name";
			
			
			 
			if(document.all("txtGnrl_NSDL_SEBI_ADDRESS1").value==0)
				sErrors = sErrors + "<LI>" + "Invalid Input, Missing Address1";
			
			if(trim(document.all("txtRemarks").value)=="")
			{
				sErrors = sErrors + "<LI>" + "Invalid Input, Missing Remarks";
			}
			
			if(document.all("hdnDispatchMode").value=="2")
			{
				if(document.all("txtCourier").value.length==0)
					sErrors = sErrors + "<LI>" + "Invalid Input, Missing Courier Code";
				
						//if(document.all("txtConsignmentNo").value.length==0)
				//	sErrors = sErrors + "<LI>" + "Invalid Input, Missing Consignment No.";
			}

			var BusinessDate =window.parent.frames("Header").document.all('lblCDSLBusinessDate').innerText;
			var DispDate = document.all("txtDispatchDate").value;
			if((!ValidateDate(DispDate)) || (DispDate == "dd/mm/yyyy"))
				sErrors = sErrors + "<LI>" + "Invalid Dispatch Date";
			else
			{
			if(!compareDates(DispDate,BusinessDate))
				sErrors = sErrors + "<LI>" + "Invalid Dispatch Date, Must be smaller than business date";
			}	
			
		if(sErrors=="")
	{
		document.all("divErrors").innerHTML =  sErrors;
		document.all("divErrors").style.display="none";
		document.all("divErrors").style.visibility="hidden";
		
		document.all("DivToggleErros").style.display="none";
		document.all("DivToggleErros").style.visibility="hidden";
		return true;
	}
	else
	{
		document.all("divErrors").innerHTML =  sErrors;
		document.all("divErrors").style.display="inline";
		document.all("divErrors").style.visibility="visible";
		
		document.all("DivToggleErros").style.display="inline";
		document.all("DivToggleErros").style.visibility="visible";
		return false;			
	}	
	}//if
	}
	function HideErrors1()
	{
		document.all("divErrors").style.display="none";
		document.all("divErrors").style.visibility="hidden";
		
		document.all("DivToggleErros").style.display="none";
		document.all("DivToggleErros").style.visibility="hidden";
	}
	
	function HideErrors()
	{
		if(document.all("divErrors").style.display=="inline")
		{
		document.all("divErrors").style.display="none";
		document.all("divErrors").style.visibility="hidden";
		document.all("s1").innerText="Show Errors";
		
		}
		else
		{
		document.all("divErrors").style.display="inline";
		document.all("divErrors").style.visibility="visible";
		document.all("s1").innerText="Hide Errors";
		}
	}
	

	
	function cmdSearchCourier_onclick()
	{
	
	var retVal;
	retVal = window.showModalDialog("../core/frameCourierMasterHelpList.htm"); 
	if(retVal == null)
		return;
	document.all("txtCourier").value=retVal.CourierCode;
	document.all("txtCourierName").value=retVal.CourierName;
	}

	function CopyTo(mVal,ctrl)
	{
	document.all(ctrl).value=mVal;
	}
		
	function FillNsdlAddress()
	{	
		
		document.all("cmdGnrlCorrespondence").value="Finish";
		document.all("pnlNsdlSebi").style.display="inline";
		document.all("pnlGnrlCrspndFilter").style.display="none";
		var objTypesXMLDOM = new ActiveXObject("Microsoft.XMLDOM");		
		if(!objTypesXMLDOM.loadXML(XmlNsdlAddress.xml ))
		{		
		var Err = "XML string incorrect " ;
		alert("Unable To Get NSDL ADDRESS");		
		}
		else
		{		
			document.all("txtGnrl_NSDL_SEBI_ID").value= objTypesXMLDOM.getElementsByTagName("DP_ID").item(0).text;						
			document.all("txtGnrl_NSDL_SEBI_NAME").value= objTypesXMLDOM.getElementsByTagName("DP_NAME").item(0).text;						
			document.all("txtGnrl_NSDL_SEBI_ADDRESS1").value= objTypesXMLDOM.getElementsByTagName("ADDRESS1").item(0).text;						
			document.all("txtGnrl_NSDL_SEBI_ADDRESS2").value= objTypesXMLDOM.getElementsByTagName("ADDRESS2").item(0).text;						
			document.all("txtGnrl_NSDL_SEBI_ADDRESS3").value= objTypesXMLDOM.getElementsByTagName("ADDRESS3").item(0).text;						
			document.all("txtGnrl_NSDL_SEBI_ADDRESS4").value= objTypesXMLDOM.getElementsByTagName("ADDRESS4").item(0).text;						
			document.all("txtGnrl_NSDL_SEBI_PIN").value= objTypesXMLDOM.getElementsByTagName("PIN").item(0).text;						
			document.all("pnlConsignmentNo").style.display="inline";
			HideErrors1();
		}
	}
	function FillSebiAddress()
	{	
		
		document.all("cmdGnrlCorrespondence").value="Finish";
		document.all("pnlNsdlSebi").style.display="inline";
		document.all("pnlGnrlCrspndFilter").style.display="none";
		var objTypesXMLDOM = new ActiveXObject("Microsoft.XMLDOM");		
		if(!objTypesXMLDOM.loadXML(XmlSebiAddress.xml ))
		{		
		var Err = "XML string incorrect " ;
		alert("Unable To Get Sebi ADDRESS");		
		}
		else
		{		
		
			document.all("txtGnrl_NSDL_SEBI_ID").value= objTypesXMLDOM.getElementsByTagName("SEBI_ID").item(0).text;						
			
			document.all("txtGnrl_NSDL_SEBI_NAME").value= objTypesXMLDOM.getElementsByTagName("SEBI_NAME").item(0).text;						
			document.all("txtGnrl_NSDL_SEBI_ADDRESS1").value= objTypesXMLDOM.getElementsByTagName("ADDRESS1").item(0).text;						
			document.all("txtGnrl_NSDL_SEBI_ADDRESS2").value= objTypesXMLDOM.getElementsByTagName("ADDRESS2").item(0).text;						
			document.all("txtGnrl_NSDL_SEBI_ADDRESS3").value= objTypesXMLDOM.getElementsByTagName("ADDRESS3").item(0).text;						
		
			document.all("txtGnrl_NSDL_SEBI_ADDRESS4").value= objTypesXMLDOM.getElementsByTagName("ADDRESS4").item(0).text;						
			document.all("txtGnrl_NSDL_SEBI_PIN").value= objTypesXMLDOM.getElementsByTagName("PIN").item(0).text;						
		
			document.all("pnlConsignmentNo").style.display="inline";
			HideErrors1();
		}
	}
	
	function cmdBacktoFilter_onclick()
	{
	document.all("hdnPanel").value ="pnlFilter";
	document.all("lstDocumentType").disabled=false;
	showPanel();
	BindRegistrarList(document.all("txtRegistrarCode").value);	
	}
	
	function cmdBacktoFilter1_onclick()
	{
	document.all("pnlGnlrCrspndDetails").style.display="none";
	document.all("pnlNavigation").style.display="none";
	document.all("pnlNavigationTo").style.display="none";
	document.all("pnlNavigationCc").style.display="none";
	document.all("pnlGnrlCrspndMainFilter").style.display="inline";
	document.all("lblGnrlCrsPnd").innerText="";
	document.all("lstDocumentType").disabled = false;

	if(document.all("cmbClient").checked==true)
	{
	document.all("txtGnrl_DpId1").style.display="inline";
	document.all("txtGnrl_DpId2").style.display="inline";
	}
	else
	{
	document.all("txtGnrl_DpId1").style.display="none";
	document.all("txtGnrl_DpId2").style.display="none";
	}
	
	
	}
	
	function ClearNsdlAddress()
	{
			document.all("cmdGnrlCorrespondence").value="Finish";
			document.all("pnlNsdlSebi").style.display="inline";
			document.all("pnlGnrlCrspndFilter").style.display="none";
			document.all("txtGnrl_NSDL_SEBI_ID").value= "";
			document.all("txtGnrl_NSDL_SEBI_NAME").value= "";
			document.all("txtGnrl_NSDL_SEBI_ADDRESS1").value= "";
			document.all("txtGnrl_NSDL_SEBI_ADDRESS2").value= "";
			document.all("txtGnrl_NSDL_SEBI_ADDRESS3").value= "";
			document.all("txtGnrl_NSDL_SEBI_ADDRESS4").value="";
			document.all("txtGnrl_NSDL_SEBI_PIN").value= "";
			document.all("pnlConsignmentNo").style.display="inline";
			HideErrors1();
	}
	
	function ShowGnrlCrspndFilter()
	{
		document.all("cmdGnrlCorrespondence").value="Search";
		document.all("pnlNsdlSebi").style.display="none";
		document.all("pnlGnrlCrspndFilter").style.display="inline";
		document.all("pnlConsignmentNo").style.display="none";
		HideErrors1();
	}
	
function SelectAll()
{
//document.all("txtSelectionList").value = "";
for (var i=0;i<document.all.length;i++)
 {
  var e=document.all(i);
  if (e.name == 'chkSend')
  {
   e.checked=document.all("chkSelectAll").checked;
   chkSnd(e.checked);
   AddRemoveSelection(e.value,e.checked);
  }
 }

 }

	
	function body_onload()
	{
		try{document.all("lstDocumentType").focus();} catch(e){}
		showPanel();	
		var NoOfRecSelected = trim(document.all("txtNoOfRecSelected").value);		
		if(NoOfRecSelected == '0')
		{
			document.all("cmdGnrlCrspndSend").disabled = true; 
			document.all("cmdSend").disabled = true; 
		}
		else
		{
			document.all("cmdGnrlCrspndSend").disabled = false; 
			document.all("cmdSend").disabled = false; 
		}
/*
This code is commented because when we click paging next or previous button then 
by default business date set to from date and to date, so next page of the grid do not get data to bind 		
because from and to date are same
			var businessdate = window.parent.frames("Header").document.all('lblCDSLBusinessDate').innerText;
			if(document.all("txtSearchFromDate").value =="dd/mm/yyyy")
				document.all("txtSearchFromDate").value = businessdate;
			if(document.all("txtSearchToDate").value =="dd/mm/yyyy")
				document.all("txtSearchToDate").value = businessdate;
*/				
	}
	function addhandlers(f)
	{
      for(var i = 0; i < f.length; i++){
         var e = f[i];      
         
        // Dates        
         if (e.name == "txtSearchFromDate" ||  
		 e.name == "txtSearchToDate" || 
		 e.name == "txtDmtRej_FromDate" || 
		 e.name == "txtDmtRej_ToDate" || 
		 e.name == "txtFollowUp_FromDate" || 
		 e.name == "txtFollowUp_ToDate" ||
		 e.name == "txtModifiedFromdate" ||
		 e.name == "txtModifiedTodate" ||
		 e.name == "txtSlipDispatch_IssuedOnFrom" || 
		 e.name == "txtSlipDispatch_IssuedOnTo" )
		{        
			//old event e.onkeypress = new Function ("eventHandler('DATE')") ;		
			e.onkeydown = new Function("date_onkeydown();");								
		}        
		else if (e.name == "txtSearchLocationId" ||
		 e.name == "txtFollowUp_Registrar" || 
		 e.name == "txtFollowUp_ISIN" || 
		 e.name == "txtGnrl_NSDL_SEBI_ID" || 
		 e.name == "txtGnrl_NSDL_SEBI_NAME" || 
		 e.name == "txtGnrl_NSDL_SEBI_ADDRESS1" || 
		 e.name == "txtGnrl_NSDL_SEBI_ADDRESS2" || 
		 e.name == "txtGnrl_NSDL_SEBI_ADDRESS3" || 
		 e.name == "txtGnrl_NSDL_SEBI_ADDRESS4" || 
		 e.name == "txtGnrl_NSDL_SEBI_PIN" || 
		 e.name == "txtSearchIsin" )
			{        
				e.onkeypress = new Function ("eventHandler('STRING1')") ;	
			}    
		 else if (e.name == "txtSearchFromInstId" ||
		 e.name == "txtSearchToInstId" ||
		 e.name == "txtBatchNo" ||
		 e.name == "txtDmtRej_FromClientId" || 
		 e.name == "txtDmtRej_ToClientId" || 
		 e.name == "txtDmtRej_FromDrn" || 
		 e.name == "txtDmtRej_ToDrn" || 
		 e.name == "txtDmtRej_FromInstId" || 
		 e.name == "txtDmtRej_ToInstId" || 
		 e.name == "txtFollowUp_FromDrn" || 
		 e.name == "txtFollowUp_ToDrn" || 
		 e.name == "txtFollowUp_FromInstId" || 
		 e.name == "txtFollowUp_ToInstId" ||
		 e.name == "txtFollowUp_FromClientId" || 
		 e.name == "txtFollowUp_ToClientId" || 
		 e.name == "txtFollowUp_DaysPending" || 
		 e.name == "txtFollowUp_Reminder" || 
		 e.name == "txtSearchFromDrn" || 
		 e.name == "txtSearchFromClientId" || 
		 e.name == "txtSearchToClientId" || 
		 e.name == "txtSearchToDrn" ||
		 e.name == "txtAcctRejBranch" ||
		 e.name == "txtInstRejBranch" ||
		 e.name == "txtFromAcctId" ||
		 e.name == "txtToAcctId" ||
		 e.name == "txtModifiedClientBranch" ||
		 e.name == "txtMClientIDFrom" ||
		 e.name == "txtMClientIDTo" ||
		 e.name == "txtBatchNo" ||
		 e.name == "txtAcctRejBranch" ||
		 e.name == "txtBranch_Code" ||
		 e.name == "txtInstRejBranch" ||
		 e.name == "txtLocation_Id" ||
		 e.name == "txtCourier" ||
		 e.name == "txtSlipDispatch_FromSlipNo" ||
		 e.name == "txtSearchRegistrarCode" ||
		 e.name == "txtSlipDispatch_ToSlipNo"  )
			{        
				e.onkeypress = new Function ("eventHandler('NUMBER')") ;	
			}    
		else if (e.name == "txtGnrl_ClientName")
			{        
				e.onkeypress = new Function ("eventHandler('FILTER')") ;	
			}    
		else if (e.name == "txtPinCode" || e.name == "txtSearchPinCode")
			{        
				e.onkeypress = new Function ("eventHandler('NUMBER_FILTER')") ;	
			}    
			else if (e.name == "txtRemarks" ||  e.name == "txtSlipDispatch_SlipSeries")
			{        
				e.onkeypress = new Function ("eventHandler('STRING')") ;	
			}    
		if (e.name == "txtDispatchDate"||
			e.name == "txtInstrRejFromDate" ||
			e.name == "txtInstrRejToDate" ||
			e.name == "txtAcctRejFromDate" ||
			e.name == "txtAcctRejToDate" 
			)
			{        
				e.onkeydown = new Function("date_onkeydown();");								
			}        
		}  
		 return true ;
	}
	
	function lstDocumentType_onChange()
    {
        if (document.all("hdnDocType").value !== document.all("lstDocumentType").value)
        {
            ClearControls();
        }
		document.all("divRegistrarCodes").innerHTML = "";
		document.all("pnlFilter").style.display="inline";
		var docType = document.all("lstDocumentType").value;
		document.all("hdnDocType").value = docType;		
		if(docType == '0')
		{
		document.all("pnlFilter").style.display="none";
		document.all("pnlGeneralCorrespondence").style.display="none"
		return;
		}
		
		if(docType == '1')
		{
		document.all("pnlFilter").style.display="none";
		document.all("pnlGeneralCorrespondence").style.display="inline"
		FilterGeneralCorrespondence();
		}
		else
		{
		document.all("pnlGeneralCorrespondence").style.display="none"
		}
		
		
		if ((docType == '2')||(docType == '3')||(docType == '4')||(docType == '21')||(docType == '24'))
		{
		document.all("pnlCCtoClient").style.display="inline"

		}
		else
		{
		document.all("pnlCCtoClient").style.display="none"
		}
		
		if (docType=="2" || docType=="21" || docType=="26" || docType=="27")
		{
			document.all("pnlFilterDematRequest").style.display="inline";
			if(docType=="2")
			{
				document.all("lblDematRemat").innerText="Demat Request";
				document.all("lblDRNRRN").innerText="DRN";
			}
			else if(docType=="21")
			{
			    document.all("lblDematRemat").innerText="Remat Request";
			    document.all("lblDRNRRN").innerText="RRN";
			}
			else if(docType=="26")//pleadeg
			{
			    document.all("lblDematRemat").innerText="Pleadge Setup Request";
			    document.all("lblDRNRRN").innerText="Pleadge No";
			}
			else if(docType=="27")//unpleadge
			{
			    document.all("lblDematRemat").innerText="Unpleadge Setup Request";
			    document.all("lblDRNRRN").innerText="Unpleadge No";
			}
		}
		else
		{
			document.all("pnlFilterDematRequest").style.display="none";
		}
			
		if ((docType=="3")||(docType=="4")||(docType=="24"))
		{
	 
			document.all("pnlFilterFollowup").style.display="inline";
			if(docType=="24")
			{
				document.all("lblFollowupDRNRRN").innerText="RRN From";
				document.all("lblFollowupDRNRRNDate").innerText="RRN From Date";
			}
			else
			{
				document.all("lblFollowupDRNRRN").innerText="DRN From";
				document.all("lblFollowupDRNRRNDate").innerText="DRN From Date";
			}
		}
		else
		{
			document.all("pnlFilterFollowup").style.display="none";
		}
		//alert("docType: "+docType);
		// Client Modification Letter.
		// 15: Wel Come Letter 16 :Modification of Account to Client 17 : Closure Letter
		
		if (docType == "15" || docType == "16" || docType == "17" || docType == "30")
		{
			document.all("pnlClientModiFicationLetter").style.display="inline";				
			if (docType == "15" || docType == "30")
			{
			    if (docType == "30")
			    {
			        document.getElementById("lblWelcomeLetter").innerText = "Minor To Major Attaning Letter";
			        document.getElementById("lblActivationDate").style.display = "inline";
			        document.getElementById("lblActivationDate").innerText = "From date";
			        document.getElementById("txtModifiedFromdate").value = "dd/mm/yyyy";
			        document.getElementById("txtModifiedtodate").value = "dd/mm/yyyy";
			        		       
			     
			    }
			    else
			    {
			        document.getElementById("lblActivationDate").innerText = "From date";
			        document.getElementById("txtModifiedtodate").disabled = false;
			        document.getElementById("txtModifiedFromdate").value = "dd/mm/yyyy";
			        document.getElementById("txtModifiedtodate").value = "dd/mm/yyyy";
			    }
				document.getElementById("lblWelcomeLetter").style.display="inline";	
				document.getElementById("lblActivationDate").style.display="inline";
				
				document.getElementById("lblDocTypeHeading").style.display="none";
				document.getElementById("lblClosureLetter").style.display="none";
				
				document.getElementById("lblModificationDate").style.display="none";
				document.getElementById("lblClosureDate").style.display="none";									
			}
			if(docType =="16")
			{	
				document.getElementById("lblDocTypeHeading").style.display="inline";
				document.getElementById("lblModificationDate").style.display="inline";
				
				document.getElementById("lblClosureLetter").style.display="none";
				document.getElementById("lblWelcomeLetter").style.display="none";
				document.getElementById("lblActivationDate").style.display="none";			
				document.getElementById("lblClosureDate").style.display="none";		
			}
			if(docType =="17")
			{
				document.getElementById("lblDocTypeHeading").style.display="none";
				document.getElementById("lblClosureLetter").style.display="inline";
				document.getElementById("lblWelcomeLetter").style.display="none";
				document.getElementById("lblActivationDate").style.display="none";		
				document.getElementById("lblModificationDate").style.display="none";
				document.getElementById("lblClosureDate").style.display="inline";						
			}
		}
		else
		{
			document.all("pnlClientModiFicationLetter").style.display="none";				
		}
		
		if ((docType=="5")||(docType=="13")||(docType=="14")||(docType=="28"))
		{
			document.all("pnlFilterDematRejections").style.display="inline";
			document.all("pnlRegistrarCodes").style.display="none";
			if(docType=="5")
			{
				//alert(1);
				//document.all("rowRejectionDate").style.display="inline";
				document.all("lblDRN").innerText="DRN";
				document.all("lblRejection").innerText="Rejections To Client";
//				document.all("lblRejectionDate").style.display=("none");
				document.all("lblRejection").style.display=("inline");	

			}
			if(docType=="28")
			{
				//alert(1);
				document.all("lblDRN").innerText="RRN";
				document.all("lblRejection").innerText="Rejections To Client";
//				document.all("lblRejectionDate").style.display=("none");
				document.all("lblRejection").style.display=("inline");	

			}
			if(docType=="13")
			{
				//alert(2);
				//document.all("rowRejectionDate").style.display="inline";
				document.all("lblRejection").style.display=("inline");	
				document.all("lblRejection").innerText="Rejections To Branch";
				
			}
			if(docType=="14")
			{
				//	alert(3);
				//document.all("rowRejectionDate").style.display="none";
				document.all("lblRejection").style.display=("inline");	
				document.all("lblRejection").innerText="Dispatch Demat To Head Office";				
				
			}
			
		}
		else
		{
			document.all("pnlFilterDematRejections").style.display="none";
			document.all("pnlRegistrarCodes").style.display="inline";
		}
		if (docType=="9")
		{
			document.all("pnlDispIntimation").style.display="inline";
			document.all("pnlRegistrarCodes").style.display="none";
		}
		else
		{
			document.all("pnlDispIntimation").style.display="none";
		}
		if (docType=="10")
		{
			document.all("pnlAcctRejection").style.display="inline";
			document.all("pnlRegistrarCodes").style.display="none";
		}
		else
		{
			document.all("pnlAcctRejection").style.display="none";
		}
		if (docType=="11" || docType=="23")//23 For Counter Rejection
		{
			if(docType=="11")
			{
				document.all("lblInstructionRejection").innerText="Instruction Rejection";
			}
			else
			{
			    document.all("lblInstructionRejection").innerText="Counter Rejection";
			}
			document.all("pnlInstrRejection").style.display="inline";
			document.all("pnlRegistrarCodes").style.display="none";
		}
		else
		{
			document.all("pnlInstrRejection").style.display="none";
		}

		if(docType=="5" || docType=="11" || docType=="23" ||(docType=="28"))
		{
			document.all("cmdPrint").style.display="none";
		}
		
		if (docType=="12" || docType=="29")//29 for Dispatch Slip Book Requisition Rejection
		{
			document.all ("pnlSlipBookDispatch").style.display="inline"; 
			document.all("pnlRegistrarCodes").style.display="none"; 
			document.all("cmdPrint").style.display="none"; 
			if(docType=="12")
			{
				document.all("lblSlipBookIssueOn").innerText="Issued On From";
				document.all("lblSlipSeries").innerText="Slip Series & No";
				document.all("txtSlipDispatch_SlipSeries").style.display="inline"; 
				document.all("lblDispatchSlipBook").innerText="Dispatch Slip Books";
			}
			else
			{
				document.all("lblSlipBookIssueOn").innerText="Request On From";
				document.all("lblSlipSeries").innerText="Request Id";
				document.all("txtSlipDispatch_SlipSeries").style.display="none"; 
				document.all("lblDispatchSlipBook").innerText="Dispatch Slip Books Requisition Rejection";
			}             
		} 
		else 
		{ 
			document.all("pnlSlipBookDispatch").style.display="none";
		}
		if (docType == "15" || docType == "16" || docType == "17" || docType == "26" || docType == "27" || docType == "30")
		{
			document.all("pnlRegistrarCodes").style.display="none";
		}
		if(docType=="26" || docType=="27")
		{
			document.all("txtSearchRegistrarCode").style.display="none";
			document.all("txtSearchPinCode").style.display="none";
			document.all("lblRegistrar").innerText="";
			document.all("lblPinCode").innerText="";
		}
		else
		{
			document.all("txtSearchRegistrarCode").style.display="inline";
			document.all("txtSearchPinCode").style.display="inline";
			document.all("lblRegistrar").innerText="Registrar";
			document.all("lblPinCode").innerText="Pin Code";
		}
	}
    function ClearControls() {
        document.all("txtFollowUp_FromInstId").value = "";
        document.all("txtFollowUp_ToInstId").value = "";
        document.all("txtFollowUp_FromDate").value = "dd/mm/yyyy";
        document.all("txtFollowUp_ToDate").value = "dd/mm/yyyy";
        document.all("txtFollowUp_FromClientId").value = "";
        document.all("txtFollowUp_ToClientId").value = "";
        document.all("txtFollowUp_FromDrn").value = "";
        document.all("txtFollowUp_ToDrn").value = "";
    }
	function FilterGeneralCorrespondence()
	{
	if(document.all("cmbNsdl").checked)
	{
		FillNsdlAddress();
	}
	else if(document.all("cmbSebi").checked)
	{
		FillSebiAddress();
	}
	else 
	{
		ShowGnrlCrspndFilter();
	}
	}
	
	
	function showPanel()
	{
			
		lstDocumentType_onChange();
		lstDispatchMode_onchange();

		var docType = document.all("lstDocumentType").value;
		var mVisiblePanel = document.all("hdnPanel").value;
		if(mVisiblePanel=="")
		{
		document.all("pnlFilter").style.display="none";
		document.all("pnlGeneralCorrespondence").style.display="none";
		document.all("lstDocumentType").disabled=false;
		document.all("lstDocumentType").value="0";
		document.all("txtRemarks").value="";
		document.all("txtConsignmentNo").value="";
		document.all("txtCourier").value="";
		document.all("txtCourierName").value="";
		}
		if(mVisiblePanel=="pnlFilter")
		{
			if(docType=="1")
			{
			document.all("pnlGeneralCorrespondence").style.display="inline";
			document.all("lstDocumentType").disabled=false;
			}
			else
			{
			document.all("pnlFilter").style.display="inline";
			document.all("pnlDispatchDetails").style.display="none";
			document.all("pnlNavigation").style.display="none";
			document.all("pnlNavigationTo").style.display="none";
			document.all("pnlNavigationCc").style.display="none";
			}
		}
		
		if(mVisiblePanel=="pnlDispatchDetails")
		{
			if(docType=="1")
			{
			document.all("pnlGnlrCrspndDetails").style.display="inline";
			document.all("pnlNavigation").style.display="inline";
			document.all("pnlGnrlCrspndMainFilter").style.display="none";
			}
			else
			{
				document.all("pnlFilter").style.display="none";
				document.all("pnlDispatchDetails").style.display="inline";
				document.all("pnlNavigation").style.display="inline";
				document.all("pnlDispatchAddress").style.display="none";
			}
			
		}
		
		if(mVisiblePanel=="pnlDispatchAddress")
		{
		if(docType=="1")
			{
				document.all("pnlGnlrCrspndAddress").style.display="inline";
				document.all("pnlGnlrCrspndDetails").style.display="none";
				document.all("pnlGnrlCrspndMainFilter").style.display="none";
				document.all("pnlNavigationTo").style.display="none";
				document.all("pnlNavigationCc").style.display="none";
			}
			else
			{
				document.all("pnlFilter").style.display="none";
				document.all("pnlDispatchAddress").style.display="inline";
				document.all("pnlDispatchDetails").style.display="none";
				document.all("pnlNavigation").style.display="none";
				if(docType=="5" || docType=="9" || docType=="10" || docType=="11" || docType=="12" || docType=="23" ||docType=="28" ||docType=="29")
				{
				document.all("rowTab").style.display="none";
				document.all("pnlNavigationTo").style.display="none";
				document.all("pnlNavigationCc").style.display="inline";
				}
				else
				{
				document.all("rowTab").style.display="inline";
				document.all("pnlNavigationTo").style.display="inline";
				document.all("pnlNavigationCc").style.display="none";
				}
			}
		}
		
		if(mVisiblePanel=="pnlPrint")
		{
			document.all("pnlPrint").style.display="inline";
			document.all("pnlFilter").style.display="none";
			document.all("pnlDispatchAddress").style.display="none";
			document.all("pnlDispatchDetails").style.display="none";
			document.all("pnlNavigation").style.display="none";
			document.all("pnlNavigationTo").style.display="none";
			document.all("pnlNavigationCc").style.display="none";
		}
	}
	
	
	function ValidateDispatch(opflag)
	{
		var sErrors = ""	
		if(document.all("txtRemarks").value == "")
			sErrors = sErrors + "\nMissing Remarks";
			
		if(document.all("hdnDispatchMode").value=="2")
		{
		if(document.all("txtCourier").value == "")
			sErrors = sErrors + "\nMissing Courier Code";

		var ConsignError =0;	
		for (var i=0;i<document.all.length;i++)
		{
			var e=document.all(i);
			if ((e.title == "CONSIGNMENT NO") && (e.value==""))
			{
				ConsignError = (ConsignError + 1 ) * 1;
			}
		}
			//if(ConsignError != 0)
		//	sErrors = sErrors + "\nMissing Consignment No";
		}
			var BusinessDate = window.parent.frames("Header").document.all('lblCDSLBusinessDate').innerText;
			var DispDate = document.all("txtDispatchDate").value;
			if((!ValidateDate(DispDate)) || (DispDate == "dd/mm/yyyy"))
				sErrors = sErrors + "\n" + "Invalid Dispatch Date";
			else
			{
			if(!compareDates(DispDate,BusinessDate))
				sErrors = sErrors + "\n" + "Invalid Dispatch Date, must not be greater than business date";
			}			
		if(sErrors == "")
		{
			if(opflag=='Pg')
				RemoveDrnSelectionOnSubmit();
			return true;
		}
		else
		{
			alert(sErrors);
			return false;
		}
	}
	
	function RemoveDrnSelectionOnSubmit()
	{
	var DrnValues = document.all;
			var SelectionList = document.all("txtSelectionList").value;
			
			for(i=0;i<DrnValues.length;i++)
			{
				if(DrnValues[i].name == "DRN")
				{
					var s = DrnValues[i].innerText;
					var ss = s.split("; ");
					for(j=0;j<ss.length;j++)
					{
						SelectionList = SelectionList.replace(ss[j]+",","");
					}
				}
			}
			document.all("txtSelectionList").value = SelectionList;
	}		
	
	function lstDispatchMode_onchange()
	{
	
	var DispatchMode = document.all("lstDispatchMode").value;
	document.all("hdnDispatchMode").value = DispatchMode;
		if(DispatchMode == '2')
		{		
		document.all("pnlCourierAddress").style.display="inline"
		  
			for (i=0;i<document.all.length;i++)
			{
				var e=document.all(i);
				if (e.title == "CONSIGNMENT NO")
				{
				e.value="";
				e.disabled=false;
				}
			}
		}
		else
		{
		document.all("pnlCourierAddress").style.display="none"
		document.all("txtCourier").value = ""; 
		document.all("txtCourierName").value = ""; 

			for (i=0;i<document.all.length;i++)
			{
				var e=document.all(i);
				if (e.title == "CONSIGNMENT NO")
				{
				e.value="xx";
				e.disabled="disabled";
				}

			}
		}
	}
	function setFormTarget()
	{	
		document.forms[0].target="Rpt";	
	}
	function today_date() {
	    var today = new Date();
	    var dd = today.getDate();
	    var mm = today.getMonth() + 1; //January is 0!

	    var yyyy = today.getFullYear();
	    if (dd < 10) {
	        dd = '0' + dd
	    }
	    if (mm < 10) {
	        mm = '0' + mm
	    }
	    var today = dd + '/' + mm + '/' + yyyy;
	    return today;


	}
	//function settodate()
	//{
	//    var docType = document.all("lstDocumentType").value;
	    
	    
	//    if (docType == "30" && document.getElementById("txtModifiedFromdate").value != "dd/mm/yyyy" && document.getElementById("txtModifiedFromdate").value.length == 10) {
	//            var dt = document.getElementById("txtModifiedFromdate").value.replace("/", "-").replace("/", "-");
	//            var todate = new Date(FormatDate(dt));
	//            todate.setDate(todate.getDate());

	//            document.all("txtModifiedTodate").value = todate.getDate() + "/" + (todate.getMonth() + 1) + "/" + todate.getFullYear();
	//            document.all("txtModifiedTodate").disabled = false;
	           
	//    }
	//    else
	//    {
	//        document.all("txtModifiedTodate").disabled = false;
	       
	//    }
	//    return (document.all("txtModifiedTodate").value);
	    

	//}
	function FormatDate(mdate) {

	    if (mdate.length != 0) {
	        var chunks = mdate.split('-');
	        var formattedDate = chunks[1] + '-' + chunks[0] + '-' + chunks[2];
	        return formattedDate;
	    }
	    else
	        return ""
	}
	

		</script>
	</HEAD>
	<body onload="InitializeMenuArea();addhandlers(document.all);body_onload()">
		<DIV style="Z-INDEX: 1; LEFT: 50px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 5px">
			<form id="DTS_DEMAT" method="post" runat="server">
				<TABLE id="Table1" border="0" cellSpacing="0" cellPadding="0" width="100%">
					<TR>
						<TD style="HEIGHT: 10px"><asp:label id="lblTitle" runat="server" CssClass="PageTitle" Width="334px">Document Tracking System</asp:label></TD>
					</TR>
					<TR>
						<TD><asp:label id="lblMessage" runat="server" ForeColor="Red" WIDTH="449px"></asp:label><INPUT style="WIDTH: 18px; HEIGHT: 19px" id="hdnFilterFlag" size="1" type="hidden" name="Hidden1"
								runat="server"> <INPUT style="WIDTH: 18px; HEIGHT: 19px" id="hdnDematDispatch" size="1" type="hidden" name="hdnDematDispatch"
								runat="server"> <INPUT style="WIDTH: 18px; HEIGHT: 19px" id="hdnDematDispatchAddress" size="1" type="hidden"
								name="hdnDematDispatch" runat="server">&nbsp; <INPUT style="WIDTH: 25px; HEIGHT: 19px" id="hdnPanel" size="1" type="hidden" name="hdnDematDispatch"
								runat="server"></TD>
					</TR>
					<TR id="pnlHeader">
						<TD>
							<table style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; BORDER-BOTTOM: 1px solid"
								border="0" width="100%">
								<tr>
									<td style="HEIGHT: 42px" width="15%">Document Type</td>
									<td style="HEIGHT: 42px" width="35%"><SELECT style="WIDTH: 270px" id="lstDocumentType" onchange="lstDocumentType_onChange();"
											name="lstDocumentType" runat="server">
											<option selected value="0">-- Select Document Type --</option>
										</SELECT>
										<INPUT style="WIDTH: 18px; HEIGHT: 19px" id="hdnDocType" size="1" type="hidden" name="hdnDematDispatch"
											runat="server">&nbsp; <INPUT style="WIDTH: 18px; HEIGHT: 19px" id="hdnDispatchMode" size="1" type="hidden" name="hdnDematDispatch"
											runat="server">&nbsp; <INPUT style="WIDTH: 18px; HEIGHT: 19px" id="hdnCourierPin" size="1" type="hidden" name="hdnCourierPin"
											runat="server">
									</td>
									<TD style="HEIGHT: 42px" width="12%">Remarks</TD>
									<TD style="HEIGHT: 42px" width="45%"><INPUT style="WIDTH: 260px; HEIGHT: 20px" id="txtRemarks" class="inputtext" maxLength="50"
											name="txtRemarks" runat="server"><FONT color="red">*</FONT>
									</TD>
								</tr>
								<tr>
									<TD>Dispatch Mode</TD>
									<TD><SELECT style="WIDTH: 145px" id="lstDispatchMode" onchange="lstDispatchMode_onchange()"
											name="Select1" runat="server"></SELECT>
										<span style="DISPLAY: none" id="pnlCCtoClient">CC to Client <INPUT id="chkCCtoClient" type="checkbox" name="Checkbox1" runat="server"></span>
									</TD>
									<td colSpan="2">
										<TABLE style="BORDER-RIGHT: 1px; BORDER-TOP: 1px; DISPLAY: none; BORDER-LEFT: 1px; BORDER-BOTTOM: 1px"
											id="pnlCourierAddress" border="0" cellSpacing="0" cellPadding="0" width="100%">
											<TR>
												<TD>
													<TABLE id="Table2" border="0" cellSpacing="0" cellPadding="0" width="100%">
														<TR>
															<TD style="WIDTH: 24%">Courier Code</TD>
															<TD><INPUT onblur="return getCourierDetails(document.all('txtCourier').value);" style="WIDTH: 62px; HEIGHT: 20px"
																	id="txtCourier" class="InputText" maxLength="8" size="5" name="Text1" runat="server">
																<INPUT style="WIDTH: 166px; HEIGHT: 20px" id="txtCourierName" class="InputText" readOnly
																	maxLength="10" size="22" name="Text1" runat="server">&nbsp; <INPUT style="WIDTH: 20px; HEIGHT: 20px" id="cmdSearchCourier" class="InputButton" onclick="cmdSearchCourier_onclick();"
																	value="..." type="button" name="cmdSearchFormatIds"><FONT color="red">*</FONT>
															</TD>
														</TR>
													</TABLE>
													&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
													<INPUT id="chkUseCourierMap" type="checkbox" name="Checkbox1" runat="server">&nbsp;Use 
													Courier Mapping
												</TD>
											</TR>
										</TABLE>
									</td>
								</tr>
								<TR>
									<TD>Dispatch Date</TD>
									<TD><INPUT style="WIDTH: 80px; HEIGHT: 20px" id="txtDispatchDate" class="InputText" tabIndex="0"
											value="dd/mm/yyyy" maxLength="10" size="8" name="txtDispatchDate" runat="server">
									</TD>
									<TD colSpan="2">No. of Record(s) Selected :&nbsp; <INPUT style="VERTICAL-ALIGN: baseline; WIDTH: 216px; BORDER-TOP-STYLE: none; BORDER-RIGHT-STYLE: none; BORDER-LEFT-STYLE: none; HEIGHT: 16px; BACKGROUND-COLOR: transparent; BORDER-BOTTOM-STYLE: none"
											id="txtNoOfRecSelected" class="InputText" value="0" readOnly maxLength="10" size="30" name="Text1" runat="server"></TD>
								</TR>
							</table>
						</TD>
					</TR>
					<TR>
						<td width="100%"><INPUT style="DISPLAY: none; WIDTH: 70px; HEIGHT: 19px" id="txtSelectionList" size="6"
								name="Text1" runat="server"> <INPUT style="DISPLAY: none; WIDTH: 29px; HEIGHT: 19px" id="txtRegistrarCode" size="1"
								name="Text1" runat="server">&nbsp;
						</td>
					</TR>
					<TR style="DISPLAY: none" id="pnlFilter" height="220">
						<TD>
							<TABLE id="Table7" border="0" cellSpacing="0" cellPadding="0" width="100%">
								<TR height="220" vAlign="top">
									<TD>
										<TABLE style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; DISPLAY: none; BORDER-LEFT: 1px solid; BORDER-BOTTOM: 1px solid"
											id="pnlFilterDematRequest" border="0" cellSpacing="1" cellPadding="1" width="100%">
											<TR>
												<TD colSpan="6"><b><asp:label id="lblDematRemat" runat="server" Width="200px" Font-Bold="True"></asp:label></b></TD>
											</TR>
											<TR>
												<TD style="WIDTH: 195px">ISIN</TD>
												<TD><INPUT style="HEIGHT: 20px" id="txtSearchIsin" class="InputText" maxLength="12" name="Text6"
														runat="server">&nbsp;<BUTTON style="WIDTH: 20px; HEIGHT: 20px" id="cmdSearchISIN" class="InputButton" onclick="cmdSearchISIN_Onclick('DematReq');"
														name="cmd" runat="server" value="..." type="button">...</BUTTON></TD>
												<TD><asp:label id="lblRegistrar" runat="server" Width="100px"></asp:label></TD>
												<TD><INPUT style="HEIGHT: 20px" id="txtSearchRegistrarCode" class="InputText" maxLength="8"
														name="Text7" runat="server">&nbsp;</TD>
												<td></td>
												<TD>&nbsp;</TD>
											</TR>
											<TR style="DISPLAY: none">
												<TD style="WIDTH: 195px">Location
												</TD>
												<TD><INPUT style="HEIGHT: 20px" id="txtSearchLocationId" class="InputText" maxLength="50" name="txtSearchLocationId"
														runat="server">&nbsp;<BUTTON style="WIDTH: 20px; HEIGHT: 20px" id="cmdSearchLocations" class="InputButton" onclick="cmdSearchLocations_onclick();"
														name="cmdSaveBtn" runat="server" type="button">...</BUTTON></TD>
												<TD>Batch No</TD>
												<TD><INPUT style="HEIGHT: 20px" id="txtBatchNo" class="InputText" maxLength="10" name="Text9"
														runat="server"></TD>
												<TD rowSpan="6"></TD>
												<TD></TD>
											</TR>
											<TR>
												<TD style="WIDTH: 195px">Instruction Id From</TD>
												<TD><INPUT style="HEIGHT: 20px" id="txtSearchFromInstId" class="InputText" onchange="CopyTo(this.value,'txtSearchToInstId')"
														maxLength="14" name="Text2" runat="server"></TD>
												<TD>To</TD>
												<TD><INPUT style="HEIGHT: 20px" id="txtSearchToInstId" class="InputText" maxLength="14" name="Text5"
														runat="server"></TD>
												<TD></TD>
											</TR>
											<TR>
												<TD style="WIDTH: 195px">Client Id From</TD>
												<TD><INPUT style="WIDTH: 59px; HEIGHT: 20px" id="txtDpId1" class="InputText" readOnly maxLength="8"
														size="4" name="txtDpId1" runat="server"><INPUT style="WIDTH: 76px; HEIGHT: 20px" id="txtSearchFromClientId" class="InputText" onchange="addZerosToLeft(this);CopyTo(this.value,'txtSearchToClientId');"
														maxLength="8" size="7" name="Text8" runat="server">&nbsp;<BUTTON style="WIDTH: 20px; HEIGHT: 20px" id="cmdDemReqFClient" class="InputButton" onclick="cmdSearchClient_OnClick('DEMATREQ_FROM');"
														name="cmdDemReqFClient" runat="server" value="..." type="button">...</BUTTON></TD>
												<TD>To</TD>
												<TD><INPUT style="WIDTH: 59px; HEIGHT: 20px" id="txtDpId2" class="InputText" readOnly maxLength="8"
														size="4" name="txtDpId2" runat="server"><INPUT style="WIDTH: 75px; HEIGHT: 20px" id="txtSearchToClientId" class="InputText" maxLength="8"
														size="7" name="Text8" runat="server">&nbsp;<BUTTON style="WIDTH: 20px; HEIGHT: 20px" id="cmdDemReqTClient" class="InputButton" onclick="cmdSearchClient_OnClick('DEMATREQ_TO');"
														name="cmdDemReqFClient" runat="server" value="..." type="button">...</BUTTON></TD>
												<TD></TD>
											</TR>
											<TR>
												<TD style="WIDTH: 195px"><asp:label id="lblDRNRRN" runat="server" Width="150px"></asp:label></TD>
												<TD><INPUT style="HEIGHT: 20px" id="txtSearchFromDrn" class="InputText" onchange="CopyTo(this.value,'txtSearchToDrn')"
														maxLength="9" name="Text1" runat="server"></TD>
												<TD>To</TD>
												<TD><INPUT style="HEIGHT: 20px" id="txtSearchToDrn" class="InputText" maxLength="9" name="Text1"
														runat="server"></TD>
												<TD></TD>
											</TR>
											<TR>
												<TD style="WIDTH: 195px">From Entry Date
												</TD>
												<TD><INPUT style="WIDTH: 82px; HEIGHT: 20px" id="txtSearchFromDate" class="InputText" value="dd/mm/yyyy"
														maxLength="10" size="8" name="Text3" runat="server"></TD>
												<TD>To</TD>
												<TD><INPUT style="WIDTH: 82px; HEIGHT: 20px" id="txtSearchToDate" class="InputText" value="dd/mm/yyyy"
														maxLength="10" name="Text4" runat="server"></TD>
												<TD align="right"></TD>
											</TR>
											<TR>
												<TD style="WIDTH: 195px; HEIGHT: 16px">From Batch No</TD>
												<TD style="HEIGHT: 16px"><INPUT style="HEIGHT: 20px" id="txtSearchFromBatchNo" class="InputText" onchange="CopyTo(this.value,'txtSearchToBatchNo')"
														maxLength="6" name="txtSearchFromBatchNo" runat="server"></TD>
												<TD style="HEIGHT: 16px">To</TD>
												<TD style="HEIGHT: 16px"><INPUT style="HEIGHT: 20px" id="txtSearchToBatchNo" class="InputText" maxLength="6" name="txtSearchToBatchNo"
														runat="server"></TD>
												<TD style="HEIGHT: 16px" align="right"></TD>
											</TR>
											<TR>
												<TD style="WIDTH: 195px"><asp:label id="lblPinCode" runat="server" Width="100px"></asp:label></TD>
												<TD><INPUT style="HEIGHT: 20px" id="txtSearchPinCode" class="InputText" maxLength="6" name="txtSearchPinCode"
														runat="server"></TD>
												<TD></TD>
												<TD></TD>
												<TD align="right"></TD>
											</TR>
										</TABLE>
										<TABLE style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; DISPLAY: none; BORDER-LEFT: 1px solid; BORDER-BOTTOM: 1px solid"
											id="pnlFilterDematRejections" border="0" cellSpacing="1" cellPadding="1" width="100%">
											<TR>
												<TD colSpan="6"><b><asp:label id="lblRejection" runat="server" Width="400px" Font-Bold="True"></asp:label></b></TD>
											</TR>
											<TR>
												<td width="20%">Branch
												</td>
												<td><INPUT style="HEIGHT: 20px" id="txtBranch_Code" class="InputText" maxLength="2" size="10"
														name="txtBranch_Code" runat="server">&nbsp;<INPUT style="WIDTH: 20px; HEIGHT: 20px" id="cmdBranch_Code" class="inputbutton" onclick="cmdBranch_Code_onclick();"
														value="..." type="button" name="cmdBranch_Code"></td>
												<td width="15%">Location Id</td>
												<td><INPUT style="HEIGHT: 20px" id="txtLocation_Id" class="InputText" tabIndex="6" maxLength="6"
														size="10" name="txtLocation_Id" runat="server">&nbsp;<BUTTON style="WIDTH: 20px; HEIGHT: 20px" id="cmdSearchLocation_Id" class="InputButton"
														onclick="cmdSearchLocation_Id_onclick();" name="cmdSearchLocation_Id" runat="server" type="button">...</BUTTON></td>
												<td></td>
												<td></td>
											</TR>
											<TR>
												<TD style="WIDTH: 120px" width="120">Client Id From</TD>
												<TD width="20%"><INPUT style="WIDTH: 59px; HEIGHT: 20px" id="txtDmtRej_DpId1" class="InputText" readOnly
														maxLength="8" size="4" name="txtDmtRej_DpId1" runat="server"><INPUT style="WIDTH: 75px; HEIGHT: 20px" id="txtDmtRej_FromClientId" class="InputText"
														onchange="addZerosToLeft(this);CopyTo(this.value,'txtDmtRej_ToClientId')" maxLength="8" size="7" name="txtSearchLocationId" runat="server">&nbsp;<BUTTON style="WIDTH: 20px; HEIGHT: 20px" id="cmdRejFClient" class="InputButton" onclick="cmdSearchClient_OnClick('REJ_FROM');"
														name="cmdRejFClient" runat="server" value="..." type="button">...</BUTTON></TD>
												<TD width="5%">To</TD>
												<TD width="20%"><INPUT style="WIDTH: 59px; HEIGHT: 20px" id="txtDmtRej_DpId2" class="InputText" readOnly
														maxLength="8" size="4" name="txtDmtRej_DpId2" runat="server"><INPUT style="WIDTH: 75px; HEIGHT: 20px" id="txtDmtRej_ToClientId" class="InputText" maxLength="8"
														size="7" name="Text7" runat="server">&nbsp;<BUTTON style="WIDTH: 20px; HEIGHT: 20px" id="cmdRejTClient" class="InputButton" onclick="cmdSearchClient_OnClick('REJ_TO');"
														name="cmdRejTClient" runat="server" value="..." type="button">...</BUTTON></TD>
												<TD></TD>
												<TD></TD>
											</TR>
											<TR>
												<TD style="WIDTH: 120px"><asp:label id="lblDRN" Text="DRN" Runat="server"></asp:label></TD>
												<TD><INPUT style="HEIGHT: 20px" id="txtDmtRej_FromDrn" class="InputText" onchange="CopyTo(this.value,'txtDmtRej_ToDrn')"
														maxLength="9" name="Text1" runat="server"></TD>
												<TD>To</TD>
												<TD><INPUT style="HEIGHT: 20px" id="txtDmtRej_ToDrn" class="InputText" maxLength="9" name="Text6"
														runat="server"></TD>
												<TD></TD>
												<TD></TD>
											</TR>
											<TR>
												<TD style="WIDTH: 120px">Instruction Id From</TD>
												<TD><INPUT style="HEIGHT: 20px" id="txtDmtRej_FromInstId" class="InputText" onchange="CopyTo(this.value,'txtDmtRej_ToInstId')"
														maxLength="14" name="Text2" runat="server"></TD>
												<TD>To</TD>
												<TD><INPUT style="HEIGHT: 20px" id="txtDmtRej_ToInstId" class="InputText" maxLength="14" name="Text5"
														runat="server"></TD>
												<TD></TD>
												<TD></TD>
											</TR>
											<TR>
												<TD style="WIDTH: 120px">Rejection Date From
												</TD>
												<TD><INPUT style="WIDTH: 82px; HEIGHT: 20px" id="txtDmtRej_FromDate" class="InputText" value="dd/mm/yyyy"
														maxLength="10" name="Text3" runat="server"></TD>
												<TD>To</TD>
												<TD><INPUT style="WIDTH: 82px; HEIGHT: 20px" id="txtDmtRej_ToDate" class="InputText" value="dd/mm/yyyy"
														maxLength="10" name="Text4" runat="server"></TD>
												<TD></TD>
												<TD align="right"></TD>
											</TR>
										</TABLE>
										<TABLE style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; DISPLAY: none; BORDER-LEFT: 1px solid; BORDER-BOTTOM: 1px solid"
											id="pnlFilterFollowup" border="0" cellSpacing="1" cellPadding="1" width="100%">
											<TR>
												<TD colSpan="6"><b>Follow up Letters</b></TD>
											</TR>
											<TR>
												<TD style="WIDTH: 120px" width="120">ISIN</TD>
												<TD width="20%"><INPUT style="HEIGHT: 20px" id="txtFollowUp_ISIN" class="InputText" maxLength="12" name="Text7"
														runat="server">&nbsp;<BUTTON style="WIDTH: 20px; HEIGHT: 20px" id="cmdSearchFollowUpIsin" class="InputButton"
														onclick="cmdSearchISIN_Onclick('FollowUp');" name="cmd" runat="server" value="..." type="button">...</BUTTON></TD>
												<TD width="10%">Registrar</TD>
												<TD width="20%"><INPUT style="HEIGHT: 20px" id="txtFollowUp_Registrar" class="InputText" maxLength="8"
														name="txtSearchLocationId" runat="server"></TD>
												<TD></TD>
												<TD></TD>
											</TR>
											<TR>
												<TD style="WIDTH: 120px"><asp:label id="lblFollowupDRNRRN" runat="server"></asp:label></TD>
												<TD><INPUT style="HEIGHT: 20px" id="txtFollowUp_FromDrn" class="InputText" onchange="CopyTo(this.value,'txtFollowUp_ToDrn')"
														maxLength="9" name="Text1" runat="server"></TD>
												<TD>To</TD>
												<TD><INPUT style="HEIGHT: 20px" id="txtFollowUp_ToDrn" class="InputText" maxLength="9" name="Text6"
														runat="server"></TD>
												<TD></TD>
												<TD></TD>
											</TR>
											<TR>
												<TD style="WIDTH: 120px">Client Id</TD>
												<TD><INPUT style="WIDTH: 59px; HEIGHT: 20px" id="txtFollowUp_DpId1" class="InputText" readOnly
														maxLength="8" size="4" name="txtFollowUp_DpId1" runat="server"><INPUT style="WIDTH: 75px; HEIGHT: 20px" id="txtFollowUp_FromClientId" class="InputText"
														onchange="addZerosToLeft(this);CopyTo(this.value,'txtFollowUp_ToClientId')" maxLength="8" size="7" name="Text1" runat="server">&nbsp;<BUTTON style="WIDTH: 20px; HEIGHT: 20px" id="cmdFollowUpFClient" class="InputButton" onclick="cmdSearchClient_OnClick('FOLLOWUP_FROM');"
														name="cmdFollowUpFClient" runat="server" value="..." type="button">...</BUTTON></TD>
												<TD>To</TD>
												<TD><INPUT style="WIDTH: 59px; HEIGHT: 20px" id="txtFollowUp_DpId2" class="InputText" readOnly
														maxLength="8" size="4" name="txtFollowUp_DpId2" runat="server"><INPUT style="WIDTH: 74px; HEIGHT: 20px" id="txtFollowUp_ToClientId" class="InputText"
														maxLength="8" size="7" name="Text6" runat="server">&nbsp;<BUTTON style="WIDTH: 20px; HEIGHT: 20px" id="cmdFollowUpTClient" class="InputButton" onclick="cmdSearchClient_OnClick('FOLLOWUP_TO');"
														name="cmdFollowUpTClient" runat="server" value="..." type="button">...</BUTTON></TD>
												<TD></TD>
												<TD></TD>
											</TR>
											<TR>
												<TD style="WIDTH: 120px">Instruction Id From</TD>
												<TD><INPUT style="HEIGHT: 20px" id="txtFollowUp_FromInstId" class="InputText" onchange="CopyTo(this.value,'txtFollowUp_ToInstId')"
														maxLength="14" name="Text2" runat="server"></TD>
												<TD>To</TD>
												<TD><INPUT style="HEIGHT: 20px" id="txtFollowUp_ToInstId" class="InputText" maxLength="14"
														name="Text5" runat="server"></TD>
												<TD></TD>
												<TD></TD>
											</TR>
											<TR>
												<TD style="WIDTH: 120px"><asp:label id="lblFollowupDRNRRNDate" runat="server"></asp:label></TD>
												<TD><INPUT style="WIDTH: 82px; HEIGHT: 20px" id="txtFollowUp_FromDate" class="InputText" value="dd/mm/yyyy"
														maxLength="10" name="Text3" runat="server"></TD>
												<TD>To</TD>
												<TD><INPUT style="WIDTH: 82px; HEIGHT: 20px" id="txtFollowUp_ToDate" class="InputText" value="dd/mm/yyyy"
														maxLength="10" name="Text4" runat="server"></TD>
												<TD></TD>
												<TD align="right"></TD>
											</TR>
											<TR>
												<TD style="WIDTH: 120px">No. of Days Pending</TD>
												<TD><INPUT style="WIDTH: 94px; HEIGHT: 20px" id="txtFollowUp_DaysPending" class="InputText"
														maxLength="5" size="10" name="Text3" runat="server"></TD>
												<TD>Reminder</TD>
												<TD><INPUT style="WIDTH: 94px; HEIGHT: 20px" id="txtFollowUp_Reminder" class="InputText" maxLength="1"
														size="10" name="Text3" runat="server"></TD>
												<TD></TD>
												<TD align="right"></TD>
											</TR>
										</TABLE>
										<table style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; DISPLAY: none; BORDER-LEFT: 1px solid; BORDER-BOTTOM: 1px solid"
											id="pnlDispIntimation" border="0" cellSpacing="1" cellPadding="1" width="100%">
											<tr>
												<td colSpan="4"><STRONG>Dispatch Intimation</STRONG></td>
											</tr>
											<tr>
												<td style="WIDTH: 117px">Location Id</td>
												<td><asp:textbox id="txtLocationId" runat="server" CssClass="InputText" Width="126px" Height="20px"
														MaxLength="50"></asp:textbox>&nbsp;<BUTTON style="WIDTH: 20px; HEIGHT: 20px" id="Button2" class="InputButton" onclick="cmdSearchLocations_onclick();"
														name="cmdSaveBtn" runat="server" type="button">...</BUTTON></td>
												<td></td>
												<td></td>
											</tr>
											<tr>
												<td style="WIDTH: 117px">Client Id From</td>
												<td><INPUT style="WIDTH: 80px; HEIGHT: 20px" id="txtFromClientId" class="InputText" maxLength="8"
														size="8" name="txtFromDate" runat="server">&nbsp;<BUTTON style="WIDTH: 20px; HEIGHT: 20px" id="cmdDisIntiFClient" class="InputButton" onclick="cmdSearchISIN_Onclick('DematReq');"
														name="cmdDisIntiFClient" runat="server" value="..." type="button">...</BUTTON></td>
												<td>To</td>
												<td><INPUT style="WIDTH: 80px; HEIGHT: 20px" id="txtToClientId" class="InputText" maxLength="8"
														size="8" name="txtFromDate" runat="server">&nbsp;<BUTTON style="WIDTH: 20px; HEIGHT: 20px" id="cmdDisIntiTClient" class="InputButton" onclick="cmdSearchISIN_Onclick('DematReq');"
														name="cmdDisIntiTClient" runat="server" value="..." type="button">...</BUTTON></td>
											</tr>
											<tr>
												<td style="WIDTH: 117px">Date From</td>
												<td><INPUT style="WIDTH: 80px; HEIGHT: 20px" id="txtFromDate" class="InputText" value="dd/mm/yyyy"
														maxLength="10" size="8" name="txtFromDate" runat="server"></td>
												<td>To</td>
												<td><INPUT style="WIDTH: 81px; HEIGHT: 20px" id="txtToDate" class="InputText" value="dd/mm/yyyy"
														maxLength="10" size="8" name="txtToDate" runat="server"></td>
											</tr>
											<tr>
												<td style="WIDTH: 117px">Inward No From</td>
												<td><INPUT style="WIDTH: 80px; HEIGHT: 20px" id="txtInwardFrom" class="InputText" maxLength="8"
														size="8" name="txtInwardFrom" runat="server"></td>
												<td>To</td>
												<td><INPUT style="WIDTH: 80px; HEIGHT: 20px" id="txtInwardTo" class="InputText" maxLength="8"
														size="8" name="txtInwardTo" runat="server"></td>
											</tr>
										</table>
										<TABLE style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; DISPLAY: none; BORDER-LEFT: 1px solid; WIDTH: 464px; BORDER-BOTTOM: 1px solid; HEIGHT: 93px"
											id="pnlAcctRejection" width="464">
											<TR>
												<TD width="3%" colSpan="4"><STRONG>Account Rejection</STRONG></TD>
											</TR>
											<TR>
												<TD style="WIDTH: 123px">Branch</TD>
												<TD colSpan="3"><INPUT style="WIDTH: 80px; HEIGHT: 20px" id="txtAcctRejBranch" class="InputText" maxLength="2"
														size="8" name="txtAcctRejBranch" runat="server">&nbsp;<INPUT style="WIDTH: 20px; HEIGHT: 20px" id="cmdSearchBranch" class="inputbutton" onclick="cmdSearchBranch_onclick();"
														value="..." type="button" name="cmdSearchBranch">
												</TD>
											</TR>
											<TR>
												<TD style="WIDTH: 123px">Acct Id</TD>
												<TD><INPUT style="WIDTH: 107px; HEIGHT: 20px" id="txtFromAcctId" class="inputtext" onchange="CopyTo(this.value,'txtToAcctId')"
														maxLength="14" size="12" name="txtFromAcctId" runat="server"></TD>
												<TD>To</TD>
												<TD><INPUT style="WIDTH: 107px; HEIGHT: 20px" id="txtToAcctId" class="inputtext" maxLength="14"
														size="11" name="txtToAcctId" runat="server">
												</TD>
											</TR>
											<TR>
												<TD style="WIDTH: 123px">Account Entry Date From</TD>
												<TD><INPUT style="WIDTH: 80px; HEIGHT: 20px" id="txtAcctRejFromDate" class="inputtext" value="dd/mm/yyyy"
														maxLength="10" size="8" name="txtAcctRejFromDate" runat="server"></TD>
												<TD>To</TD>
												<TD><INPUT style="WIDTH: 80px; HEIGHT: 20px" id="txtAcctRejToDate" class="inputtext" value="dd/mm/yyyy"
														maxLength="10" size="8" name="Text1" runat="server">&nbsp; <INPUT style="WIDTH: 11px; HEIGHT: 19px" id="hdnSessionUserId" size="1" type="hidden" name="hdnSessionUserId"
														runat="server"></TD>
											</TR>
										</TABLE>
										<TABLE style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; WIDTH: 376px; BORDER-BOTTOM: 1px solid; HEIGHT: 86px"
											id="pnlInstrRejection">
											<TR>
												<TD colSpan="4"><asp:label id="lblInstructionRejection" runat="server" Font-Bold="True" Font-Size="8.5pt">Instruction Rejection</asp:label></TD>
											</TR>
											<TR>
												<TD style="WIDTH: 116px">Branch&nbsp;</TD>
												<TD colSpan="3"><INPUT style="WIDTH: 80px; HEIGHT: 20px" id="txtInstRejBranch" class="InputText" maxLength="2"
														size="8" name="txtInstRejBranch" runat="server">&nbsp;<INPUT style="WIDTH: 20px; HEIGHT: 20px" id="Button3" class="inputbutton" onclick="cmdSearchBranch_onclick();"
														value="..." type="button" name="Button3"></TD>
											</TR>
											<TR>
												<TD style="WIDTH: 116px">Instruction</TD>
												<TD colSpan="3"><SELECT style="WIDTH: 203px" id="lstInstructionType" name="Select1" runat="server"></SELECT></TD>
											</TR>
											<TR>
												<TD style="WIDTH: 116px">Entry Date From</TD>
												<TD><INPUT style="WIDTH: 80px; HEIGHT: 20px" id="txtInstrRejFromDate" class="inputtext" value="dd/mm/yyyy"
														maxLength="10" name="txtInstrRejFromDate" runat="server">&nbsp;
												</TD>
												<TD>To</TD>
												<TD><INPUT style="WIDTH: 80px; HEIGHT: 20px" id="txtInstrRejToDate" class="inputtext" value="dd/mm/yyyy"
														maxLength="10" name="txtInstrRejToDate" runat="server">&nbsp;
												</TD>
											</TR>
										</TABLE>
										<TABLE style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; DISPLAY: none; BORDER-LEFT: 1px solid; WIDTH: 541px; BORDER-BOTTOM: 1px solid; HEIGHT: 128px"
											id="pnlSlipBookDispatch" border="0" cellSpacing="1" cellPadding="1" width="541">
											<TR>
												<TD colSpan="6"><B>
												<asp:label id="lblDispatchSlipBook" Runat="server" Font-Bold="True" Font-Size="8.5pt">Dispatch Slip Books</asp:label></B></TD>

											</TR>
											<TR>
												<TD width="20%">Instruction Type</TD>
												<TD><SELECT style="WIDTH: 167px" id="lstInstructionCode" name="lstInstructionCode" runat="server"></SELECT></TD>
												<TD style="WIDTH: 148px">Type of Issuance</TD>
												<TD><SELECT style="WIDTH: 130px" id="lstDispIssueType" name="lstDispIssueType" runat="server">
														<OPTION selected value="ALL">Both</OPTION>
														<OPTION value="N">New</OPTION>
														<OPTION value="M">Requisition</OPTION>
														<%--Previously it was Modification--%>
													</SELECT></TD>
											</TR>
											<TR>
												<TD><asp:label id="lblSlipSeries" runat="server" Width="104px">Slip Series</asp:label></TD>
												<TD colSpan="5"><INPUT style="WIDTH: 72px; HEIGHT: 20px" id="txtSlipDispatch_SlipSeries" class="InputText"
														onchange="CopyTo(this.value,'txtDmtRej_ToInstId')" maxLength="10" size="6" name="txtSlipDispatch_SlipSeries"
														runat="server"><INPUT style="WIDTH: 72px; HEIGHT: 20px" id="txtSlipDispatch_FromSlipNo" class="InputText"
														onchange="CopyTo(this.value,'txtDmtRej_ToDrn')" maxLength="10" name="txtSlipDispatch_FromSlipNo" runat="server">&nbsp;To
													<INPUT style="WIDTH: 72px; HEIGHT: 20px" id="txtSlipDispatch_ToSlipNo" class="InputText"
														maxLength="10" name="txtSlipDispatch_ToSlipNo" runat="server"></TD>
											</TR>
											<TR>
												<TD>Client Id From</TD>
												<TD style="WIDTH: 154px"><INPUT style="WIDTH: 62px; HEIGHT: 20px" id="txtFDispDPId" class="InputText" readOnly maxLength="8"
														size="4" name="txtFDispDPId" runat="server"><INPUT style="WIDTH: 65px; HEIGHT: 20px" id="txtSlipDispatch_FromClientId" class="InputText"
														onchange=" addZerosToLeft(this);CopyTo(this.value,'txtSlipDispatch_ToClientId');" maxLength="8" size="9" name="txtSlipDispatch_FromClientId"
														runat="server">&nbsp;<INPUT style="WIDTH: 20px; HEIGHT: 20px" id="cmdDispSlipFClient" class="inputbutton" onclick="cmdSearchClient_OnClick('DISSLIP_FROM');"
														value="..." type="button" name="cmdDispSlipFClient" runat="server"></TD>
												<TD style="WIDTH: 148px">To</TD>
												<TD><INPUT style="WIDTH: 62px; HEIGHT: 20px" id="txtTDispDPId" class="InputText" readOnly maxLength="8"
														size="4" name="txtTDispDPId" runat="server"><INPUT style="WIDTH: 65px; HEIGHT: 20px" id="txtSlipDispatch_ToClientId" class="InputText"
														maxLength="8" size="6" name="txtSlipDispatch_ToClientId" runat="server">&nbsp;<INPUT style="WIDTH: 20px; HEIGHT: 20px" id="cmdDispSlipTClient" class="inputbutton" onclick="cmdSearchClient_OnClick('DISSLIP_TO')"
														value="..." type="button" name="cmdDispSlipTClient" runat="server"></TD>
												<TD></TD>
												<TD></TD>
											</TR>
											<TR>
												<TD>LocationId</TD>
												<TD colSpan="4"><INPUT style="WIDTH: 64px; HEIGHT: 20px" id="txtSlipDispatch_LocationId" class="InputText"
														maxLength="6" size="5" name="txtSlipDispatch_LocationId" runat="server">&nbsp;<INPUT style="WIDTH: 20px; HEIGHT: 20px" id="cmdLocationSearch" class="inputbutton" onclick="cmdSearchDispatchLocations_onclick()"
														value="..." type="button" name="cmdSearchLocations" runat="server"></TD>
												<TD></TD>
											</TR>
											<TR>
												<TD><asp:label id="lblSlipBookIssueOn" runat="server" Width="104px">Issued On From</asp:label>
												</TD>
												<TD style="WIDTH: 200px"><INPUT style="WIDTH: 82px; HEIGHT: 20px" id="txtSlipDispatch_IssuedOnFrom" class="InputText"
														value="dd/mm/yyyy" maxLength="10" name="txtSlipDispatch_IssuedOnFrom" runat="server"><FONT color="red">*</FONT></TD>
												<TD style="WIDTH: 148px">To</TD>
												<TD><INPUT style="WIDTH: 82px; HEIGHT: 20px" id="txtSlipDispatch_IssuedOnTo" class="InputText"
														value="dd/mm/yyyy" maxLength="10" name="txtSlipDispatch_IssuedOnTo" runat="server"><FONT color="red">*</FONT></TD>
												<TD></TD>
												<TD align="right"></TD>
											</TR>
										</TABLE>
										<TABLE style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; DISPLAY: none; BORDER-LEFT: 1px solid; BORDER-BOTTOM: 1px solid; HEIGHT: 89px"
											id="pnlClientModiFicationLetter" width="60%" runat="server">
											<TR>
												<TD style="HEIGHT: 21px" width="3%" colSpan="4"><STRONG>
														<P style="MARGIN-BOTTOM: 0in"><B><asp:label id="lblDocTypeHeading" runat="server" Font-Bold="True" Font-Size="8.5pt">Client Modification Letter</asp:label><asp:label id="lblWelcomeLetter" runat="server" Font-Bold="True" Font-Size="8.5pt">Welcome Letter</asp:label><asp:label id="lblClosureLetter" runat="server" Font-Bold="True" Font-Size="8.5pt">Closure Letter</asp:label></B></P>
													</STRONG>
												</TD>
											</TR>
											<TR>
												<TD width="32%">Branch</TD>
												<TD colSpan="3"><INPUT style="WIDTH: 80px; HEIGHT: 20px" id="txtModifiedClientBranch" class="InputText"
														maxLength="6" size="8" name="txtModifiedClientBranch" runat="server">&nbsp;<INPUT style="WIDTH: 20px; HEIGHT: 20px" id="cmdSearchBranchCM" class="inputbutton" onclick="cmdSearchBranch_onclick();"
														value="..." type="button" name="cmdSearchBranchCM">
												</TD>
											</TR>
											<TR>
												<TD>Client Id From</TD>
												<TD><INPUT style="WIDTH: 59px; HEIGHT: 20px" id="txtMClientDPID1" class="InputText" readOnly
														maxLength="8" size="4" name="txtMClientDPID1" runat="server"><INPUT style="WIDTH: 75px; HEIGHT: 20px" id="txtMClientIDFrom" class="InputText" onchange="addZerosToLeft(this);CopyTo(this.value,'txtMClientIDTo')"
														maxLength="8" size="7" name="Text1" runat="server">&nbsp;<INPUT style="WIDTH: 20px; HEIGHT: 20px" id="cmdAcctLetterFClient" class="inputbutton"
														onclick="cmdSearchClient_OnClick('ACCTLETTER_FROM');" value="..." type="button" name="cmdAcctLetterFClient" runat="server"></TD>
												<TD>To</TD>
												<TD><INPUT style="WIDTH: 59px; HEIGHT: 20px" id="txtMClientDPID2" class="InputText" readOnly
														maxLength="8" size="4" name="txtMClientDPID2" runat="server"><INPUT style="WIDTH: 74px; HEIGHT: 20px" id="txtMClientIDTo" class="InputText" maxLength="8"
														size="7" name="Text6" runat="server">&nbsp;<INPUT style="WIDTH: 20px; HEIGHT: 20px" id="cmdAcctLetterTClient" class="inputbutton"
														onclick="cmdSearchClient_OnClick('ACCTLETTER_TO')" value="..." type="button" name="cmdAcctLetterTClient" runat="server"></TD>
											</TR>
											<TR>
												<TD><asp:label id="lblActivationDate" runat="server" Width="104px">Date Of Activation</asp:label><asp:label id="lblModificationDate" runat="server" Width="104px">Date Of Modification</asp:label><asp:label id="lblClosureDate" runat="server" Width="104px">Date Of Closure</asp:label></TD>
												<TD><INPUT style="WIDTH: 80px; HEIGHT: 20px" id="txtModifiedFromdate" class="inputtext" value="dd/mm/yyyy"
														maxLength="10" size="8" name="txtModifiedFromdate" runat="server"></TD>
												<TD>To </TD>
												<TD><INPUT style="WIDTH: 80px; HEIGHT: 20px" id="txtModifiedTodate" class="inputtext" value="dd/mm/yyyy"
														maxLength="10" size="8" name="txtModifiedTodate" runat="server">&nbsp; <INPUT style="WIDTH: 11px; HEIGHT: 19px" id="Hidden1" size="1" type="hidden" name="hdnSessionUserId"
														runat="server"></TD>
											</TR>
										</TABLE>
									</TD>
									<td>
										<table id="pnlRegistrarCodes">
											<tr>
												<td>Registrar Code(s)</td>
											</tr>
											<TR>
												<TD><BUTTON accessKey="a" style="WIDTH: 20px; HEIGHT: 20px" id="Button1" class="InputButton"
														onclick="addRegistrarToList();" name="cmdSaveBtn" runat="server" type="button">-&gt;</BUTTON>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<BUTTON style="WIDTH: 20px; HEIGHT: 20px" id="cmdSearchRegistrar" class="InputButton" onclick="cmdSearchRegistrar_Onclick();"
														name="cmdSaveBtn" runat="server" type="button">...</BUTTON></TD>
											</TR>
											<tr>
												<td>
													<DIV style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; OVERFLOW: auto; BORDER-LEFT: 1px solid; WIDTH: 100px; BORDER-BOTTOM: 1px solid; HEIGHT: 140px"
														id="divRegistrarCodes" runat="server"></DIV>
												</td>
											</tr>
										</table>
									</td>
								</TR>
								<TR>
									<td bgColor="silver"></td>
									<TD bgColor="silver" align="right">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<INPUT accessKey="e" style="WIDTH: 90px; HEIGHT: 20px" id="cmdSearch" class="InputButton"
											onclick=" return cmdSearch_onlick(); getCourierDetails(document.all('txtCourier').value);" value="Search" type="submit" name="cmdSearch" runat="server"></TD>
								</TR>
							</TABLE>
						</TD>
					</TR>
					<TR style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; DISPLAY: none; BORDER-LEFT: 1px solid; BORDER-BOTTOM: 1px solid"
						id="pnlDispatchDetails" runat="server">
						<td>
							<TABLE id="Table4" border="0" cellSpacing="0" cellPadding="0" width="100%">
								<TR>
									<TD>&nbsp;&nbsp;</TD>
								</TR>
								<TR>
									<TD>
										<div><asp:xml id="XmlDispatchDetails" runat="server"></asp:xml></div>
									</TD>
								</TR>
								<TR>
									<TD bgColor="silver" align="right">&nbsp; <INPUT accessKey="b" style="WIDTH: 90px; HEIGHT: 20px" id="cmdBacktoFilter" class="InputButton"
											onclick="cmdBacktoFilter_onclick();" value="Back" type="button"> <INPUT accessKey="n" style="WIDTH: 90px; HEIGHT: 20px" id="cmdSend" class="InputButton"
											disabled value="Next" type="submit" name="cmdSend" runat="server">
									</TD>
								</TR>
							</TABLE>
						</td>
					</TR>
					<TR style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; DISPLAY: none; BORDER-LEFT: 1px solid; BORDER-BOTTOM: 1px solid"
						id="pnlDispatchAddress" runat="server">
						<td>
							<TABLE id="Table5" border="0" cellSpacing="1" cellPadding="1" width="100%">
								<TR id="rowTab">
									<td style="CURSOR: hand" id="Td1" class="clsTab" onclick="fnTabClick(1)" width="100%"><b>Registrar
											<INPUT accessKey="r" style="WIDTH: 0px; HEIGHT: 0px" id="cmdRegAdd" class="InputButton"
												onclick="fnTabClick(1);" value="Back" type="button" name="Button1"></b></td>
									<%--	<td class="clsTab" id="Td2" style="CURSOR: hand" onclick="fnTabClick(2)" width="20%"><b>CC 
											To Client <INPUT class="InputButton" id="cmdCcCliAdd" style="WIDTH: 0px; HEIGHT: 0px" accessKey="c"
												onclick="fnTabClick(2);" type="button" value="Back" name="Button1"></b></td>--%>
								</TR>
								<TR id="RowToAddress">
									<TD colSpan="3"><asp:xml id="XmlDispatchAddress" runat="server"></asp:xml></TD>
								</TR>
								<TR style="DISPLAY: none" id="RowCcAddress" height="220">
									<TD vAlign="top" colSpan="3"><asp:xml id="XmlCCAddress" runat="server"></asp:xml></TD>
								</TR>
								<TR>
									<TD bgColor="silver" colSpan="3" align="right"><INPUT accessKey="b" style="WIDTH: 90px; HEIGHT: 20px" id="cmdBackTodetails" class="InputButton"
											value="Back" type="submit" name="cmdSearch" runat="server">&nbsp; <INPUT accessKey="s" style="DISPLAY: none; WIDTH: 90px; HEIGHT: 20px" id="cmdDispatch"
											class="InputButton" onclick="return ValidateDispatch('Pg');" value="Send" type="submit" name="Submit1" runat="server">
										<INPUT accessKey="a" style="WIDTH: 90px; HEIGHT: 20px" id="cmdDispatchAll" class="InputButton"
											onclick="return ValidateDispatch('All');" value="Send All" type="submit" name="Submit1"
											runat="server"></TD>
								</TR>
							</TABLE>
						</td>
					</TR>
					<TR>
						<td>
							<table style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; DISPLAY: none; BORDER-LEFT: 1px solid; BORDER-BOTTOM: 1px solid"
								id="pnlGeneralCorrespondence" width="100%">
								<TR>
									<TD><b>General Correspondence </b>
										<asp:label id="lblGnrlCrsPnd" runat="server" Width="229px" Font-Bold="True" Font-Size="X-Small"></asp:label></TD>
								</TR>
								<tr>
									<td>
										<TABLE id="pnlGnrlCrspndMainFilter" border="0" cellSpacing="0" cellPadding="0" width="100%">
											<TR>
												<TD width="20%"><INPUT id="cmbNsdl" onclick="FillNsdlAddress();" value="NSDL" CHECKED type="radio" name="GnCorrespondence"
														runat="server">&nbsp;CDSL</TD>
												<TD width="20%"><INPUT id="cmbSebi" onclick="FillSebiAddress();" value="SEBI" type="radio" name="GnCorrespondence"
														runat="server">&nbsp;SEBI</TD>
												<TD width="20%"><INPUT id="cmbOtherDp" onclick="ShowGnrlCrspndFilter();GnrlCrspndTypeSelection('OtherDp');"
														value="Other DP" type="radio" name="GnCorrespondence" runat="server">&nbsp;OTHER 
													DP</TD>
												<TD width="20%"><INPUT id="cmbRegistrar" onclick="ShowGnrlCrspndFilter();GnrlCrspndTypeSelection('Registrar');"
														value="REGISTRAR" type="radio" name="GnCorrespondence" runat="server">&nbsp;REGISTRAR</TD>
												<TD width="20%"><INPUT id="cmbClient" onclick="ShowGnrlCrspndFilter();GnrlCrspndTypeSelection('Client');"
														value="CLIENT" type="radio" name="GnCorrespondence" runat="server">&nbsp;CLIENT</TD>
											</TR>
											<TR height="180" vAlign="top">
												<TD colSpan="5">
													<table>
														<tr>
															<td width="65">Consign No
															</td>
															<td><INPUT style="WIDTH: 142px; HEIGHT: 20px" id="txtConsignmentNo" class="InputText" maxLength="10"
																	size="18" name="Text1" runat="server">
															</td>
														</tr>
													</table>
													<TABLE style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; DISPLAY: none; BORDER-LEFT: 1px solid; BORDER-BOTTOM: 1px solid"
														id="pnlGnrlCrspndFilter" border="0" cellSpacing="0" cellPadding="0" width="100%">
														<TR>
															<TD width="65">Id From</TD>
															<TD><INPUT style="WIDTH: 59px; HEIGHT: 20px" id="txtGnrl_DpId1" class="InputText" readOnly
																	maxLength="8" size="4" name="txtGnrl_DpId1" runat="server"><INPUT style="WIDTH: 86px; HEIGHT: 20px" id="txtGnrl_FromClientId" class="InputText" onchange="CopyTo(this.value,'txtGnrl_ToClientId')"
																	maxLength="8" size="9" name="txtGnrl_FromClientId" runat="server"></TD>
															<TD>&nbsp;To</TD>
															<TD><INPUT style="WIDTH: 59px; HEIGHT: 20px" id="txtGnrl_DpId2" class="InputText" readOnly
																	maxLength="8" size="10" name="txtGnrl_DpId2" runat="server"><INPUT style="WIDTH: 86px; HEIGHT: 20px" id="txtGnrl_ToClientId" class="InputText" maxLength="8"
																	size="10" name="txtGnrl_ToClientId" runat="server"></TD>
															<TD vAlign="middle">&nbsp;</TD>
														</TR>
														<TR>
															<TD>Name</TD>
															<TD colSpan="3"><INPUT style="WIDTH: 219px; HEIGHT: 20px" id="txtGnrl_ClientName" class="InputText" maxLength="50"
																	size="31" name="txtGnrl_ClientName" runat="server">
															</TD>
															<TD></TD>
														</TR>
														<TR>
															<TD>Pin&nbsp;Code
															</TD>
															<TD><INPUT style="WIDTH: 94px; HEIGHT: 20px" id="txtPinCode" class="InputText" maxLength="8"
																	size="10" name="txtPinCode" runat="server"></TD>
															<TD></TD>
															<TD></TD>
															<TD vAlign="middle"></TD>
														</TR>
													</TABLE>
													<TABLE style="DISPLAY: none; HEIGHT: 170px" id="pnlNsdlSebi" border="0" cellSpacing="1"
														cellPadding="1" width="100%">
														<TR>
															<TD width="65">Code</TD>
															<TD><INPUT style="WIDTH: 92px; HEIGHT: 20px" id="txtGnrl_NSDL_SEBI_ID" class="InputText" maxLength="50"
																	size="10" name="Text3" runat="server">&nbsp;</TD>
															<TD align="right">
																<TABLE style="DISPLAY: none; WIDTH: 220px; HEIGHT: 26px" id="pnlConsignmentNo" border="0"
																	cellSpacing="0" cellPadding="0">
																	<TR>
																		<TD></TD>
																		<TD></TD>
																	</TR>
																</TABLE>
															</TD>
														</TR>
														<TR>
															<TD>Name</TD>
															<TD><INPUT style="WIDTH: 297px; HEIGHT: 20px" id="txtGnrl_NSDL_SEBI_NAME" class="InputText"
																	maxLength="50" size="44" name="Text3" runat="server"></TD>
															<TD></TD>
														</TR>
														<TR>
															<TD>Address</TD>
															<TD><INPUT style="WIDTH: 297px; HEIGHT: 20px" id="txtGnrl_NSDL_SEBI_ADDRESS1" class="InputText"
																	maxLength="50" size="44" name="Text3" runat="server"></TD>
															<TD></TD>
														</TR>
														<TR>
															<TD></TD>
															<TD><INPUT style="WIDTH: 297px; HEIGHT: 20px" id="txtGnrl_NSDL_SEBI_ADDRESS2" class="InputText"
																	maxLength="50" size="44" name="Text3" runat="server"></TD>
															<TD></TD>
														</TR>
														<TR>
															<TD></TD>
															<TD><INPUT style="WIDTH: 295px; HEIGHT: 20px" id="txtGnrl_NSDL_SEBI_ADDRESS3" class="InputText"
																	maxLength="50" size="43" name="Text3" runat="server"></TD>
															<TD></TD>
														</TR>
														<TR>
															<TD></TD>
															<TD><INPUT style="WIDTH: 295px; HEIGHT: 20px" id="txtGnrl_NSDL_SEBI_ADDRESS4" class="InputText"
																	maxLength="50" size="43" name="Text3" runat="server"></TD>
															<TD></TD>
														</TR>
														<TR>
															<TD>PIN</TD>
															<TD><INPUT style="WIDTH: 88px; HEIGHT: 20px" id="txtGnrl_NSDL_SEBI_PIN" class="InputText" maxLength="50"
																	size="9" name="Text3" runat="server"></TD>
															<TD></TD>
														</TR>
													</TABLE>
												</TD>
											</TR>
											<TR style="BACKGROUND-COLOR: silver">
												<TD colSpan="5" align="right"><INPUT accessKey="e" style="WIDTH: 90px; HEIGHT: 20px" id="cmdGnrlCorrespondence" class="InputButton"
														onclick="return validate_Nsdl_Sebi_Dispatch();" value="Search" type="submit" name="Submit1" runat="server"></TD>
											</TR>
										</TABLE>
										<TABLE style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; DISPLAY: none; BORDER-LEFT: 1px solid; BORDER-BOTTOM: 1px solid"
											id="pnlGnlrCrspndDetails" border="0" cellSpacing="0" cellPadding="0" width="100%">
											<TR>
												<TD><asp:xml id="XmlGnrlCorrespondence" runat="server"></asp:xml></TD>
											</TR>
											<TR>
												<TD bgColor="silver" align="right">&nbsp; <INPUT accessKey="b" style="WIDTH: 90px; HEIGHT: 20px" id="cmdBackGnrlCrspnd1" class="InputButton"
														onclick="cmdBacktoFilter1_onclick();" value="Back" type="button" name="Button5">&nbsp;
													<INPUT accessKey="n" style="WIDTH: 90px; HEIGHT: 20px" id="cmdGnrlCrspndSend" class="InputButton"
														disabled onclick="return ValidateSend();" value="Next" type="submit" name="cmdSend"
														runat="server"></TD>
											</TR>
										</TABLE>
									</td>
								</tr>
								<TR>
									<TD>
										<TABLE style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; DISPLAY: none; BORDER-LEFT: 1px solid; BORDER-BOTTOM: 1px solid"
											id="pnlGnlrCrspndAddress" border="0" cellSpacing="0" cellPadding="0" width="100%">
											<TR>
												<TD><asp:xml id="XmlGnrlCrspndAddress" runat="server"></asp:xml></TD>
											</TR>
											<TR>
												<TD bgColor="silver" align="right">&nbsp; <INPUT accessKey="b" style="WIDTH: 90px; HEIGHT: 20px" id="cmdBackGnrlCrspnd2" class="InputButton"
														value="Back" type="submit" name="cmdSearch" runat="server">&nbsp; <INPUT accessKey="s" style="WIDTH: 90px; HEIGHT: 20px" id="cmdGnrlCrspndFinish" class="InputButton"
														onclick="return ValidateDispatch('');" value="Send" type="submit" name="Submit1" runat="server"></TD>
											</TR>
										</TABLE>
									</TD>
								</TR>
								<TR>
									<TD></TD>
								</TR>
								<TR>
									<TD></TD>
								</TR>
							</table>
						</td>
					</TR>
					<tr>
						<td width="100%">
							<table width="100%">
								<TR style="DISPLAY: none" id="pnlNavigation" runat="server">
									<TD>
										<asp:button id="cmdFirst" accessKey="{" designtimesp="30030" runat="server" Width="24px" CssClass="InputButton"
											Text="<<" Height="20px"></asp:button><asp:button accessKey="<" id="cmdPrev" runat="server" CssClass="InputButton" Width="20px" Height="20px"
											Text="<"></asp:button>&nbsp; Page&nbsp;&nbsp;
										<asp:label id="currentpg" runat="server" Width="16px">1</asp:label>&nbsp;of&nbsp;&nbsp;
										<asp:label id="TotalPg" runat="server" Width="19px">1</asp:label>&nbsp;
										<asp:button accessKey=">" id="cmdNext" runat="server" CssClass="InputButton" Width="20px" Height="20px"
											Text=">"></asp:button>
										<asp:button id="cmdLast" accessKey="}" designtimesp="30035" runat="server" Width="20px" CssClass="InputButton"
											Text=">>" Height="20px"></asp:button>&nbsp;&nbsp;&nbsp;
									</TD>
								</TR>
								<TR style="DISPLAY: none" id="pnlNavigationTo" runat="server">
									<TD>
										<asp:button id="cmdFirstTo" accessKey="{" designtimesp="30038" runat="server" Width="20px" CssClass="InputButton"
											Text="<< <" Height="20px"></asp:button><asp:button accessKey="<" id="cmdPrevTo" runat="server" CssClass="InputButton" Width="20px"
											Height="20px" Text="<"></asp:button>&nbsp; Page&nbsp;&nbsp;
										<asp:label id="currentpgTO" runat="server" Width="16px">1</asp:label>&nbsp;of&nbsp;&nbsp;
										<asp:label id="TotalPgTo" runat="server" Width="19px">1</asp:label>&nbsp;
										<asp:button accessKey=">" id="cmdNextTo" runat="server" CssClass="InputButton" Width="20px"
											Height="20px" Text=">"></asp:button>
										<asp:button id="cmdLastTo" accessKey="}" designtimesp="30043" runat="server" Width="20px" CssClass="InputButton"
											Text=">>" Height="20px"></asp:button></TD>
								</TR>
								<TR style="DISPLAY: none" id="pnlNavigationCc" runat="server">
									<TD>
										<asp:button id="cmdFirstCC" accessKey="{" designtimesp="30046" runat="server" Width="20px" CssClass="InputButton"
											Text="<<" Height="20px"></asp:button><asp:button accessKey="<" id="cmdPrevCC" runat="server" CssClass="InputButton" Width="20px"
											Height="20px" Text="<"></asp:button>&nbsp; Page&nbsp;
										<asp:label id="currentpgCC" runat="server" Width="16px">1</asp:label>&nbsp;of&nbsp;&nbsp;
										<asp:label id="TotalPgCC" runat="server" Width="19px">1</asp:label>&nbsp;
										<asp:button accessKey=">" id="cmdNextCC" runat="server" CssClass="InputButton" Width="20px"
											Height="20px" Text=">"></asp:button>
										<asp:button id="cmdLastCC" accessKey="}" designtimesp="30051" runat="server" Width="20px" CssClass="InputButton"
											Text=">>" Height="20px"></asp:button></TD>
								</TR>
							</table>
						</td>
					</tr>
					<TR style="DISPLAY: none" id="pnlPrint">
						<TD>
							<table width="100%">
								<tr>
									<td><asp:label id="lblPrint" runat="server" Width="400px" Font-Bold="True" Font-Size="X-Small">Record Saved Successfully.</asp:label></td>
								</tr>
								<TR>
									<TD>Dispatch Nos.&nbsp;
										<asp:label id="lblCsvDispatchNos" runat="server" Width="288px"></asp:label></TD>
								</TR>
								<tr>
									<td align="right"><INPUT accessKey="v" style="DISPLAY: none; VISIBILITY: hidden; WIDTH: 90px; HEIGHT: 20px"
											id="cmdViewDispatch" class="InputButton" onclick="cmdViewDispatch_onclick()" value="View Dispatch"
											type="button" name="cmdViewDispatch"> <INPUT accessKey="l" style="DISPLAY: none; VISIBILITY: hidden; WIDTH: 90px; HEIGHT: 20px"
											id="cmdPrintLabels" class="InputButton" onclick="cmdPrintLabels_Onclick()" value="Print Lables" type="button" name="cmdPrintLabels">&nbsp;
										<INPUT accessKey="p" style="WIDTH: 90px; HEIGHT: 20px" id="cmdPrint" class="InputButton"
											value="Print" type="submit" name="cmdSearch" runat="server"> <INPUT accessKey="f" style="WIDTH: 90px; HEIGHT: 20px" id="cmdBackToMainPage" class="InputButton"
											value="Finish" type="submit" name="cmdSearch" runat="server">
									</td>
								</tr>
							</table>
						</TD>
					</TR>
				</TABLE>
			</form>
		</DIV>
		<div style="DISPLAY: none; Z-INDEX: 102; LEFT: 550px; COLOR: #ff0033; POSITION: absolute; TOP: 5px; BACKGROUND-COLOR: #ffffcc"
			id="DivToggleErros" runat="server"><span style="CURSOR: hand" id="s1" onclick="HideErrors();" runat="server"><u>Hide 
					Errors</u></span>
		</div>
		<div id="divErrors" style="DISPLAY: none; Z-INDEX: 102; LEFT: 550px; COLOR: #ff0033; POSITION: absolute; TOP: 18px; BACKGROUND-COLOR: #ffffcc"
			runat="server"></SPAN></div>
	</body>
</HTML>
