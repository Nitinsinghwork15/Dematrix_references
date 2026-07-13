<%@ Page language="c#" Codebehind="frmKYCDispatch.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.frmKYCDispatch" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>frmKYCDispatch</title>
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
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
		<script>
	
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
		function getCourierDetails(courierCode)
		{
			return true;
		}
		function AddRemoveSelection(Selection,chkFlag)
		{
			//var NoOfRecSelected = trim(document.all("txtNoOfRecSelected").value);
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
			var sRes="";
			sRes=Selections.length - 1;
			//document.all("txtNoOfRecSelected").value = Selections.length - 1;
			document.all("hdnSelectedRecs").value = sRes;
			if(sRes > 0)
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
	retVal = window.showModalDialog("../core/CourierMasterHelpList.htm"); 
	if(retVal == null)
		return;
	document.all("txtCourier").value=retVal.CourierCode;
	document.all("txtCourierName").value=retVal.CourierName;
	}

	function CopyTo(mVal,ctrl)
	{
	document.all(ctrl).value=mVal;
	}
		

	function cmdBacktoFilter_onclick()
	{
	
	//BindRegistrarList(document.all("txtRegistrarCode").value);
	document.all("hdnPanel").value ="pnlFilter";
	document.all("lstDocumentType").disabled=false;
	document.all("txtCourier").readOnly=false;
	//document.all("txtCourier").disabled = false; 
	document.all("cmdSearchCourier").disabled=false;
	//document.all("chkUseCourierMap").disabled=false;
	//document.all("txtNoOfRecSelected").value=0;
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

	function cmdSearchOnClick()
	{
	
		if(document.all("lstDocumentType").value == 0 )
		{
			alert("Select Document Type");
			return false;
		}
		
		if(document.all("lstDispatchMode").value == 5 )
		{
			alert("Dispatch mode Branch can to be applicable to this Document type.");
			return false;
		}
		
		var sRetValue = true 
		var txtFromEntry = document.all("txtFromEntry").value ;
		var txtToEntry  = document.all("txtToEntry").value ;
		
		var txtFromAuth = document.all("txtFromAuthDate").value ;
		var txtToAuthDate  = document.all("txtToAuthDate").value ;
		
		var txtFromExportDate = document.all("txtFromExportDate").value ;
		var txtToExportDate  = document.all("txtToExportDate").value ;
		
		var txtFromKRAId = document.all("txtFromKRAId").value ;
		var txtToKRAId  = document.all("txtToKRAId").value ;
		
		var txtFromBoRefId = document.all("txtFromIntRefId").value ;
		var txtToBoRefId  = document.all("txtToIntRefId").value ;
		
		var txtFromBatchNo = document.all("txtFromBatchNo").value ;
		var txtToBatchNo  = document.all("txtToBatchNo").value ;
		
		var txtDispDate = document.all("txtDispDate").value ;
		
		var sError="" ;
		
		
		if((txtFromBoRefId=="" && txtToBoRefId!= "") || (txtToBoRefId=="" && txtFromBoRefId!= ""))
		{
			sError = sError +"Enter valid BO Ref number range" +"\n";
		}
		if(txtFromBoRefId !="" && txtToBoRefId != "")
		{
			if(txtFromBoRefId > txtToBoRefId )
			sError = sError +"To BO Ref number must be greater than From BO Ref number" +"\n";
		}
		
		if((txtFromKRAId=="" && txtToKRAId!= "") || (txtToKRAId=="" && txtFromKRAId!= ""))
		{
			sError = sError +"Enter valid KRA Id range" +"\n";
		}
		if(txtFromKRAId !="" && txtToKRAId != "")
		{
			if(txtFromKRAId > txtToKRAId)
			sError = sError +"To KRA Id must be greater than From KRA Id" +"\n";
		}
		
		if((txtFromBatchNo=="" && txtToBatchNo!= "") || (txtToBatchNo=="" && txtFromBatchNo!= ""))
		{
			sError = sError +"Enter valid Batch Number range" +"\n";
		}
		if(txtFromBatchNo !="" && txtToBatchNo != "")
		{
			if(txtFromBatchNo > txtToBatchNo)
			sError = sError +"To Batch Number must be greater than From Batch Number" +"\n";
		}
		
		if(txtDispDate=="dd/mm/yyyy")
		{
			sError = sError +"Enter Dispatch date" +"\n";
		}
		
		if((txtFromEntry=="dd/mm/yyyy" && txtToEntry!= "dd/mm/yyyy") || (txtToEntry=="dd/mm/yyyy" && txtFromEntry!= "dd/mm/yyyy"))
		{
			sError = sError +"Enter valid Entry date range" +"\n";
		}
		
		if(txtFromEntry!="dd/mm/yyyy" && txtToEntry != "dd/mm/yyyy" )
		{
			if((isDate(txtFromEntry,'dd/mm/yyyy')) && isDate(txtToEntry,'dd/mm/yyyy'))		
			{
				if(!compareDates(txtFromEntry,txtToEntry))
				{
				sError = sError +"Entry To date must be greater than Entry From date" +"\n";
				
				}
			}
			else
			{
				return false;
			}
		}
		
			
		if((txtFromAuth=="dd/mm/yyyy" && txtToAuthDate!= "dd/mm/yyyy") || (txtToAuthDate=="dd/mm/yyyy" && txtFromAuth!= "dd/mm/yyyy"))
		{
			sError = sError +"Enter valid Authorisation date range" +"\n";
		}

		if(txtFromAuth!="dd/mm/yyyy" && txtToAuthDate != "dd/mm/yyyy" )
		{
			if((isDate(txtFromAuth,'dd/mm/yyyy')) && isDate(txtToAuthDate,'dd/mm/yyyy'))		
			{
				if(!compareDates(txtFromAuth,txtToAuthDate))
				{
				sError = sError +"Authorisation To date must be greater than Authorisation From date" +"\n";
				
				}
			}
			else
			{
				return false;
			}
		}
		if((txtFromExportDate=="dd/mm/yyyy" && txtToExportDate!= "dd/mm/yyyy") || (txtToExportDate=="dd/mm/yyyy" && txtFromExportDate!= "dd/mm/yyyy"))
		{
			sError = sError +"Enter valid Export date range" +"\n";
		}

		if(txtFromExportDate!="dd/mm/yyyy" && txtToExportDate != "dd/mm/yyyy" )
		{
			if((isDate(txtFromExportDate,'dd/mm/yyyy')) && isDate(txtToExportDate,'dd/mm/yyyy'))		
			{
				if(!compareDates(txtFromExportDate,txtToExportDate))
				{
				sError = sError +"Export To date must be greater than Export From date"+"\n";
				
				}
			}
			else
			{
				return false;
			}
		}
		
		if(sError!="")
		{
			alert(sError);
			return false;
		}
		else
			return true;
			
	
	}
	function body_onload()
	{
		try{document.all("lstDocumentType").focus();} catch(e){}
		showPanel();	
		
		 var NoOfRecSelected =  document.all("hdnSelectedRecs").value;
		
		 if(NoOfRecSelected == '0' || NoOfRecSelected == "" )
		{
			//document.all("cmdGnrlCrspndSend").disabled = true; 
			document.all("cmdSend").disabled = true; 
		}
		else
		{
			//document.all("cmdGnrlCrspndSend").disabled = false; 
			document.all("cmdSend").disabled = false; 
		}
		
		if(document.all("hdnMode").value == "NDML")
		{
			loadjscssfile("../NSDL/css/eDPBOSS.css", "css") ;
			loadjscssfile("../NSDL/css/tabsheet.css", "css") ;
			loadjscssfile("../NSDL/css/menu.css", "css") ;
		}
		else
		{
			loadjscssfile("../CDSL/css/eDPBOSS.css", "css");
			loadjscssfile("../CDSL/css/tabsheet.css", "css") ;
			loadjscssfile("../CDSL/css/menu.css", "css") ;
		}
	}
	
	function loadjscssfile(filename, filetype)
	{
	if (filetype=="js")
	{ //if filename is a external JavaScript file
		var fileref=document.createElement('script');
		fileref.setAttribute("type","text/javascript");
		fileref.setAttribute("src", filename);
	}
	else if (filetype=="css")
	{ //if filename is an external CSS file
		var fileref=document.createElement("link");
		fileref.setAttribute("rel", "stylesheet");
		fileref.setAttribute("type", "text/css");
		fileref.setAttribute("href", filename);
	}
	if (typeof fileref!="undefined")
		document.getElementsByTagName("head")[0].appendChild(fileref);
	}
	
	function loadjscssfile(filename, filetype){
		if (filetype=="js"){ //if filename is a external JavaScript file
		var fileref=document.createElement('script')
		fileref.setAttribute("type","text/javascript")
		fileref.setAttribute("src", filename)
		}
		else if (filetype=="css"){ //if filename is an external CSS file
		var fileref=document.createElement("link")
		fileref.setAttribute("rel", "stylesheet")
		fileref.setAttribute("type", "text/css")
		fileref.setAttribute("href", filename)
		}
		if (typeof fileref!="undefined")
		document.getElementsByTagName("head")[0].appendChild(fileref)
		}
		
	function addhandlers(f)
	{
      for(var i = 0; i < f.length; i++){
         var e = f[i];      
         
        // Dates        
               if (e.name == "txtFromEntry" ||  
				e.name == "txtToEntry" || 
				e.name == "txtFromAuthDate" || 
				e.name == "txtToAuthDate" || 
				e.name == "txtFromExportDate" || 
				e.name == "txtToExportDate" ||
				e.name == "txtDispDate") 

			{        
				//old event e.onkeypress = new Function ("eventHandler('DATE')") ;		
				e.onkeydown = new Function("date_onkeydown();");								
			}        
			else if (e.name == "txtFromIntRefId" ||
		 e.name == "txtToIntRefId" ||	
		 e.name == "txtHolderName" )
			{        
				e.onkeypress = new Function ("eventHandler('STRING1')") ;	
			}    
		 else if (
			 
		 e.name == "txtFromBatchNo" ||
		 e.name == "txtToBatchNo" || 
		 e.name == "txtFromKRAId" || 
		 e.name == "txtToKRAId"
		 )
			{        
				e.onkeypress = new Function ("eventHandler('NUMBER')") ;	
			}    
		
		else if (e.name == "txtRemarks" )
			{        
				e.onkeypress = new Function ("eventHandler('STRING')") ;	
			}    
		if(e.name == "txtPAN")
			{
				e.onkeypress = new Function ("eventHandler('PAN','')") ;
			}   
		}  
		 return true ;
	}
	
	function lstDocumentType_onChange()
	{
		
		//document.all("pnlFilter").style.display="inline";
		var docType = document.all("lstDocumentType").value;
		document.all("hdnDocType").value = docType;
		
		if(docType != "")
		{
		document.all("pnlFilter").style.display="inline";
		document.all("pnlDispatchDetails").style.display="none"
		}
		document.all("hdnSelectedRecs").value="";
		
		
	}
	

	
	
	function showPanel()
	{
			
		lstDocumentType_onChange();
		lstDispatchMode_onchange();

		var docType = document.all("lstDocumentType").value;
		var mVisiblePanel = document.all("hdnPanel").value;
		//alert(mVisiblePanel);
		if(mVisiblePanel=="")
		{
		//document.all("pnlFilter").style.display="none";
		//document.all("pnlGeneralCorrespondence").style.display="none";
		document.all("lstDocumentType").disabled=false;
		document.all("lstDocumentType").value="0";
		document.all("txtRemarks").value="";
		//document.all("txtConsignmentNo").value="";
		document.all("txtCourier").value="";
		document.all("txtCourierName").value="";
		document.all("pnlDispatchDetails").style.display="none";
		}
		if(mVisiblePanel=="pnlFilter")
		{
			/*if(docType=="1")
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
			}*/
			document.all("pnlFilter").style.display="inline";
			document.all("pnlDispatchDetails").style.display="none";
			document.all("pnlNavigationTo").style.display="none";
		}
		
		if(mVisiblePanel=="pnlDispatchDetails")
		{
				
				document.all("pnlFilter").style.display="none";
				document.all("pnlDispatchDetails").style.display="inline";
			/*if(docType=="1")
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
			}*/
			
		}
		if(mVisiblePanel=="pnlDispatchAddress")
		{
			document.all("pnlFilter").style.display="none";
			document.all("pnlDispatchAddress").style.display="inline";
			document.all("pnlDispatchDetails").style.display="none";
			document.all("pnlNavigationTo").style.display="inline";
		}
		
		if(mVisiblePanel=="pnlPrint")
		{
			document.all("pnlPrint").style.display="inline";
			document.all("pnlFilter").style.display="none";
			document.all("pnlDispatchAddress").style.display="none";
			document.all("pnlDispatchDetails").style.display="none";
			document.all("pnlNavigationTo").style.display="none";
			//document.all("pnlNavigation").style.display="none";
			//document.all("pnlNavigationTo").style.display="none";
			//document.all("pnlNavigationCc").style.display="none";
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
		}
			var BusinessDate = window.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;
			var DispDate = document.all("txtDispDate").value;
			if((!ValidateDate(DispDate)) || (DispDate == "dd/mm/yyyy"))
			{
				sErrors = sErrors + "\n" + "Invalid Dispatch Date";
			}
				
			if(DispDate != "dd/mm/yyyy")
			{
				if((isDate(DispDate,'dd/mm/yyyy')))	
				{
				
				}
				else
				{
					return false;
				}	
		
			}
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
	
	function lstDispatchMode_onchange()
	{
	
		var DispatchMode = document.all("lstDispatchMode").value;
		document.all("hdnDispatchMode").value = DispatchMode;
		if(DispatchMode == '2')
		{		
			document.all("txtCourier").style.display="inline";
			document.all("txtCourierName").style.display="inline";
			document.all("cmdSearchCourier").style.display="inline";
			document.all("lblCourierCode").style.display="inline";
			
		}
		else
		{
			document.all("txtCourier").style.display="none";
			document.all("txtCourierName").style.display="none";
			document.all("cmdSearchCourier").style.display="none";
			document.all("lblCourierCode").style.display="none";
		}	
	}
	
	
	function cmdPrintOnClick()
	{
		var sError = "";
		
			//Get_DP_Details();
			
			var ExpType="";
			var Display="";
			ExpType=document.all("ExportType").value;
			var xml1="";
			var DOCUMENT_TYPE=document.all("hdnDocType").value;  
			var DISPATCH_MODE ="NULL"; 
			var COURIER_CODE ="NULL";   
			var KRA_ACK_ID_FROM="NULL";  
			var KRA_ACK_ID_TO="NULL";  
			var CSV_KRA_ACK_ID =document.all("txtSelectionList").value;  
			var DISPATCH_SR_NO_FROM="NULL";  
			var DISPATCH_SR_NO_TO="NULL"; 
			var DISPATCH_DATE_FROM="NULL"; 
			var DISPATCH_DATE_TO="NULL"; 
			
			var BO_REF_NO_FROM="NULL"; 
			var BO_REF_NO_TO="NULL"; 
			
			var BATCH_FROM="NULL"; 
			var BATCH_TO="NULL"; 
			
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
	
	
	
		</script>
	</HEAD>
	<body onload="InitializeMenuArea();addhandlers(document.all);body_onload();">
		<DIV style="Z-INDEX: 1; LEFT: 50px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 5px">
			<form id="frmKYCDispatch" method="post" runat="server">
				<TABLE id="Table1" cellSpacing="0" cellPadding="0" width="100%" border="0">
					<TR>
						<TD style="HEIGHT: 10px"><asp:label id="lblTitle" runat="server" CssClass="PageTitle" Width="334px">KYC Document Tracking System</asp:label><INPUT id="hdnFilterFlag" style="WIDTH: 18px; HEIGHT: 19px" type="hidden" size="1" name="Hidden1"
								runat="server"> <INPUT id="hdnDematDispatch" style="WIDTH: 18px; HEIGHT: 19px" type="hidden" size="1" name="hdnDematDispatch"
								runat="server"> <INPUT id="hdnDematDispatchAddress" style="WIDTH: 18px; HEIGHT: 19px" type="hidden" size="1"
								name="hdnDematDispatch" runat="server"> <INPUT id="hdnPanel" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="hdnDematDispatch"
								runat="server"> <INPUT id="hdnCourierPin" style="WIDTH: 18px; HEIGHT: 19px" type="hidden" size="1" name="hdnCourierPin"
								runat="server"> <INPUT id="hdnDispatchMode" style="WIDTH: 18px; HEIGHT: 19px" type="hidden" size="1" name="hdnDematDispatch"
								runat="server"> <INPUT id="hdnDocType" style="WIDTH: 8px; HEIGHT: 19px" type="hidden" size="1" name="hdnDematDispatch"
								runat="server"><INPUT id="hdnMode" style="WIDTH: 8px; HEIGHT: 19px" type="hidden" size="1" name="hdnMode"
								runat="server"></TD>
					</TR>
					<TR>
						<TD><asp:label id="lblMessage" runat="server" ForeColor="Red" WIDTH="444px"></asp:label>&nbsp;&nbsp;&nbsp;</TD>
					</TR>
					<tr>
						<td style="HEIGHT: 80px">
							<TABLE id="pnltbHeader" style="BORDER-RIGHT: lightsteelblue 1px solid; BORDER-TOP: lightsteelblue 1px solid; BORDER-LEFT: lightsteelblue 1px solid; BORDER-BOTTOM: lightsteelblue 1px solid"
								cellSpacing="1" cellPadding="1" width="100%" border="0">
								<TR>
									<td style="WIDTH: 165px" width="165">Document Type</td>
									<td style="WIDTH: 259px"><SELECT id="lstDocumentType" style="WIDTH: 238px" onchange="lstDocumentType_onChange();"
											name="lstDocumentType" runat="server">
											<OPTION value="0" selected>-- Select Document Type --</OPTION>
										</SELECT></td>
									<td style="WIDTH: 142px" width="142">Remarks</td>
									<td style="WIDTH: 264px"><INPUT class="inputtext" id="txtRemarks" style="WIDTH: 260px; HEIGHT: 20px" type="text"
											maxLength="50" name="txtRemarks" runat="server"><FONT color="red">*</FONT></td>
									<td></td>
									<td></td>
								</TR>
								<tr>
									<TD style="WIDTH: 165px" width="165">Dispatch&nbsp;Mode&nbsp;&nbsp;</TD>
									<TD style="WIDTH: 259px" width="259"><SELECT id="lstDispatchMode" style="WIDTH: 145px" onchange="lstDispatchMode_onchange()"
											name="Select1" runat="server"></SELECT></TD>
									<TD style="WIDTH: 142px" width="142"><asp:label id="lblCourierCode" runat="server" ForeColor="Black" WIDTH="128px">Courier Code</asp:label></TD>
									<TD style="WIDTH: 264px" width="264"><INPUT class="InputText" id="txtCourier" onblur="return getCourierDetails(document.all('txtCourier').value);"
											style="WIDTH: 62px; HEIGHT: 20px" type="text" maxLength="8" size="5" name="Text1" runat="server">&nbsp;<INPUT class="InputText" id="txtCourierName" style="WIDTH: 168px; HEIGHT: 20px" readOnly
											type="text" maxLength="10" size="22" name="Text1" runat="server">&nbsp;<INPUT class="InputButton" id="cmdSearchCourier" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchCourier_onclick();"
											type="button" value="..." name="cmdSearchFormatIds" runat="server"></TD>
									<TD></TD>
									<TD></TD>
								</tr>
								<TR>
									<TD style="WIDTH: 165px">Dispatch Date</TD>
									<TD style="WIDTH: 259px"><INPUT class="InputText" id="txtDispDate" style="WIDTH: 80px; HEIGHT: 20px" tabIndex="0"
											type="text" maxLength="10" size="10" value="dd/mm/yyyy" name="txtDispDate" runat="server"><FONT color="red">*</FONT></TD>
									<TD style="WIDTH: 142px"></TD>
									<TD style="WIDTH: 264px"></TD>
									<TD></TD>
									<TD></TD>
								</TR>
							</TABLE>
						</td>
					</tr>
					</TR>
					<TR>
						<td width="100%">
							<table width="100%">
								<TR id="pnlNavigation" style="DISPLAY: none" runat="server">
									<TD></TD>
								</TR>
								<TR id="pnlNavigationTo" style="DISPLAY: none" runat="server">
									<TD>
										<asp:button id="cmdFirstTo" accessKey="{" designtimesp="17389" runat="server" CssClass="InputButton"
											Width="20px" Height="20px" Text="<<"></asp:button><asp:button id="cmdPrevTo" accessKey="<" runat="server" CssClass="InputButton" Width="20px"
											Height="20px" Text="<"></asp:button>&nbsp; Page &nbsp;
										<asp:label id="currentpgTO" runat="server" Width="16px">1</asp:label>&nbsp;of&nbsp;&nbsp;
										<asp:label id="TotalPgTo" runat="server" Width="19px">1</asp:label>&nbsp;
										<asp:button id="cmdNextTo" accessKey=">" runat="server" CssClass="InputButton" Width="20px"
											Height="20px" Text=">"></asp:button>
										<asp:button id="cmdLastTo" accessKey="}" designtimesp="17394" runat="server" CssClass="InputButton"
											Width="20px" Height="20px" Text=">>"></asp:button>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</TD>
								</TR>
							</table>
						</td>
					</TR>
					<TR id="pnlFilter">
						<TD>
							<TABLE id="Table7" cellSpacing="0" cellPadding="0" width="100%" border="0">
								<TR vAlign="top">
									<TD>
										<TABLE id="pnlFilterDematRejections" style="BORDER-RIGHT: lightsteelblue 1px solid; BORDER-TOP: lightsteelblue 1px solid; BORDER-LEFT: lightsteelblue 1px solid; BORDER-BOTTOM: lightsteelblue 1px solid"
											cellSpacing="1" cellPadding="1" width="100%" border="0">
											<TR>
												<td style="WIDTH: 165px" width="165">PAN
												</td>
												<td style="WIDTH: 259px"><INPUT class="InputText" id="txtPAN" style="WIDTH: 88px; HEIGHT: 20px" type="text" maxLength="10"
														size="9" name="txtPAN" runat="server">&nbsp;</td>
												<td style="WIDTH: 142px" width="142">Holder Name</td>
												<td style="WIDTH: 234px"><INPUT class="InputText" id="txtHolderName" style="WIDTH: 264px; HEIGHT: 20px" tabIndex="0"
														type="text" maxLength="105" size="38" name="txtHolderName" runat="server">&nbsp;</td>
												<td></td>
												<td></td>
											</TR>
											<tr>
												<TD style="WIDTH: 165px" width="165">BO&nbsp;Ref Number&nbsp;From</TD>
												<TD style="WIDTH: 259px" width="259"><INPUT class="InputText" id="txtFromIntRefId" style="WIDTH: 88px; HEIGHT: 20px" type="text"
														maxLength="35" onchange="CopyTo(this.value,'txtToIntRefId')" size="9" name="txtFromIntRefId" runat="server">&nbsp;&nbsp;To
													<INPUT class="InputText" id="txtToIntRefId" style="WIDTH: 88px; HEIGHT: 20px" type="text"
														maxLength="35" size="9" name="txtToIntRefId" runat="server"></TD>
												<TD style="WIDTH: 142px" width="142">Entry Date From</TD>
												<TD style="WIDTH: 234px" width="234"><INPUT class="InputText" id="txtFromEntry" style="WIDTH: 80px; HEIGHT: 20px" tabIndex="0"
														type="text" maxLength="10" size="8" value="dd/mm/yyyy" name="txtFromEntry" runat="server">&nbsp;To
													<INPUT class="InputText" id="txtToEntry" style="WIDTH: 80px; HEIGHT: 20px" tabIndex="0"
														type="text" maxLength="10" size="8" value="dd/mm/yyyy" name="txtToEntry" runat="server"></TD>
												<TD></TD>
												<TD></TD>
											</tr>
											<TR>
												<TD style="WIDTH: 165px">KRA Id&nbsp;From</TD>
												<TD style="WIDTH: 259px"><INPUT class="InputText" id="txtFromKRAId" style="WIDTH: 88px; HEIGHT: 20px" type="text"
														maxLength="16" onchange="CopyTo(this.value,'txtToKRAId')" size="9" name="txtFromKRAId" runat="server">&nbsp; 
													To <INPUT class="InputText" id="txtToKRAId" style="WIDTH: 88px; HEIGHT: 20px" type="text"
														maxLength="16" size="9" name="txtToKRAId" runat="server"></TD>
												<TD style="WIDTH: 142px">Authorisation Date From</TD>
												<TD style="WIDTH: 234px"><INPUT class="InputText" id="txtFromAuthDate" style="WIDTH: 80px; HEIGHT: 20px" tabIndex="0"
														type="text" maxLength="10" size="8" value="dd/mm/yyyy" name="txtFromAuthDate" runat="server">&nbsp;To
													<INPUT class="InputText" id="txtToAuthDate" style="WIDTH: 80px; HEIGHT: 20px" tabIndex="0"
														type="text" maxLength="10" size="8" value="dd/mm/yyyy" name="txtToAuthDate" runat="server"></TD>
												<TD></TD>
												<TD></TD>
											</TR>
											<TR>
												<TD style="WIDTH: 165px">KRA Batch No.&nbsp;From</TD>
												<TD style="WIDTH: 259px"><INPUT class="InputText" id="txtFromBatchNo" style="WIDTH: 88px; HEIGHT: 20px" type="text"
														maxLength="8" onchange="CopyTo(this.value,'txtToBatchNo')" size="9" name="txtFromBatchNo" runat="server">&nbsp; 
													To <INPUT class="InputText" id="txtToBatchNo" style="WIDTH: 88px; HEIGHT: 20px" type="text"
														maxLength="8" size="9" name="txtToBatchNo" runat="server"></TD>
												<TD style="WIDTH: 142px">Export Date From</TD>
												<TD style="WIDTH: 234px"><INPUT class="InputText" id="txtFromExportDate" style="WIDTH: 80px; HEIGHT: 20px" tabIndex="0"
														type="text" maxLength="10" size="8" value="dd/mm/yyyy" name="txtFromExportDate" runat="server">&nbsp;To
													<INPUT class="InputText" id="txtToExportDate" style="WIDTH: 80px; HEIGHT: 20px" tabIndex="0"
														type="text" maxLength="10" size="8" value="dd/mm/yyyy" name="txtToExportDate" runat="server"></TD>
												<TD></TD>
												<TD></TD>
											</TR>
										</TABLE>
									</TD>
								</TR>
								<TR>
									<TD align="right" bgColor="silver"><INPUT class="InputButton" id="cmdSearch" style="WIDTH: 90px; HEIGHT: 20px" accessKey="e"
											onclick="return cmdSearchOnClick();" type="submit" value="Search" name="cmdSearch" runat="server"></TD>
								</TR>
							</TABLE>
						</TD>
					</TR>
					<TR id="pnlDispatchDetails" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; BORDER-BOTTOM: 1px solid"
						runat="server">
						<td>
							<TABLE id="Table4" cellSpacing="0" cellPadding="0" width="100%" border="0">
								<TR>
									<TD>
										<div>
											<asp:button id="cmdFirst" accessKey="{" designtimesp="31038" runat="server" CssClass="InputButton"
												Width="20px" Height="20px" Text="<<"></asp:button><asp:button id="cmdPrev" accessKey="<" runat="server" CssClass="InputButton" Width="20px" Height="20px"
												Text="<"></asp:button>&nbsp; Page &nbsp;
											<asp:label id="currentpg" runat="server" Width="16px">1</asp:label>&nbsp;of&nbsp;&nbsp;
											<asp:label id="TotalPg" runat="server" Width="19px">1</asp:label>&nbsp;
											<asp:button id="cmdNext" accessKey=">" runat="server" CssClass="InputButton" Width="20px" Height="20px"
												Text=">"></asp:button>
											<asp:button id="cmdLast" accessKey="}" designtimesp="31043" runat="server" CssClass="InputButton"
												Width="20px" Height="20px" Text=">>"></asp:button>&nbsp;&nbsp;&nbsp;&nbsp; <INPUT id="txtRegistrarCode" style="DISPLAY: none; WIDTH: 29px; HEIGHT: 19px" type="text"
												size="1" name="Text1" runat="server"> <INPUT id="txtSelectionList" style="DISPLAY: none; WIDTH: 70px; HEIGHT: 19px" type="text"
												size="6" name="Text1" runat="server"><INPUT id="hdnSelectedRecs" style="DISPLAY: none; WIDTH: 29px; HEIGHT: 19px" type="text"
												size="1" name="Text1" runat="server"></div>
										<DIV>&nbsp;</DIV>
										<DIV><asp:xml id="XmlDispatchDetails" runat="server"></asp:xml></DIV>
									</TD>
								</TR>
								<TR id="trBack" runat="server">
									<TD align="right" bgColor="silver">&nbsp; <INPUT class="InputButton" id="cmdBacktoFilter" style="WIDTH: 90px; HEIGHT: 20px" accessKey="b"
											onclick="cmdBacktoFilter_onclick();" type="button" value="Back"> <INPUT language="javascript" class="InputButton" id="cmdSend" style="WIDTH: 90px; HEIGHT: 20px"
											disabled accessKey="n" type="submit" value="Next" name="cmdSend" runat="server">
									</TD>
								</TR>
							</TABLE>
						</td>
					</TR>
					<TR id="pnlDispatchAddress" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; DISPLAY: none; BORDER-LEFT: 1px solid; BORDER-BOTTOM: 1px solid"
						runat="server">
						<td>
							<TABLE id="Table5" cellSpacing="1" cellPadding="1" width="100%" border="0">
								<TR id="RowToAddress">
									<TD colSpan="3"><asp:xml id="XmlDispatchAddress" runat="server"></asp:xml></TD>
								</TR>
								<TR id="RowCcAddress" style="DISPLAY: none">
									<TD vAlign="top" colSpan="3"><asp:xml id="XmlCCAddress" runat="server"></asp:xml></TD>
								</TR>
								<TR>
									<TD align="right" bgColor="silver" colSpan="3"><INPUT class="InputButton" id="cmdBackTodetails" style="WIDTH: 90px; HEIGHT: 20px" accessKey="b"
											type="submit" value="Back" name="cmdSearch" runat="server">&nbsp; <INPUT class="InputButton" id="cmdDispatchAll" style="WIDTH: 90px; HEIGHT: 20px" accessKey="a"
											onclick="return ValidateDispatch('All');" type="submit" value="Send" name="Submit1" runat="server"></TD>
								</TR>
							</TABLE>
						</td>
					</TR>
					<TR>
						<td></td>
					</TR>
					<TR id="pnlPrint" style="DISPLAY: none">
						<TD>
							<table width="100%">
								<!--<tr>
								<td>
									<asp:label id="lblPrint" runat="server" Width="400px" Font-Size="X-Small" Font-Bold="True">Record Saved Successfully.</asp:label>
									</td> 
								</tr>-->
								<TR>
									<TD><asp:label id="lblCsvDispatchNos" runat="server" Width="588px" Font-Bold="True"></asp:label></TD>
								</TR>
								<tr>
									<td align="right"><INPUT id="DisplayType" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
											value="Y" name="DisplayType" runat="server"><INPUT id="ExportType" style="WIDTH: 19px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
											value="PDF" name="ExportType" runat="server"><INPUT id="RptXml" style="WIDTH: 32px; HEIGHT: 19px" type="hidden" size="1" name="RptXml"
											runat="server"><INPUT id="hdnReportName" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
											size="1" name="hdnBottomMargin" runat="server">&nbsp;&nbsp;&nbsp;<INPUT class="InputButton" id="cmdPrint" style="WIDTH: 90px; HEIGHT: 20px" accessKey="p"
											onclick="return cmdPrintOnClick();" type="submit" value="Print" name="cmdSearch" runat="server">
										<INPUT class="InputButton" id="cmdBackToMainPage" style="DISPLAY: inline; WIDTH: 90px; HEIGHT: 20px"
											accessKey="f" type="submit" value="Finish" name="cmdBackToMainPage" runat="server">
									</td>
								</tr>
							</table>
						</TD>
					</TR>
				</TABLE>
			</form>
		</DIV>
		<div id="DivToggleErros" style="DISPLAY: none; Z-INDEX: 102; LEFT: 550px; COLOR: #ff0033; POSITION: absolute; TOP: 5px; BACKGROUND-COLOR: #ffffcc"
			runat="server"><span id="s1" style="CURSOR: hand" onclick="HideErrors();" runat="server"><u>Hide 
					Errors</u></span>
		</div>
		<div id="divErrors" style="DISPLAY: none; Z-INDEX: 102; LEFT: 550px; COLOR: #ff0033; POSITION: absolute; TOP: 18px; BACKGROUND-COLOR: #ffffcc"
			runat="server"></SPAN></div>
		<P>&nbsp;</P>
		<P>&nbsp;</P>
	</body>
</HTML>
