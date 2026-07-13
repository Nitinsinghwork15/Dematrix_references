<%@ Page language="c#" Codebehind="FA_VoucherEntry.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.FA_VoucherEntry" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
  <HEAD>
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
		<script language="javascript">
		var selectedCodeTextBox; 
		var selectedCodeHidden ;  
		
		var sOriginalSpanContent = '<TABLE id="pnlVoucherDetails" style="BORDER-RIGHT: 1px solid; BORDER-LEFT: 1px solid; WIDTH: 95%; BORDER-BOTTOM: 1px solid; HEIGHT: 100px; ORDER-TOP: 1px solid" border="1"><tr bgColor="silver"><th>Sr No</th><th>Cr/Dr</th><th>Account</th><th>Account Description</th><th>Amount</th><th>Favouring</th><th>Cheque No</th><th style="WIDTH: 88px">Cheque Date</th><th>Bank Name</th><th></th><th>MICR</th></tr></TABLE>';
		var mLastSelectedRow = null; 
		function cmdVoucherDetails_Onclick()
		{
			var retVal; 
			var oArg = new Object();
			oArg.VoucherNo=document.all("hdnVoucherNo").value;
			//alert(document.all("hdnVoucherNo").value);
			retVal = window.showModalDialog("Frame_View_All_Entries_Voucher.htm",oArg,"dialogWidth:800px"); 
			if (retVal != null)
			{
				//document.all("txtNarration").value=retVal.NarrationDesc;
				
			}
			return;
		}
		function cmdReversalEntry_onClick()
		{
			if(document.all("cmbVoucherType").value != 6)
			{
				alert("Invalid voucher type, voucher type should be 'Journal'.");
				return false;
			}
			var strMsg = "Changes will do the reverse entry for this voucher.\nAre you sure that you want to do the reversal entry?";
			var bConfirm = confirm(strMsg);
			if(!bConfirm)
			{
				return false;
			}
		}
		function cmdRelease_onClick()
		{
			var UserId = document.all("hdnUserId").value;
			var EntryBy = document.all("hdnEntryBy").value;
			if (UserId == EntryBy )
			{
				alert("Maker and Checker cannot be same.");
				return false;
			}
			else
			{
				return true;
			}
			
		}
		/*
			Name: cmdReleaseAll_onclick()	
			Parmateres:
				None	
			Details:
				This function will return false if none of release check box is clicked
				If it returns false, server side function won't called 
		*/
		function cmdReleaseAll_onclick()	
		{
			//to store status of release check box
		  var isAnySelected=false;
		  //Get all chkRelease check boxes
		  var eleChkRls = document.getElementsByName("chkRelease");
		  //Loop for each check box
			for(var i=0;i< eleChkRls.length;i++)
			{
				//Get specific check box
				var ele=eleChkRls(i);
					//If any of check box is selected
					if(ele.checked)
					{
						//set flag & break the loop
						isAnySelected=true;
						break;
					}
			}
			//if flag is not set i.e. none of check box is selected
			if(isAnySelected == false)
			{
				alert("No Voucher(s) selected for release.");
				return false;
			}
			else
			{
				//atleast one check box is selected
				return true;
			}
		}

		/*
			Name: SelectAllReleaseCheckBoxes
			Parmateres:
				Status - Status of current check box	
			Details:
				If current check box is selected all release check box 
				will be selected.
		*/
		function SelectAllReleaseCheckBoxes(Status)
		{
		  //Get all chkRelease check boxes
		  var eleChkRls = document.getElementsByName("chkRelease");
		  //Loop for each check box
			for(var i=0;i< eleChkRls.length;i++)
			{
				//Get specific check box
				var ele=eleChkRls(i);
				//Set the status
				ele.checked=Status;
			}
		}
			function fnTabClick(TabNo)
			{
				document.all("Td1").className="clsTab";
				document.all("Td2").className="clsTab";
				document.all("hdnTabNo").value = TabNo;
				if(TabNo == 1)
				{
				document.all("pnlVoucherEntry").style.display="inline";
				document.all("pnlSearchVouchers").style.display="none";
				document.all("Td1").className="clsTabSelected1";
				}
				if(TabNo == 2)
				{
				document.all("pnlVoucherEntry").style.display="none";
				document.all("pnlSearchVouchers").style.display="inline";
				document.all("Td2").className="clsTabSelected1";
				}
			}
	function cmdSeachVouchers_onClick()
	{		
			
			document.all("divErrors").style.display="none";
			document.all("divErrors").style.visibility="hidden";
			
			var sRetValue = true ;
			var errMessage ;	
			
			var bBizDateFilters=true; 
			var bVoucherDateFilters=true; 
			var bVoucherNo = true;
			
			var fromDate = document.all("txtSearchEntryFromDate").value ;
			var toDate  = document.all("txtSearchEntryToDate").value ;
			var VoucherFrom = document.all("txtSearchVoucherFrom").value ;
			var VoucherTo = document.all("txtSearchVoucherTo").value ;
			var FromVoucherDate = document.all("txtSearchVoucherFromDate").value ;
			var ToVoucherDate = document.all("txtSearchVoucherToDate").value ;
			var  VoucherNoDiff=0;
			
			if((VoucherFrom.length != 0 )||(VoucherTo.length != 0 ))
			{
				VoucherNoDiff = VoucherTo - VoucherFrom;
			}
			if(VoucherNoDiff >2000)
			{
				alert("Voucher Number Range can not be more that 2000.");
					return (false);
			}
			
			
			if (VoucherFrom.toString()!= "" )
			{		
				bVoucherNo=true;
			}
			else
			{
				bVoucherNo=false;
			}
			
			if (fromDate.toString()!= "dd/mm/yyyy" )
			{		
				if (isDate(fromDate)!=1 )		
				{
					alert("Incorrect Creation from date ");
					return (false);
				}
			}
			else
			{
				bBizDateFilters=false;
				//alert("Please enter Entry On Date Range");
				//return (false);
			}
			
			if (toDate.toString()!= "dd/mm/yyyy" )
			{		
				if (isDate(toDate)!=1)		
				{
					alert("Incorrect Creation to date");
					return (false);	
				}
			}
			else
			{
				bBizDateFilters=false;
				//alert("Please enter Entry On Date Range");
				//return (false);
			}
			
   			if (FromVoucherDate.toString()!= "dd/mm/yyyy" )
			{		
				if (isDate(FromVoucherDate)!=1 )		
				{
					alert("Incorrect Entry from Voucher date ");
					return (false);
				}
			}
			else
			{
				bVoucherDateFilters=false;
				//alert("Please enter Entry On Date Range");
				//return (false);
			}
			
			if (ToVoucherDate.toString()!= "dd/mm/yyyy" )
			{		
				if (isDate(ToVoucherDate)!=1)		
				{
					alert("Incorrect Entry to Voucher date");
					return (false);	
				}
			}
			else
			{
				bVoucherDateFilters=false;
				//alert("Please enter Entry On Date Range");
				//return (false);
			}
		
			if(bBizDateFilters==false && bVoucherDateFilters==false && bVoucherNo==false )
			{
				//alert("Please enter either Entry On or Execution Date Range");
				alert("Please Select One of the Search Filter from  Voucher No, Voucher Date, EntryOn Date.");
				return (false);
			}

		   
			if(bBizDateFilters)
			{		
				if(!compareDates(fromDate,toDate))
				{
					alert("To Creation date must be greater than from date");
					return(false);
				}
		
				var DateDiff;
				DateDiff=getDateDiff(fromDate,toDate);  
				if(DateDiff > 7)
				{
					alert("Date difference can not be greater than 7 days");
					return(false);
				}
				
			}
			
			if(bVoucherDateFilters)
			{		
				if(!compareDates(FromVoucherDate,ToVoucherDate))
				{
					alert("To Voucher Date must be greater than From Voucher Date");
					return(false);
				}
			
				var DateDiff;
				DateDiff=getDateDiff(FromVoucherDate,ToVoucherDate);  
				if(DateDiff > 30)
				{
					alert("Voucher Date difference can not be greater than 30 days");
					return(false);
				}
				
			}
		return(true);
	}
					
	function selectCode()
	{		
	
		//selectedCodeTextBox.value  = window.event.srcElement.parentElement.children.item(0).innerHTML ;	
		document.all("txtVoucherAccount").value= window.event.srcElement.parentElement.children.item(0).innerHTML ;	
		document.all("txtVoucherAcctName").value=window.event.srcElement.parentElement.children.item(1).innerHTML;
		
		document.all("voucherCodeDialog").style.visibility = "hidden";
	//	selectedCodeHidden.value =  window.event.srcElement.parentElement.children.item(1).innerHTML ;		
	}			
	function clearAcctCodeTable()
	{
		
		var oTable ;
		var oSourceButton;
		//document.all("")=document.all("txtVoucherAcctDesc").value
		
		//document.getElementById("voucherCodeDialog").style.visibility = "visible"  ;	
		oTable = document.all("tblVoucherCode");
		//oDialog = document.all("voucherCodeDialog");
		var curr_row;
		
		for (curr_row = oTable.rows.length -1 ; curr_row >= 1  ; curr_row--)
		{	 
			oTable.deleteRow(curr_row);  	 
		}	
	}
	function txtVoucherAccount_onclick()
	{
		var oDialog ; 
		var oTable ;
		var oSourceButton;
		var newRow ;
		var newCell ;	
		//var AryAcctCode;
		// j1
		var AryAcctCode= new Array(); 
		document.getElementById("voucherCodeDialog").style.visibility = "visible"  ;	
		oTable = document.all("tblVoucherCode");
		oDialog = document.all("voucherCodeDialog");	
		oDialog.style.visibility = "visible";				
		
		oDialog.style.left = event.clientX;
		oDialog.style.top =  event.clientY ;	
		
		selectedCodeTextBox = window.event.srcElement ;
		
		selectedCodeHidden = window.event.srcElement.parentElement.children.item(1) ;
		
		for (curr_row = oTable.rows.length -1 ; curr_row >= 1  ; curr_row--)
		{	 
			oTable.deleteRow(curr_row);  	 
		}	
		
		
		var objXmlDom = new ActiveXObject("Microsoft.XMLDOM");
		if (!objXmlDom.loadXML(XMLForFAMasters.xml))
		{
			var sErr = "Invalid XML File" ;
			alert(sErr);		
			return null;
		}
		
		
		var nodeAcctCode = objXmlDom.getElementsByTagName("ACCOUNT_MASTER/AC_CODE");
		var nodeAcctCodeDescr = objXmlDom.getElementsByTagName("ACCOUNT_MASTER/AC_DESCRIPTION");
		for(var i=0;i<nodeAcctCode.length;i++)
		{
			var acCode = nodeAcctCode.item(i).text;
			var AcctCodeDescr = nodeAcctCodeDescr.item(i).text;
			//alert(acCode);
			AryAcctCode[i]=acCode;
			newRow = oTable.insertRow();				
			//newRow.attachEvent("onclick", selectCode);
			newRow.style.cursor = "HAND";
			newCell =  newRow.insertCell();	
			newCell.innerHTML = acCode;		
			newCell =  newRow.insertCell();	
			newCell.innerHTML = AcctCodeDescr;	
			
									
			document.all("hdnVoucherAcctDesc").value=AcctCodeDescr;
			//alert("jigar: "+document.all("hdnVoucherAcctDesc").value);
			//document.all("txtVoucherAcctName").value=AcctCodeDescr;
			
			newRow.attachEvent("onclick", selectCode);
				
		}
		document.all("hdnAryVoucherCode").value=AryAcctCode;
		
		document.all("voucherCodeDialog").style.visibility = "visible";
	}
	
	function voucherType_onChange()
	{
		var VoucherTypeCode = document.all("cmbVoucherType").value;
		if(VoucherTypeCode == "2" || VoucherTypeCode=="3")
		{
			document.all("trBankDtls").style.display="inline";
			document.all("trBankDtls1").style.display="inline";
		}
		else
		{
			document.all("trBankDtls").style.display="none";
			document.all("trBankDtls1").style.display="none";
		}
		//alert(VoucherTypeCode);
	}
			function body_onLoad()
			{
				//alert(document.all("hdnVoucherDtlsValues").value.length);
				//alert(divErrors.innerHTML);
				var businessdate = window.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;
				document.all("hdnBusinessDate").value = businessdate ;
				//alert("business date"+businessdate);
				document.all("hdnVoucherAcctFlag").value="TRUE";
				//document.all("hdnVoucherDtlsValues").value = " "
				document.all("trBankDtls").style.display="none";
				document.all("trBankDtls1").style.display="none";
				document.all("txtChequeDate").value="dd/mm/yyyy";
			
				document.all("cmdUpdateVouchers").style.display	="none";
				document.all("cmdDeleteVoucher").style.display ="none";
				document.all("cmdRelease").style.display="none";
				document.all("cmdReleaseAll").style.display="none";
				document.all("hdnVoucherAcctDesc").value=""
			
				//alert(document.all("hdnVoucherDtlsValues").value);
				//alert("sOriginalSpanContent:"+sOriginalSpanContent);

				var sCheckBoxData="";
				//alert("chekB data:- "+sCheckBoxData);
				if(document.all("hdnVoucherDtlsValues").value.length > 1)
				{
					document.getElementById("spnVoucherDetails").innerHTML = unescape(document.all("hdnVoucherDtlsValues").value);
				}
				else
				{
					document.getElementById("spnVoucherDetails").innerHTML = sOriginalSpanContent;
				}
				
				try
				{
					if(document.all("txtVoucherNo").value !="")
					{				
					var mVoucherNo = document.all("txtVoucherNo").value;  
					//alert("mVoucherNo:"+mVoucherNo);
						if(document.all("row"+mVoucherNo) != null)
						{
						
							document.all("row"+mVoucherNo).onclick();
						}
						else
						{
							
						  //To display search panel of no maching row found for voucher
							fnTabClick(2);
						}
					}
				}
				catch(e)
				{
					//alert("Exception");
				}
			
			}
			function clearDetails()
			{
				document.getElementById("spnVoucherDetails").innerHTML = sOriginalSpanContent;
				//document.getElementById("spnVoucherDetails").innerHTML = "";
					document.all("trBankDtls").style.display="none";
					document.all("trBankDtls1").style.display="none";
				document.all("cmdUpdateVouchers").style.display="none";
				document.all("cmdRelease").style.display="none";
				document.all("cmdReleaseAll").style.display="none";
				document.all("cmdDeleteVoucher").style.display="none";
				document.all("cmdSaveVouchers").style.display="inline";
				
				document.all("txtVoucherDate").value = "dd/mm/yyyy" ;
				document.all("txtVoucherNo").value = "" ;
				document.all("txtChequeDate").value = "dd/mm/yyyy" ;
				document.all("txtNarration").value = "" ;
				document.all("txtStatus").value = "";
				document.all("txtVoucherAmt").value = "";
				document.all("txtVoucherAccount").value = "";
				document.all("txtVoucherAcctName").value = "";
				
				document.all("cmbVoucherType").value = 1;
				document.all("txtCreditTotal").value = "";
				document.all("txtDebitTotal").value  = "";
				document.all("txtEntryOn").value  = "";
				document.all("txtEntryOn").style.display="none";
				document.all("txtAuthoOn").value  = "";
				document.all("txtAuthoOn").style.display="none";	
				
				document.all("cmdDeleteDtlEntry").style.display="none";	
				document.all("cmdModifyDtlEntry").style.display="none";	
				document.all("cmdNewDtlEntry").style.display="none";	
				document.all("cmdAddEntry").style.display="inline";	
					
				HideErrors();
		
			}
		function voucherCodeDialog_onmouseleave()
		{	
			document.all("voucherCodeDialog").style.visibility = "hidden";	 
			//document.all("tblVoucherCode").style.display = "none";	 
			
		}
