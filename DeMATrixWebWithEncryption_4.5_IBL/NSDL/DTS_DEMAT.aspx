<%@ Page language="c#" Codebehind="DTS_DEMAT.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.DTS_DEMAT" %>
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
		
	function cmdSearchClient_Onclick(ctlClientID)
	{
		var retVal; 

		retVal = window.showModalDialog("FrameBOClientHelpList.htm"); 
		if(retVal == null)
			{
				return;
			}	
			
			document.all(ctlClientID).value=retVal.ClientId;
			document.all(ctlClientID).focus();
			//document.all("txtClientName").value=retVal.FirstHolderName;
	}
		
	function chkCourierMap()	
	{
		var DispatchMode = document.all("lstDispatchMode").value;
		document.all("hdnDispatchMode").value = DispatchMode;
		if(DispatchMode == '2')
		{	
			alert(document.all("chkUseCourierMap").checked);
			if(document.all("chkUseCourierMap").checked==true)
			{
				document.all("txtCourier").disabled = true; 
				document.all("txtCourierName").disabled = true; 
				document.all("cmdSearchCourier").disabled = true; 	
				document.all("chkUseCourierMap").disabled = true; 
			}
			else
			{
				document.all("txtCourier").disabled = false; 
				document.all("txtCourierName").disabled = false; 
				document.all("cmdSearchCourier").disabled = false; 	
				document.all("chkUseCourierMap").disabled = false; 
			}
		}	
	}
	function cmdGroupSearch_onclick()
	{
	var oArg = null;
	var retVal = window.showModalDialog("FrameGroupHelpList.htm",oArg);			
	if (retVal != null)
		{	
			document.getElementById("txtGroup").value   = retVal.GroupName;
			//document.getElementById("hdnGroupId").value =  retVal.GroupId ;	
			document.getElementById("txtGroupID").value =  retVal.GroupId ;		
		}		
	}
	function getCourierDetails(courierCode)
	{
		//alert(courierCode);
		var DispatchMode = document.all("lstDispatchMode").value;
		if(DispatchMode == '2')
		{		
			if(courierCode=="")
			{
				alert("Enter Valid Courier Code");
				return false;
			}
		}
		else
		{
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
		
		try
		{
		document.all("hdnCourierPin").value=nodes2.item(0).childNodes.item(0).text;
		}
		catch(e){}
		
		document.all("txtSelectionList").value="";
		document.all("txtNoOfRecSelected").value=0;
			var DispIdRange = document.all("hdnCourierPin").value;
		var DispIds = DispIdRange.split(",");
		
		var flag=0;
		if (document.all("chkUseCourierMap").checked==true)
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
		
		function cmdPrintLabels_Onclick()
		{
		var oArg = new Object();
		var DispIdRange = document.all("lblCsvDispatchNos").innerText;
		DispIdRange = DispIdRange.replace('To',',');
		//DispIdRange = DispIdRange.replace(/\s/g, "");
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
		window.showModalDialog("FrameDispatchView.htm",oArg,sFeatures);
		}
		
		function cmdSearchBranch_onclick()
		{
		var oArg = null;
		var retVal = window.showModalDialog("FrameBranchHelpList.htm",oArg);			
		if (retVal != null)
			{				
				document.all("txtAcctRejBranch").value =retVal.BranchCode;
				document.all("txtInstRejBranch").value =retVal.BranchCode;
			}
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

		function cmdSearch_onlick()
		{
			var sErrors ="";
			var docType = document.all("lstDocumentType").value;
			
			var DispatchMode = document.all("lstDispatchMode").value;
			
			if(DispatchMode == '5')
			{
				if(docType == 5 || docType == 10 || docType == 11 || docType == 12 || docType == 13 || docType == 14 || docType == 15 || docType == 23) 
				{
					if(document.all("txtBranchCode").value.trim() == "" )
					{	
						sErrors = sErrors + "\n" + "Please enter Branch Code.";
					}
					if( document.all("txtBranch").value.trim() == "")
					{	
						sErrors = sErrors + "\n" + "Please enter proper branch code.";
					}
				}
				else
				{
					sErrors = sErrors + "\n" + "Dispatch mode Branch can to be applicable to this Document type.";
				}
			}
			if (docType == "12" || docType == "29")
			{
			    if (docType == "29") {
			        if (document.all("txtAcctRejFromDate").value.trim() == "dd/mm/yyyy" &&
				         document.all("txtAcctRejToDate").value.trim() == "dd/mm/yyyy") {
			            sErrors = sErrors + "\n" + "Enter valid Date Range.";
			        }
			        if (document.all("txtAcctRejFromDate").value.trim() != "dd/mm/yyyy" && document.all("txtAcctRejToDate").value.trim() != "dd/mm/yyyy") {
			            if ((isDate(document.all("txtAcctRejFromDate").value, 'dd/mm/yyyy')) && isDate(document.all("txtAcctRejToDate").value, 'dd/mm/yyyy')) {
			                if (!compareDates(document.all("txtAcctRejFromDate").value, document.all("txtAcctRejToDate").value)) {
			                    alert("To date cannot be less than from date");
			                    return false;
			                }
			            }
			        }
			    }
			    else {
			        if (document.all("txtSlipDispatch_IssuedOnFrom").value.trim() == "dd/mm/yyyy" &&
                     document.all("txtSlipDispatch_IssuedOnTo").value.trim() == "dd/mm/yyyy") {
			            sErrors = sErrors + "\n" + "Enter Issued On Date Range.";
			        }

			        if (document.all("txtSlipDispatch_IssuedOnFrom").value.trim() != "dd/mm/yyyy" && document.all("txtSlipDispatch_IssuedOnTo").value.trim() != "dd/mm/yyyy") {
			            if ((isDate(document.all("txtSlipDispatch_IssuedOnFrom").value, 'dd/mm/yyyy')) && isDate(document.all("txtSlipDispatch_IssuedOnTo").value, 'dd/mm/yyyy')) {
			                if (!compareDates(document.all("txtSlipDispatch_IssuedOnFrom").value, document.all("txtSlipDispatch_IssuedOnTo").value)) {
			                    sErrors = sErrors + "\n" + "Invalid Issued On To Date, Must not be greater than Issued On From Date";
			                }
			            }
			            else {
			                return false;
			            }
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
			 /*var RegCodes = document.all("txtRegistrarCode").value;
			RegCodes = RegCodes.replace(RegistrarCode,'');
			RegCodes = RegCodes.replace(',,',',');
			document.all("txtRegistrarCode").value= RegCodes ; */
			
			document.all("txtRegistrarCode").value= "" ;
			}
		}

		function addRegistrarToList()
		{
			var RegistrarCode;
			docType = document.all("hdnDocType").value;
			if(docType=="2" || docType=="25" || docType=="26")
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
				strDivHtml = strDivHtml + "<br><input type='checkbox' name='chkRegistrar' name='id' value='" + RegistrarCode + "' checked onclick='chkRegistrar_onclick("+RegistrarCode+",this)'> "+RegistrarCode;
				document.all("divRegistrarCodes").innerHTML = strDivHtml;
				
				if(docType=="2" || docType=="25" || docType=="26")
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
			var RegCodes = document.all("txtRegistrarCode").value;
			oArg.IsinRegistrarList = RegCodes ;
			retVal = window.showModalDialog("FrameIsinRegistrarList.htm",oArg); 
			if(retVal != null)
			{
			IsinRegistrarList = retVal.IsinRegistrarList;
			BindRegistrarList(IsinRegistrarList);
			document.all("txtRegistrarCode").value= IsinRegistrarList;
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
				strDivHtml = strDivHtml + "<input type='checkbox' name='chkRegistrar' name='id' value='" + ArrayRegistrar[i] + "' checked onclick='chkRegistrar_onclick("+ArrayRegistrar[i]+",this)'> "+ArrayRegistrar[i]+"<br>";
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
			document.all("Td2").className="clsTab";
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
			document.all("Td2").className="clsTabSelected";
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
			
			//Selection=Selection.trim();
			SelectionList = SelectionList.replace(Selection + ',','');
			
			if(chkFlag == true)
			{
			SelectionList = SelectionList + Selection + ',';
			
			}
			else
			{
			SelectionList = SelectionList.replace(Selection + ',','');
			}
			document.all("txtSelectionList").value = SelectionList; 
			
			var Selections = SelectionList.split(",");
			
			document.all("txtNoOfRecSelected").value = Selections.length - 1;
			
			if(document.all("txtNoOfRecSelected").value > 0)
			{
			try{document.all("cmdSend").disabled=false;}
			catch(e){};
			}
			else
			{
			try{document.all("cmdSend").disabled="disabled";}
			catch(e){};
			}
		}

		function GnrlCrspndTypeSelection(typ)
		{
			document.all("txtGnrl_FromClientId").value = "";
			document.all("txtGnrl_ToClientId").value = "";
			if(typ=="Client")
			{
			document.all("txtGnrl_FromClientId").onkeypress = new Function ("eventHandler('NUMBER')") ;	
			document.all("txtGnrl_ToClientId").onkeypress = new Function ("eventHandler('NUMBER')") ;	
			}
			else
			{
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
		
		if(document.all("cmbClient").checked)
		{
			if(document.all("txtGnrl_FromClientId").value.length == 0 || document.all("txtGnrl_ToClientId").value.length == 0)
			{
				alert("Enter valid client Id range.");
				return false;
			}
			
			if(document.all("txtGnrl_FromClientId").value > document.all("txtGnrl_ToClientId").value )
			{
				alert("From Client Id can not be greater than To Client Id.");
				return false;
			}
			
			if(document.all("txtRemarks").value.length == 0)
			{
				alert("Missing Remarks");
				return false;
			}
		}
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
			if(document.all("hdnDispatchMode").value=="5")
			{
				sErrors = sErrors + "<LI>" + "Dispatch mode Branch can to be applicable to this Document type.";
			}
			
			var BusinessDate = window.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;
			var DispDate = document.all("txtDispatchDate").value;
			if((!ValidateDate(DispDate)) || (DispDate == "dd/mm/yyyy"))
				sErrors = sErrors + "<LI>" + "Invalid Dispatch Date";
			/*else
			{
			if(!compareDates(DispDate,BusinessDate))
				sErrors = sErrors + "<LI>" + "Invalid Dispatch Date, Must be smaller than business date";
			}*/			
			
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
		document.all("pnlClient").style.display="none";
		var objTypesXMLDOM = new ActiveXObject("Microsoft.XMLDOM");		
		if(!objTypesXMLDOM.loadXML(XmlNsdlAddress.xml ))
		{		
		var Err = "XML string incorrect " ;
		alert("Unable To Get NSDL ADDRESS");		
		}
		else
		{		
			document.all("txtGnrl_NSDL_SEBI_ID").value= objTypesXMLDOM.getElementsByTagName("BP_ID").item(0).text;						
			document.all("txtGnrl_NSDL_SEBI_NAME").value= objTypesXMLDOM.getElementsByTagName("BP_NAME").item(0).text;						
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
		document.all("pnlClient").style.display="none";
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
	function ShowOtherDPDetails()
	{
		document.all("pnlClient").style.display="none";
	}
	function ShowClientDetails()
	{
		document.all("pnlClient").style.display="inline";
	}
	
	function ShowRegistarDetails()
	{
		document.all("pnlClient").style.display="none";
	}
	function cmdBacktoFilter_onclick()
	{
	
	BindRegistrarList(document.all("txtRegistrarCode").value);
	document.all("hdnPanel").value ="pnlFilter";
	document.all("lstDocumentType").disabled=false;
	document.all("txtCourier").readOnly=false;
	//document.all("txtCourier").disabled = false; 
	document.all("cmdSearchCourier").disabled=false;
	document.all("chkUseCourierMap").disabled=false;
	document.all("txtNoOfRecSelected").value=0;
	document.all("txtSelectionList").value="";
	showPanel();	
	}
	
	function cmdBacktoFilter1_onclick()
	{
	document.all("txtNoOfRecSelected").value=0;
	document.all("txtSelectionList").value="";
	document.all("pnlGnlrCrspndDetails").style.display="none";
	document.all("pnlGnlrCrspndAddress").style.display="none";
	document.all("pnlNavigation").style.display="none";
	document.all("pnlNavigationTo").style.display="none";
	document.all("pnlNavigationCc").style.display="none";
	document.all("pnlGnrlCrspndMainFilter").style.display="inline";
	document.all("lblGnrlCrsPnd").innerText="";
	document.all("lstDocumentType").disabled = false;
	if(document.all("cmbClient").checked)
	{
		document.all("pnlClient").style.display="inline";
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
	
		
		
		document.all("pnlNsdlSebi").style.display="none";
		document.all("pnlGnrlCrspndFilter").style.display="inline";
		document.all("pnlConsignmentNo").style.display="none";
		if(document.all("cmbClient").checked==true)
		{
		document.all("cmdGnrlCorrespondence").value="Send";
		}
		else
		{
		document.all("cmdGnrlCorrespondence").value="Search";
		}
		HideErrors1();
	}
	
function SelectAll()
{
document.all("txtSelectionList").value = "";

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
		//chkCourierMap();
	}
	function addhandlers(f)
	{
      for(var i = 0; i < f.length; i++){
         var e = f[i];      
         
        // Dates        
               if (e.name == "txtSearchFromDate" ||  
		 e.name == "txtSearchToDate" || 
		 e.name == "txtFromDate" || 
		 e.name == "txtToDate" || 
		 e.name == "txtDmtRej_FromDate" || 
		 e.name == "txtDmtRej_ToDate" || 
		 e.name == "txtFollowUp_FromDate" || 
		 e.name == "txtFollowUp_ToDate" ||
		 e.name == "txtSlipDispatch_IssuedOnFrom" ||
		 e.name == "txtSlipDispatch_IssuedOnTo") 

			{        
				//old event e.onkeypress = new Function ("eventHandler('DATE')") ;		
				e.onkeydown = new Function("date_onkeydown();");								
			}        
			else if (e.name == "txtSearchLocationId" ||
		 e.name == "txtLocation_Id" ||	
		 e.name == "txtSearchRegistrarCode" ||
		 e.name == "txtFollowUp_Registrar" || 
		 e.name == "txtFollowUp_ISIN" || 
		 e.name == "txtGnrl_NSDL_SEBI_ID" || 
		 e.name == "txtGnrl_NSDL_SEBI_NAME" || 
		 e.name == "txtGnrl_NSDL_SEBI_ADDRESS1" || 
		 e.name == "txtGnrl_NSDL_SEBI_ADDRESS2" || 
		 e.name == "txtGnrl_NSDL_SEBI_ADDRESS3" || 
		 e.name == "txtGnrl_NSDL_SEBI_ADDRESS4" || 
		 e.name == "txtGnrl_NSDL_SEBI_PIN" || 
		 e.name == "txtFollowUp_ToInstId" ||
		 e.name == "txtDmtRej_FromInstId" || 
		 e.name == "txtSearchToInstId" ||
		 e.name == "txtDmtRej_ToInstId" || 
		 e.name == "txtFollowUp_FromInstId" || 	
		 e.name == "txtSearchFromInstId" ||	 
		 e.name == "txtSearchIsin"  )
			{        
				e.onkeypress = new Function ("eventHandler('STRING1')") ;	
			}    
		 else if (
		 e.name == "txtBranch_Code" ||		 
		 e.name == "txtBatchNo" ||
		 e.name == "txtDmtRej_FromClientId" || 
		 e.name == "txtDmtRej_ToClientId" || 
		 e.name == "txtDmtRej_FromDrn" || 
		 e.name == "txtDmtRej_ToDrn" || 		 		 
		 e.name == "txtFollowUp_FromDrn" || 
		 e.name == "txtFollowUp_ToDrn" || 		 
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
		 e.name == "txtBranchCode" ||
		 e.name == "txtFromAcctId" ||
		 e.name == "txtToAcctId" ||
		 e.name == "txtCourier" ||
		 e.name == "txtSlipDispatch_FromClientId" ||
		 e.name == "txtSlipDispatch_ToClientId" ||
		 e.name == "txtSlipDispatch_FromSlipNo" ||
		 e.name == "txtSlipDispatch_ToSlipNo"  
		 )
			{        
				e.onkeypress = new Function ("eventHandler('NUMBER')") ;	
			}    
		else if (e.name == "txtGnrl_ClientName")
			{        
				e.onkeypress = new Function ("eventHandler('STRING')") ;	
			}    
		else if (e.name == "txtPinCode" || e.name == "txtSearchPinCode")
			{        
				e.onkeypress = new Function ("eventHandler('NUMBER_FILTER')") ;	
			}    
		else if (e.name == "txtRemarks"   )
			{        
				e.onkeypress = new Function ("eventHandler('STRING')") ;	
			}    
		if (e.name == "txtDispatchDate"||
			e.name == "txtInstrRejFromDate" ||
			e.name == "txtInstrRejToDate" ||
            e.name == "txtAcctRejFromDate"||
			e.name == "txtAcctRejToDate" 
			)
			{        
				e.onkeydown = new Function("date_onkeydown();");								
		}		
		}  
		 return true ;
	}
     
	function today_date()
	{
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
	//function settodate() {
	//    if (document.getElementById("txtAcctRejFromDate").value == "dd/mm/yyyy")
	//    {
	//        return;
	//    }

	//    var dt = document.getElementById("txtAcctRejFromDate").value.replace("/", "-").replace("/", "-");	    
	//    var todate = new Date(FormatDate(dt));	    
	//    todate.setDate(todate.getDate() + 45);

	//    var dd = todate.getDate();
	//    var mm = todate.getMonth() + 1;
	//    if (dd < 10) {
	//        dd = "0" + dd;
	//    }
	//    if (mm < 10) {
	//        mm = "0" + mm
	//    }

	//    document.all("txtAcctRejToDate").value = dd + "/" + mm + "/" + todate.getFullYear();
	    
	//}
	function FormatDate(mdate) {
	    
	    if (mdate.length != 0)
	    {      
	        var chunks = mdate.split('-');
	        var formattedDate = chunks[1] + '-' + chunks[0] + '-' + chunks[2];
	        return formattedDate;
	    }
	    else
	        return ""
	}
	function lstDocumentType_onChange()
	{
		document.all("divRegistrarCodes").innerHTML="";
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
		
		
		if ((docType == '2')||(docType == '3')||(docType == '4') ||(docType == '25')||(docType == '26'))
		{
		document.all("pnlCCtoClient").style.display="inline"
		if((docType == '25')||(docType == '26'))
		{
			document.all("lblDRNRRN").innerText="RRN"
			if((docType == '26'))
				document.all("lblHeadert").innerText="Repurchase Request"
			else
				document.all("lblHeadert").innerText="Remat Request"
		}
		else
		{
			document.all("lblDRNRRN").innerText="DRN"
			document.all("lblHeadert").innerText="Demat Request"
		}	
		//document.all("chkCCtoClient").checked=true;
		}
		else
		{
		//document.all("pnlCCtoClient").style.display="inline"
		document.all("chkCCtoClient").checked=false;
		document.all("pnlCCtoClient").style.display="none"
		
		}
		
		if (docType=="2" ||(docType == '25')||(docType == '26'))
			document.all("pnlFilterDematRequest").style.display="inline";
		else
			document.all("pnlFilterDematRequest").style.display="none";
			
		if ((docType=="3")||(docType=="4"))
			document.all("pnlFilterFollowup").style.display="inline";
		else
			document.all("pnlFilterFollowup").style.display="none";
		
		if ((docType=="5")||(docType=="16"))//||(docType=="14"))
		{
			
			document.all("pnlFilterDematRejections").style.display="inline";
			document.all("pnlRegistrarCodes").style.display="none";
			if(docType=="5")
			{
				//alert(1);
				document.all("rowRejectionDate").style.display="inline";
				document.all("lblRejection").innnerText="Rejections To Client";
//				document.all("lblRejectionDate").style.display=("none");
				document.all("lblRejection").style.display=("none");	

			}
			if(docType=="16")
			{
				//alert(2);
				document.all("rowRejectionDate").style.display="inline";
				document.all("lblRejection").style.display=("inline");	
				document.all("lblRejection").innerText="Rejections To Branch";
				
			}
			if(docType=="14")
			{
				document.all("rowRejectionDate").style.display="none";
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
		if (docType=="10" || docType=="13" || docType=="14" ||docType=="15" ||docType=="29")
		{
			document.all("pnlAcctRejection").style.display="inline";
			document.all("pnlRegistrarCodes").style.display="none";
			if(docType=="10")
			{
				document.all("lblDate").style.display=("inline");	
				document.all("lblDate").innerText="Account Rejection Date From";
			}
			if(docType=="13")
			{
				document.all("lblDate").style.display=("inline");	
				document.all("lblDate").innerText="Account Entry Date From";
			}
			if(docType=="14")
			{
				document.all("lblDate").style.display=("inline");	
				document.all("lblDate").innerText="Account Modification Date From";
			}
			if(docType=="15")
			{
				document.all("lblDate").style.display=("inline");	
				document.all("lblDate").innerText="Account Closure Date From";
			}
			if (docType == "29") {
			    document.all("lblDate").style.display = ("inline");
			    document.all("lblDate").innerText = "Date Range";
			    
			    			    
			    
			}
		}
		else
		{
			document.all("pnlAcctRejection").style.display="none";
		}
		
		
		if (docType=="11" || docType=="23")
		{
			if(docType=="11")
			{
				document.all("lblInstruction").innerText="Instruction Rejection";
			}
			else
			{
			    document.all("lblInstruction").innerText="Counter Rejection";
			}
			document.all("pnlInstrRejection").style.display="inline";
			document.all("pnlRegistrarCodes").style.display="none";
			document.all("cmdPrint").style.display="none";
		}
		else
		{
			document.all("cmdPrint").style.display="inline";
			document.all("pnlInstrRejection").style.display="none";
		}
		if (docType=="12")
		{
			document.all("pnlSlipBookDispatch").style.display="inline";
			document.all("pnlRegistrarCodes").style.display="none";
			document.all("cmdPrint").style.display="none";
		}
		else
		{
			document.all("cmdPrint").style.display="inline";
			document.all("pnlSlipBookDispatch").style.display="none";
		}
		if (docType == "13" || docType == "14" || docType == "15" || docType == "12" || docType == "29")
		{
			document.all("cmdPrint").style.display="none";
		}
		else
		{
			document.all("cmdPrint").style.display="inline";
		}
		
			lstDispatchMode_onchange();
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
				//chkCourierMap();
			}
			
		}
		
		if(mVisiblePanel=="pnlDispatchAddress")
		{
		if(docType=="1")
			{
			
				document.all("pnlGnlrCrspndAddress").style.display="inline";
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
				if(docType=="5" || docType=="16" || docType=="9" || docType=="10" || docType=="11")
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
		
				
		if(document.all("hdnDispatchMode").value=="5")
		{
			if(document.all("txtBranchCode").value == "")
			{
				sErrors = sErrors + "\nMissing Branch Code";		
			}
				if(document.all("txtBranch").value == "")
				{
					sErrors = sErrors + "\nMissing Branch Name";		
				}	
		}
			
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
			var BusinessDate = window.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;
			var DispDate = document.all("txtDispatchDate").value;
			if((!ValidateDate(DispDate)) || (DispDate == "dd/mm/yyyy"))
				sErrors = sErrors + "\n" + "Invalid Dispatch Date";
			/*else
			{
			if(!compareDates(DispDate,BusinessDate))
				sErrors = sErrors + "\n" + "Invalid Dispatch Date, must not be greater than business date";
			}*/	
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
	
		
	function cmdBranchSearch_onclick()
	{
		var oArg = null;
		var retVal = window.showModalDialog("FrameBranchHelpList.htm",oArg);			
		if (retVal != null)
			{				
				document.getElementById("txtBranch").value =retVal.BranchName;
				document.getElementById("txtBranchCode").value = retVal.BranchCode;							
			}		
	}
	
	function lstDispatchMode_onchange()
	{
	
		var DispatchMode = document.all("lstDispatchMode").value;
		document.all("hdnDispatchMode").value = DispatchMode;
		if(DispatchMode == '2')
		{		
			document.all("pnlCourierAddress").style.display="inline"
		
			document.all("pnlBranchCode").style.display="none"
			document.all("txtBranch").value = ""; 
			document.all("txtBranchCode").value = "";
		  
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
		else if(DispatchMode == '5')
		{
				document.all("pnlCourierAddress").style.display="none"
				document.all("txtCourier").value = ""; 
				document.all("txtCourierName").value = ""; 
				document.all("chkUseCourierMap").checked = false;  
			
				document.all("pnlBranchCode").style.display="inline"
		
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
			document.all("chkUseCourierMap").checked = false; 	
			document.all("pnlBranchCode").style.display="none"
			document.all("txtBranch").value = ""; 
			document.all("txtBranchCode").value = "";
				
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
		</script>
		<script id="clientEventHandlersJS" language="javascript">
<!--

		    function cmdSend_onclick()
		    {

}

function cmdBackGnrlCrspnd2_onclick() {

}

//-->
		</script>
</HEAD>
	<body onload="InitializeMenuArea();addhandlers(document.all);body_onload();">
		<DIV style="Z-INDEX: 1; LEFT: 50px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 5px">
			<form id="DTS_DEMAT" method="post" runat="server">
				<TABLE id="Table1" border="0" cellSpacing="0" cellPadding="0" width="100%">
					<TR>
						<TD style="HEIGHT: 10px"><asp:label id="lblTitle" runat="server" Width="334px" CssClass="PageTitle">Document Tracking System</asp:label><INPUT style="WIDTH: 18px; HEIGHT: 19px" id="hdnFilterFlag" size="1" type="hidden" name="Hidden1"
								runat="server"> <INPUT style="WIDTH: 18px; HEIGHT: 19px" id="hdnDematDispatch" size="1" type="hidden" name="hdnDematDispatch"
								runat="server"> <INPUT style="WIDTH: 18px; HEIGHT: 19px" id="hdnDematDispatchAddress" size="1" type="hidden"
								name="hdnDematDispatch" runat="server"> <INPUT style="WIDTH: 16px; HEIGHT: 19px" id="hdnPanel" size="1" type="hidden" name="hdnDematDispatch"
								runat="server"></TD>
					</TR>
					<TR>
						<TD><asp:label id="lblMessage" runat="server" WIDTH="444px" ForeColor="Red"></asp:label>&nbsp;&nbsp;&nbsp;</TD>
					</TR>
					<TR id="pnlHeader">
						<TD>
							<TABLE style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; BORDER-BOTTOM: 1px solid"
								border="0" width="100%">
								<TR>
									<TD width="15%">Document Type</TD>
									<TD width="35%"><SELECT style="WIDTH: 238px" id="lstDocumentType" onchange="lstDocumentType_onChange();"
											name="lstDocumentType" runat="server">
											<OPTION selected value="0">-- Select Document Type --</OPTION>
										</SELECT>
										<INPUT style="WIDTH: 18px; HEIGHT: 19px" id="hdnDocType" size="1" type="hidden" name="hdnDematDispatch"
											runat="server">&nbsp; <INPUT style="WIDTH: 18px; HEIGHT: 19px" id="hdnDispatchMode" size="1" type="hidden" name="hdnDematDispatch"
											runat="server"> <INPUT style="WIDTH: 18px; HEIGHT: 19px" id="hdnCourierPin" size="1" type="hidden" name="hdnCourierPin"
											runat="server">
									</TD>
									<TD width="12%">Remarks</TD>
									<TD width="45%"><INPUT style="WIDTH: 260px; HEIGHT: 20px" id="txtRemarks" class="inputtext" maxLength="50"
											name="txtRemarks" runat="server"><FONT color="red">*</FONT>
									</TD>
								</TR>
								<TR>
									<TD>Dispatch Mode</TD>
									<TD><SELECT style="WIDTH: 145px" id="lstDispatchMode" onchange="lstDispatchMode_onchange()"
											name="Select1" runat="server"></SELECT>
										<SPAN style="DISPLAY: none" id="pnlCCtoClient">CC to Client <INPUT id="chkCCtoClient" type="checkbox" name="Checkbox1" runat="server"></SPAN>
									</TD>
									<TD colSpan="2">
										<TABLE style="BORDER-RIGHT: 1px; BORDER-TOP: 1px; DISPLAY: none; BORDER-LEFT: 1px; BORDER-BOTTOM: 1px"
											id="pnlCourierAddress" border="0" cellSpacing="0" cellPadding="0" width="100%">
											<TR>
												<TD>
													<TABLE id="Table2" border="0" cellSpacing="0" cellPadding="0" width="100%">
														<TR>
															<TD style="WIDTH: 24%">Courier Code</TD>
															<TD><INPUT onblur="return getCourierDetails(document.all('txtCourier').value);" style="WIDTH: 62px; HEIGHT: 20px"
																	id="txtCourier" class="InputText" maxLength="8" size="5" name="Text1" runat="server">
																<INPUT style="WIDTH: 166px; HEIGHT: 20px" id="txtCourierName" class="InputText" readOnly maxLength="10" size="22" name="Text1" runat="server">&nbsp; <INPUT style="WIDTH: 20px; HEIGHT: 20px" id="cmdSearchCourier" class="InputButton" onclick="cmdSearchCourier_onclick();"
																	value="..." type="button" name="cmdSearchFormatIds" runat="server">
															</TD>
														</TR>
													</TABLE>
													&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
													<INPUT id="chkUseCourierMap" type="checkbox" name="Checkbox1" runat="server">&nbsp;Use 
													Courier Mapping&nbsp;
												</TD>
											</TR>
										</TABLE>
										<TABLE style="BORDER-RIGHT: 1px; BORDER-TOP: 1px; DISPLAY: none; BORDER-LEFT: 1px; BORDER-BOTTOM: 1px"
											id="pnlBranchCode" border="0" cellSpacing="0" cellPadding="0" width="100%">
											<TR>
												<TD>
													<TABLE id="table3" border="0" cellSpacing="0" cellPadding="0" width="100%">
														<TR>
															<TD style="WIDTH: 24%">Branch Code</TD>
															<TD style="HEIGHT: 21px" colSpan="2"><asp:textbox onblur="return getCourierDetails(document.all('txtBranchCode').value);" id="txtBranchCode"
																	runat="server" Width="72px" CssClass="inputText" Height="20px" MaxLength="6"></asp:textbox>&nbsp;<asp:textbox id="txtBranch" runat="server" Width="136px" CssClass="inputText" Height="20px" MaxLength="7"
																	ReadOnly="True" Font-Size="Smaller"></asp:textbox>&nbsp;<INPUT style="WIDTH: 20px; HEIGHT: 20px" id="cmdBranchSearch" class="InputButton" onclick="cmdBranchSearch_onclick();"
																	value="..." type="button" name="cmdBranchSearch" runat="server">&nbsp;<FONT color="red">*</FONT></TD>
														</TR>
													</TABLE>
												</TD>
											</TR>
										</TABLE>
									</TD>
								</TR>
								<TR>
									<TD>Dispatch Date</TD>
									<TD><INPUT style="WIDTH: 80px; HEIGHT: 20px" id="txtDispatchDate" class="InputText" tabIndex="-1"
											value="dd/mm/yyyy" maxLength="10" size="8" name="txtDispatchDate" runat="server">&nbsp;</TD>
									<TD colSpan="2">No. of Record(s) Selected :&nbsp;&nbsp;<INPUT style="VERTICAL-ALIGN: baseline; WIDTH: 68px; BORDER-TOP-STYLE: none; BORDER-RIGHT-STYLE: none; BORDER-LEFT-STYLE: none; HEIGHT: 16px; BACKGROUND-COLOR: transparent; BORDER-BOTTOM-STYLE: none"
											id="txtNoOfRecSelected" class="InputText" value="0" readOnly maxLength="10" size="6" name="Text1" runat="server">&nbsp;</TD>
								</TR>
							</TABLE>
						</TD>
					</TR>
					<TR>
						<td width="100%">
							<table width="100%">
								<TR style="DISPLAY: none" id="pnlNavigation" runat="server">
									<TD></TD>
								</TR>
								<TR style="DISPLAY: none" id="pnlNavigationTo" runat="server">
									<TD><asp:button accessKey="" id="cmdFirstTo" runat="server" Width="20px" CssClass="InputButton"
											Height="20px" Text="<<"></asp:button><asp:button accessKey="<" id="cmdPrevTo" runat="server" Width="20px" CssClass="InputButton"
											Height="20px" Text="<"></asp:button>&nbsp; Page &nbsp;
										<asp:label id="currentpgTO" runat="server" Width="16px">1</asp:label>&nbsp;of&nbsp;&nbsp;
										<asp:label id="TotalPgTo" runat="server" Width="19px">1</asp:label>&nbsp;
										<asp:button accessKey=">" id="cmdNextTo" runat="server" Width="20px" CssClass="InputButton"
											Height="20px" Text=">"></asp:button><asp:button accessKey="" id="cmdLastTo" runat="server" Width="20px" CssClass="InputButton" Height="20px"
											Text=">>"></asp:button>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</TD>
								</TR>
								<TR style="DISPLAY: none" id="pnlNavigationCc" runat="server">
									<TD><asp:button accessKey="" id="cmdFirstCC" runat="server" Width="20px" CssClass="InputButton"
											Height="20px" Text="<<"></asp:button><asp:button accessKey="<" id="cmdPrevCC" runat="server" Width="20px" CssClass="InputButton"
											Height="20px" Text="<"></asp:button>&nbsp; Page &nbsp;
										<asp:label id="currentpgCC" runat="server" Width="16px">1</asp:label>&nbsp;of&nbsp;&nbsp;
										<asp:label id="TotalPgCC" runat="server" Width="19px">1</asp:label>&nbsp;
										<asp:button accessKey=">" id="cmdNextCC" runat="server" Width="20px" CssClass="InputButton"
											Height="20px" Text=">"></asp:button><asp:button accessKey="" id="cmdLastCC" runat="server" Width="20px" CssClass="InputButton" Height="20px"
											Text=">>"></asp:button></TD>
								</TR>
							</table>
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
												<TD colSpan="6"><b><asp:label id="lblHeadert" Runat="server"></asp:label></b></TD>
											</TR>
											<TR>
												<TD style="WIDTH: 189px">Location id</TD>
												<TD><INPUT style="HEIGHT: 20px" id="txtSearchLocationId" class="InputText" maxLength="6" name="txtSearchLocationId"
														runat="server">&nbsp;<BUTTON style="WIDTH: 20px; HEIGHT: 20px" id="cmdSearchLocations" class="InputButton" onclick="cmdSearchLocations_onclick();"
														name="cmdSaveBtn" runat="server" type="button">...</BUTTON></TD>
												<TD style="WIDTH: 17px"></TD>
												<TD><INPUT style="DISPLAY: none; HEIGHT: 20px" id="txtBatchNo" class="InputText" maxLength="10"
														name="Text9" runat="server"></TD>
												<td></td>
												<TD>&nbsp;</TD>
											</TR>
											<TR>
												<TD style="WIDTH: 189px">ISIN</TD>
												<TD><INPUT style="HEIGHT: 20px" id="txtSearchIsin" class="InputText" maxLength="12" name="Text6"
														runat="server">&nbsp;<BUTTON style="WIDTH: 20px; HEIGHT: 20px" id="cmdSearchISIN" class="InputButton" onclick="cmdSearchISIN_Onclick('DematReq');"
														name="cmd" runat="server" value="..." type="button">...</BUTTON></TD>
												<TD style="WIDTH: 17px">Registrar</TD>
												<TD><INPUT style="HEIGHT: 20px" id="txtSearchRegistrarCode" class="InputText" maxLength="8"
														name="Text7" runat="server"></TD>
												<TD rowSpan="6"></TD>
												<TD></TD>
											</TR>
											<TR>
												<TD style="WIDTH: 189px">Instruction Id From</TD>
												<TD><INPUT style="HEIGHT: 20px" id="txtSearchFromInstId" class="InputText" onchange="CopyTo(this.value,'txtSearchToInstId')"
														maxLength="14" name="Text2" runat="server"></TD>
												<TD style="WIDTH: 17px">To</TD>
												<TD><INPUT style="HEIGHT: 20px" id="txtSearchToInstId" class="InputText" maxLength="14" name="Text5"
														runat="server"></TD>
												<TD></TD>
											</TR>
											<TR>
												<TD style="WIDTH: 189px">Client Id From</TD>
												<TD><INPUT style="WIDTH: 82px; HEIGHT: 20px" id="txtSearchFromClientId" class="InputText" onblur="CopyTo(this.value,'txtSearchToClientId')"
														maxLength="8" name="Text8" runat="server">&nbsp;<BUTTON class="InputButton" id="cmdSearchClient1" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchClient_Onclick('txtSearchFromClientId');"
														tabIndex="3" type="button" runat="server" value="Save">...</BUTTON></TD>
												<TD style="WIDTH: 17px">To</TD>
												<TD><INPUT style="WIDTH: 82px; HEIGHT: 20px" id="txtSearchToClientId" class="InputText" maxLength="8"
														name="Text8" runat="server">&nbsp;<BUTTON class="InputButton" id="cmdSearchClient2" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchClient_Onclick('txtSearchToClientId');"
														tabIndex="3" type="button" runat="server" value="Save">...</BUTTON></TD>
												<TD></TD>
											</TR>
											<TR>
												<TD style="WIDTH: 189px"><asp:label id="lblDRNRRN" value="DRN" Runat="server"></asp:label></TD>
												<TD><INPUT style="HEIGHT: 20px" id="txtSearchFromDrn" class="InputText" onchange="CopyTo(this.value,'txtSearchToDrn')"
														maxLength="14" name="Text1" runat="server"></TD>
												<TD style="WIDTH: 17px">To</TD>
												<TD><INPUT style="HEIGHT: 20px" id="txtSearchToDrn" class="InputText" maxLength="14" name="Text1"
														runat="server"></TD>
												<TD></TD>
											</TR>
											<TR>
												<TD style="WIDTH: 189px">
													Entry Date From</TD>
												<TD><INPUT style="WIDTH: 82px; HEIGHT: 20px" id="txtSearchFromDate" class="InputText" value="dd/mm/yyyy"
														maxLength="10" size="8" name="Text3" runat="server"></TD>
												<TD>To</TD>
												<TD><INPUT style="WIDTH: 82px; HEIGHT: 20px" id="txtSearchToDate" class="InputText" value="dd/mm/yyyy"
														maxLength="10" name="Text4" runat="server" readonly="readonly"></TD>
												<TD align="right"></TD>
											</TR>
											<TR>
												<TD style="WIDTH: 189px">Batch No From</TD>
												<TD><INPUT style="HEIGHT: 20px" id="txtSearchFromBatchNo" class="InputText" onchange="CopyTo(this.value,'txtSearchToBatchNo')"
														maxLength="10" name="txtSearchFromBatchNo" runat="server"></TD>
												<TD style="WIDTH: 55px">To</TD>
												<TD><INPUT style="HEIGHT: 20px" id="txtSearchToBatchNo" class="InputText" maxLength="10" name="txtSearchToBatchNo"
														runat="server"></TD>
												<TD align="right"></TD>
											</TR>
											<TR>
												<TD style="WIDTH: 189px">Pin Code</TD>
												<TD><INPUT style="HEIGHT: 20px" id="txtSearchPinCode" class="InputText" maxLength="6" name="txtSearchPinCode"
														runat="server"></TD>
												<TD style="WIDTH: 55px"></TD>
												<TD></TD>
												<TD align="right"></TD>
											</TR>
										</TABLE>
										<TABLE style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; DISPLAY: none; BORDER-LEFT: 1px solid; BORDER-BOTTOM: 1px solid"
											id="pnlFilterDematRejections" border="0" cellSpacing="1" cellPadding="1" width="100%">
											<TR>
												<TD colSpan="6"><b><asp:label id="lblRejection" runat="server" Width="112px" Font-Bold="True"></asp:label></b></TD>
											</TR>
											<TR>
												<td width="20%">Branch
												</td>
												<td><INPUT style="WIDTH: 82px; HEIGHT: 20px" id="txtBranch_Code" class="InputText" maxLength="6"
														size="10" name="txtBranch_Code" runat="server">&nbsp;<INPUT style="WIDTH: 20px; HEIGHT: 20px" id="cmdBranch_Code" class="inputbutton" onclick="cmdBranch_Code_onclick();"
														value="..." type="button" name="cmdBranch_Code"></td>
												<td width="15%">Location Id</td>
												<td><INPUT style="WIDTH: 82px; HEIGHT: 20px" id="txtLocation_Id" class="InputText" tabIndex="6"
														maxLength="6" size="10" name="txtLocation_Id" runat="server">&nbsp;<BUTTON style="WIDTH: 20px; HEIGHT: 20px" id="cmdSearchLocation_Id" class="InputButton"
														onclick="cmdSearchLocation_Id_onclick();" name="cmdSearchLocation_Id" runat="server" type="button">...</BUTTON></td>
												<td></td>
												<td></td>
											</TR>
											<tr>
												<TD width="20%">Client Id From</TD>
												<TD width="20%"><INPUT style="WIDTH: 82px; HEIGHT: 20px" id="txtDmtRej_FromClientId" class="InputText"
														onblur="CopyTo(this.value,'txtDmtRej_ToClientId')" maxLength="8" name="txtSearchLocationId" runat="server">&nbsp;<BUTTON class="InputButton" id="cmdSearchClient3" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchClient_Onclick('txtDmtRej_FromClientId');"
														tabIndex="3" type="button" runat="server" value="Save">...</BUTTON></TD>
												<TD width="5%">&nbsp;&nbsp; To</TD>
												<TD width="20%"><INPUT style="WIDTH: 82px; HEIGHT: 20px" id="txtDmtRej_ToClientId" class="InputText" maxLength="8"
														name="Text7" runat="server">&nbsp;<BUTTON class="InputButton" id="cmdSearchClient4" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchClient_Onclick('txtDmtRej_ToClientId');"
														tabIndex="3" type="button" runat="server" value="Save">...</BUTTON></TD>
												<TD></TD>
												<TD></TD>
											</tr>
											<TR>
												<TD>DRN From</TD>
												<TD><INPUT style="HEIGHT: 20px" id="txtDmtRej_FromDrn" class="InputText" onchange="CopyTo(this.value,'txtDmtRej_ToDrn')"
														maxLength="14" name="Text1" runat="server"></TD>
												<TD>&nbsp;&nbsp; To</TD>
												<TD><INPUT style="HEIGHT: 20px" id="txtDmtRej_ToDrn" class="InputText" maxLength="14" name="Text6"
														runat="server"></TD>
												<TD></TD>
												<TD></TD>
											</TR>
											<TR>
												<TD>Instruction Id From</TD>
												<TD><INPUT style="HEIGHT: 20px" id="txtDmtRej_FromInstId" class="InputText" onchange="CopyTo(this.value,'txtDmtRej_ToInstId')"
														maxLength="14" name="Text2" runat="server"></TD>
												<TD>&nbsp;&nbsp; To</TD>
												<TD><INPUT style="HEIGHT: 20px" id="txtDmtRej_ToInstId" class="InputText" maxLength="14" name="Text5"
														runat="server"></TD>
												<TD></TD>
												<TD></TD>
											</TR>
											<TR id="rowRejectionDate">
												<TD><asp:label id="lblRejectionDate" runat="server" Width="128px">Rejection Date From</asp:label></TD>
												<TD><INPUT style="WIDTH: 82px; HEIGHT: 20px" id="txtDmtRej_FromDate" class="InputText" value="dd/mm/yyyy"
														maxLength="10" name="Text3" runat="server"></TD>
												<TD>&nbsp;&nbsp; To</TD>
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
												<TD width="20%">ISIN</TD>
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
												<TD>DRN From</TD>
												<TD><INPUT style="HEIGHT: 20px" id="txtFollowUp_FromDrn" class="InputText" onchange="CopyTo(this.value,'txtFollowUp_ToDrn')"
														maxLength="14" name="Text1" runat="server"></TD>
												<TD>To</TD>
												<TD><INPUT style="HEIGHT: 20px" id="txtFollowUp_ToDrn" class="InputText" maxLength="14" name="Text6"
														runat="server"></TD>
												<TD></TD>
												<TD></TD>
											</TR>
											<TR>
												<TD>Client Id</TD>
												<TD><INPUT style="HEIGHT: 20px" id="txtFollowUp_FromClientId" class="InputText" onblur="CopyTo(this.value,'txtFollowUp_ToClientId')"
														maxLength="8" name="Text1" runat="server">&nbsp;<BUTTON class="InputButton" id="cmdSearchClient5" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchClient_Onclick('txtFollowUp_FromClientId');"
														tabIndex="3" type="button" runat="server" value="Save">...</BUTTON></TD>
												<TD>To</TD>
												<TD><INPUT style="HEIGHT: 20px" id="txtFollowUp_ToClientId" class="InputText" maxLength="8"
														name="Text6" runat="server">&nbsp;<BUTTON class="InputButton" id="cmdSearchClient6" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchClient_Onclick('txtFollowUp_ToClientId');"
														tabIndex="3" type="button" runat="server" value="Save">...</BUTTON></TD>
												<TD></TD>
												<TD></TD>
											</TR>
											<TR>
												<TD>Instruction Id From</TD>
												<TD><INPUT style="HEIGHT: 20px" id="txtFollowUp_FromInstId" class="InputText" onchange="CopyTo(this.value,'txtFollowUp_ToInstId')"
														maxLength="14" name="Text2" runat="server"></TD>
												<TD>To</TD>
												<TD><INPUT style="HEIGHT: 20px" id="txtFollowUp_ToInstId" class="InputText" maxLength="14"
														name="Text5" runat="server"></TD>
												<TD></TD>
												<TD></TD>
											</TR>
											<TR>
												<TD>Dispatch Date&nbsp;From</TD>
												<TD><INPUT style="WIDTH: 82px; HEIGHT: 20px" id="txtFollowUp_FromDate" class="InputText" value="dd/mm/yyyy"
														maxLength="10" name="Text3" runat="server"></TD>
												<TD>To</TD>
												<TD><INPUT style="WIDTH: 82px; HEIGHT: 20px" id="txtFollowUp_ToDate" class="InputText" value="dd/mm/yyyy"
														maxLength="10" name="Text4" runat="server"></TD>
												<TD></TD>
												<TD align="right"></TD>
											</TR>
											<TR>
												<TD>No. of Days Pending</TD>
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
												<td colSpan="4">Dispatch Intimation</td>
											</tr>
											<tr>
												<td>Location Id</td>
												<td><asp:textbox id="txtLocationId" runat="server" Width="126px" CssClass="InputText" Height="20px"
														MaxLength="50"></asp:textbox>&nbsp;<BUTTON style="WIDTH: 20px; HEIGHT: 20px" id="Button2" class="InputButton" onclick="cmdSearchLocations_onclick();"
														name="cmdSaveBtn" runat="server" type="button">...</BUTTON></td>
												<td></td>
												<td></td>
											</tr>
											<tr>
												<td>Client Id From</td>
												<td><INPUT style="WIDTH: 80px; HEIGHT: 20px" id="txtFromClientId" class="InputText" maxLength="8"
														size="8" name="txtFromDate" runat="server">&nbsp;<BUTTON class="InputButton" id="cmdSearchClient7" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchClient_Onclick('txtFromClientId');"
														tabIndex="3" type="button" runat="server" value="Save">...</BUTTON></td>
												<td>To</td>
												<td><INPUT style="WIDTH: 80px; HEIGHT: 20px" id="txtToClientId" class="InputText" maxLength="8"
														size="8" name="txtFromDate" runat="server">&nbsp;<BUTTON class="InputButton" id="cmdSearchClient8" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchClient_Onclick('txtToClientId');"
														tabIndex="3" type="button" runat="server" value="Save">...</BUTTON></td>
											</tr>
											<tr>
												<td>Date From</td>
												<td><INPUT style="WIDTH: 80px; HEIGHT: 20px" id="txtFromDate" class="InputText" value="dd/mm/yyyy"
														maxLength="10" size="8" name="txtFromDate" runat="server"></td>
												<td>To</td>
												<td><INPUT style="WIDTH: 81px; HEIGHT: 20px" id="txtToDate" class="InputText" value="dd/mm/yyyy"
														maxLength="10" size="8" name="txtToDate" runat="server"></td>
											</tr>
											<tr>
												<td>Inward No From</td>
												<td><INPUT style="WIDTH: 80px; HEIGHT: 20px" id="txtInwardFrom" class="InputText" maxLength="8"
														size="8" name="txtInwardFrom" runat="server"></td>
												<td>To</td>
												<td><INPUT style="WIDTH: 80px; HEIGHT: 20px" id="txtInwardTo" class="InputText" maxLength="8"
														size="8" name="txtInwardTo" runat="server"></td>
											</tr>
										</table>
										<TABLE style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; DISPLAY: none; BORDER-LEFT: 1px solid; BORDER-BOTTOM: 1px solid"
											id="pnlAcctRejection" width="55%">
											<TR>
												<TD width="11%"></TD>
												<TD width="6%"></TD>
												<TD width="2%"></TD>
												<TD width="8%"></TD>
											</TR>
											<TR>
												<TD>Branch</TD>
												<TD colSpan="3"><INPUT style="WIDTH: 80px; HEIGHT: 20px" id="txtAcctRejBranch" class="InputText" maxLength="8"
														size="8" name="txtAcctRejBranch" runat="server">&nbsp;<INPUT style="WIDTH: 20px; HEIGHT: 20px" id="cmdSearchBranch" class="inputbutton" onclick="cmdSearchBranch_onclick();"
														value="..." type="button" name="cmdSearchBranch">
												</TD>
											</TR>
											<TR>
												<TD>Client&nbsp;Id</TD>
												<TD><INPUT style="WIDTH: 107px; HEIGHT: 20px" id="txtFromAcctId" class="inputtext" onchange="CopyTo(this.value,'txtToAcctId')"
														maxLength="8" size="12" name="txtFromAcctId" runat="server"></TD>
												<TD>To</TD>
												<TD><INPUT style="WIDTH: 107px; HEIGHT: 20px" id="txtToAcctId" class="inputtext" maxLength="8"
														size="11" name="txtToAcctId" runat="server">
												</TD>
											</TR>
											<TR>
												<TD>
													<asp:Label id="lblDate" runat="server">Account Entry Date From</asp:Label></TD>
												<TD><INPUT style="WIDTH: 80px; HEIGHT: 20px" id="txtAcctRejFromDate" class="inputtext" value="dd/mm/yyyy" 
														maxLength="10" size="8" runat="server"></TD>
												<TD>To</TD>
												<TD><INPUT style="WIDTH: 80px; HEIGHT: 20px" id="txtAcctRejToDate" class="inputtext" value="dd/mm/yyyy"  
														maxLength="10" size="8" name="Text1" runat="server">&nbsp; <INPUT style="WIDTH: 11px; HEIGHT: 19px" id="hdnSessionUserId" size="1" type="hidden" name="hdnSessionUserId"
														runat="server"></TD>
											</TR>
										</TABLE>
										<TABLE style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; WIDTH: 352px; BORDER-BOTTOM: 1px solid; HEIGHT: 75px"
											id="pnlInstrRejection">
											<tr>
												<td colSpan="4"><asp:label id="lblInstruction" runat="server" Width="200px" Font-Bold="true">Instruction Rejection</asp:label></td>
											</tr>
											<TR>
												<TD>Branch&nbsp;</TD>
												<TD colSpan="3"><INPUT style="WIDTH: 80px; HEIGHT: 20px" id="txtInstRejBranch" class="InputText" maxLength="8"
														size="8" name="txtInstRejBranch" runat="server">&nbsp;<INPUT style="WIDTH: 20px; HEIGHT: 20px" id="Button3" class="inputbutton" onclick="cmdSearchBranch_onclick();"
														value="..." type="button" name="Button3"></TD>
											</TR>
											<TR>
												<TD>Instruction</TD>
												<TD colSpan="3"><SELECT style="WIDTH: 203px" id="lstInstructionType" name="Select1" runat="server"></SELECT></TD>
											</TR>
											<TR>
												<TD>Entry Date From</TD>
												<TD><INPUT style="WIDTH: 80px; HEIGHT: 20px" id="txtInstrRejFromDate" class="inputtext" value="dd/mm/yyyy"
													 maxLength="10" runat="server">&nbsp;
												</TD>
												<TD>To</TD>
												<TD><INPUT style="WIDTH: 80px; HEIGHT: 20px" id="txtInstrRejToDate" class="inputtext" value="dd/mm/yyyy"
														maxLength="10" runat="server">&nbsp;
												</TD>
											</TR>
										</TABLE>
										<TABLE style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; DISPLAY: none; BORDER-LEFT: 1px solid; WIDTH: 541px; BORDER-BOTTOM: 1px solid; HEIGHT: 128px"
											id="pnlSlipBookDispatch" border="0" cellSpacing="1" cellPadding="1" width="541">
											<TR>
												<TD colSpan="6"><B>Dispatch Slip Books</B></TD>
											</TR>
											<TR>
												<TD width="20%">Instruction Type</TD>
												<TD><SELECT style="WIDTH: 167px" id="lstInstructionCode" name="lstInstructionCode" runat="server"></SELECT></TD>
												<TD>Type of Issuance</TD>
												<TD><SELECT style="WIDTH: 130px" id="lstDispIssueType" name="lstDispIssueType" runat="server">
														<OPTION selected value="ALL">Both</OPTION>
														<OPTION value="N">New</OPTION>
														<OPTION value="M">Modification</OPTION>
													</SELECT></TD>
											</TR>
											<TR>
												<TD>Slip Series</TD>
												<TD colSpan="5"><INPUT style="WIDTH: 72px; HEIGHT: 20px" id="txtSlipDispatch_SlipSeries" class="InputText"
														onchange="CopyTo(this.value,'txtDmtRej_ToInstId')" maxLength="10" size="6" name="txtSlipDispatch_SlipSeries"
														runat="server">&nbsp; From <INPUT style="HEIGHT: 20px" id="txtSlipDispatch_FromSlipNo" class="InputText" onchange="CopyTo(this.value,'txtDmtRej_ToDrn')"
														maxLength="10" name="txtSlipDispatch_FromSlipNo" runat="server">&nbsp;To <INPUT style="HEIGHT: 20px" id="txtSlipDispatch_ToSlipNo" class="InputText" maxLength="10"
														name="txtSlipDispatch_ToSlipNo" runat="server"></TD>
											</TR>
											<TR>
												<TD>Client Id From</TD>
												<TD><INPUT style="HEIGHT: 20px" id="txtSlipDispatch_FromClientId" class="InputText" onblur="CopyTo(this.value,'txtSlipDispatch_ToClientId')"
														maxLength="8" name="txtSlipDispatch_FromClientId" runat="server">&nbsp;<BUTTON class="InputButton" id="cmdSearchClient9" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchClient_Onclick('txtSlipDispatch_FromClientId');"
														tabIndex="3" type="button" runat="server" value="Save">...</BUTTON></TD>
												<TD>To</TD>
												<TD><INPUT style="HEIGHT: 20px" id="txtSlipDispatch_ToClientId" class="InputText" maxLength="8"
														name="txtSlipDispatch_ToClientId" runat="server">&nbsp;<BUTTON class="InputButton" id="cmdSearchClient10" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchClient_Onclick('txtSlipDispatch_ToClientId');"
														tabIndex="3" type="button" runat="server" value="Save">...</BUTTON></TD>
												<TD></TD>
												<TD></TD>
											</TR>
											<TR>
												<TD>LocationId</TD>
												<TD colSpan="4"><INPUT style="HEIGHT: 20px" id="txtSlipDispatch_LocationId" class="InputText" maxLength="10"
														name="txtSlipDispatch_LocationId" runat="server">&nbsp;<INPUT style="WIDTH: 20px; HEIGHT: 20px" id="cmdLocationSearch" class="inputbutton" onclick="cmdSearchDispatchLocations_onclick()"
														value="..." type="button" name="cmdSearchLocations" runat="server"></TD>
												<TD></TD>
											</TR>
											<TR>
												<TD>Issued On From
												</TD>
												<TD><INPUT style="WIDTH: 82px; HEIGHT: 20px" id="txtSlipDispatch_IssuedOnFrom" class="InputText"
														value="dd/mm/yyyy" maxLength="10" name="txtSlipDispatch_IssuedOnFrom" runat="server"><font color="red">*</font>
												</TD>
												<TD>To</TD>
												<TD><INPUT style="WIDTH: 82px; HEIGHT: 20px" id="txtSlipDispatch_IssuedOnTo" class="InputText"
														value="dd/mm/yyyy" maxLength="10" name="txtSlipDispatch_IssuedOnTo" runat="server"><font color="red">*</font></TD>
												<TD></TD>
												<TD align="right"></TD>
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
										<div><asp:button accessKey="" id="cmdFirst" runat="server" Width="20px" CssClass="InputButton" Height="20px"
												Text="<<"></asp:button><asp:button accessKey="<" id="cmdPrev" runat="server" Width="20px" CssClass="InputButton" Height="20px"
												Text="<"></asp:button>&nbsp; Page &nbsp;
											<asp:label id="currentpg" runat="server" Width="16px">1</asp:label>&nbsp;of&nbsp;&nbsp;
											<asp:label id="TotalPg" runat="server" Width="19px">1</asp:label>&nbsp;
											<asp:button accessKey=">" id="cmdNext" runat="server" Width="20px" CssClass="InputButton" Height="20px"
												Text=">"></asp:button><asp:button accessKey="" id="cmdLast" runat="server" Width="20px" CssClass="InputButton" Height="20px"
												Text=">>"></asp:button>&nbsp;&nbsp;&nbsp;&nbsp; <INPUT style="DISPLAY: none; WIDTH: 29px; HEIGHT: 19px" id="txtRegistrarCode" size="1"
												name="Text1" runat="server"> <INPUT style="DISPLAY: none; WIDTH: 70px; HEIGHT: 19px" id="txtSelectionList" size="6"
												name="Text1" runat="server"></div>
										<DIV>&nbsp;</DIV>
										<DIV><asp:xml id="XmlDispatchDetails" runat="server"></asp:xml></DIV>
									</TD>
								</TR>
								<TR>
									<TD bgColor="silver" align="right">&nbsp; <INPUT accessKey="b" style="WIDTH: 90px; HEIGHT: 20px" id="cmdBacktoFilter" class="InputButton"
											onclick="cmdBacktoFilter_onclick();" value="Back" type="button">&nbsp; <INPUT accessKey="n" style="WIDTH: 90px; HEIGHT: 20px" id="cmdSend" language="javascript"
											class="InputButton" disabled onclick="return cmdSend_onclick()" value="Next" type="submit" name="cmdSend" runat="server">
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
									<td style="CURSOR: hand" id="Td1" class="clsTab" onclick="fnTabClick(1)" width="20%"><b>To
											<INPUT accessKey="r" style="WIDTH: 0px; HEIGHT: 0px" id="cmdRegAdd" class="InputButton"
												onclick="fnTabClick(1);" value="Back" type="button" name="Button1"></b></td>
									<td style="CURSOR: hand" id="Td2" class="clsTab" onclick="fnTabClick(2)" width="20%"><b>CC
											<INPUT accessKey="c" style="WIDTH: 0px; HEIGHT: 0px" id="cmdCcCliAdd" class="InputButton"
												onclick="fnTabClick(2);" value="Back" type="button" name="Button1"></b></td>
									<td class="clsTab" width="80%"></td>
								</TR>
								<TR id="RowToAddress">
									<TD colSpan="3"><asp:xml id="XmlDispatchAddress" runat="server"></asp:xml></TD>
								</TR>
								<TR style="DISPLAY: none" id="RowCcAddress" height="220">
									<TD colSpan="3"><asp:xml id="XmlCCAddress" runat="server"></asp:xml></TD>
								</TR>
								<TR>
									<TD bgColor="silver" colSpan="3" align="right"><INPUT accessKey="b" style="WIDTH: 90px; HEIGHT: 20px" id="cmdBackTodetails" class="InputButton"
											value="Back" type="submit" name="cmdSearch" runat="server"> <INPUT accessKey="s" style="DISPLAY: none; WIDTH: 90px; HEIGHT: 20px" id="cmdDispatch"
											class="InputButton" onclick="return ValidateDispatch('Pg');" value="Send" type="submit" name="Submit1" runat="server">&nbsp;
										<INPUT accessKey="a" style="WIDTH: 90px; HEIGHT: 20px" id="cmdDispatchAll" class="InputButton"
											onclick="return ValidateDispatch('All');" value="Send" type="submit" name="Submit1"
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
										<asp:label id="lblGnrlCrsPnd" runat="server" Width="229px" Font-Size="X-Small" Font-Bold="True"></asp:label></TD>
								</TR>
								<tr>
									<td>
										<TABLE id="pnlGnrlCrspndMainFilter" border="0" cellSpacing="0" cellPadding="0" width="100%">
											<TR>
												<TD width="20%"><INPUT id="cmbNsdl" onclick="FillNsdlAddress();" value="NSDL" CHECKED type="radio" name="GnCorrespondence"
														runat="server">&nbsp;NSDL</TD>
												<TD width="20%"><INPUT id="cmbSebi" onclick="FillSebiAddress();" value="SEBI" type="radio" name="GnCorrespondence"
														runat="server">&nbsp;SEBI</TD>
												<TD width="20%"><INPUT id="cmbOtherDp" onclick="ShowGnrlCrspndFilter();ShowOtherDPDetails();GnrlCrspndTypeSelection('OtherDp');"
														value="Other DP" type="radio" name="GnCorrespondence" runat="server">&nbsp;OTHER 
													DP</TD>
												<TD width="20%"><INPUT id="cmbRegistrar" onclick="ShowGnrlCrspndFilter();ShowRegistarDetails();GnrlCrspndTypeSelection('Registrar');"
														value="REGISTRAR" type="radio" name="GnCorrespondence" runat="server">&nbsp;REGISTRAR</TD>
												<TD width="20%"><INPUT id="cmbClient" onclick="ShowGnrlCrspndFilter();ShowClientDetails();GnrlCrspndTypeSelection('Client');"
														value="CLIENT" type="radio" name="GnCorrespondence" runat="server">&nbsp;CLIENT</TD>
											</TR>
											<TR height="180" vAlign="top">
												<TD colSpan="5">
													<TABLE style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; DISPLAY: none; BORDER-LEFT: 1px solid; BORDER-BOTTOM: 1px solid"
														id="pnlGnrlCrspndFilter" border="0" cellSpacing="0" cellPadding="0" width="100%">
														<TR>
															<TD style="WIDTH: 105px">Id From</TD>
															<TD colSpan="2"><INPUT style="WIDTH: 94px; HEIGHT: 20px" id="txtGnrl_FromClientId" class="InputText" onblur="CopyTo(this.value,'txtGnrl_ToClientId')"
																	maxLength="8" size="10" name="txtGnrl_FromClientId" runat="server">&nbsp;&nbsp;&nbsp; 
																To&nbsp;&nbsp; <INPUT style="WIDTH: 94px; HEIGHT: 20px" id="txtGnrl_ToClientId" class="InputText" maxLength="8"
																	size="10" name="txtGnrl_ToClientId" runat="server"></TD>
															<TD></TD>
															<TD vAlign="middle">&nbsp;</TD>
														</TR>
														<TR>
															<TD style="WIDTH: 105px">Name</TD>
															<TD colSpan="3"><INPUT style="WIDTH: 219px; HEIGHT: 20px" id="txtGnrl_ClientName" class="InputText" maxLength="50"
																	size="31" name="txtGnrl_ClientName" runat="server">
															</TD>
															<TD></TD>
														</TR>
														<TR>
															<TD style="WIDTH: 105px">Pin&nbsp;Code
															</TD>
															<TD style="WIDTH: 198px"><INPUT style="WIDTH: 94px; HEIGHT: 20px" id="txtPinCode" class="InputText" maxLength="6"
																	size="10" name="txtPinCode" runat="server"></TD>
															<TD style="WIDTH: 22px"></TD>
															<TD></TD>
															<TD vAlign="middle"></TD>
														</TR>
													</TABLE>
													<TABLE style="DISPLAY: none; HEIGHT: 170px" id="pnlClient" border="0" cellSpacing="1" cellPadding="1"
														width="100%">
														<TR>
															<TD style="WIDTH: 105px">Select client types</TD>
															<TD style="WIDTH: 198px"></TD>
															<TD style="WIDTH: 22px"></TD>
															<TD></TD>
															<TD vAlign="middle"></TD>
														</TR>
														<TR>
															<TD style="WIDTH: 105px; HEIGHT: 13px">Individual</TD>
															<TD style="WIDTH: 95px; HEIGHT: 13px" colSpan="3"><asp:checkboxlist id="chkListSimple" runat="server" Width="352px" RepeatDirection="Horizontal" RepeatColumns="5"></asp:checkboxlist></TD>
															<TD style="HEIGHT: 13px" vAlign="middle"></TD>
														</TR>
														<TR>
															<TD style="WIDTH: 105px; HEIGHT: 13px">Corporate</TD>
															<TD style="WIDTH: 95px; HEIGHT: 13px" colSpan="3"><asp:checkboxlist id="chkListCorp" runat="server" Width="392px" RepeatDirection="Horizontal"></asp:checkboxlist></TD>
															<TD style="HEIGHT: 13px" vAlign="middle"></TD>
														</TR>
														<TR>
															<TD style="WIDTH: 105px">Clearing Member</TD>
															<TD style="WIDTH: 198px"><asp:checkboxlist id="chkListCm" runat="server" Width="240px" RepeatDirection="Horizontal"></asp:checkboxlist></TD>
															<TD style="WIDTH: 22px"></TD>
															<TD></TD>
															<TD vAlign="middle"></TD>
														</TR>
														<TR>
															<TD style="WIDTH: 105px">Misc.</TD>
															<TD colSpan="2"><INPUT id="chkStaffAcct" tabIndex="27" type="checkbox" name="chkStaffAcct" runat="server">Staff 
																Accounts</TD>
															<TD></TD>
															<TD vAlign="middle"></TD>
														</TR>
														<TR>
															<TD style="WIDTH: 105px; HEIGHT: 13px">Special Account</TD>
															<TD style="WIDTH: 198px; HEIGHT: 13px"><asp:checkboxlist id="ChkSpecialAcct" tabIndex="6" runat="server" Width="240px" Height="24px" RepeatDirection="Horizontal"
																	RepeatColumns="4">
																	<asp:ListItem Value="1">Blind</asp:ListItem>
																	<asp:ListItem Value="2">Handicapped</asp:ListItem>
																	<asp:ListItem Value="4">Illiterate</asp:ListItem>
																	<asp:ListItem Value="64">Senior Citizen</asp:ListItem>
																</asp:checkboxlist></TD>
															<TD style="WIDTH: 22px; HEIGHT: 13px"></TD>
															<TD style="HEIGHT: 13px"></TD>
															<TD style="HEIGHT: 13px" vAlign="middle"></TD>
														</TR>
														<TR>
															<TD style="WIDTH: 105px">Grouped Clients</TD>
															<TD colSpan="3"><INPUT style="WIDTH: 67px; HEIGHT: 20px" id="txtGroupID" class="InputText" tabIndex="15"
																	maxLength="9" size="5" name="txtGroupID" runat="server">&nbsp;
																<asp:textbox id="txtGroup" tabIndex="16" runat="server" Width="272px" CssClass="InputText" Height="20px"
																	MaxLength="50" Enabled="False"></asp:textbox>&nbsp;<INPUT style="WIDTH: 20px; HEIGHT: 20px" id="cmdGroupSearch" class="InputButton" tabIndex="17"
																	onclick="cmdGroupSearch_onclick();" value="..." type="button" name="cmdGroupSearch" runat="server"></TD>
															<TD vAlign="middle"></TD>
														</TR>
													</TABLE>
													<TABLE style="DISPLAY: none; HEIGHT: 170px" id="pnlNsdlSebi" border="0" cellSpacing="1"
														cellPadding="1" width="100%">
														<TR>
															<TD width="15%">Code</TD>
															<TD width="40%"><INPUT style="WIDTH: 92px; HEIGHT: 20px" id="txtGnrl_NSDL_SEBI_ID" class="InputText" maxLength="50"
																	size="10" name="Text3" runat="server">&nbsp;</TD>
															<TD width="40%" align="right">
																<TABLE style="DISPLAY: none; WIDTH: 220px; HEIGHT: 26px" id="pnlConsignmentNo" border="0"
																	cellSpacing="0" cellPadding="0">
																	<TR>
																		<TD>Consign No</TD>
																		<TD><INPUT style="WIDTH: 142px; HEIGHT: 20px" id="txtConsignmentNo" class="InputText" maxLength="10"
																				size="18" name="Text1" runat="server"></TD>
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
														onclick="return validate_Nsdl_Sebi_Dispatch();" value="Send" type="submit" name="Submit1" runat="server"></TD>
											</TR>
										</TABLE>
										<TABLE style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; DISPLAY: none; BORDER-LEFT: 1px solid; BORDER-BOTTOM: 1px solid"
											id="pnlGnlrCrspndDetails" border="0" cellSpacing="0" cellPadding="0" width="100%">
											<TR>
												<TD><asp:xml id="XmlGnrlCorrespondence" runat="server"></asp:xml></TD>
											</TR>
											<TR>
												<TD bgColor="silver" align="right">&nbsp; <INPUT accessKey="b" style="WIDTH: 90px; HEIGHT: 20px" id="cmdBackGnrlCrspnd1" class="InputButton"
														onclick="cmdBacktoFilter1_onclick();" value="Back" type="button" name="Button5">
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
												<TD bgColor="silver" align="right">&nbsp; <INPUT accessKey="b" style="WIDTH: 90px; HEIGHT: 20px" id="cmdBackGnrlCrspnd2" language="javascript"
														class="InputButton" onclick="cmdBacktoFilter1_onclick()" value="Back" type="button" name="cmdSearch">
													<INPUT accessKey="s" style="WIDTH: 90px; HEIGHT: 20px" id="cmdGnrlCrspndFinish" class="InputButton"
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
					<TR style="DISPLAY: none" id="pnlPrint">
						<TD>
							<table width="100%">
								<tr>
									<td><asp:label id="lblPrint" runat="server" Width="400px" Font-Size="X-Small" Font-Bold="True">Record Saved Successfully.</asp:label></td>
								</tr>
								<TR>
									<TD>Dispatch Nos.&nbsp;
										<asp:label id="lblCsvDispatchNos" runat="server" Width="288px"></asp:label></TD>
								</TR>
								<tr>
									<td align="right"><INPUT accessKey="v" style="DISPLAY: none; VISIBILITY: hidden; WIDTH: 90px; HEIGHT: 20px"
											id="cmdViewDispatch" class="InputButton" onclick="cmdViewDispatch_onclick()" value="View Dispatch"
											type="button" name="cmdViewDispatch">&nbsp; <INPUT accessKey="l" style="DISPLAY: none; VISIBILITY: hidden; WIDTH: 90px; HEIGHT: 20px"
											id="cmdPrintLabels" class="InputButton" onclick="cmdPrintLabels_Onclick()" value="Print Lables" type="button" name="cmdPrintLabels">&nbsp;<INPUT accessKey="p" style="WIDTH: 90px; HEIGHT: 20px" id="cmdPrint" class="InputButton"
											value="Print" type="submit" name="cmdSearch" runat="server"> <INPUT accessKey="f" style="DISPLAY: inline; WIDTH: 90px; HEIGHT: 20px" id="cmdBackToMainPage"
											class="InputButton" value="Finish" type="submit" name="cmdBackToMainPage" runat="server">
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
		<div style="DISPLAY: none; Z-INDEX: 102; LEFT: 550px; COLOR: #ff0033; POSITION: absolute; TOP: 18px; BACKGROUND-COLOR: #ffffcc"
			id="divErrors" runat="server"></SPAN></div>
		<P>&nbsp;</P>
		<P>&nbsp;</P>
	</body>
</HTML>
