<%@ Page language="c#" Codebehind="POA_SimpleAcct.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.POA_SimpleAcct" %>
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
	

	// On Individual POA option Click.
	 function optIndividualPOA_OnClick()
	 {	
		document.all("lstHldrSex").style.display="inline";		
		document.all("lblHldrSex").style.display="inline";	
		document.all("lblDOB").style.display="inline";	
		document.all("lblInceptionDate").style.display="none";	
		populatelstAccntType();
		setProdtType()		
		
	 }	 
	 // On Non Individual POA option Click.
	 function optNonIndividualPOA_OnClick()
	 {		
		document.all("lstHldrSex").style.display="none";
		document.all("lblHldrSex").style.display="none";	
		
		document.all("lblInceptionDate").style.display="inline";
		document.all("lblDOB").style.display="none";		
		populatelstAccntTypeNIPOA();
		setProdtType();
	 }		 
	 // On Business Nature Help option Click.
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
	// Attach signature OnClick.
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
		oArg.Command=""; 		
		oArg.ImageSrcNo= document.all("hdnImageSrcNo").value;
				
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
	// ImageNo.
	function lstImageSrc_OnClick()
	{
		
		document.all("hdnImageSrcNo").value = document.all("lstImageSrc").value;	
		var iImageNo = document.all("hdnImageSrcNo").value;
		var AcctId =document.all("hdnSelectedItem").value;
		var ClientId =""
		if(document.all("hdnClientId").value.length !=16)
		  ClientId="";
		else
		  ClientId=document.all("hdnClientId").value;

		document.all("imgPoaSign").src="../CDSL/signature.aspx?reqId=GET&SIGTYPE=POA&TYPE=TIFF&ACCT_ID="+AcctId +"&ClientId=" + ClientId +"&IMAGE_NO= "+iImageNo;

		//document.all("frmPOASignature").src="../CDSL/signature.aspx?reqId=GET&SIGTYPE=POA&TYPE=TIFF&ACCT_ID="+AcctId +"&ClientId=" + ClientId;
		//document.all("imgPoaSign").src ="signature.aspx?reqId=GET&amp;ACCT_ID="+ SelectedValue +"&amp;SIGTYPE=POA&amp;IMAGE_NO=iImageNo";		
	}
	function cmdDelete_OnClick()
	{	
		var iImageNo =  document.all("lstImageSrc").value;
		var AcctId =document.all("hdnSelectedItem").value;
		var ClientId="";
		var bConfirm;
		var sMessage;
		var sAcctIdLen = AcctId.length;				
		if(sAcctIdLen <= 1)
		{
			alert("Signature deletion is allowed only after registration of Account.\nAnd account has signature details. ");
			return;
		}
		else if(sAcctIdLen > 1 && document.all("txtTotalNoOfImages").value =="0")
		{
			alert("Signature(s) are not available for this client.");
			return;
		}	
		else
		{					
			sMessage = "Do you want to delete the signature number [" + iImageNo + "] for this POA?";
			bConfirm = confirm(sMessage);
			if(bConfirm)
			{
				document.all("imgPoaSign").src="../CDSL/signature.aspx?reqId=DELETE&SIGTYPE=POA&TYPE=TIFF&ACCT_ID="+AcctId +"&ClientId=" + ClientId +"&IMAGE_NO= "+iImageNo;
			}
			else
			{return false;}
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
			
	function Tab_onclick(nriLocalAddess,crrAddress,nriFrgnAddress )
	{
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
	
// Signatory Details.
// Start.
	function  cmdRemoveClientSignatory_onClick(targetRow)
	{		
		oTableSig = document.all("tblSignatoriesDtls")	;		

		if((targetRow.all("txtCategoryvalue").value*1) <= (3) )
			return;

		var rowIndex = 	targetRow.rowIndex ;
		oTableSig.deleteRow(rowIndex);		
			
		if((oTableSig.rows.length) == rowIndex )
		document.all("hdnRefNoSign").value = (document.all("hdnRefNoSign").value *1 )- 1 ;
	}	
	function cmdAddClientSignatory_onClick(signame,category)
	{
		//alert("inside cmdAddSignatory_onClick");
		var oTableSig;
		var newRow;
		var newCell;
		refNo = document.all("hdnRefNoSign").value  ;
		refNo = (refNo*1) + 1 ;
		document.all("hdnRefNoSign").value = refNo ;
		oTableSig = document.all("tblSignatoriesDtls");				
		newRow = oTableSig.insertRow();
		var id = newRow.uniqueID ;
		newRow.id = id		
		newCell =  newRow.insertCell();							
		newCell.innerHTML = "<INPUT  MaxLength='15' onkeypress='eventHandler(\"STRING\",\"!*@{}[]:-#$%^\")' class = 'inputText'  id='txtReference' name= 'txtReference' style='WIDTH: 145px; HEIGHT: 20px' type='text' size='18' value = '" + refNo + "'>"		
		newCell =  newRow.insertCell();	
		newCell.innerHTML = "<INPUT  MaxLength='255'onkeypress='eventHandler(\"STRING\",\"!*@{}[]:-#$%^\")' class = 'inputText' id='txtSignatoryName' name = 'txtSignatoryName' style='WIDTH: 148px; HEIGHT: 20px' type='text' size='19' value = '"+ signame +"'>"		
		newCell =  newRow.insertCell();	
		newCell.innerHTML = "<INPUT class = 'inputText'  id='txtCategoryText' style='WIDTH: 200px; HEIGHT: 20px' onkeypress='eventHandler(\"STRING\",\"!*@{}[]:-#$%^\")' onclick='txtCategoryText_onclick()' type='text' size='19' name='txtCategoryText' value = '"+ category +"' >"
		+ "<INPUT  type = hidden id='txtCategoryValue' style='WIDTH: 148px; HEIGHT: 20px' type='text' size='19' name='txtCategoryValue' value ='"+ CategoryVal(category) +"' >"	;				
		newCell =  newRow.insertCell();		
		newCell.innerHTML = "<INPUT class='inputButton' id='cmdRemoveClientSignatory' style='WIDTH: 15px; HEIGHT: 18px' onclick='cmdRemoveClientSignatory_onClick("+id+")' type='button' value='-' name='cmdRemoveClientSignatory'>" 	;	
		
	}
function CategoryVal(CategoryVal)
	 {
	   
	   if(CategoryVal == "1st Holder")
	     return 1;
	   if(CategoryVal == "2nd Holder")
	     return 2;
	   if(CategoryVal == "3rd Holder")
	     return 3;
	   if(CategoryVal == "1st Holder Authorised signaroty")
	     return 11;
	   else if(CategoryVal == "2nd Holder Authorised signaroty") 
	    return 12;
	   else if(CategoryVal == "3rd Holder Authorised signaroty")
	     return 13;	       
	   else
	     return 11;  
	 }
function txtCategoryText_onclick()
	{			
		var oDialog ; 
		var oTableSig ;
		var oSourceButton;
		var newRow ;
		var newCell ;	
	
		oTableSig = document.all("tblCategory");
		oDialog = document.all("categoryDialog");	
			
		
		oDialog.style.left = event.clientX;
		oDialog.style.top =  event.clientY ;
				
		selectedCategoryTextBox = window.event.srcElement ;
		selectedCategoryHidden = window.event.srcElement.parentElement.children.item(1) ;
				
		// clear table 
		for (curr_row = oTableSig.rows.length -1 ; curr_row >= 1  ; curr_row--)
		{	 
			oTableSig.deleteRow(curr_row);  	 
		}	
		
		if(document.all("txtHldrName").value.toString() != "")
			{
			//1st Holder Authorised signaroty 		
			newRow = oTableSig.insertRow();				
			newRow.attachEvent("onclick", selectCategory);			
			newRow.style.cursor = "HAND";
			newCell =  newRow.insertCell();	
			newCell.innerHTML = "1st Holder Authorised signaroty";					
			newCell =  newRow.insertCell();	
			newCell.innerHTML = "11";	
			
			}	
			document.all("categoryDialog").style.visibility = "visible";
			
	}
	
	function selectCategory()
	{				
		selectedCategoryTextBox.value  = window.event.srcElement.parentElement.children.item(0).innerHTML ;			
		selectedCategoryHidden.value =  window.event.srcElement.parentElement.children.item(1).innerHTML ;		
	}
		
	function categoryDialog_onmouseleave()
	{			
		 document.all("categoryDialog").style.visibility = "hidden";	 
	}
	
//	End.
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
			
			}	
	}
				
	function body_onload()
	{		
		fnTabClick('0');
		Tab_onclick(true,false,false);
				
		if(document.all("hdnPOAType").value = "IPOA")
		{		
			document.all("optIndividualPOA").cheked = true;				
		}
		if(document.all("hdnPOAType").value = "NIPOA")
		{		
			document.all("optNonIndividualPOA").cheked =true;
			
		}
		
		if(document.all("hdnCommand").value=="VIEW")
		{		
			document.all("cmdDelete").disabled = true;
			document.all("btnScanPOAImage").disabled = true;
			document.all("btnAttachPOAImage").disabled = true;
			document.all("lstProduct").disabled = true;
			document.all("cmdBusinessNatureHelp").disabled = true;
			document.all("hdnBranch").disabled = true;			
		}	
		
		try
		{
			document.all("hdnBranch").focus();
		}
		catch(e){}
		
		try{InitializeMenuArea();}catch(e){}
		document.all("hdnAcctSubType").value;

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
			document.all("lstAccntType").value = sAcctType;
			document.all("lstAcctSubType").value = sAcctSubType;
			var errDlg = document.getElementById('errorDialog');
			errDlg.style.visibility = "visible"; 			
		}
		else
		{	
			if(document.all("optIndividualPOA").checked == true)
			{
				populatelstAccntType();	
				optIndividualPOA_OnClick();
			}
			else				
			{
				populatelstAccntTypeNIPOA();								
				optNonIndividualPOA_OnClick();
			}
		}
		lstImageSrc_OnClick();	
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
				document.getElementById("lstAccntType").innerText ="";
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
					if(newoption.value == 21 || newoption.value == 24 ||newoption.value == 27)
						document.getElementById("lstAccntType").add(newoption);											
				}								
				lstAccntType_onchange();
				
			}		 
	}
	// For Non Individual POA.
	function populatelstAccntTypeNIPOA()
	{					
		var objTypesXMLDOM = new ActiveXObject("Microsoft.XMLDOM");		
		if(!objTypesXMLDOM.loadXML(XMLAccntTypesDetailsPOA.xml))
		{			
			var Err = "XML string incorrect " ;
			alert(Err);		
		}
		else
		{
			document.getElementById("lstAccntType").innerText ="";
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
				//if(newoption.value == 25)
				//{
					document.getElementById("lstAccntType").add(newoption);											
				//}
			}											
			lstAccntType_onchange();		
		}		 
	}
	
