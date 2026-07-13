<%@ Page language="c#" Codebehind="CLI_CorpAcct.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.CLI_CorpAcct" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
  <HEAD>
		<title>Default</title>
		<meta content="False" name="vs_showGrid">
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<script language="javascript" src="Script/tabsheet.js"></script>
		<SCRIPT language="Javascript" src="script/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="script/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../Core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../Core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/CLI_CorpAcct.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/DefaultValues.js"> </SCRIPT>
		<script>		
		
		var FI ="22";
		var FII = "23"; 
		var NRI = "24";
		var Corporate = "25";		
		var Foreigner = "27";
		var Mfund="28";		
		var Trust="29";
		var Bank="30";
		var clearingHouse = "31" ;
		var OtherDepositoryAccnt = "32";
		
		var accntType = "";   
		var accntSubType = "";
		var product=""
		var occupationCode = "";
		var TdsCode = "";
		var ProductCode = "";
		
		var XMLAccountTypes = "";
		var selectedCategoryTextBox; 
		var selectedCategoryHidden ;  
		var bServerError=false;
		var bLoadDefaults;
		var priPhone;
		var altPhone;
		var priPhoneValue;
		var altPhoneValue;
		
		 function cmdBusinessNatureHelp_Onclick()
		{
			var retVal; 
			var oArg = new Object();	
			oArg.AcctType = 'ACTIVE';
			retVal = window.showModalDialog("../NSDL/Frame_CLI_BusinessNature.htm",oArg); 
			if(retVal != null)
			{			
				document.getElementById("txtNatureOfBusiness").value = retVal.sInstReason;
			}			
			return;
		}
	function NameTxtOnChange(ctrl)
	{
		//alert(ctrl.value);
		//return;
		if(ctrl.value != "")
		{
			if(! ValidateName(ctrl.value))
			{
				alert("Invalid Name");	
				ctrl.value="";
				ctrl.focus();
			}
		}	
	}		
	function SignatureFile_onclick(sSigType)
	{  
		var sAcctId = document.all("hdnSelectedItem").value;
		var sAcctIdLen = sAcctId.length;
		
		if(sAcctIdLen == 1)
		{
		alert("Signature scanning is allowed only after registration of Account.\nPlease Register your account. ");
		return;
		}
		var oArg = new Object();
		oArg.AcctId=document.all("hdnSelectedItem").value;
		oArg.Command=document.all("hdnCommand").value;
		oArg.SigType=sSigType;
		oArg.Command=""
		//var retVal = window.showModalDialog("SignatureFileUpload.aspx",oArg);
		var retVal = window.showModalDialog("frameSignFileUpload.htm",oArg);		
		//window.open("SignatureUploadtoIIS.aspx?AcctId="+oArg.AcctId+"&Command="+oArg.Command+"&SigType="+oArg.SigType); // Test
		
		
		var sImgLink;
		
		if(sSigType == 'CLIENT')
		{
			//alert(sSigType);
			sImgLink = document.all("imgClientSign").src;
			document.all("imgClientSign").src=sImgLink;	
		}
		else if(sSigType == 'POA')
		{
			//alert(sSigType);
			sImgLink = document.all("imgPoaSign").src;
			document.all("imgPoaSign").src=sImgLink;	
		}
	}
	
	
	function chkDivBankECS_onClick()
	{
		var bChecked = document.all("chkDivBankECS").checked;
		document.all("txtDivBankName").value = ""
		document.all("txtDivBankCode").value = ""
		document.all("txtDivBankAccntNo").value = ""
		document.all("lstDivBankAcctType").value = -1 ;
		document.all("lstDivBankCurrency").value = -1 ;				
		if (!bChecked)
		document.all("chkCopyFinBnkDetails").checked = bChecked;
		
		document.all("chkCopyFinBnkDetails").disabled = (!bChecked) 
		document.all("cmdDivBankSearch").disabled = (!bChecked)
		document.all("txtDivBankName").disabled = (!bChecked)
		document.all("txtDivBankCode").disabled = (!bChecked)
		document.all("txtDivBankAccntNo").disabled = (!bChecked) 
		document.all("lstDivBankAcctType").disabled = (!bChecked) 
		document.all("lstDivBankCurrency").disabled = (!bChecked) 
	
	}
	function chkCopyFinBnkDetails_onclick()
	{
		if (document.all("chkCopyFinBnkDetails").checked)
				{
					document.all("txtDivBankName").value = document.all("txtBankName").value;				
					document.all("txtDivBankCode").value = document.all("txtBankCode").value;
					document.all("lstDivBankAcctType").value = document.all("lstBankAcctType").value;
					document.all("txtDivBankAccntNo").value  = document.all("txtBankAcctNo").value;
					document.all("lstDivBankCurrency").value  = document.all("lstBankCurrency").value;
				}
	}
	function Signature_onclick(sSigType)
	{  
	var sAcctId = document.all("hdnSelectedItem").value;
	var sAcctIdLen = sAcctId.length;
		if(sAcctIdLen == 1)
		{
		alert("Signature scanning is allowed only after registration of Account.\nPlease Register your account. ");
		return;
		}
		var oArg = new Object();
		oArg.AcctId=document.all("hdnSelectedItem").value;
		oArg.Command=document.all("hdnCommand").value;
		oArg.SigType=sSigType;
		oArg.Command=""
		var retVal = window.showModalDialog("signature.aspx",oArg);
		var sImgLink = document.all("imgClientSign").src
		document.all("imgClientSign").src=sImgLink;
	}


function cmdAddNew_onClick()
	{
		var bConfirm;
		var sMessage;
		sMessage = "Do you want to clear the form for new entry.\n Changes will be lost?";
		bConfirm = confirm(sMessage);
		return bConfirm;		
	}
	
function CDSLBankSearch()
{
	var oArg = null;
		var retVal = window.showModalDialog("../CDSL/frameBankSearch.htm",oArg);					
		if (retVal != null)
		{				
			if (event.srcElement.name =='cmdBankSearch')			
			{
				document.all("txtBankName").value = retVal.BankName;				
				document.all("txtBankCode").value = retVal.BankCode;
				if (document.all("chkCopyFinBnkDetails").checked)
				{
					document.all("txtDivBankName").value = document.all("txtBankName").value;				
					document.all("txtDivBankCode").value = document.all("txtBankCode").value;
				}
			}			
			if(event.srcElement.name == 'cmdDivBankSearch')
			{
				document.all("txtDivBankName").value = retVal.BankName;				
				document.all("txtDivBankCode").value = retVal.BankCode;
			}
		}
}

		
function optNomineeGuardian_onclick()
{
if (event.srcElement.id=='optGuardian')
	{
		document.all("pnlGuardian").style.display="inline";
		document.all("pnlNominee").style.display="none";
	}
else if (event.srcElement.id=='optNominee')
	{
		document.all("pnlGuardian").style.display="none";
		document.all("pnlNominee").style.display="inline";
	}
}		
function Tab_onclick(crrAddress,regAddress,nriLocalAddess,nriFrgnAddress )
{


	if (crrAddress)
	{		
		//onclick="this.blur();			
		document.all("ForeignAddress").className= "clsTab";
		document.all("Registered").className= "clsTab"	;	
		document.all("Correspondance").className= "clsTabSelected"		;
		document.all("LocalAddress").className= "clsTab"		;
						
		document.all("pnlCrrAddress").style.display="inline";
		document.all("pnlRegAddress").style.display="none";
		document.all("pnlNRILocalAddess").style.display="none";
		document.all("pnlNRIFrgnAddress").style.display="none";	
	}
	if (regAddress)
		{		
		
		document.all("ForeignAddress").className= "clsTab";
		document.all("Registered").className= "clsTabSelected";		
		document.all("Correspondance").className= "clsTab";		
		document.all("LocalAddress").className= "clsTab";		
		
		document.all("pnlCrrAddress").style.display="none";
		document.all("pnlRegAddress").style.display="inline";
		document.all("pnlNRILocalAddess").style.display="none";
		document.all("pnlNRIFrgnAddress").style.display="none";	
	
		}	
	if (nriLocalAddess)
	{
		document.all("ForeignAddress").className= "clsTab";
		document.all("Registered").className= "clsTab"	;	
		document.all("Correspondance").className= "clsTab";
		document.all("LocalAddress").className= "clsTabSelected ";
			
		document.all("pnlCrrAddress").style.display="none";
		document.all("pnlRegAddress").style.display="none";
		document.all("pnlNRILocalAddess").style.display="inline";
		document.all("pnlNRIFrgnAddress").style.display="none";	
	}
	if (nriFrgnAddress)
	{
		document.all("ForeignAddress").className= "clsTabSelected";
		document.all("Registered").className= "clsTab";		
		document.all("Correspondance").className= "clsTab";		
		document.all("LocalAddress").className= "clsTab";		
		
		document.all("pnlCrrAddress").style.display="none";
		document.all("pnlRegAddress").style.display="none";
		document.all("pnlNRILocalAddess").style.display="none";
		document.all("pnlNRIFrgnAddress").style.display="inline";	
	}
}
function populateErrorTable(sErrMsg) 	
	{
	   //alert('inside populate error table');
		var newErrorRow ;
		var newErrorCell ;	
		var oTable;
		oTable = document.all("Tblerror");
		var innrHtml = "";
		innrHtml = "<font color=red size=1>"+ sErrMsg + "</font>" ;		 
		if (isNewValidation(innrHtml))
				{
					newErrorRow = oTable.insertRow();	
					newErrorCell =  newErrorRow.insertCell();				
					newErrorCell.innerHTML = "<font color = red size = 1 >"+ sErrMsg + "</font>" ;						
				}
		//cmd_DisplayErrDialog_onclick();		
		var errDlg = parent.frames("main").Tblerror ;			
		errDlg.style.display = "inline";
		return ;		
	}
	//---------------------
	function clearErrorTable()
	{
		var oTable;
		oTable = document.all("Tblerror");	
		for (curr_row = oTable.rows.length -1 ; curr_row >= 0  ; curr_row--)
		{	 
		oTable.deleteRow(curr_row);  	 
		}			
	}		
function cmd_DisplayErrDialog_onclick()
{	
	var errDlg = parent.frames("main").Tblerror ;	
	if (errDlg.style.display == "none")
		errDlg.style.display = "inline";
	else		
		errDlg.style.display = "none";
}

function cmdChrgsBnkSearch_onclick()
{ 
	var oArg = null;
		var retVal = window.showModalDialog("../core/frameBankSearch.htm",oArg);					
		if (retVal != null)
		{				
		
			document.getElementById("txtChrBankName").value = retVal.BankName; 				
			document.getElementById("txtCBnkBranchName").value =retVal.BranchName												
			document.getElementById("txtChrBankCode").value =retVal.BranchCode										
			document.getElementById("hdnChrBank").value= retVal.BranchCode			
			document.getElementById("txtChrBankMICR").value = retVal.MICR;										
		}
}

function cmdSearchGroup_onclick()
{
	var oArg = null;
	var retVal = window.showModalDialog("FrameGroupHelpList.htm",oArg);			
	if (retVal != null)
		{				
		document.getElementById("txtGroup").value   = retVal.GroupName;	
		document.getElementById("hdnGroup").value =  retVal.GroupId ;		
		}		
}
function cmdBranchSearch_onclick()
	{
	var oArg = null;
	var retVal = window.showModalDialog("../CDSL/FrameBranchHelpList.htm",oArg);			
		if (retVal != null)
			{				
			document.all("txtHldrTitle").focus();
				document.getElementById("txtBranch").value =retVal.BranchName;
				document.getElementById("txtBranch").title =retVal.BranchName.trim();
				document.getElementById("hdnBranch").value = retVal.BranchCode.trim();																												
				var bOverwriteDefaultDivBank;
				var bOverwriteDefaultChargeBank;				
				bOverwriteDefaultChargeBank = document.getElementById("chkGetChargeBankDetails").checked;
				if(bOverwriteDefaultChargeBank)
				{
					var objXmlDom = new ActiveXObject("Microsoft.XMLDOM");
					var objHTTP = new ActiveXObject("Microsoft.XMLHTTP");
					var szURL = "BranchHelpList.aspx?reqId=DEF_BNK_DETAILS&BranchCode=" + retVal.BranchCode;
					var szHttpMethod = "POST";
					var szRequest = "";					
					objHTTP.Open(szHttpMethod, szURL, false);
					objHTTP.SetRequestHeader("Content-Type", "application/x-www-form-urlencoded");
					objHTTP.Send(szRequest);
					var szReply = objHTTP.ResponseText;			
					//alert(szReply);
					if (objHTTP.status != 200)
					{					
						//failure
						szReply = "";
						//alert("No data");
						return;
					}	
					if (!objXmlDom.loadXML(szReply))
					{
						var sErr = "Response XML String is messed up or valuation not available \n" ;
						//alert(sErr);
						document.write(szReply); 
						return;
					}
					var nodeDefBank = objXmlDom.getElementsByTagName("RES/DEFAULT_BANK").item(0);					
					var sBankBranchCode = nodeDefBank.getElementsByTagName("BANK_BR_CODE").item(0).text;					
					var sBranchName = nodeDefBank.getElementsByTagName("BRANCH_NAME").item(0).text;					
					var sBankName = nodeDefBank.getElementsByTagName("BANK_NAME").item(0).text;
					var sMICR = nodeDefBank.getElementsByTagName("MICR").item(0).text;
					var sAdd1 = nodeDefBank.getElementsByTagName("ADD1").item(0).text;
					var sAdd2 = nodeDefBank.getElementsByTagName("ADD2").item(0).text;
					var sAdd3 = nodeDefBank.getElementsByTagName("ADD3").item(0).text;
					var sPin = nodeDefBank.getElementsByTagName("PIN").item(0).text;					
					if(bOverwriteDefaultDivBank)
					{
						document.getElementById("txtBnkName").value = sBankName ;
						//document.getElementById("txtBnkName").title = sBankName;
						if(sBranchName.length != 0) 
						
						document.getElementById("txtCBranchName").value = sBranchName;
						document.getElementById("txtBnkMICR").value = sMICR;	
						//if(sBranchName.length != 0)
						//	document.getElementById("txtBnkAddress").value = sBranchName + ",";
						
						document.getElementById("txtBnkAddress").value = sBranchName;	
						document.getElementById("txtBnkAddress2").value = sAdd1;	
						document.getElementById("txtBnkAddress3").value = sAdd2;	
						document.getElementById("txtBnkAddress4").value = sAdd3;	
						document.getElementById("txtBnkPIN").value = sPin;	
					}
					if(bOverwriteDefaultChargeBank)
					{
										
					document.getElementById("txtCBnkBranchName").value= sBranchName
					document.getElementById("txtChrBankMICR").value=sMICR;
					document.getElementById("txtChrBankCode").value= sBankBranchCode
					document.getElementById("txtChrBankName").value= sBankName;
					document.getElementById("hdnChrBank").value  = sBankBranchCode;
			
					/*	document.getElementById("txtCBankCode").value = sBankBranchCode;
						document.getElementById("txtCBankName").value = sBankName;
						 if(sBranchName.length != 0) 
							document.getElementById("txtCBankName").value += "(" +sBranchName  + ")";
						document.getElementById("txtCBankName").title = sBankName;
						if(sBranchName.length != 0)  
							document.getElementById("txtCBankName").title += "(" +sBranchName  + ")";
						document.getElementById("txtCMICR").value = sMICR;
					*/
					}
				}			
			
			}	
	}		
function body_onload()
	{
		fnTabClick('0');		
		/// simulate click 
		/// needs review 
		try{
		document.all("hdnBranch").focus();
		}catch(e){}
		
		if(document.all("hdnCommand").value=="VIEW")
		{
			document.all("chkCorrAddress").disabled=true;
		}
		document.all("pnlCrrAddress").style.display="inline";
		document.all("pnlRegAddress").style.display="none";
		document.all("pnlNRILocalAddess").style.display="none";
		document.all("pnlNRIFrgnAddress").style.display="none";							
		try{InitializeMenuArea();}catch(e){}
		populatelstAccntType();								
		if (bLoadDefaults)
		{	
			loadDefaultValues();						
		}		
		addhandlers(document.forms[0].all);		
  		if(bServerError)
		{		
			var errDlg = document.getElementById('errorDialog');
			errDlg.style.visibility = "visible"; 			
		}
		document.getElementById("cmdPaymentDetails").value = "+";
		cmdShowPayment_Click("+");
	}
	
	function cmdShowPayment_Click(val)
	{
	var x = document.getElementById("cmdPaymentDetails");
	var elem = document.getElementsByName("paydet");
	var i;
	for(i=0;i<elem.length;i++)
	{
		if(val=="-")
		{
			x.value="+";
			elem(i).style.display="none";			
		}
		else
		{
			x.value="-";
			elem(i).style.display="inline";
		}	
	}
	}
function populatelstAccntType()
	{					
			var objTypesXMLDOM = new ActiveXObject("Microsoft.XMLDOM");		
			if(!objTypesXMLDOM.loadXML(XMLAccntTypesDetails.xml))
			{		
			var Err = "XML string incorrect " ;
			alert(Err);		
			}
			else
			{
				var nodes = objTypesXMLDOM.getElementsByTagName("beneficiary_type_master");						
				for(var i=0 ; i < nodes.length ; i++)
				{					
				newoption = document.createElement("OPTION");
				newoption.text = nodes.item(i).childNodes.item(1).text  ;				
				newoption.value = nodes.item(i).childNodes.item(0).text ;				
				if (accntType != null &&   newoption.value == accntType )	
				{								
					newoption.selected = true ;		
				}
				document.getElementById("lstAccntType").add(newoption);											
				}								
				lstAccntType_onchange();
				
			}		 
		}
		