function ValidateVoucherDate()
{
	 try
	 {
		/*
		var a = round(12.436,2)
				alert(a);
		return false;*/
				

		var sErrors="";
		
		if(document.all("txtVoucherDate").value.length==0)
		{
			sErrors = sErrors +"<LI>" + "Invalid Execution Date";
		}
		else
		{		var BusinessDate = window.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;
				var VoucherDate = document.all("txtVoucherDate").value;
				
				if((isDate(VoucherDate,"dd-MM-yyyy")) || (isDate(VoucherDate,"dd/MM/yyyy")))
				{
					var retValCompare = compareDates(VoucherDate,BusinessDate);
				
					if(!retValCompare)
					{
						sErrors = sErrors +"<LI>" + "Error, Voucher Date must be Less than or equal to Business Date.";
					}
				}
				else
				{
				sErrors = sErrors +"<LI>" + "Invalid Voucher Date Format";
				}
		}
		//
		if(document.all("txtNarration").value.length==0)
		sErrors = sErrors +"<LI>" + "Required : Narration";
	
		var DebitTotal =document.all("txtCreditTotal").value 
		var CreditTotal =document.all("txtDebitTotal").value
		
		if(DebitTotal=="" || DebitTotal=="0" || DebitTotal.length==0)
		{
			sErrors = sErrors +"<LI>" + "Required : Debit Entry";
		}
		if(CreditTotal=="" || CreditTotal=="0" || CreditTotal.length==0)
		{
			sErrors = sErrors +"<LI>" + "Required : Credit Entry";
		}
				
		if(DebitTotal != CreditTotal)
		{
			sErrors = sErrors +"<LI>" +"Credit and Debit Totals are not same.";
			//return false;
		}
		
		//if(document.all("txtVoucherAccount").value.length==0)
		//sErrors = sErrors +"<LI>" + "Required : Account Code";
		
		//if(document.all("txtVoucherAmt").value.length==0)
		//sErrors = sErrors +"<LI>" + "Required : Voucher Amount";
	
		var VDt =  document.all("txtVoucherDate").value;
		if(document.all("txtVoucherDate").value =="dd/mm/yyyy")
				sErrors = sErrors +"<LI>" + "Required : Voucher Date";
		if(sErrors=="" )
		
		{	 
			var VoucherDate =  document.all("txtVoucherDate").value;
			
			//var VoucherTypeCode = document.all("cmbVoucherType")Items.(document.all("cmbVoucherType").SelectedIndex.value);
			var VoucherTypeCode = document.all("cmbVoucherType").value;
			
			var objHTTP = new ActiveXObject("Microsoft.XMLHTTP");
			
			var sURL = "FA_VoucherEntry.aspx?OP_ID=ValidateVDate&VoucherDate="+VoucherDate.trim()+"&VoucherTypeCode="+VoucherTypeCode.trim();  
			
			objHTTP.Open('POST',sURL,false)
			objHTTP.Send()
			var szReply = objHTTP.ResponseText;		
			//alert("Response Text: "+objHTTP.ResponseText);
		//	alert("http status: "+objHTTP.status);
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
				alert("sErr" + sErr);		
				return null;
			}
			var nodeResType = objXmlDom.getElementsByTagName("RES/VALIDATE");
			var nodeResCode = objXmlDom.getElementsByTagName("RES/RESCODE");
			var msg = nodeResType.item(0).text;
			var code = nodeResCode.item(0).text;
			//alert(msg);
			if(code != "valid")
			{
				
				sErrors = sErrors +"<LI>" + code;
				//alert(code);
				//return false;
			}
			if(code==0 || code==1)
			{
				//return true;
			}
			/*else
			{
				sErrors = sErrors +"<LI>" + code;
				//return false;
			}*/
			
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
			
			document.all("divErrors").innerHTML = sErrors;
			document.all("divErrors").style.display="block";
			document.all("divErrors").style.visibility="visible";
			document.all("DivToggleErros").style.display="block";
			document.all("DivToggleErros").style.visibility="visible";	
			return false;			
		}	
					
	}
	catch(e)
	{
		alert("Exception occured");
		//sErrors = sErrors +"<LI>" + code;
		//return false;
	}
	
	
				
	
  }
 function validateAccountCode()
 {
	//jigz
	 try
	 {
		var i = 1;
		
		try
		{
			var AccountCode =  document.all("txtVoucherAccount").value;
			//AccountCode = AccountCode * 1;
			//alert("Length 2: "+AccountCode.length);
		}
		catch(e)
		{
			alert("exception");
			alert("Invalid Account Code");
			return false;
		}
	
	  if(AccountCode.length ==8 )
	  {
		document.all("txtVoucherAcctName").value = "";
		//var VoucherTypeCode = document.all("cmbVoucherType")Items.(document.all("cmbVoucherType").SelectedIndex.value);
		var VoucherTypeCode = document.all("cmbVoucherType").value;
		
		var objHTTP = new ActiveXObject("Microsoft.XMLHTTP");
		
		var sURL = "FA_VoucherEntry.aspx?OP_ID=ValidateAccountCode&AccountCode="+AccountCode.trim();  
		
		objHTTP.Open('POST',sURL,false)
		objHTTP.Send()
		var szReply = objHTTP.ResponseText;		
		//alert("Response Text: "+objHTTP.ResponseText);
		//	alert("http status: "+objHTTP.status);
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
			alert("sErr" + sErr);		
			return null;
		}
		var nodeResType = objXmlDom.getElementsByTagName("RES/VALIDATE");
		var nodeResCode = objXmlDom.getElementsByTagName("RES/RESCODE");
		//Retrive Client
		var nodeClntCode = objXmlDom.getElementsByTagName("RES/CLNTCODE");
		var msg = nodeResType.item(0).text;
		var code = nodeResCode.item(0).text;
		var clnt = nodeClntCode.item(0).text;
		if(code != "Success")
		{
			alert(code);
			return false;
		}
		else
		{
			//If code is success assign client name
			document.all("txtVoucherAcctName").value = clnt;
		}
		/*if(code==0 || code==1)
		{
			
			return true;
		}
		else
		{
			return false;
		}*/
	  }
	  else
	  {
		//jj
		
		var AryVCode= new Array();
		AryVCode =document.all("hdnAryVoucherCode").value;
		
		var VoucherCodeValue= document.all("txtVoucherAccount").value;
		var count=0;
		
		var objXmlDom = new ActiveXObject("Microsoft.XMLDOM");
		if (!objXmlDom.loadXML(XMLForFAMasters.xml))
		{
			var sErr = "Invalid XML File" ;
			alert(sErr);		
			return null;
		}
		var cnt=0;
		var nodeAcctCode = objXmlDom.getElementsByTagName("ACCOUNT_MASTER/AC_CODE");
		for(var i=0;i<nodeAcctCode.length;i++)
		{
			var acCode = nodeAcctCode.item(i).text;
			if(VoucherCodeValue == acCode)
			{
				cnt=cnt+1;
			}
			//alert(acCode);
			
		}
		// jt
		
		if(cnt == 0)
		{
			alert("Invalid Account Code.");
			document.all("hdnVoucherAcctFlag").value="FALSE";
			return false;
		}
		else
		{
			
			document.all("txtVoucherAcctName").value=document.all("hdnVoucherAcctDesc").value;
			document.all("hdnVoucherAcctFlag").value="TRUE";
		}
		
	  }
				
	}
	catch(e)
	{
		return false;
	}
 }
 
	function addhandlers(f)
	{
				for(var i = 0; i < f.length; i++){
					var e = f[i];      
			         
					// Dates        
					if (e.name == "txtVoucherDate" || 
						e.name == "txtEntryOn" ||
						e.name == "txtAuthoOn" ||
						e.name == "txtSearchVoucherFromDate" ||
						e.name == "txtSearchVoucherToDate" ||
						e.name == "txtSearchEntryFromDate" ||
						e.name == "txtChequeDate" ||
						e.name == "txtSearchEntryToDate" )
						{        
							//old event e.onkeypress = new Function ("eventHandler('DATE')") ;		
							e.onkeydown = new Function("date_onkeydown();");								
						}        
					else if (e.name == "txtSearchVoucherFrom" ||
							e.name == "txtSearchVoucherTo" ||
							e.name == "txtVoucherNo" ||
							e.name == "txtVoucherAccount" ||
							e.name == "txtChequeNo" ||
							e.name == "txtMICR" 
        					)
						{        
							e.onkeypress = new Function ("eventHandler('NUMBER')") ;	
						}
						else if (e.name == "txtVoucherAmt" )
						{        
							e.onkeypress = new Function ("eventHandler('AMOUNT')") ;	
						}  
						      
						else if (e.name == "txtRemarks" )
						{        
							e.onkeypress = new Function ("eventHandler('STRING')") ;	
						}    
						else if (e.name == "txtNarration" )
						{
							e.onkeypress = new Function ("eventHandler('STRINGN')") ;	
						}
					} 
					return true ;
			 }
	
			function cmdAddEntry_onclick()
			{
				var mCrDrFlag;
				var mAccount;
				var mAmount;
				
				var mFavour="";
				var mChequeNo="";
				var mMICR = "";
				var mChequeDate="";
				var mBankName="";
				if(document.all("optCredit").checked)
					mCrDrFlag= "Cr"; 
				else
					mCrDrFlag= "Dr";
					
				mAccount = document.all("txtVoucherAccount").value;
				mAcDescr = document.all("txtVoucherAcctName").value;
				mAmount = document.all("txtVoucherAmt").value;
			
				mFavour=document.all("txtFavouring").value;
				mChequeNo=document.all("txtChequeNo").value ;
				mMICR=document.all("txtMICR").value ;
				mChequeDate=document.all("txtChequeDate").value;
				mBankName=document.all("txtBankName").value;
				// jjii
				tempChkDate=document.all("txtChequeDate").value;
		
				if((mChequeDate != "dd/mm/yyyy" ) && (mChequeDate.length !=0))
				{
					tempChkDate=document.all("txtChequeDate").value;
					var mChequeDt=tempChkDate;
					var splitAry = new Array();
					splitAry=mChequeDt.split('/');
					mChequeDate = splitAry[2]+"/"+splitAry[1]+"/"+splitAry[0]
				}
				else
				{
					mChequeDate = "";
				}

				
				
				
				if(mAccount.length==0 || mAccount.value=="")
				{	
					alert("Please Enter Voucher Account No.");
					return false;
				}
				if(mAmount.length==0 || mAmount.value=="")
				{	
					alert("Please Enter Amount.");
					return false;
				}
				if(ValidateVoucherDetails(mCrDrFlag,mAccount,mAmount,mAcDescr,mFavour,mChequeNo,mChequeDate,mBankName))		
				{
					addVoucherDetailRow(mCrDrFlag,mAccount,mAmount,mAcDescr,mFavour,mChequeNo,mChequeDate,mBankName,mMICR);
					//document.all("s1").style.display="none";
					document.all("DivToggleErros").style.display="none";
					document.all("divErrors").style.display="none";
				}
			}
			
			function cmdAddEntry(mCrDrFlag,mAccount,mAmount)
			{
				/*var mCrDrFlag;
				var mAccount;
				var mAmount;*/
				
				if(document.all("optCredit").checked)
					mCrDrFlag= "Cr"; 
				else
					mCrDrFlag= "Dr";
					
				mAccount = document.all("txtVoucherAccount").value;
				mAmount = document.all("txtVoucherAmt").value;
				mAccountDescr = document.all("txtVoucherAcctName").value; 
				
				mFavour=document.all("txtFavouring").value;
				mChequeNo=document.all("txtChequeNo").value ;
				mMICR=document.all("txtMICR").value ;
				mChequeDate=document.all("txtChequeDate").value;
				mBankName=document.all("txtBankName").value;
				
				if(ValidateVoucherDetails(mCrDrFlag,mAccount,mAmount,mAccountDescr,mFavour,mChequeNo,mChequeDate,mBankName))		
				{
					addVoucherDetailRow(mCrDrFlag,mAccount,mAmount,mAccountDescr,mFavour,mChequeNo,mChequeDate,mBankName,mMICR);
					document.all("DivToggleErros").style.display="none";
					document.all("divErrors").style.display="none";
				}
			}
			
			function ValidateVoucherDetails(mCrDrFlag,mAccount,mAmount)
			{
				var sErrors = "";
				if((mAccount == "") ||(mAccount.length == 0))
				{
					sErrors = sErrors + "Invalid Account Code" + "</BR>";
				}
				if((mAmount == "") ||(mAmount.length == 0) || mAmount == 0)
				{
					sErrors = sErrors + "Invalid Amount" + "</BR>";
				}
		

				//take all detail in 3 arrays for 1) cr dr indicator , 2) account descr 3) amount
				/*var ArrTdCrDrIndicator = document.all("tdCrDrIndicator");
				var ArrTdAccount = document.all("tdAcctDescr");
				var ArrtdAmount = document.all("tdAmount");
				
				for(var iSrNo = 0; iSrNo < ArrTdCrDrIndicator.length; iSrNo++)
				{
					var sRowDrCr = ArrTdCrDrIndicator(iSrNo).innerText;
					var mRowAccount= ArrtdAmount(iSrNo).innerText;
					var mRowAmount= ArrtdAmount(iSrNo).innerText;
					
					if(sRowDrCr != mCrDrFlag) //differnet credit debit flags 
					{
						if(mRowAccount == mAccount) //same Account with diff. flags, Credit and Debit
						{
							//error credit and debit account can't be same
							sErrors = "Can't Debit and credit the same account in single voucher" + "</BR>";
						}
					}
				}
				*/
				
			
				if(sErrors == "")
				{
					return true;
				}
				else
				{
					ShowErros(sErrors);
					return false;
				}
			}
			