function lstAccntType_onchange()
{	
	
	
	if(document.all("optIndividualPOA").checked)
	{	
		setAcctSubType();	
		var selectedAcctHolder ="";
		selectedAcctHolder = document.getElementById("lstAccntType").value;
		if(selectedAcctHolder !=24 )
		{		
			document.all("txtHldrRBIRefNo").disabled = true;
			document.all("txtHldrSEBIRegNo").disabled = true;
		}	
		if(selectedAcctHolder == 24 )
		{		
			document.all("txtHldrRBIRefNo").disabled = false;
			document.all("txtHldrSEBIRegNo").disabled = false;
		} 				
	}
	if(document.all("optNonIndividualPOA").checked)	
	{
		setAcctSubTypeNIPOA();							
	}
	setProdtType(); 
	setOccupationCode();
	setTaxDeductionStatus();
}

function setTaxDeductionStatus()
	 {	  	 
		var lstElement = document.getElementById("lstAccntType")
		var selectedItem = lstElement.value;
		var sXMLValidTaxDedCombination;
				
		//if(document.getElementById("lstAccntType").value =="21")
		if(document.getElementById("optIndividualPOA").checked ==true)
		{			
			sXMLValidTaxDedCombination = "<MAIN><ACCT_TYPE CODE= '21' DESC = 'INDIVIDUAL' >	<TDS>   	 <TAX_DED_STATUS CODE = '2'>RESIDENT INDIVIDUAL</TAX_DED_STATUS>   	</TDS>     </ACCT_TYPE>   <ACCT_TYPE CODE= '24' DESC= 'HUF'>      <TDS>    	 <TAX_DED_STATUS CODE = '2'>RESIDENT INDIVIDUAL</TAX_DED_STATUS>   	 <TAX_DED_STATUS CODE = '3'>NRI WITH REPATRIATION</TAX_DED_STATUS>	 <TAX_DED_STATUS CODE = '4'>NRI WITHOUT REPATRIATION</TAX_DED_STATUS>	 <TAX_DED_STATUS CODE = '10'>OTHERS</TAX_DED_STATUS>      </TDS>     </ACCT_TYPE>    <ACCT_TYPE CODE= '27' DESC = 'NRI'>	<TDS>   	  <TAX_DED_STATUS CODE = '10'>OTHERS</TAX_DED_STATUS>   	</TDS>    	    </ACCT_TYPE> 	</MAIN>";
		}
		//if(document.getElementById("lstAccntType").value =="22")
		if(document.getElementById("optNonIndividualPOA").checked ==true)
		{	
			sXMLValidTaxDedCombination = "<MAIN><ACCT_TYPE CODE= '22' DESC = 'FI' ><TDS><TAX_DED_STATUS CODE = '5'>DOMESTIC COMPANIES</TAX_DED_STATUS><TAX_DED_STATUS CODE = '6'>OVERSEAS CORPORATE BODIES</TAX_DED_STATUS>   	</TDS>     </ACCT_TYPE>   <ACCT_TYPE CODE= '23' DESC = 'FII' >	<TDS>   	 <TAX_DED_STATUS CODE = '7'>FORIEGN COMPANIES</TAX_DED_STATUS>	 <TAX_DED_STATUS CODE = '9'>DOUBLE TAXATION TREATY</TAX_DED_STATUS>   	</TDS>     </ACCT_TYPE>   <ACCT_TYPE CODE= '25' DESC = 'CORPORATE' >	<TDS>   	 <TAX_DED_STATUS CODE = '5'>DOMESTIC COMPANIES</TAX_DED_STATUS>	 <TAX_DED_STATUS CODE = '6'>OVERSEAS CORPORATE BODIES</TAX_DED_STATUS>	 <TAX_DED_STATUS CODE = '7'>FOREIGN COMPANIES</TAX_DED_STATUS>	 <TAX_DED_STATUS CODE = '9'>DOUBLE TAXATION TREATY</TAX_DED_STATUS>   	</TDS>     </ACCT_TYPE>   <ACCT_TYPE CODE= '28' DESC = 'MUTUAL FUNDS' >	<TDS>   	 <TAX_DED_STATUS CODE = '8'>MUTUAL FUND</TAX_DED_STATUS>   	</TDS>     </ACCT_TYPE>   <ACCT_TYPE CODE= '29' DESC = 'TRUSTS' >	<TDS>   	 <TAX_DED_STATUS CODE = '5'>DOMESTIC COMPANIES</TAX_DED_STATUS>	 <TAX_DED_STATUS CODE = '10'>OTHERS</TAX_DED_STATUS>	   	</TDS>     </ACCT_TYPE>   <ACCT_TYPE CODE= '30' DESC= 'BANK'><TDS><TAX_DED_STATUS CODE = '5'>DOMESTIC COMPANIES</TAX_DED_STATUS>   	 <TAX_DED_STATUS CODE = '7'>FOREIGN COMPANIES</TAX_DED_STATUS>	 <TAX_DED_STATUS CODE = '9'>DOUBLE TAXATION TREATY</TAX_DED_STATUS>	 <TAX_DED_STATUS CODE = '10'>OTHERS</TAX_DED_STATUS>      </TDS>     </ACCT_TYPE>  <ACCT_TYPE CODE= '31' DESC = 'CLEARING HOUSE'>	<TDS>	  <TAX_DED_STATUS CODE = '5'>DOMESTIC COMPANIES</TAX_DED_STATUS> <TAX_DED_STATUS CODE = '10'>OTHERS</TAX_DED_STATUS>   	</TDS>    	    </ACCT_TYPE> 	      <ACCT_TYPE CODE= '32' DESC = 'OTHER DP ACCOUNT'>	<TDS>	  <TAX_DED_STATUS CODE = '5'>DOMESTIC COMPANIES</TAX_DED_STATUS>   	  <TAX_DED_STATUS CODE = '6'>OVERSEAS CORPORATE BODIES</TAX_DED_STATUS>	  <TAX_DED_STATUS CODE = '7'>FOREIGN COMPANIES</TAX_DED_STATUS>	  <TAX_DED_STATUS CODE = '9'>DOUBLE TAXATION TREATY</TAX_DED_STATUS></TDS></ACCT_TYPE> </MAIN>";

		}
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
					for(var i=0 ; i < nodes.length ; i++)
					{					
						newoption = document.createElement("OPTION");			
						newoption.text = nodes[i].text  ;			
						newoption.value = nodes[i].getAttribute("CODE") ;									
						if (TdsCode != null &&  newoption.value == TdsCode)	
							{										
								newoption.selected = true ;											
							}
						document.getElementById("lstHldrTaxDedStat").add(newoption);				
								
					}
			}		 
			if ( lstElement != null)
			{				
				var selectedElement = lstElement.value ;			 			
			}
	}
	