function lstAccntType_onchange()
{	
	var selectedAcctHolder ="";
	selectedAcctHolder = document.getElementById("lstAccntType").value
	
	// 08-11
	//alert("selectedAcctHolder:"+selectedAcctHolder);
	//alert("Nationality COde:"+document.getElementById("lstHldrNationality").value);
	//if(selectedAcctHolder == "22" )
	{
		//document.getElementById("lstHldrNationality").value = 1;
	}
	if(selectedAcctHolder == "23" || selectedAcctHolder == "30")
	{
		document.all("lblRbiRefNo").style.display = "inline";
		document.all("lblRbiRefNo").visible = true;
		
		document.all("lblRbiApprDate").style.display = "inline";
	}
	else
	{
		document.all("lblRbiRefNo").style.display = "none";
		document.all("lblRbiRefNo").visible = false;
		document.all("lblRbiApprDate").style.display = "none";
	}
	if(selectedAcctHolder==FII)
	{
		document.all("chkForeigner").checked = true ;	
		document.all("chkMfund").checked = false ;	
		document.all("chkTrust").checked = false;	
		document.all("chkBank").checked = false ;	
		
	}	
	else if (selectedAcctHolder==Trust) 
	{
		document.all("chkForeigner").checked = false ;	
		document.all("chkMfund").checked = false ;	
		document.all("chkTrust").checked = true;	
		document.all("chkBank").checked = false ;				
		
	}
	else if (selectedAcctHolder==Bank)
	{
		document.all("chkForeigner").checked = false ;	
		document.all("chkMfund").checked = false ;	
		document.all("chkTrust").checked = false;	
		document.all("chkBank").checked = true ;	
		
	} 
	else if (selectedAcctHolder==Mfund)
	{
		document.all("chkForeigner").checked = false ;	
		document.all("chkMfund").checked = true ;	
		document.all("chkTrust").checked = false;	
		document.all("chkBank").checked = false ;
		
	} 
	else 
	{
		document.all("chkForeigner").checked = false ;	
		document.all("chkMfund").checked = false ;	
		document.all("chkTrust").checked = false;	
		document.all("chkBank").checked = false ;
		
	}
	
	if(selectedAcctHolder==FII)
	{
		document.all("txtNRIFAddress1").readOnly  = false;
		document.all("txtNRIFAddress2").readOnly  = false;
		document.all("txtNRIFAddress3").readOnly  = false;
		document.all("txtNRIFCity").readOnly  = false;
		document.all("txtNRIFState").readOnly  = false;
		document.all("txtNRIFCountry").readOnly  = false;
		document.all("lstNRIFPhoneInd").disabled  = false;
		document.all("txtNRIFPhone").readOnly  = false;
		document.all("lstNRIFAltPhoneInd").disabled  = false;
		document.all("txtNRIFAltPhone").readOnly  = false;
		document.all("txtNRIFPIN").readOnly  = false;
		document.all("txtNRIFFax").readOnly  = false;
		document.all("txtNRIFUserTxt1").readOnly  = false;
		document.all("txtNRIFUserTxt2").readOnly  = false;
		document.all("txtNRIFUserTxt3").readOnly  = false;	
	}
	else
	{
		document.all("txtNRIFAddress1").value  = "";
		document.all("txtNRIFAddress2").value  = "";
		document.all("txtNRIFAddress3").value  = "";
		document.all("txtNRIFCity").value  = "";
		document.all("txtNRIFState").value  = "";
		document.all("txtNRIFCountry").value  = "";
		document.all("lstNRIFPhoneInd").value  = "";
		document.all("txtNRIFPhone").value  = "";
		document.all("lstNRIFAltPhoneInd").value  = "";
		document.all("txtNRIFAltPhone").value  = "";
		document.all("txtNRIFPIN").value  = "";
		document.all("txtNRIFFax").value  = "";
		document.all("txtNRIFUserTxt1").value  = "";
		document.all("txtNRIFUserTxt2").value  = "";
		document.all("txtNRIFUserTxt3").value  = "";
			
		document.all("txtNRIFAddress1").readOnly  = true;
		document.all("txtNRIFAddress2").readOnly  = true;
		document.all("txtNRIFAddress3").readOnly  = true;
		document.all("txtNRIFCity").readOnly  = true;
		document.all("txtNRIFState").readOnly  = true;
		document.all("txtNRIFCountry").readOnly  = true;
		document.all("lstNRIFPhoneInd").disabled  = true;
		document.all("txtNRIFPhone").readOnly  = true;
		document.all("lstNRIFAltPhoneInd").disabled  = true;
		document.all("txtNRIFAltPhone").readOnly  = true;
		document.all("txtNRIFPIN").readOnly  = true;
		document.all("txtNRIFFax").readOnly  = true;
		document.all("txtNRIFUserTxt1").readOnly  = true;
		document.all("txtNRIFUserTxt2").readOnly  = true;
		document.all("txtNRIFUserTxt3").readOnly  = true;
	}
	
	setAcctSubType();	
	setProdtType(); 
	setTaxDeductionStatus();
	setOccupationCode();
	
	
}

var occupationCode = "";
var TdsCode = "";
		
var sXMLValidTaxDedCombination = "<MAIN>   <ACCT_TYPE CODE= '22' DESC = 'FI' >	<TDS>   	 <TAX_DED_STATUS CODE = '5'>DOMESTIC COMPANIES</TAX_DED_STATUS><TAX_DED_STATUS CODE = '6'>OVERSEAS CORPORATE BODIES</TAX_DED_STATUS>   	</TDS>     </ACCT_TYPE>   <ACCT_TYPE CODE= '23' DESC = 'FII' >	<TDS>   	 <TAX_DED_STATUS CODE = '7'>FORIEGN COMPANIES</TAX_DED_STATUS>	 <TAX_DED_STATUS CODE = '9'>DOUBLE TAXATION TREATY</TAX_DED_STATUS>   	</TDS>     </ACCT_TYPE>   <ACCT_TYPE CODE= '25' DESC = 'CORPORATE' >	<TDS>   	 <TAX_DED_STATUS CODE = '5'>DOMESTIC COMPANIES</TAX_DED_STATUS>	 <TAX_DED_STATUS CODE = '6'>OVERSEAS CORPORATE BODIES</TAX_DED_STATUS>	 <TAX_DED_STATUS CODE = '7'>FOREIGN COMPANIES</TAX_DED_STATUS>	 <TAX_DED_STATUS CODE = '9'>DOUBLE TAXATION TREATY</TAX_DED_STATUS>   	</TDS>     </ACCT_TYPE>   <ACCT_TYPE CODE= '28' DESC = 'MUTUAL FUNDS' >	<TDS>   	 <TAX_DED_STATUS CODE = '8'>MUTUAL FUND</TAX_DED_STATUS>   	</TDS>     </ACCT_TYPE>   <ACCT_TYPE CODE= '29' DESC = 'TRUSTS' >	<TDS>   	 <TAX_DED_STATUS CODE = '5'>DOMESTIC COMPANIES</TAX_DED_STATUS>	 <TAX_DED_STATUS CODE = '10'>OTHERS</TAX_DED_STATUS>	   	</TDS>     </ACCT_TYPE>   <ACCT_TYPE CODE= '30' DESC= 'BANK'><TDS><TAX_DED_STATUS CODE = '5'>DOMESTIC COMPANIES</TAX_DED_STATUS>   	 <TAX_DED_STATUS CODE = '7'>FOREIGN COMPANIES</TAX_DED_STATUS>	 <TAX_DED_STATUS CODE = '9'>DOUBLE TAXATION TREATY</TAX_DED_STATUS>	 <TAX_DED_STATUS CODE = '10'>OTHERS</TAX_DED_STATUS>      </TDS>     </ACCT_TYPE>  <ACCT_TYPE CODE= '31' DESC = 'CLEARING HOUSE'>	<TDS>	  <TAX_DED_STATUS CODE = '5'>DOMESTIC COMPANIES</TAX_DED_STATUS> <TAX_DED_STATUS CODE = '10'>OTHERS</TAX_DED_STATUS>   	</TDS>    	    </ACCT_TYPE> 	      <ACCT_TYPE CODE= '32' DESC = 'OTHER DP ACCOUNT'>	<TDS>	  <TAX_DED_STATUS CODE = '5'>DOMESTIC COMPANIES</TAX_DED_STATUS>   	  <TAX_DED_STATUS CODE = '6'>OVERSEAS CORPORATE BODIES</TAX_DED_STATUS>	  <TAX_DED_STATUS CODE = '7'>FOREIGN COMPANIES</TAX_DED_STATUS>	  <TAX_DED_STATUS CODE = '9'>DOUBLE TAXATION TREATY</TAX_DED_STATUS></TDS></ACCT_TYPE> </MAIN>";


   // Added on 07-11	
function setTaxDeductionStatus()
	 {	  	 
		var lstElement = document.getElementById("lstAccntType")
		var selectedItem = lstElement.value;
		//alert(selectedItem);
		var objTypesXMLDOM = new ActiveXObject("Microsoft.XMLDOM");	
		var OptionSize = document.getElementById("lstHldrTaxDedStat").options.length-1 ;
		// remove all items 		
		for (var i= OptionSize; i>=0; i--)		  
		document.getElementById("lstHldrTaxDedStat").remove(i);		
		if(!objTypesXMLDOM.loadXML(sXMLValidTaxDedCombination))
			{	
				alert("1:");	
				var Err = "XML string incorrect " ;
				alert(Err);		
			}
		else
			{
				var nodes = objTypesXMLDOM.getElementsByTagName("MAIN");								
				var listsize = document.getElementById("lstHldrTaxDedStat").options.length-1										
			
			
				var nodes = objTypesXMLDOM.selectNodes("MAIN/ACCT_TYPE[@CODE="+selectedItem +"]/TDS/TAX_DED_STATUS");
				//alert(" Nodez  "  + nodes[0].text);
				//alert(" Nodez  "  + nodes[0].getAttribute("CODE"));
				//alert("nodes s Length:"+ nodes.length);
				for(var i=0 ; i < nodes.length ; i++)
					{					
						//if (nodes.item(i).childNodes.item(0).text == selectedItem )
						//	{	
								newoption = document.createElement("OPTION");			
								newoption.text = nodes[i].text  ;			
								newoption.value = nodes[i].getAttribute("CODE") ;	
								if (TdsCode != null &&  newoption.value == TdsCode)	
									{										
										newoption.selected = true ;											
									}
									
									document.getElementById("lstHldrTaxDedStat").add(newoption);				
									
						//	 }			
						}
			}			 
		 if ( lstElement != null)
			{				
				var selectedElement = lstElement.value ;			 			
			}
	}	

	var sXMLOccupationCode = "<MAIN><ACCT_TYPE CODE= '22' DESC = 'FI' ><OCCUPATION> <OCCUPATION_CODE CODE = 'B'>Business</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'O'>Others</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'P'>Professional</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'S'>Service</OCCUPATION_CODE>   </OCCUPATION></ACCT_TYPE>   <ACCT_TYPE CODE= '23' DESC = 'FII' ><OCCUPATION> <OCCUPATION_CODE CODE = 'B'>Business</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'O'>Others</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'P'>Professional</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'S'>Service</OCCUPATION_CODE></OCCUPATION></ACCT_TYPE>   <ACCT_TYPE CODE= '25' DESC = 'CORPORATE' ><OCCUPATION> <OCCUPATION_CODE CODE = 'B'>Business</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'O'>Others</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'P'>Professional</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'S'>Service</OCCUPATION_CODE>   </OCCUPATION></ACCT_TYPE>   <ACCT_TYPE CODE= '28' DESC = 'MUTUAL FUNDS' ><OCCUPATION> <OCCUPATION_CODE CODE = 'B'>Business</OCCUPATION_CODE>   </OCCUPATION></ACCT_TYPE>   <ACCT_TYPE CODE= '29' DESC = 'TRUSTS' ><OCCUPATION> <OCCUPATION_CODE CODE = 'B'>Business</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'O'>Others</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'P'>Professional</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'S'>Service</OCCUPATION_CODE>   </OCCUPATION></ACCT_TYPE>   <ACCT_TYPE CODE= '30' DESC= 'BANK'> <OCCUPATION></OCCUPATION></ACCT_TYPE><ACCT_TYPE CODE= '31' DESC = 'CLEARING HOUSE'><OCCUPATION> <OCCUPATION_CODE CODE = 'O'>Others</OCCUPATION_CODE>  </OCCUPATION> </ACCT_TYPE>   <ACCT_TYPE CODE= '32' DESC = 'OTHER DP ACCOUNT'><OCCUPATION><OCCUPATION_CODE CODE = 'O'>Others</OCCUPATION_CODE></OCCUPATION> </ACCT_TYPE> </MAIN> ";
	function setOccupationCode()
	 {	  	 
		var lstElement = document.getElementById("lstAccntType");
		var selectedItem = lstElement.value;
		//alert(selectedItem);
		var objTypesXMLDOM = new ActiveXObject("Microsoft.XMLDOM");	
		var OptionSize = document.getElementById("lstHldrOccupation").options.length-1 ;
		// remove all items 		
		for (var i= OptionSize; i>=0; i--)		  
		document.getElementById("lstHldrOccupation").remove(i);		
		if(!objTypesXMLDOM.loadXML(sXMLOccupationCode ))
			{	
				//alert("1:");	
				var Err = "XML string incorrect " ;
				alert(Err);		
			}
		else
			{
				var nodes = objTypesXMLDOM.getElementsByTagName("MAIN");								
				var listsize = document.getElementById("lstHldrOccupation").options.length-1										
			
			
				var nodes = objTypesXMLDOM.selectNodes("MAIN/ACCT_TYPE[@CODE="+selectedItem +"]/OCCUPATION/OCCUPATION_CODE");
				//alert(" Nodez  "  + nodes[0].text);
				//alert(" Nodez  "  + nodes[0].getAttribute("CODE"));
				//alert("nodes s Length:"+ nodes.length);
				for(var i=0 ; i < nodes.length ; i++)
					{					
						//if (nodes.item(i).childNodes.item(0).text == selectedItem )
						//	{	
								newoption = document.createElement("OPTION");			
								newoption.text = nodes[i].text  ;			
								newoption.value = nodes[i].getAttribute("CODE") ;	
								if (occupationCode != null &&  newoption.value == occupationCode)	
									{										
										newoption.selected = true ;											
									}
								document.getElementById("lstHldrOccupation").add(newoption);				
									
						//	 }			
						}
			}			 
		 if ( lstElement != null)
			{				
				var selectedElement = lstElement.value ;			 			
			}
}
//end 07-11	
	