// added by jigar on 22-12-2005
// reason: for  Voucher Entry Form.
function NavigateCachedVouchers(VoucherNo)
{
		document.all("hdnVoucherNo").value=VoucherNo;
		document.all("cmdVoucherDetails").style.display="inline";
		var xmlDoc = new ActiveXObject("MSXML2.DOMDocument");
		xmlDoc.loadXML(XmlCacheVoucher.xml);
		var EvtNodes = xmlDoc.selectNodes("NewDataSet/VOUCHERS1[Voucher_No = '"+ VoucherNo +"']");
		
		var oTable ;
		
		//document.getElementById("voucherCodeDialog").style.visibility = "visible"  ;	
		oTable = document.all("pnlVoucherDetails");
		//oDialog = document.all("voucherCodeDialog");
		var curr_row;
		
		for (curr_row = oTable.rows.length -1 ; curr_row >= 1  ; curr_row--)
		{	 
			oTable.deleteRow(curr_row);  	 
		}	
		
		for(var i=0; i < EvtNodes.length ;i++)
		{
			var EvtNode = EvtNodes(i);
			var Amount = EvtNode.selectSingleNode("Amount").text;  
			var AcCode = EvtNode.selectSingleNode("Ac_Code").text;  
			//var AcDescr = EvtNode.selectSingleNode("AC_DESCRIPTION").text;  
			var mFavour="";
			var mChequeNo="";
			var mChequeDate="";
			var mBankName="";
			var mMICR="";
			var AcDescr="";
			try{ 
				mChequeNo = EvtNode.selectSingleNode("Cheque_No").text;  
			}catch(e){}
			
			try{ 
				mMICR = EvtNode.selectSingleNode("MICR").text;  
			}catch(e){}
			
			try{ 
				mChequeDate = EvtNode.selectSingleNode("Cheque_Date").text;  
			}catch(e){}
			
			try{ 
				mBankName = EvtNode.selectSingleNode("Bank_Name").text;  
			}catch(e){}
			
			try{ 
				mFavour = EvtNode.selectSingleNode("Favouring").text; 
			}catch(e){}
			
			try{ 
				AcDescr = EvtNode.selectSingleNode("AC_DESCRIPTION").text;  
			}catch(e){}
			
			if((mChequeDate != "dd/mm/yyyy" ) && (mChequeDate.length !=0))
			{
				var tempChkDate=mChequeDate;
				var mChequeDt=tempChkDate;
				var splitAry = new Array();
				splitAry=mChequeDt.split('/');
				mChequeDate = splitAry[2]+"/"+splitAry[1]+"/"+splitAry[0]
			}
			else
			{
				mChequeDate = "";
			}


			var CrDrFlag = '';
			if(Amount < 0)
				CrDrFlag = 'Dr'
			else
				CrDrFlag = 'Cr'
			
				
			addVoucherDetailRow(CrDrFlag,AcCode,Amount,AcDescr,mFavour,mChequeNo,mChequeDate,mBankName,mMICR);
			
		}
		//return VoucherNo;
}
			
		function addVoucherDetailRow(mCrDrFlag,mAccount,mAmount,mAcDescr,mFavour,mChequeNo,mChequeDate,mBankName,mMICR)
			{
				
				var sTableHtml = document.getElementById("spnVoucherDetails").innerHTML;
				
				
				if((mAmount * 1) < 0)
					mAmount= mAmount * (-1);
				else
					mAmount= mAmount * (1);
				
				var sCSVDtlData = mCrDrFlag + ";" + mAccount + ";" + mAmount+ ";" + mFavour + ";" + mChequeNo + ";" + mChequeDate + ";" + mBankName + ";" + mMICR;

				var sCheckBoxData = "<input type='checkbox' name='chkVoucherDtlRecordCSV' style='display:none' checked value='" + sCSVDtlData + "' title='"+sCSVDtlData+"'>";
				//var sNewRow = "<TR name='VocucherDtlRow' bgcolor='#aabbcc' onclick='VocucherDtlRow_OnClick(this)' style='cursor:hand'><TD id='tdSrNo'></TD><TD id='tdCrDrIndicator'>"+ mCrDrFlag +"</TD><TD id='tdAcctDescr'>"+mAccount+ "</TD><TD id='tdAcctDescription'>" + mAcDescr + "</TD><TD id='tdAmount' align='right'>"+mAmount+"</TD><TD id='tdFavor'>"+mFavour+"</TD><TD id='tdChqNo'>"+mChequeNo+"</TD><TD id='ChqDate'>"+mChequeDate+"</TD><TD id='tdBankName'>"+mBankName+"</TD><TD> " + sCheckBoxData + "</TD> + sCheckBoxData + "</TD></TR></TBODY>";
				var sNewRow = "<TR name='VocucherDtlRow' bgcolor='#aabbcc' onclick='VocucherDtlRow_OnClick(this)' style='cursor:hand'><TD id='tdSrNo'></TD><TD id='tdCrDrIndicator'>"+ mCrDrFlag +"</TD><TD id='tdAcctDescr'>"+mAccount+ "</TD><TD id='tdAcctDescription'>" + mAcDescr + "</TD><TD id='tdAmount' align='right'>"+mAmount+"</TD><TD id='tdFavor'>"+mFavour+"</TD><TD id='tdChqNo'>"+mChequeNo+"</TD><TD id='ChqDate'>"+mChequeDate+"</TD><TD id='tdBankName'>"+mBankName+"</TD><TD> " + sCheckBoxData + "</TD><TD id='tdMICR'>"+mMICR+"</TD></TR></TBODY>";
				//q
				
				sTableHtml = sTableHtml.replace("</TBODY>",sNewRow);
				document.all("hdnVoucherDtlsValues").value= escape(sTableHtml);
				//document.all("hdnVoucherDtlsValues").value= sTableHtml;
				
				//alert(document.all("hdnVoucherDtlsValues").value);
				document.getElementById("spnVoucherDetails").innerHTML=sTableHtml;
				
				UpdateVoucherDetailInfo();
			}
			
			function VocucherDtlRow_OnClick(mVoucherDtlRow)
			{
				
				document.all("cmdNewDtlEntry").style.display="inline";
				document.all("cmdModifyDtlEntry").style.display="inline";
				document.all("cmdDeleteDtlEntry").style.display="inline";
				document.all("cmdAddEntry").style.display="none";
				
				if(mLastSelectedRow != null)
					mLastSelectedRow.bgColor="#aabbcc";

				mVoucherDtlRow.bgColor="ButtonFace";
				mLastSelectedRow = mVoucherDtlRow;
				
				mCrDrFlag=mVoucherDtlRow.all("tdCrDrIndicator").innerText;
				mAccount=mVoucherDtlRow.all("tdAcctDescr").innerText;
				mAccountDescr=mVoucherDtlRow.all("tdAcctDescription").innerText;
				mAmount=mVoucherDtlRow.all("tdAmount").innerText;
				
				
				mFavour=mVoucherDtlRow.all("tdFavor").innerText;
				mChequeNo=mVoucherDtlRow.all("tdChqNo").innerText;
				mChequeDate=mVoucherDtlRow.all("ChqDate").innerText;
				mBankName=mVoucherDtlRow.all("tdBankName").innerText;
				
				mMICR=mVoucherDtlRow.all("tdMICR").innerText;//'123435';
				
				
				
				if(mCrDrFlag == "Cr")
				{
					 document.all("optCredit").checked = true;
					 document.all("optDebit").checked = false;
				}
				else
				{
					document.all("optDebit").checked = true;
					document.all("optCredit").checked = false;
				}
					
				 document.all("txtVoucherAccount").value = mAccount;
				 document.all("txtVoucherAcctName").value = mAccountDescr;
				 document.all("txtVoucherAmt").value = mAmount;
				 
				 document.all("txtFavouring").value = mFavour;
				 document.all("txtChequeNo").value = mChequeNo;
				
				 document.all("txtMICR").value = mMICR;
				 
				 document.all("txtBankName").value = mBankName;
				 	
				if(mChequeDate.length != 0)
				{
				tempChkDate=mChequeDate;
				
				var mChequeDt=tempChkDate;
				var splitAry = new Array();
				
				splitAry=mChequeDt.split('/');
				
				mChequeDate = splitAry[2]+"/"+splitAry[1]+"/"+splitAry[0]
				//alert("after spliting: "+mChequeDate);
				document.all("txtChequeDate").value= splitAry[2]+"/"+splitAry[1]+"/"+splitAry[0]
				
				}
				else
				{
					
					mVoucherDtlRow.all("ChqDate").innerText = "";
					document.all("txtChequeDate").value ="dd/mm/yyyy";
				}
				
				 
				 
				 
				 
			}
			
			function cmdModifyDtlEntry_onclick()
			{
				var mCrDrFlag;
				var mAccount;
				var mAmount;
				var mFavour="";
				var mMICR="";
				var mChequeNo="";
				var mChequeDate="";
				var mBankName="";
				
				if(document.all("optCredit").checked)
					mCrDrFlag= "Cr"; 
				else
					mCrDrFlag= "Dr";
					
				mAccount = document.all("txtVoucherAccount").value;
				mAccountDescr = document.all("txtVoucherAcctName").value;
				mAmount = document.all("txtVoucherAmt").value;
				
				try{
				mFavour=document.all("txtFavouring").value;
				}catch(e){}
				try{
				mChequeNo=document.all("txtChequeNo").value ;
				}catch(e){}
				try{
				mMICR=document.all("txtMICR").value ;
				}catch(e){}
				try{
				mChequeDate=document.all("txtChequeDate").value;
				}catch(e){}
				try{
				mBankName=document.all("txtBankName").value;
				}catch(e){}
							
				// jjii
				
				try{
						if((mChequeDate != "dd/mm/yyyy") && (mChequeDate.length != 0))
						{
						tempChkDate=document.all("txtChequeDate").value;
						
						var mChequeDt=tempChkDate;
						var splitAry = new Array();
						splitAry=mChequeDt.split('/');
						
							mChequeDate = splitAry[2]+"/"+splitAry[1]+"/"+splitAry[0]
						}
						else
						{
							
							mChequeDate = "";
						}
					}catch(e){}
				
				/*document.all("txtFavouring").value = mFavour;
				document.all("txtChequeNo").value = mChequeNo;
				document.all("txtChequeDate").value = mChequeDate;
				document.all("txtBankName").value = mBankName;
				*/ 
				try
				{
				if(ValidateVoucherDetails(mCrDrFlag,mAccount,mAmount,mFavour,mChequeNo,mChequeDate,mBankName,mMICR))		
					{
						//addVoucherDetailRow(mCrDrFlag,mAccount,mAmount,mAcDescr,mFavour,mChequeNo,mChequeDate,mBankName);
							
						mLastSelectedRow.all("tdCrDrIndicator").innerText = mCrDrFlag;
						mLastSelectedRow.all("tdAcctDescr").innerText = mAccount;
						
						mLastSelectedRow.all("tdAcctDescription").innerText = mAccountDescr;
						mLastSelectedRow.all("tdAmount").innerText = mAmount;
						
						mLastSelectedRow.all("tdFavor").innerText = mFavour;
						mLastSelectedRow.all("tdChqNo").innerText = mChequeNo;
						mLastSelectedRow.all("ChqDate").innerText = mChequeDate;
						mLastSelectedRow.all("tdBankName").innerText = mBankName;
						mLastSelectedRow.all("tdMICR").innerText = mMICR;
   						var sCSVDtlData = mCrDrFlag + ";" + mAccount + ";" + mAmount+ ";" + mFavour + ";" + mChequeNo + ";" + mChequeDate + ";" + mBankName + ";" + mMICR;
	   					
   						//alert("sCSVDtlData:"+sCSVDtlData);
						var sCheckBoxData = "<input type='checkbox' name='chkVoucherDtlRecordCSV' style='display:none' checked value='" + sCSVDtlData + "' title='"+sCSVDtlData+"'>";
						mLastSelectedRow.all("chkVoucherDtlRecordCSV").outerHTML = sCheckBoxData;
						
						//added on 04-10	
						var sTableHtml = document.getElementById("spnVoucherDetails").innerHTML;
						document.all("hdnVoucherDtlsValues").value= escape(sTableHtml);
						//end 04-10
						UpdateVoucherDetailInfo();				
						//alert("AFTER 1 chkVoucherDtlRecordCSV"+mLastSelectedRow.all("chkVoucherDtlRecordCSV").outerHTML);
						
						document.all("DivToggleErros").style.display="none";
						document.all("divErrors").style.display="none";
						}
					}catch(e){}
			}
			
			function cmdDeleteDtlEntry_onclick()
			{
				var sDelRowInnerHTML = mLastSelectedRow.innerHTML;
				var sTableHtml = document.getElementById("spnVoucherDetails").innerHTML;
				sTableHtml = sTableHtml.replace(sDelRowInnerHTML,"");
				sTableHtml = sTableHtml.replace('<TR style="CURSOR: hand" onclick=VocucherDtlRow_OnClick(this) bgColor=buttonface name="VocucherDtlRow">',"");
				sTableHtml = sTableHtml.replace('</TR></TR>',"</TR>");
				sTableHtml = sTableHtml.replace(' </TR>',"");
				document.getElementById("spnVoucherDetails").innerHTML=sTableHtml;
				
				UpdateVoucherDetailInfo();

			}
			
			function cmdNewDtlEntry_onClick()
			{
				document.all("cmdNewDtlEntry").style.display="none";
				document.all("cmdModifyDtlEntry").style.display="none";
				document.all("cmdDeleteDtlEntry").style.display="none";
				document.all("cmdAddEntry").style.display="inline";
				document.all("txtChequeDate").value = "dd/mm/yyyy" ;
				HideErrors();
			}
			
			function UpdateVoucherDetailInfo()
			{
				var mCrTotal = 0;
				var mDrTotal = 0;

				var ArrTdSrNo = document.all("tdSrNo");
				var ArrTdCrDrIndicator = document.all("tdCrDrIndicator");
				var ArrtdAmount = document.all("tdAmount");
				
				try
				{
					var mFavour=document.all("tdFavor").value;
				}
				catch(e){}
				
				try
				{
					var mChequeNo=document.all("tdChqNo").value ;
				}
				catch(e){}
				
				try
				{
					var mChequeDate=document.all("ChqDate").value;
				}
				catch(e){}
				
				try
				{
					var mBankName=document.all("tdBankName").value;
				}
				catch(e){}
				
				try
				{
					for(var iSrNo = 0; iSrNo < ArrTdSrNo.length; iSrNo++)
					{
						ArrTdSrNo(iSrNo).innerText = iSrNo + 1;
					}
					
					for(var iSrNo = 0; iSrNo < ArrTdCrDrIndicator.length; iSrNo++)
					{
						
						var sDrCr = ArrTdCrDrIndicator(iSrNo).innerText;
						var mAmount= ArrtdAmount(iSrNo).innerText;
						
						if(sDrCr == "Cr")
							mCrTotal = (mCrTotal * 1) + (mAmount * 1);
						else
							mDrTotal = (mDrTotal * 1) + (mAmount * 1);
							
					}
				}
				catch(e){}
				try{
				//var dblDebitTotal  = round(mDrTotal)			
				//var dblCreditTotal  = round(mCrTotal)	
				
				var	dblDebitTotal = Math.round(mDrTotal * 100) / 100
				var	dblCreditTotal = Math.round(mCrTotal * 100) / 100
				
				document.all("txtCreditTotal").value = dblCreditTotal;
				document.all("txtDebitTotal").value = dblDebitTotal;
				//document.all("txtCreditTotal").value = mCrTotal;
				//document.all("txtDebitTotal").value = mDrTotal;
				}
				catch(e){}	
			}
		
			function validateEntry()
			{
				
				var sErrors="";
				
				if(document.all("txtVoucherAccount").value.length==0)
				sErrors = sErrors +"<LI>" + "Required : Account Code";
		 
				if(document.all("txtVoucherAmt").value.length==0)
				sErrors = sErrors +"<LI>" + "Required : Voucher Amount";

	
				var DebitTotal =document.all("txtDebitTotal").value 
				var CreditTotal =document.all("txtCreditTotal").value
				
				
				if(DebitTotal != CreditTotal)
				{
					sErrors = sErrors +"<LI>" +"Credit and Debit Totals are not same.";
					return false;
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
					document.all("divErrors").innerHTML = sErrors;
					document.all("divErrors").style.display="block";
					document.all("divErrors").style.visibility="visible";
					document.all("DivToggleErros").style.display="block";
					document.all("DivToggleErros").style.visibility="visible";		
					return false;			
				}	
				
			}
		
			function HideErrors()
			{	
			
			
				if(document.all("divErrors").style.display=="block")
				{
					
					document.all("divErrors").style.display="none";
					document.all("divErrors").style.visibility="hidden";
					document.all("s1").innerText="Show Errors";
				}
				else
				{
					
					document.all("divErrors").style.display="block";
					document.all("divErrors").style.visibility="visible";
					document.all("s1").innerText="Hide Errors";
				}
			}
			
			function ClearErrorBox()
			{	
				document.all("divErrors").style.visibility="hidden";
				document.all("DivToggleErros").style.visibility="hidden";
				//document.all("divErrors").innerText="";
				//document.all("s1").innerText="";
			}
			
			function ShowErros(sErrors)
			{
				document.all("divErrors").innerHTML =  sErrors;
				document.all("divErrors").style.display="block";
				document.all("divErrors").style.visibility="visible";
				document.all("DivToggleErros").style.display="block";
				document.all("DivToggleErros").style.visibility="visible";
			}

			
		</script>
