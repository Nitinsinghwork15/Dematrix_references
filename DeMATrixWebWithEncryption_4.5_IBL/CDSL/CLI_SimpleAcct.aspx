<%@ Page language="c#" Codebehind="CLI_SimpleAcct.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.CLI_SimpleAcct" %>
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
		<SCRIPT language="Javascript" src="../core/scripts/DefaultValues.js"> </SCRIPT>
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/CLI_SimpleAcct.js"></SCRIPT>
		<SCRIPT> 
		
		var FI ="22"; 
		var FII = "23"; 
		var NRI = "24";
		var Foreigner = "27";
		var Mfund="28";		
		var Trust="29";
		var Bank="30";
		var OtherDepositoryAccnt = "32";		
		
		
		var accntType = "";   
		var accntSubType = ""; 
		var product=""
		var occupationCode = "";
		var TdsCode = "";
		var XMLAccountTypes = "";
		var selectedCategoryTextBox; 
		var selectedCategoryHidden ;  
		var bServerError=false;
		
		var sAcctType = "";
		var sAcctSubType = "";
		
		var tempNGFrtName="";
		var tempNGMidName="";
		var tempNGLstName="";
		var tempNGAdd1="";
		var tempNGAdd2="";
		var tempNGAdd3="";
		var tempNGCity="";
		var tempNGState="";
		var tempNGPIN="";
		var tempNGCountry="";
		var tempNGPhnInd="";
		var tempNGPhone="";
		var tempNGFax="";
		var tempNomineeRelation="";
		var tempNomineeIsMinor="";
		var tempNomineeDOB="";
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
	function chkMinor_onclick(isMinorFlag)	
	{	
		
		if(isMinorFlag==true)
		{
			document.all("pnlMinorNomineeGuardianDetails").style.display="inline";
		
		}
		else
		{
			document.all("pnlMinorNomineeGuardianDetails").style.display="none";
		
			}
		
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
	function chkCopyFinBnkDetails_onclick()
	{
		if (document.all("chkCopyFinBnkDetails").checked)
		{
		    document.all("cmdBankSearch").focus(); 
		     
			document.all("txtDivBankName").value = document.all("txtBankName").value;				
			document.all("txtDivBankCode").value = document.all("txtBankCode").value;
			document.all("txtDivBankAccntNo").value = document.all("txtBankAcctNo").value;  
			document.all("lstDivBankAcctType").value = document.all("lstBankAcctType").value;  
			document.all("lstDivBankCurrency").value = document.all("lstBankCurrency").value;  
			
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
		oArg.Command=""; // ??
		//alert(111);
		//var retVal = window.showModalDialog("SignatureFileUpload.aspx",oArg);
		var retVal = window.showModalDialog("frameSignFileUpload.htm",oArg);
		//window.open("SignatureUploadtoIIS.aspx?AcctId="+oArg.AcctId+"&Command="+oArg.Command+"&SigType="+oArg.SigType); // Test
		//alert();
		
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

function cmdAddNew_onClick()
	{
		var bConfirm;
		var sMessage;
		sMessage = "Do you want to clear the form for new entry.\n Changes will be lost?";
		bConfirm = confirm(sMessage);
		return bConfirm;		
	}
function chkDivBankECS_onClick()
{
		var bChecked = document.all("chkDivBankECS").checked;
		
		if(document.all("txtDivBankName").value=="")
		{
			document.all("txtDivBankName").value = ""
			document.all("txtDivBankCode").value = ""
			document.all("txtDivBankAccntNo").value = ""
			document.all("lstDivBankAcctType").value = -1 ;
			document.all("lstDivBankCurrency").value = -1 ;				
		}
		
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
			document.getElementById("txtHldrDOB").value = 
				node.getElementsByTagName("DOB").item(0).text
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
			
			if(isDate(node.getElementsByTagName("RBI_APP_DATE").item(0).text,"dd-MM-yyyy"))
	        {			 
			document.getElementById("txtHldrRBIAppDate").value =
				 node.getElementsByTagName("RBI_APP_DATE").item(0).text ; 
			}
			else
			{
			 document.getElementById("txtHldrRBIAppDate").value = "dd/mm/yyyy";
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
				
			if (node.getElementsByTagName("MINOR").item(0).text== "True")						
				document.getElementById("chkNomineeIsMinor").checked = "true" ;					
			else 		
				document.getElementById("chkNomineeIsMinor").checked = "false" ;				
		
		if (node.getElementsByTagName("RELATIONSHIP").item(0).text!="")
			document.getElementById("lstNomineeRelation").value 
			= node.getElementsByTagName("RELATIONSHIP").item(0).text ;		 
	}				
		
		
		// NOMINEE  DETAILS  		
		node = ResponseXMLDOM.selectSingleNode("RESPONSE/NOMINEE");				
		if(node!= null)
		{			
			document.getElementById("optGuardian").checked = false ;
			document.getElementById("optNominee").checked = true ;
			document.getElementById("pnlGuardian").style.display="none"; 
			document.getElementById("pnlNominee").style.display="inline"; 					
			if(isDate(node.getElementsByTagName("DOB").item(0).text,"dd-MM-yyyy"))
			{
			 document.getElementById("txtNomineeDOB").value = node.getElementsByTagName("DOB").item(0).text			
			}			
			else
			{
			 document.getElementById("txtNomineeDOB").value = "dd/mm/yyyy" ;
			}
			document.getElementById("lstNGPhnInd").value = node.getElementsByTagName("PHONE_IND").item(0).text;
			document.getElementById("txtNGAdd1").value = node.getElementsByTagName("ADDRESS1").item(0).text;
			document.getElementById("txtNGAdd2").value = node.getElementsByTagName("ADDRESS2").item(0).text;
			document.getElementById("txtNGAdd3").value = node.getElementsByTagName("ADDRESS3").item(0).text;
			document.getElementById("txtNGCity").value = node.getElementsByTagName("CITY").item(0).text;
			document.getElementById("txtNGCountry").value = node.getElementsByTagName("COUNTRY").item(0).text;
			document.getElementById("txtNGFax").value = node.getElementsByTagName("FAX").item(0).text;
			document.getElementById("txtNGFrtName").value = node.getElementsByTagName("FIRST_NAME").item(0).text;
			document.getElementById("txtNGLstName").value = node.getElementsByTagName("LAST_NAME").item(0).text;
			document.getElementById("txtNGMidName").value = node.getElementsByTagName("MIDDLE_NAME").item(0).text;
			document.getElementById("txtNGPhone").value = node.getElementsByTagName("PHONE").item(0).text;
			document.getElementById("txtNGPIN").value = node.getElementsByTagName("PIN").item(0).text;
			document.getElementById("txtNGState").value = node.getElementsByTagName("STATE").item(0).text;
		    if (node.getElementsByTagName("MINOR").item(0).text== "True")						
				document.getElementById("chkNomineeIsMinor").checked = true ;					
			else 		
				document.getElementById("chkNomineeIsMinor").checked = false ;						
						
			if (node.getElementsByTagName("RELATIONSHIP").item(0).text!="")
			{		
			document.getElementById("lstNomineeRelation").value 
				= node.getElementsByTagName("RELATIONSHIP").item(0).text ;		 
			}
			
			// CODE TO EXECUTE NOMINEE DETAILS
		document.all("pnlGuardian").style.display="none";
		document.all("pnlNominee").style.display="inline";		
		document.all("pnlNGDetails").style.display="inline";
		document.all("optNGNone").checked = false;
			
		}				
		
		
		// GUARDIAN DETAILS 
		node = ResponseXMLDOM.selectSingleNode("RESPONSE/GUARDIAN");				
		if(node!= null)
		{	
		document.all("optNominee").checked ="true";
		optNomineeGuardian_onclick();
		//optNominee_onclick();				
		
			document.getElementById("txtNGFrtName").value 
				= node.getElementsByTagName("NAME").item(0).text
				
			document.getElementById("txtNGAdd1").value 
				= node.getElementsByTagName("ADDRESS1").item(0).text
				
			document.getElementById("txtNGAdd2").value 
				= node.getElementsByTagName("ADDRESS2").item(0).text		
				
			document.getElementById("txtNGAdd3").value 
				= node.getElementsByTagName("ADDRESS3").item(0).text
				
			//document.getElementById("txtNGAdd4").value 
			//	= node.getElementsByTagName("ADDRESS4").item(0).text
				
			document.getElementById("txtNGPIN").value 			
				= node.getElementsByTagName("PIN").item(0).text;				
				
			document.getElementById("txtNomineeDOB").value 
				= node.getElementsByTagName("DOB").item(0).text;							
			
			try
			 {
			if (node.getElementsByTagName("IS_MINOR").item(0).text== "True")						
				document.getElementById("chkNomineeIsMinor").checked = "true" ;					
			else 		
			document.getElementById("chkNomineeIsMinor").checked = "false" ;			
			}
			catch(e){}
			
		  if (node.getElementsByTagName("RELATION").item(0).text!="")
		    document.getElementById("lstNomineeRelation").value 
		    = node.getElementsByTagName("RELATION").item(0).text ;		 
		}				
		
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
		node = ResponseXMLDOM.selectSingleNode("RESPONSE/CADDRESS");				
		if(node!= null)
		{			
			document.getElementById("txtCAddress1").value = node.getElementsByTagName("ADDRESS1").item(0).text
			document.getElementById("txtCAddress2").value = node.getElementsByTagName("ADDRESS2").item(0).text
			document.getElementById("txtCAddress3").value = node.getElementsByTagName("ADDRESS3").item(0).text
			document.getElementById("txtCAddress4").value = node.getElementsByTagName("ADDRESS4").item(0).text
			document.getElementById("txtCCntPerson").value = node.getElementsByTagName("CONTACT_PERSON").item(0).text
			document.getElementById("txtCeMail").value = node.getElementsByTagName("EMAIL").item(0).text
			document.getElementById("txtCFAX").value = node.getElementsByTagName("FAX").item(0).text
			document.getElementById("txtCPhone").value = node.getElementsByTagName("PHONE").item(0).text
			document.getElementById("txtCPIN").value = node.getElementsByTagName("PHONE_IND").item(0).text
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
		
function cmdNomineeChange_onclick()
	{
		document.all("chkNGAddress").disabled= false ; 	
		document.all("txtNGFrtName").disabled= false ; 	
		document.all("txtNGMidName").disabled= false ; 	
		document.all("txtNGLstName").disabled= false ; 	
		document.all("txtNGAdd1").disabled= false ; 	
		document.all("txtNGAdd2").disabled= false ; 	
		document.all("txtNGAdd3").disabled= false ; 	
		document.all("txtNGCity").disabled= false ; 	
		document.all("txtNGState").disabled= false ; 	
		document.all("txtNGPIN").disabled= false ; 	
		document.all("txtNGCountry").disabled= false ; 	
		document.all("lstNGPhnInd").disabled= false ; 	
		document.all("txtNGPhone").disabled= false ; 	
		document.all("txtNGFax").disabled= false ; 	
		document.all("lstNomineeRelation").disabled= false ; 	
		document.all("chkNomineeIsMinor").disabled= false ; 	
		document.all("txtNomineeDOB").disabled= false ; 	
		document.all("lstGrdAltPhnInd").disabled = false;
		document.all("txtGrdAltPhn").disabled = false;
		document.all("txtGrdITWard").disabled = false; 
		document.all("txtGrdPAN").disabled = false; 
		document.all("txtGrdUsrTxt1").disabled = false;  
		document.all("txtGrdUsrTxt2").disabled = false;  
		document.all("txtGrdUsrTxt3").disabled = false; 
		document.all("txtNGState").disabled = false;
		document.all("txtNGPhone").disabled = false;
		document.all("txtNGPhone").disabled = false;
		document.all("txtNGFax").disabled = false; 

		document.all("cmdNomineeDone").style.display ="inline" ;
		document.all("cmdNomineeCancel").style.display ="inline" ;
		document.all("cmdNomineeChange").style.display = "none"				
		
		tempNGFrtName= document.all("txtNGFrtName").value ;
		tempNGMidName= document.all("txtNGMidName").value ;
		tempNGLstName=document.all("txtNGLstName").value ;
		tempNGAdd1=document.all("txtNGAdd1").value ;
		tempNGAdd2=document.all("txtNGAdd2").value ;
		tempNGAdd3=document.all("txtNGAdd3").value ;
		tempNGCity=document.all("txtNGCity").value ;
		tempNGState=document.all("txtNGState").value ;
		tempNGPIN=document.all("txtNGPIN").value ;
		tempNGCountry=document.all("txtNGCountry").value ;
		tempNGPhnInd=document.all("lstNGPhnInd").value ;
		tempNGPhone=document.all("txtNGPhone").value ;
		tempNGFax=document.all("txtNGFax").value ;
		tempNomineeRelation=document.all("lstNomineeRelation").value ;
		tempNomineeIsMinor=document.all("chkNomineeIsMinor").checked ;
		tempNomineeDOB= document.all("txtNomineeDOB").value ;
	}		
function  cmdNomineeDone_onclick()
	{	
	
	var account = document.all("hdnSelectedItem").value ;
	var user = document.all("hdnSessionUser").value ; 
	var Name  = document.all("txtNGFrtName").value ; 	
	var secName =	document.all("txtNGMidName").value;	
	var lstName = document.all("txtNGLstName").value;		
	var Address1 = document.all("txtNGAdd1").value ; 
	var Address2 = document.all("txtNGAdd2").value ; 
	var Address3 = document.all("txtNGAdd3").value ; 	
	var PIN =document.all("txtNGPIN").value ; 		
	var city=document.all("txtNGCity").value ;
	var state=document.all("txtNGState").value 	;
	var country=document.all("txtNGCountry").value ;
	var phInd=	document.all("lstNGPhnInd").value ;
	var phone=	document.all("txtNGPhone").value ;
	var Fax = document.all("txtNGFax").value ;
	var Relation = document.all("lstNomineeRelation").value ;		
	var isMinor = document.all("chkNomineeIsMinor").checked ;		
	var date = document.all("txtNomineeDOB").value  ;			
	var objXmlDom = new ActiveXObject("Microsoft.XMLDOM");
	var objHTTP = new ActiveXObject("Microsoft.XMLHTTP");
	//NsdlInvAcct.aspx?op_id=CHANGE_NOMINEE
	var szRequest = "";	
	
	szRequest = "&ACCT_ID=" + account;
	szRequest += "&USER=" + user;
	szRequest += "&NAME=" + Name ;	
	szRequest += "&SECNAME="+ secName ;
	szRequest += "&LSTNAME=" + lstName ;	
	szRequest += "&ADDRESS1=" + Address1;
	szRequest += "&ADDRESS2=" + Address2;
	szRequest += "&ADDRESS3=" + Address3;		
	szRequest += "&PIN=" + PIN  	;
	szRequest += "&CITY=" +city;
	szRequest += "&STATE="+state;
	szRequest += "&COUNTRY=" +country;
	szRequest += "&PHONE_INDICATOR=" +phInd;
	szRequest += "&PHONE=" +phone;
	szRequest += "&FAX=" +Fax 	;
	szRequest += "&RELATION=" + Relation	;
	szRequest += "&DATE=" + date;
	szRequest += "&ISMINOR=" + isMinor		;
	var szURL = "CLI_SimpleAcct.aspx?OP_ID=CHANGE_NOMINEE" + szRequest
	var szHttpMethod = "POST";
	objHTTP.Open(szHttpMethod, szURL, false);
	objHTTP.SetRequestHeader("Content-Type", "application/x-www-form-urlencoded");
	objHTTP.Send(2);
	var szReply = objHTTP.ResponseText;	
	document.all("cmdNomineeDone").style.display ="none" ;
	document.all("cmdNomineeCancel").style.display ="none" ;
	document.all("cmdNomineeChange").style.display = "inline"			
	document.all("chkNGAddress").disabled= true ; 	
	document.all("txtNGFrtName").disabled= true ; 	
	document.all("txtNGMidName").disabled= true ; 		
	document.all("txtNGLstName").disabled= true ; 			
	document.all("txtNGAdd1").disabled= true ; 
	document.all("txtNGAdd2").disabled= true ; 
	document.all("txtNGAdd3").disabled= true ; 
	//document.all("txtNGAddress4").disabled= true ; 
	document.all("txtNGPIN").disabled= true ; 
	document.all("lstNomineeRelation").disabled= true ; 
	document.all("chkNomineeIsMinor").disabled= true ; 
	document.all("txtNomineeDOB").disabled= true ; 
	document.all("txtNGCity").disabled= true ; 
	document.all("txtNGState").disabled= true ; 
	document.all("txtNGCountry").disabled= true ; 
	document.all("lstNGPhnInd").disabled= true ; 
	document.all("txtNGPhone").disabled= true ; 
	document.all("txtNGFax").disabled= true ; 	
	}	
function  cmdNomineeCancel_onclick()
	{
	document.all("cmdNomineeDone").style.display ="none" ;
	document.all("cmdNomineeCancel").style.display ="none" ;
	document.all("cmdNomineeChange").style.display = "inline"	
	
	document.all("txtNGFrtName").disabled= true ; 	
	document.all("txtNGMidName").disabled= true ; 	
	document.all("txtNGLstName").disabled= true ; 	
	document.all("txtNGAdd1").disabled= true ; 	
	document.all("txtNGAdd2").disabled= true ; 	
	document.all("txtNGAdd3").disabled= true ; 	
	document.all("txtNGCity").disabled= true ; 	
	document.all("txtNGState").disabled= true ; 	
	document.all("txtNGPIN").disabled= true ; 	
	document.all("txtNGCountry").disabled= true ; 	
	document.all("lstNGPhnInd").disabled= true ; 	
	document.all("txtNGPhone").disabled= true ; 	
	document.all("txtNGFax").disabled= true ; 	
	document.all("lstNomineeRelation").disabled= true ; 	
	document.all("chkNomineeIsMinor").disabled= true ; 	
	document.all("txtNomineeDOB").disabled= true ; 	
	
	
	document.all("txtNGFrtName").value = tempNGFrtName;
	document.all("txtNGMidName").value = tempNGMidName;
	document.all("txtNGLstName").value =tempNGLstName;
	document.all("txtNGAdd1").value = tempNGAdd1;
	document.all("txtNGAdd2").value = tempNGAdd2;
	document.all("txtNGAdd3").value = tempNGAdd3;
	document.all("txtNGCity").value = tempNGCity;
	document.all("txtNGState").value =	tempNGState;
	document.all("txtNGPIN").value = tempNGPIN;
	document.all("txtNGCountry").value = tempNGCountry;
	document.all("lstNGPhnInd").value = tempNGPhnInd;
	document.all("txtNGPhone").value =tempNGPhone;
	document.all("txtNGFax").value = tempNGFax;
	document.all("lstNomineeRelation").value =tempNomineeRelation;
	//document.all("chkNomineeIsMinor
	//alert(tempNomineeIsMinor);
	document.all("chkNomineeIsMinor").checked =tempNomineeIsMinor;
	document.all("txtNomineeDOB").value = tempNomineeDOB;
	}	
	
function optNomineeGuardian_onclick()
{
if (event.srcElement.id=='optGuardian')
	{
		document.all("pnlGuardian").style.display="inline";
		document.all("pnlNominee").style.display="none";
		document.all("pnlNGDetails").style.display="inline";
		document.all("optNGNone").checked = false ;
		
		document.all("chkNomineeIsMinor").checked=false;
		chkMinor_onclick();
		document.all("lstNomineeRelation").value = "-1";  
		document.all("txtNomineeDOB").value = "dd/mm/yyyy";  

		document.all("txtMinorNomGrdName").value = "";
		document.all("txtMinorNomGrdAdd1").value = "";
		document.all("txtMinorNomGrdAdd2").value = "";
		document.all("txtMinorNomGrdAdd3").value = "";
		document.all("txtMinorNomGrdAdd4").value = "";
		document.all("txtMinorNomGrdPIN").value = "";
	}
else if (event.srcElement.id=='optNominee')
	{
		document.all("pnlGuardian").style.display="none";
		document.all("pnlNominee").style.display="inline";		
		document.all("pnlNGDetails").style.display="inline";
		document.all("optNGNone").checked = false;		
		
	}
else
	{	
	document.all("optNGNone").checked = true ;
	document.all("txtNGFrtName").value = "";
	document.all("txtNGMidName").value = "";
	document.all("txtNGLstName").value = "";
	document.all("txtNGAdd1").value = "";
	document.all("txtNGAdd2").value = "";
	document.all("txtNGAdd3").value = "";
	document.all("txtNGCity").value = "";
	document.all("txtNGPIN").value = "";
	document.all("txtNGState").value = "";
	document.all("txtNGCountry").value = "";
	document.all("txtNGPhone").value = "";
	document.all("txtNGFax").value = "";
	document.all("chkNomineeIsMinor").checked = false;
	document.all("txtNomineeDOB").value = "dd/mm/yyyy";

	document.all("pnlGuardian").style.display="none";
	document.all("pnlNominee").style.display="none";
	document.all("pnlNGDetails").style.display="none";	
	
	document.all("chkNomineeIsMinor").checked=false;
	chkMinor_onclick();
	document.all("lstNomineeRelation").value = "-1";  
	document.all("txtNomineeDOB").value = "dd/mm/yyyy"; 
	//document.all("txtHolderDOB").value = "dd/mm/yyyy";   
	
	document.all("txtMinorNomGrdName").value = "";
	document.all("txtMinorNomGrdAdd1").value = "";
	document.all("txtMinorNomGrdAdd2").value = "";
	document.all("txtMinorNomGrdAdd3").value = "";
	document.all("txtMinorNomGrdAdd4").value = "";
	document.all("txtMinorNomGrdPIN").value = "";
	
	} 	
}		
function Tab_onclick(nriLocalAddess,crrAddress,nriFrgnAddress )
{
	if (crrAddress)
	{		
		//clsTabSelected
		document.all("ForeignAddress").className= "clsTab"
		document.all("CorrespondanceAddress").className= "clsTabSelected"
		document.all("LocalAddress").className= "clsTab"
		
		//document.all("pnlCrrAddress").style.display="inline";
		
		document.all("pnlNRILocalAddess").style.display="none";
		document.all("pnlNRIFrgnAddress").style.display="none";					
		document.getElementById("ForeignAddress").bgcolor = "DarkGray";
		document.getElementById("LocalAddress").bgcolor = "DarkGray";
		document.getElementById("CorrespondanceAddress").bgcolor = "InfoBackground";		
	}
	if (nriLocalAddess)
	{
		document.all("ForeignAddress").className= "clsTab"
		document.all("CorrespondanceAddress").className= "clsTab"
		document.all("LocalAddress").className= "clsTabSelected"
		
		
		document.all("pnlCrrAddress").style.display="none";
		document.all("pnlNRILocalAddess").style.display="inline";
		document.all("pnlNRIFrgnAddress").style.display="none";			
		document.getElementById("ForeignAddress").bgcolor = "DarkGray";
		document.getElementById("LocalAddress").bgcolor = "InfoBackground";
		document.getElementById("CorrespondanceAddress").bgcolor = "DarkGray";
	}
	if (nriFrgnAddress)
	{
		document.all("ForeignAddress").className= "clsTabSelected"
		document.all("CorrespondanceAddress").className= "clsTab"
		document.all("LocalAddress").className= "clsTab"
				
		document.all("pnlCrrAddress").style.display="none";
		document.all("pnlNRILocalAddess").style.display="none";
		document.all("pnlNRIFrgnAddress").style.display="inline";			
		document.getElementById("ForeignAddress").bgcolor = "#ffffff";
		document.getElementById("LocalAddress").bgcolor = "DarkGray";
		document.getElementById("CorrespondanceAddress").bgColor = "DarkGray";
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
		document.all("txtCash").disabled = false;
		document.all("txtChequeAmt").disabled = true 
		document.all("txtChequeNo").disabled = true 
		document.all("txtPaymentBankName").disabled = true 	
		
		if (document.all("txtChequeAmt").value !="" )
		{		
			if (confirm("Remove all cheque details ?"))
				{
													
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
		}
		else
		{
				document.all("txtChequeAmt").disabled = true 
				document.all("txtChequeNo").disabled = true 
				document.all("txtPaymentBankName").disabled = true 									
				document.all("txtCash").disabled = false;
    	}

}
function optCheque_onclick()
{

 if(document.all("optCheque").checked )
	{		
		document.all("txtCash").disabled = true; 
		document.all("txtChequeAmt").disabled = false; 
		document.all("txtChequeNo").disabled = false;
		document.all("txtPaymentBankName").disabled = false;										
		
		if (document.all("txtCash").value !="" )
		{		
			if (confirm("Remove all cash details ?"))
				{
					document.all("txtCash").value ="";										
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
		}
	}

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
function CDSLBankSearch()
{
	var oArg = null;
		var retVal = window.showModalDialog("../CDSL/frameBankSearch.htm",oArg);					
		if (retVal != null)
		{				
			if (event.srcElement.name =='cmdBankSearch')			
			{ 
				document.all("txtBankAcctNo").focus();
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
				document.all("txtDivBankAccntNo").focus();
				document.all("txtDivBankName").value = retVal.BankName;				
				document.all("txtDivBankCode").value = retVal.BankCode;
			}
		}
}


function cmdSearchGroup_onclick()
{
	var oArg = null;
	var retVal = window.showModalDialog("FrameGroupHelpList.htm",oArg);			
	if (retVal != null)
		{				
		document.getElementById("txtGroup").value   =  retVal.GroupName;		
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
				document.getElementById("txtBranch").title =retVal.BranchName;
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
	
function cmdPOASearch_onclick()
	{
	var oArg = null;
	var retVal = window.showModalDialog("../CDSL/FramePOAHelpList.htm",oArg);			
		if (retVal != null)
			{				
			   // document.all("txtHldrTitle").focus();
				document.getElementById("txtPOAFirstName").value =retVal.SchemeDesc;
				document.getElementById("txtPOAMiddleName").value = retVal.POAMIDDLENAME;
				document.getElementById("txtPOASuffix").value = retVal.POASUFFIX;
				if(retVal.POAEFFECTIVEFROMDATE != "" && retVal.POAEFFECTIVEFROMDATE != null)
				{
					document.getElementById("txtPOAFromDate").value = retVal.POAEFFECTIVEFROMDATE;
				}
				if(retVal.POAEFFECTIVETODATE != "" && retVal.POAEFFECTIVETODATE != null)
				{
					document.getElementById("txtPOAToDate").value = retVal.POAEFFECTIVETODATE;
				}
				
				document.getElementById("txtPOASetUpdate").value = retVal.POASETUPDATE;
				document.getElementById("txtPOARemark").value = retVal.POAREMARK;
				document.getElementById("txtPOAUsrTxt1").value = retVal.POAUSERFIELD1;
				document.getElementById("txtPOAUsrTxt2").value = retVal.POAUSERFIELD2;
				
				document.getElementById("txtPOAAddesss1").value = retVal.ADDRESS1;
				document.getElementById("txtPOAAddesss2").value = retVal.ADDRESS2;
				document.getElementById("txtPOAAddesss3").value = retVal.ADDRESS3;
				document.getElementById("txtPOACity").value = retVal.CITY;
				document.getElementById("txtPOAPIN").value = retVal.PINCODE;
				document.getElementById("txtPOAState").value = retVal.STATE;
				document.getElementById("txtPOAFAX").value = retVal.FAX;
				document.getElementById("txtPOAEmail").value = retVal.EMAIL1;
				//document.getElementById("txtPOAPriPh").value = retVal.PHONE_NO;
			}	
	}		
			
function body_onload()
	{

		fnTabClick('0');
		Tab_onclick(true,false,false);
		document.all("txtAcctType").style.display="NONE"
		//document.all("pnlNRILocalAddess").style.display="none";
		document.all("txtAcctType").style.display="none";
		
		if(document.all("hdnCommand").value=="VIEW")
		{
			document.all("chkPermanentAddr").disabled=true;
		}
		
			
		
		
		try{
		document.all("hdnBranch").focus();
		}
		catch(e){}
		if (document.all("optNominee").checked) 
			{
				document.all("pnlGuardian").style.display="none";
				document.all("pnlNominee").style.display="inline";
				chkMinor_onclick(document.all("chkNomineeIsMinor").checked); 
			}
		else if (document.all("optGuardian").checked)
			{
				document.all("pnlGuardian").style.display="inline";
				document.all("pnlNominee").style.display="none";
			}
		else if (document.all("optNGNone").checked)
			{
				//document.all("optNominee").checked=true;
				document.all("pnlGuardian").style.display="none";
				document.all("pnlNominee").style.display="none";						
				document.all("pnlNGDetails").style.display="none";
			}
			
		//document.all("pnlCrrAddress").style.display="inline";
		/*
		document.all("pnlCrrAddress").style.display="none";
		document.all("pnlNRILocalAddess").style.display="none";
		document.all("pnlNRIFrgnAddress").style.display="none";	*/				
		try{InitializeMenuArea();}catch(e){}
		populatelstAccntType();								
		if (bLoadDefaults)
		{	
			loadDefaultValues();						
		}		
		addhandlers(document.forms[0].all);		
  		if(bServerError)
		{		
			var sAcctType= "";
			var sAcctSubType= "";
			sAcctType = document.all("hdnAcctType").value;
			sAcctSubType = document.all("hdnAcctSubType").value;
			//alert("sAcctType: "+document.all("hdnAcctType").value);
			//alert("sAcctSubType: "+document.all("hdnAcctSubType").value);
			///alert("sAcctSubType: "+document.all("txtAcctType").value);
			document.all("lstAccntType").value = sAcctType;
			document.all("lstAcctSubType").value = sAcctSubType;
			var errDlg = document.getElementById('errorDialog');
			errDlg.style.visibility = "visible"; 			
		}
		else
		{
			
			//populatelstAccntType();
		}
	 document.getElementById("cmdPaymentDetails").value = "+";	
	 cmdShowPayment_Click("+");
	// document.getElementById("lstNomineeRelation").value = "0";
	 lstNomineeRelation_onchange();
	 //alert(document.all("lstAccntType").value);
	//alert(document.all("lstAcctSubType").value);
		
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
	if(selectedAcctHolder ==Foreigner)
	{
		document.all("chkNRI").checked = false ;		
		document.all("chkForeigner").checked = true ;	
		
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
	else if(selectedAcctHolder==NRI)
	{
		document.all("chkNRI").checked = true ;
		document.all("chkForeigner").checked = false;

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

	document.all("chkForeigner").checked = false;
	document.all("chkNRI").checked = false;			
	}
	setAcctSubType();	
	setProdtType(); 
	setTaxDeductionStatus();
	setOccupationCode();
	if(document.all("lstAccntType").value == 21)
    {
		    document.all("txtHldrRBIRefNo").readOnly  = true;
		    document.all("txtHldrRBIAppDate").readOnly  = true;
		    document.all("txtHldrSEBIRegNo").readOnly  = true;		    
		    document.all("txtHldrRBIRefNo").value = "";
		    document.all("txtHldrSEBIRegNo").value = "";
		    document.all("txtHldrRBIAppDate").value = "dd/mm/yyyy";
	}	
	else
	{
		    document.all("txtHldrRBIRefNo").readOnly  = false;
			document.all("txtHldrRBIAppDate").readOnly  = false;
			document.all("txtHldrSEBIRegNo").readOnly  = false;
	} 
}

var sXMLValidTaxDedCombination = 	"<MAIN><ACCT_TYPE CODE= '21' DESC = 'INDIVIDUAL' >	<TDS>   	 <TAX_DED_STATUS CODE = '2'>RESIDENT INDIVIDUAL</TAX_DED_STATUS>   	</TDS>     </ACCT_TYPE>   <ACCT_TYPE CODE= '24' DESC= 'HUF'>      <TDS>    	 <TAX_DED_STATUS CODE = '2'>RESIDENT INDIVIDUAL</TAX_DED_STATUS>   	 <TAX_DED_STATUS CODE = '3'>NRI WITH REPATRIATION</TAX_DED_STATUS>	 <TAX_DED_STATUS CODE = '4'>NRI WITHOUT REPATRIATION</TAX_DED_STATUS>	 <TAX_DED_STATUS CODE = '10'>OTHERS</TAX_DED_STATUS>      </TDS>     </ACCT_TYPE>    <ACCT_TYPE CODE= '27' DESC = 'NRI'>	<TDS>   	  <TAX_DED_STATUS CODE = '10'>OTHERS</TAX_DED_STATUS>   	</TDS>    	    </ACCT_TYPE> 	</MAIN>";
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
								//alert("newoption:"+newoption);
								//alert("item(0).text"+nodes.item(i).childNodes.item(0).text);
								//alert("item(0).text"+nodes.item(0).text);
								//alert("item(1).text"+nodes.item(i).childNodes.item(1).text);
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
	

var sXMLOccupationCode = "<MAIN> <ACCT_TYPE CODE= '21' DESC = 'INDIVIDUAL' ><OCCUPATION> <OCCUPATION_CODE CODE = 'B'>Business</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'H'>Housewife</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'O'>Others</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'P'>Professional</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'R'>Retired</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'S'>Service</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'ST'>Student</OCCUPATION_CODE></OCCUPATION></ACCT_TYPE> <ACCT_TYPE CODE= '24' DESC = 'NRI'><OCCUPATION> <OCCUPATION_CODE CODE = 'B'>Business</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'F'>Farmer</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'H'>Housewife</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'O'>Others</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'P'>Professional</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'R'>Retired</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'S'>Service</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'ST'>Student</OCCUPATION_CODE></OCCUPATION></ACCT_TYPE><ACCT_TYPE CODE= '27' DESC= 'FOREIGN NATIONAL'><OCCUPATION> <OCCUPATION_CODE CODE = 'B'>Business</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'H'>Housewife</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'O'>Others</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'P'>Professional</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'R'>Retired</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'S'>Service</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'ST'>Student</OCCUPATION_CODE></OCCUPATION> </ACCT_TYPE></MAIN> ";
	
function setOccupationCode()
	 {	  	 
		var lstElement = document.getElementById("lstAccntType")
		var selectedItem = lstElement.value;
		//alert(selectedItem);
		var objTypesXMLDOM = new ActiveXObject("Microsoft.XMLDOM");	
		var OptionSize = document.getElementById("lstHldrOccupation").options.length-1 ;
		// remove all items 		
		for (var i= OptionSize; i>=0; i--)		  
		document.getElementById("lstHldrOccupation").remove(i);		
		if(!objTypesXMLDOM.loadXML(sXMLOccupationCode))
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
	function setProdtType()
	 {	  	 
		var lstElement = document.getElementById("lstAccntType")
		var selectedItem = lstElement.value;			
		var objTypesXMLDOM = new ActiveXObject("Microsoft.XMLDOM");	
		var OptionSize = document.getElementById("lstProduct").options.length-1 ;
		// remove all items 		
		for (var i= OptionSize; i>=0; i--)		  
		document.getElementById("lstProduct").remove(i);
		if(!objTypesXMLDOM.loadXML(XMLProductsDetails.xml ))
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
	function chkNGAddress_onclick()
	{
		if(document.all("chkNGAddress").checked)
		{
			document.getElementById("txtNGState").value =document.getElementById("txtHldrState").value.trim() ;
			document.getElementById("txtNGCountry").value =document.getElementById("txtHldrCountry").value.trim();    
			document.getElementById("txtNGFax").value =document.getElementById("txtHldrFAX").value.trim();    
			document.getElementById("txtNGPIN").value =document.getElementById("txtHldrPIN").value.trim();
			document.getElementById("txtNGPhone").value =document.getElementById("txtHldrPriPhone").value.trim();
			document.getElementById("lstNGPhnInd").value =document.getElementById("lstHldrPriPhoneInd").value.trim();
			document.getElementById("txtNGAdd1").value =document.getElementById("txtHldrAddress1").value ;
			document.getElementById("txtNGAdd2").value =document.getElementById("txtHldrAddress2").value ;
			document.getElementById("txtNGAdd3").value =document.getElementById("txtHldrAddress3").value ;
			document.getElementById("txtNGCity").value =document.getElementById("txtHldrCity").value 			
			//document.getElementById("txtNGCity").value =document.getElementById("txtHldrCountry").value 				
		}
		else
		{
		// do notthing 
		}	
	}
	function chkCorrAddress_onclick()
	{
		if(document.all("chkCorrAddress").checked)
		{
			document.getElementById("txtCAddress1").value =document.getElementById("txtHldrAddress1").value ;
			document.getElementById("txtCAddress2").value =document.getElementById("txtHldrAddress2").value ;
			document.getElementById("txtCAddress3").value =document.getElementById("txtHldrAddress3").value ;
			if (document.getElementById("txtHldrCountry").value!="")
				document.getElementById("txtCAddress4").value =document.getElementById("txtHldrCity").value 
				+ "," + document.getElementById("txtHldrCountry").value;						
			else
				document.getElementById("txtCAddress4").value =document.getElementById("txtHldrCity").value ;
			  
			document.getElementById("txtCeMail").value =document.getElementById("txtHldrEmail").value  ;
			document.getElementById("txtCFAX").value =document.getElementById("txtHldrFAX").value ;
			document.getElementById("txtCPhone").value = document.getElementById("txtHldrPriPhone").value ; 
			document.getElementById("txtCPIN").value = document.getElementById("txtHldrPIN").value ;
		}
		
		else
		{
		// do notthing 
		}
		
	
	}
	//Added on 18th june
	function chkPermanentAddr_onclick()
	{

		
		if(document.all("chkPermanentAddr").checked)
		{
			document.getElementById("txtNRILAddress1").value =document.getElementById("txtHldrAddress1").value ;
			document.getElementById("txtNRILAddress2").value =document.getElementById("txtHldrAddress2").value ;
			document.getElementById("txtNRILAddress3").value =document.getElementById("txtHldrAddress3").value ;
			
			document.all("lstNRILPhnInd").selectedIndex = document.all("lstHldrPriPhoneInd").selectedIndex
			document.all("lstNRILAltPhnInd").selectedIndex = document.all("lstHldrSecPhoneInd").selectedIndex
		
			document.getElementById("txtNRILCity").value =document.getElementById("txtHldrCity").value ;
			document.getElementById("txtNRILPin").value =document.getElementById("txtHldrPIN").value ;
			
			document.getElementById("txtNRILState").value =document.getElementById("txtHldrState").value ;
			document.getElementById("txtNRILCountry").value =document.getElementById("txtHldrCountry").value ;
			document.getElementById("txtNRILPhone").value =document.getElementById("txtHldrPriPhone").value ;
			document.getElementById("txtNRILAltPhone").value =document.getElementById("txtHldrSecPhone").value ;
			document.getElementById("txtNRILFax").value =document.getElementById("txtHldrFAX").value ;
			
			/*
			if (document.getElementById("txtHldrCountry").value!="")
				document.getElementById("txtCAddress4").value =document.getElementById("txtHldrCity").value 
				+ "," + document.getElementById("txtHldrCountry").value;						
			else
				document.getElementById("txtCAddress4").value =document.getElementById("txtHldrCity").value ;
			 */ 
			//document.getElementById("txtCeMail").value =document.getElementById("txtHldrEmail").value  ;
			
			//document.getElementById("txtCPhone").value = document.getElementById("txtHldrPriPhone").value ; 
			//document.getElementById("txtCPIN").value = document.getElementById("txtHldrPIN").value ;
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
			    document.all("lstStmtFreq").focus();
				document.getElementById("txtBillScheme").value = retVal.SchemeCode;
				document.getElementById("txtBillSchemeName").value = retVal.SchemeDesc;				 			
			}			
		}
	function setFocusOnControl(name)
	{		
	   if(document.all("lstProduct").value == 8)
	     return;
		if(name != "undefined")
			{
			if((name.style.visibility!="hidden") && (name.style.display !="none") && (!name.disabled))						
			name.focus();	         
			}		
	   }
	function lstAcctSubTypeOnchange()
	{
		
		//alert("12");
		if (document.all("lstAcctSubType").value == "4") // HUF 
		{			
			if (document.all("optNominee").checked)
			{
				
				if(confirm("Loose Nominee details ?"))
				{									
					document.all("optNGNone").click() ;					
					document.all("optNominee").disabled = true ;
				}		
			else
				{						
					document.all("lstAcctSubType").value  = -1 				
				}
			}		
			else
			{
				document.all("optNominee").disabled = true ;
			}
		}		
		else 
		{
			document.all("optNominee").disabled = false ;
		}
	} 
	function chkCorrAddress_focus()
	{
		document.all("chkCorrAddress").focus();
	}
	
	/// code for HUF to handle
	
	function Onclick_products()
	{     
  	var retval ;
	if(document.all("lstProduct").value == 8)
	 {
	 retVal = confirm("All the values inserted into Holder/Nominee will be cleared,\n Do you want to continue?");	 
	    if (retVal)
	     {
	     document.all("txtSecHldrTitle").value = "";
		document.all("txtSecHldrName").value = "";
		document.all("txtTrdHldrTitle").value = "";
		document.all("txtTrdHldrTitle").value = "";
		document.all("txtSecHldrMidName").value = "";
		document.all("txtTrdHldrMidName").value = "";
		document.all("txtSecHldrLstName").value = "";
		document.all("txtSecHldrSuffx").value = "";
		document.all("txtTrdHldrLstName").value = "";
		document.all("txtTrdHldrSuffx").value = "";
		document.all("txtTrdHldrFHName").value = "";
		document.all("txtSecHldrFHName").value = "";
		document.all("txtSecHldrPAN").value = "";
		document.all("txtTrdHldrPAN").value = "";
		document.all("txtSecHldrCW").value = "";
		document.all("txtTrdHldrCW").value = "";
		document.all("optNGNone").click() ;					
		document.all("optNGNone").click() ;										
		 return true;
	     }  
	     else
	     {        
	       document.all("lstProduct").value = 1 ; 
	       return false;   	
	     }
	 } 
	 return true;
	}	
	
	
		</SCRIPT>
		<script language="javascript" id="clientEventHandlersJS">
<!--

//if Minor then only Guardian address is available
//else only nominee & none will be available
function txtHldrDOB_onblur() 
{
	if ( document.getElementById("txtHldrDOB").value != "dd/mm/yyyy")
	{
		document.getElementById("optNominee").checked = false; 
		document.getElementById("optGuardian").checked = false; 
		document.getElementById("optNGNone").checked = false; 
		//check for minor nominee and his dob 
		var BusinessDate = window.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;
		var NomineeDOB = document.all("txtHldrDOB").value.toString();
		var blMinor = isMinorDOB(NomineeDOB, BusinessDate);
		if (blMinor == true)
		{
			document.getElementById("optNominee").disabled = true;
			document.getElementById("optNGNone").disabled = true;
			document.getElementById("optGuardian").disabled = false;
			document.getElementById("optGuardian").checked = false; 
		}
		else
		{
			document.getElementById("optNominee").disabled = false;
			document.getElementById("optNGNone").disabled = false;
			document.getElementById("optGuardian").disabled = true;
			document.getElementById("optNominee").checked = false; 
			document.getElementById("optNGNone").checked = false; 
		}
	}
}

function lstNomineeRelation_onchange() 
{
	var selRelationship;
	selRelationship = document.getElementById("lstNomineeRelation").value; 
	switch (selRelationship)
	{
		//Father, Mother, husband, wife, Mother in Law, Father in Law, 
		//Grand ma, grand pa
		case "1":
			document.all("pnlMinorNomineeGuardianDetails").style.display="none";
			document.all("chkNomineeIsMinor").checked = false;
			SetMinor(true)
			break;
		//Mother	
		case "2":
			document.all("pnlMinorNomineeGuardianDetails").style.display="none";
			document.all("chkNomineeIsMinor").checked = false;
			SetMinor(true)
			break;
		//Husband		
		case "3":
			document.all("pnlMinorNomineeGuardianDetails").style.display="none";
			document.all("chkNomineeIsMinor").checked = false;
			SetMinor(true);
			break;
		//wife	
		case "4":
			document.all("pnlMinorNomineeGuardianDetails").style.display="none";
			document.all("chkNomineeIsMinor").checked = false;
			SetMinor(true);
			break;
		//Son in law	
		case "14":
			document.all("pnlMinorNomineeGuardianDetails").style.display="none";
			document.all("chkNomineeIsMinor").checked = false;
			SetMinor(true);
			break;
		//Mother in law	
		case "15":
			document.all("pnlMinorNomineeGuardianDetails").style.display="none";
			document.all("chkNomineeIsMinor").checked = false;
			SetMinor(true);
			break;
		//Father in law	
		case "16":
			document.all("pnlMinorNomineeGuardianDetails").style.display="none";
			document.all("chkNomineeIsMinor").checked = false;
			SetMinor(true);
			break;
		// Daughter in law	
		case "17":
			document.all("pnlMinorNomineeGuardianDetails").style.display="none";
			document.all("chkNomineeIsMinor").checked = false;
			SetMinor(true);
			break;
		//Sister in law	
		case "18":
			document.all("pnlMinorNomineeGuardianDetails").style.display="none";
			document.all("chkNomineeIsMinor").checked = false;
			SetMinor(true);
			break;
		//Grnd ma	
		case "19":
			document.all("pnlMinorNomineeGuardianDetails").style.display="none";
			document.all("chkNomineeIsMinor").checked = false;
			SetMinor(true);
			break;
		//Grand Pa	
		case "20":
			document.all("pnlMinorNomineeGuardianDetails").style.display="none";
			document.all("chkNomineeIsMinor").checked = false;
			SetMinor(true);
			break;
		//Brother in law	
		case "21":
			document.all("pnlMinorNomineeGuardianDetails").style.display="none";
			document.all("chkNomineeIsMinor").checked = false;
			SetMinor(true);
			break;
		//Others	
		default:
			SetMinor(false)
			break;
	}
}

function SetMinor(status)
{		
	if(document.getElementById("txtNGAdd1").disabled==true)
	{
		document.getElementById("chkNomineeIsMinor").disabled = true;
		document.getElementById("txtNomineeDOB").disabled = true;
	}
	else
	{
		document.getElementById("chkNomineeIsMinor").disabled = status;
		document.getElementById("txtNomineeDOB").disabled = status;
	}

}


function hdnBranch_onChange()
{
	document.all("txtBranch").value="";
}

//Added by Raghuanth :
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

function cmdKYCCompliance_click()
     {
   
		var OArg = new Object();

		var strClientId = document.all("lblClient").innerText;
		var obj = new String();
		 
		strClientId = strClientId.substring(8,16);
		
		OArg.ClientId = strClientId;
		OArg.AcctId = document.all("hdnSelectedItem").value;
		OArg.FirstHolderName = document.all("txtHldrName").value;
		OArg.SecondHolderName = document.all("txtSecHldrName").value;
		OArg.ThirdHolderName = document.all("txtTrdHldrFHName").value;
		
		window.showModalDialog("FrameKYCComplianceDetails.htm",OArg,"dialogHeight:550px;dialogWidth:600px");
		
     }


	
//-->
		</script>
	</HEAD>
	<body class="Body" leftMargin="0" topMargin="0" onload="body_onload();chkDivBankECS_onClick()">
		<DIV id="errorDialog" style="BORDER-RIGHT: #ffffcc 1px solid; BORDER-TOP: #ffffcc 1px solid; Z-INDEX: 102; FILTER: CheckerBoard; LEFT: 28px; VISIBILITY: hidden; BORDER-LEFT: #ffffcc 1px solid; BORDER-BOTTOM: #ffffcc 1px solid; POSITION: absolute; TOP: 5px; BACKGROUND-COLOR: #ffffcc"
			runat="server">
			<TABLE id="TblerrorHeader">
				<TR>
					<TH>
						<FONT color="#0000f">Validation summary </FONT>
					</TH>
					<TH>
						<A id="DisplayErrDialog" onclick="return cmd_DisplayErrDialog_onclick()"  name="DisplayErrDialog">
							<span style="CURSOR: hand" ><U>V</U></span> </A>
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
		<tr>
			<INPUT id="hdnHelpFileName" style="WIDTH: 105px; HEIGHT: 19px" type="hidden" size="12"
				value="../CDSL/Help/1033/help_AccountEntry.htm" name="hdnHelpFileName">
			<DIV style="Z-INDEX: 1; LEFT: 30px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 15px">
				<FORM name="CLI_SimpleAcct" method="post" runat="server">
					<table>
						<TR class="pageTitle">
							<td width="300"></td>
							<td align="center"><span id="lblTitle"> Individual Account </span> </td>
						</TR>
					</table>
					<TABLE class="clsTab" id="idTabs" style="DISPLAY: inline; COLOR: #ffffff" cellSpacing="0"
						cellPadding="0" width="95%" border="0">
						<TR vAlign="middle">
							<TD class="clsTab" id="tabs" onclick="fnTabClick('0');setFocusOnControl(hdnBranch);">General&nbsp;
								<INPUT style="WIDTH: 0px; HEIGHT: 0px" accessKey="1" onclick="this.blur(); fnTabClick('0');setFocusOnControl(hdnDPMBranch)"
									type="button">
							</TD>
							<TD class="clsTab" id="tabs" onclick="fnTabClick('1');setFocusOnControl(txtSecHldrTitle)">&nbsp;Holder/Nominee 
								Details <FONT face="Verdana"></FONT><INPUT style="WIDTH: 0px; HEIGHT: 0px" accessKey="2" onclick="this.blur(); fnTabClick('1');setFocusOnControl(txtSecHldrTitle)"
									type="button">
							</TD>
							<TD class="clsTab" id="tabs" onclick="fnTabClick('2');">&nbsp;Addresses<A class="clsTabLink" onclick="this.blur(); return fnTabClick('2');" href="javscript:void();"><FONT face="Verdana">&nbsp;</FONT></A>
								<FONT face="Verdana"></FONT><INPUT style="WIDTH: 0px; HEIGHT: 0px" accessKey="3" onclick="this.blur(); fnTabClick('2')"
									type="button">
							</TD>
							<TD class="clsTab" id="tabs" onclick="fnTabClick('3');setFocusOnControl(cmdBankSearch)">Financial&nbsp;
								<FONT face="Verdana"></FONT><INPUT style="WIDTH: 0px; HEIGHT: 0px" accessKey="4" onclick="this.blur(); fnTabClick('3');setFocusOnControl(cmdBankSearch)"
									type="button">
							</TD>
							<TD class="clsTab" id="tabs" onclick="fnTabClick('4');setFocusOnControl(optPOAGPA)">&nbsp;&nbsp;<FONT face="Verdana"><NOBR>&nbsp;Signatories</NOBR></FONT>
								<INPUT style="WIDTH: 0px; HEIGHT: 0px" accessKey="5" onclick="this.blur(); fnTabClick('4');setFocusOnControl(optPOAGPA)"
									type="button">
							</TD>
							<TD class="clsTab" id="tabs" onclick="fnTabClick('5');">&nbsp;&nbsp;<FONT face="Verdana"><NOBR>&nbsp;Signature</NOBR></FONT>
								<INPUT style="WIDTH: 0px; HEIGHT: 0px" accessKey="6" onclick="this.blur(); fnTabClick('5')"
									type="button"> <FONT face="Verdana">&nbsp;</FONT></A>
							</TD>
							<TD class="clsTab" id="tabs" onclick="fnTabClick('6');setFocusOnControl(cmdBillScheme)"
								width="25%"><FONT face="Verdana">Other&nbsp;Details</FONT>&nbsp; <INPUT style="WIDTH: 0px; HEIGHT: 0px" accessKey="7" onclick="this.blur(); fnTabClick('6');setFocusOnControl(cmdBillScheme)"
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
							<TD class="clsTab" width="15%"><INPUT id="hdnPreviousTimeStamp" style="WIDTH: 36px; HEIGHT: 19px" type="hidden" size="1"
									name="hdnPreviousTimeStamp" runat="server"></TD>
							<TD class="clsTab" width="15%"><INPUT id="hdnSessionUser" style="WIDTH: 52px; HEIGHT: 19px" type="hidden" size="3" name="hdnSessionUser"
									runat="server"></TD>
							<TD class="clsTab" width="20%"></TD>
							<TD class="clsTab"></TD>
						</TR>
					</TABLE>
					<TABLE id="tabContent" width="100%" border="0">
						<TR>
							<TD width="15%"></TD>
							<TD style="WIDTH: 283px" width="283" colSpan="2"><INPUT id="chkGetChargeBankDetails" tabIndex="1" type="checkbox" CHECKED name="chkGetChargeBankDetails"
									runat="server">&nbsp;Get Charge Bank details</TD>
							<TD width="15%"><INPUT id="hdnAcctType" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="hdnAcctType"
									runat="server"><INPUT id="hdnAcctSubType" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="hdnAcctSubType"
									runat="server"></TD>
							<TD width="20%"><INPUT class="inputButton" id="cmdCopyDetails" style="WIDTH: 90px; HEIGHT: 20px" onclick="cmdCopyDetails_onclick()"
									tabIndex="0" type="button" value="Copy Details" name="cmdCopyDetails" runat="server"></TD>
							<TD width="20%"></TD>
						</TR>
						<TR>
							<TD width="15%">Branch</TD>
							<TD style="WIDTH: 225px" align="left" width="225" colSpan="3"><INPUT class="inputtext" id="hdnBranch" style="WIDTH: 48px; HEIGHT: 20px" tabIndex="1"
									type="text" maxLength="6" size="2" value="000000" name="hdnDPMBranch" runat="server">&nbsp;<INPUT class="inputtext" id="txtBranch" style="WIDTH: 120px; HEIGHT: 20px" tabIndex="1"
									readOnly type="text" size="14" name="txtBranch" runat="server"> <INPUT class="InputButton" id="cmdBranchSearch" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdBranchSearch_onclick()"
									tabIndex="1" type="button" value="..." name="cmdBranchSearch" runat="server" DESIGNTIMEDRAGDROP="3612">&nbsp;<FONT color="red">*
								</FONT><INPUT id="chkForeigner" style="DISPLAY: none" type="checkbox" name="chkForeigner" runat="server">
								<INPUT id="chkNRI" style="DISPLAY: none" type="checkbox" name="chkNRI" runat="server"></TD>
							<TD width="20%">Appl No</TD>
							<TD width="20%"><INPUT class="InputText" id="txtApplicationNumber" style="WIDTH: 99px; HEIGHT: 20px" tabIndex="12"
									type="text" maxLength="20" size="11" name="txtApplicationNumber" runat="server"></TD>
						</TR>
						<TR>
							<TD>Title &amp; Name</TD>
							<TD colSpan="3"><INPUT class="InputText" id="txtHldrTitle" style="WIDTH: 41px; HEIGHT: 20px" tabIndex="2"
									type="text" maxLength="10" size="1" name="txtHldrTitle" runat="server">&nbsp;
								<INPUT class="InputText" id="txtHldrName" onblur="NameTxtOnChange(this);" style="WIDTH: 262px; HEIGHT: 20px"
									tabIndex="2" type="text" maxLength="99" size="38" name="txtHldrName" runat="server">&nbsp;<FONT color="red">*</FONT>&nbsp;</TD>
							<TD>Acct Type</TD>
							<TD><SELECT class="Listbox" id="lstAccntType" style="WIDTH: 144px" tabIndex="12" onchange="lstAccntType_onchange()"
									name="lstAccntType" runat="server"></SELECT></TD>
						</TR>
						<TR>
							<TD>Middle Name</TD>
							<TD colSpan="3"><INPUT class="InputText" id="txtHldrMiddleName" onblur="NameTxtOnChange(this);" style="WIDTH: 262px; HEIGHT: 20px"
									tabIndex="2" type="text" maxLength="20" size="38" name="txtMiddleName" runat="server"></TD>
							<TD>Acct Sub Type</TD>
							<TD><SELECT id="lstAcctSubType" style="WIDTH: 144px" tabIndex="12" onchange="lstAcctSubTypeOnchange()"
									name="lstAcctSubType" runat="server"></SELECT></TD>
						</TR>
						<TR>
							<TD>Last Name &amp; Suffix</TD>
							<TD colSpan="3"><INPUT class="InputText" id="txtHldrLastName" onblur="NameTxtOnChange(this);" style="WIDTH: 234px; HEIGHT: 20px"
									tabIndex="2" type="text" maxLength="20" size="33" name="txtLastName" runat="server">&nbsp;<FONT color="red">*</FONT>
								<INPUT class="InputText" id="txtHldrSuffx" style="WIDTH: 69px; HEIGHT: 20px" tabIndex="2"
									type="text" maxLength="10" size="6" name="txtHldrSuffx" runat="server">&nbsp;&nbsp;</TD>
							<TD>Product</TD>
							<TD><SELECT id="lstProduct" style="WIDTH: 144px" tabIndex="12" onchange="return Onclick_products();"
									name="Select3" runat="server"></SELECT></TD>
						</TR>
						<TR>
							<TD>Father/Hus Name</TD>
							<TD colSpan="3"><INPUT class="InputText" id="txtHldrFthrHsbName" onblur="NameTxtOnChange(this);" style="WIDTH: 262px; HEIGHT: 20px"
									tabIndex="3" type="text" maxLength="50" size="38" name="txtFthrHsbName" runat="server"></TD>
							<TD>Occupation</TD>
							<TD><SELECT id="lstHldrOccupation" style="WIDTH: 144px" tabIndex="12" name="lstOccupation" runat="server">
									<OPTION value="" selected></OPTION>
								</SELECT></TD>
						</TR>
						<TR>
							<TD></TD>
							<TD colSpan="3"><STRONG>Correspondence&nbsp; Address</STRONG></TD>
							<TD>Nature Of Business</TD>
							<TD><INPUT class="InputText" id="txtNatureOfBusiness" style="WIDTH: 208px; HEIGHT: 20px" tabIndex="12"
									type="text" maxLength="100" size="29" name="txtNatureOfBusiness" runat="server">&nbsp;<BUTTON class="InputButton" id="cmdBusinessNatureHelp" style="WIDTH: 20px; HEIGHT: 20px"
									onclick="cmdBusinessNatureHelp_Onclick();" name="cmd" type="button" runat="server" value="...">...</BUTTON><FONT color="#ff0000">*</FONT></TD>
						</TR>
						<TR>
							<TD>Building</TD>
							<TD colSpan="3"><INPUT class="InputText" id="txtHldrAddress1" style="WIDTH: 262px; HEIGHT: 20px" tabIndex="4"
									type="text" maxLength="30" size="38" name="txtAddress1" runat="server">&nbsp;<FONT color="red">*</FONT>&nbsp;</TD>
							<TD>Ann Income</TD>
							<TD><SELECT id="lstHldrAnnualIncome" style="WIDTH: 144px" tabIndex="12" name="lstAnnualIncome"
									runat="server"></SELECT></TD>
						</TR>
						<TR>
							<TD>Street</TD>
							<TD colSpan="3"><INPUT class="InputText" id="txtHldrAddress2" style="WIDTH: 262px; HEIGHT: 20px" tabIndex="4"
									type="text" maxLength="30" size="38" name="txtAddress2" runat="server"></TD>
							<TD>Nationality</TD>
							<TD><SELECT id="lstHldrNationality" style="WIDTH: 144px" tabIndex="12" name="lstNationality"
									runat="server"></SELECT></TD>
						</TR>
						<TR>
							<TD>Area/Locality</TD>
							<TD colSpan="3"><INPUT class="InputText" id="txtHldrAddress3" style="WIDTH: 262px; HEIGHT: 20px" tabIndex="4"
									type="text" maxLength="30" size="38" name="txtAddress3" runat="server"></TD>
							<TD>Geograph</TD>
							<TD><SELECT id="lstGeograph" style="WIDTH: 144px" tabIndex="12" name="lstGeograph" runat="server"></SELECT></TD>
						</TR>
						<TR>
							<TD>City</TD>
							<TD style="WIDTH: 175px"><INPUT class="InputText" id="txtHldrCity" style="WIDTH: 122px; HEIGHT: 20px" tabIndex="5"
									type="text" maxLength="25" size="15" name="txtCity" runat="server">&nbsp;<FONT color="red">*</FONT></TD>
							<TD style="WIDTH: 129px">PIN&nbsp;&nbsp;</TD>
							<TD><INPUT class="InputText" id="txtHldrPIN" style="WIDTH: 83px; HEIGHT: 20px" tabIndex="8"
									type="text" maxLength="6" size="8" name="txtPIN" runat="server">&nbsp;<FONT color="red">*</FONT>&nbsp;</TD>
							<TD>Education</TD>
							<TD><SELECT id="lstHldrEducation" style="WIDTH: 144px" tabIndex="12" name="lstEducation" runat="server"></SELECT></TD>
						</TR>
						<TR>
							<TD>State</TD>
							<TD style="WIDTH: 175px"><INPUT class="InputText" id="txtHldrState" style="WIDTH: 123px; HEIGHT: 20px" tabIndex="6"
									type="text" maxLength="25" size="15" name="txtState" runat="server"><FONT color="red">*</FONT>&nbsp;</TD>
							<TD style="WIDTH: 129px">Country</TD>
							<TD><INPUT class="InputText" id="txtHldrCountry" style="WIDTH: 141px; HEIGHT: 20px" tabIndex="9"
									type="text" maxLength="25" size="18" name="txtCountry" runat="server">&nbsp;<FONT color="red">*</FONT>&nbsp;</TD>
							<TD>Sex</TD>
							<TD><SELECT id="lstHldrSex" style="WIDTH: 144px" tabIndex="12" name="lstSex" runat="server"></SELECT></TD>
						</TR>
						<TR>
							<TD>Pri Ph Ind&amp;No</TD>
							<TD style="WIDTH: 175px"><SELECT id="lstHldrPriPhoneInd" style="WIDTH: 53px" tabIndex="7" onchange="priPhoneOnChange();"
									runat="server"></SELECT>
								<INPUT class="InputText" id="txtHldrPriPhone" style="WIDTH: 120px; HEIGHT: 20px" tabIndex="7"
									type="text" maxLength="24" size="14" name="txtPriPhone" runat="server"></TD>
							<TD style="WIDTH: 129px">Fax</TD>
							<TD><INPUT class="InputText" id="txtHldrFAX" style="WIDTH: 144px; HEIGHT: 20px" tabIndex="10"
									type="text" maxLength="24" size="18" name="txtFAX" runat="server">
							</TD>
							<TD>DOB</TD>
							<TD><INPUT language="javascript" class="InputText" id="txtHldrDOB" onblur="txtHldrDOB_onblur();"
									style="WIDTH: 85px; HEIGHT: 20px" tabIndex="13" type="text" maxLength="10" size="8"
									value="dd/mm/yyyy" name="txtDOB" runat="server"></TD>
						</TR>
						<TR>
							<TD style="HEIGHT: 19px">Alt Ph Ind&amp;No</TD>
							<TD style="WIDTH: 175px; HEIGHT: 19px"><SELECT id="lstHldrSecPhoneInd" style="WIDTH: 53px" tabIndex="7" onchange="priPhoneOnChange();"
									runat="server"></SELECT>
								<INPUT class="InputText" id="txtHldrSecPhone" style="WIDTH: 120px; HEIGHT: 20px" tabIndex="7"
									type="text" maxLength="24" size="14" name="txtSecPhone" runat="server"></TD>
							<TD style="WIDTH: 129px; HEIGHT: 19px">Email</TD>
							<TD style="HEIGHT: 19px"><INPUT class="InputText" id="txtHldrEmail" style="WIDTH: 149px; HEIGHT: 20px" tabIndex="11"
									type="text" maxLength="50" size="19" name="txtHldrEmail" runat="server"></TD>
							<TD style="HEIGHT: 19px">Group</TD>
							<TD style="HEIGHT: 19px"><INPUT class="inputtext" id="hdnGroup" style="WIDTH: 35px; HEIGHT: 20px" tabIndex="14"
									readOnly type="text" maxLength="4" size="1" name="hdnGroup" runat="server">&nbsp;<INPUT class="InputText" id="txtGroup" style="WIDTH: 64px; HEIGHT: 20px" tabIndex="-1"
									readOnly type="text" maxLength="9" size="5" name="txtGroup" runat="server">&nbsp;
								<INPUT class="InputButton" id="cmdSearchGroup" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchGroup_onclick()"
									tabIndex="14" type="button" value="..." name="cmdSearchGroup" runat="server"></TD>
						</TR>
						<tr>
							<td>SMS Flag</td>
							<td style="WIDTH: 175px"><INPUT id="chkSMSFlag" onclick="chkSmsFlag();" tabIndex="1" type="checkbox" name="chkSMSFlag"
									runat="server"><INPUT id="hdnPriPhone" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1"><INPUT id="hdnAltPhone" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="Hidden1"></td>
						</tr>
						<TR id="pnlCDASInfo" style="DISPLAY: inline" runat="server">
							<TD>Status&nbsp;</TD>
							<TD style="WIDTH: 283px" colSpan="2"><INPUT class="InputText" id="txtStatus" style="HEIGHT: 20px" readOnly type="text" name="txtStatus"
									runat="server">&nbsp;A/c Open Date</TD>
							<TD><INPUT class="InputText" id="txtAcOpenDate" style="WIDTH: 85px; HEIGHT: 20px" tabIndex="13"
									type="text" maxLength="10" size="8" value="dd/mm/yyyy" name="txtAcOpenDate" runat="server"></TD>
							<TD>A/C Close Date</TD>
							<TD><INPUT class="InputText" id="txtAcCloseDate" style="WIDTH: 85px; HEIGHT: 20px" tabIndex="13"
									type="text" maxLength="10" size="8" value="dd/mm/yyyy" name="txtAcCloseDate" runat="server"></TD>
						</TR>
					</TABLE> <!-- Holder Details tab -->
					<TABLE id="tabContent" cellSpacing="0" cellPadding="0" width="100%" border="0">
						<TR>
							<TD width="10%">&nbsp;</TD>
							<TD width="20%">&nbsp;</TD>
							<TD width="10%">&nbsp;</TD>
							<TD width="10%"></TD>
							<TD width="15%">&nbsp;</TD>
							<TD width="20%">&nbsp;</TD>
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
							<TD colSpan="3"><INPUT class="InputText" id="txtSecHldrTitle" style="WIDTH: 41px; HEIGHT: 20px" tabIndex="1"
									type="text" maxLength="10" size="1" name="txtSecHldrTitle" runat="server">&nbsp;
								<INPUT class="InputText" id="txtSecHldrName" onblur="NameTxtOnChange(this);" style="WIDTH: 262px; HEIGHT: 20px"
									tabIndex="2" type="text" maxLength="100" size="38" name="txtSecHldrName" runat="server">&nbsp;</TD>
							<TD colSpan="2"><INPUT class="InputText" id="txtTrdHldrTitle" style="WIDTH: 41px; HEIGHT: 20px" tabIndex="16"
									type="text" maxLength="10" size="1" name="txtTrdHldrTitle" runat="server">&nbsp;
								<INPUT class="InputText" id="txtTrdHldrName" onblur="NameTxtOnChange(this);" style="WIDTH: 262px; HEIGHT: 20px"
									tabIndex="17" type="text" maxLength="100" size="38" name="Text36" runat="server">&nbsp;</TD>
						</TR>
						<TR>
							<TD>Middle Name</TD>
							<TD colSpan="3"><INPUT class="InputText" id="txtSecHldrMidName" onblur="NameTxtOnChange(this);" style="WIDTH: 262px; HEIGHT: 20px"
									tabIndex="3" type="text" maxLength="20" size="38" name="txtSecHldrMidName" runat="server">&nbsp;</TD>
							<TD colSpan="2"><INPUT class="InputText" id="txtTrdHldrMidName" onblur="NameTxtOnChange(this);" style="WIDTH: 262px; HEIGHT: 20px"
									tabIndex="18" type="text" maxLength="20" size="38" name="Text37" runat="server"></TD>
						</TR>
						<TR>
							<TD>Last Name &amp; Suffix</TD>
							<TD colSpan="3"><INPUT class="InputText" id="txtSecHldrLstName" onblur="NameTxtOnChange(this);" style="WIDTH: 234px; HEIGHT: 20px"
									tabIndex="4" type="text" maxLength="20" size="33" name="txtSecHldrLstName" runat="server">
								<INPUT class="InputText" id="txtSecHldrSuffx" style="WIDTH: 69px; HEIGHT: 20px" tabIndex="5"
									type="text" maxLength="10" size="6" name="txtSecHldrSuffx" runat="server"></TD>
							<TD colSpan="2"><INPUT class="InputText" id="txtTrdHldrLstName" onblur="NameTxtOnChange(this);" style="WIDTH: 234px; HEIGHT: 20px"
									tabIndex="19" type="text" maxLength="20" size="33" name="Text38" runat="server">&nbsp;
								<INPUT class="InputText" id="txtTrdHldrSuffx" style="WIDTH: 69px; HEIGHT: 20px" tabIndex="20"
									type="text" maxLength="10" size="6" runat="server"></TD>
						</TR>
						<TR>
							<TD>Father/Hus Name</TD>
							<TD colSpan="3"><INPUT class="InputText" id="txtSecHldrFHName" onblur="NameTxtOnChange(this);" style="WIDTH: 262px; HEIGHT: 20px"
									tabIndex="6" type="text" maxLength="50" size="38" name="Text29" runat="server"></TD>
							<TD colSpan="2"><INPUT class="InputText" id="txtTrdHldrFHName" onblur="NameTxtOnChange(this);" style="WIDTH: 262px; HEIGHT: 20px"
									tabIndex="21" type="text" maxLength="50" size="38" name="Text39" runat="server"></TD>
						</TR>
						<TR>
							<TD>Address/Bldg</TD>
							<TD colSpan="3"><INPUT class="InputText" id="txtSecAddrBldg" style="WIDTH: 262px; HEIGHT: 20px" tabIndex="7"
									type="text" maxLength="30" size="38" name="txtSecAddrBldg" runat="server"></TD>
							<TD colSpan="2"><INPUT class="InputText" id="txtThrdAddrBldg" style="WIDTH: 262px; HEIGHT: 20px" tabIndex="22"
									type="text" maxLength="30" size="38" name="txtThrdAddrBldg" runat="server"></TD>
						</TR>
						<TR>
							<TD>Street/Area</TD>
							<TD colSpan="3"><INPUT class="InputText" id="txtSecAddrStreet" style="WIDTH: 262px; HEIGHT: 20px" tabIndex="8"
									type="text" maxLength="30" size="38" name="txtSecAddrStreet" runat="server"></TD>
							<TD colSpan="2"><INPUT class="InputText" id="txtThrdAddrStreet" style="WIDTH: 262px; HEIGHT: 20px" tabIndex="23"
									type="text" maxLength="30" size="38" name="txtThrdAddrStreet" runat="server"></TD>
						</TR>
						<TR>
							<TD>Locality</TD>
							<TD colSpan="3"><INPUT class="InputText" id="txtSecAddrLocality" style="WIDTH: 262px; HEIGHT: 20px" tabIndex="9"
									type="text" maxLength="30" size="38" name="txtSecAddrLocality" runat="server"></TD>
							<TD colSpan="2"><INPUT class="InputText" id="txtThrdAddrLocality" style="WIDTH: 262px; HEIGHT: 20px" tabIndex="24"
									type="text" maxLength="30" size="38" name="txtThrdAddrLocality" runat="server"></TD>
						</TR>
						<TR>
							<TD>City</TD>
							<TD colSpan="3"><INPUT class="InputText" id="txtSecAddrCity" style="WIDTH: 128px; HEIGHT: 20px" tabIndex="10"
									type="text" maxLength="25" size="16" name="txtSecAddrCity" runat="server">&nbsp;PIN
								<INPUT class="InputText" id="txtSecAddrPin" style="WIDTH: 94px; HEIGHT: 20px" tabIndex="11"
									type="text" maxLength="6" size="10" name="txtSecAddrPin" runat="server"></TD>
							<TD colSpan="2"><INPUT class="InputText" id="txtThrdAddrCity" style="WIDTH: 128px; HEIGHT: 20px" tabIndex="25"
									type="text" maxLength="25" size="16" name="txtThrdAddrCity" runat="server">&nbsp;PIN
								<INPUT class="InputText" id="txtThrdAddrPin" style="WIDTH: 94px; HEIGHT: 20px" tabIndex="26"
									type="text" maxLength="6" size="10" name="txtThrdAddrPin" runat="server"></TD>
						</TR>
						<TR>
							<TD>Phone</TD>
							<TD colSpan="3"><INPUT class="InputText" id="txtSecAddrPhone" style="WIDTH: 141px; HEIGHT: 20px" tabIndex="12"
									type="text" maxLength="24" size="18" name="txtSecAddrPhone" runat="server"></TD>
							<TD colSpan="2"><INPUT class="InputText" id="txtThrdAddrPhone" style="WIDTH: 141px; HEIGHT: 20px" tabIndex="27"
									type="text" maxLength="24" size="18" name="txtThrdAddrPhone" runat="server"></TD>
						</TR>
						<TR>
							<TD>EMail Id</TD>
							<TD colSpan="3"><INPUT class="InputText" id="txtSecAddrEmail" style="WIDTH: 141px; HEIGHT: 20px" tabIndex="13"
									type="text" maxLength="24" size="18" name="txtSecAddrEmail" runat="server"></TD>
							<TD colSpan="2"><INPUT class="InputText" id="txtThrdAddrEmail" style="WIDTH: 141px; HEIGHT: 20px" tabIndex="28"
									type="text" maxLength="24" size="18" name="txtThrdAddrEmail" runat="server"></TD>
						</TR>
						<TR>
							<TD>PAN/GIR</TD>
							<TD colSpan="3"><INPUT class="InputText" id="txtSecHldrPAN" style="WIDTH: 99px; HEIGHT: 20px" tabIndex="14"
									type="text" maxLength="10" size="11" name="txtSecHldrPAN" runat="server"></TD>
							<TD colSpan="2"><INPUT class="InputText" id="txtTrdHldrPAN" style="WIDTH: 99px; HEIGHT: 20px" tabIndex="29"
									type="text" maxLength="10" size="11" runat="server"></TD>
						</TR>
						<TR>
							<TD>Circle/Ward</TD>
							<TD colSpan="3"><INPUT class="InputText" id="txtSecHldrCW" style="WIDTH: 99px; HEIGHT: 20px" tabIndex="15"
									type="text" maxLength="15" size="11" name="txtSecHldrCW" runat="server"></TD>
							<TD colSpan="2"><INPUT class="InputText" id="txtTrdHldrCW" style="WIDTH: 99px; HEIGHT: 20px" tabIndex="30"
									type="text" maxLength="15" size="11" name="Text40" runat="server"></TD>
						</TR>
						<TR>
							<TD></TD>
							<TD colSpan="2"><STRONG>Nominee/Guardian&nbsp;Details</STRONG></TD>
							<TD></TD>
							<TD></TD>
							<TD></TD>
						</TR>
						<TR>
							<TD></TD>
							<TD colSpan="5"><INPUT id="optNominee" onclick="optNomineeGuardian_onclick()" tabIndex="3" type="radio"
									CHECKED value="Radio1" name="optNGDetails" runat="server">Nominee <INPUT id="optGuardian" onclick="optNomineeGuardian_onclick()" tabIndex="3" type="radio"
									value="Radio2" name="optNGDetails" runat="server">Guardian <INPUT id="optNGNone" onclick="optNomineeGuardian_onclick()" tabIndex="3" type="radio"
									value="Radio3" name="optNGDetails" runat="server">&nbsp;None <INPUT class="inputButton" id="cmdNomineeChange" style="DISPLAY: none; WIDTH: 90px; HEIGHT: 20px"
									onclick="cmdNomineeChange_onclick()" tabIndex="3" type="button" value="Change" name="cmdNomineeChange" runat="server">
								<INPUT class="inputButton" id="cmdNomineeDone" style="DISPLAY: none; WIDTH: 90px; HEIGHT: 20px"
									onclick="cmdNomineeDone_onclick()" tabIndex="3" type="button" value="Done" name="cmdNomineeDone"
									runat="server"> <INPUT class="inputButton" id="cmdNomineeCancel" style="DISPLAY: none; WIDTH: 90px; HEIGHT: 20px"
									onclick="cmdNomineeCancel_onclick()" tabIndex="3" type="button" value="Cancel" name="cmdNomineeCancel"
									runat="server"> &nbsp;&nbsp;</TD>
						</TR>
						<TR>
							<TD vAlign="top" colSpan="4">
								<TABLE id="pnlNGDetails" cellSpacing="1" cellPadding="1" width="100%" border="0">
									<TR>
										<TD><INPUT id="txtAcctType" style="WIDTH: 16px; HEIGHT: 19px" type="text" size="1" name="txtAcctType"
												runat="server"></TD>
										<TD colSpan="2"><INPUT id="chkNGAddress" onclick="chkNGAddress_onclick()" tabIndex="4" type="checkbox"
												name="chkNGAddress" runat="server">&nbsp;&nbsp;Same as address</TD>
									</TR>
									<TR>
										<TD>First Name</TD>
										<TD colSpan="2"><INPUT class="InputText" id="txtNGFrtName" onblur="NameTxtOnChange(this);" style="WIDTH: 262px; HEIGHT: 20px"
												tabIndex="4" type="text" maxLength="100" size="38" name="txtNGFrtName" runat="server">&nbsp;<font color="red">*</font></TD>
									</TR>
									<TR>
										<TD>Mid Name</TD>
										<TD colSpan="2"><INPUT class="InputText" id="txtNGMidName" onblur="NameTxtOnChange(this);" style="WIDTH: 262px; HEIGHT: 20px"
												tabIndex="4" type="text" maxLength="20" size="38" name="txtNGMidName" runat="server"></TD>
									</TR>
									<TR>
										<TD>Last Name</TD>
										<TD colSpan="2"><INPUT class="InputText" id="txtNGLstName" onblur="NameTxtOnChange(this);" style="WIDTH: 262px; HEIGHT: 20px"
												tabIndex="4" type="text" maxLength="20" size="38" name="txtNGLstName" runat="server">&nbsp;<font color="red">*</font></TD>
									</TR>
									<TR>
										<TD>Building</TD>
										<TD colSpan="2"><INPUT class="InputText" id="txtNGAdd1" style="WIDTH: 262px; HEIGHT: 20px" tabIndex="4"
												type="text" maxLength="20" size="38" name="txtNGAdd1" runat="server">&nbsp;<font color="red">*</font></TD>
									</TR>
									<TR>
										<TD>Street</TD>
										<TD colSpan="2"><INPUT class="InputText" id="txtNGAdd2" style="WIDTH: 262px; HEIGHT: 20px" tabIndex="4"
												type="text" maxLength="30" size="38" name="txtNGAdd2" runat="server">&nbsp;</TD>
									</TR>
									<TR>
										<TD>Area/Locality</TD>
										<TD colSpan="2"><INPUT class="InputText" id="txtNGAdd3" style="WIDTH: 262px; HEIGHT: 20px" tabIndex="4"
												type="text" maxLength="30" size="38" name="txtNGAdd3" runat="server">&nbsp;</TD>
									</TR>
									<TR>
										<TD>City</TD>
										<TD><INPUT class="InputText" id="txtNGCity" style="WIDTH: 128px; HEIGHT: 20px" tabIndex="4"
												type="text" maxLength="25" size="16" name="txtNGCity" runat="server">&nbsp;<font color="red">*</font></TD>
										<TD>PIN&nbsp;&nbsp;&nbsp;&nbsp; <INPUT class="InputText" id="txtNGPIN" style="WIDTH: 94px; HEIGHT: 20px" tabIndex="4" type="text"
												maxLength="6" size="10" name="txtNGPIN" runat="server">&nbsp;<FONT color="red">*</FONT></TD>
									</TR>
									<TR>
										<TD>State</TD>
										<TD><INPUT class="InputText" id="txtNGState" style="WIDTH: 128px; HEIGHT: 20px" tabIndex="4"
												type="text" maxLength="25" size="16" name="Text45" runat="server">&nbsp;<FONT color="red">*</FONT></TD>
										<TD></TD>
									</TR>
									<TR>
										<TD>Country</TD>
										<TD><INPUT class="InputText" id="txtNGCountry" style="WIDTH: 128px; HEIGHT: 20px" tabIndex="4"
												type="text" maxLength="25" size="16" name="txtNGCountry" runat="server">&nbsp;<FONT color="red">*</FONT></TD>
										<TD></TD>
									</TR>
									<TR>
										<TD>Phone
										</TD>
										<TD colSpan="2"><SELECT id="lstNGPhnInd" style="WIDTH: 97px" tabIndex="4" name="lstNGPhnInd" runat="server"></SELECT>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
											<INPUT class="InputText" id="txtNGPhone" style="WIDTH: 141px; HEIGHT: 20px" tabIndex="4"
												type="text" maxLength="24" size="18" name="txtNGPhone" runat="server"></TD>
									</TR>
									<TR>
										<TD>Fax</TD>
										<TD><INPUT class="InputText" id="txtNGFax" style="WIDTH: 99px; HEIGHT: 20px" tabIndex="4" type="text"
												maxLength="24" size="11" name="txtNGFax" runat="server"></TD>
										<TD></TD>
									</TR>
								</TABLE>
							</TD>
							<TD vAlign="top" colSpan="3" rowSpan="12">
								<TABLE id="pnlNominee" cellSpacing="1" cellPadding="1" width="300" border="0" runat="server">
									<TR>
										<TD>Relationship
										</TD>
										<TD><SELECT language="javascript" id="lstNomineeRelation" style="WIDTH: 125px" tabIndex="5"
												onchange="return lstNomineeRelation_onchange()" name="lstNomineeRelation" runat="server"></SELECT></TD>
									</TR>
									<TR>
										<TD>Is Minor</TD>
										<TD><INPUT id="chkNomineeIsMinor" onclick="chkMinor_onclick(this.checked)" tabIndex="5" type="checkbox"
												CHECKED name="chkIsMinor" runat="server">&nbsp;&nbsp; DOB&nbsp; <INPUT class="InputText" id="txtNomineeDOB" style="WIDTH: 85px; HEIGHT: 20px" tabIndex="5"
												type="text" maxLength="10" size="8" value="dd/mm/yyyy" name="txtNomineeDOB" runat="server"></TD>
									</TR>
									<TR>
										<TD vAlign="top" align="left" colSpan="2">
											<TABLE id="pnlMinorNomineeGuardianDetails" style="DISPLAY: none" width="360">
												<TR>
													<TD align="left" colSpan="2"><STRONG>Minor Nominee's Guardian Details</STRONG></TD>
												</TR>
												<TR>
													<TD style="HEIGHT: 20px" align="left">First&nbsp;Name</TD>
													<TD style="HEIGHT: 20px" align="left"><asp:textbox id="txtMinorNomGrdName" tabIndex="29" runat="server" MaxLength="100" Height="20px"
															Width="250px" CssClass="InputText" Columns="45"></asp:textbox><FONT color="red">*</FONT></TD>
												</TR>
												<TR>
													<TD style="HEIGHT: 20px" align="left">Mid Name</TD>
													<TD style="HEIGHT: 20px" align="left"><asp:textbox id="txtMinorNomGrdMiddleName" tabIndex="29" runat="server" MaxLength="20" Height="20px"
															Width="250px" CssClass="InputText" Columns="45"></asp:textbox></TD>
												</TR>
												<TR>
													<TD style="HEIGHT: 20px" align="left">Last Name</TD>
													<TD style="HEIGHT: 20px" align="left"><asp:textbox id="txtMinorNomGrdLastName" tabIndex="29" runat="server" MaxLength="20" Height="20px"
															Width="250px" CssClass="InputText" Columns="45"></asp:textbox><FONT color="red">*</FONT></TD>
												</TR>
												<TR>
													<TD style="HEIGHT: 18px" align="left">Address/Bldg</TD>
													<TD style="HEIGHT: 18px" align="left"><asp:textbox id="txtMinorNomGrdAdd1" tabIndex="30" runat="server" MaxLength="30" Height="20px"
															Width="250px" CssClass="InputText" Columns="35"></asp:textbox><FONT color="red">*</FONT></TD>
												</TR>
												<TR>
													<TD style="HEIGHT: 16px" align="left">Street/Area</TD>
													<TD style="HEIGHT: 16px" align="left"><asp:textbox id="txtMinorNomGrdAdd2" tabIndex="31" runat="server" MaxLength="30" Height="20px"
															Width="250px" CssClass="InputText" Columns="35"></asp:textbox></TD>
												</TR>
												<TR>
													<TD style="HEIGHT: 23px" align="left">Locality</TD>
													<TD style="HEIGHT: 23px" align="left"><asp:textbox id="txtMinorNomGrdAdd3" tabIndex="32" runat="server" MaxLength="30" Height="20px"
															Width="250px" CssClass="InputText" Columns="35"></asp:textbox></TD>
												</TR>
												<TR>
													<TD style="HEIGHT: 14px" align="left">City</TD>
													<TD style="HEIGHT: 14px" align="left"><asp:textbox id="txtMinorNomGrdAdd4" tabIndex="33" runat="server" MaxLength="25" Height="20px"
															Width="128px" CssClass="inputText" Columns="35"></asp:textbox><FONT color="#ff0000">*
														</FONT>PIN&nbsp;
														<asp:textbox id="txtMinorNomGrdPIN" tabIndex="34" runat="server" MaxLength="7" Height="20px"
															Width="72px" CssClass="InputText" Columns="6"></asp:textbox><FONT color="#ff0000">*</FONT></TD>
												</TR>
												<TR>
													<TD align="left">State</TD>
													<TD align="left"><FONT color="red"><INPUT class="InputText" id="txtMinorNomGrdState" style="WIDTH: 128px; HEIGHT: 20px" tabIndex="34"
																type="text" maxLength="25" size="16" name="Text45" runat="server"><FONT color="red">*</FONT></FONT></TD>
												</TR>
												<TR>
													<TD align="left">Country</TD>
													<TD align="left"><INPUT class="InputText" id="txtMinorNomGrdCountry" style="WIDTH: 128px; HEIGHT: 20px"
															tabIndex="34" type="text" maxLength="25" size="16" name="txtNGCountry" runat="server"><FONT color="red">*</FONT></TD>
												</TR>
												<TR>
													<TD align="left"></TD>
													<TD align="left"></TD>
												</TR>
											</TABLE>
										</TD>
									</TR>
								</TABLE>
								<TABLE id="pnlGuardian" style="WIDTH: 304px" cellSpacing="1" cellPadding="1" width="304"
									border="0" runat="server">
									<TR>
										<TD>Alt Phone &nbsp;</TD>
										<TD><SELECT id="lstGrdAltPhnInd" style="WIDTH: 53px" tabIndex="5" runat="server"></SELECT>&nbsp;
											<INPUT class="InputText" id="txtGrdAltPhn" style="WIDTH: 124px; HEIGHT: 20px" tabIndex="5"
												type="text" maxLength="24" size="15" name="Text48" runat="server"></TD>
									</TR>
									<TR>
										<TD>IT Circle/Ward</TD>
										<TD><INPUT class="InputText" id="txtGrdITWard" style="WIDTH: 99px; HEIGHT: 20px" tabIndex="5"
												type="text" maxLength="15" size="11" name="Text66" runat="server"></TD>
									</TR>
									<TR>
										<TD>PAN/GIR</TD>
										<TD><INPUT class="InputText" id="txtGrdPAN" style="WIDTH: 99px; HEIGHT: 20px" tabIndex="5"
												type="text" maxLength="25" size="11" name="Text66" runat="server"></TD>
									</TR>
									<TR>
										<TD style="HEIGHT: 16px">User Text 1</TD>
										<TD style="HEIGHT: 16px"><INPUT class="InputText" id="txtGrdUsrTxt1" style="WIDTH: 198px; HEIGHT: 20px" tabIndex="5"
												type="text" maxLength="50" size="27" name="Text67" runat="server"></TD>
									</TR>
									<TR>
										<TD style="HEIGHT: 16px">User Text 2</TD>
										<TD style="HEIGHT: 16px"><INPUT class="InputText" id="txtGrdUsrTxt2" style="WIDTH: 198px; HEIGHT: 20px" tabIndex="5"
												type="text" maxLength="50" size="27" name="Text67" runat="server"></TD>
									</TR>
									<TR>
										<TD>User Text 3</TD>
										<TD><INPUT class="InputText" id="txtGrdUsrTxt3" style="WIDTH: 198px; HEIGHT: 20px" tabIndex="5"
												type="text" maxLength="9" size="27" name="Text67" runat="server"></TD>
									</TR>
								</TABLE>
							</TD>
							<TD></TD>
						</TR>
					</TABLE> <!-- Addresses -->
					<TABLE id="tabContent" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; BORDER-BOTTOM: 1px solid"
						cellSpacing="0" cellPadding="0" width="95%" border="0" runat="server">
						<TR>
							<TD class="clsTab" id="LocalAddress" style="CURSOR: hand" onclick="Tab_onclick(true,false,false);this.blur();setFocusOnControl(txtNRILAddress1)"
								align="center" width="15%" colSpan="2">Permanent&nbsp;Address<STRONG> </STRONG>
							</TD>
							<TD class="clsTab" id="CorrespondanceAddress" style="DISPLAY: none; CURSOR: hand" onclick="Tab_onclick(false,true,false);this.blur();chkCorrAddress_focus();"
								align="center" width="15%" colSpan="2">Correspondance Address
							</TD>
							<TD class="clsTab" id="ForeignAddress" style="CURSOR: hand" onclick="Tab_onclick(false,false,true);this.blur();setFocusOnControl(txtNRIFAddress1)"
								align="center" width="20%" colSpan="2">&nbsp;Foreign Address</TD>
						</TR>
						<TR>
							<TD align="center" width="15%" colSpan="6"></TD>
						</TR>
						<TR>
							<TD align="center" width="15%" colSpan="6">
								<TABLE id="pnlNRILocalAddess" cellSpacing="1" cellPadding="1" width="100%" border="0" runat="server">
									<TR>
										<TD></TD>
										<TD style="WIDTH: 285px"><STRONG>Permanent Address&nbsp;<INPUT id="chkPermanentAddr" onclick="chkPermanentAddr_onclick();" tabIndex="5" type="checkbox"
													name="chkPermanentAddr" runat="server">&nbsp;</STRONG>Same as Address</TD>
										<TD>&nbsp;</TD>
										<TD></TD>
									</TR>
									<TR>
										<TD>Building</TD>
										<TD style="WIDTH: 285px"><INPUT class="InputText" id="txtNRILAddress1" style="WIDTH: 262px; HEIGHT: 20px" tabIndex="1"
												type="text" maxLength="35" size="38" name="Text60" runat="server"><FONT color="red">*
											</FONT>
										</TD>
										<TD>Pri Phone
										</TD>
										<TD><SELECT id="lstNRILPhnInd" style="WIDTH: 53px" tabIndex="2" runat="server"></SELECT>&nbsp;
											<INPUT class="InputText" id="txtNRILPhone" style="WIDTH: 121px; HEIGHT: 20px" tabIndex="2"
												type="text" maxLength="24" size="14" name="Text51" runat="server"></TD>
									</TR>
									<TR>
										<TD>Street</TD>
										<TD style="WIDTH: 285px"><INPUT class="InputText" id="txtNRILAddress2" style="WIDTH: 262px; HEIGHT: 20px" tabIndex="1"
												type="text" maxLength="35" size="38" name="Text61" runat="server"></TD>
										<TD>Alt Phone</TD>
										<TD><SELECT id="lstNRILAltPhnInd" style="WIDTH: 53px" tabIndex="2" runat="server"></SELECT>&nbsp;
											<INPUT class="InputText" id="txtNRILAltPhone" style="WIDTH: 120px; HEIGHT: 20px" tabIndex="2"
												type="text" maxLength="24" size="14" name="Text52" runat="server"></TD>
									</TR>
									<TR>
										<TD>Area/Locality</TD>
										<TD style="WIDTH: 285px"><INPUT class="InputText" id="txtNRILAddress3" style="WIDTH: 262px; HEIGHT: 20px" tabIndex="1"
												type="text" maxLength="35" size="38" name="Text62" runat="server"></TD>
										<TD>Fax</TD>
										<TD><INPUT class="InputText" id="txtNRILFax" style="WIDTH: 99px; HEIGHT: 20px" tabIndex="2"
												type="text" maxLength="24" size="11" name="Text63" runat="server"></TD>
									</TR>
									<TR>
										<TD>City</TD>
										<TD style="WIDTH: 285px"><INPUT class="InputText" id="txtNRILCity" style="WIDTH: 131px; HEIGHT: 20px" tabIndex="1"
												type="text" maxLength="25" size="16" name="Text69" runat="server"><FONT color="red">*</FONT>PIN
											<INPUT class="InputText" id="txtNRILPin" style="WIDTH: 99px; HEIGHT: 20px" tabIndex="1"
												type="text" maxLength="6" size="11" name="Text71" runat="server"><FONT color="red">*</FONT></TD>
										<TD>User Txt 1</TD>
										<TD><INPUT class="InputText" id="txtNRILUsrTxt1" style="WIDTH: 198px; HEIGHT: 20px" tabIndex="2"
												type="text" maxLength="50" size="27" name="Text67" runat="server"></TD>
									</TR>
									<TR>
										<TD>State</TD>
										<TD style="WIDTH: 285px"><INPUT class="InputText" id="txtNRILState" style="WIDTH: 131px; HEIGHT: 20px" tabIndex="1"
												type="text" maxLength="25" size="16" name="Text70" runat="server"><FONT color="red">*</FONT></TD>
										<TD>User Txt 2</TD>
										<TD><INPUT class="InputText" id="txtNRILUsrTxt2" style="WIDTH: 198px; HEIGHT: 20px" tabIndex="2"
												type="text" maxLength="50" size="27" name="Text73" runat="server"></TD>
									</TR>
									<TR>
										<TD>Country</TD>
										<TD style="WIDTH: 285px"><INPUT class="InputText" id="txtNRILCountry" style="WIDTH: 99px; HEIGHT: 20px" tabIndex="1"
												type="text" maxLength="25" size="11" name="Text72" runat="server"><FONT color="red">*</FONT></TD>
										<TD>User Txt 3</TD>
										<TD><INPUT class="InputText" id="txtNRILUsrTxt3" style="WIDTH: 198px; HEIGHT: 20px" tabIndex="2"
												type="text" maxLength="9" size="27" name="Text73" runat="server"></TD>
									</TR>
								</TABLE>
							</TD>
						</TR>
						<TR>
							<TD align="center" width="15%" colSpan="6">
								<TABLE id="pnlNRIFrgnAddress" cellSpacing="1" cellPadding="1" width="100%" border="0" runat="server">
									<TR>
										<TD></TD>
										<TD><STRONG>Foreign Address </STRONG>
										</TD>
										<TD></TD>
										<TD></TD>
									</TR>
									<TR>
										<TD>Building&nbsp;</TD>
										<TD><INPUT class="InputText" id="txtNRIFAddress1" style="WIDTH: 262px; HEIGHT: 20px" tabIndex="3"
												type="text" maxLength="30" size="38" name="Text60" runat="server"><FONT color="red">*</FONT></TD>
										<TD>Pri Phone
										</TD>
										<TD><SELECT id="lstNRIFPhoneInd" style="WIDTH: 53px" tabIndex="4" runat="server"></SELECT>
											<INPUT class="InputText" id="txtNRIFPhone" style="WIDTH: 99px; HEIGHT: 20px" tabIndex="4"
												type="text" maxLength="24" size="11" name="Text51" runat="server"></TD>
									</TR>
									<TR>
										<TD>Street</TD>
										<TD><INPUT class="InputText" id="txtNRIFAddress2" style="WIDTH: 262px; HEIGHT: 20px" tabIndex="3"
												type="text" maxLength="30" size="38" name="Text61" runat="server"></TD>
										<TD>Alt Phone</TD>
										<TD><SELECT id="lstNRIFAltPhoneInd" style="WIDTH: 53px" tabIndex="4" runat="server"></SELECT>
											<INPUT class="InputText" id="txtNRIFAltPhone" style="WIDTH: 99px; HEIGHT: 20px" tabIndex="4"
												type="text" maxLength="24" size="11" name="Text52" runat="server"></TD>
									</TR>
									<TR>
										<TD>Area/Locality</TD>
										<TD><INPUT class="InputText" id="txtNRIFAddress3" style="WIDTH: 262px; HEIGHT: 20px" tabIndex="3"
												type="text" maxLength="30" size="38" name="Text62" runat="server"></TD>
										<TD>Fax</TD>
										<TD><INPUT class="InputText" id="txtNRIFFax" style="WIDTH: 99px; HEIGHT: 20px" tabIndex="4"
												type="text" maxLength="24" size="11" name="Text63" runat="server"></TD>
									</TR>
									<TR>
										<TD>City</TD>
										<TD><INPUT class="InputText" id="txtNRIFCity" style="WIDTH: 133px; HEIGHT: 20px" tabIndex="3"
												type="text" maxLength="25" size="16" name="Text69" runat="server"><FONT color="red">*</FONT>PIN
											<INPUT class="InputText" id="txtNRIFPIN" style="WIDTH: 99px; HEIGHT: 20px" tabIndex="3"
												type="text" maxLength="6" size="11" name="Text71" runat="server"><FONT color="red">*</FONT></TD>
										<TD>User Txt 1</TD>
										<TD><INPUT class="InputText" id="txtNRIFUserTxt1" style="WIDTH: 198px; HEIGHT: 20px" tabIndex="4"
												type="text" maxLength="50" size="27" name="Text67" runat="server"></TD>
									</TR>
									<TR>
										<TD>State</TD>
										<TD><INPUT class="InputText" id="txtNRIFState" style="WIDTH: 132px; HEIGHT: 20px" tabIndex="3"
												type="text" maxLength="25" size="16" name="Text70" runat="server"></TD>
										<TD>User Txt 2</TD>
										<TD><INPUT class="InputText" id="txtNRIFUserTxt2" style="WIDTH: 198px; HEIGHT: 20px" tabIndex="4"
												type="text" maxLength="50" size="27" name="Text73" runat="server"></TD>
									</TR>
									<TR>
										<TD>Country</TD>
										<TD><INPUT class="InputText" id="txtNRIFCountry" style="WIDTH: 132px; HEIGHT: 20px" tabIndex="3"
												type="text" maxLength="25" size="16" name="Text72" runat="server"><FONT color="red">*</FONT></TD>
										<TD>User Txt 3</TD>
										<TD><INPUT class="InputText" id="txtNRIFUserTxt3" style="WIDTH: 198px; HEIGHT: 20px" tabIndex="1"
												type="text" maxLength="9" size="27" name="Text67" runat="server"></TD>
									</TR>
								</TABLE>
								<TABLE id="pnlCrrAddress" style="DISPLAY: none" cellSpacing="1" cellPadding="1" width="100%"
									border="0">
									<TR>
										<TD></TD>
										<TD><STRONG>Correspondance Address</STRONG></TD>
										<TD><INPUT id="chkCorrAddress" onclick="chkCorrAddress_onclick()" tabIndex="5" type="checkbox"
												name="chkCorrAddress" runat="server"></TD>
										<TD>Same as Address</TD>
									</TR>
									<TR>
										<TD>Contact Person</TD>
										<TD><INPUT class="InputText" id="txtCCntPerson" onblur="NameTxtOnChange(this);" style="WIDTH: 262px; HEIGHT: 20px"
												tabIndex="5" type="text" maxLength="135" size="38" name="txtCCntPerson" runat="server"></TD>
										<TD></TD>
										<TD></TD>
									</TR>
									<TR>
										<TD>Building</TD>
										<TD><INPUT class="InputText" id="txtCAddress1" style="WIDTH: 262px; HEIGHT: 20px" tabIndex="5"
												type="text" maxLength="35" size="38" name="Text60" runat="server"></TD>
										<TD>Phone&nbsp;
										</TD>
										<TD><INPUT class="InputText" id="txtCPhone" style="WIDTH: 142px; HEIGHT: 20px" tabIndex="6"
												type="text" maxLength="24" size="18" name="Text51" runat="server"></TD>
									</TR>
									<TR>
										<TD>Street</TD>
										<TD><INPUT class="InputText" id="txtCAddress2" style="WIDTH: 262px; HEIGHT: 20px" tabIndex="5"
												type="text" maxLength="35" size="38" name="Text61" runat="server"></TD>
										<TD>FAX</TD>
										<TD><INPUT class="InputText" id="txtCFAX" style="WIDTH: 143px; HEIGHT: 20px" tabIndex="6" type="text"
												maxLength="24" size="18" name="Text63" runat="server"></TD>
									</TR>
									<TR>
										<TD>Area/Locality</TD>
										<TD><INPUT class="InputText" id="txtCAddress3" style="WIDTH: 262px; HEIGHT: 20px" tabIndex="5"
												type="text" maxLength="35" size="38" name="Text62" runat="server"></TD>
										<TD>E mail</TD>
										<TD><INPUT class="InputText" id="txtCeMail" style="WIDTH: 192px; HEIGHT: 20px" tabIndex="6"
												type="text" maxLength="24" size="26" name="Text74" runat="server"></TD>
									</TR>
									<TR>
										<TD>City</TD>
										<TD><INPUT class="InputText" id="txtCAddress4" style="WIDTH: 262px; HEIGHT: 20px" tabIndex="5"
												type="text" maxLength="35" size="38" name="Text62" runat="server"></TD>
										<TD></TD>
										<TD></TD>
									</TR>
									<TR>
										<TD>Pin</TD>
										<TD><INPUT class="InputText" id="txtCPIN" style="WIDTH: 99px; HEIGHT: 20px" tabIndex="5" type="text"
												maxLength="6" size="11" name="Text71" runat="server"></TD>
										<TD></TD>
										<TD></TD>
									</TR>
								</TABLE>
							</TD>
						</TR>
					</TABLE> <!-- Financial details -->
					<TABLE id="tabContent" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; BORDER-BOTTOM: 1px solid"
						cellSpacing="0" cellPadding="0" width="95%" border="0">
						<TR>
							<TD width="15%">&nbsp;</TD>
							<TD width="35%">&nbsp;</TD>
							<TD width="20%">&nbsp;</TD>
							<TD width="30%">&nbsp;</TD>
						</TR>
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
							<TD colSpan="2"><INPUT class="inputtext" id="txtBankName" style="WIDTH: 262px; HEIGHT: 20px" tabIndex="1"
									readOnly type="text" size="38" name="txtBankName" runat="server">&nbsp; <INPUT class="InputButton" id="cmdBankSearch" style="WIDTH: 20px; HEIGHT: 20px" onclick="CDSLBankSearch()"
									tabIndex="1" type="button" value="..." name="cmdBankSearch" runat="server">&nbsp;&nbsp;<FONT color="red">*</FONT></TD>
							<TD><INPUT class="InputText" id="txtBankCode" style="WIDTH: 96px; HEIGHT: 20px" tabIndex="2"
									type="text" maxLength="9" size="10" name="txtBankCode" runat="server"></TD>
						</TR>
						<TR>
							<TD>Acct No</TD>
							<TD><INPUT class="InputText" id="txtBankAcctNo" style="WIDTH: 145px; HEIGHT: 20px" tabIndex="1"
									type="text" maxLength="20" size="18" name="txtBankAcctNo" runat="server">&nbsp;<FONT color="red">*</FONT></TD>
							<TD>Acct Type</TD>
							<TD><SELECT id="lstBankAcctType" style="WIDTH: 125px" tabIndex="2" name="lstBankAcctType" runat="server"></SELECT></TD>
						</TR>
						<TR>
							<TD></TD>
							<TD></TD>
							<TD>Currency</TD>
							<TD><SELECT id="lstBankCurrency" style="WIDTH: 125px" tabIndex="2" name="lstBankCurrency" runat="server"></SELECT></TD>
						</TR>
						<TR>
							<TD colSpan="3"><strong>Dividend Bank</strong> &nbsp;&nbsp;&nbsp;&nbsp; ECS ?<INPUT id="chkDivBankECS" onclick="chkDivBankECS_onClick()" tabIndex="3" type="checkbox"
									CHECKED name="Checkbox2" runat="server">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
								<INPUT id="chkCopyFinBnkDetails" onclick="chkCopyFinBnkDetails_onclick()" type="checkbox"
									name="chkCopyFinBnkDetails" runat="server"> Same&nbsp;as Financial details 
								Bank&nbsp;</TD>
							<TD></TD>
						</TR>
						<TR>
							<TD>Div Bank</TD>
							<TD colSpan="2"><INPUT class="inputtext" id="txtDivBankName" style="WIDTH: 262px; HEIGHT: 20px" tabIndex="3"
									readOnly type="text" size="38" name="Text75" runat="server">&nbsp; <INPUT class="InputButton" id="cmdDivBankSearch" style="WIDTH: 20px; HEIGHT: 20px" onclick="CDSLBankSearch()"
									type="button" value="..." name="cmdDivBankSearch" runat="server">&nbsp;<FONT color="red">*</FONT></TD>
							<TD><INPUT class="InputText" id="txtDivBankCode" style="WIDTH: 96px; HEIGHT: 20px" tabIndex="4"
									type="text" maxLength="9" size="11" name="txtDivBankCode" runat="server">&nbsp;<FONT color="red">*</FONT></TD>
						</TR>
						<TR>
							<TD>Acct No</TD>
							<TD><INPUT class="InputText" id="txtDivBankAccntNo" style="WIDTH: 145px; HEIGHT: 20px" tabIndex="3"
									type="text" maxLength="20" size="19" name="Text76" runat="server">&nbsp;<FONT color="red">*</FONT></TD>
							<TD>Acct type</TD>
							<TD><SELECT id="lstDivBankAcctType" style="WIDTH: 125px" tabIndex="4" name="Select13" runat="server"></SELECT>&nbsp;<FONT color="red">*</FONT></TD>
						</TR>
						<TR>
							<TD style="HEIGHT: 21px"></TD>
							<TD style="HEIGHT: 21px"></TD>
							<TD style="HEIGHT: 21px">Currency</TD>
							<TD style="HEIGHT: 21px"><SELECT id="lstDivBankCurrency" style="WIDTH: 125px" tabIndex="4" name="lstDivBankCurrency"
									runat="server"></SELECT>&nbsp;<FONT color="red">*</FONT>&nbsp;</TD>
						</TR>
						<TR>
							<TD><STRONG>Misc</STRONG></TD>
							<TD></TD>
							<TD></TD>
							<TD></TD>
						</TR>
						<TR>
							<TD>1st Holder PAN</TD>
							<TD><INPUT class="InputText" id="txtHldrPAN" style="WIDTH: 99px; HEIGHT: 20px" tabIndex="5"
									type="text" maxLength="25" size="11" name="Text77" runat="server">&nbsp;<FONT color="red">*</FONT></TD>
							<TD>Tax deduct status</TD>
							<TD><SELECT id="lstHldrTaxDedStat" style="WIDTH: 125px" tabIndex="6" name="Select11" runat="server"></SELECT></TD>
						</TR>
						<TR>
							<TD>IT Circle/Ward</TD>
							<TD><INPUT class="InputText" id="txtHldrITCrclPAN" style="WIDTH: 99px; HEIGHT: 20px" tabIndex="5"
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
							<TD><INPUT class="InputText" id="txtHldrRBIRefNo" style="WIDTH: 99px; HEIGHT: 20px" tabIndex="7"
									type="text" maxLength="30" size="11" name="Text79" runat="server"></TD>
							<TD>RBI Approval Date</TD>
							<TD><INPUT class="InputText" id="txtHldrRBIAppDate" style="WIDTH: 85px; HEIGHT: 20px" tabIndex="7"
									type="text" maxLength="10" size="8" value="dd/mm/yyyy" name="Text80" runat="server"></TD>
						</TR>
						<TR>
							<TD><STRONG>For Foreigner</STRONG></TD>
							<TD></TD>
							<TD></TD>
							<TD></TD>
						</TR>
						<TR>
							<TD>SEBI Reg No</TD>
							<TD><INPUT class="InputText" id="txtHldrSEBIRegNo" style="WIDTH: 85px; HEIGHT: 20px" tabIndex="8"
									type="text" maxLength="24" size="8" name="txtSEBIRegDate" runat="server"></TD>
							<TD></TD>
							<TD></TD>
						</TR>
					</TABLE>
					<TABLE id="tabContent" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; BORDER-BOTTOM: 1px solid"
						cellSpacing="0" cellPadding="0" width="95%" border="0">
						<TR>
							<TD width="20%"></TD>
							<TD width="40%"></TD>
							<TD width="20%"></TD>
							<TD width="20%"></TD>
						</TR>
						<TR>
							<TD colSpan="2"><STRONG>&nbsp;POA Details</STRONG></TD>
							<TD></TD>
							<TD></TD>
						</TR>
						<TR>
							<TD colSpan="2"><STRONG><INPUT id="optPOAGPA" tabIndex="1" type="radio" value="Radio2" name="optGPABPA" runat="server"></STRONG>Genral 
								POA <INPUT id="optPOABPA" tabIndex="1" type="radio" CHECKED value="Radio1" name="optGPABPA"
									runat="server">Bank POA</TD>
							<TD colSpan="2">&nbsp; <INPUT id="chkPOAOperateAcct" tabIndex="1" type="checkbox" name="Checkbox1" runat="server">&nbsp;POA 
								to operate Account&nbsp;&nbsp;&nbsp;&nbsp;</TD>
						</TR>
						<TR>
							<TD>Effective From</TD>
							<TD><INPUT class="InputText" id="txtPOAFromDate" style="WIDTH: 85px; HEIGHT: 20px" tabIndex="1"
									type="text" maxLength="10" size="8" value="dd/mm/yyyy" name="txtPOAFromDate" runat="server">&nbsp;to
								<INPUT class="InputText" id="txtPOAToDate" style="WIDTH: 85px; HEIGHT: 20px" tabIndex="1"
									type="text" maxLength="10" size="8" value="dd/mm/yyyy" name="txtPOAToDate" runat="server">
							</TD>
							<TD>Setup&nbsp; Date</TD>
							<TD><INPUT class="InputText" id="txtPOASetUpdate" style="WIDTH: 85px; HEIGHT: 20px" tabIndex="2"
									type="text" maxLength="10" size="8" value="dd/mm/yyyy" name="txtPOAFromDate" runat="server"></TD>
						</TR>
						<TR>
							<TD>
								<P>Title &amp; Name&nbsp;</P>
							</TD>
							<TD><INPUT class="InputText" id="txtPOATitle" style="WIDTH: 41px; HEIGHT: 20px" tabIndex="1"
									type="text" maxLength="10" size="1" name="Text56" runat="server">&nbsp; <INPUT class="InputText" id="txtPOAFirstName" onblur="NameTxtOnChange(this);" style="WIDTH: 248px; HEIGHT: 20px"
									tabIndex="1" type="text" maxLength="100" size="36" name="Text55" runat="server"><INPUT class="InputButton" id="cmdPOASearch" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdPOASearch_onclick()"
									type="button" value="..." name="cmdPOASearch" runat="server"></TD>
							<TD>Primary Phone</TD>
							&nbsp;
							<TD><SELECT id="lstPOAPriPhInd" style="WIDTH: 53px" tabIndex="2" runat="server"></SELECT>&nbsp;
								<INPUT class="InputText" id="txtPOAPriPh" style="WIDTH: 119px; HEIGHT: 20px" tabIndex="2"
									type="text" maxLength="24" size="14" name="Text51" runat="server"></TD>
						</TR>
						<TR>
							<TD>Middle Name</TD>
							<TD><INPUT class="InputText" id="txtPOAMiddleName" onblur="NameTxtOnChange(this);" style="WIDTH: 262px; HEIGHT: 20px"
									tabIndex="1" type="text" maxLength="20" size="38" name="Text54" runat="server"></TD>
							<TD>Alt Phone</TD>
							<TD><SELECT id="lstPOAAltPhInd" style="WIDTH: 53px" tabIndex="2" runat="server"></SELECT>&nbsp;
								<INPUT class="InputText" id="txtPOAAltPh" style="WIDTH: 119px; HEIGHT: 20px" tabIndex="2"
									type="text" maxLength="24" size="14" name="Text51" runat="server"></TD>
						</TR>
						<TR>
							<TD>Last Name &amp; Suffix</TD>
							<TD><INPUT class="InputText" id="txtPOALastName" onblur="NameTxtOnChange(this);" style="WIDTH: 262px; HEIGHT: 20px"
									tabIndex="1" type="text" maxLength="20" size="38" name="Text57" runat="server">&nbsp;
								<INPUT class="InputText" id="txtPOASuffix" style="WIDTH: 52px; HEIGHT: 20px" tabIndex="1"
									type="text" maxLength="10" size="3" name="Text58" runat="server"></TD>
							<TD>Fax</TD>
							<TD><INPUT class="InputText" id="txtPOAFAX" style="WIDTH: 151px; HEIGHT: 20px" tabIndex="2"
									type="text" maxLength="24" size="19" runat="server"></TD>
						</TR>
						<TR>
							<TD>Father Husband Name</TD>
							<TD><INPUT class="InputText" id="txtPOAFHName" onblur="NameTxtOnChange(this);" style="WIDTH: 262px; HEIGHT: 20px"
									tabIndex="1" type="text" maxLength="50" size="38" name="Text57" runat="server"></TD>
							<TD>E mail</TD>
							<TD><INPUT class="InputText" id="txtPOAEmail" style="WIDTH: 152px; HEIGHT: 20px" tabIndex="2"
									type="text" maxLength="50" size="20" name="Text64" runat="server"></TD>
						</TR>
						<TR>
							<TD>Building</TD>
							<TD><INPUT class="InputText" id="txtPOAAddesss1" style="WIDTH: 262px; HEIGHT: 20px" tabIndex="1"
									type="text" maxLength="30" size="38" name="Text60" runat="server"></TD>
							<TD>PAN/GIR</TD>
							<TD><INPUT class="InputText" id="txtPOAPANGIR" style="WIDTH: 153px; HEIGHT: 20px" tabIndex="2"
									type="text" maxLength="25" size="20" name="Text66" runat="server"></TD>
						</TR>
						<TR>
							<TD>Street</TD>
							<TD><INPUT class="InputText" id="txtPOAAddesss2" style="WIDTH: 262px; HEIGHT: 20px" tabIndex="1"
									type="text" maxLength="30" size="38" name="Text60" runat="server"></TD>
							<TD>
								<P>IT Circle/Ward</P>
							</TD>
							<TD><INPUT class="InputText" id="txtPOAITCrWard" style="WIDTH: 154px; HEIGHT: 20px" tabIndex="2"
									type="text" maxLength="15" size="20" name="Text66" runat="server"></TD>
						</TR>
						<TR>
							<TD>Area/Locality</TD>
							<TD><INPUT class="InputText" id="txtPOAAddesss3" style="WIDTH: 262px; HEIGHT: 20px" tabIndex="1"
									type="text" maxLength="30" size="38" name="Text60" runat="server"></TD>
							<TD></TD>
							<TD></TD>
						</TR>
						<TR>
							<TD>City</TD>
							<TD><INPUT class="InputText" id="txtPOACity" style="WIDTH: 99px; HEIGHT: 20px" tabIndex="1"
									type="text" maxLength="25" size="11" name="Text69" runat="server">&nbsp;PIN <INPUT class="InputText" id="txtPOAPIN" style="WIDTH: 99px; HEIGHT: 20px" tabIndex="1"
									type="text" maxLength="6" size="11" name="Text69" runat="server"></TD>
							<TD>
								<P>User Text 1</P>
							</TD>
							<TD><INPUT class="InputText" id="txtPOAUsrTxt1" style="WIDTH: 198px; HEIGHT: 20px" tabIndex="2"
									type="text" maxLength="50" size="27" name="Text67" runat="server"></TD>
						</TR>
						<TR>
							<TD>State</TD>
							<TD><INPUT class="InputText" id="txtPOAState" style="WIDTH: 99px; HEIGHT: 20px" tabIndex="1"
									type="text" maxLength="25" size="11" name="Text69" runat="server"></TD>
							<TD>User Text 2</TD>
							<TD><INPUT class="InputText" id="txtPOAUsrTxt2" style="WIDTH: 198px; HEIGHT: 20px" tabIndex="2"
									type="text" maxLength="50" size="27" name="Text67" runat="server"></TD>
						</TR>
						<TR>
							<TD>Country</TD>
							<TD><INPUT class="InputText" id="txtPOACountry" style="WIDTH: 99px; HEIGHT: 20px" tabIndex="1"
									type="text" maxLength="25" size="11" name="Text69" runat="server"></TD>
							<TD>User Text 3</TD>
							<TD><INPUT class="InputText" id="txtPOAUsrTxt3" style="WIDTH: 198px; HEIGHT: 20px" tabIndex="2"
									type="text" maxLength="9" size="27" name="Text67" runat="server"></TD>
						</TR>
						<TR>
							<TD>Remark</TD>
							<TD colSpan="3"><INPUT class="InputText" id="txtPOARemark" style="WIDTH: 490px; HEIGHT: 20px" tabIndex="2"
									type="text" maxLength="50" size="76" name="Text57" runat="server"></TD>
						</TR>
						<TR>
							<TD colSpan="4">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</TD>
						</TR>
					</TABLE>
					<P>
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
										type="button" value="Scan " name="btnScanClientImage"> <INPUT class="inputbutton" id="btnAttachClientImage" onclick="SignatureFile_onclick('CLIENT');"
										type="button" value="Attach" name="btnAttachClientImage">
								</TD>
								<TD vAlign="top"><INPUT class="inputbutton" id="btnScanPOAImage" onclick="Signature_onclick('POA');" type="button"
										value="Scan " name="btnScanPOAImage"> <INPUT class="inputbutton" id="btnAttachPOAImage" onclick="SignatureFile_onclick('POA');"
										type="button" value="Attach " name="btnAttachPOAImage">
								</TD>
							</TR>
						</TABLE>
					</P>
					<TABLE id="tabContent" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; BORDER-BOTTOM: 1px solid"
						tabIndex="2" cellSpacing="0" cellPadding="0" width="95%" border="0">
						<TR vAlign="top">
							<TD>Bill Scheme</TD>
							<TD><INPUT class="inputtext" id="txtBillScheme" style="WIDTH: 40px; HEIGHT: 20px" tabIndex="1"
									type="text" maxLength="2" size="1" name="txtBillScheme" runat="server">&nbsp;
								<INPUT class="inputtext" id="txtBillSchemeName" style="WIDTH: 160px; HEIGHT: 20px" readOnly
									type="text" maxLength="2" size="21" name="Text81" runat="server"> <INPUT class="InputButton" id="cmdBillScheme" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdBillScheme_onclick();"
									tabIndex="1" type="button" value="..." name="cmdBillScheme" runat="server"></TD>
							<TD>Stmt Frequency
							</TD>
							<TD><SELECT id="lstStmtFreq" style="WIDTH: 125px" tabIndex="1" name="lstStnmtFrq" runat="server"></SELECT></TD>
						</TR>
						<TR>
							<TD colSpan="2"><STRONG>Charges Bank Details</STRONG></TD>
							<TD><INPUT id="hdnRelation" style="DISPLAY: none" type="hidden" size="1" name="hdnRelation"
									runat="server"></TD>
							<TD><INPUT class="inputtext" id="txtRelationId" style="DISPLAY: none; HEIGHT: 20px" tabIndex="1"
									readOnly type="text" size="11" name="Text82" runat="server">&nbsp; <INPUT class="InputButton" id="cmdRelSearch" style="DISPLAY: none" type="button" value="..."
									name="cmdRelSearch" runat="server"></TD>
						</TR>
						<TR>
							<TD>Bank Acct No</TD>
							<TD><INPUT class="InputText" id="txtChrBankAccntNo" style="WIDTH: 99px; HEIGHT: 20px" tabIndex="3"
									type="text" maxLength="17" size="11" name="Text83" runat="server"></TD>
							<TD>Account Type</TD>
							<TD><SELECT id="lstChrBankAccntType" style="WIDTH: 123px" tabIndex="4" name="Select15" runat="server"></SELECT></TD>
						</TR>
						<TR>
							<TD>Bank Name <INPUT id="hdnChrBank" style="WIDTH: 19px; HEIGHT: 19px" type="hidden" size="1" name="Hidden1"
									runat="server"></TD>
							<TD><INPUT class="inputtext" id="txtChrBankName" style="WIDTH: 200px; HEIGHT: 20px" tabIndex="3"
									readOnly type="text" size="38" name="Text84" runat="server">&nbsp; <INPUT class="InputButton" id="cmdChrgsBnkSearch" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdChrgsBnkSearch_onclick()"
									type="button" value="..." name="cmdChrgsBnkSearch" runat="server">&nbsp;</TD>
							<td>Branch Name</td>
							<TD><INPUT class="inputText" id="txtCBnkBranchName" style="WIDTH: 123px; HEIGHT: 20px" readOnly
									type="text" name="txtCBnkBranchName" runat="server"></TD>
						</TR>
						<TR>
							<TD>Bank Code</TD>
							<TD><INPUT class="inputtext" id="txtChrBankCode" style="WIDTH: 99px; HEIGHT: 20px" tabIndex="3"
									type="text" maxLength="12" size="11" name="Text85" runat="server"></TD>
							<TD>MICR No</TD>
							<TD><INPUT class="inputtext" id="txtChrBankMICR" style="HEIGHT: 20px" tabIndex="4" type="text"
									maxLength="9" size="9" name="Text86" runat="server"></TD>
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
							<TD><INPUT class="InputText" id="txtFees" style="WIDTH: 99px; HEIGHT: 20px" tabIndex="5" type="text"
									maxLength="9" size="11" name="Text87" runat="server"></TD>
							<TD>Deposit Amount (Rs)</TD>
							<TD><INPUT class="InputText" id="txtDepositAmt" style="WIDTH: 99px; HEIGHT: 20px" tabIndex="6"
									type="text" maxLength="9" size="11" name="Text92" runat="server"></TD>
						</TR>
						<TR id="paydet" name="paydet">
							<TD>Receipt No</TD>
							<TD><INPUT class="InputText" id="txtRcptNo" style="WIDTH: 99px; HEIGHT: 20px" tabIndex="5"
									type="text" maxLength="10" size="11" name="Text88" runat="server"></TD>
							<TD>Deposit Receipt No</TD>
							<TD><INPUT class="InputText" id="txtDepositRcpt" style="WIDTH: 99px; HEIGHT: 20px" tabIndex="6"
									type="text" maxLength="15" size="11" name="Text93" runat="server"></TD>
						</TR>
						<TR id="paydet" name="paydet">
							<TD>Payment Mode</TD>
							<TD><INPUT id="optBoth" onclick="optBoth_onclick()" tabIndex="5" type="radio" CHECKED value="Radio2"
									name="optPaymentMode" runat="server">&nbsp;Both <INPUT id="optCash" onclick="optCash_onclick()" tabIndex="5" type="radio" value="Radio1"
									name="optPaymentMode" runat="server">&nbsp;Cash <INPUT id="optCheque" onclick="optCheque_onclick()" tabIndex="5" type="radio" value="Radio3"
									name="optPaymentMode" runat="server">&nbsp;Cheque</TD>
							<TD>Cash Amount</TD>
							<TD><INPUT class="InputText" id="txtCash" style="WIDTH: 99px; HEIGHT: 20px" tabIndex="6" type="text"
									maxLength="9" size="11" name="Text90" runat="server"></TD>
						</TR>
						<TR id="paydet" name="paydet">
							<TD>Cheque Amount</TD>
							<TD><INPUT class="InputText" id="txtChequeAmt" style="WIDTH: 99px; HEIGHT: 20px" tabIndex="5"
									type="text" maxLength="9" size="11" runat="server"></TD>
							<TD>Cheque No</TD>
							<TD><INPUT class="InputText" id="txtChequeNo" style="WIDTH: 99px; HEIGHT: 20px" tabIndex="6"
									type="text" maxLength="15" size="11" name="Text89" runat="server"></TD>
						</TR>
						<TR id="paydet" name="paydet">
							<TD>Bank Name <INPUT id="hdnPaymentBank" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="hdnPaymentBank"
									runat="server"></TD>
							<TD colSpan="2"><INPUT class="InputText" id="txtPaymentBankName" style="WIDTH: 262px; HEIGHT: 20px" tabIndex="5"
									type="text" maxLength="50" size="38" name="Text91" runat="server">&nbsp;</TD>
							<TD>&nbsp;</TD>
						</TR>
						<TR>
							<TD colSpan="3"><INPUT id="chkWaiver" type="checkbox" CHECKED name="chkWaiver" runat="server">&nbsp;Standing 
								Instruction for credit</TD>
							<TD><INPUT id="chkFaxIndemnity" tabIndex="1" type="checkbox" name="chkFaxIndemnity" runat="server">&nbsp;Fax 
								Indemnity</TD>
						</TR>
						<TR>
							<TD colSpan="3"><STRONG>Documents Received</STRONG></TD>
							<TD><INPUT class="inputbutton" id="cmdKYCCompliance" style="WIDTH: 104px; HEIGHT: 20px" accessKey="c"
									onclick="cmdKYCCompliance_click()" type="button" value="KYC Compliance" name="cmdKYCCompliance"
									runat="server"></TD>
						</TR>
						<TR>
							<TD colSpan="4"><asp:checkboxlist id=ChklstDocumentRecieved tabIndex=7 runat="server" DESIGNTIMEDRAGDROP="1083" Height="37px" Width="653px" DataTextField="DOC_DESCRIPTION" DataValueField="DOC_CODE" DataSource="<%# oDVRequiredDocuments %>" RepeatColumns="4" RepeatDirection="Horizontal" BorderWidth="1px" BorderStyle="Solid" BorderColor="#000000">
								</asp:checkboxlist></TD>
						</TR>
						<TR>
						</TR>
					</TABLE>
					<P>
						<TABLE class="clsTab" id="Table1" cellSpacing="1" cellPadding="1" width="100%" border="0">
							<TR>
								<TD style="HEIGHT: 45px" align="left"><asp:button id="cmdUserAccount" accessKey="B" tabIndex="200" runat="server" Height="20px" Width="80px"
										CssClass="inputButton" Text=" Back"></asp:button><asp:label id="lblStatus" runat="server" Width="120px" Font-Size="XX-Small" EnableViewState="False"
										ForeColor="WhiteSmoke"></asp:label><asp:label id="lblMsg" runat="server" Width="120px" ForeColor="White"></asp:label><asp:label id="lblClient" runat="server" Width="120px" Font-Size="XX-Small" EnableViewState="False"
										ForeColor="White" Font-Bold="True"></asp:label><INPUT id="chkRegisterOnly" type="checkbox" CHECKED name="chkRegisterOnly" runat="server">&nbsp;RegisterOnly
								</TD>
								<TD style="HEIGHT: 45px" align="right"><INPUT id="hdnDefaultValuesXml" style="WIDTH: 18px; HEIGHT: 22px" type="hidden" size="1"
										name="hdnDefaultValues" runat="server"> <INPUT class="inputbutton" id="cmdClr" style="DISPLAY: none; WIDTH: 80px; HEIGHT: 20px"
										accessKey="c" onclick="clearDefaultValues(document.all);" type="button" value="Clear" name="cmdClr" runat="server">&nbsp;
									<INPUT class="inputbutton" id="cmdSaveDefaultValues" style="WIDTH: 80px; HEIGHT: 20px"
										accessKey="s" onclick="getDefaultValues(document.all);" type="button" value="Set" name="cmdSaveDefaultValues"
										runat="server"><INPUT class="inputButton" id="cmdSaveCopy" style="WIDTH: 80px; HEIGHT: 20px" accessKey="s"
										onclick="return validate();" tabIndex="201" type="submit" value="Save " name="cmdSaveCopy" runat="server">
									<asp:button id="cmdAddNew" accessKey="N" tabIndex="200" runat="server" Height="20px" Width="90px"
										CssClass="inputButton" Text="New "></asp:button></TD>
							</TR>
							<TR>
								<TD><input id="chkWarnings" type="checkbox" name="chkWarnings" runat="server"><asp:label id="lblWarnigs" runat="server" Width="136px" Font-Size="XX-Small" EnableViewState="False"
										ForeColor="White" Font-Bold="True">Suppress Warnings</asp:label>
								</TD>
							</TR>
						</TABLE>
					</P>
				</FORM>
			</DIV>
	</body>
</HTML>