function setAcctSubTypeNIPOA()
	 {	  	 
		var lstElement = document.getElementById("lstAccntType")
		var selectedItem = lstElement.value;			
		var objTypesXMLDOM = new ActiveXObject("Microsoft.XMLDOM");			
		var OptionSize = document.getElementById("lstAcctSubType").options.length-1 ;
		// remove all items 		
		for (var i= OptionSize; i>=0; i--)		  
		document.getElementById("lstAcctSubType").remove(i);		
		if(!objTypesXMLDOM.loadXML(XMLAccntTypesDetailsPOA.xml ))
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

function setOccupationCode()
	 {	  	 
		var sXMLOccupationCode="";
		
		//if(document.getElementById("lstAccntType").value =="21")
		if(document.getElementById("optIndividualPOA").checked ==true)
		{
		 sXMLOccupationCode = "<MAIN> <ACCT_TYPE CODE= '21' DESC = 'INDIVIDUAL' ><OCCUPATION> <OCCUPATION_CODE CODE = 'B'>Business</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'H'>Housewife</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'O'>Others</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'P'>Professional</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'R'>Retired</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'S'>Service</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'ST'>Student</OCCUPATION_CODE></OCCUPATION></ACCT_TYPE> <ACCT_TYPE CODE= '24' DESC = 'NRI'><OCCUPATION> <OCCUPATION_CODE CODE = 'B'>Business</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'F'>Farmer</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'H'>Housewife</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'O'>Others</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'P'>Professional</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'R'>Retired</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'S'>Service</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'ST'>Student</OCCUPATION_CODE></OCCUPATION></ACCT_TYPE><ACCT_TYPE CODE= '27' DESC= 'FOREIGN NATIONAL'><OCCUPATION> <OCCUPATION_CODE CODE = 'B'>Business</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'H'>Housewife</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'O'>Others</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'P'>Professional</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'R'>Retired</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'S'>Service</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'ST'>Student</OCCUPATION_CODE></OCCUPATION> </ACCT_TYPE></MAIN> ";
		}		
		if(document.getElementById("optNonIndividualPOA").checked ==true)
		{
		   sXMLOccupationCode = "<MAIN><ACCT_TYPE CODE= '22' DESC = 'FI' ><OCCUPATION> <OCCUPATION_CODE CODE = 'B'>Business</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'O'>Others</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'P'>Professional</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'S'>Service</OCCUPATION_CODE>   </OCCUPATION></ACCT_TYPE>   <ACCT_TYPE CODE= '23' DESC = 'FII' ><OCCUPATION> <OCCUPATION_CODE CODE = 'B'>Business</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'O'>Others</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'P'>Professional</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'S'>Service</OCCUPATION_CODE></OCCUPATION></ACCT_TYPE>   <ACCT_TYPE CODE= '25' DESC = 'CORPORATE' ><OCCUPATION> <OCCUPATION_CODE CODE = 'B'>Business</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'O'>Others</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'P'>Professional</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'S'>Service</OCCUPATION_CODE>   </OCCUPATION></ACCT_TYPE>   <ACCT_TYPE CODE= '28' DESC = 'MUTUAL FUNDS' ><OCCUPATION> <OCCUPATION_CODE CODE = 'B'>Business</OCCUPATION_CODE>   </OCCUPATION></ACCT_TYPE>   <ACCT_TYPE CODE= '29' DESC = 'TRUSTS' ><OCCUPATION> <OCCUPATION_CODE CODE = 'B'>Business</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'O'>Others</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'P'>Professional</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'S'>Service</OCCUPATION_CODE>   </OCCUPATION></ACCT_TYPE>   <ACCT_TYPE CODE= '30' DESC= 'BANK'> <OCCUPATION><OCCUPATION_CODE CODE = 'O'>Others</OCCUPATION_CODE></OCCUPATION></ACCT_TYPE><ACCT_TYPE CODE= '31' DESC = 'CLEARING HOUSE'><OCCUPATION> <OCCUPATION_CODE CODE = 'O'>Others</OCCUPATION_CODE>  </OCCUPATION> </ACCT_TYPE>   <ACCT_TYPE CODE= '32' DESC = 'OTHER DP ACCOUNT'><OCCUPATION><OCCUPATION_CODE CODE = 'O'>Others</OCCUPATION_CODE></OCCUPATION> </ACCT_TYPE> </MAIN> ";	
		}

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
				var Err = "XML string incorrect " ;
				alert(Err);		
			}
			else
			{  
				var nodes = objTypesXMLDOM.getElementsByTagName("MAIN");								
				var listsize = document.getElementById("lstHldrOccupation").options.length-1										
				
				var nodes = objTypesXMLDOM.selectNodes("MAIN/ACCT_TYPE[@CODE="+selectedItem +"]/OCCUPATION/OCCUPATION_CODE");
				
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

function setAcctSubType()
	 {	  	 
		var lstElement = document.getElementById("lstAccntType")
		var selectedItem = lstElement.value;			
		var objTypesXMLDOM = new ActiveXObject("Microsoft.XMLDOM");	
		var OptionSize = document.getElementById("lstAcctSubType").options.length-1 ;
			
		for (var i= OptionSize; i>=0; i--)		  
		document.getElementById("lstAcctSubType").remove(i);
		
		if(!objTypesXMLDOM.loadXML(XMLAccntTypesDetails.xml))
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
		
		var sXMLProduct = "";
		if(document.all("optIndividualPOA").checked == true )
			sXMLProduct = XMLProductsDetails.xml;
		else 		
			sXMLProduct = XMLProductsDetailsPOA.xml;
			//sXMLProduct = "<MAIN> <beneficiary_type_master><ACCT_TYPE_CODE>22</ACCT_TYPE_CODE><ACCT_TYPE_DESC>FI</ACCT_TYPE_DESC><ACCT_CATEGORY>01</ACCT_CATEGORY><Product_master>  <PRODUCT_CODE>4</PRODUCT_CODE>  <ACCT_TYPE_CODE>22</ACCT_TYPE_CODE>  <PRODUCT_DESC>INDIAN FINANCIAL INSTITUTION</PRODUCT_DESC></Product_master> </beneficiary_type_master> <beneficiary_type_master><ACCT_TYPE_CODE>23</ACCT_TYPE_CODE><ACCT_TYPE_DESC>FII</ACCT_TYPE_DESC><ACCT_CATEGORY>01</ACCT_CATEGORY><Product_master>  <PRODUCT_CODE>5</PRODUCT_CODE>  <ACCT_TYPE_CODE>23</ACCT_TYPE_CODE>  <PRODUCT_DESC>FOREIGN INSTITUTIONAL INVESTOR</PRODUCT_DESC></Product_master> </beneficiary_type_master> <beneficiary_type_master><ACCT_TYPE_CODE>25</ACCT_TYPE_CODE><ACCT_TYPE_DESC>Corporate</ACCT_TYPE_DESC><ACCT_CATEGORY>01</ACCT_CATEGORY><Product_master>  <PRODUCT_CODE>2</PRODUCT_CODE>  <ACCT_TYPE_CODE>25</ACCT_TYPE_CODE>  <PRODUCT_DESC>CORPORATE</PRODUCT_DESC></Product_master><Product_master>  <PRODUCT_CODE>37</PRODUCT_CODE>  <ACCT_TYPE_CODE>25</ACCT_TYPE_CODE>  <PRODUCT_DESC>CORPORATE-MARGIN TRADING A/C (MANTRA)</PRODUCT_DESC></Product_master><Product_master>  <PRODUCT_CODE>40</PRODUCT_CODE>  <ACCT_TYPE_CODE>25</ACCT_TYPE_CODE>  <PRODUCT_DESC>CORPORATE-COMMODITY</PRODUCT_DESC></Product_master> </beneficiary_type_master> <beneficiary_type_master><ACCT_TYPE_CODE>28</ACCT_TYPE_CODE><ACCT_TYPE_DESC>Mutual Funds</ACCT_TYPE_DESC><ACCT_CATEGORY>01</ACCT_CATEGORY><Product_master>  <PRODUCT_CODE>6</PRODUCT_CODE>  <ACCT_TYPE_CODE>28</ACCT_TYPE_CODE>  <PRODUCT_DESC>MUTUAL FUNDS</PRODUCT_DESC></Product_master> </beneficiary_type_master> <beneficiary_type_master><ACCT_TYPE_CODE>29</ACCT_TYPE_CODE><ACCT_TYPE_DESC>Trusts</ACCT_TYPE_DESC><ACCT_CATEGORY>01</ACCT_CATEGORY><Product_master> <PRODUCT_CODE>49</PRODUCT_CODE>  <ACCT_TYPE_CODE>22</ACCT_TYPE_CODE>  <PRODUCT_DESC>Non Individual POA Account</PRODUCT_DESC> <PRODUCT_CODE>24</PRODUCT_CODE>  <ACCT_TYPE_CODE>29</ACCT_TYPE_CODE>  <PRODUCT_DESC>TRUST</PRODUCT_DESC></Product_master> </beneficiary_type_master> <beneficiary_type_master><ACCT_TYPE_CODE>30</ACCT_TYPE_CODE><ACCT_TYPE_DESC>Bank</ACCT_TYPE_DESC><ACCT_CATEGORY>01</ACCT_CATEGORY><Product_master>  <PRODUCT_CODE>7</PRODUCT_CODE>  <ACCT_TYPE_CODE>30</ACCT_TYPE_CODE>  <PRODUCT_DESC>BANK</PRODUCT_DESC></Product_master><Product_master>  <PRODUCT_CODE>41</PRODUCT_CODE>  <ACCT_TYPE_CODE>30</ACCT_TYPE_CODE>  <PRODUCT_DESC>BANK-COMMODITY</PRODUCT_DESC></Product_master> </beneficiary_type_master> <beneficiary_type_master><ACCT_TYPE_CODE>31</ACCT_TYPE_CODE><ACCT_TYPE_DESC>Clearing House</ACCT_TYPE_DESC><ACCT_CATEGORY>01</ACCT_CATEGORY><Product_master>  <PRODUCT_CODE>20</PRODUCT_CODE>  <ACCT_TYPE_CODE>31</ACCT_TYPE_CODE>  <PRODUCT_DESC>CH/CC HOUSE ACCOUNT</PRODUCT_DESC></Product_master> </beneficiary_type_master> <beneficiary_type_master><ACCT_TYPE_CODE>32</ACCT_TYPE_CODE><ACCT_TYPE_DESC>Other Depository Account</ACCT_TYPE_DESC><ACCT_CATEGORY>01</ACCT_CATEGORY><Product_master>  <PRODUCT_CODE>0</PRODUCT_CODE>  <ACCT_TYPE_CODE>32</ACCT_TYPE_CODE>  <PRODUCT_DESC>OTHERS</PRODUCT_DESC></Product_master> </beneficiary_type_master> </MAIN>";
			
		if(!objTypesXMLDOM.loadXML(sXMLProduct))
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
						//if (nodes.item(i).childNodes.item(1).text == selectedItem )
						//	{										
								newoption = document.createElement("OPTION");			
								newoption.text = nodes.item(i).childNodes.item(2).text  ;			
								newoption.value = nodes.item(i).childNodes.item(0).text ;
								//alert(newoption.value + ' ' +newoption.text );
								if (product != null &&  newoption.value == product)	
									{								
										newoption.selected = true ;											
									}
									if(newoption.value == 48 || newoption.value == 49)
									{
										document.getElementById("lstProduct").add(newoption);														
									}									
							// }			
						}
			}			 
		 if ( lstElement != null)
			{
				
				var selectedElement = lstElement.value ;			 			
			}
	}
	
	function setFocusOnControl(name)
	{		
	    if(document.all("lstProduct").value == 8)
			return;
		if(name.style.visibility == "")
			return;	   
		if(name != "undefined")
			{
			 if((name.style.visibility!="hidden") && (name.style.display !="none") && (!name.disabled))						
				name.focus();	         
			}		
	   }
	function lstAcctSubTypeOnchange()
	{
		if (document.all("lstAcctSubType").value == "4") // HUF 
		{				
			//document.all("optNominee").disabled = true ;			
		}			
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
	
			function SaveOnClick() 
			{
				
				if(!(isDate(document.all("txtHldrDOB").value,"dd-MM-yyyy")))
				{
					if(document.all("optIndividualPOA").checked)
						alert("Invalid date entered for DOB.");
					else
						alert("Invalid date entered for Inception date(DOI).");
					
					return (false);
				}
				var sErrMsg = "";
				if (document.all("txtHldrName").value.toString() == "")
				{	
						sErrMsg = sErrMsg +  "General : Name required.\n";  								  		 			 			
				}		
				if (document.all("txtHldrLastName").value.trim() == "")  
				{		
						sErrMsg = sErrMsg +  "General : Last Name required.\n";
				}		
				
				if (document.all("hdnBranch").value.trim()== "" )
				{	 
					sErrMsg = sErrMsg +  "General : Branch is required.\n";	
				}

				if ((document.all("lstHldrPriPhoneInd").value.trim() == "") && (document.all("txtHldrPriPhone").value.trim() != ""))
				{
					sErrMsg = sErrMsg +  "General: Select Primary Phone Indicator.\n";
				}		
				
				if ((document.all("lstHldrPriPhoneInd").value.trim() != "") && (document.all("txtHldrPriPhone").value.trim() == ""))
				{
					sErrMsg = sErrMsg +  "General: Enter Primary Phone No.\n";
			 			
				}		
				if ((document.all("lstHldrSecPhoneInd").value.trim() == "") && (document.all("txtHldrSecPhone").value.trim() != ""))
				{
					sErrMsg = sErrMsg + "General: Select Alternate Phone Indicator.\n";			 			
				}		
				if ((document.all("lstHldrSecPhoneInd").value.trim() != "") && (document.all("txtHldrSecPhone").value.trim() == ""))
				{
					sErrMsg = sErrMsg +  "General: Enter Alternate Phone Number.\n";
				}
				
				if ( document.all("txtHldrAddress1").value.trim() == "" ||
					document.all("txtHldrCity").value.trim() == ""  ||
					document.all("txtHldrPIN").value.trim() == ""  ||
					document.all("txtHldrState").value.trim() == ""  ||
					document.all("txtHldrCountry").value.trim() == "" ) 
					{						
						sErrMsg = sErrMsg +  "General : Holder address incomplete.\n";	
					}
				if (document.all("txtHldrPIN").value.trim()== "" )
				{	 
					sErrMsg = sErrMsg +  "General : Holder PIN is required.\n";	
				}								
				var sMANDATORY_FIU_FIELDS = getKeyValueSetting('MANDATORY_FIU_FIELDS','CSDL') ;
				if ((document.all("txtNatureOfBusiness").value.trim().toString() == "") && (sMANDATORY_FIU_FIELDS == 'Y'))
				{				
					sErrMsg = sErrMsg +  "General : Nature Of Business is required.\n";	 
				}	
				if (document.all("txtHldrPAN").value.trim()== "" )
				{	 
					sErrMsg = sErrMsg +  "Finacial  : Holder PAN is required.\n";	
				}			
				
		
		// Signatory details.
			if (document.getElementsByName("txtReference").length != 0 )	 			
			{	 			
	 			var Reference;	 				
	 			Reference = document.getElementsByName("txtReference");
	 			var count = document.getElementsByName("txtReference").length	 	
	 			//alert("count: "+count);
			 	
	 			for(var i=0 ; i < count ;i++ )
	 			{ 					 				
	 				if (Reference.item(i).value== "")
	 				{
	 					sErrMsg = sErrMsg +  "Signatory : Reference missing.\n"; 
	 				}
	 			}	 		
			}	
			if (document.getElementsByName("txtSignatoryName").length != 0 )
			{
	 			var SignatoryName; 
	 			SignatoryName = document.getElementsByName("txtSignatoryName");
	 			var count = document.getElementsByName("txtReference").length
	 			for(var i=0 ; i < count ;i++ )
	 			{ 			 				 				 			
		 			if (SignatoryName.item(i).value== "" )
	 				{
	 					sErrMsg = sErrMsg +  "Signatory :  Name missing\n" ;
	 				}	 					
	 			}	 
			}	
			if (document.getElementsByName("txtCategoryText").length != 0 )
			{
	 			var CategoryText;
				CategoryText = document.getElementsByName("txtCategoryText");
				var count = document.getElementsByName("txtReference").length
	 			for(var i=0 ; i < count;i++ )
	 			{ 			 				 				 			
	 				if (CategoryText.item(i).value== "" )
	 					{	 					
	 					sErrMsg = sErrMsg +  "Signatory : Category not mentioned\n";
	 					}
	 			}	 	
			}		
			if (document.all("txtHldrDOB").value != "dd/mm/yyyy")
				{
					var BusinessDate = window.parent.frames("Header").document.all('lblCDSLBusinessDate').innerText;
					var ExecutionDate = document.all("txtHldrDOB").value;

					if((isDate(ExecutionDate,"dd-MM-yyyy")) || (isDate(ExecutionDate,"dd/MM/yyyy")))
					{
						var retValCompare = compareDates(ExecutionDate,BusinessDate);
						if(!retValCompare)
						{
							if(document.all("optIndividualPOA").checked)
								sErrMsg =  sErrMsg + "General :Applicant DOB must be less or equal to Business Date\n";
							else
								sErrMsg =  sErrMsg + "General :Applicant Inception date(DOI) must be less or equal to Business Date\n";
							
						}
									 
					}	
				}	
				if (document.all("txtHldrRBIAppDate").value != "dd/mm/yyyy")
				{					
					var BusinessDate = window.parent.frames("Header").document.all('lblCDSLBusinessDate').innerText;
					var ExecutionDate = document.all("txtHldrRBIAppDate").value;

					if((isDate(ExecutionDate,"dd-MM-yyyy")) || (isDate(ExecutionDate,"dd/MM/yyyy")))
					{
						var retValCompare = compareDates(ExecutionDate,BusinessDate);
						if(!retValCompare)
						{
							sErrMsg =  sErrMsg + "Financial : RBI Approval Date must be less or equal to Business Date\n";						
						}
									 
					}	
				}	
				
				if(sErrMsg.trim() =="")
				{
					var chkBoxes = document.getElementById("chklstDocumentRecieved").getElementsByTagName("INPUT");
					var length =  chkBoxes.length;
					var bAllRecived = true; 
					for (var i=0 ;i<length; i++)    
					{		
							
						if(!chkBoxes[i].checked)
						{						
							bAllRecived = false;
							break;
						}
					}
					if(!bAllRecived)
					{
						if(!window.confirm("Documents not submitted \nDo you want to continue?"))
						{	
						warningMsg = "" ;  
						document.all("cmdSaveCopy").style.display="inline";   
						return(false);
						}
					}
					return true;
				}
				else
				{
					alert(sErrMsg);					
					return false;
				}
			}
			
		</script>
	</HEAD>
	<body class="Body" leftMargin="0" topMargin="0" onload="body_onload();">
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
		<tr>
			<INPUT id="hdnHelpFileName" style="WIDTH: 105px; HEIGHT: 19px" type="hidden" size="12"
				value="../CDSL/Help/1033/help_AccountEntry.htm" name="hdnHelpFileName">
			<DIV style="Z-INDEX: 1; LEFT: 30px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 15px">
				<FORM id="Form1" name="CLI_SimpleAcct" method="post" runat="server">
					<table>
						<TR class="pageTitle">
							<td width="300"></td>
							<td align="center"><span id="lblTitle">POA Account</span></td>
						</TR>
					</table>
					<TABLE class="clsTab" id="idTabs" style="DISPLAY: inline; COLOR: #ffffff" cellSpacing="0"
						cellPadding="0" width="95%" border="0">
						<TR vAlign="middle">
							<TD class="clsTab" id="tabs" onclick="fnTabClick('0');setFocusOnControl(hdnBranch);">General&nbsp;
								<INPUT style="WIDTH: 0px; HEIGHT: 0px" accessKey="1" onclick="this.blur(); fnTabClick('0');setFocusOnControl(hdnDPMBranch)"
									type="button"></TD>
							<TD class="clsTab" id="tabs" onclick="fnTabClick('1');">Financial&nbsp; <FONT face="Verdana">
								</FONT><INPUT style="WIDTH: 0px; HEIGHT: 0px" accessKey="2" onclick="this.blur(); fnTabClick('1');"
									type="button"></TD>
							<TD class="clsTab" id="tabs" onclick="fnTabClick('2');">&nbsp;&nbsp;<FONT face="Verdana"><NOBR>&nbsp;Signature</NOBR></FONT>
								<INPUT style="WIDTH: 0px; HEIGHT: 0px" accessKey="3" onclick="this.blur(); fnTabClick('2')"
									type="button"> <FONT face="Verdana">&nbsp;</FONT></A></TD>
							<TD class="clsTab" id="tabs" onclick="fnTabClick('3');" width="25%"><FONT face="Verdana">Other&nbsp;Details</FONT>&nbsp;
								<INPUT style="WIDTH: 0px; HEIGHT: 0px" accessKey="4" onclick="this.blur(); fnTabClick('3');"
									type="button"></TD>
							<TD class="clsTab" width="0%">&nbsp;</TD>
						</TR>
						<TR>
							<TD class="clsTab" width="15%"></TD>
							<TD class="clsTab" width="25%"><INPUT id="hdnCommand" style="WIDTH: 56px; HEIGHT: 16px" type="hidden" size="4" name="hdnCommand"
									runat="server">&nbsp;<INPUT id="hdbBoStatus" style="WIDTH: 56px; HEIGHT: 16px" type="hidden" size="4" name="hdbBoStatus"
									runat="server"></TD>
							<TD class="clsTab" width="15%"><INPUT id="hdnSelectedItem" style="WIDTH: 40px; HEIGHT: 19px" type="hidden" size="1" name="hdnSelectedItem"
									runat="server"></TD>
							<TD class="clsTab" width="15%"><INPUT id="hdnPreviousTimeStamp" style="WIDTH: 36px; HEIGHT: 19px" type="hidden" size="1"
									name="hdnPreviousTimeStamp" runat="server"> <INPUT id="hdnClientId" style="WIDTH: 36px; HEIGHT: 19px" type="hidden" size="1" name="hdnClientId"
									runat="server">
							</TD>
							<TD class="clsTab" width="15%"><INPUT id="hdnSessionUser" style="WIDTH: 52px; HEIGHT: 19px" type="hidden" size="3" name="hdnSessionUser"
									runat="server"></TD>
							<TD class="clsTab" width="20%"></TD>
							<TD class="clsTab"></TD>
						</TR>
					</TABLE>
					<TABLE id="tabContent" width="100%" border="0">
						<TR>
							<TD width="15%"></TD>
							<TD width="15%"><INPUT id="hdnAcctType" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="hdnAcctType"
									runat="server"><INPUT id="hdnAcctSubType" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="hdnAcctSubType"
									runat="server"><INPUT id="hdnPOAType" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" value="IPOA"
									name="hdnPOAType" runat="server"></TD>
						</TR>
						<TR>
							<TD width="15%"></TD>
							<TD align="left" width="40%" colSpan="3">POA Type&nbsp; <INPUT id="optIndividualPOA" onclick="optIndividualPOA_OnClick();" tabIndex="3" type="radio" CHECKED value="Radio1" name="optNGDetails" runat="server"> Individual&nbsp;&nbsp;
								<INPUT id="optNonIndividualPOA" onclick="optNonIndividualPOA_OnClick()" tabIndex="3" type="radio" value="Radio1" name="optNGDetails" runat="server">Non Individual&nbsp;&nbsp;
                                <INPUT id="optPMSPOA" tabIndex="3" type="radio" value="Radio1" name="optNGDetails" runat="server"> PMS POA&nbsp;&nbsp;
                                <INPUT id="optDDPIPOA" tabIndex="3" type="radio" value="Radio1" name="optNGDetails" runat="server">  DDPI POA
							</TD>
							<TD width="20%"><INPUT id="Hidden1" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="hdnAcctSubType"
									runat="server"><INPUT id="Hidden2" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="hdnAcctType"
									runat="server"></TD>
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
							<TD><SELECT id="lstAcctSubType" style="WIDTH: 208px" tabIndex="12" onchange="lstAcctSubTypeOnchange()"
									name="lstAcctSubType" runat="server"></SELECT></TD>
						</TR>
						<TR>
							<TD>Last Name &amp; Suffix</TD>
							<TD colSpan="3"><INPUT class="InputText" id="txtHldrLastName" onblur="NameTxtOnChange(this);" style="WIDTH: 234px; HEIGHT: 20px"
									tabIndex="2" type="text" maxLength="20" size="33" name="txtLastName" runat="server">&nbsp;<FONT color="red">*</FONT>
								<INPUT class="InputText" id="txtHldrSuffx" style="WIDTH: 69px; HEIGHT: 20px" tabIndex="2"
									type="text" maxLength="10" size="6" name="txtHldrSuffx" runat="server">&nbsp;&nbsp;</TD>
							<TD>Product</TD>
							<TD><SELECT id="lstProduct" style="WIDTH: 208px" tabIndex="12" onchange="return Onclick_products();"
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
							<TD><SELECT id="lstHldrNationality" style="WIDTH: 208px" tabIndex="12" name="lstNationality"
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
							<TD style="HEIGHT: 22px">State</TD>
							<TD style="WIDTH: 175px; HEIGHT: 22px"><INPUT class="InputText" id="txtHldrState" style="WIDTH: 123px; HEIGHT: 20px" tabIndex="6"
									type="text" maxLength="25" size="15" name="txtState" runat="server"><FONT color="red">*</FONT>&nbsp;</TD>
							<TD style="WIDTH: 129px; HEIGHT: 22px">Country</TD>
							<TD style="HEIGHT: 22px"><INPUT class="InputText" id="txtHldrCountry" style="WIDTH: 150px; HEIGHT: 20px" tabIndex="9"
									type="text" maxLength="25" size="18" name="txtCountry" runat="server">&nbsp;<FONT color="red">*</FONT>&nbsp;</TD>
							<TD style="HEIGHT: 22px"><asp:label id="lblHldrSex" runat="server" Width="88px" Font-Size="8.5pt">Sex</asp:label></TD>
							<TD style="HEIGHT: 22px"><SELECT id="lstHldrSex" style="WIDTH: 144px" tabIndex="12" name="lstSex" runat="server"></SELECT></TD>
						</TR>
						<TR>
							<TD>Pri Ph Ind&amp;No</TD>
							<TD style="WIDTH: 175px"><SELECT id="lstHldrPriPhoneInd" style="WIDTH: 53px" tabIndex="7" name="lstHldrPriPhoneInd"
									runat="server"></SELECT>
								<INPUT class="InputText" id="txtHldrPriPhone" style="WIDTH: 120px; HEIGHT: 20px" tabIndex="7"
									type="text" maxLength="24" size="14" name="txtPriPhone" runat="server"></TD>
							<TD style="WIDTH: 129px">Fax</TD>
							<TD><INPUT class="InputText" id="txtHldrFAX" style="WIDTH: 150px; HEIGHT: 20px" tabIndex="10"
									type="text" maxLength="24" size="18" name="txtFAX" runat="server">
							</TD>
							<TD><asp:label id="lblDOB" runat="server" Width="88px" Font-Size="8.5pt">DOB</asp:label><asp:label id="lblInceptionDate" runat="server" Width="144px" Font-Size="8.5pt">Inception date(DOI)</asp:label></TD>
							<TD><INPUT class="InputText" id="txtHldrDOB" style="WIDTH: 99px; HEIGHT: 20px" type="text"
									maxLength="10" value="dd/mm/yyyy" name="Text1" runat="server" tabIndex="12"></TD>
						</TR>
						<TR>
							<TD style="HEIGHT: 19px">Alt Ph Ind&amp;No</TD>
							<TD style="WIDTH: 175px; HEIGHT: 19px"><SELECT id="lstHldrSecPhoneInd" style="WIDTH: 53px" tabIndex="7" name="lstHldrSecPhoneInd"
									runat="server"></SELECT>
								<INPUT class="InputText" id="txtHldrSecPhone" style="WIDTH: 120px; HEIGHT: 20px" tabIndex="7"
									type="text" maxLength="24" size="14" name="txtSecPhone" runat="server"></TD>
							<TD style="WIDTH: 129px; HEIGHT: 19px">Email</TD>
							<TD style="HEIGHT: 19px"><INPUT class="InputText" id="txtHldrEmail" style="WIDTH: 149px; HEIGHT: 20px" tabIndex="11"
									type="text" maxLength="50" size="19" name="txtHldrEmail" runat="server"></TD>
						</TR>
					</TABLE>
					<TABLE id="tabContent" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; DISPLAY: inline; BORDER-LEFT: 1px solid; BORDER-BOTTOM: 1px solid"
						cellSpacing="0" cellPadding="0" width="95%" border="0">
						<TR>
							<TD width="15%">&nbsp;</TD>
							<TD width="35%">&nbsp;</TD>
							<TD width="20%">&nbsp;</TD>
							<TD width="30%">&nbsp;</TD>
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
							<TD><INPUT class="InputText" id="txtHldrRBIAppDate" style="WIDTH: 99px; HEIGHT: 20px" tabIndex="8"
									type="text" maxLength="10" size="8" value="dd/mm/yyyy" name="Text1" runat="server"></TD>
						</TR>
						<TR>
							<TD><STRONG>For Foreigner</STRONG></TD>
							<TD></TD>
							<TD></TD>
							<TD></TD>
						</TR>
						<TR>
							<TD>SEBI Reg No</TD>
							<TD><INPUT class="InputText" id="txtHldrSEBIRegNo" style="WIDTH: 99px; HEIGHT: 20px" tabIndex="8"
									type="text" maxLength="24" size="8" name="txtSEBIRegDate" runat="server"></TD>
							<TD></TD>
							<TD></TD>
						</TR>
					</TABLE>
					<TABLE id="tabContent" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; DISPLAY: inline; BORDER-LEFT: 1px solid; BORDER-BOTTOM: 1px solid"
						cellSpacing="0" cellPadding="0" width="95%" border="0">
						<TR>
							<TD vAlign="top" colSpan="3">
								<TABLE id="tblSignatoriesDtls" cellSpacing="1" cellPadding="1" width="80%" bgColor="whitesmoke"
									border="0" runat="server">
									<TR>
										<TH>
											Reference</TH>
										<TH>
											Signatory Name</TH>
										<TH>
											Category</TH>
									</TR>
								</TABLE>
							</TD>
						</TR>
						<TR>
							<TD vAlign="top">&nbsp; <INPUT class="inputButton" id="cmdAddClientSignatory" onclick="cmdAddClientSignatory_onClick('','')"
									type="button" value="+" name="cmdAddClientSignatory" runat="server">&nbsp;<INPUT id="hdnRefNoSign" type="hidden" name="hdnRefNoSign" runat="server">
							</TD>
							<TD>&nbsp;</TD>
							<TD></TD>
						</TR>
						<TR>
							<TD><STRONG>Signature<INPUT id="hdnImageSrcNo" style="WIDTH: 19px; HEIGHT: 19px" type="hidden" size="1" name="hdnImageSrcNo"
										runat="server" value="1"> </STRONG>
							</TD>
							<TD>&nbsp;&nbsp;&nbsp;</TD>
							<TD></TD>
						</TR>
						<TR>
							<TD>Signature Image No
								<SELECT id="lstImageSrc" style="WIDTH: 120px" tabIndex="1" onchange="lstImageSrc_OnClick();"
									name="lstImageSrc" runat="server">
									<OPTION value="1" selected>POA Signature1</OPTION>
									<OPTION value="2">POA Signature2</OPTION>
									<OPTION value="3">POA Signature3</OPTION>
									<OPTION value="4">POA Signature4</OPTION>
									<OPTION value="5">POA Signature5</OPTION>
									<OPTION value="6">POA Signature6</OPTION>
									<OPTION value="7">POA Signature7</OPTION>
									<OPTION value="8">POA Signature8</OPTION>
									<OPTION value="9">POA Signature9</OPTION>
								</SELECT>&nbsp; Total Number Of Signature Images :&nbsp; <INPUT class="InputText" id="txtTotalNoOfImages" style="WIDTH: 40px; HEIGHT: 20px" tabIndex="1"
									readOnly type="text" maxLength="25" size="1" name="Text69" runat="server"></TD>
							<TD></TD>
							<TD></TD>
						</TR>
						<TR>
							<TD style="DISPLAY: none"><STRONG>Client Signature</STRONG></TD>
							<TD><STRONG>POA&nbsp;Signature</STRONG></TD>
							<TD></TD>
						</TR>
						<TR>
							<TD style="DISPLAY: none"><IMG id="imgClientSign" height="200" alt="Scan Signature " width="200" border="1" runat="server"></TD>
							<TD><IMG id="imgPoaSign" height="200" alt="Scan Signature " width="200" border="1" runat="server"></TD>
							<TD></TD>
						</TR>
						<TR>
							<TD style="DISPLAY: none" width="252"><INPUT class="inputbutton" id="btnScanClientImage" onclick="Signature_onclick('CLIENT');"
									type="button" value="Scan " name="btnScanClientImage"> <INPUT class="inputbutton" id="btnAttachClientImage" onclick="SignatureFile_onclick('CLIENT');"
									type="button" value="Attach" name="btnAttachClientImage">
							</TD>
							<TD vAlign="top"><INPUT class="inputbutton" id="btnScanPOAImage" onclick="Signature_onclick('POA');" type="button"
									value="Scan " name="btnScanPOAImage"> <INPUT class="inputbutton" id="btnAttachPOAImage" onclick="SignatureFile_onclick('POA');"
									type="button" value="Attach " name="btnAttachPOAImage"> <INPUT class="inputbutton" id="cmdDelete" onclick="cmdDelete_OnClick();" type="button"
									value="Delete " name="cmdDelete">
							</TD>
						</TR>
					</TABLE>
					<TABLE id="tabContent" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; BORDER-BOTTOM: 1px solid"
						tabIndex="2" cellSpacing="0" cellPadding="0" width="95%" border="0">
						<TR>
							<TD colSpan="3"><STRONG>Documents Received</STRONG></TD>
							<TD></TD>
						</TR>
						<TR>
							<TD colSpan="4"><asp:checkboxlist id=ChklstDocumentRecieved tabIndex=7 runat="server" DESIGNTIMEDRAGDROP="1083" Width="653px" DataTextField="DOC_DESCRIPTION" DataValueField="DOC_CODE" DataSource="<%# oDVRequiredDocuments %>" RepeatColumns="4" RepeatDirection="Horizontal" BorderWidth="1px" BorderStyle="Solid" BorderColor="#000000" Height="37px">
								</asp:checkboxlist></TD>
						</TR>
						<TR>
						</TR>
					</TABLE>
					<P>
						<TABLE class="clsTab" id="Table1" cellSpacing="1" cellPadding="1" width="100%" border="0">
							<TR>
								<TD style="HEIGHT: 46px" align="left"><asp:button id="cmdUserAccount" accessKey="B" tabIndex="200" runat="server" Width="80px" Height="20px"
										Text=" Back" CssClass="inputButton"></asp:button><asp:label id="lblStatus" runat="server" Width="120px" Font-Size="XX-Small" EnableViewState="False"
										ForeColor="WhiteSmoke"></asp:label><asp:label id="lblMsg" runat="server" Width="120px" ForeColor="White"></asp:label><asp:label id="lblClient" runat="server" Width="120px" Font-Size="XX-Small" EnableViewState="False"
										ForeColor="White" Font-Bold="True"></asp:label><INPUT id="chkRegisterOnly" type="checkbox" name="chkRegisterOnly" runat="server">&nbsp;RegisterOnly
								</TD>
								<TD style="HEIGHT: 46px" align="right"><INPUT id="hdnDefaultValuesXml" style="WIDTH: 18px; HEIGHT: 22px" type="hidden" size="1"
										name="hdnDefaultValues" runat="server"> <INPUT class="inputbutton" id="cmdClr" style="DISPLAY: none; WIDTH: 80px; HEIGHT: 20px"
										accessKey="c" onclick="clearDefaultValues(document.all);" type="button" value="Clear" name="cmdClr" runat="server">&nbsp;
									<INPUT class="inputbutton" id="cmdSaveDefaultValues" style="WIDTH: 80px; HEIGHT: 20px"
										accessKey="s" onclick="getDefaultValues(document.all);" type="button" value="Set" name="cmdSaveDefaultValues"
										runat="server"><INPUT class="inputButton" id="cmdSaveCopy" style="WIDTH: 80px; HEIGHT: 20px" accessKey="s"
										onclick="return SaveOnClick();" tabIndex="201" type="submit" value="Save " name="cmdSaveCopy" runat="server">
									<asp:button id="cmdAddNew" accessKey="N" tabIndex="200" runat="server" Width="90px" Height="20px"
										Text="New " CssClass="inputButton"></asp:button></TD>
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
			<DIV id="categoryDialog" onmouseleave="categoryDialog_onmouseleave();" style="Z-INDEX: 100; LEFT: 200px; VISIBILITY: hidden; POSITION: absolute; TOP: 10px; BACKGROUND-COLOR: gainsboro">
				<TABLE id="tblCategory">
					<TR>
						<TH>
							<FONT color="#00000">Select Category </FONT>
						</TH>
					</TR>
				</TABLE>
			</DIV>
	</body>
</HTML>
