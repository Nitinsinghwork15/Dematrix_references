<%@ Page language="c#" Codebehind="FrmNsdlInvAcct.aspx.cs"  AutoEventWireup="false" Inherits="eDPBOS.NSDL.FrmNsdlInvAcct" %>
<%@ Reference Page="ClientAccounts.aspx" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>Default</title>
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/DefaultValues.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../Core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/tabsheet.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/IndividualAccnt.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/validations.js"></SCRIPT>
		<SCRIPT language="Javascript"> 	
		var accntType = "";   
		var accntSubType = "";
		var sDateErrors = "";
		var XMLAccountTypes = "";
		var selectedCategoryTextBox; 
		var selectedCategoryHidden ;  
		var bServerError=false;
		var bLoadDefaults ;
        var refNo = 0 ; 
        
        function cmdBusinessNatureHelp_Onclick()
		{
			var retVal; 
			var oArg = new Object();	
			oArg.AcctType = 'ACTIVE';
			retVal = window.showModalDialog("Frame_CLI_BusinessNature.htm",oArg); 
			if(retVal != null)
			{			
				document.getElementById("txtNatureOfBusiness").value = retVal.sInstReason;
			}			
			return;
		}
        
        function ckhSecGetParAddress_Click()
		{	
				if (document.all("ckhSecGetParAddress").checked)
				{	
					document.all("chkSecHldrGetCoAddress").checked=false;
					document.all("txtSecAddrBuild").value
						= document.all("txtLAddress1").value ;
					document.all("txtSecStreet").value
						=document.all("txtLAddress2").value	;			
					document.all("txtSecLocality").value
						=document.all("txtLAddress3").value	;			
					document.all("txtSecCity").value
						=document.all("txtLAddress4").value;
					document.all("txtSecPin").value 				
						=document.all("txtLPIN").value;			
						
					document.all("txtSecPhone").value 				
						=document.all("txtLPhone").value;
						
					document.all("txtSecMobileNo").value 				
						=document.all("txtFstMobileNo").value;
					document.all("chkSecSMSFlag").checked
						=document.all("chkFstSMSFlag").checked;	
				} 
				else 
				{
					document.all("txtSecAddrBuild").value="";			
					document.all("txtSecStreet").value="";			
					document.all("txtSecLocality").value="";		
					document.all("txtSecCity").value="";			
					document.all("txtSecPin").value = "";									
					document.all("txtSecPhone").value = "";	
					document.all("txtSecMobileNo").value = "";
					document.all("chkSecSMSFlag").checked= false;	
				}
			}
			
			function chkSecHldrGetCoAddress_Click()
			{	
				if (document.all("chkSecHldrGetCoAddress").checked)
				{	
					document.all("ckhSecGetParAddress").checked=false;
					document.all("txtSecAddrBuild").value
						= document.all("txtFAddress1").value ;
					document.all("txtSecStreet").value
						=document.all("txtFAddress2").value	;			
					document.all("txtSecLocality").value
						=document.all("txtFAddress3").value	;			
					document.all("txtSecCity").value
						=document.all("txtFAddress4").value;
					document.all("txtSecPin").value 				
						=document.all("txtFZIP").value;			
						
					document.all("txtSecPhone").value 				
						=document.all("txtFPhone").value;
						
					document.all("txtSecMobileNo").value= "";
					document.all("chkSecSMSFlag").checked= false;
				} 
				else 
				{
					document.all("txtSecAddrBuild").value="";			
					document.all("txtSecStreet").value="";			
					document.all("txtSecLocality").value="";		
					document.all("txtSecCity").value="";			
					document.all("txtSecPin").value = "";									
					document.all("txtSecPhone").value = "";	
					document.all("txtSecMobileNo").value = "";
					document.all("chkSecSMSFlag").checked= false;	
				}
			}
			
			function chkThrdHldrGetCoAddress_Click()
			{	
				if (document.all("chkThrdHldrGetCoAddress").checked)
				{	
					document.all("ckhThrdGetParAddress").checked=false;
					document.all("txtThrdAddrBuild").value
						= document.all("txtFAddress1").value ;
					document.all("txtThrdStreet").value
						=document.all("txtFAddress2").value	;			
					document.all("txtThrdlocality").value
						=document.all("txtFAddress3").value	;			
					document.all("txtThrdCity").value
						=document.all("txtFAddress4").value;
					document.all("txtThrdPin").value 				
						=document.all("txtFZIP").value;			
						
					document.all("txtThrdPhone").value 				
						=document.all("txtFPhone").value;
						
					document.all("txtTrdMobileNo").value= "";
					document.all("chkTrdSMSFlag").checked= false;
				} 
				else 
				{
					document.all("txtThrdAddrBuild").value="";			
					document.all("txtThrdStreet").value="";			
					document.all("txtThrdlocality").value="";		
					document.all("txtThrdCity").value="";			
					document.all("txtThrdPin").value = "";									
					document.all("txtThrdPhone").value = "";	
					document.all("txtTrdMobileNo").value = "";
					document.all("chkTrdSMSFlag").checked= false;	
				}
			}
			
			function ckhThrdGetParAddress_Click()
			{	
				if (document.all("ckhThrdGetParAddress").checked)
				{	
					document.all("chkThrdHldrGetCoAddress").checked=false;
					document.all("txtThrdAddrBuild").value
						= document.all("txtLAddress1").value ;
					document.all("txtThrdStreet").value
						=document.all("txtLAddress2").value	;			
					document.all("txtThrdlocality").value
						=document.all("txtLAddress3").value	;			
					document.all("txtThrdCity").value
						=document.all("txtLAddress4").value;
					document.all("txtThrdPin").value 				
						=document.all("txtLPIN").value;			
						
					document.all("txtThrdPhone").value 				
						=document.all("txtLPhone").value;
						
					document.all("txtTrdMobileNo").value 				
						=document.all("txtFstMobileNo").value;
					document.all("chkTrdSMSFlag").checked
						=document.all("chkFstSMSFlag").checked;	
				} 
				else 
				{
					document.all("txtThrdAddrBuild").value="";			
					document.all("txtThrdStreet").value="";			
					document.all("txtThrdlocality").value="";		
					document.all("txtThrdCity").value="";			
					document.all("txtThrdPin").value = "";									
					document.all("txtThrdPhone").value = "";	
					document.all("txtTrdMobileNo").value = "";
					document.all("chkTrdSMSFlag").checked= false;	
				}
			}
     
     //If optGuardian checked 
     function optMinorGuardian_Click()
     {		
		
			document.all("txtSecHolderName").value="";
			document.all("txtSecFHName").value="";
			document.all("txtSecAddrBuild").value="";			
			document.all("txtSecStreet").value="";			
			document.all("txtSecLocality").value="";		
			document.all("txtSecCity").value="";			
			document.all("txtSecPin").value = "";									
			document.all("txtSecPhone").value = "";	
			document.all("txtSecMobileNo").value = "";
			document.all("chkSecSMSFlag").checked= false;
			
			document.all("txtTrdHolderName").value="";
			document.all("txtTrdFHName").value="";
			document.all("txtThrdAddrBuild").value="";			
			document.all("txtThrdStreet").value="";			
			document.all("txtThrdlocality").value="";		
			document.all("txtThrdCity").value="";			
			document.all("txtThrdPin").value = "";									
			document.all("txtThrdPhone").value = "";	
			document.all("txtTrdMobileNo").value = "";
			document.all("chkTrdSMSFlag").checked= false;
     }
     
     
     function cmdKYCCompliance_click()
     {
   
		var OArg = new Object();

		var strClientId = document.all("lblClient").innerText;
		var obj = new String();
		 
		strClientId = strClientId.substring(8,16);
		
		OArg.ClientId = strClientId;
		OArg.AcctId = document.all("hdnSelectedItem").value;
		OArg.FirstHolderName = document.all("txtName").value;
		OArg.SecondHolderName = document.all("txtSecHolderName").value;
		OArg.ThirdHolderName = document.all("txtTrdHolderName").value;
		
		window.showModalDialog("FrameKYCComplianceDetails.htm",OArg);
		
     }
     
    function lstRelation_onChange()
    {
		if(document.all("lstRelation").value=="1" || document.all("lstRelation").value=="2" || document.all("lstRelation").value=="3" || document.all("lstRelation").value=="4" )
		{
			document.all("chkMinor").disabled=true;
		}
		else
		{
			document.all("chkMinor").disabled=false;
		}
    }
        
	function txtName_OnChange()
	{
		if(! ValidateName(document.all("txtName").value))
		{
			alert("Invalid Name");	
			document.all("txtName").value="";
			document.all("txtName").focus();
		}
		
	}
	function txtShortName_OnChange()
	{
		if(! ValidateName(document.all("txtShortName").value))
		{
			alert("Invalid Short Name");	
			document.all("txtShortName").value="";
			document.all("txtShortName").focus();
		}
	
	}  
	
	function txtHolderFHName_OnChange()
	{
		if(! ValidateName(document.all("txtHolderFHName").value))
		{
			alert("Invalid Name");	
			document.all("txtHolderFHName").value="";
			document.all("txtHolderFHName").focus();
		}
		//ValidateName(document.all("txtHolderFHName").value);
	} 
	function txtContactPerson_OnChange()
	{
		if(! ValidateName(document.all("txtContactPerson").value))
		{
			alert("Invalid Name");	
			document.all("txtContactPerson").value="";
			document.all("txtContactPerson").focus();
		}
		//ValidateName(document.all("txtContactPerson").value);
	} 
	function txtSecHolderName_OnChange()
	{
		if(! ValidateName(document.all("txtSecHolderName").value))
		{
			alert("Invalid Name");	
			document.all("txtSecHolderName").value="";
			document.all("txtSecHolderName").focus();
		}
		//ValidateName(document.all("txtSecHolderName").value);
	} 
	function txtSecFHName_OnChange()
	{
		if(! ValidateName(document.all("txtSecFHName").value))
		{
			alert("Invalid Name");	
			document.all("txtSecFHName").value="";
			document.all("txtSecFHName").focus();
		}
		//ValidateName(document.all("txtSecFHName").value);
	} 
	function txtTrdHolderName_OnChange()
	{
		if(! ValidateName(document.all("txtTrdHolderName").value))
		{
			alert("Invalid Name");	
			document.all("txtTrdHolderName").value="";
			document.all("txtTrdHolderName").focus();
		}
		//ValidateName(document.all("txtTrdHolderName").value);
	} 
	function txtTrdFHName_OnChange()
	{
		if(! ValidateName(document.all("txtTrdFHName").value))
		{
			alert("Invalid Name");	
			document.all("txtTrdFHName").value="";
			document.all("txtTrdFHName").focus();
		}
		//ValidateName(document.all("txtTrdFHName").value);
	}
	function txtBnkName_OnChange()
	{
		if(! ValidateName(document.all("txtBnkName").value))
		{
			alert("Invalid Bank Name");	
			document.all("txtBnkName").value="";
			document.all("txtBnkName").focus();
		}
		//ValidateName(document.all("txtBnkName").value);
	}  
	
	function txtMinorNomGrdName_onChange()
	{
		if(! ValidateName(document.all("txtMinorNomGrdName").value))
		{
			alert("Invalid Guardian Name");	
			document.all("txtMinorNomGrdName").value="";
			document.all("txtMinorNomGrdName").focus();
		}
	}
	
	function txtMinorNomGrdAdd4_onChange()
	{
		if(! ValidateName(document.all("txtMinorNomGrdAdd4").value))
		{
			alert("Invalid Guardian City");	
			document.all("txtMinorNomGrdAdd4").value="";
			document.all("txtMinorNomGrdAdd4").focus();
		}
	}
	
	function txtNGName_onChange()
	{
		if(! ValidateName(document.all("txtNGName").value))
		{
			alert("Invalid Nominee Name");	
			document.getElementById("txtNGName").value="";
			document.getElementById("txtNGName").focus();
		}
	}
	
	function txtNGAddress4_onChange()
	{
		if(! ValidateName(document.all("txtNGAddress4").value))
		{
			alert("Invalid Nominee City");	
			document.all("txtNGAddress4").value="";
			document.all("txtNGAddress4").focus();
		}
	}
	
	function txtFAddress4_onChange()
	{
		if(! ValidateName(document.all("txtFAddress4").value))
		{
			alert("Invalid City");	
			document.all("txtFAddress4").value="";
			document.all("txtFAddress4").focus();
		}
	}
	
	function txtLAddress4_onChange()
	{
		if(! ValidateName(document.all("txtLAddress4").value))
		{
			alert("Invalid City");	
			document.all("txtLAddress4").value="";
			document.all("txtLAddress4").focus();
		}
	}
	
	function txtSecCity_onChange()
	{
		if(! ValidateName(document.all("txtSecCity").value))
		{
			alert("Invalid City");	
			document.all("txtSecCity").value="";
			document.all("txtSecCity").focus();
		}
	}
	
	function txtThrdCity_onChange()
	{
		if(! ValidateName(document.all("txtThrdCity").value))
		{
			alert("Invalid City");	
			document.all("txtThrdCity").value="";
			document.all("txtThrdCity").focus();
		}
	}

	function chkMinor_onclick(isMinorFlag)	
	{
		if(isMinorFlag==true)
		{
			document.all("pnlMinorNomineeGuardianDetails").style.display="inline"
		}
		else
		{
			document.all("pnlMinorNomineeGuardianDetails").style.display="none"
		}
	}
	function lstAcctSubType_onChange12()
	{
		// jaz
		// alert(document.all(lstAcctSubType).selectedIndex);
		//jzzz
		var AcctSubType=""; 
		AcctSubType = document.all("lstAcctSubType").value;
		// alert("AcctSUBType: "+AcctSubType);
		if(AcctSubType=="HUF")
		{
			document.all("optNominee").disabled = true;
			document.all("optGuardian").disabled = true;
		}
		else
		{
			document.all("optNominee").disabled = false;
			document.all("optGuardian").disabled = false;;
		}
		
	}
	function OnSMSFlagChange(MobileNo,chkSMSflag)
	{
		if(chkSMSflag.checked == true)
		{
			if(document.all(MobileNo).value.length < 10)
			{
				alert("Invalid Mobile No. Please Enter Valid mobile no. , \nSMS is allowed only on valid mobile number.");
				chkSMSflag.checked = false;			
			}
		}
	}
	function OnSecHolderPanCheck_Click()
	{
	// jazz
		
		if(document.all("txtSecHolderName").value.length == 0)
		{
			alert ("Please Enter Second Holder Name.");
			document.all("txtSecPAN").disabled = false;
			//document.all("chkSecondHolderPanNo").checked = false;		
			
			return false;
		}
		else
		{
			//alert(2);	
			if(document.all("chkSecondHolderPanNo").checked == true )
			{
				document.all("txtSecPAN").disabled = false;
				
				//document.all("txtSecPAN").style.display == "inline";
				//alert(1);
				
			}
			else
			{
				document.all("txtSecPAN").value = "";
				document.all("txtSecPAN").disabled = true;
				//alert("document.all(txtSecPAN).Text is: "+document.all("txtSecPAN").Text);
				//document.all("txtSecPAN").style.display == "blocked";
				//alert(2);
			}
			return true;
		}
		
	}
	function OnThirdHolderPanCheck_Click()
	{
	// jagg
	//alert(document.all("txtTrdHolderName").value.length);
		if(document.all("txtTrdHolderName").value.length == 0)
		//if(document.all("txtTrdHolderName").length == 0)
		{
			//document.all("txtTrdHolderName").checked = false;		
			alert ("Please Enter Third Holder Name.");
			return false;
		}
		else
		{
			if(document.all("chkThirdHolderPanNo").checked == true )
			{
				
				document.all("txtTrdPAN").disabled = false;
				//document.all("txtSecPAN").style.display == "inline";
				//alert(1);
				
			}
			else
			{
				
				document.all("txtTrdPAN").value = "";
				document.all("txtTrdPAN").disabled = true;
				//document.all("txtSecPAN").style.display == "blocked";
				//alert(2);
			}
			return true;
		}	
		
	}
		
	function body_onload()
	{
		if(document.all("hdnCommand").value=="VIEW")
		{
			document.all("btnAttachClientImage").disabled=true;
			document.all("btnScanClientImage").disabled=true;
			document.all("btnScanPOAImage").disabled=true;
			document.all("btnAttachPOAImage").disabled=true;
		}
	
			document.all("txtContactPerson").value = ""; 
			document.all("txtCAddress1").value = "";
			document.all("txtCAddress2").value = "";
			document.all("txtCAddress3").value = "";
			document.all("txtCAddress4").value = "";
			document.all("txtCPIN").value = "";
			document.all("txtCPhone").value = "";
			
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
		if(document.all("optNominee").checked == true)
		{
			optNominee_onclick();
			chkMinor_onclick(document.all("chkMinor").checked); 
		}
		if(document.all("optGuardian").checked == true)
		{			
			optGuardian_onclick();
		}
		if(document.all("optNone").checked == true)
			optNone_onclick();			
		lstAccntType_onchange();	
		cmdShowPayment_Click("-");
		try
		{
		document.all("txtBranchCode").focus();
		}
		catch(e)
		{}
		//alert(document.all("lstAccntType").value);
		//alert(document.all("lstAcctSubType").value);
		// 02-01-2007
		if(document.all("lstAccntType").value == 4)
		{
			if(document.all("lstAcctSubType").value == 3)
			{
				disableNomineeGardianFields();
			}
		}
		
		if(document.all("lstAccntType").value == 1)
		{
			if(document.all("lstAcctSubType").value == 3)
			{
					document.all("txtSecHolderName").value = "";
					document.all("txtSecFHName").value = "";
					document.all("txtSecPAN").value = "";
					document.all("txtSecMapinId").value = "";
					document.all("txtSecMobileNo").value = "";
					document.all("txtSecEmailId").value = "";

					document.all("chkSecSMSFlag").checked = false;

					document.all("txtTrdHolderName").value = "";
					document.all("txtTrdFHName").value = "";
					document.all("txtTrdPAN").value = "";
					document.all("txtTrdMapinId").value = "";
					document.all("txtTrdMobileNo").value = "";
					document.all("txtTrdEmailId").value = "";

					document.all("chkTrdSMSFlag").checked = false;
					
					document.all("txtSecHolderName").readOnly = "readOnly";

					document.all("txtSecFHName").readOnly = "readOnly";
					document.all("txtSecPAN").readOnly = "readOnly";
					document.all("txtSecMapinId").readOnly = "readOnly";
					document.all("txtSecMobileNo").readOnly = "readOnly";
					document.all("txtSecEmailId").readOnly = "readOnly";

					document.all("txtTrdHolderName").readOnly = "readOnly";
					document.all("txtTrdFHName").readOnly = "readOnly";
					document.all("txtTrdPAN").readOnly = "readOnly";
					document.all("txtTrdMapinId").readOnly = "readOnly";
					document.all("txtTrdMobileNo").readOnly = "readOnly";
					document.all("txtTrdEmailId").readOnly = "readOnly";
					
					document.all("optNone").checked = true;
					document.all("optNominee").disabled = true;
					document.all("optGuardian").disabled = true;
			}
		}	
		var sImgLink ="";
		if(document.all("hdnSelectedItem").value != "" && document.all("hdnSelectedItem").value != "0")
		{
			if(sImgLink == "")
			{
				sImgLink="signature.aspx?reqId=GET&ACCT_ID="+document.all("hdnSelectedItem").value+"&SIGTYPE=CLIENT";
				///document.all("imgClientSign").src=sImgLink;
			}
		}
		//Change to show the signature to branches on the basis of key value settings
		//instead hardcoding 
		var ShowSignature = true;
		var ShowSignatureToBranches = false;
		var sHeadOfficeLocationId = '000000';
		ShowSignature=getKeyValueSetting('ShowSignature','NSDL') ;
		ShowSignatureToBranches=getKeyValueSetting('ShowSignatureToBranches','NSDL') ;

		var CurrLocationId = window.parent.frames("Header").document.all("lblBranch").innerText;
		if(CurrLocationId != sHeadOfficeLocationId && ShowSignatureToBranches == false)
		{
			document.all("imgClientSign").src="";
			document.all("imgPoaSign").src="";
		}
		var KYCKeyValue=getKeyValueSetting('SUPPORT_KYC_COMPLIANCE','NSDL'); 
		if(KYCKeyValue=="TRUE")
			document.all("cmdKYCCompliance").disabled=false;
		else
			document.all("cmdKYCCompliance").disabled=true;
			
	}	