function setAcctSubType()
	 {	  	 
		var lstElement = document.getElementById("lstAccntType")
		var selectedItem = lstElement.value;			
		var objTypesXMLDOM = new ActiveXObject("Microsoft.XMLDOM");	
		var OptionSize = document.getElementById("lstAcctSubType").options.length-1 ;
		// remove all items 		
		for (var i= OptionSize; i>=0; i--)		  
		document.getElementById("lstAcctSubType").remove(i);		
		if(!objTypesXMLDOM.loadXML(XMLAccntTypesDetails.xml ))
			{		
				var Err = "XML string incorrect " ;
				alert(Err);		
			}
		else
			{
				var nodes = objTypesXMLDOM.getElementsByTagName("beneficiary_type_master/beneficiary_subType_master");								
				var listsize = document.getElementById("lstAcctSubType").options.length-1										
				for(var i=0 ; i < nodes.length ; i++)
					{					
						if (nodes.item(i).childNodes.item(1).text == selectedItem )
							{	
								newoption = document.createElement("OPTION");			
								newoption.text = nodes.item(i).childNodes.item(2).text  ;			
								newoption.value = nodes.item(i).childNodes.item(0).text ;																					
								if (accntSubType != null &&  newoption.value == accntSubType)	
									{										
										newoption.selected = true ;	
									}
									document.getElementById("lstAcctSubType").add(newoption);				
							 }			
						}
			}			 
		 if ( lstElement != null)
			{				
				var selectedElement = lstElement.value ;			 			
			}
	}
	var sXMLValidProductCode = "<MAIN> <beneficiary_type_master><ACCT_TYPE_CODE>22</ACCT_TYPE_CODE><ACCT_TYPE_DESC>FI</ACCT_TYPE_DESC><ACCT_CATEGORY>01</ACCT_CATEGORY><Product_master>  <PRODUCT_CODE>4</PRODUCT_CODE>  <ACCT_TYPE_CODE>22</ACCT_TYPE_CODE>  <PRODUCT_DESC>INDIAN FINANCIAL INSTITUTION</PRODUCT_DESC></Product_master> </beneficiary_type_master> <beneficiary_type_master><ACCT_TYPE_CODE>23</ACCT_TYPE_CODE><ACCT_TYPE_DESC>FII</ACCT_TYPE_DESC><ACCT_CATEGORY>01</ACCT_CATEGORY><Product_master>  <PRODUCT_CODE>5</PRODUCT_CODE>  <ACCT_TYPE_CODE>23</ACCT_TYPE_CODE>  <PRODUCT_DESC>FOREIGN INSTITUTIONAL INVESTOR</PRODUCT_DESC></Product_master> </beneficiary_type_master> <beneficiary_type_master><ACCT_TYPE_CODE>25</ACCT_TYPE_CODE><ACCT_TYPE_DESC>Corporate</ACCT_TYPE_DESC><ACCT_CATEGORY>01</ACCT_CATEGORY><Product_master>  <PRODUCT_CODE>2</PRODUCT_CODE>  <ACCT_TYPE_CODE>25</ACCT_TYPE_CODE>  <PRODUCT_DESC>CORPORATE</PRODUCT_DESC></Product_master><Product_master>  <PRODUCT_CODE>37</PRODUCT_CODE>  <ACCT_TYPE_CODE>25</ACCT_TYPE_CODE>  <PRODUCT_DESC>CORPORATE-MARGIN TRADING A/C (MANTRA)</PRODUCT_DESC></Product_master><Product_master>  <PRODUCT_CODE>40</PRODUCT_CODE>  <ACCT_TYPE_CODE>25</ACCT_TYPE_CODE>  <PRODUCT_DESC>CORPORATE-COMMODITY</PRODUCT_DESC></Product_master> </beneficiary_type_master> <beneficiary_type_master><ACCT_TYPE_CODE>28</ACCT_TYPE_CODE><ACCT_TYPE_DESC>Mutual Funds</ACCT_TYPE_DESC><ACCT_CATEGORY>01</ACCT_CATEGORY><Product_master>  <PRODUCT_CODE>6</PRODUCT_CODE>  <ACCT_TYPE_CODE>28</ACCT_TYPE_CODE>  <PRODUCT_DESC>MUTUAL FUNDS</PRODUCT_DESC></Product_master> </beneficiary_type_master> <beneficiary_type_master><ACCT_TYPE_CODE>29</ACCT_TYPE_CODE><ACCT_TYPE_DESC>Trusts</ACCT_TYPE_DESC><ACCT_CATEGORY>01</ACCT_CATEGORY><Product_master>  <PRODUCT_CODE>24</PRODUCT_CODE>  <ACCT_TYPE_CODE>29</ACCT_TYPE_CODE>  <PRODUCT_DESC>TRUST</PRODUCT_DESC></Product_master> </beneficiary_type_master> <beneficiary_type_master><ACCT_TYPE_CODE>30</ACCT_TYPE_CODE><ACCT_TYPE_DESC>Bank</ACCT_TYPE_DESC><ACCT_CATEGORY>01</ACCT_CATEGORY><Product_master>  <PRODUCT_CODE>7</PRODUCT_CODE>  <ACCT_TYPE_CODE>30</ACCT_TYPE_CODE>  <PRODUCT_DESC>BANK</PRODUCT_DESC></Product_master><Product_master>  <PRODUCT_CODE>41</PRODUCT_CODE>  <ACCT_TYPE_CODE>30</ACCT_TYPE_CODE>  <PRODUCT_DESC>BANK-COMMODITY</PRODUCT_DESC></Product_master> </beneficiary_type_master> <beneficiary_type_master><ACCT_TYPE_CODE>31</ACCT_TYPE_CODE><ACCT_TYPE_DESC>Clearing House</ACCT_TYPE_DESC><ACCT_CATEGORY>01</ACCT_CATEGORY><Product_master>  <PRODUCT_CODE>20</PRODUCT_CODE>  <ACCT_TYPE_CODE>31</ACCT_TYPE_CODE>  <PRODUCT_DESC>CH/CC HOUSE ACCOUNT</PRODUCT_DESC></Product_master> </beneficiary_type_master> <beneficiary_type_master><ACCT_TYPE_CODE>32</ACCT_TYPE_CODE><ACCT_TYPE_DESC>Other Depository Account</ACCT_TYPE_DESC><ACCT_CATEGORY>01</ACCT_CATEGORY><Product_master>  <PRODUCT_CODE>0</PRODUCT_CODE>  <ACCT_TYPE_CODE>32</ACCT_TYPE_CODE>  <PRODUCT_DESC>OTHERS</PRODUCT_DESC></Product_master> </beneficiary_type_master> </MAIN>"
	function setProdtType()
	 {	  	 
		var lstElement = document.getElementById("lstAccntType")
		var selectedItem = lstElement.value;			
		var objTypesXMLDOM = new ActiveXObject("Microsoft.XMLDOM");	
		var OptionSize = document.getElementById("lstProduct").options.length-1 ;
		// remove all items 		
		for (var i= OptionSize; i>=0; i--)		  
		document.getElementById("lstProduct").remove(i);
		//if(!objTypesXMLDOM.loadXML(XMLProductsDetails.xml ))
		
		if(!objTypesXMLDOM.loadXML(sXMLValidProductCode))
			{		
				var Err = "XML string incorrect " ;
				alert(Err);		
			}
		else
			{
				var nodes = objTypesXMLDOM.getElementsByTagName("beneficiary_type_master/Product_master");								
				var listsize = document.getElementById("lstProduct").options.length-1						
				for(var i=0 ; i < nodes.length ; i++)				
					{										
						if (nodes.item(i).childNodes.item(1).text == selectedItem )
							{										
								newoption = document.createElement("OPTION");			
								newoption.text = nodes.item(i).childNodes.item(2).text  ;			
								newoption.value = nodes.item(i).childNodes.item(0).text ;													
								
								if (product != null &&  newoption.value == product)	
									{								
										newoption.selected = true ;	
									}
									document.getElementById("lstProduct").add(newoption);				
							 }			
						}
			}			 
		 if ( lstElement != null)
			{
				
				var selectedElement = lstElement.value ;			 			
			}	
					
			
	}
	function chkCorrAddress_onclick()
		{
			if(document.all("chkCorrAddress").checked)
			{ 
				document.getElementById("txtCAddress1").value =document.getElementById("txtHldrAddress1").value ;
				document.getElementById("txtCStreet").value =document.getElementById("txtHldrAddress2").value ;
				document.getElementById("txtCAddress2").value =document.getElementById("txtHldrAddress3").value ;
				document.getElementById("txtCAddress3").value =document.getElementById("txtHldrCity").value 
				document.getElementById("txtCAddress4").value =document.getElementById("txtHldrState").value;						
				document.getElementById("txtCPIN").value =document.getElementById("txtHldrPIN").value;						
				document.getElementById("txtCCountry").value =document.getElementById("txtHldrCountry").value;
				document.getElementById("lstCPhoneInd").value =document.getElementById("lstHldrPriPhoneInd").value;
				document.getElementById("lstCSecPhoneInd").value =document.getElementById("lstHldrSecPhoneInd").value;
				
				document.getElementById("txtCE_mail").value =document.getElementById("txtHldrEmail").value  ;
				document.getElementById("txtCFAX").value =document.getElementById("txtHldrFAX").value ;
				document.getElementById("txtCPhone").value = document.getElementById("txtHldrPriPhone").value ; 
				document.getElementById("txtCAltPhone").value = document.getElementById("txtHldrSecPhone").value ; 
				document.getElementById("txtCPIN").value = document.getElementById("txtHldrPIN").value ;
			



			}
			
			else
			{
			// do notthing 
			}
			
		
	}		
	function cmdBillScheme_onclick()
		{
			var oArg = null;
			var retVal = window.showModalDialog("../cdsl/frameBillSchemeHelpList.htm",oArg,"dialogWidth:480px;dialogHeight:500px");						
			if (retVal != null)
			{
				document.getElementById("txtBillScheme").value = retVal.SchemeCode;
				document.getElementById("txtBillSchemeName").value = retVal.SchemeDesc;
							
			}			
		}
	
	function optBoth_onclick()
{
	document.all("txtCash").disabled = false;
	document.all("txtChequeAmt").disabled = false; 
	document.all("txtChequeNo").disabled = false; 
	document.all("txtPaymentBankName").disabled = false;
}

function optCash_onclick()
{
	if(document.all("optCash").checked )
	{		
		
		if (document.all("txtChequeAmt").value !="" )
		{		
			if (confirm("Remove all cheque details ?"))
				{
					document.all("txtCash").disabled = false;
					document.all("txtChequeAmt").disabled = true 
					document.all("txtChequeNo").disabled = true 
					document.all("txtPaymentBankName").disabled = true 									
					document.all("txtChequeAmt").value ="";
					document.all("txtChequeNo").value="";
					document.all("txtPaymentBankName").value = "";
					document.all("hdnPaymentBank").value  = "";												
				}
			else 
				{
					document.all("optBoth").checked = true;									
					optBoth_onclick();
				}		
		}
		else
		{
				document.all("txtChequeAmt").disabled = true 
				document.all("txtChequeNo").disabled = true 
				document.all("txtPaymentBankName").disabled = true 
				document.all("txtCash").disabled = false;

		}		
	}
}			
function optCheque_onclick()
{

 if(document.all("optCheque").checked )
	{		
		
		if (document.all("txtCash").value !="" )
		{		
			if (confirm("Remove all cash details ?"))
				{
					document.all("txtCash").value ="";					
					document.all("txtCash").disabled = true; 
					document.all("txtChequeAmt").disabled = false; 
					document.all("txtChequeNo").disabled = false;
					document.all("txtPaymentBankName").disabled = false;					
				}
			else 
				{
					document.all("optBoth").checked = true;
					optBoth_onclick();

				}		
		}	
		else
		{
					document.all("txtCash").disabled = true; 
					document.all("txtChequeAmt").disabled = false; 
					document.all("txtChequeNo").disabled = false;
					document.all("txtPaymentBankName").disabled = false;					
		}
	}

}
function setFocusOnControl(name)
	{		
		if(name != "undefined")
			{
			if((name.style.visibility!="hidden") && (name.style.display !="none") && (!name.disabled))						
			name.focus();	         
			}		
 }
 