</HEAD>
	<BODY onload="InitializeMenuArea();addhandlers(document.all);body_onLoad();">
		<DIV style="Z-INDEX: 1; POSITION: absolute; WIDTH: 96%; VISIBILITY: visible; TOP: 5px; LEFT: 35px">
			<form id="FA_VoucherEntry" method="post" runat="server">
				<TABLE id="Table3" style="BORDER-BOTTOM-STYLE: none; BORDER-RIGHT-STYLE: none; BORDER-TOP-STYLE: none; BORDER-LEFT-STYLE: none"
					cellSpacing="0" cellPadding="0" width="100%">
					<TR>
						<TD><asp:label id="lblTitle" runat="server" Font-Bold="True" Width="413px" Font-Size="X-Small"
								CssClass="pageTitle">Voucher Entry</asp:label></TD>
					</TR>
					<TR>
						<TD><asp:label id="lblMessage" runat="server" CssClass="cslmsg" EnableViewState="False" WIDTH="526px"
								ForeColor="#C00000"></asp:label><INPUT id="hdnTabNo" style="WIDTH: 13px; DISPLAY: none; HEIGHT: 19px" maxLength="2"
								size="1" value="1" name="hdnTabNo" runat="server">
								<INPUT  style="Z-INDEX: 0; WIDTH: 13px; DISPLAY: none; HEIGHT: 19px" id=hdnVoucherNo size=1 name=hdnVoucherNo runat="server"> 
						</TD>
					</TR>
				</TABLE>
				<table width="100%">
					<tr>
						<td width="100%">
							<table width="100%">
								<TR>
									<TD vAlign="top"></TD>
									<TD colSpan="2">
										<TABLE id="Table1" width="100%">
											<TR>
												<TD class="clsTab" id="Td1" style="CURSOR: hand" onclick="fnTabClick(1)" width="50%"><B>Voucher 
														Entry</B> <input class="inputbutton" style="WIDTH: 0px; HEIGHT: 0px" accessKey="1" type="button"
														size="0">
												</TD>
												<TD class="clsTab" id="Td2" style="CURSOR: hand" onclick="fnTabClick(2)" width="50%"><b>Voucher 
														Search</b> <input class="inputbutton" style="WIDTH: 0px; HEIGHT: 0px" accessKey="2" type="button"
														size="0">
												</TD>
											</TR>
										</TABLE>
									</TD>
								</TR>
								<tr>
									<td vAlign="top" rowSpan="2"></td>
									<td colSpan="2">
										<table id="pnlVoucherEntry" width="100%">
											<tr>
												<td>Voucher&nbsp;Date</td>
												<td style="WIDTH: 182px" colSpan="3"><INPUT class="inputtext" id="txtVoucherDate" style="WIDTH: 80px; HEIGHT: 20px" tabIndex="1"
														maxLength="10" size="5" value="dd/mm/yyyy" name="txtVoucherDate" runat="server">&nbsp;
													<INPUT id="hdnEntryBy" style="WIDTH: 16px; HEIGHT: 20px" type="hidden" size="1" name="hdnEntryBy"
														runat="server"><INPUT id="hdnSessionUser" style="WIDTH: 16px; HEIGHT: 20px" type="hidden" size="1" name="hdnSessionUser"
														runat="server"></td>
												<td>Voucher No</td>
												<td style="WIDTH: 10px"><INPUT class="InputText" id="txtVoucherNo" style="WIDTH: 95px; HEIGHT: 20px" tabIndex="0"
														readOnly maxLength="14" name="txtVoucherNo" runat="server"></td>
												<td>Credit Total</td>
												<td><INPUT class="InputText" id="txtCreditTotal" style="WIDTH: 95px; HEIGHT: 20px" tabIndex="0"
														readOnly maxLength="20" name="txtCreditTotal" runat="server"></td>
											</tr>
											<tr>
												<td>Voucher Type</td>
												<td style="WIDTH: 182px" colSpan="3"><SELECT id="cmbVoucherType" style="WIDTH: 184px" tabIndex="2" onchange="voucherType_onChange();"
														name="cmbVoucherType" runat="server"></SELECT></td>
												<td>Status</td>
												<td style="WIDTH: 10px"><INPUT class="InputText" id="txtStatus" style="WIDTH: 95px; HEIGHT: 20px" tabIndex="0"
														readOnly maxLength="14" name="txtStatus" runat="server"></td>
												<td>Debit Total</td>
												<td><INPUT class="InputText" id="txtDebitTotal" style="WIDTH: 95px; HEIGHT: 20px" tabIndex="0"
														readOnly maxLength="20" name="txtDebitTotal" runat="server"></td>
											</tr>
											<tr>
												<td>Narration</td>
												<td style="WIDTH: 147px" tabIndex="3" colSpan="5" rowSpan="2"><textarea id="txtNarration" style="WIDTH: 336px; HEIGHT: 45px" tabIndex="3" name="txtnarration"
														rows="13" cols="40" runat="server"></textarea>
												</td>
												<td>Creation Date</td>
												<td><INPUT class="inputtext" id="txtEntryOn" style="WIDTH: 80px; HEIGHT: 20px" tabIndex="0"
														readOnly maxLength="10" size="5" value="dd/mm/yyyy" name="txtEntryOn" runat="server"></td>
											</tr>
											<tr>
												<td><INPUT id="hdnUserId" style="WIDTH: 16px; HEIGHT: 20px" type="hidden" size="1" name="hdnUserId"
														runat="server"><INPUT id="hdnLastModifiedOn" style="WIDTH: 18px; HEIGHT: 19px" type="hidden" size="1"
														name="hdnLastModifiedOn" runat="server"><INPUT id="hdnBusinessDate" style="WIDTH: 18px; HEIGHT: 19px" type="hidden" size="1" name="hdnBusinessDate"
														runat="server"><INPUT id="hdnVoucherAcctFlag" style="WIDTH: 18px; HEIGHT: 19px" type="hidden" size="1"
														value="TRUE" name="hdnBusinessDate" runat="server"><INPUT id="hdnAryVoucherCode" style="WIDTH: 18px; HEIGHT: 19px" type="hidden" size="1"
														name="hdnAryVoucherCode" runat="server"><INPUT id="hdnVoucherDtlsValues" style="WIDTH: 18px; HEIGHT: 19px" type="hidden" size="1"
														name="hdnVoucherDtlsValues" runat="server"></td>
												<td>Autho. Date</td>
												<td><INPUT class="inputtext" id="txtAuthoOn" style="WIDTH: 80px; HEIGHT: 20px" tabIndex="0"
														readOnly maxLength="10" size="5" value="dd/mm/yyyy" name="txtAuthoOn" runat="server"></td>
											</tr>
											<tr>
												<td style="HEIGHT: 22px" align="right" colSpan="9"><INPUT class="inputbutton" id="cmdValidateVDate" style="WIDTH: 80px; DISPLAY: none; HEIGHT: 20px"
														onclick="return ValidateVoucherDate();" type="button" value="Validate Date" name="ValidateDate">&nbsp;<INPUT class="InputButton" id="cmdNew" style="WIDTH: 80px; HEIGHT: 20px" accessKey="N"
														onclick="clearDetails();" tabIndex="14" type="button" value="New" name="cmdNew" runat="server">&nbsp;<INPUT class="inputbutton" id="cmdSaveVouchers" style="WIDTH: 80px; HEIGHT: 20px" accessKey="s"
														onclick="return ValidateVoucherDate();" tabIndex="16" type="submit" value="Save" name="cmdSaveVouchers" runat="server">
													<INPUT class="inputbutton" id="cmdUpdateVouchers" style="WIDTH: 80px; HEIGHT: 20px" accessKey="u"
														onclick="return ValidateVoucherDate();" tabIndex="17" type="submit" value="Update"
														name="cmdUpdateVouchers" runat="server"> <INPUT class="inputbutton" id="cmdRelease" style="WIDTH: 80px; HEIGHT: 20px" accessKey="x"
														onclick="return cmdRelease_onClick();" tabIndex="18" type="submit" value="Release" name="cmdRelease" runat="server">
													<INPUT class="inputbutton" id="cmdReleaseAll" style="WIDTH: 80px; HEIGHT: 20px" accessKey="z"
														onclick="return cmdReleaseAll_onclick();" tabIndex="19" type="submit" value="Release All"
														name="cmdReleaseAll" runat="server">&nbsp;<INPUT class="inputbutton" id="cmdReversalEntry" style="WIDTH: 90px; DISPLAY: none; HEIGHT: 20px"
														accessKey="r" onclick="return cmdReversalEntry_onClick();" tabIndex="19" type="submit" value="Reversal Entry" name="cmdReversalEntry"
														runat="server"> <INPUT class="inputbutton" id="cmdDeleteVoucher" style="WIDTH: 80px; HEIGHT: 20px" tabIndex="20"
														type="submit" value="Cancel" name="cmdDeleteVoucher" runat="server"></td>
											</tr>
											<TR>
												<TD align="left" colSpan="8">
													<TABLE id="Table2" style="BORDER-BOTTOM: 1px solid; BORDER-LEFT: 1px solid; WIDTH: 100%; BORDER-TOP: 1px solid; BORDER-RIGHT: 1px solid"
														runat="server">
														<TR>
															<TD>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; Type</TD>
															<TD style="WIDTH: 79px"><INPUT id="optCredit" tabIndex="4" type="radio" CHECKED name="optCreditDebit">Cr&nbsp;&nbsp;<INPUT id="optDebit" type="radio" name="optCreditDebit">Dr</TD>
															<TD style="WIDTH: 59px">Acct Code</TD>
															<TD style="WIDTH: 163px"><INPUT class="InputText" id="txtVoucherAccount" onlosecapture="clearAcctCodeTable();" onblur="clearAcctCodeTable();"
																	style="WIDTH: 58px; HEIGHT: 20px" tabIndex="5" maxLength="8" onchange="return validateAccountCode();"
																	size="4" name="txtVoucherAccount" runat="server"><INPUT class="InputText" id="txtVoucherAcctName" style="WIDTH: 82px; HEIGHT: 20px" tabIndex="6"
																	readOnly maxLength="50" size="8" name="txtVoucherAcctName" runat="server">&nbsp;<INPUT class="inputbutton" id="cmdAcctCodeHelpList" style="WIDTH: 14px; HEIGHT: 20px" accessKey="a"
																	onclick="return txtVoucherAccount_onclick();" tabIndex="12" type="button" value=".." name="cmdAcctCodeHelpList"></TD>
															<TD>Amount</TD>
															<TD><INPUT class="InputText" id="txtVoucherAmt" style="HEIGHT: 20px" tabIndex="7" maxLength="11" size="14" name="txtVoucherAmt" runat="server"></TD>
															<TD align="right"><INPUT class="inputbutton" id="cmdAddEntry" style="WIDTH: 47px; HEIGHT: 20px" accessKey="a"
																	onclick="cmdAddEntry_onclick()" tabIndex="12" type="button" value="Add" name="cmdAddEntry">&nbsp;<INPUT class="inputbutton" id="cmdModifyDtlEntry" style="WIDTH: 47px; DISPLAY: none; HEIGHT: 20px"
																	accessKey="m" onclick="cmdModifyDtlEntry_onclick()" tabIndex="13" type="button" value="Modify" name="cmdModifyDtlEntry">&nbsp;<INPUT class="inputbutton" id="cmdDeleteDtlEntry" style="WIDTH: 47px; DISPLAY: none; HEIGHT: 20px"
																	onclick="cmdDeleteDtlEntry_onclick()" tabIndex="14" type="button" value="Delete" name="cmdDeleteDtlEntry">&nbsp;<INPUT class="inputbutton" id="cmdNewDtlEntry" style="WIDTH: 47px; DISPLAY: none; HEIGHT: 20px"
																	accessKey="n" onclick="cmdNewDtlEntry_onClick()" tabIndex="15" type="button" value="New" name="cmdNewDtlEntry"></TD>
														</TR>
														<TR id="trBankDtls">
															<TD>Cheque No</TD>
															<TD style="WIDTH: 79px"><INPUT class="InputText" id="txtChequeNo" style="HEIGHT: 20px" tabIndex="9" maxLength="6" size="12" name="txtChequeNo" runat="server"></TD>
															<TD style="WIDTH: 59px">Favouring</TD>
															<TD colSpan="4"><INPUT class="InputText" id="txtFavouring" style="HEIGHT: 20px" tabIndex="8" maxLength="50" size="50" name="txtFavouring" runat="server"></TD>
														</TR>
														<TR id="trBankDtls1">
															<TD>Cheque Date</TD>
															<TD style="WIDTH: 79px"><INPUT class="inputtext" id="txtChequeDate" style="WIDTH: 80px; HEIGHT: 20px" tabIndex="10"
																	maxLength="10" size="5" value="dd/mm/yyyy" name="txtChequeDate" runat="server"></TD>
															<TD style="WIDTH: 59px">Bank Name</TD>
															<TD colSpan="4"><INPUT class="InputText" id="txtBankName" style="HEIGHT: 20px" tabIndex="11" maxLength="50" size="50" name="txtBankName" runat="server">&nbsp;MICR <INPUT class="InputText" id="txtMICR" style="HEIGHT: 20px" tabIndex="9" maxLength="9"
																	size="12" name="txtMICR"></TD>
														</TR>
													</TABLE>
												</TD>
											</TR>
											<TR>
												<TD vAlign="top" align="left" colSpan="8"><span id="spnVoucherDetails" style="WIDTH: 100%; HEIGHT: 100px; OVERFLOW: auto">
														<TABLE id="pnlVoucherDetails" style="BORDER-BOTTOM: 1px solid; BORDER-LEFT: 1px solid; WIDTH: 95%; HEIGHT: 100px; BORDER-RIGHT: 1px solid; ORDER-TOP: 1px solid"
															border="1">
															<tr bgColor="silver">
																<th>
																	Sr No</th>
																<th>
																	Cr/Dr</th>
																<th>
																	Account</th>
																<th>
																	Account Description</th>
																<th>
																	Amount</th>
																<th>
																	Favouring</th>
																<th>
																	Cheque No</th>
																<th style="WIDTH: 88px">
																	Cheque Date</th>
																<th>
																	Bank Name</th>
																<th>
																	MICR
																</th>
															</tr>
														</TABLE>
													</span>
												</TD>
											</TR>
										</table>
									</td>
								</tr>
								<tr>
									<td vAlign="top" width="100%" colSpan="2">
										<table id="pnlSearchVouchers" style="DISPLAY: none" width="100%">
											<TR>
												<TD>From Date</TD>
												<TD><INPUT class="inputtext" id="txtSearchVoucherFromDate" style="WIDTH: 80px; HEIGHT: 20px"
														maxLength="10" size="5" value="dd/mm/yyyy" name="txtSearchVoucherFromDate"
														runat="server"></TD>
												<TD>To Date</TD>
												<TD><INPUT class="inputtext" id="txtSearchVoucherToDate" style="WIDTH: 80px; HEIGHT: 20px"
														maxLength="10" size="5" value="dd/mm/yyyy" name="txtSearchVoucherToDate"
														runat="server"></TD>
												<TD>Voucher No From</TD>
												<TD><INPUT class="InputText" id="txtSearchVoucherFrom" style="WIDTH: 95px; HEIGHT: 20px" maxLength="14" onchange="CopyTo(this.value,'txtSearchVoucherTo')" name="txtSearchVoucherFrom"
														runat="server"></TD>
												<TD>To</TD>
												<TD><INPUT class="InputText" id="txtSearchVoucherTo" style="WIDTH: 95px; HEIGHT: 20px" maxLength="14" name="txtSearchVoucherTo" runat="server"></TD>
											</TR>
											<TR>
												<TD>Voucher Type</TD>
												<TD colSpan="3"><SELECT id="cmbSearchVoucherType" style="WIDTH: 192px" name="cmbSearchVoucherType" runat="server"></SELECT></TD>
												<TD>Creation Date From</TD>
												<TD><INPUT class="inputtext" id="txtSearchEntryFromDate" style="WIDTH: 80px; HEIGHT: 20px"
														maxLength="10" size="5" value="dd/mm/yyyy" name="txtSearchEntryFromDate"
														runat="server"></TD>
												<TD>To</TD>
												<TD><INPUT class="inputtext" id="txtSearchEntryToDate" style="WIDTH: 80px; HEIGHT: 20px" maxLength="10" size="5" value="dd/mm/yyyy" name="txtSearchEntryToDate" runat="server"></TD>
											</TR>
											<TR>
												<TD>Narration</TD>
												<TD colSpan="3"><INPUT class="InputText" id="txtSearchNarration" style="WIDTH: 213px; HEIGHT: 20px" maxLength="50" size="30" name="txtSearchNarration" runat="server"></TD>
												<TD>Status</TD>
												<TD><SELECT id="cmbSearchStatus" style="WIDTH: 100px" name="cmbSearchStatus" runat="server">
														<option value="All" selected>All</option>
														<option value="1001">Captured</option>
														<option value="1002">Released</option>
														<option value="1003">Cancelled</option>
													</SELECT></TD>
												<TD align="right" colSpan="2"></TD>
											</TR>
											<TR>
												<TD></TD>
												<TD colSpan="3"><INPUT id="hdnLastPage" style="WIDTH: 16px; HEIGHT: 20px" type="hidden" size="1" name="Hidden1"
														runat="server"><INPUT id="hdnTotalPage" style="WIDTH: 16px; HEIGHT: 20px" type="hidden" size="1" name="hdnTotalPage"
														runat="server"><INPUT id="hdnCurrentPage" style="WIDTH: 16px; HEIGHT: 20px" type="hidden" size="1" name="hdnCurrentPage"
														runat="server">&nbsp;<INPUT id="Hidden1" style="WIDTH: 16px; HEIGHT: 20px" type="hidden" size="1" name="Hidden1"
														runat="server"><INPUT id="Hidden2" style="WIDTH: 16px; HEIGHT: 20px" type="hidden" size="1" name="hdnTotalPage"
														runat="server"><INPUT id="Hidden3" style="WIDTH: 16px; HEIGHT: 20px" type="hidden" size="1" name="hdnCurrentPage"
														runat="server"><INPUT id="hdnVoucherAcctDesc" style="WIDTH: 18px; HEIGHT: 19px" type="hidden" size="1"
														name="txtVoucherAcctDesc" runat="server"></TD>
												<TD></TD>
												<TD></TD>
												<TD align="right" colSpan="2"><INPUT class="inputbutton" id="cmdSeachVouchers" style="WIDTH: 80px; HEIGHT: 20px" accessKey="u"
														onclick="return cmdSeachVouchers_onClick();ClearErrorBox()" type="submit" value="Search" name="cmdSeachVouchers"
														runat="server"></TD>
											</TR>
										</table>
									</td>
								</tr>
							</table>
						</td>
					</tr>
					<tr>
						<td>
							<table style="WIDTH: 100%">
								<tr>
									<td></td>
								</tr>
								<tr>
									<td>
										<table style="WIDTH: 100%">
											<TR>
												<TD>