function disableNomineeGardianFields() 
{
	document.all("txtSecHolderName").value = "";
	document.all("txtSecFHName").value = "";
	document.all("txtSecPAN").value = "";
	document.all("txtSecMapinId").value = "";
	document.all("txtSecMobileNo").value = "";
	document.all("txtSecEmailId").value = "";

	document.all("chkSecSMSFlag").checked = false;

	document.all("txtTrdHolderName").value = "";
	document.all("txtTrdFHName").value = "";
	document.all("txtTrdPAN").value = "";
	document.all("txtTrdMapinId").value = "";
	document.all("txtTrdMobileNo").value = "";
	document.all("txtTrdEmailId").value = "";

	document.all("chkTrdSMSFlag").checked = false;
	
	document.all("txtSecHolderName").readOnly = "readOnly";

	document.all("txtSecFHName").readOnly = "readOnly";
	document.all("txtSecPAN").readOnly = "readOnly";
	document.all("txtSecMapinId").readOnly = "readOnly";
	document.all("txtSecMobileNo").readOnly = "readOnly";
	document.all("txtSecEmailId").readOnly = "readOnly";

	document.all("txtTrdHolderName").readOnly = "readOnly";
	document.all("txtTrdFHName").readOnly = "readOnly";
	document.all("txtTrdPAN").readOnly = "readOnly";
	document.all("txtTrdMapinId").readOnly = "readOnly";
	document.all("txtTrdMobileNo").readOnly = "readOnly";
	document.all("txtTrdEmailId").readOnly = "readOnly";
	
	document.all("optNone").checked = true;
	document.all("optNominee").disabled = true;
	document.all("optGuardian").disabled = true;
}	
 function loadDefaultValues2()
  {
	var objXMLDOM = new ActiveXObject("Microsoft.XMLDOM");		
	if(!objXMLDOM.loadXML(XMLDefaultValues.xml))
	{		
		var Err = "Default value XML incorrect" ;
		alert(Err);		
	}
	else
	{
		var nodes = objXMLDOM.getElementsByTagName("CONTROL");						
		for(var i=0 ; i < nodes.length ; i++)
		{				
			var oElement;								
			var cntrlName = nodes.item(i).childNodes.item(0).text					
			oElement = document.all(nodes.item(i).childNodes.item(0).text);
			if (oElement != null)
			{					
				switch (nodes.item(i).childNodes.item(2).text)
				{
				case  "TEXT"	 :
				oElement.value = nodes.item(i).childNodes.item(1).text
				break; 
				case  "SELECT"   :
				oElement.selectedIndex = nodes.item(i).childNodes.item(1).text
				break; 
				case  "CHECKBOX" :
				if (nodes.item(i).childNodes.item(1).text == "TRUE")
					{						
						oElement.checked = true ;						
					}
				else 
					{					
						oElement.checked = false ;
					}
				break; 				
				}
				///oElement.value = nodes.item(i).childNodes.item(1).text;				
				///alert("Value " + oElement.value);
				///alert("Name  " + oElement.name);
			}
		}				
    } 
 }
	