function cmdCopyDetails_onclick()
{
	var oArg = new Object();		 
	oArg.operation = "COPY_DETAILS";
	var retVal = window.showModalDialog("FrameBOClientHelpList.htm",oArg);				
	if (retVal != null)
		{		
		var ResponseXMLDOM = new ActiveXObject("MSXML2.DOMDocument");												
		var xmlSelecteditem  =  retVal.selectedXml ;			
		if(!ResponseXMLDOM.loadXML(xmlSelecteditem))
		{		
			var Err = "No details selected" ;
			alert(Err);		
		}		
		
		//GENERAL DETAILS 
		var node ;
		node = ResponseXMLDOM.selectSingleNode("/RESPONSE");				
		if(node!= null)		
		{								
		if (ResponseXMLDOM.selectSingleNode("RESPONSE/ACCT_TYPE")!=null)
		{
			document.getElementById("lstAccntType").value 
				= node.getElementsByTagName("ACCT_TYPE").item(0).text;														

			lstAccntType_onchange();
		}
		
		if (ResponseXMLDOM.selectSingleNode("RESPONSE/ACCT_SUBTYPE")!=null)	
		document.getElementById("lstAcctSubType").value 
			= node.getElementsByTagName("ACCT_SUBTYPE").item(0).text;								
			
		if (ResponseXMLDOM.selectSingleNode("RESPONSE/PRODUCT_CODE")!=null)	
		document.getElementById("lstProduct").value 
				= node.getElementsByTagName("PRODUCT_CODE").item(0).text;						
		
		if (ResponseXMLDOM.selectSingleNode("RESPONSE/BILL_SCHEME")!=null)	
		document.getElementById("lstGeograph").value 		
			= node.getElementsByTagName("BILL_SCHEME").item(0).text;																	
		
		
		 if (ResponseXMLDOM.selectSingleNode("RESPONSE/BILL_SCHEME")!=null)	
			document.getElementById("txtBillScheme").value 
			= node.getElementsByTagName("BILL_SCHEME").item(0).text ;
			
		 if (ResponseXMLDOM.selectSingleNode("RESPONSE/FAX_INDEMNITY")!=null)				 
			 if (node.getElementsByTagName("FAX_INDEMNITY").item(0).text=='True')
				document.getElementById("chkFaxIndemnity").checked  = true;
			 else 
			 document.getElementById("chkFaxIndemnity").checked  = false;				
		
		}						
		// HOLDER DETAILS 
		node = ResponseXMLDOM.selectSingleNode("RESPONSE/FIRST_HOLDER");				
		if(node!= null)
		{			
			document.getElementById("txtHldrAddress1").value = 
				node.getElementsByTagName("ADDRESS1").item(0).text
			document.getElementById("txtHldrAddress2").value = 
				node.getElementsByTagName("ADDRESS2").item(0).text
			document.getElementById("txtHldrAddress3").value = 
				node.getElementsByTagName("ADDRESS3").item(0).text
			document.getElementById("txtHldrCity").value =
				 node.getElementsByTagName("CITY").item(0).text
			document.getElementById("txtHldrCountry").value =
				 node.getElementsByTagName("COUNTRY").item(0).text
			if(node.getElementsByTagName("DOB").item(0).text!="")
			{
				document.getElementById("txtHldrDOB").value = 
					node.getElementsByTagName("DOB").item(0).text
			}
			else
			{
				document.getElementById("txtHldrDOB").value = "dd/mm/yyyy";
								
			}
			
			document.getElementById("txtHldrEmail").value = 
				node.getElementsByTagName("EMAIL").item(0).text
			document.getElementById("txtHldrFAX").value = 
				node.getElementsByTagName("FAX").item(0).text
			document.getElementById("txtHldrFthrHsbName").value =
				 node.getElementsByTagName("FH_NAME").item(0).text
			document.getElementById("txtHldrLastName").value =
				 node.getElementsByTagName("LAST_NAME").item(0).text
			document.getElementById("txtHldrMiddleName").value = 
				node.getElementsByTagName("MIDDLE_NAME").item(0).text
			document.getElementById("txtHldrName").value =
				node.getElementsByTagName("FIRST_NAME").item(0).text
			document.getElementById("txtHldrPIN").value = 
				node.getElementsByTagName("PIN").item(0).text
				//PHONE_IND
			document.getElementById("txtHldrPriPhone").value =
				 node.getElementsByTagName("PHONE").item(0).text
			if(node.getElementsByTagName("RBI_APP_DATE").item(0).text!="")
			{
				document.getElementById("txtHldrRBIAppDate").value =
					node.getElementsByTagName("RBI_APP_DATE").item(0).text
			}
			else
			{
				document.getElementById("txtHldrRBIAppDate").value ="dd/mm/yyyy";
			}
			
			document.getElementById("txtHldrRBIRefNo").value = 
				node.getElementsByTagName("RBI_REF_NO").item(0).text
				//ALT_PHONE_IND
			document.getElementById("txtHldrSecPhone").value =
				 node.getElementsByTagName("ALT_PHONE").item(0).text
			document.getElementById("txtHldrState").value = 
				node.getElementsByTagName("STATE").item(0).text
			document.getElementById("txtHldrSuffx").value =
				 node.getElementsByTagName("SUFFIX").item(0).text
			document.getElementById("txtHldrTitle").value = 
				node.getElementsByTagName("TITLE").item(0).text		
				
			///if (node.getElementsByTagName("MINOR").item(0).text== "True")						
			///	document.getElementById("chkNomineeIsMinor").checked = "true" ;					
			///else 		
			///	document.getElementById("chkNomineeIsMinor").checked = "false" ;				
		
		///if (node.getElementsByTagName("RELATIONSHIP").item(0).text!="")
		///	document.getElementById("lstNomineeRelation").value 
		///	= node.getElementsByTagName("RELATIONSHIP").item(0).text ;		 
	}				
		
		
		// NOMINEE  DETAILS  		
		node = ResponseXMLDOM.selectSingleNode("RESPONSE/NOMINEE");				
		if(node!= null)
		{}
		// GUARDIAN DETAILS 
		node = ResponseXMLDOM.selectSingleNode("RESPONSE/GUARDIAN");				
		if(node!= null)
		{}
		// SECOND HOLDER DETAILS 
		node = ResponseXMLDOM.selectSingleNode("RESPONSE/SEC_HOLDER");				
		if(node != null)
		{				
				document.getElementById("txtSecHldrCW").value = node.getElementsByTagName("ITCIRWRD").item(0).text;
				document.getElementById("txtSecHldrFHName").value = node.getElementsByTagName("FH_NAME").item(0).text;
				document.getElementById("txtSecHldrLstName").value = node.getElementsByTagName("LAST_NAME").item(0).text;
				document.getElementById("txtSecHldrMidName").value = node.getElementsByTagName("MIDDLE_NAME").item(0).text;
				document.getElementById("txtSecHldrName").value = node.getElementsByTagName("FIRST_NAME").item(0).text;
				document.getElementById("txtSecHldrPAN").value = node.getElementsByTagName("PAN").item(0).text;
				document.getElementById("txtSecHldrSuffx").value = node.getElementsByTagName("SUFFIX").item(0).text;
				document.getElementById("txtSecHldrTitle").value = node.getElementsByTagName("TITLE").item(0).text;									
			
		}
		//THIRD HOLDER DETAILS 
		node = ResponseXMLDOM.selectSingleNode("RESPONSE/TRD_HOLDER");				
		if(node != null)
		{		
				document.getElementById("txtTrdHldrCW").value = node.getElementsByTagName("ITCIRWRD").item(0).text;
				document.getElementById("txtTrdHldrFHName").value = node.getElementsByTagName("FH_NAME").item(0).text;
				document.getElementById("txtTrdHldrLstName").value = node.getElementsByTagName("LAST_NAME").item(0).text;
				document.getElementById("txtTrdHldrMidName").value = node.getElementsByTagName("MIDDLE_NAME").item(0).text;
				document.getElementById("txtTrdHldrName").value = node.getElementsByTagName("FIRST_NAME").item(0).text;
				document.getElementById("txtTrdHldrTitle").value = node.getElementsByTagName("TITLE").item(0).text;
				document.getElementById("txtTrdHldrPAN").value = node.getElementsByTagName("PAN").item(0).text;
				document.getElementById("txtTrdHldrSuffx").value = node.getElementsByTagName("SUFFIX").item(0).text;				
		}
		//CHARGES BANK 
		node = ResponseXMLDOM.selectSingleNode("RESPONSE/CHARGES_BANK");				
		if(node != null)
		{				
			document.getElementById("hdnChrBank").value = node.getElementsByTagName("BANK_CODE").item(0).text;
			document.getElementById("lstChrBankAccntType").value = node.getElementsByTagName("ACCT_TYPE").item(0).text;
			document.getElementById("txtChrBankAccntNo").value = node.getElementsByTagName("ACCT_NUMBER").item(0).text;
			document.getElementById("txtChrBankCode").value = node.getElementsByTagName("BANK_CODE").item(0).text;
			document.getElementById("txtChrBankMICR").value = node.getElementsByTagName("MICR").item(0).text;
			document.getElementById("txtChrBankName").value = node.getElementsByTagName("NAME").item(0).text;		   
		}		
		//Dividend BANK
		node = ResponseXMLDOM.selectSingleNode("RESPONSE/DIV_BANK");				
		if(node != null)
		{				
			if (node.getElementsByTagName("ECS").item(0).text== "True")			
				document.getElementById("chkDivBankECS").checked  = true ;									
			else			
				document.getElementById("chkDivBankECS").checked  = false  ;									
			document.getElementById("txtDivBankAccntNo").value = node.getElementsByTagName("ACCT_NUMBER").item(0).text;
			document.getElementById("lstDivBankAcctType").value = node.getElementsByTagName("ACCT_TYPE").item(0).text;
			document.getElementById("lstDivBankCurrency").value = node.getElementsByTagName("CURRENCY").item(0).text;
			document.getElementById("txtDivBankName").value = node.getElementsByTagName("NAME").item(0).text;			
			document.getElementById("txtDivBankCode").value = node.getElementsByTagName("BANK_CODE").item(0).text;	   
		}
		//CORRESPONDANCE 
		node = ResponseXMLDOM.selectSingleNode("RESPONSE/CORR_ADDRESS");				
		if(node!= null)
		{			
			document.getElementById("txtCAddress1").value = node.getElementsByTagName("ADDRESS1").item(0).text
			document.getElementById("txtCAddress2").value = node.getElementsByTagName("ADDRESS2").item(0).text
			document.getElementById("txtCAddress3").value = node.getElementsByTagName("ADDRESS3").item(0).text
			document.getElementById("txtCAddress4").value = node.getElementsByTagName("ADDRESS4").item(0).text
			document.getElementById("txtCCntPerson").value = node.getElementsByTagName("CONTACT_PERSON").item(0).text
			document.getElementById("txtCE_mail").value = node.getElementsByTagName("EMAIL").item(0).text
			document.getElementById("txtCFAX").value = node.getElementsByTagName("FAX").item(0).text
			document.getElementById("txtCPhone").value = node.getElementsByTagName("PHONE").item(0).text
			document.getElementById("txtCPIN").value = node.getElementsByTagName("PIN").item(0).text
		}		
		//LOCAL ADDRESS
		node = ResponseXMLDOM.selectSingleNode("RESPONSE/LOCAL_ADDRESS");				
		if(node != null)
		{							
			document.getElementById("txtNRILPhone").value = node.getElementsByTagName("PHONE").item(0).text
			document.getElementById("lstNRILPhnInd").value = node.getElementsByTagName("PHONE_IND").item(0).text
			document.getElementById("txtNRILAltPhone").value = node.getElementsByTagName("ALT_PHONE").item(0).text
			document.getElementById("lstNRILAltPhnInd").value = node.getElementsByTagName("ALT_PHONE_IND").item(0).text
			document.getElementById("txtNRILAddress1").value = node.getElementsByTagName("ADDRESS1").item(0).text
			document.getElementById("txtNRILAddress2").value = node.getElementsByTagName("ADDRESS2").item(0).text
			document.getElementById("txtNRILAddress3").value = node.getElementsByTagName("ADDRESS3").item(0).text
			document.getElementById("txtNRILCity").value = node.getElementsByTagName("CITY").item(0).text
			document.getElementById("txtNRILCountry").value = node.getElementsByTagName("COUNTRY").item(0).text
			document.getElementById("txtNRILFax").value = node.getElementsByTagName("FAX").item(0).text
			document.getElementById("txtNRILPin").value = node.getElementsByTagName("PIN").item(0).text
			document.getElementById("txtNRILState").value = node.getElementsByTagName("STATE").item(0).text
			document.getElementById("txtNRILUsrTxt1").value = node.getElementsByTagName("UT1").item(0).text
			document.getElementById("txtNRILUsrTxt2").value = node.getElementsByTagName("UT2").item(0).text
			document.getElementById("txtNRILUsrTxt3").value = node.getElementsByTagName("UT3").item(0).text											
		}
		
		//FOREIGN ADDRESS
		node = ResponseXMLDOM.selectSingleNode("RESPONSE/FOREIGN_ADDRESS");				
		if(node != null)
		{									
			document.getElementById("txtNRIFPhone").value = node.getElementsByTagName("PHONE").item(0).text
			document.getElementById("lstNRIFPhoneInd").value = node.getElementsByTagName("ALT_PHONE_IND").item(0).text
			document.getElementById("txtNRIFAltPhone").value = node.getElementsByTagName("ALT_PHONE").item(0).text
			document.getElementById("lstNRIFAltPhoneInd").value = node.getElementsByTagName("ALT_PHONE_IND").item(0).text
			document.getElementById("txtNRIFAddress1").value = node.getElementsByTagName("ADDRESS1").item(0).text
			document.getElementById("txtNRIFAddress2").value = node.getElementsByTagName("ADDRESS2").item(0).text
			document.getElementById("txtNRIFAddress3").value = node.getElementsByTagName("ADDRESS3").item(0).text
			document.getElementById("txtNRIFCity").value = node.getElementsByTagName("CITY").item(0).text
			document.getElementById("txtNRIFCountry").value = node.getElementsByTagName("COUNTRY").item(0).text
			document.getElementById("txtNRIFFax").value = node.getElementsByTagName("FAX").item(0).text
			document.getElementById("txtNRIFPIN").value = node.getElementsByTagName("PIN").item(0).text
			document.getElementById("txtNRIFState").value = node.getElementsByTagName("STATE").item(0).text
			document.getElementById("txtNRIFUserTxt1").value = node.getElementsByTagName("UT1").item(0).text
			document.getElementById("txtNRIFUserTxt2").value = node.getElementsByTagName("UT2").item(0).text
			document.getElementById("txtNRIFUserTxt3").value = node.getElementsByTagName("UT3").item(0).text
		}		
		//POA	
		node = ResponseXMLDOM.selectSingleNode("RESPONSE/POA");				
		if(node != null)
		{			
			document.getElementById("txtPOAAddesss1").value = node.getElementsByTagName("ADDRESS1").item(0).text
			document.getElementById("txtPOAAddesss2").value = node.getElementsByTagName("ADDRESS2").item(0).text
			document.getElementById("txtPOAAddesss3").value = node.getElementsByTagName("ADDRESS3").item(0).text
			document.getElementById("txtPOAAltPh").value = node.getElementsByTagName("ALT_PHONE").item(0).text
			document.getElementById("txtPOACity").value = node.getElementsByTagName("CITY").item(0).text
			document.getElementById("txtPOACountry").value = node.getElementsByTagName("COUNTRY").item(0).text
			document.getElementById("txtPOAEmail").value = node.getElementsByTagName("EMAIL").item(0).text
			document.getElementById("txtPOAFAX").value = node.getElementsByTagName("FAX").item(0).text
			document.getElementById("txtPOAFHName").value = node.getElementsByTagName("FH_NAME").item(0).text
			document.getElementById("txtPOAFirstName").value = node.getElementsByTagName("FIRST_NAME").item(0).text
			document.getElementById("txtPOAITCrWard").value = node.getElementsByTagName("ITCIRWRD").item(0).text
			document.getElementById("txtPOALastName").value = node.getElementsByTagName("LAST_NAME").item(0).text
			document.getElementById("txtPOAMiddleName").value = node.getElementsByTagName("MIDDLE_NAME").item(0).text
			document.getElementById("txtPOAPANGIR").value = node.getElementsByTagName("PAN").item(0).text
			document.getElementById("txtPOAPIN").value = node.getElementsByTagName("PIN").item(0).text
			document.getElementById("txtPOAPriPh").value = node.getElementsByTagName("PHONE").item(0).text
			document.getElementById("txtPOARemark").value = node.getElementsByTagName("REMARK").item(0).text
			document.getElementById("txtPOAState").value = node.getElementsByTagName("STATE").item(0).text
			document.getElementById("txtPOASuffix").value = node.getElementsByTagName("SUFFIX").item(0).text
			document.getElementById("txtPOATitle").value = node.getElementsByTagName("TITLE").item(0).text
			document.getElementById("txtPOAUsrTxt1").value = node.getElementsByTagName("UT1").item(0).text
			document.getElementById("txtPOAUsrTxt2").value = node.getElementsByTagName("UT2").item(0).text
			document.getElementById("txtPOAUsrTxt3").value = node.getElementsByTagName("UT3").item(0).text
			document.getElementById("lstPOAAltPhInd").value = node.getElementsByTagName("ALT_PHONE_IND").item(0).text
			document.getElementById("lstPOAPriPhInd").value = node.getElementsByTagName("PHONE_IND").item(0).text				
		}					
	 }
	}

function hdnBranch_onChange()
{
	document.all("txtBranch").value="";
}
function chkSmsFlag()
{	
	priPhone = document.getElementById("lstHldrPriPhoneInd").value.trim();
	altPhone = document.getElementById("lstHldrSecPhoneInd").value.trim();
	priPhoneValue = document.getElementById("txtHldrPriPhone").value.trim();
	altPhoneValue = document.getElementById("txtHldrSecPhone").value.trim();
	document.getElementById("hdnPriPhone").value = priPhone;
	document.getElementById("hdnAltPhone").value = altPhone;
	if(priPhone !="M" && altPhone !="M")
	{
		alert("To Select SMS Flag, Select one of the primary or alternate Phone as Mobile.");
		document.all("chkSMSFlag").checked = false;
	}
	else if(priPhone =="M" || altPhone =="M")
	{
		if(priPhone == "M")
		{
			if(priPhoneValue.length != 10)
			{
				alert("To Select SMS Flag, Mobile No must be 10 digits");
				document.all("chkSMSFlag").checked = false;
			}
		}
		else if(altPhone == "M")
		{
			if(altPhoneValue.length != 10)
			{
				alert("To Select SMS Flag, Mobile No must be 10 digits");
				document.all("chkSMSFlag").checked = false;
			}
		}
	}
}
function priPhoneOnChange()
{
	
	if(document.all("chkSMSFlag").checked)
	{
		var confirmed = window.confirm("SMS Flag will be UnChecked, if you change the selected Phone Number");
		if(confirmed)
		{
			document.all("chkSMSFlag").checked = false;
		}
		else
		{
			document.all("lstHldrPriPhoneInd").value = document.getElementById("hdnPriPhone").value.trim();
			document.all("lstHldrSecPhoneInd").value = document.getElementById("hdnAltPhone").value.trim();
			priPhone = document.getElementById("lstHldrPriPhoneInd").value.trim();
			altPhone = document.getElementById("lstHldrSecPhoneInd").value.trim();
	
			if(priPhone =="" && altPhone =="")
			{
				alert("To Select SMS Flag, Select one of the primary or alternate Phone.");
				document.all("chkSMSFlag").checked = false;
			}
			
			
		}
	}//End.
}
		</script>