<asp:button accessKey={ style="DISPLAY: none" id=cmdFirst designtimesp="20684" runat="server" CssClass="InputButton" Width="24px" Height="18px" Text="<<"></asp:button><asp:button id="CmdPrev" style="DISPLAY: none" accessKey="<" runat="server" Width="24px" CssClass="Inputbutton"
														Text="<" Height="18px" CausesValidation="False"></asp:button><asp:label id="lblPageDetails" runat="server" Width="144px"></asp:label>&nbsp;&nbsp;<asp:button id="cmdNext" style="DISPLAY: none" accessKey=">" runat="server" Width="26px" CssClass="Inputbutton"
														Text=">" Height="18px" CausesValidation="False"></asp:button> 
<asp:button accessKey=} style="DISPLAY: none" id=cmdLast designtimesp="20689" runat="server" CssClass="InputButton" Width="23px" Height="18px" Text=">>"></asp:button><asp:label id="lblTotalRecords" runat="server" Width="144px"></asp:label>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 
                  &nbsp;&nbsp; 
														<INPUT style="WIDTH: 200px; DISPLAY: none; HEIGHT: 20px" id=cmdVoucherDetails class=inputbutton onclick=cmdVoucherDetails_Onclick(); value="View Details For Selected Voucher" type=button name=cmdVoucherDetails> 
														</TD>
											</TR>
											<tr>
												<td><asp:xml id="xmlSearchResult" runat="server" TransformSource="css/VoucherHeader.xslt"></asp:xml></td>
											</tr>
										</table>
									</td>
								</tr>
								<TR>
									<TD></TD>
								</TR>
							</table>
						</td>
					</tr>
				</table>
			</form>
		</DIV>
		<div id="DivToggleErros" style="Z-INDEX: 102; POSITION: absolute; BACKGROUND-COLOR: gainsboro; DISPLAY: none; COLOR: #ff0033; TOP: 5px; LEFT: 550px"
			runat="server"><span id="s1" style="CURSOR: hand" onclick="HideErrors();" runat="server"><u>Hide 
					Errors</u></span>
		</div>
		<div id="divErrors" style="Z-INDEX: 102; POSITION: absolute; BACKGROUND-COLOR: gainsboro; DISPLAY: none; COLOR: #ff0033; TOP: 18px; LEFT: 550px"
			runat="server"></SPAN></div>
		<DIV id="voucherCodeDialog" onmouseleave="voucherCodeDialog_onmouseleave();" style="Z-INDEX: 100; POSITION: absolute; BACKGROUND-COLOR: gainsboro; VISIBILITY: hidden; TOP: 10px; LEFT: 200px">
			<table id="tblVoucherCode">
				<tr>
					<th>
						<font color="#00000">Select Code </font>
					</th>
				</tr>
			</table>
		</DIV>
	</BODY>
</HTML>