function  chkCopyDivBankOnclick()
		{
			if (document.all("chkCopyDivBank").checked)
			{
				document.all("txtCBankAcctNumber").value  = document.all("txtBnkAccntNo").value ;					
				document.all("lstCBankAccntType").value  = document.all("lstBnkAccntType").value ;		
				
				var txtCBankCode = document.all("txtCBankCode");
				var hdnBnkBranchCode = document.all("hdnBnkBranchCode");
				if(trim(txtCBankCode.value) != "" && hdnBnkBranchCode.value == "")
				{// do not overwrite
					
				}
				else
				{// overwrite
					document.all("txtCBankName").value   = document.all("txtBnkName").value ;					
					document.all("txtCBankCode").value  =  document.all("hdnBnkBranchCode").value ;									
					document.all("txtCMICR").value  = document.all("txtBnkMICR").value ;					
					document.all("txtCBranchName").value = document.all("txtBnkAddress").value ;					
				}
			}
		}
		
		function cmdPaymentBankBtn_onClick()
		{
			var oArg = null;
			var retVal = window.showModalDialog("../core/frameBankSearch.htm",oArg);			
			if (retVal != null)
			{   
				document.getElementById("txtCBankCode").value = retVal.BranchCode;
				document.getElementById("txtCBankName").value = retVal.BankName ;
				document.getElementById("txtCBranchName").value = retVal.BranchName;
				
//				document.getElementById("txtCBankName").title = retVal.BankName 
//					+ "(" +retVal.BranchName  + ")";
				document.getElementById("txtCMICR").value = retVal.MICR;
			}
			else
			{
				/*document.getElementById("txtCBankCode").value = "";
				document.getElementById("txtCBankName").value = "";
				document.getElementById("txtCBranchName").value = "";
				document.getElementById("txtCMICR").value = "";*/
			}			
		}
		function cmdBillScheme_onclick()
		{
			var oArg = null;
			var retVal = window.showModalDialog("../nsdl/frameBillSchemeHelpList.htm",oArg,"dialogHeight:400px");			
			if (retVal != null) 
			{
			    document.all("lstStatementFrequency").focus();
				document.getElementById("txtBillScheme").value = retVal.SchemeCode;				
				document.getElementById("txtBillSchemeDesc").value = retVal.SchemeDesc;
			}			
		}
		function txtBillScheme_onChange()
		{			
			document.getElementById("txtBillSchemeDesc").value = "";
		}
		function cmdDivBankSearch_onClick()
		{
			var oArg = null;
			var retVal = window.showModalDialog("../core/frameBankSearch.htm",oArg);			
			if (retVal != null)
			{				
			   document.all("lstBnkAccntType").focus();
				if(trim(retVal.BankName) != "")
					document.getElementById("txtBnkName").value = retVal.BankName; 
					//	+ "(" +retVal.BranchName  + ")";
				if(trim(retVal.BankName) != "")		
					document.getElementById("txtBnkName").title = retVal.BankName 
						+ "(" +retVal.BranchName  + ")";						
				
				//alert(retVal.Add1);	
				document.getElementById("txtBnkMICR").value = retVal.MICR;	
				document.getElementById("txtBnkAddress").value = retVal.BranchName;	
				document.getElementById("txtBnkAddress2").value = retVal.Add1;	
				document.getElementById("txtBnkAddress3").value = retVal.Add2;	
				document.getElementById("txtBnkAddress4").value = retVal.Add3;	
				document.getElementById("txtBnkPIN").value = retVal.Pin;					
				document.getElementById("hdnBnkBranchCode").value = retVal.BranchCode ; 
			}
		}		
		function lstAccntType_onchange()
		{		
		var lstElement = document.getElementById("lstAccntType")
		document.all("hdnAcType").value = document.all("lstAccntType").value  ;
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
		if (nodes.item(i).childNodes.item(0).text == selectedItem )
		{
			//alert(nodes.item(i).childNodes.item(0).text +":"+nodes.item(i).childNodes.item(2).text +":"+ nodes.item(i).childNodes.item(1).text );						
			newoption = document.createElement("OPTION");			
			newoption.text = nodes.item(i).childNodes.item(2).text  ;			
			newoption.value = nodes.item(i).childNodes.item(1).text ;										
			if (accntSubType != null &&  newoption.value == accntSubType)	
				{								
				newoption.selected = true ;	
				}
			document.getElementById("lstAcctSubType").add(newoption);				
			}			
		  }
		 }	
		 // display hide foreign address field 
		 var foreignAddressPanel = document.getElementById("pnlForeignAddress");
		 foreignAddressPanel.style.visibility = "visible";
		/*// if ( event.srcElement != null)
		 if ( lstElement != null)
			{
				//var selectedElement = event.srcElement.value ;			 
				var selectedElement = lstElement.value ;			 
				if (selectedElement==4 || selectedElement == 7 )			
				foreignAddressPanel.style.visibility = "visible";						
				else 		 						
				foreignAddressPanel.style.visibility = "hidden";							
			}
			*/
		if(document.all("lstAccntType").value == 1)
		 {
		    document.all("txtRBIRefNo").readOnly  = true;
		    document.all("txtRBIApprovalDate").readOnly  = true;
		    document.all("txtRBIRefNo").value = "";
		    document.all("txtRBIApprovalDate").value = "dd/mm/yyyy";
		 }	
		 else
		 {
		    document.all("txtRBIRefNo").readOnly  = false;
		    document.all("txtRBIApprovalDate").readOnly  = false;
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
		
		function CheckFor_Changes(f)
		{
			for(var i = 0; i < f.length; i++)
			{
				var e = f[i];    
				
				if (e.type == "text" || 
					e.type == "checkbox")
				{
					var retval=isChanged(e);
					if(retval==true)
					{
					 return true;
					}
				}
					
					
					
				if(
					e.name == "lstAddressPref" ||
					e.name == "lstBnkAccntType" ||
					e.name == "lstCBankAccntType" ||
					e.name == "lstStatementFrequency" ||
					e.name == "optNominee" ||
					e.name == "lstRelation" ||
					e.name == "optGuardian" ||
					e.name == "optNone" )
				{
					var retval1=isChanged(e);
					if(retval1==true)
					{
					 return true;
					}
				}
			}   
			   
			return false;
		}
		
		function cmdSave_onClick() 
		{
		
			if(document.all("optGuardian").checked == true)
			{	//if option guardian checked.				
				document.all("ckhSecGetParAddress").checked = false;	
				document.all("ckhThrdGetParAddress").checked = false;	
				document.all("chkSecHldrGetCoAddress").checked = false;
				document.all("chkThrdHldrGetCoAddress").checked = false;	
				optMinorGuardian_Click();
			}
			
			var retval=true;
			document.all("cmdSave").style.display="None";
			
			if(document.all("lstAccntType").disabled!=false )
				retval=CheckFor_Changes(document.forms[0].all);
				
			if(retval==false)
			{
			 alert("No Details modified on the form,\nPlease update any of the allowed data before proceeding.");
			 document.all("cmdSave").style.display="inline";
			 return false;
			}
			
			var isValid ;
			var isDateValid ;			
			isValid  = validateEntryForm();
			isDateValid = validateDates();
			if (isValid && isDateValid)
			{		
				
				return true ;
			}
			else 
			{
				
				document.getElementById("errorDialog").style.visibility = "visible" ;	   
				cmd_DisplayErrDialog_onclick();	
				var errDlg = parent.frames("main").Tblerror ;	
				if (errDlg.style.display == "none")
					errDlg.style.display = "inline";			
					
				document.all("cmdSave").style.display="inline";
				return false ;		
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
	function validateDates()
	{
		sDateErrors="";
		if (document.all("txtRBIApprovalDate").value != "dd/mm/yyyy")
		{
			var BusinessDate = window.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;
			var ExecutionDate = document.all("txtRBIApprovalDate").value;

			if((isDate(ExecutionDate,"dd-MM-yyyy")) || (isDate(ExecutionDate,"dd/MM/yyyy")))
			{
			var retValCompare = compareDates(ExecutionDate,BusinessDate);
				if(!retValCompare)
				{ 
					sDateErrors = "Financial : RBI Approval Date must be less or equal to Business Date.";
					populateErrorTable(sDateErrors);
				}
			}	
		}
		//Holder 
		if (document.all("txtHolderDOB").value != "dd/mm/yyyy")
		{
			var BusinessDate = window.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;
			var ExecutionDate = document.all("txtHolderDOB").value;

			if((isDate(ExecutionDate,"dd-MM-yyyy")) || (isDate(ExecutionDate,"dd/MM/yyyy")))
			{
			var retValCompare = compareDates(ExecutionDate,BusinessDate);
				if(!retValCompare)
				{
					sDateErrors= "Holder/Nominee:Applicant DOB Date must be less or equal to Business Date.";
					populateErrorTable(sDateErrors);
				}
			}	
		}
		//Nominee
		if (document.all("txtNomineeDOB").value != "dd/mm/yyyy")
		{	
			var BusinessDate = window.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;
			var ExecutionDate = document.all("txtNomineeDOB").value;

			if((isDate(ExecutionDate,"dd-MM-yyyy")) || (isDate(ExecutionDate,"dd/MM/yyyy")))
			{
			var retValCompare = compareDates(ExecutionDate,BusinessDate);
				if(!retValCompare)
				{
					sDateErrors= "Nominee :Nominee DOB must be less or equal to Business Date";
					populateErrorTable(sDateErrors);
				}
			}
		}
		if (sDateErrors.trim().length > 0)
		{
				return false;
		}
		else
		{
				return true;
		}
	}
	//-------------------------------------------------
	function isNewValidation(strValidationMsg)
		{		
			oTable = document.all("Tblerror");
			var nrows = oTable.rows.length ;
			var i = 0 ;			
			var strTmpMsg ;
			for (i=0 ;i<nrows ;i++)
			{
			  strTmpMsg =  oTable.rows(i).cells(0).innerHTML.trim();
			  ///alert(strTmpMsg.toUpperCase() +":::::"+strValidationMsg.toUpperCase());
			  if(strTmpMsg.toUpperCase().trim() == strValidationMsg.toUpperCase().trim())
				{
			
					return false; 			 
				}
			}
			return true;				
		}
	
	//-----------------------------------	
	function populateErrorTable(sErrMsg) 	
	{	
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
					newErrorCell.innerHTML = innrHtml;						
				}		
		return ;	
	}
	//---------------------
	function clearErrorTable()
	{
		var oTable;
		oTable = document.all("Tblerror");	
		for (curr_row = oTable.rows.length-1 ; curr_row >= 0  ; curr_row--)
		{	 
		oTable.deleteRow(curr_row);  	 
		}	
	}		
	function  cmdRemoveSignatory_onClick(targetRow)
	{		
		oTable = document.all("tblSignatories")	;		

		if((targetRow.all("txtCategoryvalue").value*1) <= (3) )
			return;

		var rowIndex = 	targetRow.rowIndex ;
		oTable.deleteRow(rowIndex);		
			
		if((oTable.rows.length) == rowIndex )
		document.all("hdnRefNo").value = (document.all("hdnRefNo").value *1 )- 1 ;
	}	
	function cmdAddSignatory_onClick(signame,category)
	{
		//alert("inside cmdAddSignatory_onClick");
		var oTable;
		var newRow;
		var newCell;
		refNo = document.all("hdnRefNo").value  ;
		refNo = (refNo*1) + 1 ;
		document.all("hdnRefNo").value = refNo ;
		oTable = document.all("tblSignatories");				
		newRow = oTable.insertRow();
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
		newCell.innerHTML = "<INPUT class='inputButton' id='cmdRemoveSignatory' style='WIDTH: 15px; HEIGHT: 18px' onclick='cmdRemoveSignatory_onClick("+id+")' type='button' value='-' name='cmdRemoveSignatory'>" 	;	
		
	}
	
	function CategoryVal(CategoryVal)
	 {
	   //alert("inside CategoryVal");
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
	//-------------------------------			
	function txtCategoryText_onclick()
	{
		
		//alert("inside txtCategoryText_onclick");	
		var oDialog ; 
		var oTable ;
		var oSourceButton;
		var newRow ;
		var newCell ;	
		//document.getElementById("categoryDialog").style.visibility = "visible"  ;	
		oTable = document.all("tblCategory");
		oDialog = document.all("categoryDialog");	
		//oDialog.style.visibility = "visible";				
		
		oDialog.style.left = event.clientX;
		oDialog.style.top =  event.clientY ;	
		
		selectedCategoryTextBox = window.event.srcElement ;
		selectedCategoryHidden = window.event.srcElement.parentElement.children.item(1) ;
				
		// clear table 
		for (curr_row = oTable.rows.length -1 ; curr_row >= 1  ; curr_row--)
		{	 
		oTable.deleteRow(curr_row);  	 
		}	
		
		if(document.all("txtName").value.toString() != "")
			{
			
			//1st Holder Authorised signaroty 		
			newRow = oTable.insertRow();				
			newRow.attachEvent("onclick", selectCategory);			
			newRow.style.cursor = "HAND";
			newCell =  newRow.insertCell();	
			newCell.innerHTML = "1st Holder Authorised signaroty";		
			newCell =  newRow.insertCell();	
			newCell.innerHTML = "11";	
			}
			
			if(document.all("txtSecHolderName").value.toString() != "")
			{		
			//2nd  Holder Authorised signaroty 
			newRow = oTable.insertRow();		
			newRow.attachEvent("onclick", selectCategory );
			newRow.style.cursor = "HAND";
			newCell =  newRow.insertCell();	
			newCell.innerHTML = "2nd  Holder Authorised signaroty ";			
			newCell =  newRow.insertCell();	
			newCell.innerHTML = "12";	
			}
			
			if(document.all("txtTrdHolderName").value.toString() != "")
			{		
			//3rd Holder Authorised signaroty 
			newRow = oTable.insertRow();			 			
			newRow.attachEvent("onclick", selectCategory);
			newRow.style.cursor = "HAND";
			newCell =  newRow.insertCell();	
			newCell.innerHTML = "3rd Holder Authorised signaroty";	
			newCell =  newRow.insertCell();	
			newCell.innerHTML = "13";	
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
	
	//----------- Toggle, display for error message table	
	var oPopup = window.createPopup();

	function cmd_DisplayErrDialog_onclick()
	{
	
		var errDlg = parent.frames("main").Tblerror ;	
		if (errDlg.style.display == "none")
			errDlg.style.display = "inline";
		else		
			errDlg.style.display = "none";
	//	showPopupErrorDialog();		
	}
	function showPopupErrorDialog()
	{
		var errDlg = parent.frames("main").Tblerror ;	
	//	alert(errDlg.parentElement.innerHTML);
		var oPopupBody = oPopup.document.body;
		//oPopupBody.style.backgroundColor = "lightyellow";
		oPopupBody.style.border = "solid black 1px";  
		oPopupBody.style.font = "normal 14pt tahoma";  
		oPopupBody.style.overflow = "scroll";
		oPopupBody.style.filter = "progid:DXImageTransform.Microsoft.Gradient(GradientType=0, StartColorStr=gold, EndColorStr=#FFFFFF)"
		oPopupBody.innerHTML = "<TABLE style=\"font:normal 14pt tahoma\">"+errDlg.innerHTML +	"</TABLE>";
		oPopup.show(100, 100, 400, 200, document.body);
    }
	
	var tempName	 ;
	var tempAddress1;
	var tempAddress2;
	var tempAddress3;
	var tempAddress4;
	var tempZip ;
	var tempRelation;
	var tempIsMinor ;
	var tempDob  ;
	
		
	function cmdNomineeChange_onclick()
	{
	//document.all("chkCopyToNGAddress").checked =false;
	document.all("chkCopyToNGAddress").disabled = false;
	//document.all("cmdNomineeDone").style.display ="inline" ;
	document.all("cmdNomineeCancel").style.display ="inline" ;
	document.all("cmdNomineeChange").style.display = "none"		
	document.all("txtNGName").disabled= false ; 	
	document.all("txtNGAddress1").disabled= false ; 
	document.all("txtNGAddress2").disabled= false ; 
	document.all("txtNGAddress3").disabled= false ; 
	document.all("txtNGAddress4").disabled= false ; 
	document.all("txtNGZIP").disabled= false ; 
	document.all("lstRelation").disabled= false ; 
	document.all("chkMinor").disabled= false ; 
	document.all("txtNomineeDOB").disabled= false ; 
	
	 tempName	 =   document.all("txtNGName").value;
	 tempAddress1=	document.all("txtNGAddress1").value;
	 tempAddress2=	document.all("txtNGAddress2").value;
	 tempAddress3=	document.all("txtNGAddress3").value;
	 tempAddress4 =  document.all("txtNGAddress4").value;
	 tempZip = document.all("txtNGZIP").value;
	 tempRelation = document.all("lstRelation").value;
	 tempIsMinor = document.all("chkMinor").checked;
	 tempDob  =document.all("txtNomineeDOB").value;
	
	
	
	
	}
	function  cmdNomineeDone_onclick()
	{	
	var account = document.all("hdnSelectedItem").value ;
	var user = document.all("hdnSessionUser").value ; 
	var Name  = document.all("txtNGName").value ; 
	var Address1 = document.all("txtNGAddress1").value ; 
	var Address2 = document.all("txtNGAddress2").value ; 
	var Address3 = document.all("txtNGAddress3").value ; 
	var Address4 = document.all("txtNGAddress4").value ; 
	var ZIP =  document.all("txtNGZIP").value ; 	
	var Relation = document.all("lstRelation").value ;
	var isMinor = document.all("chkMinor").checked ; 
	var date = document.all("txtNomineeDOB").value  ;	
	
	var objXmlDom = new ActiveXObject("Microsoft.XMLDOM");
	var objHTTP = new ActiveXObject("Microsoft.XMLHTTP");
	//FrmNsdlInvAcct.aspx?op_id=CHANGE_NOMINEE
	var szRequest = "";
	szRequest = "&ACCT_ID=" + account
	szRequest += "&USER=" + user
	szRequest += "&NAME=" + Name 
	szRequest += "&ADDRESS1=" + Address1
	szRequest += "&ADDRESS2=" + Address2
	szRequest += "&ADDRESS3=" + Address3
	szRequest += "&ADDRESS4=" + Address4
	szRequest += "&ZIP=" + ZIP  	
	szRequest += "&RELATION=" + Relation	
	szRequest += "&DATE=" + date
	szRequest += "&ISMINOR=" + isMinor
	//alert('FrmNsdlInvAcct.aspx?OP_ID=CHANGE_NOMINEE' + szRequest);
	var szURL = "FrmNsdlInvAcct.aspx?OP_ID=CHANGE_NOMINEE" + szRequest
	var szHttpMethod = "POST";
	objHTTP.Open(szHttpMethod, szURL, false);
	objHTTP.SetRequestHeader("Content-Type", "application/x-www-form-urlencoded");
	objHTTP.Send(2);
	var szReply = objHTTP.ResponseText;
	//alert(szReply);		
	document.all("cmdNomineeDone").style.display ="none" ;
	document.all("cmdNomineeCancel").style.display ="none" ;
	document.all("cmdNomineeChange").style.display = "inline"	
	
	
	document.all("txtNGName").disabled= true ; 	
	document.all("txtNGAddress1").disabled= true ; 
	document.all("txtNGAddress2").disabled= true ; 
	document.all("txtNGAddress3").disabled= true ; 
	document.all("txtNGAddress4").disabled= true ; 
	document.all("txtNGZIP").disabled= true ; 
	document.all("lstRelation").disabled= true ; 
	document.all("chkMinor").disabled= true ; 
	document.all("txtNomineeDOB").disabled= true ; 
	document.all("chkCopyToNGAddress").disabled = true;
	
	}
	function  cmdNomineeCancel_onclick()
	{
	document.all("cmdNomineeDone").style.display ="none" ;
	document.all("cmdNomineeCancel").style.display ="none" ;
	document.all("cmdNomineeChange").style.display = "inline"
	
	
	document.all("txtNGName").disabled= true ; 	
	document.all("txtNGAddress1").disabled= true ; 
	document.all("txtNGAddress2").disabled= true ; 
	document.all("txtNGAddress3").disabled= true ; 
	document.all("txtNGAddress4").disabled= true ; 
	document.all("txtNGZIP").disabled= true ; 
	document.all("lstRelation").disabled= true ; 
	document.all("chkMinor").disabled= true ; 
	document.all("txtNomineeDOB").disabled= true ; 	
	//document.all("chkCopyToNGAddress").checked = false;
	document.all("chkCopyToNGAddress").disabled = true;
	
	document.all("txtNGName").value = tempName	 ; 
	document.all("txtNGAddress1").value = tempAddress1 ;
	document.all("txtNGAddress2").value = tempAddress2; 
	document.all("txtNGAddress3").value = tempAddress3; 
	document.all("txtNGAddress4").value = tempAddress4  ;
	document.all("txtNGZIP").value = tempZip ;
	document.all("lstRelation").value = tempRelation  ;
	document.all("chkMinor").checked  = tempIsMinor  ;
	document.all("txtNomineeDOB").value = tempDob   ;
	
		
	}
	
	
	function cmdBranchSearch_onclick()
	{
	var oArg = null;
	var retVal = window.showModalDialog("FrameBranchHelpList.htm",oArg);			
		if (retVal != null)
			{				
			   document.all("txtShortName").focus();
				document.getElementById("txtBranch").value =retVal.BranchName;
				document.getElementById("txtBranch").title =retVal.BranchName;
				document.getElementById("txtBranchCode").value = retVal.BranchCode;					
				var bOverwriteDefaultDivBank;
				var bOverwriteDefaultChargeBank;
				bOverwriteDefaultDivBank = document.getElementById("chkGetDivBankDetails").checked;
				bOverwriteDefaultChargeBank = document.getElementById("chkGetChargeBankDetails").checked;
				if(bOverwriteDefaultDivBank	|| bOverwriteDefaultChargeBank)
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
					if (objHTTP.status != 200)
					{
						//failure
						szReply = "";
						//alert("status " + objHTTP.status);
						return;
					}	
					if (!objXmlDom.loadXML(szReply))
					{
						var sErr = "Response XML String is messed up or valuation not available \n" ;
						alert(sErr);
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
					
					if((sBankBranchCode==null) || (sBankBranchCode==""))
					{
						alert("Default bank branch code is not selected for this branch");
						return;
					
					}
					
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
						document.getElementById("hdnBnkBranchCode").value = sBankBranchCode ; 
					}
					if(bOverwriteDefaultChargeBank)
					{
						document.getElementById("txtCBankCode").value = sBankBranchCode;
						document.getElementById("txtCBankName").value = sBankName;
						 if(sBranchName.length != 0) 
							document.getElementById("txtCBankName").value += "(" +sBranchName  + ")";
						document.getElementById("txtCBankName").title = sBankName;
						if(sBranchName.length != 0)  
							document.getElementById("txtCBankName").title += "(" +sBranchName  + ")";
						document.getElementById("txtCMICR").value = sMICR;
					}
				}
			}		
	}
	function cmdClientSearch_onclick()
	{
	var oArg = null;
	var retVal = window.showModalDialog("FrameBOClientHelpList.htm",oArg);			
	if (retVal != null)
		{						
		//retVal.ClientId ;
		
		document.getElementById("txtIntroducerRefID").value = retVal.ClientId;		
		}	
	
	}
	//ind
	function cmdCopyDetails_onclick()
	{
	var oArg = new Object();		 
	oArg.operation = "COPY_DETAILS";
	//var retVal = window.showModalDialog("FrameBOClientHelpList.htm",oArg);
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
		
		//general details 
		var node ;
		node = ResponseXMLDOM.selectSingleNode("/RESPONSE");				
		if(node!= null)		
		{				
		if (ResponseXMLDOM.selectSingleNode("RESPONSE/NAME")!=null)
		document.getElementById("txtName").value 
			= node.getElementsByTagName("NAME").item(0).text;								
		
		if (ResponseXMLDOM.selectSingleNode("RESPONSE/SHORT_NAME")!=null)	
		document.getElementById("txtShortName").value 
			= node.getElementsByTagName("SHORT_NAME").item(0).text;								
		
		if (ResponseXMLDOM.selectSingleNode("RESPONSE/FHNAME")!=null)	
		document.getElementById("txtHolderFHName").value 		
			= node.getElementsByTagName("FHNAME").item(0).text;											
			
			
		if (ResponseXMLDOM.selectSingleNode("RESPONSE/DOB")!=null && node.getElementsByTagName("DOB").item(0).text!="")	
	 	 if (node.getElementsByTagName("DOB").item(0).text.trim()== "")
	 	 document.getElementById("txtHolderDOB").value  = "dd/mm/yyyy";
	 	 else
	 	 document.getElementById("txtHolderDOB").value 
				= node.getElementsByTagName("DOB").item(0).text;					
				
		
		if (ResponseXMLDOM.selectSingleNode("RESPONSE/ITPA")!=null)	
		document.getElementById("txtITPANo").value 
				= node.getElementsByTagName("ITPA").item(0).text;						
		
		 if (ResponseXMLDOM.selectSingleNode("RESPONSE/OCCUPATION")!=null)	
			document.getElementById("lstOccupation").value 
			= node.getElementsByTagName("OCCUPATION").item(0).text ;
		
		}		
		
		// Nominee  details  		
		node = ResponseXMLDOM.selectSingleNode("RESPONSE/NOMINEE");				
		if(node!= null)
		{	
		document.all("optNominee").checked ="true";
		optNominee_onclick();				
			document.getElementById("txtNGName").value 
				= node.getElementsByTagName("NAME").item(0).text
				
			document.getElementById("txtNGAddress1").value 
				= node.getElementsByTagName("ADDRESS1").item(0).text
				
			document.getElementById("txtNGAddress2").value 
				= node.getElementsByTagName("ADDRESS2").item(0).text		
				
			document.getElementById("txtNGAddress3").value 
				= node.getElementsByTagName("ADDRESS3").item(0).text
				
			document.getElementById("txtNGAddress4").value 
				= node.getElementsByTagName("ADDRESS4").item(0).text
				
			document.getElementById("txtNGZIP").value 			
				= node.getElementsByTagName("PIN").item(0).text;				
			
			if (node.getElementsByTagName("DOB").item(0).text.trim() == "")					
				document.getElementById("txtNomineeDOB").value = "dd/mm/yyyy" ;				
			else 
				document.getElementById("txtNomineeDOB").value = node.getElementsByTagName("DOB").item(0).text;										
			
			if (node.getElementsByTagName("IS_MINOR").item(0).text== "True")						
			{			
				document.getElementById("chkMinor").checked = "true" ;				}	
			else 		
			{			    
				document.getElementById("chkMinor").checked = false ;					
			}		
			
		  if (node.getElementsByTagName("RELATION").item(0).text!="")
		    document.getElementById("lstRelation").value 
		    = node.getElementsByTagName("RELATION").item(0).text ;		 
		}
		
					
		
						
		//correspondance address 		
		node = ResponseXMLDOM.selectSingleNode("RESPONSE/CADDRESS");				
		if(node!= null)
		{			
			document.getElementById("txtCAddress1").value 
				= node.getElementsByTagName("ADDRESS1").item(0).text
			document.getElementById("txtCAddress2").value 
				= node.getElementsByTagName("ADDRESS2").item(0).text		
			document.getElementById("txtCAddress3").value 
				= node.getElementsByTagName("ADDRESS3").item(0).text
			document.getElementById("txtCAddress4").value 
				= node.getElementsByTagName("ADDRESS4").item(0).text
			document.getElementById("txtCPhone").value 
				= node.getElementsByTagName("PHONE").item(0).text;
			document.getElementById("txtCPIN").value 
				= node.getElementsByTagName("PIN").item(0).text;	
		}
		
		// local address 
		node = ResponseXMLDOM.selectSingleNode("RESPONSE/LADDRESS");				
		if(node != null)
		{			
			document.getElementById("txtLAddress1").value 
				= node.getElementsByTagName("ADDRESS1").item(0).text
			document.getElementById("txtLAddress2").value 
				= node.getElementsByTagName("ADDRESS2").item(0).text		
			document.getElementById("txtLAddress3").value 
				= node.getElementsByTagName("ADDRESS3").item(0).text
			document.getElementById("txtLAddress4").value 
				= node.getElementsByTagName("ADDRESS4").item(0).text
			document.getElementById("txtLPhone").value 
				= node.getElementsByTagName("PHONE").item(0).text;
			document.getElementById("txtLPIN").value 
				= node.getElementsByTagName("PIN").item(0).text;
		}
		node = ResponseXMLDOM.selectSingleNode("RESPONSE/FADDRESS");				
		if(node != null)
		{			
			document.getElementById("txtFAddress1").value 
				= node.getElementsByTagName("ADDRESS1").item(0).text
			document.getElementById("txtFAddress2").value 
				= node.getElementsByTagName("ADDRESS2").item(0).text		
			document.getElementById("txtFAddress3").value 
				= node.getElementsByTagName("ADDRESS3").item(0).text
			document.getElementById("txtFAddress4").value 
				= node.getElementsByTagName("ADDRESS4").item(0).text
			document.getElementById("txtFPhone").value 
				= node.getElementsByTagName("PHONE").item(0).text;
			document.getElementById("txtFZIP").value 
				= node.getElementsByTagName("PIN").item(0).text;
		}
		
		
		node = ResponseXMLDOM.selectSingleNode("RESPONSE/DBANK");				
		if(node != null)
		{	
			//=====		 
			//BANK_CODE 
			//BRANCH
			//ADDRESS4 	
			document.getElementById("txtBnkAccntNo").value
				= node.getElementsByTagName("ACCT_NUMBER").item(0).text;
			
			document.getElementById("txtBnkName").value
				= node.getElementsByTagName("NAME").item(0).text; 				
			//document.getElementById("txtBnkAddress").value 
			//	= node.getElementsByTagName("BRANCH").item(0).text;	
			document.getElementById("txtBnkAddress").value
				= node.getElementsByTagName("ADDRESS1").item(0).text;
			document.getElementById("txtBnkAddress2").value
				= node.getElementsByTagName("ADDRESS2").item(0).text;
			document.getElementById("txtBnkAddress3").value
				= node.getElementsByTagName("ADDRESS3").item(0).text;
			document.getElementById("txtBnkPIN").value
				= node.getElementsByTagName("PIN").item(0).text;	
			document.getElementById("txtBnkMICR").value
				= node.getElementsByTagName("MICR").item(0).text;			
						
		if (node.getElementsByTagName("ACCT_TYPE").item(0).text!="")		   		    
		 document.getElementById("lstBnkAccntType").value 
			= node.getElementsByTagName("ACCT_TYPE").item(0).text;		   
		 
		   
		}
		
		node = ResponseXMLDOM.selectSingleNode("RESPONSE/CBANK");				
		if(node != null)
		{	
			//txtCBankName=			
			//txtCBankAcctNumber=
			//lstCBankAccntType=
			//txtCBankCode
			document.getElementById("txtCBankAcctNumber").value
				= node.getElementsByTagName("ACCT_NUMBER").item(0).text;			
			document.getElementById("txtCBankName").value
				= node.getElementsByTagName("NAME").item(0).text ;
			document.getElementById("txtCBranchName").value = node.getElementsByTagName("BRANCH").item(0).text ;
			//document.getElementById("txtBnkName").title += "(" +sBranchName  + ")";
			document.getElementById("txtCMICR").value
				= node.getElementsByTagName("MICR").item(0).text;							
			if (node.getElementsByTagName("ACCT_TYPE").item(0).text!="")			
			document.getElementById("lstCBankAccntType").value
				= node.getElementsByTagName("ACCT_TYPE").item(0).text;		   
			document.getElementById("txtCBankCode").value
				= node.getElementsByTagName("BANK_CODE").item(0).text;		   	
		   
		}
		
		node = ResponseXMLDOM.selectSingleNode("RESPONSE/SECOND_HOLDER");				
		if(node != null)
		{
					
			document.getElementById("txtSecHolderName").value
				= node.getElementsByTagName("NAME").item(0).text;
			document.getElementById("txtSecFHName").value
				= node.getElementsByTagName("FHNAME").item(0).text;
			document.getElementById("txtSecPAN").value
				= node.getElementsByTagName("PAN").item(0).text;			
		}
		
		node = ResponseXMLDOM.selectSingleNode("RESPONSE/THIRD_HOLDER");				
		if(node != null)
		{		
			document.getElementById("txtTrdHolderName").value
				= node.getElementsByTagName("NAME").item(0).text;
			document.getElementById("txtTrdFHName").value
				= node.getElementsByTagName("FHNAME").item(0).text;
			document.getElementById("txtTrdPAN").value
				= node.getElementsByTagName("PAN").item(0).text;			
		}
		}
	}
	function cmdShowPayment_Click(val)
	{
	var x = document.getElementById("cmdShowPaymentDetails");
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
	
	function cmdGroupSearch_onclick()
	{
	var oArg = null;
	var retVal = window.showModalDialog("FrameGroupHelpList.htm",oArg);			
	if (retVal != null)
		{						
		document.getElementById("txtGroup").value   = retVal.GroupName;		
		document.getElementById("hdnGroupId").value =  retVal.GroupId ;		
		document.getElementById("txtGroupId").value =  retVal.GroupId ;		
		}		
	}
	
	function optNominee_onclick()
	{					
		document.all("pnlNGDetails").style.visibility = "visible";	
		document.all("pnlNomineeDetails").style.visibility = "visible";	
		document.all("pnlApplicantDetails").style.visibility = "hidden";	
		document.all("pnlNomineeDetails").style.display= "block";	
		document.all("pnlApplicantDetails").style.display= "none";	
		document.all("pnlNGDetails").style.display = "block";		
		//document.all("txtHolderDOB").value = "dd/mm/yyyy";  
		
	}
	function optNone_onclick()
	{
	
		
		document.all("pnlNGDetails").style.visibility = "hidden";	
		document.all("pnlNomineeDetails").style.visibility = "hidden";	
		document.all("pnlApplicantDetails").style.visibility = "hidden";	
			
	
		document.all("pnlNGDetails").style.display = "none";	
		document.all("pnlNomineeDetails").style.display= "none";	
		document.all("pnlApplicantDetails").style.display= "none";	
		
		
		document.all("txtNGName").value = "";
		document.all("txtNGAddress1").value = "";
		document.all("txtNGAddress2").value = "";
		document.all("txtNGAddress3").value = "";
		document.all("txtNGAddress4").value = "";
		document.all("txtNGZIP").value = "";
		document.all("chkMinor").checked = false ;
		chkMinor_onclick();
		document.all("lstRelation").value = "-1";  
		document.all("txtNomineeDOB").value = "dd/mm/yyyy"; 
		//document.all("txtHolderDOB").value = "dd/mm/yyyy";   
		
		document.all("txtMinorNomGrdName").value = "";
		document.all("txtMinorNomGrdAdd1").value = "";
		document.all("txtMinorNomGrdAdd2").value = "";
		document.all("txtMinorNomGrdAdd3").value = "";
		document.all("txtMinorNomGrdAdd4").value = "";
		document.all("txtMinorNomGrdPIN").value = "";
		
	}
	

	function optGuardian_onclick()
	{
				
		document.all("pnlNGDetails").style.visibility = "visible";	
		document.all("pnlNomineeDetails").style.visibility = "hidden";	
		document.all("pnlApplicantDetails").style.visibility = "visible";		
		
		document.all("pnlNomineeDetails").style.display= "none";	
		document.all("pnlApplicantDetails").style.display= "block";	
		document.all("pnlNGDetails").style.display = "block";	
		
		
		document.all("chkMinor").checked = false ;
		chkMinor_onclick();
		document.all("lstRelation").value = "-1";  
		document.all("txtNomineeDOB").value = "dd/mm/yyyy";  

		document.all("txtMinorNomGrdName").value = "";
		document.all("txtMinorNomGrdAdd1").value = "";
		document.all("txtMinorNomGrdAdd2").value = "";
		document.all("txtMinorNomGrdAdd3").value = "";
		document.all("txtMinorNomGrdAdd4").value = "";
		document.all("txtMinorNomGrdPIN").value = "";
	}
	
	function lstAcctSubType_onChange()
	{
		//alert(document.all("lstAccntType").value);
		//alert(document.all("lstAcctSubType").value);
		
	document.all("hdnAcSubType").value = document.all("lstAcctSubType").value  ;
	var acctSubType = document.all("lstAcctSubType");
	var acctType = document.getElementById("lstAccntType") ;
	var secondHolderPanel = document.getElementById("pnlSecondHolderDetails");
	var thirdHolderPanel = document.getElementById("pnlThirdHolderDetails"); 	
	var bActivate = (acctType.value==1 && acctSubType.value ==3 )
		
		secondHolderPanel.enabled = false && (!bActivate)
		thirdHolderPanel.enabled = false && (!bActivate);	
		
		document.getElementById("txtSecHolderName").enabled  = false && (!bActivate); 
		document.getElementById("txtSecHolderName").readOnly  = true  && (bActivate); 
		
		document.getElementById("txtSecFHName").enabled  = false && (!bActivate); 
		document.getElementById("txtSecFHName").readOnly  = true  && (bActivate); 
		//
		document.getElementById("txtSecPAN").enabled  = false && (!bActivate); 
		document.getElementById("txtSecPAN").readOnly  = true  && (bActivate); 	
		
		document.getElementById("txtTrdHolderName").enabled  = false && (!bActivate); 	
		document.getElementById("txtTrdHolderName").readOnly  = true  && (bActivate); 
		
		document.getElementById("txtTrdFHName").enabled  = false && (!bActivate); 
		document.getElementById("txtTrdFHName").readOnly  = true  && (bActivate); 
		
		document.getElementById("txtTrdPAN").enabled  = false && (!bActivate); 
		document.getElementById("txtTrdPAN").readOnly  = true && (bActivate); 
		
		var AcctSubType="";
		AcctSubType = document.all("lstAcctSubType").value;
		//alert("AcctSUBType: "+AcctSubType);
		var AcctType="";
		AcctType = document.all("lstAccntType").value;
		if(AcctSubType==3)
		{
			if(document.all("optNominee").checked == true || document.all("optGuardian").checked == true || document.all("txtSecHolderName").value != "" || document.all("txtTrdHolderName").value != "")
			{
				if(confirm("You have selected the Account sub type as HUF,\nhence Nominee/Guardian/Holder Information selected for the account will be lost.\nDo you want continue?"))
				{
					optNone_onclick();
					chkMinor_onclick(false);
				}
				else
				{
					document.all("lstAcctSubType").value=1;
					return;
				}
			}

					document.all("txtSecHolderName").value = "";
					document.all("txtSecFHName").value = "";
					document.all("txtSecAddrBuild").value = "";
					document.all("txtSecStreet").value = "";
					document.all("txtSecLocality").value = "";
					document.all("txtSecCity").value = "";
					document.all("txtSecPin").value = "";
					document.all("txtSecPhone").value = "";
					document.all("txtSecPAN").value = "";
					document.all("chkSecondHolderPanNo").checked=false;
					document.all("chkSecondHolderPanNo").disabled=true;
					document.all("txtSecMapinId").value = "";
					document.all("txtSecMobileNo").value = "";
					document.all("txtSecEmailId").value = "";
					
					document.all("chkSecSMSFlag").checked = false;
					document.all("chkSecSMSFlag").disabled = true;
					

					document.all("txtTrdHolderName").value = "";
					document.all("txtTrdFHName").value = "";
					
					document.all("txtThrdAddrBuild").value = "";
					document.all("txtThrdStreet").value = "";
					document.all("txtThrdlocality").value = "";
					document.all("txtThrdCity").value = "";
					document.all("txtThrdPin").value = "";
					document.all("txtThrdPhone").value = "";

					document.all("txtTrdPAN").value = "";
					document.all("chkThirdHolderPanNo").checked=false;
					document.all("chkThirdHolderPanNo").disabled=true;
					
					document.all("txtTrdMapinId").value = "";
					document.all("txtTrdMobileNo").value = "";
					document.all("txtTrdEmailId").value = "";

					document.all("chkTrdSMSFlag").checked = false;
					document.all("chkTrdSMSFlag").disabled = true;
					
					document.all("txtSecHolderName").readOnly = "readOnly";

					document.all("txtSecFHName").readOnly = "readOnly";
					
					document.all("txtSecAddrBuild").readOnly = "readOnly";
					document.all("txtSecStreet").readOnly = "readOnly";
					document.all("txtSecLocality").readOnly = "readOnly";
					document.all("txtSecCity").readOnly = "readOnly";
					document.all("txtSecPin").readOnly = "readOnly";
					document.all("txtSecPhone").readOnly = "readOnly";
					document.all("txtSecPAN").readOnly = "readOnly";
					document.all("txtSecMapinId").readOnly = "readOnly";
					document.all("txtSecMobileNo").readOnly = "readOnly";
					document.all("txtSecEmailId").readOnly = "readOnly";

					document.all("txtTrdHolderName").readOnly = "readOnly";
					document.all("txtTrdFHName").readOnly = "readOnly";
					document.all("txtThrdAddrBuild").readOnly = "readOnly";
					document.all("txtThrdStreet").readOnly = "readOnly";
					document.all("txtThrdlocality").readOnly = "readOnly";
					document.all("txtThrdCity").readOnly = "readOnly";
					document.all("txtThrdPin").readOnly = "readOnly";
					document.all("txtThrdPhone").readOnly = "readOnly";
					document.all("txtTrdPAN").readOnly = "readOnly";
					document.all("txtTrdMapinId").readOnly = "readOnly";
					document.all("txtTrdMobileNo").readOnly = "readOnly";
					document.all("txtTrdEmailId").readOnly = "readOnly";
					
					document.all("optNone").checked = true;
					document.all("optNominee").disabled = true;
					document.all("optGuardian").disabled = true;
		}
		else
		{
			document.all("optNominee").disabled = false;
			document.all("optGuardian").disabled = false;;
			
			document.all("txtSecHolderName").readOnly = false;
			document.all("txtSecFHName").readOnly = false;
			
			document.all("txtSecAddrBuild").readOnly = false;
			document.all("txtSecStreet").readOnly = false;
			document.all("txtSecLocality").readOnly = false;
			document.all("txtSecCity").readOnly = false;
			document.all("txtSecPin").readOnly = false;
			document.all("txtSecPhone").readOnly = false;
					
			document.all("txtSecPAN").readOnly = false;
			document.all("chkSecondHolderPanNo").disabled=false;
					
			document.all("txtSecMapinId").readOnly = false;
			document.all("txtSecMobileNo").readOnly = false;
			document.all("txtSecEmailId").readOnly = false;
			document.all("chkSecSMSFlag").disabled = false;

			document.all("txtTrdHolderName").readOnly = false;
			document.all("txtTrdFHName").readOnly = false;
			document.all("txtThrdAddrBuild").readOnly = false;
			document.all("txtThrdStreet").readOnly = false;
			document.all("txtThrdlocality").readOnly = false;
			document.all("txtThrdCity").readOnly = false;
			document.all("txtThrdPin").readOnly = false;
			document.all("txtThrdPhone").readOnly = false;


			document.all("txtTrdPAN").readOnly = false;
			document.all("chkThirdHolderPanNo").disabled=false;
			document.all("txtTrdMapinId").readOnly = false;
			document.all("txtTrdMobileNo").readOnly = false;
			document.all("txtTrdEmailId").readOnly = false;
			document.all("chkTrdSMSFlag").disabled = false;
		}
		
		//for RBI Ref No. (For NRI Acct) and RBI Approval Date: Both fields should be disabled when an Resident – Ordinary Account is opened.
		var mlstAccntType = document.all("lstAccntType").value ; 
					
		if (mlstAccntType==1 && AcctSubType == 1) 
		 {
		    document.all("txtRBIRefNo").readOnly  = true;
		    document.all("txtRBIApprovalDate").readOnly  = true;
		    document.all("txtRBIRefNo").value = "";
		    document.all("txtRBIApprovalDate").value = "dd/mm/yyyy";
		 }
		 else
		 {
			document.all("txtRBIRefNo").readOnly  = false ;
		    document.all("txtRBIApprovalDate").readOnly  = false ;
		 }
	}   
	
				
	function Signature_onclick(sSigType)
	{  
	var sAcctId = document.all("hdnSelectedItem").value;
	var sAcctIdLen = sAcctId.length;
	if(sAcctIdLen == 0 || sAcctId=="0")
	{
	alert("Signature scanning is allowed only after registration of Account.\nPlease Register your account. ");
	return;
	}
		var oArg = new Object();
		oArg.AcctId=document.all("hdnSelectedItem").value;
		oArg.Command=document.all("hdnCommand").value;
		oArg.SigType=sSigType;
		
		oArg.Command=""
		var retVal ;
		//var bReturn = confirm("Do you want to attach a scanned signature file or scan a new one, \nPress OK to attach file or cancel to scan signature.");
		//if(bReturn == true)
		//	retVal = window.showModalDialog("SignatureFileUpload.aspx",oArg);
		//else
		//	retVal = window.showModalDialog("Signature.aspx",oArg);
		
		retVal = window.showModalDialog("Signature.aspx",oArg);
		
		//var sImgLink = document.all("imgClientSign").src
		if(sSigType == "CLIENT")
		{
			var sImgLink = document.all("imgClientSign").src
			document.all("imgClientSign").src=sImgLink;
		}
		else if (sSigType == "POA")
		{
			var sImgLink = document.all("imgPoaSign").src
			document.all("imgPoaSign").src=sImgLink;
		}
		
	}
	
	function SignatureFile_onclick(sSigType)
	{ 
		var sAcctId = document.all("hdnSelectedItem").value;
		var sAcctIdLen = sAcctId.length;
		if(sAcctIdLen == 0 || sAcctId=="0")
		{
		alert("Signature scanning is allowed only after registration of Account.\nPlease Register your account. ");
		return;
		}
		var oArg = new Object();
		oArg.AcctId=document.all("hdnSelectedItem").value;
		oArg.Command=document.all("hdnCommand").value;
		oArg.SigType=sSigType;
		oArg.Command=""
		var retVal ;
		//var bReturn = confirm("Do you want to attach a scanned signature file or scan a new one, \nPress OK to attach file or cancel to scan signature.");
		//if(bReturn == true)
		//retVal = window.showModalDialog("SignatureFileUpload.aspx",oArg);
		//else
		//	retVal = window.showModalDialog("Signature.aspx",oArg);
		//retVal = window.showModalDialog("SignatureFileUpload.aspx",oArg);
		//retVal = window.showModalDialog("SignatureUploadtoIIS.aspx",oArg); // Test
		var retVal = window.showModalDialog("frameSignFileUpload.htm",oArg);
		//window.open("SignatureUploadtoIIS.aspx?AcctId="+oArg.AcctId+"&Command="+oArg.Command+"&SigType="+oArg.SigType); // Test
		
		var sImgLink;
		
		//if(sSigType == 'CLIENT')
		{
			//alert(sSigType);
			sImgLink = document.all("imgClientSign").src;
			if(sImgLink == "")
			{
				sImgLink="signature.aspx?reqId=GET&ACCT_ID="+document.all("hdnSelectedItem").value+"&SIGTYPE=CLIENT";
			}
			document.all("imgClientSign").src=sImgLink;	
		}
		//else if(sSigType == 'POA')
		{
			//alert(sSigType);
			sImgLink = document.all("imgPoaSign").src;
			if(sImgLink == "")
			{
				sImgLink="signature.aspx?reqId=GET&ACCT_ID="+document.all("hdnSelectedItem").value+"&SIGTYPE=POA";
			}
			document.all("imgPoaSign").src=sImgLink;	
		}
	}
	
	function lstPDPM_onChange()
	{
	if (document.all("lstPDPM").value== 'C')	
	// Cash 	
	{		
		
		document.all("txtPDChequeAmount").value = "" ;		
		document.all("txtPDChequeNumber").value = "" ;
		document.all("txtPDBankName").value = "" ;
		document.all("txtPDChequeAmount").readOnly = true ;		
		document.all("txtPDChequeNumber").readOnly = true ;
		document.all("txtPDBankName").readOnly = true ;	  		
		document.all("txtPDCash").readOnly = false ;
		document.all("txtPDCash").disabled = false;
	}
	
	if (document.all("lstPDPM").value == 'Q')	
	{
		
		// Cheque 	

		document.all("txtPDCash").value = ""; 		
		document.all("txtPDChequeAmount").readOnly = false ;	

		document.all("txtPDChequeNumber").readOnly = false ;

		document.all("txtPDBankName").readOnly = false ;	  		
		document.all("txtPDCash").readOnly = true;
	}
	
	if (document.all("lstPDPM").value == 'B')		
	{
	// Both
		
		document.all("txtPDChequeAmount").readOnly = false ;		
		document.all("txtPDChequeNumber").readOnly = false  ;
		document.all("txtPDBankName").readOnly = false ;	  						
		document.all("txtPDCash").readOnly = false ; 
	}
	}
	
	
	
	
	
	function CopyLocalAddress()
	{	
			if (document.all("chkCopyToCorrAddress").checked)
			{								
				document.all("txtFAddress1").value
					= document.all("txtLAddress1").value ;
				document.all("txtFAddress2").value
					=document.all("txtLAddress2").value	;			
				document.all("txtFAddress3").value
					=document.all("txtLAddress3").value	;			
				document.all("txtFAddress4").value
					=document.all("txtLAddress4").value;
				document.all("txtFZIP").value 				
					=document.all("txtLPIN").value;			
					
				document.all("txtFPhone").value 				
					=document.all("txtLPhone").value;
					
				document.all("txtFFax").value 				
					=document.all("txtLFax").value;
			} 
			else 
			{
				document.all("txtFAddress1").value="";			
				document.all("txtFAddress2").value="";			
				document.all("txtFAddress3").value="";		
				document.all("txtFAddress4").value="";			
				document.all("txtFZIP").value = "";									
				document.all("txtFFax").value = "";	
				document.all("txtFPhone").value = "";	
			}
		}			
		
		function CopyLocalAddressToNominee()
		{
				if (document.all("chkCopyToNGAddress").checked)
				{								
					document.all("txtNGAddress1").value
						= document.all("txtLAddress1").value ;
					document.all("txtNGAddress2").value
						=document.all("txtLAddress2").value	;			
					document.all("txtNGAddress3").value
						=document.all("txtLAddress3").value	;			
					document.all("txtNGAddress4").value
						=document.all("txtLAddress4").value;
					document.all("txtNGZIP").value 				
						=document.all("txtLPIN").value;			
				} 
				else 
				{
					document.all("txtNGAddress1").value="";			
					document.all("txtNGAddress2").value="";			
					document.all("txtNGAddress3").value="";		
					document.all("txtNGAddress4").value="";			
					document.all("txtNGZIP").value = "";									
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
	
	function cmdChargeBankClear_onclick()
	{
		document.all("txtCBankName").value="";
		document.all("txtCBankCode").value="";
		document.all("txtCMICR").value="";
		document.all("txtCBranchName").value="";
		document.all("txtCBankAcctNumber").value="";
		document.all("lstCBankAccntType").value=0;
	}
	function txtBranch_code_onChange()
	{
		document.all("txtBranch").value="";
	}
	
	function cmdValidateSrchClient()
	{
		if(document.all("txtSrchClientID").value=="")
		{
			alert("please Enter Valid Client ID");
			return false;
		}
		
		if(document.all("txtSrchClientID").value.length<8)
		{
			alert("please Enter Valid 8 Digit Client ID");
			return false;
		}
	
		return true;
	}
	function cmdCopy_onclick()
	{
		var oArg = new Object();		 
		oArg.operation = "COPY_DETAILS";
		var retVal = window.showModalDialog("FrameTempBOClientHelpList.htm",oArg);	
		if (retVal != null)
			{	 

			var ResponseXMLDOM = new ActiveXObject("MSXML2.DOMDocument");												
			var xmlSelecteditem  =  retVal.selectedXml ;			
			if(!ResponseXMLDOM.loadXML(xmlSelecteditem))
			{		
			var Err = "No details selected" ;
			alert(Err);		
			}		
			
			//general details 
			var node ;
			node = ResponseXMLDOM.selectSingleNode("/RESPONSE");				
			if(node!= null)		
			{				
			if (ResponseXMLDOM.selectSingleNode("RESPONSE/NAME")!=null)
			document.getElementById("txtName").value 
				= node.getElementsByTagName("NAME").item(0).text;								
			
			if (ResponseXMLDOM.selectSingleNode("RESPONSE/SHORT_NAME")!=null)	
			document.getElementById("txtShortName").value 
				= node.getElementsByTagName("SHORT_NAME").item(0).text;								
			
			if (ResponseXMLDOM.selectSingleNode("RESPONSE/FHNAME")!=null)	
			document.getElementById("txtHolderFHName").value 		
				= node.getElementsByTagName("FHNAME").item(0).text;											
				
				
			if (ResponseXMLDOM.selectSingleNode("RESPONSE/DOB")!=null && node.getElementsByTagName("DOB").item(0).text!="")	
	 		if (node.getElementsByTagName("DOB").item(0).text.trim()== "")
	 		document.getElementById("txtHolderDOB").value  = "dd/mm/yyyy";
	 		else
	 		document.getElementById("txtHolderDOB").value 
					= node.getElementsByTagName("DOB").item(0).text;					
					
			
			if (ResponseXMLDOM.selectSingleNode("RESPONSE/ITPA")!=null)	
			document.getElementById("txtITPANo").value 
					= node.getElementsByTagName("ITPA").item(0).text;						
			
			if (ResponseXMLDOM.selectSingleNode("RESPONSE/OCCUPATION")!=null)	
				document.getElementById("lstOccupation").value 
				= node.getElementsByTagName("OCCUPATION").item(0).text ;
			
			}		
			
			// Nominee  details  		
			node = ResponseXMLDOM.selectSingleNode("RESPONSE/NOMINEE");				
			if(node!= null)
			{	
			document.all("optNominee").checked ="true";
			optNominee_onclick();				
				document.getElementById("txtNGName").value 
					= node.getElementsByTagName("NAME").item(0).text
					
				document.getElementById("txtNGAddress1").value 
					= node.getElementsByTagName("ADDRESS1").item(0).text
					
				document.getElementById("txtNGAddress2").value 
					= node.getElementsByTagName("ADDRESS2").item(0).text		
					
				document.getElementById("txtNGAddress3").value 
					= node.getElementsByTagName("ADDRESS3").item(0).text
					
				document.getElementById("txtNGAddress4").value 
					= node.getElementsByTagName("ADDRESS4").item(0).text
					
				document.getElementById("txtNGZIP").value 			
					= node.getElementsByTagName("PIN").item(0).text;				
				
				if (node.getElementsByTagName("DOB").item(0).text.trim() == "")					
					document.getElementById("txtNomineeDOB").value = "dd/mm/yyyy" ;				
				else 
					document.getElementById("txtNomineeDOB").value = node.getElementsByTagName("DOB").item(0).text;										
				
				if (node.getElementsByTagName("IS_MINOR").item(0).text== "True")						
				{			
					document.getElementById("chkMinor").checked = "true" ;				}	
				else 		
				{			    
					document.getElementById("chkMinor").checked = false ;					
				}		
				
			if (node.getElementsByTagName("RELATION").item(0).text!="")
				document.getElementById("lstRelation").value 
				= node.getElementsByTagName("RELATION").item(0).text ;		 
			}
			
						
			
							
			//correspondance address 		
			node = ResponseXMLDOM.selectSingleNode("RESPONSE/CADDRESS");				
			if(node!= null)
			{			
				document.getElementById("txtCAddress1").value 
					= node.getElementsByTagName("ADDRESS1").item(0).text
				document.getElementById("txtCAddress2").value 
					= node.getElementsByTagName("ADDRESS2").item(0).text		
				document.getElementById("txtCAddress3").value 
					= node.getElementsByTagName("ADDRESS3").item(0).text
				document.getElementById("txtCAddress4").value 
					= node.getElementsByTagName("ADDRESS4").item(0).text
				document.getElementById("txtCPhone").value 
					= node.getElementsByTagName("PHONE").item(0).text;
				document.getElementById("txtCPIN").value 
					= node.getElementsByTagName("PIN").item(0).text;	
			}
			
			// local address 
			node = ResponseXMLDOM.selectSingleNode("RESPONSE/LADDRESS");				
			if(node != null)
			{			
				document.getElementById("txtLAddress1").value 
					= node.getElementsByTagName("ADDRESS1").item(0).text
				document.getElementById("txtLAddress2").value 
					= node.getElementsByTagName("ADDRESS2").item(0).text		
				document.getElementById("txtLAddress3").value 
					= node.getElementsByTagName("ADDRESS3").item(0).text
				document.getElementById("txtLAddress4").value 
					= node.getElementsByTagName("ADDRESS4").item(0).text
				document.getElementById("txtLPhone").value 
					= node.getElementsByTagName("PHONE").item(0).text;
				document.getElementById("txtLPIN").value 
					= node.getElementsByTagName("PIN").item(0).text;
			}
			node = ResponseXMLDOM.selectSingleNode("RESPONSE/FADDRESS");				
			if(node != null)
			{			
				document.getElementById("txtFAddress1").value 
					= node.getElementsByTagName("ADDRESS1").item(0).text
				document.getElementById("txtFAddress2").value 
					= node.getElementsByTagName("ADDRESS2").item(0).text		
				document.getElementById("txtFAddress3").value 
					= node.getElementsByTagName("ADDRESS3").item(0).text
				document.getElementById("txtFAddress4").value 
					= node.getElementsByTagName("ADDRESS4").item(0).text
				document.getElementById("txtFPhone").value 
					= node.getElementsByTagName("PHONE").item(0).text;
				document.getElementById("txtFZIP").value 
					= node.getElementsByTagName("PIN").item(0).text;
			}
			
			
			node = ResponseXMLDOM.selectSingleNode("RESPONSE/DBANK");				
			if(node != null)
			{	
				//=====		 
				//BANK_CODE 
				//BRANCH
				//ADDRESS4 	
				document.getElementById("txtBnkAccntNo").value
					= node.getElementsByTagName("ACCT_NUMBER").item(0).text;
				
				document.getElementById("txtBnkName").value
					= node.getElementsByTagName("NAME").item(0).text; 				
				//document.getElementById("txtBnkAddress").value 
				//	= node.getElementsByTagName("BRANCH").item(0).text;	
				document.getElementById("txtBnkAddress").value
					= node.getElementsByTagName("ADDRESS1").item(0).text;
				document.getElementById("txtBnkAddress2").value
					= node.getElementsByTagName("ADDRESS2").item(0).text;
				document.getElementById("txtBnkAddress3").value
					= node.getElementsByTagName("ADDRESS3").item(0).text;
				document.getElementById("txtBnkPIN").value
					= node.getElementsByTagName("PIN").item(0).text;	
				document.getElementById("txtBnkMICR").value
					= node.getElementsByTagName("MICR").item(0).text;			
							
			if (node.getElementsByTagName("ACCT_TYPE").item(0).text!="")		   		    
			document.getElementById("lstBnkAccntType").value 
				= node.getElementsByTagName("ACCT_TYPE").item(0).text;		   
			 
			   
			}
			
			node = ResponseXMLDOM.selectSingleNode("RESPONSE/CBANK");				
			if(node != null)
			{	
				//txtCBankName=			
				//txtCBankAcctNumber=
				//lstCBankAccntType=
				//txtCBankCode
				document.getElementById("txtCBankAcctNumber").value
					= node.getElementsByTagName("ACCT_NUMBER").item(0).text;			
				document.getElementById("txtCBankName").value
					= node.getElementsByTagName("NAME").item(0).text ;
				document.getElementById("txtCBranchName").value = node.getElementsByTagName("BRANCH").item(0).text ;
				//document.getElementById("txtBnkName").title += "(" +sBranchName  + ")";
				document.getElementById("txtCMICR").value
					= node.getElementsByTagName("MICR").item(0).text;							
				if (node.getElementsByTagName("ACCT_TYPE").item(0).text!="")			
				document.getElementById("lstCBankAccntType").value
					= node.getElementsByTagName("ACCT_TYPE").item(0).text;		   
				document.getElementById("txtCBankCode").value
					= node.getElementsByTagName("BANK_CODE").item(0).text;		   	
			   
			}
			
			node = ResponseXMLDOM.selectSingleNode("RESPONSE/SECOND_HOLDER");				
			if(node != null)
			{
						
				document.getElementById("txtSecHolderName").value
					= node.getElementsByTagName("NAME").item(0).text;
				document.getElementById("txtSecFHName").value
					= node.getElementsByTagName("FHNAME").item(0).text;
				document.getElementById("txtSecPAN").value
					= node.getElementsByTagName("PAN").item(0).text;			
			}
			
			node = ResponseXMLDOM.selectSingleNode("RESPONSE/THIRD_HOLDER");				
			if(node != null)
			{		
				document.getElementById("txtTrdHolderName").value
					= node.getElementsByTagName("NAME").item(0).text;
				document.getElementById("txtTrdFHName").value
					= node.getElementsByTagName("FHNAME").item(0).text;
				document.getElementById("txtTrdPAN").value
					= node.getElementsByTagName("PAN").item(0).text;			
			}
			}
		
	}
	
		</SCRIPT>
	</HEAD>
	<body class="body" leftMargin="0" topMargin="0" onload="body_onload()">
		&nbsp; <INPUT id="hdnHelpFileName" style="WIDTH: 105px; HEIGHT: 19px" type="hidden" size="12"
			value="../NSDL/Help/1033/help_AccountEntry.htm" name="hdnHelpFileName">
		<DIV style="Z-INDEX: 1; LEFT: 30px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 10px">
			<TABLE width="100%" align="center" border="0">
				<TR>
					<TD align="center"><asp:label id="lblTitle" Font-Bold="True" Font-Size="X-Small" Width="413px" CssClass="PageTitle"
							runat="server">Individual Account</asp:label></TD>
				</TR>
				<TR>
					<td>
						<form id="FrmNsdlInvAcct" method="post" runat="server">
							<INPUT id="hdnStatusCode" style="WIDTH: 1px; HEIGHT: 1px" type="hidden" size="16" value="-1"
								name="hdnStatusCode" runat="server">
							<TABLE class="clsTabSelected" id="idTabs" style="DISPLAY: block; COLOR: #ffffff" cellSpacing="0"
								cellPadding="0" width="95%" border="0">
								<TBODY>
									<TR vAlign="middle">
										<TD class="clsTab" id="tabs" style="HEIGHT: 39px" onclick="fnTabClick1('0'); setFocusOnControl(txtBranchCode);"
											width="15%">General&nbsp; 
											<!--<A class="clsTabLink" accesskey="1"  onclick="this.blur(); return fnTabClick('0');cmdBranchSearch.focus();" href="javscript:void();">--><input style="WIDTH: 0px; HEIGHT: 0px" accessKey="1" onclick="this.blur(); fnTabClick1('0');setFocusOnControl(cmdBranchSearch);"
												type="button">
										</TD>
										<TD class="clsTab" id="tabs" style="HEIGHT: 39px" onclick="fnTabClick1('1'); setFocusOnControl(txtLAddress1);"
											width="15%">&nbsp;Addresses <input style="WIDTH: 0px; HEIGHT: 0px" accessKey="2" onclick="this.blur(); fnTabClick1('1');  setFocusOnControl(txtLAddress1);"
												type="button">
										</TD>
										<TD class="clsTab" id="tabs" style="HEIGHT: 39px" onclick="fnTabClick1('2');setFocusOnControl(txtSecHolderName);"
											width="25%">&nbsp;Holder/Nominee Details <input style="WIDTH: 0px; HEIGHT: 0px" accessKey="3" onclick="this.blur(); fnTabClick1('2');  setFocusOnControl(txtSecHolderName);"
												type="button"> <FONT face="Verdana"></FONT>
										</TD>
										<TD class="clsTab" id="tabs" style="HEIGHT: 39px" onclick="fnTabClick1('3');  setFocusOnControl(txtBnkAccntNo);"
											width="15%">&nbsp;Financial Details<input style="WIDTH: 0px; HEIGHT: 0px" accessKey="4" onclick="this.blur(); fnTabClick1('3');  setFocusOnControl(txtBnkAccntNo);"
												type="button"> <FONT face="Verdana"></FONT>
										</TD>
										<TD class="clsTab" id="tabs" style="HEIGHT: 39px" onclick="fnTabClick1('4');" width="15%">&nbsp;&nbsp;<FONT face="Verdana"><NOBR>&nbsp;Signatories</NOBR></FONT>
											<input style="WIDTH: 0px; HEIGHT: 0px" accessKey="5" onclick="this.blur(); fnTabClick1('4');"
												type="button">
										</TD>
										<TD class="clsTab" id="tabs" style="HEIGHT: 39px" onclick="fnTabClick1('5');setFocusOnControl(txtBillScheme);"
											width="25%">&nbsp;&nbsp;<FONT face="Verdana">Other Details</FONT> <input style="WIDTH: 0px; HEIGHT: 0px" accessKey="6" onclick="this.blur(); fnTabClick1('5');  setFocusOnControl(txtBillScheme);"
												type="button">
										</TD>
										<TD class="clsTab" style="HEIGHT: 39px" width="0%">&nbsp;
										</TD>
									</TR>
									<TR>
										<TD vAlign="top" colSpan="8" rowSpan="1">&nbsp;
										</TD>
									</TR>
								</TBODY>
							</TABLE>
							<TABLE id="tabContent" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; BORDER-BOTTOM: 1px solid"
								cellSpacing="0" cellPadding="0" width="97%">
								<TBODY>
									<TR>
										<TD width="20%"></TD>
										<TD width="12%"></TD>
										<TD width="10%"></TD>
										<TD width="20%"></TD>
										<TD width="8%"></TD>
										<TD width="8%"></TD>
										<TD width="14%"></TD>
										<TD width="8%"></TD>
									</TR>
									<TR>
										<TD class="InputLable" colSpan="3"><INPUT id="chkGetDivBankDetails" tabIndex="1" type="checkbox" name="chkGetDivBankDetails"
												runat="server">&nbsp;Get Div Bank details <INPUT id="chkGetChargeBankDetails" tabIndex="1" type="checkbox" name="chkGetChargeBankDetails"
												runat="server">&nbsp;Get Charge Bank details</TD>
										<TD></TD>
										<TD colSpan="4"><INPUT class="inputButton" id="cmdCopyDetails" style="WIDTH: 80px; HEIGHT: 20px" accessKey="G"
												onclick="cmdCopyDetails_onclick()" tabIndex="7" type="button" value="Copy Details" name="cmdCopyDetails"
												runat="server">&nbsp;<INPUT class="inputButton" id="cmdCopy" style="WIDTH: 80px; HEIGHT: 20px" onclick="cmdCopy_onclick()"
												tabIndex="7" type="button" value="Copy " name="cmdCopy" runat="server"></TD>
									</TR>
									<TR>
										<TD class="InputLable" style="HEIGHT: 21px">Branch</TD>
										<TD style="HEIGHT: 21px" colSpan="2"><asp:textbox id="txtBranchCode" tabIndex="1" Width="72px" CssClass="inputText" runat="server"
												MaxLength="6" Height="20px"></asp:textbox>&nbsp;<asp:textbox id="txtBranch" tabIndex="-1" Font-Size="Smaller" Width="136px" CssClass="inputText"
												runat="server" MaxLength="7" Height="20px" ReadOnly="True"></asp:textbox>&nbsp;<INPUT class="InputButton" id="cmdBranchSearch" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdBranchSearch_onclick();"
												tabIndex="2" type="button" value="..." name="cmdBranchSearch" runat="server">&nbsp;<FONT color="red">*<FONT color="red">*</FONT></FONT></TD>
										<TD style="HEIGHT: 21px">Form No
										</TD>
										<TD style="HEIGHT: 21px" colSpan="4"><asp:textbox id="txtARN" tabIndex="7" Width="100px" CssClass="InputText" runat="server" MaxLength="20"
												Height="20px" Columns="10"></asp:textbox></TD>
									</TR>
									<TR>
										<TD class="InputLable">Short Name</TD>
										<TD colSpan="2"><asp:textbox id="txtShortName" tabIndex="3" Width="145px" CssClass="InputText" runat="server"
												MaxLength="16" Height="20px"></asp:textbox><FONT color="red">*<FONT color="red">*</FONT></FONT></TD>
										<TD></TD>
										<TD colSpan="4"></TD>
									</TR>
									<TR>
										<TD>Name</TD>
										<TD colSpan="2"><asp:textbox id="txtName" tabIndex="4" Width="256px" CssClass="InputText" runat="server" MaxLength="45"
												Height="20px" Columns="135"></asp:textbox><FONT color="red">*<FONT color="red">* </FONT>
											</FONT>
										<TD>Account type</TD>
										<TD vAlign="top" colSpan="4"><SELECT id="lstAccntType" style="WIDTH: 136px" tabIndex="7" onchange="lstAccntType_onchange()"
												name="lstAccntType" runat="server">
												<OPTION selected></OPTION>
											</SELECT>
											<FONT color="red">*<FONT color="red">*</FONT></FONT>
										</TD>
									</TR>
									<TR>
										<TD>Father/Husb Name</TD>
										<TD colSpan="2"><asp:textbox id="txtHolderFHName" tabIndex="5" Width="256px" CssClass="InputText" runat="server"
												MaxLength="45" Height="20px" Columns="135"></asp:textbox></TD>
										<TD>Account Sub Type</TD>
										<TD colSpan="4"><SELECT id="lstAcctSubType" style="WIDTH: 224px; HEIGTH: 20px" tabIndex="8" onchange="lstAcctSubType_onChange()"
												name="lstAcctSubType" runat="server">
												<OPTION selected></OPTION>
											</SELECT></TD>
									</TR>
									<TR>
										<TD style="HEIGHT: 15px">Applicant's DOB
										</TD>
										<TD style="HEIGHT: 15px" colSpan="2"><INPUT class="inputText" id="txtHolderDOB" style="WIDTH: 78px; HEIGHT: 20px" tabIndex="6"
												type="text" maxLength="10" size="7" value="dd/mm/yyyy" name="Text1" runat="server"></TD>
										<TD style="HEIGHT: 15px">Occupation</TD>
										<TD style="HEIGHT: 15px" colSpan="4"><asp:dropdownlist id="lstOccupation" tabIndex="9" Width="136px" CssClass="InputLabel" runat="server"
												Height="20px">
												<asp:ListItem Value="01">Business</asp:ListItem>
											</asp:dropdownlist></TD>
									</TR>
									<TR>
										<TD style="HEIGHT: 24px">
											<DIV id="DIVStatus" style="DISPLAY: inline; WIDTH: 106px; HEIGHT: 18px" runat="server"
												ms_positioning="FlowLayout">Beneficiary Status</DIV>
										</TD>
										<TD style="HEIGHT: 24px" colSpan="2"><asp:textbox id="txtBeneficiaryStatus" Width="99px" CssClass="inputText" runat="server" Height="20px"
												ReadOnly="True" Enabled="False"></asp:textbox></TD>
										<TD style="HEIGHT: 24px">Nature Of Business</TD>
										<TD style="HEIGHT: 24px" colSpan="4"><asp:textbox id="txtNatureOfBusiness" tabIndex="10" Width="176px" CssClass="InputText" runat="server"
												Height="20" maxLength="100"></asp:textbox>&nbsp;<BUTTON class="InputButton" id="cmdBusinessNatureHelp" style="WIDTH: 20px; HEIGHT: 20px"
												onclick="cmdBusinessNatureHelp_Onclick();" tabIndex="11" name="cmd" type="button" runat="server" value="...">...</BUTTON><FONT color="red">*</FONT></FONT></TD>
									</TR>
									<TR>
										<TD style="HEIGHT: 21px">
											<DIV id="DivAcOpen" style="DISPLAY: inline; WIDTH: 106px; HEIGHT: 18px" runat="server"
												ms_positioning="FlowLayout">A/c Opening Date</DIV>
										</TD>
										<TD style="HEIGHT: 21px" colSpan="2"><asp:textbox id="txtAcctOpeningDate" tabIndex="-1" Width="100px" CssClass="InputText" runat="server"
												MaxLength="10" Height="20px" ReadOnly="True" Columns="10" Enabled="False"></asp:textbox></TD>
										<TD style="HEIGHT: 21px">Financial Status</TD>
										<TD style="HEIGHT: 21px" colSpan="4"><SELECT id="lstFinancialStatus" style="WIDTH: 176px" tabIndex="12" onchange="" name="lstFinancialStatus"
												runat="server"><OPTION selected></OPTION>
											</SELECT><FONT color="red">*</FONT></FONT></TD>
									</TR>
									<TR>
										<TD style="HEIGHT: 22px">
											<DIV id="DivAcClose" style="DISPLAY: inline; WIDTH: 106px; HEIGHT: 18px" runat="server"
												ms_positioning="FlowLayout">A/c Closure Date</DIV>
										</TD>
										<TD style="HEIGHT: 22px" colSpan="2"><asp:textbox id="txtAcctClosureDate" Width="100px" CssClass="inputText" runat="server" Height="20px"
												ReadOnly="True" Enabled="False"></asp:textbox></TD>
										<TD style="HEIGHT: 22px">Introducer</TD>
										<TD style="HEIGHT: 22px" colSpan="4"><asp:textbox id="txtIntroducerRefID" tabIndex="13" Width="128px" CssClass="InputText" runat="server"
												MaxLength="8" Height="20px" Columns="8"></asp:textbox><INPUT class="InputButton" id="cmdClientSearch" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdClientSearch_onclick();"
												tabIndex="14" type="button" value="..." name="cmdClientSearch" runat="server"></TD>
									</TR>
									<TR>
										<TD style="HEIGHT: 23px" colSpan="3"></TD>
										<TD style="HEIGHT: 23px">Group</TD>
										<TD style="HEIGHT: 23px" colSpan="4"><INPUT class="InputText" id="txtGroupID" style="WIDTH: 67px; HEIGHT: 20px" tabIndex="15"
												type="text" maxLength="9" size="5" name="txtGroupID" runat="server">
											<asp:textbox id="txtGroup" tabIndex="16" Width="99px" CssClass="InputText" runat="server" MaxLength="50"
												Height="20px" Enabled="False"></asp:textbox><INPUT class="InputButton" id="cmdGroupSearch" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdGroupSearch_onclick();"
												tabIndex="17" type="button" value="..." name="cmdGroupSearch" runat="server"></TD>
									</TR>
									<TR>
										<TD colSpan="3"><INPUT id="hdnGroupId" type="hidden" size="3" name="hdnGroupId" runat="server">
											<INPUT id="hdnSessionUser" type="hidden" size="2" name="Hidden1" runat="server">
											<INPUT id="hdnSelectedItem" style="WIDTH: 29px; HEIGHT: 19px" type="hidden" size="1" name="hdnSelectedItem"
												runat="server"> <INPUT id="hdnCommand" type="hidden" size="5" name="hdnCommand" runat="server">
											<INPUT id="hdnAcType" style="WIDTH: 21px; HEIGHT: 19px" type="hidden" size="1" name="hdnAcType"
												runat="server"> <INPUT id="hdnAcSubType" style="WIDTH: 21px; HEIGHT: 19px" type="hidden" size="1" name="hdnAcSubType"
												runat="server"> <INPUT id="hdnBoStatus" style="WIDTH: 24px; HEIGHT: 19px" type="hidden" size="1" name="hdnBoStatus"
												runat="server">
										</TD>
					</td>
					<TD>MAPIN Id</TD>
					<TD colSpan="4"><asp:textbox id="txtFstMapinId" tabIndex="18" Width="80px" CssClass="InputText" runat="server"
							MaxLength="9" Height="20px" Columns="135"></asp:textbox></TD>
				</TR>
				<TR>
					<TD></TD>
					<TD></TD>
					<TD></TD>
					<TD></TD>
					<TD colSpan="4"></TD>
				</TR>
				<TR>
					<TD class="InputLable" colSpan="7"></TD>
					<TD class="InputLable"></TD>
				</TR>
				<tr>
					<td colSpan="8"></td>
				</tr>
				<tr>
					<td colSpan="8">&nbsp;</td>
				</tr>
			</TABLE>
			<TABLE id="tabContent" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; BORDER-BOTTOM: 1px solid"
				cellSpacing="0" cellPadding="0" width="95%" border="0">
				<TR>
					<TD colSpan="3">
						<P><STRONG>Local Address</STRONG></P>
					</TD>
					<TD></TD>
					<TD style="DISPLAY: none" colSpan="3"><STRONG>Correspondence Address <INPUT id="chkCopyToCAddress" onclick="CopyLocalAddress()" type="checkbox" name="chkCopyToCAddress"
								runat="server"></STRONG><FONT size="1">Same as Local Address</FONT></TD>
				</TR>
				<TR>
					<!--do not remove -->
					<TD width="18%"></TD>
					<TD width="40%" colSpan="2"></TD>
					<TD width="3%"></TD>
					<TD width="18%"></TD>
					<TD width="40%" colSpan="2"></TD>
				</TR>
				<TR>
					<TD>Address/Bldg</TD>
					<TD colSpan="2"><asp:textbox id="txtLAddress1" tabIndex="1" Width="250px" CssClass="InputText" runat="server"
							MaxLength="36" Height="20px"></asp:textbox><FONT color="red">&nbsp;*</FONT></TD>
					<TD></TD>
					<TD style="DISPLAY: none">Contact Person</TD>
					<TD style="DISPLAY: none" colSpan="2"><asp:textbox id="txtContactPerson" tabIndex="12" Width="250px" CssClass="InputText" runat="server"
							MaxLength="45" Height="20px"></asp:textbox></TD>
				</TR>
				<TR>
					<TD>Street/Area</TD>
					<TD colSpan="2"><asp:textbox id="txtLAddress2" tabIndex="2" Width="250px" CssClass="InputText" runat="server"
							MaxLength="36" Height="20px"></asp:textbox></TD>
					<TD></TD>
					<TD style="DISPLAY: none">Address/Bldg</TD>
					<TD style="DISPLAY: none" colSpan="2"><asp:textbox id="txtCAddress1" tabIndex="13" Width="250px" CssClass="InputText" runat="server"
							MaxLength="36" Height="20px"></asp:textbox></TD>
				</TR>
				<TR>
					<TD>Locality</TD>
					<TD colSpan="2"><asp:textbox id="txtLAddress3" tabIndex="3" Width="250px" CssClass="InputText" runat="server"
							MaxLength="36" Height="20px"></asp:textbox></TD>
					<TD></TD>
					<TD style="DISPLAY: none">Street/Area</TD>
					<TD style="DISPLAY: none" colSpan="2"><asp:textbox id="txtCAddress2" tabIndex="14" Width="250px" CssClass="InputText" runat="server"
							MaxLength="36" Height="20px"></asp:textbox></TD>
				</TR>
				<TR>
					<TD>City</TD>
					<TD colSpan="2"><asp:textbox id="txtLAddress4" tabIndex="4" Width="250px" CssClass="InputText" runat="server"
							MaxLength="36" Height="20px"></asp:textbox><FONT color="red">&nbsp;*</FONT></TD>
					<TD></TD>
					<TD style="DISPLAY: none">Locality</TD>
					<TD style="DISPLAY: none" colSpan="2"><asp:textbox id="txtCAddress3" tabIndex="15" Width="250px" CssClass="InputText" runat="server"
							MaxLength="36" Height="20px"></asp:textbox></TD>
				</TR>
				<TR>
					<TD>PIN</TD>
					<TD colSpan="2"><asp:textbox id="txtLPIN" tabIndex="5" Width="92px" CssClass="inputtext" runat="server" MaxLength="6"
							Height="20px"></asp:textbox>&nbsp;<FONT color="red">*</FONT></TD>
					<TD></TD>
					<TD style="DISPLAY: none">City</TD>
					<TD style="DISPLAY: none" colSpan="2"><asp:textbox id="txtCAddress4" tabIndex="16" Width="250px" CssClass="InputText" runat="server"
							MaxLength="36" Height="20px"></asp:textbox></TD>
				</TR>
				<TR>
					<TD>Phone</TD>
					<TD colSpan="2"><asp:textbox id="txtLPhone" tabIndex="6" Width="175px" CssClass="InputText" runat="server" MaxLength="24"
							Height="20px"></asp:textbox></TD>
					<TD></TD>
					<TD style="DISPLAY: none">PIN</TD>
					<TD style="DISPLAY: none" colSpan="2"><asp:textbox id="txtCPIN" tabIndex="17" Width="92px" CssClass="InputText" runat="server" MaxLength="6"
							Height="20px"></asp:textbox></TD>
				</TR>
				<TR>
					<TD>
						<P align="left">Fax</P>
					</TD>
					<TD colSpan="2"><asp:textbox id="txtLFax" tabIndex="7" Width="175px" CssClass="InputText" runat="server" MaxLength="24"
							Height="20px"></asp:textbox></TD>
					<TD></TD>
					<TD style="DISPLAY: none">Phone</TD>
					<TD style="DISPLAY: none" colSpan="2"><asp:textbox id="txtCPhone" tabIndex="18" Width="175px" CssClass="InputText" runat="server" MaxLength="24"
							Height="20px"></asp:textbox></TD>
				</TR>
				<TR>
					<TD>Mobile No</TD>
					<TD colSpan="2"><asp:textbox id="txtFstMobileNo" tabIndex="8" Width="122px" CssClass="InputText" runat="server"
							MaxLength="12" Height="20px"></asp:textbox>&nbsp;SMS <INPUT id="chkFstSMSFlag" onclick="OnSMSFlagChange('txtFstMobileNo',this)" tabIndex="9"
							type="checkbox" name="chkFstSMSFlag" runat="server"></TD>
					<TD></TD>
					<TD></TD>
					<TD colSpan="2">&nbsp;&nbsp;&nbsp;</TD>
				</TR>
				<TR>
					<TD>
						<P align="left">Email</P>
					</TD>
					<TD colSpan="2"><asp:textbox id="txtEmail" tabIndex="10" Width="175px" CssClass="InputText" runat="server" MaxLength="50"
							Height="20px"></asp:textbox></TD>
					<TD></TD>
					<TD></TD>
					<TD colSpan="2"></TD>
				</TR>
				<TR>
					<TD>
						<P align="left">Address Pref</P>
					</TD>
					<TD colSpan="2"><SELECT id="lstAddressPref" style="WIDTH: 156px" tabIndex="11" name="lstAddressPref" runat="server">
							<OPTION value="Y" selected>Local Address</OPTION>
							<OPTION value="N">Correspondence Address</OPTION>
						</SELECT></TD>
					<TD></TD>
					<TD></TD>
					<TD colSpan="2"></TD>
				</TR>
				<TR>
					<TD></TD>
					<TD colSpan="2"></TD>
					<TD></TD>
					<TD></TD>
					<TD colSpan="2"></TD>
				</TR>
				<TR>
					<TD colSpan="7"><STRONG>
							<P><STRONG>
									<TABLE id="pnlForeignAddress" cellSpacing="1" cellPadding="1" width="628" border="0">
										<TBODY>
											<TR>
												<TD style="WIDTH: 360px" colSpan="3"><STRONG>(Correspondence Address&nbsp;For 
														Locals/Foreign Address</STRONG>
								</STRONG><STRONG>For NRIs</STRONG> ) <INPUT id="chkCopyToCorrAddress" onclick="CopyLocalAddress()" type="checkbox" name="chkCopyToCorrAddress">
							&nbsp;Same As Local Address </STRONG>
					</TD>
					<TD></TD>
				</TR>
				<TR>
					<TD style="WIDTH: 360px" colSpan="2"><STRONG></STRONG></TD>
					<TD></TD>
					<TD></TD>
				</TR>
				<TR>
					<TD>Address/Bldg</TD>
					<TD style="WIDTH: 260px"><asp:textbox id="txtFAddress1" tabIndex="19" Width="250px" CssClass="InputText" runat="server"
							MaxLength="36" Height="20px"></asp:textbox><FONT color="#ff9966"><FONT color="red">*</FONT></FONT></TD>
					<TD>FAX
					</TD>
					<TD><asp:textbox id="txtFFax" tabIndex="23" Width="175px" CssClass="InputText" runat="server" MaxLength="24"
							Height="20px"></asp:textbox></TD>
				</TR>
				<TR>
					<TD>Street/Area</TD>
					<TD style="WIDTH: 260px"><asp:textbox id="txtFAddress2" tabIndex="20" Width="250px" CssClass="InputText" runat="server"
							MaxLength="36" Height="20px"></asp:textbox></TD>
					<TD>Phone</TD>
					<TD><asp:textbox id="txtFPhone" tabIndex="24" Width="175px" CssClass="InputText" runat="server" MaxLength="24"
							Height="20px"></asp:textbox></TD>
				</TR>
				<TR>
					<TD>Locality</TD>
					<TD style="WIDTH: 260px"><asp:textbox id="txtFAddress3" tabIndex="21" Width="250px" CssClass="InputText" runat="server"
							MaxLength="36" Height="20px"></asp:textbox></TD>
					<TD>PIN</TD>
					<TD><asp:textbox id="txtFZIP" tabIndex="25" Width="72px" CssClass="InputText" runat="server" MaxLength="10"
							Height="20px"></asp:textbox></TD>
				</TR>
				<TR>
					<TD>City</TD>
					<TD style="WIDTH: 260px"><asp:textbox id="txtFAddress4" tabIndex="22" Width="250px" CssClass="InputText" runat="server"
							MaxLength="36" Height="20px"></asp:textbox><FONT color="red">*</FONT></TD>
					<TD>&nbsp;</TD>
					<TD></TD>
				</TR>
			</TABLE>
			&nbsp;</STRONG> </STRONG></P></TD>
			<TD style="WIDTH: 530px; HEIGHT: 20px"></TD>
			</TR></TBODY></TABLE>
			<TABLE id="tabContent" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; BORDER-BOTTOM: 1px solid"
				cellSpacing="0" cellPadding="0" width="100%" border="0">
				<tbody>
					<TR>
						<TD align="left"><STRONG>Second Holder Details</STRONG></TD>
						<TD align="left"><STRONG>Third Holder Details </STRONG>
						</TD>
					</TR>
					<TR>
						<TD align="left" width="45%"></TD>
						<TD align="left" width="45%"></TD>
					</TR>
					<TR>
						<TD align="left" width="45%"><INPUT id="ckhSecGetParAddress" onclick="ckhSecGetParAddress_Click();" tabIndex="1" type="checkbox"
								name="ckhSecGetParAddress" runat="server">&nbsp;Get Permanent 
							Address&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &nbsp;<INPUT id="chkSecHldrGetCoAddress" onclick="chkSecHldrGetCoAddress_Click();" tabIndex="1"
								type="checkbox" name="chkSecHldrGetCoAddress" runat="server">&nbsp;Get 
							Correspondance Address&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</TD>
						<TD align="left" width="45%"><INPUT id="ckhThrdGetParAddress" onclick="ckhThrdGetParAddress_Click();" tabIndex="1" type="checkbox"
								name="ckhThrdGetParAddress" runat="server">&nbsp;Get Permanent 
							Address&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &nbsp;<INPUT id="chkThrdHldrGetCoAddress" onclick="chkThrdHldrGetCoAddress_Click();" tabIndex="1"
								type="checkbox" name="chkThrdHldrGetCoAddress" runat="server">Get 
							Correspondance Address&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</TD>
					</TR>
					<TR>
						<TD vAlign="top" align="left"><STRONG>
								<TABLE id="pnlSecondHolderDetails" style="WIDTH: 100%" cellSpacing="1" cellPadding="1"
									border="0">
									<TR>
										<TD style="WIDTH: 80px" width="80"></TD>
										<TD width="70%"></TD>
									</TR>
									<TR>
										<TD style="WIDTH: 80px">2nd Holder Name
										</TD>
										<TD><asp:textbox id="txtSecHolderName" tabIndex="1" Width="250px" CssClass="InputText" runat="server"
												MaxLength="45" Height="20px"></asp:textbox></TD>
									</TR>
									<TR>
										<TD style="WIDTH: 80px">Father /Husb Name</TD>
										<TD><asp:textbox id="txtSecFHName" tabIndex="2" Width="250px" CssClass="InputText" runat="server"
												MaxLength="45" Height="20px"></asp:textbox></TD>
									</TR>
									<TR>
										<TD style="WIDTH: 80px">Address/Bldg</TD>
										<TD><asp:textbox id="txtSecAddrBuild" tabIndex="3" Width="250px" CssClass="InputText" runat="server"
												MaxLength="36" Height="20px"></asp:textbox></TD>
									</TR>
									<TR>
										<TD style="WIDTH: 80px">Street/Area</TD>
										<TD><asp:textbox id="txtSecStreet" tabIndex="4" Width="250px" CssClass="InputText" runat="server"
												MaxLength="36" Height="20px"></asp:textbox></TD>
									</TR>
									<TR>
										<TD style="WIDTH: 80px">Locality</TD>
										<TD><asp:textbox id="txtSecLocality" tabIndex="5" Width="250px" CssClass="InputText" runat="server"
												MaxLength="36" Height="20px"></asp:textbox></TD>
									</TR>
									<TR>
										<TD style="WIDTH: 80px">City</TD>
										<TD><asp:textbox id="txtSecCity" tabIndex="6" Width="144px" CssClass="InputText" runat="server" MaxLength="36"
												Height="20px"></asp:textbox>&nbsp;Pin&nbsp;
											<asp:textbox id="txtSecPin" tabIndex="7" Width="72px" CssClass="inputtext" runat="server" MaxLength="6"
												Height="20px"></asp:textbox></TD>
									</TR>
									<TR>
										<TD style="WIDTH: 80px">Phone</TD>
										<TD><asp:textbox id="txtSecPhone" tabIndex="8" Width="175px" CssClass="InputText" runat="server"
												MaxLength="24" Height="20px"></asp:textbox></TD>
									</TR>
									<TR>
										<TD style="WIDTH: 80px">Mobile Phone</TD>
										<TD><asp:textbox id="txtSecMobileNo" tabIndex="9" CssClass="InputText" runat="server" MaxLength="12"
												Height="20px"></asp:textbox>&nbsp;SMS <INPUT id="chkSecSMSFlag" onclick="OnSMSFlagChange('txtSecMobileNo',this)" tabIndex="10"
												type="checkbox" name="chkSecSMSFlag" runat="server"></TD>
									</TR>
									<TR>
										<TD style="WIDTH: 80px">EMail Id</TD>
										<TD><asp:textbox id="txtSecEmailId" tabIndex="11" Width="250px" CssClass="inputtext" runat="server"
												MaxLength="50" Height="20px"></asp:textbox></TD>
									</TR>
									<TR>
										<TD style="WIDTH: 80px">PAN No
										</TD>
										<TD><INPUT id="chkSecondHolderPanNo" onclick="return OnSecHolderPanCheck_Click();" tabIndex="12"
												type="checkbox" name="chkSecondHolderPanNo" runat="server">
											<asp:textbox id="txtSecPAN" tabIndex="13" Width="80px" CssClass="InputText" runat="server" MaxLength="10"
												Height="20px" Enabled="False"></asp:textbox>&nbsp;MAPIN Id&nbsp;
											<asp:textbox id="txtSecMapinId" tabIndex="14" Width="80px" CssClass="InputText" runat="server"
												MaxLength="9" Height="20px"></asp:textbox></TD>
									</TR>
								</TABLE>
							</STRONG>
						</TD>
						<TD vAlign="top" align="left">
							<TABLE id="pnlThirdHolderDetails" cellSpacing="1" cellPadding="1" width="100%" border="0">
								<TR>
									<TD width="30%"></TD>
									<TD width="70%"></TD>
								</TR>
								<TR>
									<TD>3rd Holder&nbsp; Name</TD>
									<TD><asp:textbox id="txtTrdHolderName" tabIndex="15" Width="250px" CssClass="InputText" runat="server"
											MaxLength="45" Height="20px"></asp:textbox></TD>
								</TR>
								<TR>
									<TD>Father/Husb Name
									</TD>
									<TD><asp:textbox id="txtTrdFHName" tabIndex="16" Width="250px" CssClass="Inputtext" runat="server"
											MaxLength="45" Height="20px"></asp:textbox></TD>
								</TR>
								<TR>
									<TD style="HEIGHT: 17px">Address/Bldg</TD>
									<TD style="HEIGHT: 17px"><asp:textbox id="txtThrdAddrBuild" tabIndex="17" Width="250px" CssClass="InputText" runat="server"
											MaxLength="36" Height="20px"></asp:textbox></TD>
								</TR>
								<TR>
									<TD style="HEIGHT: 17px">Street/Area</TD>
									<TD style="HEIGHT: 17px"><asp:textbox id="txtThrdStreet" tabIndex="18" Width="250px" CssClass="InputText" runat="server"
											MaxLength="36" Height="20px"></asp:textbox></TD>
								</TR>
								<TR>
									<TD style="HEIGHT: 17px">Locality</TD>
									<TD style="HEIGHT: 17px"><asp:textbox id="txtThrdlocality" tabIndex="19" Width="250px" CssClass="InputText" runat="server"
											MaxLength="36" Height="20px"></asp:textbox></TD>
								</TR>
								<TR>
									<TD style="HEIGHT: 17px">City</TD>
									<TD style="HEIGHT: 17px"><asp:textbox id="txtThrdCity" tabIndex="20" Width="144px" CssClass="InputText" runat="server"
											MaxLength="36" Height="20px"></asp:textbox>&nbsp;Pin&nbsp;
										<asp:textbox id="txtThrdPin" tabIndex="21" Width="72px" CssClass="inputtext" runat="server" MaxLength="6"
											Height="20px"></asp:textbox></TD>
								</TR>
								<TR>
									<TD style="HEIGHT: 17px">Phone</TD>
									<TD style="HEIGHT: 17px"><asp:textbox id="txtThrdPhone" tabIndex="22" Width="175px" CssClass="InputText" runat="server"
											MaxLength="24" Height="20px"></asp:textbox></TD>
								</TR>
								<TR>
									<TD>Mobile Phone</TD>
									<TD><asp:textbox id="txtTrdMobileNo" tabIndex="23" CssClass="InputText" runat="server" MaxLength="12"
											Height="20px"></asp:textbox>&nbsp;SMS <INPUT id="chkTrdSMSFlag" onclick="OnSMSFlagChange('txtTrdMobileNo',this)" tabIndex="24"
											type="checkbox" name="Checkbox1" runat="server"></TD>
								</TR>
								<TR>
									<TD>EMail Id</TD>
									<TD><asp:textbox id="txtTrdEmailId" tabIndex="25" Width="250px" CssClass="inputtext" runat="server"
											MaxLength="50" Height="20px"></asp:textbox></TD>
								</TR>
								<TR>
									<TD>PAN No</TD>
									<TD><INPUT id="chkThirdHolderPanNo" onclick="return OnThirdHolderPanCheck_Click();" tabIndex="26"
											type="checkbox" name="chkThirdHolderPanNo" runat="server"><asp:textbox id="txtTrdPAN" tabIndex="27" Width="80px" CssClass="InputText" runat="server" MaxLength="10"
											Height="20px" Enabled="False"></asp:textbox>&nbsp;MAPIN Id&nbsp;
										<asp:textbox id="txtTrdMapinId" tabIndex="28" Width="80px" CssClass="InputText" runat="server"
											MaxLength="9" Height="20px"></asp:textbox></TD>
								</TR>
							</TABLE>
						</TD>
					</TR>
					<TR>
						<TD align="left"></TD>
						<TD align="left"></TD>
					</TR>
					<TR>
						<TD style="HEIGHT: 18px" vAlign="top" align="left">
							<TABLE id="Table2" style="WIDTH: 208px; HEIGHT: 20px" cellSpacing="0" cellPadding="0" border="0">
								<TR>
									<TD><INPUT id="optNone" onclick="optNone_onclick()" tabIndex="9" type="radio" CHECKED value="optNone"
											name="RadioGroup" runat="server">None</TD>
									<TD><INPUT id="optNominee" onclick="optNominee_onclick()" tabIndex="9" type="radio" value="optNominee"
											name="RadioGroup" runat="server">Nominee</TD>
									<TD><INPUT id="optGuardian" onclick="optGuardian_onclick()" tabIndex="9" type="radio" value="optGuardian"
											name="RadioGroup" runat="server">Guardian</TD>
								</TR>
							</TABLE>
						</TD>
						<TD style="HEIGHT: 18px" align="left"><STRONG></STRONG></TD>
					</TR>
					<TR>
						<TD vAlign="top" align="left" rowSpan="8">
							<TABLE id="pnlNGDetails" cellSpacing="1" cellPadding="1" width="100%" border="0" name="pnlNGDetails">
								<TR>
									<TD width="20%"></TD>
									<TD width="80%"></TD>
								</TR>
								<TR>
									<TD colSpan="2"><STRONG>Nominee/Guardian</STRONG> <INPUT class="inputButton" id="cmdNomineeChange" style="WIDTH: 80px; HEIGHT: 20px" onclick="cmdNomineeChange_onclick()"
											type="button" value="Change" name="cmdNomineeChange" runat="server"> <INPUT class="inputButton" id="cmdNomineeDone" style="DISPLAY: none; WIDTH: 80px; HEIGHT: 20px"
											onclick="cmdNomineeDone_onclick()" tabIndex="20" type="button" value="Done" name="cmdNomineeDone" runat="server">&nbsp;
										<INPUT class="inputButton" id="cmdNomineeCancel" style="DISPLAY: none; WIDTH: 80px; HEIGHT: 20px"
											onclick="cmdNomineeCancel_onclick()" type="button" value="Cancel" name="cmdNomineeCancel"
											runat="server"> </STRONG></TD>
								</TR>
								<TR>
									<TD></TD>
									<TD><INPUT id="chkCopyToNGAddress" onclick="CopyLocalAddressToNominee()" tabIndex="18" type="checkbox"
											name="chkCopyToNGAddress" runat="server"><FONT size="1">Same as Local Address</FONT>
									</TD>
								</TR>
								<TR>
									<TD>Name</TD>
									<TD><asp:textbox id="txtNGName" tabIndex="19" Width="250px" CssClass="InputText" runat="server" Height="20px"
											Columns="45"></asp:textbox><FONT color="red">*</FONT></TD>
								</TR>
								<TR>
									<TD>Address/Bldg</TD>
									<TD><asp:textbox id="txtNGAddress1" tabIndex="20" Width="250px" CssClass="InputText" runat="server"
											MaxLength="36" Height="20px" Columns="35"></asp:textbox><FONT color="red">*</FONT></TD>
								</TR>
								<TR>
									<TD>Street/Area</TD>
									<TD><asp:textbox id="txtNGAddress2" tabIndex="21" Width="250px" CssClass="InputText" runat="server"
											MaxLength="36" Height="20px" Columns="35"></asp:textbox></TD>
								</TR>
								<TR>
									<TD>Locality</TD>
									<TD><asp:textbox id="txtNGAddress3" tabIndex="22" Width="250px" CssClass="InputText" runat="server"
											MaxLength="36" Height="20px" Columns="35"></asp:textbox></TD>
								</TR>
								<TR>
									<TD>City</TD>
									<TD><asp:textbox id="txtNGAddress4" tabIndex="23" Width="250px" CssClass="inputText" runat="server"
											MaxLength="36" Height="20px" Columns="35"></asp:textbox><FONT color="red">*</FONT></TD>
								</TR>
								<TR>
									<TD>PIN</TD>
									<TD><asp:textbox id="txtNGZIP" tabIndex="24" Width="72px" CssClass="InputText" runat="server" MaxLength="7"
											Height="20px" Columns="6"></asp:textbox>&nbsp;<FONT color="red">*</FONT></TD>
								</TR>
							</TABLE>
						</TD>
						<TD vAlign="top" align="right">
							<TABLE id="pnlNomineeDetails" style="DISPLAY: none" cellSpacing="1" cellPadding="1" width="100%"
								border="0">
								<TR>
									<TD style="WIDTH: 132px">Relationship</TD>
									<TD><asp:dropdownlist id=lstRelation tabIndex=25 Width="100px" runat="server" Height="12px" DataSource="<%# oDVRelations %>" DataValueField="Relationship_code" DataTextField="description">
										</asp:dropdownlist><FONT color="red">*</FONT></TD>
								</TR>
								<TR>
									<TD style="WIDTH: 132px">Minor (Nominee)</TD>
									<TD><INPUT id="chkMinor" onclick="chkMinor_onclick(this.checked)" tabIndex="26" type="checkbox"
											name="Checkbox1" runat="server"></TD>
								</TR>
								<TR>
									<TD style="WIDTH: 132px">Minor Nominee's&nbsp;DOB</TD>
									<TD><INPUT class="inputText" id="txtNomineeDOB" style="WIDTH: 77px; HEIGHT: 20px" tabIndex="27"
											type="text" maxLength="10" size="7" value="dd/mm/yyyy" name="txtNomineeDOB" runat="server"></TD>
								</TR>
							</TABLE>
							<TABLE id="pnlApplicantDetails" style="DISPLAY: none" cellSpacing="1" cellPadding="1" width="100%"
								border="0">
								<TR>
									<TD style="WIDTH: 131px"></TD>
									<TD></TD>
								</TR>
							</TABLE>
						</TD>
					</TR>
					<TR>
						<TD vAlign="top" align="left">
							<TABLE id="pnlMinorNomineeGuardianDetails" style="DISPLAY: none" width="100%">
								<TR>
									<TD align="left" colSpan="2"><STRONG>Minor Nominee's Guardian Details</STRONG></TD>
								</TR>
								<TR>
									<TD align="left">Guardian Name</TD>
									<TD align="left"><asp:textbox id="txtMinorNomGrdName" tabIndex="29" Width="250px" CssClass="InputText" runat="server"
											Height="20px" Columns="45"></asp:textbox><FONT color="red">*</FONT></TD>
								</TR>
								<TR>
									<TD align="left">Address/Bldg</TD>
									<TD align="left"><asp:textbox id="txtMinorNomGrdAdd1" tabIndex="30" Width="250px" CssClass="InputText" runat="server"
											MaxLength="36" Height="20px" Columns="35"></asp:textbox><FONT color="red">*</FONT></TD>
								</TR>
								<TR>
									<TD align="left">Street/Area</TD>
									<TD align="left"><asp:textbox id="txtMinorNomGrdAdd2" tabIndex="31" Width="250px" CssClass="InputText" runat="server"
											MaxLength="36" Height="20px" Columns="35"></asp:textbox></TD>
								</TR>
								<TR>
									<TD align="left">Locality</TD>
									<TD align="left"><asp:textbox id="txtMinorNomGrdAdd3" tabIndex="32" Width="250px" CssClass="InputText" runat="server"
											MaxLength="36" Height="20px" Columns="35"></asp:textbox></TD>
								</TR>
								<TR>
									<TD align="left">City</TD>
									<TD align="left"><asp:textbox id="txtMinorNomGrdAdd4" tabIndex="33" Width="250px" CssClass="inputText" runat="server"
											MaxLength="36" Height="20px" Columns="35"></asp:textbox><FONT color="red">*</FONT></TD>
								</TR>
								<TR>
									<TD align="left">PIN</TD>
									<TD align="left"><asp:textbox id="txtMinorNomGrdPIN" tabIndex="34" Width="72px" CssClass="InputText" runat="server"
											MaxLength="7" Height="20px" Columns="6"></asp:textbox><FONT color="red">*</FONT></TD>
								</TR>
							</TABLE>
						</TD>
					</TR>
				</tbody>
			</TABLE>
			<TABLE id="tabContent" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; BORDER-BOTTOM: 1px solid"
				cellSpacing="0" cellPadding="0" width="95%" border="0">
				<TR>
					<TD width="15%"></TD>
					<TD width="40%"></TD>
					<TD width="20%"></TD>
					<TD width="20%"></TD>
				</TR>
				<TR>
					<TD style="WIDTH: 123px; HEIGHT: 22px" align="left" width="123">Bank Acct No</TD>
					<TD style="HEIGHT: 22px" align="left"><asp:textbox id="txtBnkAccntNo" tabIndex="1" Width="120px" CssClass="InputText" runat="server"
							MaxLength="30" Height="20px"></asp:textbox>&nbsp;<FONT color="red">*</FONT></TD>
					<TD style="WIDTH: 166px; HEIGHT: 22px" width="166">Account Type</TD>
					<TD style="HEIGHT: 22px"><SELECT id="lstBnkAccntType" style="WIDTH: 121px" tabIndex="8" name="lstBnkAccntType" runat="server">
							<OPTION selected></OPTION>
						</SELECT>&nbsp;<FONT color="red">*</FONT></TD>
				</TR>
				<TR>
					<TD style="WIDTH: 123px; HEIGHT: 21px" align="left" width="123">Bank Name</TD>
					<TD style="HEIGHT: 21px" align="left"><asp:textbox id="txtBnkName" tabIndex="2" Width="250px" CssClass="InputText" runat="server" MaxLength="35"
							Height="20px"></asp:textbox>&nbsp;<INPUT class="InputButton" id="cmdDivBankSearch" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdDivBankSearch_onClick();"
							tabIndex="3" type="button" value="..." name="cmdDivBankSearch" runat="server"></TD>
					<TD style="WIDTH: 166px; HEIGHT: 21px" width="166">MICR No</TD>
					<TD style="HEIGHT: 21px"><asp:textbox id="txtBnkMICR" tabIndex="9" Width="106" CssClass="InputText" runat="server" MaxLength="9"
							Height="20px"></asp:textbox></TD>
				</TR>
				<TR>
					<TD style="WIDTH: 123px" align="left" width="123" height="24">
						<P>Address:Branch&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</P>
					</TD>
					<TD align="left" height="24"><asp:textbox id="txtBnkAddress" tabIndex="4" Width="250px" CssClass="InputText" runat="server"
							MaxLength="36" Height="20px"></asp:textbox>&nbsp;<FONT color="red">*</FONT></TD>
					<TD style="WIDTH: 166px" width="166" height="24">PAN
					</TD>
					<TD><INPUT id="chkFirstHolderPanNo" disabled tabIndex="1" type="checkbox" CHECKED name="chkFirstHolderPanNo"
							runat="server">&nbsp;
						<asp:textbox id="txtITPANo" tabIndex="10" Width="106" CssClass="InputText" runat="server" MaxLength="10"
							Height="20px"></asp:textbox><FONT color="red">*</FONT></TD>
				</TR>
				<TR>
					<TD style="WIDTH: 123px" align="left" width="123" height="24">Bldg&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</TD>
					<TD align="left" height="24"><asp:textbox id="txtBnkAddress2" tabIndex="5" Width="250px" CssClass="InputText" runat="server"
							MaxLength="36" Height="20px"></asp:textbox></TD>
					<TD style="WIDTH: 166px" width="166" height="24">Tax Deduct Status</TD>
					<TD><asp:textbox id="txtDeductStatus" tabIndex="11" Width="106" CssClass="InputText" runat="server"
							MaxLength="20" Height="20px"></asp:textbox></TD>
				</TR>
				<TR>
					<TD style="WIDTH: 123px; HEIGHT: 19px" align="left" width="123">Street/Area&nbsp; 
						&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</TD>
					<TD style="HEIGHT: 19px" align="left"><asp:textbox id="txtBnkAddress3" tabIndex="6" Width="250px" CssClass="InputText" runat="server"
							MaxLength="36" Height="20px"></asp:textbox></TD>
					<TD style="WIDTH: 166px; HEIGHT: 19px" align="left" width="166">RBI&nbsp;Ref No<BR>
						(for NRI Acct)</TD>
					<TD style="HEIGHT: 19px" align="left"><asp:textbox id="txtRBIRefNo" tabIndex="12" Width="106" CssClass="InputText" runat="server" MaxLength="59"
							Height="20px"></asp:textbox></TD>
				</TR>
				<TR>
					<TD style="WIDTH: 123px; HEIGHT: 21px" align="left" width="123">City &nbsp;</TD>
					<TD style="HEIGHT: 21px"><asp:textbox id="txtBnkAddress4" tabIndex="6" Width="250px" CssClass="InputText" runat="server"
							MaxLength="36" Height="20px"></asp:textbox>&nbsp;<FONT color="red">*</FONT></TD>
					<TD style="WIDTH: 166px; HEIGHT: 21px" align="left" width="166">RBI Approval Date</TD>
					<TD style="HEIGHT: 21px" align="left"><INPUT class="inputText" id="txtRBIApprovalDate" style="WIDTH: 103px; HEIGHT: 20px" tabIndex="12"
							type="text" maxLength="10" size="11" value="dd/mm/yyyy" name="txtRBIApprovalDate" runat="server"></TD>
				</TR>
				<TR>
					<TD style="WIDTH: 123px; HEIGHT: 19px" align="left" width="123">Pin</TD>
					<TD style="HEIGHT: 19px"><asp:textbox id="txtBnkPIN" tabIndex="7" Width="72px" CssClass="InputText" runat="server" MaxLength="7"
							Height="20px"></asp:textbox></TD>
					<TD style="WIDTH: 166px; HEIGHT: 19px" align="left" width="166"></TD>
					<TD style="HEIGHT: 19px" align="left"><INPUT id="hdnBnkBranchCode" style="WIDTH: 69px; HEIGHT: 19px" type="hidden" size="6" name="hdnBnkBranchCode"
							runat="server"></TD>
				</TR>
				<TR>
					<TD style="WIDTH: 123px; HEIGHT: 12px" align="right" width="123"></TD>
					<TD style="HEIGHT: 12px">&nbsp;</TD>
					<TD style="WIDTH: 166px; HEIGHT: 12px" align="left" width="200"></TD>
					<TD style="HEIGHT: 12px" align="left"></TD>
				</TR>
				<TR>
					<TD style="WIDTH: 123px; HEIGHT: 21px" align="right" width="123"></TD>
					<TD style="HEIGHT: 21px"></TD>
					<TD style="WIDTH: 166px; HEIGHT: 21px" align="left" width="166"></TD>
					<TD style="HEIGHT: 21px" align="left"></TD>
				</TR>
				<TR>
					<TD style="WIDTH: 123px; HEIGHT: 12px" align="right" width="123"></TD>
					<TD style="HEIGHT: 12px"></TD>
					<TD style="WIDTH: 166px; HEIGHT: 12px" align="left" width="166">&nbsp;</TD>
					<TD style="HEIGHT: 12px" align="left"></TD>
				</TR>
			</TABLE>
			<TABLE id="tabContent" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; BORDER-BOTTOM: 1px solid"
				cellSpacing="0" cellPadding="0" width="95%" border="2">
				<TR>
					<TD vAlign="top" colSpan="3">
						<TABLE id="tblSignatories" cellSpacing="1" cellPadding="1" width="80%" bgColor="whitesmoke"
							border="0" runat="server">
							<TR>
								<TH>
									Reference</TH>
								<TH>
									Signatory Name</TH>
								<TH>
									Category</TH></TR>
						</TABLE>
					</TD>
				</TR>
				<TR>
					<TD vAlign="top">&nbsp; <INPUT class="inputButton" id="cmdAddSignatory" onclick="cmdAddSignatory_onClick('','')"
							type="button" value="+" name="cmdAddSignatory" runat="server">&nbsp;<INPUT id="hdnRefNo" type="hidden" name="hdnRefNo" runat="server">
					</TD>
					<TD>&nbsp;</TD>
					<TD></TD>
				</TR>
				<TR>
					<TD style="WIDTH: 252px" width="252"><STRONG>Client Signature</STRONG></TD>
					<TD><STRONG>POA Signature</STRONG></TD>
					<TD></TD>
				</TR>
				<TR> <!--
										<TD style="WIDTH: 252px; HEIGHT: 128px" vAlign="top" width="252"><TEXTAREA class="inputTextarea" id="Textarea1" name="Textarea1" rows="7" cols="27"></TEXTAREA>&nbsp;
											<INPUT class="inputButton" id="cmdScan1" style="WIDTH: 50px; HEIGHT: 20px" type="button" value="Scan" name="Button3" height="20" width="50"></TD>
										<TD style="HEIGHT: 128px" vAlign="top"><TEXTAREA class="inputTextArea" id="Textarea2" name="Textarea1" rows="7" cols="27"></TEXTAREA>
											<INPUT class="inputButton" id="cmsScan2" style="WIDTH: 50px; HEIGHT: 20px" type="button" value="Scan" name="Button3"></TD>
											-->
					<TD vAlign="top">&nbsp; <IMG id="imgClientSign" height="200" alt="Scan Signature" width="200" border="1" runat="server">
					</TD>
					<TD vAlign="top"><IMG id="imgPoaSign" height="200" alt="Scan Signature " width="200" border="1" runat="server">
					</TD>
					<TD style="HEIGHT: 128px" vAlign="top"></TD>
				</TR>
				<TR>
					<TD style="WIDTH: 252px" width="252"><INPUT class="inputbutton" id="btnScanClientImage" onclick="Signature_onclick('CLIENT');"
							type="button" value="Scan" name="btnScanClientImage"> <INPUT class="inputbutton" id="btnAttachClientImage" onclick="SignatureFile_onclick('CLIENT');"
							type="button" value="Attach" name="btnAttachClientImage">
					</TD>
					<TD vAlign="top"><INPUT class="inputbutton" id="btnScanPOAImage" onclick="Signature_onclick('POA');" type="button"
							value="Scan" name="btnScanPOAImage"> <INPUT class="inputbutton" id="btnAttachPOAImage" onclick="SignatureFile_onclick('POA');"
							type="button" value="Attach" name="btnAttachPOAImage"> <INPUT id="chkPOAFlag" tabIndex="7" type="checkbox" name="chkPOAFlag" runat="server">&nbsp;POA&nbsp;To 
						Operate Account&nbsp;
					</TD>
				</TR>
				<TR>
					<TD style="WIDTH: 252px" vAlign="top" width="252"></TD>
					<TD vAlign="top"></TD>
					<TD vAlign="top"></TD>
				</TR>
			</TABLE>
			<TABLE id="tabContent" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; BORDER-BOTTOM: 1px solid"
				cellSpacing="0" cellPadding="0" width="95%" border="0">
				<TR vAlign="top">
					<TD style="WIDTH: 164px">Bill Scheme</TD>
					<TD><asp:textbox id="txtBillScheme" tabIndex="1" Width="51px" CssClass="InputText" runat="server"
							MaxLength="2" Height="20px"></asp:textbox>&nbsp;<INPUT class="InputText" id="txtBillSchemeDesc" style="WIDTH: 107px; HEIGHT: 20px" readOnly
							type="text" maxLength="0" size="12" name="txtBillSchemeDesc" runat="server">&nbsp;<INPUT class="InputButton" id="cmdBillScheme" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdBillScheme_onclick();"
							tabIndex="1" type="button" value="..." name="cmdBillScheme" runat="server"></TD>
					<TD style="WIDTH: 156px">Statement Frequency
					</TD>
					<TD><SELECT id="lstStatementFrequency" style="WIDTH: 143px" tabIndex="3" name="lstStatementFrequency"
							runat="server">
							<OPTION selected></OPTION>
						</SELECT></TD>
				</TR>
				<TR>
					<TD style="WIDTH: 164px"></TD>
					<TD></TD>
					<TD style="WIDTH: 156px"></TD>
					<TD><asp:textbox id="txtRelId" tabIndex="1" Width="134px" CssClass="InputText" runat="server" Height="20px"
							Columns="14" Visible="False"></asp:textbox><INPUT class="InputButton" id="cmdCRNSearch" style="DISPLAY: none; WIDTH: 20px; HEIGHT: 20px"
							onclick="cmdSubbrokerSearchBtn_onClick();" tabIndex="1" type="button" value="..." name="cmdSubbrokerSearchBtn" runat="server"></TD>
				</TR>
				<TR>
					<TD style="WIDTH: 164px"><STRONG>Charges Bank Details</STRONG></TD>
					<TD colSpan="2"><INPUT id="chkCopyDivBank" onclick="chkCopyDivBankOnclick()" tabIndex="6" type="checkbox"
							name="chkCopyDivBank" runat="server">&nbsp;A/c Details same as dividend 
						bank&nbsp;</TD>
					<TD></TD>
				</TR>
				<TR>
					<TD style="WIDTH: 164px; HEIGHT: 19px">Bank Acct No</TD>
					<TD style="HEIGHT: 19px"><asp:textbox id="txtCBankAcctNumber" tabIndex="6" Width="120px" CssClass="InputText" runat="server"
							MaxLength="16" Height="20px"></asp:textbox></TD>
					<TD style="WIDTH: 156px; HEIGHT: 19px">Account Type</TD>
					<TD style="HEIGHT: 19px"><SELECT id="lstCBankAccntType" style="WIDTH: 145px" tabIndex="11" name="lstCBankAccntType"
							runat="server">
							<OPTION selected></OPTION>
						</SELECT></TD>
				</TR>
				<TR>
					<TD style="WIDTH: 164px; HEIGHT: 19px">Bank Name</TD>
					<TD style="HEIGHT: 19px"><asp:textbox id="txtCBankName" tabIndex="7" Width="160px" CssClass="InputText" runat="server"
							Height="20px" ReadOnly="True"></asp:textbox>&nbsp;<INPUT class="InputButton" id="cmdPaymentBankBtn" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdPaymentBankBtn_onClick();"
							tabIndex="8" type="button" value="..." name="cmdPaymentBankBtn" runat="server"></TD>
					<TD style="WIDTH: 156px; HEIGHT: 19px">MICR No</TD>
					<TD style="HEIGHT: 19px"><asp:textbox id="txtCMICR" tabIndex="12" CssClass="InputText" runat="server" Height="20px" ReadOnly="True"></asp:textbox></TD>
				</TR>
				<TR>
					<TD style="WIDTH: 164px">Bank Code</TD>
					<TD><asp:textbox id="txtCBankCode" tabIndex="9" Width="94px" CssClass="InputText" runat="server"
							MaxLength="6" Height="20px" ReadOnly></asp:textbox>&nbsp;<INPUT class="inputButton" id="cmdChargeBankClear" style="WIDTH: 40px; HEIGHT: 20px" accessKey="G"
							onclick="cmdChargeBankClear_onclick()" tabIndex="7" type="button" value="Clear" name="cmdChargeBankClear"></TD>
					<TD style="WIDTH: 156px">Branch Name</TD>
					<TD><INPUT class="InputText" id="txtCBranchName" style="WIDTH: 153px; HEIGHT: 20px" readOnly
							type="text" size="20" name="txtCBranchName" runat="server"></TD>
				</TR>
				<TR>
					<TD style="WIDTH: 164px"></TD>
					<TD></TD>
					<TD style="WIDTH: 156px"></TD>
					<TD></TD>
				</TR>
				<TR>
					<TD style="WIDTH: 164px"><STRONG><INPUT class="InputButton" id="cmdShowPaymentDetails" style="WIDTH: 20px; HEIGHT: 20px"
								onclick="cmdShowPayment_Click(this.value)" type="button" value="+">&nbsp;Payment&nbsp;Details</STRONG></TD>
					<TD></TD>
					<TD style="WIDTH: 156px"></TD>
					<TD></TD>
				</TR>
				<TR id="paydet" name="paydet">
					<TD style="WIDTH: 164px">Membership fees (Rs)</TD>
					<TD><asp:textbox id="txtPDFees" tabIndex="13" CssClass="InputText" runat="server" MaxLength="12"
							Height="20px"></asp:textbox></TD>
					<TD style="WIDTH: 156px">Deposit Amount (Rs)</TD>
					<TD><asp:textbox id="txtPDDepositAmt" tabIndex="18" CssClass="InputText" runat="server" MaxLength="12"
							Height="20px"></asp:textbox></TD>
				</TR>
				<TR>
					<TD style="WIDTH: 164px; HEIGHT: 20px">Receipt No</TD>
					<TD style="HEIGHT: 20px"><asp:textbox id="txtPDRecepient" tabIndex="14" CssClass="InputText" runat="server" MaxLength="10"
							Height="20px"></asp:textbox></TD>
					<TD style="WIDTH: 156px; HEIGHT: 20px">Deposit Receipt No</TD>
					<TD style="HEIGHT: 20px"><asp:textbox id="txtPDDepoRecNo" tabIndex="19" CssClass="InputText" runat="server" MaxLength="15"
							Height="20px"></asp:textbox></TD>
				</TR>
				<TR id="paydet" name="paydet">
					<TD style="WIDTH: 164px">Payment Mode</TD>
					<TD><asp:dropdownlist id="lstPDPM" tabIndex="15" Width="128px" CssClass="InputLabel" runat="server">
							<asp:ListItem Value="C">Cash</asp:ListItem>
							<asp:ListItem Value="Q">Cheque</asp:ListItem>
							<asp:ListItem Value="B" Selected="True">Both</asp:ListItem>
						</asp:dropdownlist></TD>
					<TD style="WIDTH: 156px">Cash Amount</TD>
					<TD><asp:textbox id="txtPDCash" tabIndex="20" CssClass="InputText" runat="server" MaxLength="12"
							Height="20px"></asp:textbox></TD>
				</TR>
				<TR>
					<TD style="WIDTH: 164px">Cheque Amount</TD>
					<TD><asp:textbox id="txtPDChequeAmount" tabIndex="16" CssClass="InputText" runat="server" MaxLength="10"
							Height="20px"></asp:textbox></TD>
					<TD style="WIDTH: 156px">Cheque No</TD>
					<TD><asp:textbox id="txtPDChequeNumber" tabIndex="21" CssClass="InputText" runat="server" MaxLength="15"
							Height="20px"></asp:textbox></TD>
				</TR>
				<TR id="paydet" name="paydet">
					<TD style="WIDTH: 164px">Bank Name</TD>
					<TD><asp:textbox id="txtPDBankName" tabIndex="17" Width="160px" CssClass="InputText" runat="server"
							MaxLength="50" Height="20px"></asp:textbox></TD>
					<TD style="WIDTH: 156px" colSpan="2"></TD>
				</TR>
				<TR>
					<TD colSpan="2"><asp:checkbox id="ChkSI" tabIndex="22" Width="256px" CssClass="InputLabel" runat="server" Height="15px"
							Text="Standing Instruction indicator for credit"></asp:checkbox></TD>
					<TD><INPUT id="chkFaxIndemnity" tabIndex="23" type="checkbox" name="Checkbox1" runat="server">&nbsp;Fax 
						Indemnity</TD>
				</TR>
				<TR>
					<TD style="WIDTH: 164px; HEIGHT: 13px"><STRONG>Documents Received</STRONG></TD>
					<TD style="HEIGHT: 13px"></TD>
					<TD style="WIDTH: 156px; HEIGHT: 13px" colSpan="2"><INPUT class="inputbutton" id="cmdKYCCompliance" style="WIDTH: 104px; HEIGHT: 20px" accessKey="c"
							onclick="cmdKYCCompliance_click()" type="button" value="KYC Compliance" name="cmdKYCCompliance" runat="server"></TD>
				</TR>
				<TR>
					<TD colSpan="4">&nbsp;
						<asp:checkboxlist id=ChklstDocumentRecieved tabIndex=100 Width="653px" runat="server" Height="7px" DataSource="<%# oDVRequiredDocuments %>" DataValueField="DOC_CODE" DataTextField="DOC_DESCRIPTION" DESIGNTIMEDRAGDROP="1083" RepeatDirection="Horizontal" RepeatColumns="4">
						</asp:checkboxlist></TD>
				</TR>
			</TABLE>
			<TABLE class="clsTabSelected" id="Table1" style="DISPLAY: block" cellSpacing="0" cellPadding="0"
				width="97%" bgColor="#66ffcc" border="0">
				<TR>
					<TD align="left" colSpan="4"><asp:label id="lblStatus" Font-Bold="True" Font-Size="XX-Small" Width="112px" runat="server"
							EnableViewState="False" ForeColor="Black"></asp:label><asp:label id="lblMsgForm" Font-Bold="True" Font-Size="XX-Small" Width="160px" runat="server"
							EnableViewState="False" ForeColor="Black"></asp:label><asp:label id="lblClient" Font-Bold="True" Font-Size="XX-Small" Width="104px" runat="server"
							EnableViewState="False" ForeColor="Black"></asp:label><INPUT id="chkRegisterOnly" tabIndex="200" type="checkbox" name="chkRegisterOnly" runat="server">
						<asp:label id="lblRegisterOnly" Font-Bold="True" Font-Size="XX-Small" Width="88px" runat="server"
							EnableViewState="False" ForeColor="Black"> Register Only</asp:label><asp:button id="cmdUserAccount" accessKey="B" tabIndex="200" Width="40px" CssClass="inputButton"
							runat="server" Height="20px" Text=" Back"></asp:button><asp:button id="cmdRelase" accessKey="B" tabIndex="200" Width="56px" CssClass="inputButton"
							runat="server" Height="20px" Text="Release"></asp:button>&nbsp;<INPUT class="inputText" id="txtSrchClientID" style="WIDTH: 64px; HEIGHT: 20px" tabIndex="6"
							type="text" maxLength="8" size="5" name="txtSrchClientID" runat="server">&nbsp;<INPUT class="InputButton" id="cmdGo" style="WIDTH: 20px; HEIGHT: 20px" onclick="return cmdValidateSrchClient();"
							tabIndex="1" type="submit" value="Go" name="cmdGo" runat="server"><INPUT class="inputButton" id="cmdSave" style="WIDTH: 80px; HEIGHT: 20px" accessKey="S"
							onclick="return cmdSave_onClick()" tabIndex="202" type="submit" value="Save" name="cmdSave" runat="server" DESIGNTIMEDRAGDROP="1249">&nbsp;
						<asp:button id="cmdAddNew" accessKey="N" tabIndex="201" Width="80px" CssClass="inputButton"
							runat="server" Height="20px" Text="New "></asp:button><INPUT class="inputbutton" id="cmdClr" style="WIDTH: 80px; HEIGHT: 20px" accessKey="c"
							onclick="clearDefaultValues(document.all);" type="button" value="Clear" name="cmdClr" runat="server">&nbsp;
						<INPUT class="inputbutton" id="cmdSaveDefaultValues" style="WIDTH: 80px; HEIGHT: 20px"
							accessKey="s" onclick="getDefaultValues(document.all);" type="button" value="Set" name="cmdSaveDefaultValues"
							runat="server">&nbsp; <INPUT id="hdnPreviousTimeStamp" style="WIDTH: 8px; HEIGHT: 22px" type="hidden" size="1"
							name="hdnPreviousTimeStamp" runat="server"> <INPUT id="hdnDefaultValuesXml" style="WIDTH: 8px; HEIGHT: 22px" type="hidden" size="1"
							name="hdnDefaultValues" runat="server"><INPUT id="hdnBenfStatusCode" style="WIDTH: 8px; HEIGHT: 22px" type="hidden" size="1" name="hdnBenfStatusCode"
							runat="server">&nbsp;
					</TD>
				</TR>
				<TR>
					<TD><INPUT id="chkWarnings" type="checkbox" name="chkWarnings" runat="server">
						<asp:label id="lblWarnigs" Font-Bold="True" Font-Size="XX-Small" Width="160px" runat="server"
							EnableViewState="False" ForeColor="Black">Suppress/Ignore Warnings</asp:label><INPUT id="hdnReleaseString" style="WIDTH: 8px; HEIGHT: 22px" type="hidden" size="1" name="hdnReleaseString"
							runat="server">
					</TD>
				</TR>
			</TABLE>
			<SCRIPT language="javascript">tabs[0].click();</SCRIPT>
			</TD></TR></TBODY></TABLE></DIV>
		</TD></TR></TABLE></FORM>
		<DIV id="errorDialog" style="BORDER-RIGHT: #ffffcc 1px solid; BORDER-TOP: #ffffcc 1px solid; Z-INDEX: 100; FILTER: CheckerBoard; LEFT: 28px; VISIBILITY: hidden; BORDER-LEFT: #ffffcc 1px solid; WIDTH: 200px; BORDER-BOTTOM: #ffffcc 1px solid; POSITION: absolute; TOP: 5px; BACKGROUND-COLOR: #ffffcc"
			runat="server">
			<TABLE id="TblerrorHeader">
				<TR>
					<TH>
						<FONT color="#0000f">Validation summary&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 
							&nbsp;&nbsp;&nbsp;</FONT></TH>
					<TH>
						<A id="DisplayErrDialog" accessKey="V" onclick="return cmd_DisplayErrDialog_onclick()"
							href="#" name="DisplayErrDialog">V </A>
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