</HEAD>
	<body class="body" leftMargin="0" topMargin="0" onload="body_onload();lstAccntType_onchange()">
		<DIV id="errorDialog" style="BORDER-RIGHT: #ffffcc 1px solid; BORDER-TOP: #ffffcc 1px solid; Z-INDEX: 102; FILTER: CheckerBoard; LEFT: 28px; VISIBILITY: hidden; BORDER-LEFT: #ffffcc 1px solid; BORDER-BOTTOM: #ffffcc 1px solid; POSITION: absolute; TOP: 5px; BACKGROUND-COLOR: #ffffcc"
			runat="server">
			<TABLE id="TblerrorHeader">
				<TR>
					<TH>
						<FONT color="#0000f">Validation summary </FONT>
					</TH>
					<TH>
						<A id="DisplayErrDialog" onclick="return cmd_DisplayErrDialog_onclick()" name="DisplayErrDialog">
							<span style="CURSOR: hand"><U>V</U></span> </A>
					</TH>
				</TR>
				<TR>
					<TH>
						<TABLE id="Tblerror" style="DISPLAY: none" runat="server">
						</TABLE>
					</TH>
				</TR>
			</TABLE>
		</DIV>
		<DIV style="Z-INDEX: 1; LEFT: 35px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 10px">
			<FORM id="Form1" name="CLI_SimpleAcct" method="post" runat="server">
				<table>
					<TR class="pageTitle">
						<td width="300"></td>
						<td align="center"><span id="lblTitle">Corporate Account</span></td>
					</TR>
				</table>
				<TABLE class="clsTabSelected" id="idTabs" style="DISPLAY: inline; COLOR: #ffffff" cellSpacing="0"
					cellPadding="0" width="95%" border="0">
					<TR class="pageTitle" align="center">
					</TR>
					<TR vAlign="middle">
						<TD class="clsTab" id="tabs" onclick="fnTabClick('0');setFocusOnControl(hdnBranch)">General&nbsp; 
							<!--<A class="clsTabLink" onclick="this.blur(); return fnTabClick('0');" href="javscript:void();"><FONT face="Verdana">&nbsp;</FONT></A>--><INPUT style="WIDTH: 0px; HEIGHT: 0px" accessKey="1" onclick="this.blur();fnTabClick('0');setFocusOnControl(cmdBranchSearch);"
								type="button">
						</TD>
						<TD class="clsTab" id="tabs" onclick="fnTabClick('1');setFocusOnControl(txtSecHldrTitle)">&nbsp;Holder 
							Details <FONT face="Verdana"></FONT><INPUT style="WIDTH: 0px; HEIGHT: 0px" accessKey="2" onclick="this.blur();fnTabClick('1');setFocusOnControl(txtSecHldrTitle)"
								type="button">
						</TD>
						<TD class="clsTab" id="tabs" onclick="fnTabClick('2')">&nbsp;Addresses<A class="clsTabLink" onclick="this.blur(); fnTabClick('2');" href="javscript:void();"><FONT face="Verdana">&nbsp;</FONT></A>
							<FONT face="Verdana"></FONT><INPUT style="WIDTH: 0px; HEIGHT: 0px" accessKey="3" onclick="this.blur(); return fnTabClick('2')"
								type="button">
						</TD>
						<TD class="clsTab" id="tabs" onclick="fnTabClick('3');setFocusOnControl(cmdBankSearch)"
							style="WIDTH: 103px">Financial&nbsp; <FONT face="Verdana"></FONT><INPUT style="WIDTH: 0px; HEIGHT: 0px" accessKey="4" onclick="this.blur();fnTabClick('3');setFocusOnControl(cmdBankSearch)"
								type="button">
						</TD>
						<TD class="clsTab" id="tabs" onclick="fnTabClick('4');setFocusOnControl(optPOAGPA)">&nbsp;&nbsp;<FONT face="Verdana"><NOBR>&nbsp;Signatories</NOBR></FONT>
							<INPUT style="WIDTH: 0px; HEIGHT: 0px" accessKey="5" onclick="this.blur();fnTabClick('4');setFocusOnControl(optPOAGPA)"
								type="button">
						</TD>
						<TD class="clsTab" id="tabs" onclick="fnTabClick('5');">&nbsp;&nbsp;<FONT face="Verdana"><NOBR>&nbsp;Signature</NOBR></FONT>
							<INPUT style="WIDTH: 0px; HEIGHT: 0px" accessKey="6" onclick="this.blur(); return fnTabClick('5')"
								type="button">
						</TD>
						<TD class="clsTab" id="tabs" onclick="fnTabClick('6');setFocusOnControl(cmdBillScheme)"
							width="25%"><FONT face="Verdana">Other&nbsp;Details</FONT>&nbsp;<A class="clsTabLink" onclick="this.blur();fnTabClick('5');" href="javscript:void();"><FONT face="Verdana">&nbsp;</FONT></A>
							<INPUT style="WIDTH: 0px; HEIGHT: 0px" accessKey="7" onclick="this.blur(); fnTabClick('6');setFocusOnControl(cmdBillScheme)"
								type="button">
						</TD>
						<TD class="clsTab" width="0%">&nbsp;
						</TD>
					</TR>
					<TR>
						<TD class="clsTab" width="15%"></TD>
						<TD class="clsTab" width="25%"><INPUT id="hdnCommand" style="WIDTH: 56px; HEIGHT: 16px" type="hidden" size="4" name="hdnCommand"
								runat="server"></TD>
						<TD class="clsTab" width="15%"><INPUT id="hdnSelectedItem" style="WIDTH: 40px; HEIGHT: 19px" type="hidden" size="1" name="hdnSelectedItem"
								runat="server"></TD>
						<TD class="clsTab" width="105" style="WIDTH: 103px"><INPUT id="hdnPreviousTimeStamp" style="WIDTH: 36px; HEIGHT: 19px" type="hidden" size="1"
								name="hdnPreviousTimeStamp" runat="server"></TD>
						<TD class="clsTab" width="15%"></TD>
						<TD class="clsTab" width="20%"></TD>
						<TD class="clsTab"></TD>
					</TR>
				</TABLE>
				<TABLE id="tabContent" style="WIDTH: 684px; HEIGHT: 381px" tabIndex="2" width="684" border="0">
					<TR>
						<TD width="15%"></TD>
						<TD width="35%" colSpan="2"><INPUT id="chkGetChargeBankDetails" tabIndex="1" type="checkbox" CHECKED name="chkGetChargeBankDetails"
								runat="server">&nbsp;Get Charge Bank details</TD>
						<TD width="140" style="WIDTH: 140px"></TD>
						<TD style="WIDTH: 130px" width="130"><INPUT class="inputButton" id="cmdCopyDetails" style="WIDTH: 90px; HEIGHT: 20px" onclick="cmdCopyDetails_onclick()"
								tabIndex="0" type="button" value="Copy Details" name="cmdCopyDetails" runat="server">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</TD>
						<TD style="WIDTH: 341px" width="341"></TD>
					</TR>
					<TR>
						<TD width="15%">Branch</TD>
						<TD width="373" colSpan="3" style="WIDTH: 373px"><INPUT class="inputText" id="hdnBranch" style="WIDTH: 48px; HEIGHT: 20px" tabIndex="1"
								type="text" maxLength="6" size="2" value="000000" name="hdnDPMBranch" runat="server">&nbsp;<INPUT class="inputtext" id="txtBranch" style="WIDTH: 158px; HEIGHT: 20px" tabIndex="-1"
								readOnly type="text" size="21" name="txtBranch" runat="server">&nbsp;<FONT color="red">
								<INPUT class="InputButton" id="cmdBranchSearch" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdBranchSearch_onclick()"
									tabIndex="1" type="button" value="..." name="cmdBranchSearch" runat="server">&nbsp;<FONT color="red">**
								</FONT></FONT>
						</TD>
						<TD style="WIDTH: 130px" width="130">Appl No</TD>
						<TD style="WIDTH: 341px" width="341"><INPUT class="InputText" id="txtApplicationNumber" title="-1" style="WIDTH: 99px; HEIGHT: 20px"
								tabIndex="2" type="text" size="11" name="txtApplicationNumber" runat="server"></TD>
					</TR>
					<TR>
						<TD>Title &amp; Name</TD>
						<TD colSpan="3" style="WIDTH: 373px"><INPUT class="InputText" id="txtHldrTitle" style="WIDTH: 41px; HEIGHT: 20px" tabIndex="1"
								type="text" maxLength="10" size="1" name="txtHldrTitle" runat="server">&nbsp;
							<INPUT class="InputText" id="txtHldrName" onblur="NameTxtOnChange(this);" style="WIDTH: 262px; HEIGHT: 20px"
								tabIndex="1" type="text" maxLength="99" size="38" name="txtHldrName" runat="server">&nbsp;<FONT color="red">**</FONT></TD>
						<TD style="WIDTH: 130px">Acct Type</TD>
						<TD style="WIDTH: 341px"><SELECT id="lstAccntType" title="-1" style="WIDTH: 168px" tabIndex="2" onchange="lstAccntType_onchange()"
								name="lstAccntType" runat="server"></SELECT></TD>
					</TR>
					<TR>
						<TD>Middle Name</TD>
						<TD colSpan="3" style="WIDTH: 373px"><INPUT class="InputText" id="txtHldrMiddleName" onblur="NameTxtOnChange(this);" style="WIDTH: 262px; HEIGHT: 20px"
								tabIndex="1" type="text" maxLength="20" size="38" name="txtMiddleName" runat="server">&nbsp;</TD>
						<TD style="WIDTH: 130px">Acct Sub Type</TD>
						<TD style="WIDTH: 341px"><SELECT id="lstAcctSubType" title="-1" style="WIDTH: 280px" tabIndex="2" name="lstAcctSubType"
								runat="server"></SELECT></TD>
					</TR>
					<TR>
						<TD>Search/Last&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; Name &amp; Suffix</TD>
						<TD colSpan="3" style="WIDTH: 373px"><INPUT class="InputText" id="txtHldrLastName" onblur="NameTxtOnChange(this);" style="WIDTH: 234px; HEIGHT: 20px"
								tabIndex="1" type="text" maxLength="20" size="33" name="txtLastName" runat="server"><FONT color="red">*</FONT>
							<INPUT class="InputText" id="txtHldrSuffx" style="WIDTH: 69px; HEIGHT: 20px" tabIndex="1"
								type="text" maxLength="10" size="6" name="Text6" runat="server"></TD>
						<TD style="WIDTH: 130px">Product</TD>
						<TD style="WIDTH: 341px"><SELECT id="lstProduct" title="-1" style="WIDTH: 282px" tabIndex="2" name="Select3" runat="server"></SELECT></TD>
					</TR>
					<TR>
						<TD style="HEIGHT: 29px">Father/Hus Name</TD>
						<TD colSpan="3" style="WIDTH: 373px; HEIGHT: 29px"><INPUT class="InputText" id="txtHldrFthrHsbName" onblur="NameTxtOnChange(this);" style="WIDTH: 262px; HEIGHT: 20px"
								tabIndex="1" type="text" maxLength="50" size="38" name="txtFthrHsbName" runat="server"></TD>
						<TD style="WIDTH: 130px; HEIGHT: 29px">
							Occupation</TD>
						<TD style="WIDTH: 341px; HEIGHT: 29px"><SELECT id="lstHldrOccupation" title="-1" style="WIDTH: 168px" tabIndex="2" name="lstOccupation"
								runat="server">
								<OPTION value="" selected></OPTION>
							</SELECT>&nbsp;
							<asp:label id="lblOccupation" runat="server" ForeColor="Red" EnableViewState="False" Visible="False">*</asp:label></TD>
					</TR>
					<TR>
						<TD></TD>
						<TD style="WIDTH: 373px" colSpan="3"><STRONG>Correspondence&nbsp; Address</STRONG></TD>
						<TD style="WIDTH: 130px">Nature Of Business&nbsp;</TD>
						<TD style="WIDTH: 341px"><INPUT class="InputText" id="txtNatureOfBusiness" style="WIDTH: 224px; HEIGHT: 20px" tabIndex="2"
								type="text" maxLength="100" size="32" name="txtNatureOfBusiness" runat="server">&nbsp;<BUTTON class="InputButton" id="cmdBusinessNatureHelp" style="WIDTH: 20px; HEIGHT: 20px"
								onclick="cmdBusinessNatureHelp_Onclick();" name="cmd" type="button" runat="server" value="...">...</BUTTON></TD>
					</TR>
					<TR>
						<TD>Bldg</TD>
						<TD colSpan="3" style="WIDTH: 373px"><INPUT class="InputText" id="txtHldrAddress1" style="WIDTH: 262px; HEIGHT: 20px" tabIndex="1"
								type="text" maxLength="30" size="38" name="txtAddress1" runat="server">&nbsp;<FONT color="red">*</FONT></TD>
						<TD style="WIDTH: 130px">Ann Income</TD>
						<TD style="WIDTH: 341px"><SELECT id="lstHldrAnnualIncome" title="-1" style="WIDTH: 168px" tabIndex="2" name="lstAnnualIncome"
								runat="server"></SELECT></TD>
					</TR>
					<TR>
						<TD style="HEIGHT: 23px">Street</TD>
						<TD style="WIDTH: 373px; HEIGHT: 23px" colSpan="3"><INPUT class="InputText" id="txtHldrAddress2" style="WIDTH: 262px; HEIGHT: 20px" tabIndex="1"
								type="text" maxLength="30" size="38" name="txtAddress2" runat="server"></TD>
						<TD style="WIDTH: 130px; HEIGHT: 23px">Nationality</TD>
						<TD style="WIDTH: 341px; HEIGHT: 23px"><SELECT id="lstHldrNationality" title="-1" style="WIDTH: 168px" tabIndex="2" name="lstNationality"
								runat="server"></SELECT></TD>
					</TR>
					<TR>
						<TD>Area/Locality</TD>
						<TD colSpan="3" style="WIDTH: 373px"><INPUT class="InputText" id="txtHldrAddress3" style="WIDTH: 262px; HEIGHT: 20px" tabIndex="1"
								type="text" maxLength="30" size="38" name="txtAddress3" runat="server"></TD>
						<TD style="WIDTH: 130px">Geograph</TD>
						<TD style="WIDTH: 341px"><SELECT id="lstGeograph" title="-1" style="WIDTH: 168px" tabIndex="2" name="lstGeograph"
								runat="server"></SELECT></TD>
					</TR>
					<TR>
						<TD>City</TD>
						<TD style="WIDTH: 120px"><INPUT class="InputText" id="txtHldrCity" style="WIDTH: 99px; HEIGHT: 20px" tabIndex="1"
								type="text" maxLength="25" size="11" name="txtCity" runat="server">&nbsp;<FONT color="red">*</FONT></TD>
						<TD>Pin Code&nbsp;</TD>
						<TD style="WIDTH: 140px"><INPUT class="InputText" id="txtHldrPIN" style="WIDTH: 99px; HEIGHT: 20px" tabIndex="1"
								type="text" maxLength="6" size="11" name="txtPIN" runat="server">&nbsp;<FONT color="red">*</FONT>&nbsp;</TD>
						<TD style="WIDTH: 130px">Inception date(DOI)</TD>
						<TD style="WIDTH: 341px"><INPUT class="InputText" id="txtHldrDOB" style="WIDTH: 85px; HEIGHT: 20px" tabIndex="2"
								type="text" maxLength="10" size="8" value="dd/mm/yyyy" name="txtDOB" runat="server"></TD>
					</TR>
					<TR>
						<TD>State</TD>
						<TD style="WIDTH: 120px"><INPUT class="InputText" id="txtHldrState" style="WIDTH: 99px; HEIGHT: 20px" tabIndex="1"
								type="text" maxLength="25" size="11" name="txtState" runat="server">&nbsp;<FONT color="red">*</FONT></TD>
						<TD>Country</TD>
						<TD style="WIDTH: 140px"><INPUT class="InputText" id="txtHldrCountry" style="WIDTH: 99px; HEIGHT: 20px" tabIndex="1"
								type="text" maxLength="25" size="11" name="txtCountry" runat="server">&nbsp;<FONT color="red">*</FONT></TD>
						<TD style="WIDTH: 130px">Group</TD>
						<TD style="WIDTH: 341px"><INPUT class="inputtext" id="hdnGroup" style="WIDTH: 35px; HEIGHT: 20px" tabIndex="2" type="text"
								maxLength="4" size="1" name="hdnGroup" runat="server">&nbsp;<INPUT class="inputtext" id="txtGroup" style="WIDTH: 80px; HEIGHT: 20px" tabIndex="2" type="text"
								maxLength="9" size="8" name="txtGroup" runat="server">&nbsp; <INPUT class="InputButton" id="cmdSearchGroup" title="-1" style="WIDTH: 20px; HEIGHT: 20px"
								onclick="cmdSearchGroup_onclick()" tabIndex="2" type="button" value="..." name="cmdSearchGroup" runat="server"></TD>
					</TR>
					<TR>
						<TD>Pri Ph Ind &amp; No</TD>
						<TD style="WIDTH: 120px"><SELECT id="lstHldrPriPhoneInd" style="WIDTH: 53px" onchange="priPhoneOnChange();" tabIndex="1"
								name="lstPriPhoneInd" runat="server"></SELECT>
							<INPUT class="InputText" id="txtHldrPriPhone" style="WIDTH: 99px; HEIGHT: 20px" tabIndex="1"
								type="text" maxLength="24" size="11" name="txtPriPhone" runat="server"></TD>
						<TD>Fax</TD>
						<TD style="WIDTH: 140px"><INPUT class="InputText" id="txtHldrFAX" style="WIDTH: 99px; HEIGHT: 20px" tabIndex="1"
								type="text" maxLength="24" size="11" name="txtFAX" runat="server">
						</TD>
						<TD style="WIDTH: 130px"></TD>
						<TD style="WIDTH: 341px"></TD>
					</TR>
					<TR>
						<TD>Alt Ph Ind &amp; No</TD>
						<TD style="WIDTH: 120px"><SELECT id="lstHldrSecPhoneInd" style="WIDTH: 53px" onchange="priPhoneOnChange();" tabIndex="1"
								name="lstSecPhoneInd" runat="server"></SELECT>
							<INPUT class="InputText" id="txtHldrSecPhone" style="WIDTH: 99px; HEIGHT: 20px" tabIndex="1"
								type="text" maxLength="24" size="11" name="txtSecPhone" runat="server"></TD>
						<TD>Email</TD>
						<TD style="WIDTH: 140px"><INPUT class="InputText" id="txtHldrEmail" style="WIDTH: 99px; HEIGHT: 20px" tabIndex="1"
								type="text" maxLength="50" size="11" name="Text18" runat="server"></TD>
						<TD style="WIDTH: 130px"></TD>
						<TD style="WIDTH: 341px">&nbsp;&nbsp;</TD>
					</TR>
					<tr>
						<td>SMS Flag</td>
						<td style="WIDTH: 120px"><INPUT id="chkSMSFlag" tabIndex="1" onclick="chkSmsFlag();" type="checkbox" name="chkGetChargeBankDetails"
								runat="server"><INPUT id="hdnPriPhone" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="hdnPriPhone"><INPUT id="hdnAltPhone" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="Hidden1"></td>
					</tr>
					<TR id="pnlCDASInfo" runat="server">
						<TD>A/C Open Date</TD>
						<TD style="WIDTH: 120px"><INPUT class="InputText" id="txtAcOpenDate" style="WIDTH: 85px; HEIGHT: 20px" tabIndex="13"
								type="text" maxLength="10" size="8" value="dd/mm/yyyy" name="txtAcOpenDate" runat="server"></TD>
						<TD>Status</TD>
						<TD style="WIDTH: 140px"><INPUT class="InputText" id="txtStatus" style="WIDTH: 100px; HEIGHT: 20px" readOnly type="text"
								size="11" name="txtStatus" runat="server"></TD>
						<TD style="WIDTH: 130px">A/C Close Date</TD>
						<TD style="WIDTH: 341px"><INPUT class="InputText" id="txtAcCloseDate" style="WIDTH: 85px; HEIGHT: 20px" tabIndex="13"
								type="text" maxLength="10" size="8" value="dd/mm/yyyy" name="txtAcCloseDate" runat="server"></TD>
					</TR>
					<TR>
						<TD colSpan="3">&nbsp;</TD>
						<TD style="WIDTH: 140px"></TD>
						<TD style="WIDTH: 130px"></TD>
						<TD style="WIDTH: 341px"></TD>
					</TR>
				</TABLE> <!-- Holder Details tab -->
				<TABLE id="tabContent" tabIndex="-1" cellSpacing="0" cellPadding="0" width="100%" border="0">
					<TR>
						<TD width="10%">&nbsp; <INPUT id="chkMfund" style="DISPLAY: none" type="checkbox" runat="server">&nbsp;
							<INPUT id="chkTrust" style="DISPLAY: none" type="checkbox" runat="server">&nbsp;
							<INPUT id="chkBank" style="DISPLAY: none" type="checkbox" runat="server"></TD>
						<TD width="20%">&nbsp; <INPUT id="chkForeigner" style="DISPLAY: none" type="checkbox" name="chkForeigner" runat="server"></TD>
						<TD width="15%">&nbsp;</TD>
						<TD width="10%"></TD>
						<TD width="15%">&nbsp;</TD>
						<TD width="30%"></TD>
					</TR>
					<TR>
						<TD><STRONG></STRONG></TD>
						<TD colSpan="2"><STRONG>Second Holder</STRONG>&nbsp;</TD>
						<TD></TD>
						<TD><STRONG>Third&nbsp;Holder</STRONG>&nbsp;</TD>
						<TD></TD>
					</TR>
					<TR>
						<TD>Title &amp; Name</TD>
						<TD colSpan="3"><INPUT class="InputText" id="txtSecHldrTitle" style="WIDTH: 41px; HEIGHT: 20px" tabIndex="3"
								type="text" maxLength="10" size="1" name="txtSecHldrTitle" runat="server" readOnly>&nbsp;
							<INPUT class="InputText" id="txtSecHldrName" onblur="NameTxtOnChange(this);" style="WIDTH: 262px; HEIGHT: 20px"
								tabIndex="3" type="text" maxLength="100" size="38" name="txtSecHldrName" runat="server"
								readOnly>&nbsp;</TD>
						<TD colSpan="2"><INPUT class="InputText" id="txtTrdHldrTitle" style="WIDTH: 41px; HEIGHT: 20px" tabIndex="4"
								type="text" maxLength="10" size="1" name="txtTrdHldrTitle" runat="server" readOnly>&nbsp;
							<INPUT class="InputText" id="txtTrdHldrName" onblur="NameTxtOnChange(this);" style="WIDTH: 262px; HEIGHT: 20px"
								tabIndex="4" type="text" maxLength="100" size="38" name="Text36" runat="server" readOnly>&nbsp;</TD>
					</TR>
					<TR>
						<TD>Middle Name</TD>
						<TD colSpan="3"><INPUT class="InputText" id="txtSecHldrMidName" onblur="NameTxtOnChange(this);" style="WIDTH: 262px; HEIGHT: 20px"
								tabIndex="3" type="text" maxLength="20" size="38" name="txtSecHldrMidName" runat="server" readOnly>&nbsp;</TD>
						<TD colSpan="2"><INPUT class="InputText" id="txtTrdHldrMidName" onblur="NameTxtOnChange(this);" style="WIDTH: 262px; HEIGHT: 20px"
								tabIndex="4" type="text" maxLength="20" size="38" name="Text37" runat="server" readOnly></TD>
					</TR>
					<TR>
						<TD>Last Name &amp; Suffix</TD>
						<TD colSpan="3"><INPUT class="InputText" id="txtSecHldrLstName" onblur="NameTxtOnChange(this);" style="WIDTH: 234px; HEIGHT: 20px"
								tabIndex="3" type="text" maxLength="20" size="33" name="txtSecHldrLstName" runat="server" readOnly>
							<INPUT class="InputText" id="txtSecHldrSuffx" style="WIDTH: 69px; HEIGHT: 20px" tabIndex="3"
								type="text" maxLength="10" size="6" name="txtSecHldrSuffx" runat="server" readOnly></TD>
						<TD colSpan="2"><INPUT class="InputText" id="txtTrdHldrLstName" onblur="NameTxtOnChange(this);" style="WIDTH: 234px; HEIGHT: 20px"
								tabIndex="4" type="text" maxLength="20" size="33" name="Text38" runat="server" readOnly>&nbsp;
							<INPUT class="InputText" id="txtTrdHldrSuffx" style="WIDTH: 69px; HEIGHT: 20px" tabIndex="4"
								type="text" maxLength="10" size="6" name="txtTrdHldrSuffx" runat="server" readOnly></TD>
					</TR>
					<TR>
						<TD>Father/Hus Name</TD>
						<TD colSpan="3"><INPUT class="InputText" id="txtSecHldrFHName" onblur="NameTxtOnChange(this);" style="WIDTH: 262px; HEIGHT: 20px"
								tabIndex="3" type="text" maxLength="50" size="38" name="Text29" runat="server" readOnly></TD>
						<TD colSpan="2"><INPUT class="InputText" id="txtTrdHldrFHName" onblur="NameTxtOnChange(this);" style="WIDTH: 262px; HEIGHT: 20px"
								tabIndex="4" type="text" maxLength="50" size="38" name="Text39" runat="server" readOnly></TD>
					</TR>
					<TR>
						<TD>PAN/GIR</TD>
						<TD colSpan="3"><INPUT class="InputText" id="txtSecHldrPAN" style="WIDTH: 99px; HEIGHT: 20px" tabIndex="3"
								type="text" maxLength="10" size="11" name="txtSecHldrPAN" runat="server" readOnly></TD>
						<TD colSpan="2"><INPUT class="InputText" id="txtTrdHldrPAN" style="WIDTH: 99px; HEIGHT: 20px" tabIndex="4"
								type="text" maxLength="10" size="11" name="txtTrdHldrPAN" runat="server" readOnly></TD>
					</TR>
					<TR>
						<TD>Circle/Ward</TD>
						<TD colSpan="3"><INPUT class="InputText" id="txtSecHldrCW" style="WIDTH: 99px; HEIGHT: 20px" tabIndex="3"
								type="text" maxLength="15" size="11" name="txtSecHldrCW" runat="server" readOnly></TD>
						<TD colSpan="2"><INPUT class="InputText" id="txtTrdHldrCW" style="WIDTH: 99px; HEIGHT: 20px" tabIndex="4"
								type="text" maxLength="15" size="11" name="Text40" runat="server" readOnly></TD>
					</TR>
					<TR>
						<TD></TD>
						<TD></TD>
						<TD></TD>
						<TD></TD>
						<TD></TD>
						<TD></TD>
					</TR>
				</TABLE> <!-- Addresses -->
				<TABLE id="tabContent" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; BORDER-BOTTOM: 1px solid"
					cellSpacing="0" cellPadding="0" width="100%" border="0" runat="server">
					<TR>
						<TD class="clsTab" id="Correspondance" style="CURSOR: hand; HEIGHT: 12px" onclick="Tab_onclick(true,false,false,false)"
							align="center" width="30%" colSpan="2">Permanent Address<STRONG> </STRONG>
						</TD>
						<TD class="clsTab" id="Registered" style="CURSOR: hand; HEIGHT: 12px" onclick="Tab_onclick(false,true,false,false)"
							align="center" width="20%" colSpan="2">&nbsp;Registered Address</TD>
						<TD class="clsTab" id="LocalAddress" style="DISPLAY: none; CURSOR: hand" onclick="Tab_onclick(false,false,true,false)"
							align="center" width="20%" colSpan="2">Local Address</TD>
						<TD class="clsTab" id="ForeignAddress" style="CURSOR: hand; HEIGHT: 12px" onclick="Tab_onclick(false,false,false,true)"
							align="center" width="20%" colSpan="2">&nbsp;Foreign Address</TD>
					</TR>
					<TR>
						<TD align="center" width="594" colSpan="7">
							<TABLE id="pnlCrrAddress" cellSpacing="0" cellPadding="0" width="100%" border="0">
								<TR>
									<TD></TD>
									<TD style="WIDTH: 257px"><STRONG>Permanent&nbsp; Address</STRONG></TD>
									<TD style="WIDTH: 62px"><INPUT id="chkCorrAddress" onclick="chkCorrAddress_onclick()" type="checkbox" name="chkCorrAddress"></TD>
									<TD>Same as Address</TD>
								</TR>
								<TR>
									<TD>Contact Person</TD>
									<TD style="WIDTH: 257px"><INPUT class="InputText" id="txtCCntPerson" onblur="NameTxtOnChange(this);" style="WIDTH: 262px; HEIGHT: 20px"
											tabIndex="5" type="text" maxLength="100" size="38" name="Text60" runat="server"></TD>
									<TD style="WIDTH: 62px"></TD>
									<TD></TD>
								</TR>
								<TR>
									<TD>Bldg</TD>
									<TD style="WIDTH: 257px"><INPUT class="InputText" id="txtCAddress1" style="WIDTH: 262px; HEIGHT: 20px" tabIndex="5"
											type="text" maxLength="30" size="38" name="Text60" runat="server"><FONT color="red">*</FONT></TD>
									<TD style="WIDTH: 62px">Pri Phone
									</TD>
									<TD><SELECT id="lstCPhoneInd" title="8" style="WIDTH: 53px" name="lstCPhoneInd" runat="server"></SELECT><INPUT class="InputText" id="txtCPhone" style="WIDTH: 99px; HEIGHT: 20px" tabIndex="5"
											type="text" maxLength="24" size="11" name="Text51" runat="server"></TD>
								</TR>
								<TR>
									<TD>Street</TD>
									<TD style="WIDTH: 257px"><INPUT class="InputText" id="txtCStreet" title="7" style="WIDTH: 262px; HEIGHT: 20px" type="text"
											maxLength="30" size="38" name="txtCStreet" runat="server" tabIndex="5"><FONT color="red"></FONT></TD>
									<TD style="WIDTH: 62px">Alt Phone</TD>
									<TD><SELECT id="lstCSecPhoneInd" style="WIDTH: 53px" tabIndex="1" name="lstCSecPhoneInd" runat="server"></SELECT><INPUT class="InputText" id="txtCAltPhone" title="8" style="WIDTH: 99px; HEIGHT: 20px"
											type="text" maxLength="24" size="11" name="txtCAltPhone" runat="server" tabIndex="5"></TD>
								</TR>
								<TR>
									<TD>Area/Locality</TD>
									<TD style="WIDTH: 257px"><INPUT class="InputText" id="txtCAddress2" style="WIDTH: 262px; HEIGHT: 20px" tabIndex="5"
											type="text" maxLength="30" size="38" name="Text61" runat="server"><FONT color="red"></FONT></TD>
									<TD style="WIDTH: 62px">FAX</TD>
									<TD><INPUT class="InputText" id="txtCFAX" style="WIDTH: 99px; HEIGHT: 20px" tabIndex="5" type="text"
											maxLength="24" size="11" name="Text63" runat="server"></TD>
								</TR>
								<TR>
									<TD style="HEIGHT: 23px">City</TD>
									<TD style="WIDTH: 257px; HEIGHT: 23px"><INPUT class="InputText" id="txtCAddress3" style="WIDTH: 262px; HEIGHT: 20px" tabIndex="5"
											type="text" maxLength="25" size="38" name="Text62" runat="server"><FONT color="red">*</FONT></TD>
									<TD style="WIDTH: 62px; HEIGHT: 23px">E mail</TD>
									<TD style="HEIGHT: 23px"><INPUT class="InputText" id="txtCE_mail" style="WIDTH: 192px; HEIGHT: 20px" tabIndex="5"
											type="text" maxLength="50" size="26" name="Text74" runat="server"></TD>
								</TR>
								<TR>
									<TD style="HEIGHT: 22px">State</TD>
									<TD style="WIDTH: 257px; HEIGHT: 22px"><INPUT class="InputText" id="txtCAddress4" style="WIDTH: 112px; HEIGHT: 20px" tabIndex="5"
											type="text" maxLength="25" size="13" name="Text62" runat="server"><FONT color="red">*</FONT></TD>
									<TD style="WIDTH: 62px; HEIGHT: 22px">UserTxt1</TD>
									<TD style="HEIGHT: 22px"><INPUT class="InputText" id="txtCUserText1" title="8" style="WIDTH: 198px; HEIGHT: 20px"
											type="text" maxLength="50" size="27" name="txtCUserText1" runat="server" tabIndex="5"></TD>
								</TR>
								<TR>
									<TD style="HEIGHT: 22px">Country</TD>
									<TD style="WIDTH: 257px; HEIGHT: 22px"><INPUT class="InputText" id="txtCCountry" style="WIDTH: 96px; HEIGHT: 20px" tabIndex="5"
											type="text" maxLength="25" size="10" name="txtCCountry" runat="server"><FONT color="red">*</FONT></TD>
									<TD style="WIDTH: 62px; HEIGHT: 22px">UserTxt2</TD>
									<TD style="HEIGHT: 22px"><INPUT class="InputText" id="txtCUserText2" title="8" style="WIDTH: 198px; HEIGHT: 20px"
											type="text" maxLength="50" size="27" name="txtCUserText2" runat="server" tabIndex="5"></TD>
								</TR>
								<TR>
									<TD>Pin</TD>
									<TD style="WIDTH: 257px"><INPUT class="InputText" id="txtCPIN" style="WIDTH: 99px; HEIGHT: 20px" tabIndex="5" type="text"
											maxLength="6" size="11" name="Text71" runat="server"><FONT color="red">*</FONT></TD>
									<TD style="WIDTH: 62px">UserTxt3</TD>
									<TD><INPUT class="InputText" id="txtCUserText3" title="8" style="WIDTH: 192px; HEIGHT: 20px"
											type="text" maxLength="9" size="26" name="txtCUserText3" runat="server" tabIndex="5"></TD>
								</TR>
							</TABLE>
							<TABLE id="pnlRegAddress" cellSpacing="0" cellPadding="0" width="100%" border="0">
								<TR>
									<TD></TD>
									<TD><STRONG>Reg Address</STRONG></TD>
									<TD style="WIDTH: 14px"></TD>
									<TD style="WIDTH: 197px"></TD>
								</TR>
								<TR>
									<TD>Bldg</TD>
									<TD><INPUT class="InputText" id="txtRegAddress1" title="7" style="WIDTH: 262px; HEIGHT: 20px"
											type="text" maxLength="30" size="38" name="Text60" runat="server"></TD>
									<TD style="WIDTH: 14px">Pri Phone&nbsp;
									</TD>
									<TD style="WIDTH: 197px"><SELECT id="lstRegPriPhInd" title="8" style="WIDTH: 53px" name="lstSecPhoneInd" runat="server"></SELECT>
										<INPUT class="InputText" id="txtRegPriPhn" title="8" style="WIDTH: 99px; HEIGHT: 20px"
											type="text" maxLength="24" size="11" name="Text51" runat="server"></TD>
								</TR>
								<TR>
									<TD>Street</TD>
									<TD><INPUT class="InputText" id="txtRegAddress2" title="7" style="WIDTH: 262px; HEIGHT: 20px"
											type="text" maxLength="30" size="38" name="Text61" runat="server"></TD>
									<TD style="WIDTH: 31px">Alt Phone</TD>
									<TD style="WIDTH: 197px"><SELECT id="lstRegAltPhInd" title="8" style="WIDTH: 53px" name="lstSecPhoneInd" runat="server"></SELECT>
										<INPUT class="InputText" id="txtRegAltPhn" title="8" style="WIDTH: 99px; HEIGHT: 20px"
											type="text" maxLength="24" size="11" name="Text52" runat="server"></TD>
								</TR>
								<TR>
									<TD>Area/Locality</TD>
									<TD><INPUT class="InputText" id="txtRegAddress3" title="7" style="WIDTH: 262px; HEIGHT: 20px"
											type="text" maxLength="30" size="38" name="Text62" runat="server"></TD>
									<TD style="WIDTH: 31px">FAX</TD>
									<TD style="WIDTH: 197px"><INPUT class="InputText" id="txtRegFax" title="8" style="WIDTH: 99px; HEIGHT: 20px" type="text"
											maxLength="24" size="11" name="Text63" runat="server"></TD>
								</TR>
								<TR>
									<TD>City</TD>
									<TD><INPUT class="InputText" id="txtRegCity" title="7" style="WIDTH: 99px; HEIGHT: 20px" type="text"
											maxLength="25" size="11" name="Text69" runat="server"></TD>
									<TD style="WIDTH: 31px">UserTxt1</TD>
									<TD style="WIDTH: 197px"><INPUT class="InputText" id="txtRegUserText1" title="8" style="WIDTH: 198px; HEIGHT: 20px"
											type="text" maxLength="50" size="27" name="Text67" runat="server"></TD>
								</TR>
								<TR>
									<TD>State</TD>
									<TD><INPUT class="InputText" id="txtRegState" title="7" style="WIDTH: 99px; HEIGHT: 20px" type="text"
											maxLength="25" size="11" name="Text70" runat="server"></TD>
									<TD style="WIDTH: 31px">UserTxt2
									</TD>
									<TD style="WIDTH: 197px"><INPUT class="InputText" id="txtRegUserText2" title="8" style="WIDTH: 198px; HEIGHT: 20px"
											type="text" maxLength="50" size="27" name="Text73" runat="server"></TD>
								</TR>
								<TR>
									<TD>Country</TD>
									<TD><INPUT class="InputText" id="txtRegCountry" title="7" style="WIDTH: 99px; HEIGHT: 20px"
											type="text" maxLength="25" size="11" name="Text72" runat="server"></TD>
									<TD style="WIDTH: 31px">UserTxt3</TD>
									<TD style="WIDTH: 197px"><INPUT class="InputText" id="txtRegUserText3" title="8" style="WIDTH: 192px; HEIGHT: 20px"
											type="text" maxLength="9" size="26" name="Text74" runat="server"></TD>
								</TR>
								<TR>
									<TD>Pin</TD>
									<TD><INPUT class="InputText" id="txtRegPIN" title="7" style="WIDTH: 99px; HEIGHT: 20px" type="text"
											maxLength="6" size="11" name="Text71" runat="server"></TD>
									<TD style="WIDTH: 31px"></TD>
									<TD style="WIDTH: 197px"></TD>
								</TR>
							</TABLE>
						</TD>
					</TR>
					<TR>
						<TD align="center" colSpan="7">
							<TABLE id="pnlNRILocalAddess" cellSpacing="0" cellPadding="0" width="100%" border="0" runat="server">
								<TR>
									<TD></TD>
									<TD><STRONG>Local Address</STRONG></TD>
									<TD></TD>
									<TD></TD>
								</TR>
								<TR>
									<TD>Bldg</TD>
									<TD><INPUT class="InputText" id="txtNRILAddress1" style="WIDTH: 262px; HEIGHT: 20px" tabIndex="9"
											type="text" maxLength="30" size="38" name="Text60" runat="server"></TD>
									<TD>Pri Phone
									</TD>
									<TD><SELECT id="lstNRILPhnInd" style="WIDTH: 53px" tabIndex="10" name="lstSecPhoneInd" runat="server"></SELECT>&nbsp;<INPUT class="InputText" id="txtNRILPhone" style="WIDTH: 99px; HEIGHT: 20px" tabIndex="10"
											type="text" maxLength="24" size="11" name="Text51" runat="server"></TD>
								</TR>
								<TR>
									<TD>Street</TD>
									<TD><INPUT class="InputText" id="txtNRILAddress2" style="WIDTH: 262px; HEIGHT: 20px" tabIndex="9"
											type="text" maxLength="30" size="38" name="Text61" runat="server"></TD>
									<TD>Alt Phone</TD>
									<TD><SELECT id="lstNRILAltPhnInd" style="WIDTH: 53px" tabIndex="10" name="lstSecPhoneInd" runat="server"></SELECT>&nbsp;<INPUT class="InputText" id="txtNRILAltPhone" style="WIDTH: 99px; HEIGHT: 20px" tabIndex="10"
											type="text" maxLength="24" size="11" name="Text52" runat="server"></TD>
								</TR>
								<TR>
									<TD>Area/Locality</TD>
									<TD><INPUT class="InputText" id="txtNRILAddress3" style="WIDTH: 262px; HEIGHT: 20px" tabIndex="9"
											type="text" maxLength="30" size="38" name="Text62" runat="server"></TD>
									<TD>Fax</TD>
									<TD><INPUT class="InputText" id="txtNRILFax" style="WIDTH: 99px; HEIGHT: 20px" tabIndex="10"
											type="text" maxLength="24" size="11" name="Text63" runat="server"></TD>
								</TR>
								<TR>
									<TD>City</TD>
									<TD><INPUT class="InputText" id="txtNRILCity" style="WIDTH: 99px; HEIGHT: 20px" tabIndex="9"
											type="text" maxLength="25" size="11" name="Text69" runat="server">&nbsp;PIN <INPUT class="InputText" id="txtNRILPin" style="WIDTH: 99px; HEIGHT: 20px" tabIndex="9"
											type="text" maxLength="6" size="11" name="Text71" runat="server"></TD>
									<TD>Usr Txt 1</TD>
									<TD><INPUT class="InputText" id="txtNRILUsrTxt1" style="WIDTH: 198px; HEIGHT: 20px" tabIndex="10"
											type="text" maxLength="50" size="27" name="Text67" runat="server"></TD>
								</TR>
								<TR>
									<TD>State</TD>
									<TD><INPUT class="InputText" id="txtNRILState" style="WIDTH: 99px; HEIGHT: 20px" tabIndex="9"
											type="text" maxLength="25" size="11" name="Text70" runat="server"></TD>
									<TD>Usr&nbsp;Txt 2</TD>
									<TD><INPUT class="InputText" id="txtNRILUsrTxt2" style="WIDTH: 198px; HEIGHT: 20px" tabIndex="10"
											type="text" maxLength="50" size="27" name="Text73" runat="server"></TD>
								</TR>
								<TR>
									<TD>Country</TD>
									<TD><INPUT class="InputText" id="txtNRILCountry" style="WIDTH: 99px; HEIGHT: 20px" tabIndex="9"
											type="text" maxLength="25" size="11" name="Text72" runat="server"></TD>
									<TD>Usr&nbsp;Txt 3</TD>
									<TD><INPUT class="InputText" id="txtNRILUsrTxt3" style="WIDTH: 198px; HEIGHT: 20px" tabIndex="10"
											type="text" maxLength="9" size="27" name="Text73" runat="server"></TD>
								</TR>
							</TABLE>
						</TD>
					</TR>
					<TR>
						<TD align="center" colSpan="7">
							<TABLE id="pnlNRIFrgnAddress" cellSpacing="0" cellPadding="0" width="100%" border="0" runat="server">
								<TR>
									<TD></TD>
									<TD><STRONG>Foreign Address </STRONG>
									</TD>
									<TD></TD>
									<TD></TD>
								</TR>
								<TR>
									<TD>Bldg
									</TD>
									<TD><INPUT class="InputText" id="txtNRIFAddress1" title="11" style="WIDTH: 262px; HEIGHT: 20px"
											type="text" maxLength="35" size="38" name="Text60" runat="server"></TD>
									<TD>Pri Phone
									</TD>
									<TD><SELECT id="lstNRIFPhoneInd" title="12" style="WIDTH: 53px" name="lstSecPhoneInd" runat="server"></SELECT>
										<INPUT class="InputText" id="txtNRIFPhone" title="12" style="WIDTH: 99px; HEIGHT: 20px"
											type="text" maxLength="24" size="11" name="Text51" runat="server"></TD>
								</TR>
								<TR>
									<TD>Street</TD>
									<TD><INPUT class="InputText" id="txtNRIFAddress2" title="11" style="WIDTH: 262px; HEIGHT: 20px"
											type="text" maxLength="35" size="38" name="Text61" runat="server"></TD>
									<TD>Alt Phone</TD>
									<TD><SELECT id="lstNRIFAltPhoneInd" title="12" style="WIDTH: 53px" name="lstSecPhoneInd" runat="server"></SELECT>
										<INPUT class="InputText" id="txtNRIFAltPhone" title="12" style="WIDTH: 99px; HEIGHT: 20px"
											type="text" maxLength="24" size="11" name="Text52" runat="server"></TD>
								</TR>
								<TR>
									<TD>Area/Locality</TD>
									<TD><INPUT class="InputText" id="txtNRIFAddress3" title="11" style="WIDTH: 262px; HEIGHT: 20px"
											type="text" maxLength="35" size="38" name="Text62" runat="server"></TD>
									<TD>Fax</TD>
									<TD><INPUT class="InputText" id="txtNRIFFax" title="12" style="WIDTH: 99px; HEIGHT: 20px" type="text"
											maxLength="24" size="11" name="Text63" runat="server"></TD>
								</TR>
								<TR>
									<TD>City</TD>
									<TD><INPUT class="InputText" id="txtNRIFCity" title="11" style="WIDTH: 99px; HEIGHT: 20px"
											type="text" maxLength="25" size="11" name="Text69" runat="server">&nbsp;PIN <INPUT class="InputText" id="txtNRIFPIN" title="11" style="WIDTH: 99px; HEIGHT: 20px" type="text"
											maxLength="6" size="11" name="Text71" runat="server"></TD>
									<TD>Usr Txt 1</TD>
									<TD><INPUT class="InputText" id="txtNRIFUserTxt1" title="12" style="WIDTH: 198px; HEIGHT: 20px"
											type="text" maxLength="50" size="27" name="Text67" runat="server"></TD>
								</TR>
								<TR>
									<TD>State</TD>
									<TD><INPUT class="InputText" id="txtNRIFState" title="11" style="WIDTH: 99px; HEIGHT: 20px"
											type="text" maxLength="25" size="11" name="Text70" runat="server"></TD>
									<TD>Usr Txt 2</TD>
									<TD><INPUT class="InputText" id="txtNRIFUserTxt2" title="12" style="WIDTH: 198px; HEIGHT: 20px"
											type="text" maxLength="50" size="27" name="Text73" runat="server"></TD>
								</TR>
								<TR>
									<TD>Country</TD>
									<TD><INPUT class="InputText" id="txtNRIFCountry" title="11" style="WIDTH: 99px; HEIGHT: 20px"
											type="text" maxLength="25" size="11" name="Text72" runat="server"></TD>
									<TD>Usr Txt 3</TD>
									<TD><INPUT class="InputText" id="txtNRIFUserTxt3" title="12" style="WIDTH: 198px; HEIGHT: 20px"
											type="text" maxLength="9" size="27" name="Text67" runat="server"></TD>
								</TR>
							</TABLE>
						</TD>
					</TR>
				</TABLE> <!-- Financial details -->
				<TABLE id="tabContent" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; BORDER-BOTTOM: 1px solid"
					cellSpacing="0" cellPadding="0" width="95%" border="0">
					<TR>
						<TD colSpan="2"><STRONG>Financial Details</STRONG></TD>
						<TD></TD>
						<TD></TD>
					</TR>
					<TR>
						<TD colSpan="2"><STRONG>Bank </STRONG>
						</TD>
						<TD></TD>
						<TD></TD>
					</TR>
					<TR>
						<TD>Bank
						</TD>
						<TD colSpan="1"><INPUT class="inputtext" id="txtBankName" style="WIDTH: 262px; HEIGHT: 20px" readOnly type="text"
								size="38" name="Text75" runat="server">&nbsp; <INPUT class="InputButton" id="cmdBankSearch" style="WIDTH: 20px; HEIGHT: 20px" onclick="CDSLBankSearch()"
								tabIndex="13" type="button" value="..." name="cmdBankSearch" runat="server"></TD>
						<td>Bank&nbsp;Code</td>
						<TD><INPUT class="InputText" id="txtBankCode" style="WIDTH: 99px; HEIGHT: 20px" tabIndex="13"
								readOnly type="text" maxLength="9" size="11" name="txtDivBankCode" runat="server"></TD>
					</TR>
					<TR>
						<TD>Acct No</TD>
						<TD><INPUT class="InputText" id="txtBankAcctNo" style="WIDTH: 145px; HEIGHT: 20px" tabIndex="13"
								type="text" maxLength="15" size="11" name="Text76" runat="server"></TD>
						<TD>Acct Type</TD>
						<TD><SELECT id="lstBankAcctType" style="WIDTH: 125px" tabIndex="13" name="lstBankAcctType" runat="server"></SELECT></TD>
					</TR>
					<TR>
						<TD></TD>
						<TD></TD>
						<TD>Currency</TD>
						<TD><SELECT id="lstBankCurrency" style="WIDTH: 125px" tabIndex="13" name="lstDivBankCurrency"
								runat="server"></SELECT></TD>
					</TR>
					<TR>
						<TD colSpan="3"><strong>Dividend Bank</strong> &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;ECS?&nbsp;
							<INPUT id="chkDivBankECS" onclick="chkDivBankECS_onClick()" tabIndex="14" type="checkbox"
								CHECKED name="Checkbox2" runat="server">&nbsp;<INPUT id="chkCopyFinBnkDetails" onclick="chkCopyFinBnkDetails_onclick()" tabIndex="14"
								type="checkbox" name="chkCopyFinBnkDetails" runat="server">&nbsp;Same&nbsp;as 
							Financial details Bank &nbsp;
						</TD>
						<TD></TD>
					</TR>
					<TR>
						<TD>Div Bank</TD>
						<TD><INPUT class="inputtext" id="txtDivBankName" style="WIDTH: 262px; HEIGHT: 20px" type="text"
								size="38" name="Text75" runat="server">&nbsp; <INPUT class="InputButton" id="cmdDivBankSearch" style="WIDTH: 20px; HEIGHT: 20px" onclick="CDSLBankSearch()"
								tabIndex="14" type="button" value="..." name="cmdDivBankSearch" runat="server"></TD>
						<td>Bank&nbsp;Code</td>
						<TD><INPUT class="InputText" id="txtDivBankCode" style="WIDTH: 99px; HEIGHT: 20px" type="text"
								maxLength="9" size="11" name="txtDivBankCode" runat="server"></TD>
					</TR>
					<TR>
						<TD>Acct No</TD>
						<TD><INPUT class="InputText" id="txtDivBankAccntNo" style="WIDTH: 145px; HEIGHT: 20px" tabIndex="14"
								type="text" maxLength="15" size="11" name="Text76" runat="server"></TD>
						<TD>Acct type</TD>
						<TD><SELECT id="lstDivBankAcctType" style="WIDTH: 125px" tabIndex="14" name="Select13" runat="server"></SELECT></TD>
					</TR>
					<TR>
						<TD style="HEIGHT: 21px"></TD>
						<TD style="HEIGHT: 21px"></TD>
						<TD style="HEIGHT: 21px">Currency</TD>
						<TD style="HEIGHT: 21px"><SELECT id="lstDivBankCurrency" style="WIDTH: 125px" tabIndex="14" name="lstDivBankCurrency"
								runat="server"></SELECT>&nbsp;</TD>
					</TR>
					<TR>
						<TD><STRONG>Misc</STRONG></TD>
						<TD></TD>
						<TD></TD>
						<TD></TD>
					</TR>
					<TR>
						<TD>1st Holder PAN</TD>
						<TD><INPUT class="InputText" id="txtHldrPAN" style="WIDTH: 99px; HEIGHT: 20px" tabIndex="15"
								type="text" maxLength="25" size="11" name="Text77" runat="server">&nbsp;<FONT color="red">*</FONT></TD>
						<TD>Tax deduct status</TD>
						<TD><SELECT id="lstHldrTaxDedStat" style="WIDTH: 125px" tabIndex="15" name="Select11" runat="server"></SELECT></TD>
					</TR>
					<TR>
						<TD>IT Circle/Ward</TD>
						<TD><INPUT class="InputText" id="txtHldrITCrclPAN" style="WIDTH: 99px; HEIGHT: 20px" tabIndex="15"
								type="text" maxLength="15" size="11" name="Text78" runat="server"></TD>
						<TD></TD>
						<TD></TD>
					</TR>
					<TR>
						<TD><STRONG>For NRI</STRONG></TD>
						<TD></TD>
						<TD></TD>
						<TD></TD>
					</TR>
					<TR>
						<TD>RBI Ref No</TD>
						<TD><INPUT class="InputText" id="txtHldrRBIRefNo" style="WIDTH: 99px; HEIGHT: 20px" tabIndex="17"
								type="text" maxLength="30" size="11" name="Text79" runat="server">&nbsp;
							<asp:label id="lblRbiRefNo" runat="server" ForeColor="Red" EnableViewState="False">*</asp:label></TD>
						<TD>RBI Appr Date</TD>
						<TD><INPUT class="InputText" id="txtHldrRBIAppDate" style="WIDTH: 85px; HEIGHT: 20px" tabIndex="17"
								type="text" maxLength="10" size="8" value="dd/mm/yyyy" name="Text80" runat="server">&nbsp;
							<asp:label id="lblRbiApprDate" runat="server" ForeColor="Red" EnableViewState="False">*</asp:label></TD>
					</TR>
					<TR>
						<TD>SEBI Reg. Number</TD>
						<TD><INPUT class="InputText" id="txtHldrSEBIRegNo" style="WIDTH: 99px; HEIGHT: 20px" tabIndex="17"
								type="text" maxLength="24" size="11" name="txtHldrSEBIRegNo" runat="server"></TD>
						<TD></TD>
						<TD></TD>
					</TR>
				</TABLE>
				<TABLE id="tabContent" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; BORDER-BOTTOM: 1px solid"
					cellSpacing="0" cellPadding="0" width="95%" border="0">
					<TR>
						<TD colSpan="2"><STRONG>&nbsp;POA Details</STRONG></TD>
						<TD></TD>
						<TD></TD>
					</TR>
					<TR>
						<TD colSpan="2"><STRONG><INPUT id="optPOAGPA" tabIndex="17" type="radio" value="Radio2" name="optGPABPA" runat="server"></STRONG>Genral 
							POA <INPUT id="optPOABPA" tabIndex="17" type="radio" CHECKED value="Radio1" name="optGPABPA"
								runat="server">Bank POA&nbsp;</TD>
						<TD colSpan="2"><INPUT id="chkPOAOperateAcct" tabIndex="17" type="checkbox" name="Checkbox1" runat="server">&nbsp;POA 
							to operate Account&nbsp;&nbsp;&nbsp;&nbsp;</TD>
					</TR>
					<TR>
						<TD>Effective From</TD>
						<TD><INPUT class="InputText" id="txtPOAFromDate" style="WIDTH: 85px; HEIGHT: 20px" tabIndex="17"
								type="text" maxLength="10" size="8" value="dd/mm/yyyy" name="txtPOAFromDate" runat="server">&nbsp;to
							<INPUT class="InputText" id="txtPOAToDate" style="WIDTH: 85px; HEIGHT: 20px" tabIndex="17"
								type="text" maxLength="10" size="8" value="dd/mm/yyyy" name="txtPOAToDate" runat="server">
						</TD>
						<TD>Setup&nbsp; Date</TD>
						<TD><INPUT class="InputText" id="txtPOASetUpdate" style="WIDTH: 85px; HEIGHT: 20px" tabIndex="18"
								type="text" maxLength="10" size="8" value="dd/mm/yyyy" name="txtPOAFromDate" runat="server"></TD>
					</TR>
					<TR>
						<TD>
							<P>Title &amp; Name&nbsp;</P>
						</TD>
						<TD><INPUT class="InputText" id="txtPOATitle" style="WIDTH: 41px; HEIGHT: 20px" tabIndex="17"
								type="text" maxLength="10" size="1" name="Text56" runat="server">&nbsp; <INPUT class="InputText" id="txtPOAFirstName" onblur="NameTxtOnChange(this);" style="WIDTH: 262px; HEIGHT: 20px"
								tabIndex="17" type="text" maxLength="99" size="38" name="Text55" runat="server"></TD>
						<TD>Pri Phone</TD>
						<TD><SELECT id="lstPOAPriPhInd" style="WIDTH: 53px" tabIndex="18" name="lstSecPhoneInd" runat="server"></SELECT>&nbsp;
							<INPUT class="InputText" id="txtPOAPriPh" style="WIDTH: 99px; HEIGHT: 20px" tabIndex="18"
								type="text" maxLength="24" size="11" name="Text51" runat="server"></TD>
						<TD></TD>
					</TR>
					<TR>
						<TD>Middle Name</TD>
						<TD><INPUT class="InputText" id="txtPOAMiddleName" onblur="NameTxtOnChange(this);" style="WIDTH: 262px; HEIGHT: 20px"
								tabIndex="17" type="text" maxLength="20" size="38" name="Text54" runat="server"></TD>
						<TD>Alt Phone</TD>
						<TD><SELECT id="lstPOAAltPhInd" style="WIDTH: 53px" tabIndex="18" name="lstSecPhoneInd" runat="server"></SELECT>&nbsp;
							<INPUT class="InputText" id="txtPOAAltPh" style="WIDTH: 99px; HEIGHT: 20px" tabIndex="18"
								type="text" maxLength="24" size="11" name="Text51" runat="server"></TD>
						<TD></TD>
					</TR>
					<TR>
						<TD>Last Name &amp; Suffix</TD>
						<TD><INPUT class="InputText" id="txtPOALastName" onblur="NameTxtOnChange(this);" style="WIDTH: 262px; HEIGHT: 20px"
								tabIndex="17" type="text" maxLength="20" size="38" name="Text57" runat="server">&nbsp;
							<INPUT class="InputText" id="txtPOASuffix" style="WIDTH: 52px; HEIGHT: 20px" tabIndex="17"
								type="text" maxLength="10" size="3" name="Text58" runat="server"></TD>
						<TD>Fax</TD>
						<TD><INPUT class="InputText" id="txtPOAFAX" style="WIDTH: 99px; HEIGHT: 20px" tabIndex="18"
								type="text" maxLength="24" size="11" name="Text63" runat="server"></TD>
					</TR>
					<TR>
						<TD>Father Husband Name</TD>
						<TD><INPUT class="InputText" id="txtPOAFHName" onblur="NameTxtOnChange(this);" style="WIDTH: 262px; HEIGHT: 20px"
								tabIndex="17" type="text" maxLength="50" size="38" name="Text57" runat="server"></TD>
						<TD>Email</TD>
						<TD><INPUT class="InputText" id="txtPOAEmail" style="WIDTH: 99px; HEIGHT: 20px" tabIndex="18"
								type="text" maxLength="50" size="11" name="Text64" runat="server"></TD>
					</TR>
					<TR>
						<TD>Bldg</TD>
						<TD><INPUT class="InputText" id="txtPOAAddesss1" style="WIDTH: 262px; HEIGHT: 20px" tabIndex="17"
								type="text" maxLength="30" size="38" name="Text60" runat="server"></TD>
						<TD>PAN/GIR</TD>
						<TD><INPUT class="InputText" id="txtPOAPANGIR" style="WIDTH: 99px; HEIGHT: 20px" tabIndex="18"
								type="text" maxLength="10" size="11" name="Text66" runat="server"></TD>
					</TR>
					<TR>
						<TD>Street</TD>
						<TD><INPUT class="InputText" id="txtPOAAddesss2" style="WIDTH: 262px; HEIGHT: 20px" tabIndex="17"
								type="text" maxLength="30" size="38" name="Text60" runat="server"></TD>
						<TD>IT Circle/Ward</TD>
						<TD><INPUT class="InputText" id="txtPOAITCrWard" style="WIDTH: 99px; HEIGHT: 20px" tabIndex="18"
								type="text" maxLength="15" size="11" name="Text66" runat="server"></TD>
					</TR>
					<TR>
						<TD>Area/Locality</TD>
						<TD><INPUT class="InputText" id="txtPOAAddesss3" style="WIDTH: 262px; HEIGHT: 20px" tabIndex="17"
								type="text" maxLength="30" size="38" name="Text60" runat="server"></TD>
						<TD></TD>
						<TD></TD>
					</TR>
					<TR>
						<TD>City</TD>
						<TD><INPUT class="InputText" id="txtPOACity" style="WIDTH: 99px; HEIGHT: 20px" tabIndex="17"
								type="text" maxLength="25" size="11" name="Text69" runat="server">&nbsp;PIN <INPUT class="InputText" id="txtPOAPIN" style="WIDTH: 99px; HEIGHT: 20px" tabIndex="17"
								type="text" maxLength="6" size="11" name="Text69" runat="server"></TD>
						<TD>Usr Text 1</TD>
						<TD><INPUT class="InputText" id="txtPOAUsrTxt1" style="WIDTH: 198px; HEIGHT: 20px" tabIndex="18"
								type="text" maxLength="50" size="27" name="Text67" runat="server"></TD>
					</TR>
					<TR>
						<TD>State</TD>
						<TD><INPUT class="InputText" id="txtPOAState" style="WIDTH: 99px; HEIGHT: 20px" tabIndex="17"
								type="text" maxLength="25" size="11" name="Text69" runat="server"></TD>
						<TD>Usr Text 2</TD>
						<TD><INPUT class="InputText" id="txtPOAUsrTxt2" style="WIDTH: 198px; HEIGHT: 20px" tabIndex="18"
								type="text" maxLength="50" size="27" name="Text67" runat="server"></TD>
					</TR>
					<TR>
						<TD>Country</TD>
						<TD><INPUT class="InputText" id="txtPOACountry" style="WIDTH: 99px; HEIGHT: 20px" tabIndex="17"
								type="text" maxLength="25" size="11" name="Text69" runat="server"></TD>
						<TD>Usr Text 3</TD>
						<TD><INPUT class="InputText" id="txtPOAUsrTxt3" style="WIDTH: 198px; HEIGHT: 20px" tabIndex="18"
								type="text" maxLength="9" size="27" name="Text67" runat="server"></TD>
					</TR>
					<TR>
						<TD>Remark</TD>
						<TD colSpan="3"><INPUT class="InputText" id="txtPOARemark" style="WIDTH: 490px; HEIGHT: 20px" tabIndex="19"
								type="text" maxLength="50" size="76" name="Text57" runat="server"></TD>
					</TR>
				</TABLE>
				<TABLE id="tabContent" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; BORDER-BOTTOM: 1px solid"
					cellSpacing="0" cellPadding="0" width="95%" border="0">
					<TR>
						<TD><STRONG>Signature </STRONG>
						</TD>
						<TD></TD>
						<TD></TD>
					</TR>
					<TR>
						<TD><STRONG>Client Signature</STRONG></TD>
						<TD><STRONG>POA&nbsp;Signature</STRONG></TD>
						<TD></TD>
					</TR>
					<TR>
						<TD><IMG id="imgClientSign" height="200" alt="Scan Signature " width="200" border="1" runat="server"></TD>
						<TD><IMG id="imgPoaSign" height="200" alt="Scan Signature " width="200" border="1" runat="server"></TD>
						<TD></TD>
					</TR>
					<TR>
						<TD style="WIDTH: 252px" width="252"><INPUT class="inputbutton" id="btnScanClientImage" onclick="Signature_onclick('CLIENT');"
								type="button" value="Scan" name="btnScanClientImage"> <INPUT class="inputbutton" id="btnAttachClientImage" onclick="SignatureFile_onclick('CLIENT');"
								type="button" value="Attach" name="btnAttachClientImage">
						</TD>
						<TD vAlign="top"><INPUT class="inputbutton" id="btnScanPOAImage" onclick="Signature_onclick('POA');" type="button"
								value="Scan" name="btnScanPOAImage"> <INPUT class="inputbutton" id="btnAttachPOAImage" onclick="SignatureFile_onclick('POA');"
								type="button" value="Attach" name="btnAttachPOAImage">
						</TD>
					</TR>
				</TABLE>
				<TABLE id="tabContent" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; BORDER-BOTTOM: 1px solid"
					cellSpacing="0" cellPadding="0" width="95%" border="0">
					<TR vAlign="top">
						<TD>Bill Scheme</TD>
						<TD><INPUT class="inputtext" id="txtBillScheme" style="WIDTH: 35px; HEIGHT: 20px" type="text"
								maxLength="2" size="1" name="Text81" runat="server">&nbsp; <INPUT class="inputtext" id="txtBillSchemeName" style="WIDTH: 160px; HEIGHT: 20px" readOnly type="text" maxLength="2" size="21" name="Text81" runat="server">&nbsp; <INPUT class="InputButton" id="cmdBillScheme" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdBillScheme_onclick();"
								tabIndex="20" type="button" value="..." name="cmdBillScheme" runat="server"></TD>
						<TD>Stmt Frequency
						</TD>
						<TD><SELECT id="lstStmtFreq" style="WIDTH: 125px" tabIndex="20" name="lstStnmtFrq" runat="server"></SELECT></TD>
					</TR>
					<TR>
						<TD colSpan="2"><STRONG>Charges Bank Details</STRONG></TD>
						<TD><INPUT id="hdnRelation" style="DISPLAY: none" type="hidden" size="1" name="hdnRelation"
								runat="server"></TD>
						<TD><INPUT class="InputText" id="txtRelationId" style="DISPLAY: none; HEIGHT: 20px" tabIndex="-1"
								readOnly type="text" size="11" name="Text82" runat="server">&nbsp; <INPUT class="InputButton" id="cmdRelSearch" style="DISPLAY: none" tabIndex="-1" type="button"
								value="..." name="cmdRelSearch" runat="server"></TD>
					</TR>
					<TR>
						<TD>Bank Acct No</TD>
						<TD><INPUT class="InputText" id="txtChrBankAccntNo" title="21" style="WIDTH: 99px; HEIGHT: 20px"
								type="text" maxLength="20" size="11" name="Text83" runat="server"></TD>
						<TD>Account Type</TD>
						<TD><SELECT id="lstChrBankAccntType" title="21" style="WIDTH: 123px" name="Select15" runat="server"></SELECT></TD>
					</TR>
					<TR>
						<TD>Bank Name <INPUT id="hdnChrBank" style="WIDTH: 19px; HEIGHT: 19px" type="hidden" size="1" name="Hidden1"
								runat="server"></TD>
						<TD><INPUT class="inputtext" id="txtChrBankName" style="WIDTH: 200px; HEIGHT: 20px" readOnly type="text" size="38" name="Text84" runat="server">&nbsp; <INPUT class="InputButton" id="cmdChrgsBnkSearch" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdChrgsBnkSearch_onclick()"
								tabIndex="21" type="button" value="..." name="cmdChrgsBnkSearch" runat="server">
						</TD>
						<TD>Branch name</TD>
						<TD><INPUT class="inputText" id="txtCBnkBranchName" style="WIDTH: 123px; HEIGHT: 20px" readOnly type="text" name="txtCBnkBranchName" runat="server"></TD>
					</TR>
					<TR>
						<TD>Bank Code</TD>
						<TD><INPUT class="inputtext" id="txtChrBankCode" style="WIDTH: 99px; HEIGHT: 20px" type="text"
								size="11" name="Text85" runat="server"></TD>
						<TD>MICR No</TD>
						<TD><INPUT class="inputtext" id="txtChrBankMICR" style="WIDTH: 99px; HEIGHT: 20px" type="text"
								maxLength="9" size="11" name="Text86" runat="server"></TD>
					</TR>
					<TR>
						<TD><STRONG><INPUT class="InputButton" id="cmdPaymentDetails" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdShowPayment_Click(this.value)"
									type="button" value="+">&nbsp;Payment&nbsp;Details</STRONG></TD>
						<TD></TD>
						<TD></TD>
						<TD></TD>
					</TR>
					<TR id="paydet" name="paydet">
						<TD>Membership fees (Rs)</TD>
						<TD><INPUT class="InputText" id="txtFees" title="0" style="WIDTH: 99px; HEIGHT: 20px" tabIndex="22"
								type="text" maxLength="9" size="11" name="Text87" runat="server"></TD>
						<TD>Deposit Amount (Rs)</TD>
						<TD><INPUT class="InputText" id="txtDepositAmt" style="WIDTH: 99px; HEIGHT: 20px" tabIndex="23"
								type="text" maxLength="9" size="11" name="Text92" runat="server"></TD>
					</TR>
					<TR id="paydet" name="paydet">
						<TD>Receipt No</TD>
						<TD><INPUT class="InputText" id="txtRcptNo" style="WIDTH: 99px; HEIGHT: 20px" tabIndex="22"
								type="text" maxLength="10" size="11" name="Text88" runat="server"></TD>
						<TD>Deposit Receipt No</TD>
						<TD><INPUT class="InputText" id="txtDepositRcpt" title="0" style="WIDTH: 99px; HEIGHT: 20px"
								tabIndex="23" type="text" maxLength="15" size="11" name="Text93" runat="server"></TD>
					</TR>
					<TR id="paydet" name="paydet">
						<TD>Payment Mode</TD>
						<TD><INPUT id="optBoth" title="22" onclick="optBoth_onclick()" type="radio" CHECKED value="Radio2"
								name="optPaymentMode" runat="server">&nbsp;Both <INPUT id="optCash" title="22" onclick="optCash_onclick()" type="radio" value="Radio1"
								name="optPaymentMode" runat="server">&nbsp;Cash <INPUT id="optCheque" title="22" onclick="optCheque_onclick()" type="radio" value="Radio3"
								name="optPaymentMode" runat="server">&nbsp;Cheque</TD>
						<TD>Cash Amount</TD>
						<TD><INPUT class="InputText" id="txtCash" title="0" style="WIDTH: 99px; HEIGHT: 20px" tabIndex="23"
								type="text" maxLength="9" size="11" name="Text90" runat="server"></TD>
					</TR>
					<TR id="paydet" name="paydet">
						<TD>Cheque Amount</TD>
						<TD><INPUT class="InputText" id="txtChequeAmt" title="0" style="WIDTH: 99px; HEIGHT: 20px"
								tabIndex="22" type="text" maxLength="9" size="11" name="txtChequeAmt" runat="server"></TD>
						<TD>Cheque No</TD>
						<TD><INPUT class="InputText" id="txtChequeNo" title="0" style="WIDTH: 99px; HEIGHT: 20px" tabIndex="23"
								type="text" maxLength="15" size="11" name="Text89" runat="server"></TD>
					</TR>
					<TR id="paydet" name="paydet">
						<TD>Bank Name <INPUT id="hdnPaymentBank" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="hdnPaymentBank"
								runat="server"></TD>
						<TD colSpan="2"><INPUT class="InputText" id="txtPaymentBankName" title="0" style="WIDTH: 262px; HEIGHT: 20px"
								tabIndex="22" type="text" size="38" name="Text91" runat="server">&nbsp;</TD>
						<TD>&nbsp;</TD>
					</TR>
					<TR>
						<TD colSpan="2"><STRONG><INPUT id="chkWaiver" tabIndex="23" type="checkbox" CHECKED name="chkWaiver" runat="server">&nbsp;</STRONG>Standing 
							Instruction for credit</TD>
						<TD></TD>
						<TD><INPUT id="chkFaxIndemnity" tabIndex="23" type="checkbox" name="chkFaxIndemnity" runat="server">&nbsp;Fax 
							Indemnity</TD>
					</TR>
					<TR>
						<TD colSpan="2"><STRONG>Documents Received</STRONG></TD>
						<TD></TD>
						<TD></TD>
					</TR>
					<TR>
						<TD colSpan="4"><asp:checkboxlist id=ChklstDocumentRecieved tabIndex=24 runat="server" DESIGNTIMEDRAGDROP="1083" RepeatDirection="Horizontal" RepeatColumns="4" DataSource="<%# oDVRequiredDocuments %>" DataValueField="DOC_CODE" DataTextField="DOC_DESCRIPTION" Height="37px" Width="653px" BorderWidth="1px" BorderStyle="Solid" BorderColor="#000040"></asp:checkboxlist></TD>
					</TR>
					<TR>
					</TR>
				</TABLE>
				<P>
					<TABLE class="clsTab" id="Table1" cellSpacing="1" cellPadding="1" width="100%" border="0">
						<TR>
							<TD align="left"><asp:button id="cmdUserAccount" accessKey="B" tabIndex="200" runat="server" Height="20px" Width="80px"
									CssClass="inputButton" Text=" Back"></asp:button><asp:label id="lblStatus" runat="server" Width="136px" ForeColor="WhiteSmoke" Font-Size="XX-Small"
									EnableViewState="False"></asp:label><asp:label id="lblMsg" runat="server" Width="152px" ForeColor="White"></asp:label><asp:label id="lblClient" runat="server" Width="112px" ForeColor="White" Font-Size="XX-Small"
									EnableViewState="False" Font-Bold="True"></asp:label><INPUT id="chkRegisterOnly" type="checkbox" CHECKED name="chkRegisterOnly" runat="server">&nbsp;RegisterOnly
							</TD>
							<td align="right"><INPUT id="hdnDefaultValuesXml" style="WIDTH: 18px; HEIGHT: 22px" type="hidden" size="1"
									name="hdnDefaultValues" runat="server"> <INPUT class="inputbutton" id="cmdClr" style="DISPLAY: none; WIDTH: 80px; HEIGHT: 20px"
									accessKey="c" onclick="clearDefaultValues(document.all);" type="button" value="Clear" name="cmdClr" runat="server">&nbsp;
								<INPUT class="inputbutton" id="cmdSaveDefaultValues" style="WIDTH: 80px; HEIGHT: 20px"
									accessKey="s" onclick="getDefaultValues(document.all);" type="button" value="Set" name="cmdSaveDefaultValues"
									runat="server"><INPUT class="inputButton" id="cmdSaveCopy" style="WIDTH: 80px; HEIGHT: 20px" accessKey="S"
									onclick="return validate();" tabIndex="201" type="submit" value="Save" name="cmdSaveCopy" runat="server">
								<asp:button id="cmdAddNew" accessKey="N" tabIndex="200" runat="server" Height="20px" Width="90px"
									CssClass="inputButton" Text="New "></asp:button></td>
						</TR>
						<TR>
							<TD><input id="chkWarnings" type="checkbox" name="chkWarnings" runat="server"><asp:label id="lblWarnigs" runat="server" Width="88px" ForeColor="White" Font-Size="XX-Small"
									EnableViewState="False" Font-Bold="True">Warnings</asp:label>
							</TD>
						</TR>
					</TABLE>
				</P>
			</FORM>
		</DIV>
		<INPUT id="hdnHelpFileName" style="WIDTH: 105px; HEIGHT: 19px" type="hidden" size="12"
			value="../CDSL/Help/1033/help_AccountEntry.htm" name="hdnHelpFileName"> n
	</body>
</HTML>
