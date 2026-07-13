<%@ Page language="c#" Codebehind="frmPOASigAcctOpening.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.frmPOASigAcctOpening" %>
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
		<SCRIPT language="Javascript" src="scripts/POASignatory.js"></SCRIPT>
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
        
        
        function ValidatePANFlag()
        {
			if(document.all("chkPANFlag").checked)
			{
				document.all("txtPAN").readOnly=false;
			}
			else
			{
				document.all("txtPAN").value="";
				document.all("txtPAN").readOnly=true;
			}
        }
       
        function cmdSearchBranch_onclick()
		{
		var oArg = null;
		var retVal = window.showModalDialog("./FrameBranchHelpList.htm",oArg);			
		if (retVal != null)
			{				
				document.all("txtBranchCode").value =retVal.BranchCode;
				document.all("txtBranchName").value =retVal.BranchName;
			}
		}	
       function EnableDisableSigType()
        {
			if(document.all("lstSignatureType").value == "D")
			{
				document.all("trCAName").style.display = "inline";
				document.all("trCANumber").style.display = "inline";
				document.all("trExpiryDate").style.display = "inline";
			}
			else
			{
				document.all("trCAName").style.display = "none";
				document.all("trCANumber").style.display = "none";
				document.all("trExpiryDate").style.display = "none";
			}
            }

            // added by priya
            function setval()
            {
               // debugger;
                var ctr = document.getElementById("lstNatureof");
                document.all("hdnnature").value = document.getElementById("lstNatureof").value;
            }

            function lstAccntType_onchange() {
                try {
                    
                    var selectedItem = "";
                    if (document.all("optPOA").checked == true)
                    {
                        selectedItem = "dtpoa";
                    }
                    else if (document.all("optDDPI").checked == true)
                    {
                        selectedItem = "dtddp";
                    }
                    
                    
                    var objTypesXMLDOM = new ActiveXObject("Microsoft.XMLDOM");
                    var OptionSize = document.getElementById("lstNatureof").options.length - 1;
                    // remove all items 
                    for (var i = OptionSize; i >= 0; i--)
                       document.getElementById("lstNatureof").remove(i);

                    if (!objTypesXMLDOM.loadXML(XMLAccntTypesDetails.xml)) {
                        var Err = "XML string incorrect ";
                       // alert(Err);
                    }
                    else {
                       // debugger;

                        var nodes = objTypesXMLDOM.getElementsByTagName(selectedItem);
                       // var listsize = document.getElementById("lstAcctSubType").options.length - 1
                        newoption = document.createElement("OPTION");
                        newoption.text = "-Select-";
                        newoption.value = "";
                        document.getElementById("lstNatureof").add(newoption);
                        
                        for (var i = 0; i < nodes.length; i++) {
                            //if (nodes.item(i).childNodes.item(0).text == selectedItem) {
                                //alert(nodes.item(i).childNodes.item(0).text +":"+nodes.item(i).childNodes.item(2).text +":"+ nodes.item(i).childNodes.item(1).text );						
                                newoption = document.createElement("OPTION");
                                newoption.text = nodes.item(i).childNodes.item(1).text;
                                newoption.value = nodes.item(i).childNodes.item(0).text;
                                if (accntSubType != null && newoption.value == document.all("hdnnature").value) {
                                    newoption.selected = true;
                                }
                                document.getElementById("lstNatureof").add(newoption);
                            //}
                        }
                    }
                    
                }
                catch (ex) {
                    //stoperror();
                }

            }
        function HideShowControls()
        {
            //debugger;
         
            if (document.all("hdnCommand").value == "MODIFY" || document.all("hdnCommand").value == "VIEW" || document.all("hdnsave").value=="s")
            {
            }
            else
            document.all("hdnnature").value = "";
            document.all("trPOASigType").style.display = "inline";
            document.all("hdnsave").value = "";
            if (document.all("optPOA").checked == true || document.all("optDDPI").checked)
            {
                lstAccntType_onchange();
				if(document.all("lstType").value == "I")
				{
					if(document.all("lstSignatureType").value == "D")
					{
						document.all("trCAName").style.display = "inline";
						document.all("trCANumber").style.display = "inline";
						document.all("trExpiryDate").style.display = "inline";
					}
					else
					{
						document.all("trCAName").style.display = "none";
						document.all("trCANumber").style.display = "none";
						document.all("trExpiryDate").style.display = "none";
					}
					document.all("trShortName").style.display = "inline";
					document.all("trSignatureType").style.display = "inline";
					document.all("trMinNoOfSig").style.display = "none";
					document.all("trTotSig").style.display = "none";
					
					document.all("trRemarks").style.display = "inline";
					document.all("trAddress1").style.display = "none";
					document.all("trAddress2").style.display = "none";
					document.all("trAddress3").style.display = "none";
					document.all("trCity").style.display = "none";
					document.all("trState").style.display = "none";
					document.all("trPin").style.display = "none";
					document.all("trEmailId").style.display = "none";
					document.all("trPhone").style.display = "none";
					document.all("trMobileNo").style.display = "none";
					
					document.all("trFax").style.display = "none";
					document.all("trPAN").style.display = "none";
					document.all("trITCircleWard").style.display = "none";
					document.all("trModeOfOperation").style.display = "none";
					
                    document.all("trAdditionalRemarks").style.display = "inline";

                    // added priya
                    document.all("trNatureof").style.display = "inline";
                    					
				}
				else
				{
					document.all("trShortName").style.display = "inline";
					document.all("trCAName").style.display = "none";
					document.all("trCANumber").style.display = "none";
					document.all("trExpiryDate").style.display = "none";
					document.all("trSignatureType").style.display = "none";
					
					document.all("trMinNoOfSig").style.display = "inline";
					document.all("trTotSig").style.display = "inline";
					
					document.all("trRemarks").style.display = "none";
					document.all("trAddress1").style.display = "none";
					document.all("trAddress2").style.display = "none";
					document.all("trAddress3").style.display = "none";
					document.all("trCity").style.display = "none";
					document.all("trState").style.display = "none";
					document.all("trPin").style.display = "none";
					document.all("trEmailId").style.display = "none";
					document.all("trPhone").style.display = "none";
					document.all("trMobileNo").style.display = "none";
					document.all("trFax").style.display = "none";
					document.all("trPAN").style.display = "none";
					document.all("trITCircleWard").style.display = "none";
					document.all("trModeOfOperation").style.display = "none";
					
                    document.all("trAdditionalRemarks").style.display = "inline";
                    //added priya
                    document.all("trNatureof").style.display = "inline";
				}
			}
			else
			{
				if(document.all("lstType").value == "I")
				{
					document.all("trShortName").style.display = "inline";
					document.all("trSignatureType").style.display = "inline";
					document.all("trAddress1").style.display = "inline";
					document.all("trAddress2").style.display = "inline";
					document.all("trAddress3").style.display = "inline";
					document.all("trCity").style.display = "inline";
					document.all("trState").style.display = "inline";
					document.all("trPin").style.display = "inline";
					document.all("trEmailId").style.display = "inline";
					document.all("trPhone").style.display = "inline";
					document.all("trMobileNo").style.display = "inline";
					document.all("trFax").style.display = "inline";
					document.all("trPAN").style.display = "inline";
					
					if(document.all("lstSignatureType").value == "D")
					{
						document.all("trCAName").style.display = "inline";
						document.all("trCANumber").style.display = "inline";
						document.all("trExpiryDate").style.display = "inline";
					}
					else
					{
						document.all("trCAName").style.display = "none";
						document.all("trCANumber").style.display = "none";
						document.all("trExpiryDate").style.display = "none";
					}
					
					document.all("trMinNoOfSig").style.display = "none";
					document.all("trTotSig").style.display = "none";
					document.all("trRemarks").style.display = "inline";
					document.all("trITCircleWard").style.display = "none";
					document.all("trModeOfOperation").style.display = "none";
					
                    document.all("trAdditionalRemarks").style.display = "inline";
                    //added priya
                    document.all("trNatureof").style.display = "none";
					
				}
				else
				{
					document.all("trShortName").style.display = "inline";
					document.all("trSignatureType").style.display = "none";
					document.all("trAddress1").style.display = "none";
					document.all("trAddress2").style.display = "none";
					document.all("trAddress3").style.display = "none";
					document.all("trCity").style.display = "none";
					document.all("trState").style.display = "none";
					document.all("trPin").style.display = "none";
					document.all("trEmailId").style.display = "none";
					document.all("trPhone").style.display = "none";
					document.all("trMobileNo").style.display = "none";
					document.all("trFax").style.display = "none";
					document.all("trPAN").style.display = "none";
					
					
						document.all("trCAName").style.display = "none";
						document.all("trCANumber").style.display = "none";
						document.all("trExpiryDate").style.display = "none";
					
					
					document.all("trMinNoOfSig").style.display = "inline";
					document.all("trTotSig").style.display = "inline";
					document.all("trRemarks").style.display = "none";
					document.all("trITCircleWard").style.display = "none";
					document.all("trModeOfOperation").style.display = "inline";
					
                    document.all("trAdditionalRemarks").style.display = "inline";
                    //added priya
                    document.all("trNatureof").style.display = "none";
				
				}
			}
			
        }
		function EnableDisableAuthType()
		{
			if(document.all("optSignatory").checked == true)
			{
				document.all("trModeOfOperation").style.display = "inline";
			}
			else
			{
				document.all("trModeOfOperation").style.display = "none";
			}
		}
		
		function EnableDisableSignatoryType()	
		{
			if(document.all("lstType").value == "I")
			{
				document.all("txtMinNoOfSignatory").value="1";
				document.all("txtTotalSignatory").value="1";
				document.all("txtMinNoOfSignatory").readOnly=true;
			}
			else
			{
			
				//document.all("txtMinNoOfSignatory").value="";
				document.all("txtMinNoOfSignatory").readOnly=false;
				//document.all("txtTotalSignatory").value="";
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
		if(trim(document.all("txtSecHolderName").value) == "")
		{
			document.all("chkSecondHolderAuthFlag").checked = false;
		}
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
		if(trim(document.all("txtTrdHolderName").value) == "")
		{
			document.all("chkThirdHolderAuthFlag").checked = false;
		}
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
			if(document.all(MobileNo).value.length != 10)
			{
					alert("Invalid Mobile No. Please Enter 10 digit mobile no. starting with 8/9 . \nSMS is allowed only on valid mobile number.");
					chkSMSflag.checked = false;			
			}
			else
			{
				var sMobNo="";
				sMobNo=document.all(MobileNo).value;
				if(sMobNo.substring(0,1)!="9" && sMobNo.substring(0,1)!="8")
				{
					alert("Invalid Mobile No. Please Enter 10 digit mobile no. starting with 8/9 . \nSMS is allowed only on valid mobile number.");
					chkSMSflag.checked = false;			
				}
			}
		}
	}
	
	
	function body_onload()
	{
		//EnableDisableSigType();
		//EnableDisableAuthType();
		//EnableDisableSignatoryType();
		
		HideShowControls();
		ValidatePANFlag();
		
		try{InitializeMenuArea();}catch(e){}
		
		addhandlers(document.forms[0].all);
		if(bServerError)
		{		
			var errDlg = document.getElementById('errorDialog');
			errDlg.style.visibility = "visible"; 			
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
		
		
		if(document.all("hdnSelectedItem").value != "0")	
		{		
			//getPOASignatureMPOA();	
		}
		
				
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
			var RefIds = document.getElementsByName("txtReference");
			var SigNames = document.getElementsByName("txtSignatoryName");
			var SigRefCSV="";
			for(i = 0; i < RefIds.length; i++ )
			{
				var RefId = RefIds[i].value;
				var SigName = SigNames[i].value;
				SigRefCSV = SigRefCSV + RefId + "|" + SigName + "~";
				
			}
			if(SigRefCSV != "")
				SigRefCSV = SigRefCSV.substring(0,SigRefCSV.length - 1);
				
			//alert(SigRefCSV);
			//return false ;
			
			document.all("hdnSigCSV").value = SigRefCSV;
			
			
			var retval=true;
			document.all("cmdSave").style.display="None";
			
			
			
			var isValid ;
			var isDateValid ;			
			isValid  = validateEntryForm();
			
			//var sErrors="";
			
			
			
			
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
		if (document.all("txtExpiryDate").value != "dd/mm/yyyy")
		{
		
			if(isDate(document.all("txtExpiryDate").value,"dd/MM/yyyy"))
			{
				var BusinessDate = window.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;
				var ExpiryDate = document.all("txtExpiryDate").value;

				if(isDate(ExpiryDate,"dd/MM/yyyy"))
				{
					var retValCompare = compareDates(ExpiryDate,BusinessDate);
					if(retValCompare)
					{ 
						sDateErrors = "Expiry Date must be greater than Business Date.";
						populateErrorTable(sDateErrors);
					}
				}	
			}
			else{
						sDateErrors = "Invalid Expiry Date.";
						populateErrorTable(sDateErrors);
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

		var rowIndex = 	targetRow.rowIndex ;
		oTable.deleteRow(rowIndex);		
			
		if((oTable.rows.length) == rowIndex )
		document.all("hdnRefNo").value = (document.all("hdnRefNo").value *1 )- 1 ;
		ShowTotalSignatoryCount();
	}
	
	function cmdAddSignatory_onClick(signame,category)
	{
		//alert("inside cmdAddSignatory_onClick");
		/*var oTable;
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
		
		newCell.innerHTML = "<INPUT  MaxLength='9' onkeypress='eventHandler(\"NUMBER\",\"!*@{}.[]:-#$%^\")' class = 'inputText'  id='txtReference' name= 'txtReference' style='WIDTH: 145px; HEIGHT: 20px' type='text' size='18' value = ''>"
								+ "&nbsp; <INPUT class='inputButton' id='cmdSignatoryHelpList' style='WIDTH: 15px; HEIGHT: 18px' onclick='cmdSignatoryHelpList_onClick()' type='button' value='S' name='cmdSignatoryHelpList'>" 	;			
		
							
		newCell =  newRow.insertCell();	
		newCell.innerHTML = "<INPUT  MaxLength='255'onkeypress='eventHandler(\"STRING\",\"!*@{}[]:-#$%^\")' class = 'inputText' id='txtSignatoryName' name = 'txtSignatoryName' style='WIDTH: 148px; HEIGHT: 20px' type='text' size='19' value = '"+ signame +"'>"		
		newCell =  newRow.insertCell();	
			
		newCell.innerHTML = "<INPUT class='inputButton' id='cmdRemoveSignatory' style='WIDTH: 15px; HEIGHT: 18px' onclick='cmdRemoveSignatory_onClick("+id+")' type='button' value='-' name='cmdRemoveSignatory'>" 	;	*/
		
		var oTableSig;
		var newRow;
		var newCell;
		refNo = document.all("hdnRefNo").value;
		refNo = (refNo*1) + 1 ;
		document.all("hdnRefNo").value = refNo ;
		oTableSig = document.all("tblSignatories");				
		newRow = oTableSig.insertRow();
		var id = newRow.uniqueID ;
		newRow.id = id		
		newCell =  newRow.insertCell();							
		newCell.innerHTML = "<INPUT  MaxLength='15' onkeypress='eventHandler(\"NUMBER\",\"!*@{}[]:-#$%^\")' class = 'inputText'  id='txtReference' name= 'txtReference' style='WIDTH: 145px; HEIGHT: 20px' type='text' size='18' value = '" + refNo + "'>"		
		newCell =  newRow.insertCell();	
		newCell.innerHTML = "<INPUT  MaxLength='255'onkeypress='eventHandler(\"STRING\",\"!*@{}[]:-#$%^\")' class = 'inputText' id='txtSignatoryName' name = 'txtSignatoryName' style='WIDTH: 148px; HEIGHT: 20px' type='text' size='19' value = '"+ signame +"'>"		
		newCell =  newRow.insertCell();	
			
		newCell.innerHTML = "<INPUT class='inputButton' id='cmdRemoveSignatory' style='WIDTH: 15px; HEIGHT: 18px' onclick='cmdRemoveSignatory_onClick("+id+")' type='button' value='-' name='cmdRemoveSignatory'>" 	;	
		ShowTotalSignatoryCount();
	}
	function ShowTotalSignatoryCount()
	{
		if(document.all("hdnRefNo").value != 0)
		{
		document.all("txtTotalSignatory").value=document.all("hdnRefNo").value;
		}
		else
		{
		document.all("txtTotalSignatory").value="1";
		}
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
	//frmPOASigAcctOpening.aspx?op_id=CHANGE_NOMINEE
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
	//alert('frmPOASigAcctOpening.aspx?OP_ID=CHANGE_NOMINEE' + szRequest);
	var szURL = "frmPOASigAcctOpening.aspx?OP_ID=CHANGE_NOMINEE" + szRequest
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
		if(sSigType == 'CLIENT')
		{
			//alert(sSigType);
			sImgLink = document.all("imgClientSign").src;			
			//if(sImgLink == "")
			{
				sImgLink="signature.aspx?reqId=GET&ACCT_ID="+document.all("hdnSelectedItem").value+"&SIGTYPE=CLIENT";
			}
			document.all("imgClientSign").src=sImgLink;	
		}
		else if(sSigType == 'POA')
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
	function ValidateMobNo()
	{
		alert();
	}
	
	/// Get POA Signature
	function getPOASignatureMPOA()
	{		
		var ClientId = "";
		var AcctId = document.all("hdnSelectedItem").value;;
		var POAId = "";
		ClientId = document.all("hdnClientId").value;
		
		if(AcctId=='' && ClientId=='')
		{
			alert('Either account id or POA id is missing');
			return ;
		}			
		if(ClientId !=  "" )	
		{					
			document.all("frmPOASignature").src="../NSDL/SignatureMPOA.aspx?reqId=GET&SIGTYPE=POA&TYPE=TIFF&ACCT_ID="+AcctId +"&ClientId=" + ClientId;
			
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
					<TD align="center"><asp:label id="lblTitle" runat="server" CssClass="PageTitle" Width="413px" Font-Size="X-Small"
							Font-Bold="True">POA / Signatory Account Opening</asp:label></TD>
				</TR>
				<TR>
					<td>
						<form id="frmPOASigAcctOpening" method="post" runat="server">
							<INPUT id="hdnStatusCode" style="WIDTH: 1px; HEIGHT: 1px" type="hidden" size="16" value="-1"
								name="hdnStatusCode" runat="server">
							<TABLE id="tabContent" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; BORDER-BOTTOM: 1px solid"
								cellSpacing="0" cellPadding="0" width="95%" border="0">
								<TR>
									<TD style="WIDTH: 152px" width="152"></TD>
									<TD width="40%"></TD>
									<TD width="20%"></TD>
									<TD width="20%"></TD>
								</TR>
								<TR>
									<TD style="WIDTH: 152px; HEIGHT: 22px" align="left" width="152">Authority Type</TD>
									<TD style="HEIGHT: 22px" align="left"><INPUT id="optPOA" onclick="HideShowControls()" tabIndex="1" type="radio" CHECKED value="optPOA"
											name="RadioGroup" runat="server">&nbsp;POA&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<INPUT id="optSignatory" onclick="HideShowControls()" tabIndex="2" type="radio" value="optSignatory"
											name="RadioGroup" runat="server">&nbsp;Signatory
                                        &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<INPUT id="optDDPI" onclick="HideShowControls()" tabIndex="2" type="radio" value="optDDPI"
											name="RadioGroup" runat="server">&nbsp;DDPI&nbsp;&nbsp;&nbsp;
									</TD>
									<TD style="WIDTH: 166px; HEIGHT: 22px" width="166"><INPUT id="hdnClientId" style="WIDTH: 52px; HEIGHT: 19px" type="hidden" size="3" name="hdnClientId"
											runat="server"></TD>
									<TD style="HEIGHT: 22px"></TD>
								</TR>
								<TR id="trBranchCode">
									<TD style="WIDTH: 152px; HEIGHT: 22px" align="left" width="152">Branch</TD>
									<TD style="HEIGHT: 22px" align="left" colSpan="3"><INPUT class="inputText" id="txtBranchCode" style="WIDTH: 72px; HEIGHT: 17px" tabIndex="2"
											type="text" maxLength="6" size="6" name="txtBranchCode" runat="server" height="20px">&nbsp;<INPUT class="InputButton" id="cmdBranchSearch" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchBranch_onclick();"
											tabIndex="2" type="button" value="..." name="cmdBranchSearch" runat="server"><FONT color="red">*</FONT>
										<INPUT class="inputText" id="txtBranchName" style="WIDTH: 240px; HEIGHT: 17px" tabIndex="3"
											readOnly type="text" maxLength="100" size="34" name="txtBranchName" runat="server"
											height="20px">
									</TD>
								</TR>
								<TR id="trName">
									<TD style="WIDTH: 152px; HEIGHT: 21px" align="left" width="152">Name</TD>
									<TD style="HEIGHT: 21px" align="left"><INPUT class="inputText" id="txtPOAName" style="WIDTH: 325px; HEIGHT: 17px" tabIndex="4"
											type="text" maxLength="100" size="66" name="txtPOAName" runat="server" height="20px">&nbsp;<FONT color="red">*</FONT></TD>
									<TD style="WIDTH: 166px; HEIGHT: 21px" width="166"></TD>
									<TD style="HEIGHT: 21px">&nbsp;</TD>
								</TR>
								<TR id="trShortName">
									<TD style="WIDTH: 152px; HEIGHT: 22px" align="left" width="152">Short Name</TD>
									<TD style="HEIGHT: 22px" align="left" colSpan="3"><INPUT class="inputText" id="txtPOAShortName" style="WIDTH: 200px; HEIGHT: 17px" tabIndex="5"
											type="text" maxLength="16" size="28" name="txtPOAShortName" runat="server" height="20px">
										<FONT color="red">*</FONT>
									</TD>
								</TR>
								<TR id="trSignatureType">
									<TD style="WIDTH: 152px; HEIGHT: 22px" align="left" width="152">Signature Type</TD>
									<TD style="HEIGHT: 22px" align="left" colSpan="3"><SELECT id="lstSignatureType" style="WIDTH: 95px" tabIndex="6" onchange="EnableDisableSigType();"
											name="lstSignatureType" runat="server">
											<OPTION value="P" selected>Physical</OPTION>
											<OPTION value="D">Digital</OPTION>
										</SELECT>&nbsp;<FONT color="red">*</FONT></TD>
								</TR>
								<TR id="trCAName">
									<TD style="WIDTH: 152px; HEIGHT: 22px" align="left" width="152">Certifying 
										Authority Name</TD>
									<TD style="HEIGHT: 22px" align="left" colSpan="3"><INPUT class="inputText" id="txtCAName" style="WIDTH: 328px; HEIGHT: 17px" tabIndex="7"
											type="text" maxLength="135" size="49" name="txtCAName" runat="server" height="20px">&nbsp;<FONT color="red">*</FONT></TD>
								</TR>
								<TR id="trCANumber">
									<TD style="WIDTH: 152px; HEIGHT: 22px" align="left" width="152">Certificate Number</TD>
									<TD style="HEIGHT: 22px" align="left" colSpan="3"><INPUT class="inputText" id="txtCertNumber" style="WIDTH: 128px; HEIGHT: 17px" tabIndex="8"
											type="text" maxLength="50" size="16" name="txtCertNumber" runat="server" height="20px">&nbsp;<FONT color="red">*</FONT></TD>
								</TR>
								<TR id="trExpiryDate">
									<TD style="WIDTH: 152px; HEIGHT: 22px" align="left" width="152">Expiry Date</TD>
									<TD style="HEIGHT: 22px" align="left" colSpan="3"><INPUT class="inputText" id="txtExpiryDate" style="WIDTH: 80px; HEIGHT: 20px" tabIndex="9"
											type="text" maxLength="10" size="8" value="dd/mm/yyyy" name="txtExpiryDate" runat="server">&nbsp;<FONT color="red">*</FONT></TD>
								</TR>
								<TR id="trPOASigType">
									<TD style="WIDTH: 152px; HEIGHT: 22px" align="left" width="152">POA/Signatory/DDPI Type</TD>
									<TD style="HEIGHT: 22px" align="left" colSpan="3"><SELECT id="lstType" style="WIDTH: 95px" tabIndex="10" onchange="HideShowControls();" name="lstType"
											runat="server">
											<OPTION value="I" selected>Individual</OPTION>
											<OPTION value="C">Corporate</OPTION>
										</SELECT>&nbsp;<FONT color="red">*</FONT></TD>
								</TR>
								<TR id="trMinNoOfSig">
									<TD style="WIDTH: 152px; HEIGHT: 22px" align="left" width="152">Minimum No Of 
										Signatory</TD>
									<TD style="HEIGHT: 22px" align="left" colSpan="3"><INPUT class="inputText" id="txtMinNoOfSignatory" style="WIDTH: 128px; HEIGHT: 17px" tabIndex="11"
											type="text" maxLength="10" size="16" name="txtMinNoOfSignatory" runat="server" height="20px">&nbsp;<FONT color="red">*</FONT></TD>
								</TR>
								<TR id="trTotSig">
									<TD style="WIDTH: 152px; HEIGHT: 22px" align="left" width="152">Total Signatories</TD>
									<TD style="HEIGHT: 22px" align="left" colSpan="3"><INPUT class="inputText" id="txtTotalSignatory" style="WIDTH: 128px; HEIGHT: 17px" tabIndex="12"
											 type="text" maxLength="10" size="16" name="txtTotalSignatory" runat="server" height="20px">&nbsp;<FONT color="red">*</FONT></TD>
								</TR>
								<TR id="trRemarks">
									<TD style="WIDTH: 152px; HEIGHT: 22px" align="left" width="152">Remarks</TD>
									<TD style="HEIGHT: 22px" align="left" colSpan="3"><INPUT class="inputText" id="txtRemarks" style="WIDTH: 328px; HEIGHT: 17px" tabIndex="13"
											type="text" maxLength="45" size="49" name="txtRemarks" runat="server" height="20px"></TD>
								</TR>
								<TR id="trAddress1">
									<TD style="WIDTH: 152px; HEIGHT: 22px" align="left" width="152">Address 1</TD>
									<TD style="HEIGHT: 22px" align="left" colSpan="3"><INPUT class="inputText" id="txtAddress1" style="WIDTH: 328px; HEIGHT: 17px" tabIndex="14"
											type="text" maxLength="120" size="49" name="txtAddress1" runat="server" height="20px"></TD>
								</TR>
								<TR id="trAddress2">
									<TD style="WIDTH: 152px; HEIGHT: 22px" align="left" width="152">Address 2</TD>
									<TD style="HEIGHT: 22px" align="left" colSpan="3"><INPUT class="inputText" id="txtAddress2" style="WIDTH: 328px; HEIGHT: 17px" tabIndex="15"
											type="text" maxLength="120" size="49" name="txtAddress2" runat="server" height="20px"></TD>
								</TR>
								<TR id="trAddress3">
									<TD style="WIDTH: 152px; HEIGHT: 22px" align="left" width="152">Address 3</TD>
									<TD style="HEIGHT: 22px" align="left" colSpan="3"><INPUT class="inputText" id="txtAddress3" style="WIDTH: 328px; HEIGHT: 17px" tabIndex="16"
											type="text" maxLength="120" size="49" name="txtAddress3" runat="server" height="20px"></TD>
								</TR>
								<TR id="trCity">
									<TD style="WIDTH: 152px; HEIGHT: 22px" align="left" width="152">City</TD>
									<TD style="HEIGHT: 22px" align="left" colSpan="3"><INPUT class="inputText" id="txtCity" style="WIDTH: 176px; HEIGHT: 17px" tabIndex="17"
											type="text" maxLength="50" size="24" name="txtCity" runat="server" height="20px"></TD>
								</TR>
								<TR id="trState">
									<TD style="WIDTH: 152px; HEIGHT: 22px" align="left" width="152">State</TD>
									<TD style="HEIGHT: 22px" align="left" colSpan="3"><INPUT class="inputText" id="txtState" style="WIDTH: 176px; HEIGHT: 17px" tabIndex="18"
											type="text" maxLength="50" size="24" name="txtState" runat="server" height="20px"></TD>
								</TR>
								<TR id="trPin">
									<TD style="WIDTH: 152px; HEIGHT: 22px" align="left" width="152">PIN</TD>
									<TD style="HEIGHT: 22px" align="left" colSpan="3"><INPUT class="inputText" id="txtPIN" style="WIDTH: 176px; HEIGHT: 17px" tabIndex="19" type="text"
											maxLength="6" size="24" name="txtPIN" runat="server" height="20px"></TD>
								</TR>
								<TR id="trEmailId">
									<TD style="WIDTH: 152px; HEIGHT: 22px" align="left" width="152">Email Id</TD>
									<TD style="HEIGHT: 22px" align="left" colSpan="3"><INPUT class="inputText" id="txtEmail" style="WIDTH: 176px; HEIGHT: 17px" tabIndex="20"
											type="text" maxLength="50" size="24" name="txtEmail" runat="server" height="20px"></TD>
								</TR>
								<TR id="trPhone">
									<TD style="WIDTH: 152px; HEIGHT: 22px" align="left" width="152">Phone No</TD>
									<TD style="HEIGHT: 22px" align="left" colSpan="3"><INPUT class="inputText" id="txtPhoneNo" style="WIDTH: 176px; HEIGHT: 17px" tabIndex="21"
											type="text" maxLength="20" size="24" name="txtPhoneNo" runat="server" height="20px"></TD>
								</TR>
								<TR id="trMobileNo">
									<TD style="WIDTH: 152px; HEIGHT: 22px" align="left" width="152">Mobile No</TD>
									<TD style="HEIGHT: 22px" align="left" colSpan="3"><INPUT class="inputText" id="txtMobNo" style="WIDTH: 176px; HEIGHT: 17px" tabIndex="22"
											type="text" maxLength="13" size="24" name="txtMobNo" runat="server" height="20px"></TD>
								</TR>
								<TR id="trFax">
									<TD style="WIDTH: 152px; HEIGHT: 22px" align="left" width="152">Fax</TD>
									<TD style="HEIGHT: 22px" align="left" colSpan="3"><INPUT class="inputText" id="txtFax" style="WIDTH: 176px; HEIGHT: 17px" tabIndex="23" type="text"
											maxLength="20" size="24" name="txtFax" runat="server" height="20px"></TD>
								</TR>
								<TR id="trPAN">
									<TD style="WIDTH: 152px; HEIGHT: 22px" align="left" width="152">PAN</TD>
									<TD style="HEIGHT: 22px" align="left" colSpan="3"><INPUT id="chkPANFlag" onclick="ValidatePANFlag();" tabIndex="24" type="checkbox" name="chkPANFlag"
											runat="server"><INPUT class="inputText" id="txtPAN" style="HEIGHT: 17px" tabIndex="25" type="text" maxLength="13"
											size="25" name="txtPAN" runat="server" height="20px"></TD>
								</TR>
								<TR id="trITCircleWard">
									<TD style="WIDTH: 152px; HEIGHT: 22px" align="left" width="152">IT Circle Ward</TD>
									<TD style="HEIGHT: 22px" align="left" colSpan="3"><INPUT class="inputText" id="txtITCircleWard" style="WIDTH: 176px; HEIGHT: 17px" tabIndex="26"
											type="text" maxLength="20" size="24" name="txtITCircleWard" runat="server" height="20px"></TD>
								</TR>
								<TR id="trModeOfOperation">
									<TD style="WIDTH: 152px; HEIGHT: 22px" align="left" width="152">Mode of Operation</TD>
									<TD style="HEIGHT: 22px" align="left" colSpan="3"><INPUT class="inputText" id="txtModeOfOperation" style="WIDTH: 328px; HEIGHT: 17px" tabIndex="27"
											type="text" maxLength="50" size="49" name="txtModeOfOperation" runat="server" height="20px"></TD>
								</TR>
								<TR id="trAdditionalRemarks">
									<TD style="WIDTH: 152px; HEIGHT: 12px" align="left" width="152">Additional Remarks</TD>
									<TD style="HEIGHT: 12px"><INPUT class="inputText" id="txtAdditionalRemark" style="WIDTH: 328px; HEIGHT: 17px" tabIndex="28"
											type="text" maxLength="50" size="49" name="txtAdditionalRemark" runat="server" height="20px"></TD>
									<TD style="WIDTH: 166px; HEIGHT: 12px" align="left" width="200"></TD>
									<TD style="HEIGHT: 12px" align="left"></TD>
								</TR>

                                <TR id="trNatureof">
									<TD style="WIDTH: 152px; HEIGHT: 12px" align="left" width="152">Nature of POA/DDPI</TD>
									<TD style="HEIGHT: 12px"><SELECT id="lstNatureof" style="WIDTH: 220px" name="lstNatureof"  onchange="setval()" runat="server"></SELECT></TD>
									<TD style="WIDTH: 166px; HEIGHT: 12px" align="left" width="200"></TD>
									<TD style="HEIGHT: 12px" align="left"></TD>
								</TR>
								<TR>
									<TD style="WIDTH: 152px; HEIGHT: 21px" align="right" width="152"></TD>
									<TD style="HEIGHT: 21px"><INPUT id="hdnSessionUser" type="hidden" size="1" name="Hidden1" runat="server"><INPUT id="hdnSelectedItem" style="WIDTH: 29px; HEIGHT: 19px" type="hidden" size="1" name="hdnSelectedItem"
											runat="server"><INPUT id="hdnBoStatus" style="WIDTH: 24px; HEIGHT: 19px" type="hidden" size="1" name="hdnBoStatus"
											runat="server"><INPUT id="hdnCommand" type="hidden" size="5" name="hdnCommand" runat="server"><INPUT id="hdnSigCSV" type="hidden" size="1" name="hdnSigCSV" runat="server">
                                        <INPUT id="hdnnature" type="hidden" size="1" name="hdnnature" runat="server">
                                        <INPUT id="hdnsave" type="hidden" size="1" name="hdnsave" runat="server">
									</TD>
									<TD style="WIDTH: 166px; HEIGHT: 21px" align="left" width="166"></TD>
									<TD style="HEIGHT: 21px" align="left"></TD>
								</TR>
								<TR>
									<TD style="WIDTH: 152px; HEIGHT: 12px" align="right" width="152"></TD>
									<TD style="HEIGHT: 12px"></TD>
									<TD style="WIDTH: 166px; HEIGHT: 12px" align="left" width="166">&nbsp;</TD>
									<TD style="HEIGHT: 12px" align="left"></TD>
								</TR>
							</TABLE>
							<TABLE id="tabContent" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; BORDER-BOTTOM: 1px solid"
								cellSpacing="0" cellPadding="0" width="95%" border="2">
								<TR id="trAuthFlag">
									<TD vAlign="top" colSpan="3"></TD>
								</TR>
								<TR>
									<TD vAlign="top" colSpan="3">
										<TABLE id="tblSignatories" style="WIDTH: 456px; HEIGHT: 17px" cellSpacing="1" cellPadding="1"
											width="456" bgColor="whitesmoke" border="0" runat="server">
											<TR>
												<TH id="thReference">
													Reference</TH>
												<TH>
													Signatory Name</TH></TR>
										</TABLE>
									</TD>
								</TR>
								<TR>
									<TD vAlign="top">&nbsp; <INPUT class="inputButton" id="cmdAddSignatory" onclick="cmdAddSignatory_onClick('','')"
											tabIndex="29" type="button" value="+" name="cmdAddSignatory" runat="server">&nbsp;<INPUT id="hdnRefNo" type="hidden" name="hdnRefNo" runat="server">
									</TD>
									<TD>&nbsp;</TD>
									<TD></TD>
								</TR>
								<TR>
									<TD style="WIDTH: 252px" width="252"><STRONG>Client Signature</STRONG></TD>
									<TD><STRONG></STRONG></TD>
									<TD></TD>
								</TR>
								<TR> <!--
										<TD style="WIDTH: 252px; HEIGHT: 128px" vAlign="top" width="252"><TEXTAREA class="inputTextarea" id="Textarea1" name="Textarea1" rows="7" cols="27"></TEXTAREA>&nbsp;
											<INPUT class="inputButton" id="cmdScan1" style="WIDTH: 50px; HEIGHT: 20px" type="button" value="Scan" name="Button3" height="20" width="50"></TD>
										<TD style="HEIGHT: 128px" vAlign="top"><TEXTAREA class="inputTextArea" id="Textarea2" name="Textarea1" rows="7" cols="27"></TEXTAREA>
											<INPUT class="inputButton" id="cmsScan2" style="WIDTH: 50px; HEIGHT: 20px" type="button" value="Scan" name="Button3"></TD>
						-->
									<TD style="DISPALY: NONE" vAlign="top">&nbsp; <IMG id="imgClientSign" height="250" alt="Scan Signature" width="250" border="1" runat="server">
									</TD>
									<TD vAlign="top">
										<!--<IMG id="imgPoaSign" height="200" alt="Scan Signature " width="200" border="1" runat="server">&nbsp;--></TD>
									<TD style="HEIGHT: 128px" vAlign="top"></TD>
								</TR>
								<TR>
									<TD style="WIDTH: 252px" width="252"><INPUT class="inputbutton" id="btnScanClientImage" onclick="Signature_onclick('CLIENT');"
											tabIndex="30" type="button" value="Scan" name="btnScanClientImage"> <INPUT class="inputbutton" id="btnAttachClientImage" onclick="SignatureFile_onclick('CLIENT');"
											tabIndex="31" type="button" value="Attach" name="btnAttachClientImage">
									</TD>
									<TD vAlign="top"></TD>
								</TR>
								<TR>
									<TD style="WIDTH: 252px" vAlign="top" width="252"></TD>
									<TD vAlign="top"></TD>
									<TD vAlign="top"></TD>
								</TR>
							</TABLE>
							<TABLE class="clsTabSelected" id="Table1" style="DISPLAY: block" cellSpacing="0" cellPadding="0"
								width="97%" bgColor="#66ffcc" border="0">
								<TR>
									<TD align="left" colSpan="4"><asp:label id="lblStatus" runat="server" Width="112px" Font-Size="XX-Small" Font-Bold="True"
											ForeColor="Black" EnableViewState="False"></asp:label><asp:label id="lblMsgForm" runat="server" Width="160px" Font-Size="XX-Small" Font-Bold="True"
											ForeColor="Black" EnableViewState="False"></asp:label><asp:label id="lblClient" runat="server" Width="104px" Font-Size="XX-Small" Font-Bold="True"
											ForeColor="Black" EnableViewState="False"></asp:label><INPUT id="chkRegisterOnly" tabIndex="32" type="checkbox" name="chkRegisterOnly" runat="server">
										<asp:label id="lblRegisterOnly" runat="server" Width="88px" Font-Size="XX-Small" Font-Bold="True"
											ForeColor="Black" EnableViewState="False"> Register Only</asp:label><asp:button id="cmdUserAccount" accessKey="B" tabIndex="33" runat="server" CssClass="inputButton"
											Width="40px" Text=" Back" Height="20px"></asp:button><asp:button id="cmdRelase" accessKey="B" tabIndex="34" runat="server" CssClass="inputButton"
											Width="56px" Text="Release" Height="20px"></asp:button>&nbsp;<INPUT class="inputText" id="txtSrchClientID" style="WIDTH: 64px; HEIGHT: 20px" tabIndex="6"
											type="text" maxLength="8" size="5" name="txtSrchClientID" runat="server">&nbsp;<INPUT class="InputButton" id="cmdGo" style="WIDTH: 20px; HEIGHT: 20px" onclick="return cmdValidateSrchClient();"
											tabIndex="35" type="submit" value="Go" name="cmdGo" runat="server"><INPUT class="inputButton" id="cmdSave" style="WIDTH: 80px; HEIGHT: 20px" accessKey="S"
											onclick="return cmdSave_onClick()" tabIndex="36" type="submit" value="Save" name="cmdSave" runat="server" DESIGNTIMEDRAGDROP="1249">&nbsp;<asp:button id="cmdAddNew" accessKey="N" tabIndex="37" runat="server" CssClass="inputButton"
											Width="80px" Text="New " Height="20px"></asp:button><INPUT class="inputbutton" id="cmdClr" style="WIDTH: 80px; HEIGHT: 20px" accessKey="c"
											onclick="clearDefaultValues(document.all);" tabIndex="38" type="button" value="Clear" name="cmdClr" runat="server">&nbsp;
										<INPUT class="inputbutton" id="cmdSaveDefaultValues" style="WIDTH: 80px; HEIGHT: 20px"
											accessKey="s" onclick="getDefaultValues(document.all);" tabIndex="39" type="button"
											value="Set" name="cmdSaveDefaultValues" runat="server">&nbsp; <INPUT id="hdnPreviousTimeStamp" style="WIDTH: 8px; HEIGHT: 22px" type="hidden" size="1"
											name="hdnPreviousTimeStamp" runat="server"> <INPUT id="hdnDefaultValuesXml" style="WIDTH: 8px; HEIGHT: 22px" type="hidden" size="1"
											name="hdnDefaultValues" runat="server"><INPUT id="hdnBenfStatusCode" style="WIDTH: 8px; HEIGHT: 22px" type="hidden" size="1" name="hdnBenfStatusCode"
											runat="server">&nbsp; <INPUT id="hdnBankAcctNoChkMsg" style="WIDTH: 8px; HEIGHT: 22px" type="hidden" size="1"
											name="hdnBankAcctNoChkMsg" runat="server"> <INPUT id="hdnClientMode" style="WIDTH: 8px; HEIGHT: 22px" type="hidden" size="1" name="hdnClientMode"
											runat="server">
									</TD>
								</TR>
								<TR>
									<TD><INPUT id="chkWarnings" tabIndex="40" type="checkbox" name="chkWarnings" runat="server">
										<asp:label id="lblWarnigs" runat="server" Width="160px" Font-Size="XX-Small" Font-Bold="True"
											ForeColor="Black" EnableViewState="False">Suppress/Ignore Warnings</asp:label><INPUT id="hdnReleaseString" style="WIDTH: 8px; HEIGHT: 22px" type="hidden" size="1" name="hdnReleaseString"
											runat="server"> <INPUT id="hdnDPMVersion" style="WIDTH: 8px; HEIGHT: 22px" type="hidden" size="1" name="hdnDPMVersion"
											runat="server">
									</TD>
								</TR>
							</TABLE>
							<SCRIPT language="javascript"></SCRIPT>
					</td>
				</TR>
			</TABLE>
		</DIV>
		</TD></TR></TABLE></FORM>
		<DIV id="errorDialog" style="BORDER-RIGHT: #ffffcc 1px solid; BORDER-TOP: #ffffcc 1px solid; Z-INDEX: 100; FILTER: CheckerBoard; LEFT: 28px; VISIBILITY: hidden; BORDER-LEFT: #ffffcc 1px solid; WIDTH: 300px; BORDER-BOTTOM: #ffffcc 1px solid; POSITION: absolute; TOP: 5px; BACKGROUND-COLOR: #ffffcc"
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
