var BENE_TYPE_NRI = 4;
var BENE_TYPE_FN = 7;

// Function adds a bunch of event handlers to every element in a form.
// It doesn't bother checking to see if the element supports the event handler,
// it just adds them all.  Note that the event handlers 
///Handler classifies each document 
///element in  STRING , NUMERIC  & DATE FIELD

function eventHandler(type, maskChars)
{
	ErrorHandlerPageName = "CDSL/Scripts/CLI_CMAcct.js";
	ErrorHandlerFunctionName = "eventHandler";

	if(maskChars == "undefined")
		maskChars = "";
		
	switch(type)   
	{  
		case "DATE": 
			if ((event.keyCode >= 48 &&  event.keyCode <= 57)
				|| event.keyCode==47 || event.keyCode == 45)	
			{
				
			}
			else 
			{		
				event.keyCode = 0;  			
			}
		break;
		case "EMAIL":
			// to upper 
			//alert("["+event.srcElement.id+"]");					
			if (maskChars.length > 0) 
			mask(maskChars)	;
		break;			
		case "NUMBER":
			if ((event.keyCode >= 48 && event.keyCode <= 57) || event.keyCode == 46 )
			{// valid input char			
			
			} 
			else
			{// invalid character
				event.keyCode = 0; 
			}
			if (maskChars.length > 0) 
			mask(maskChars)	;
		break;
		case "SLIP" :
				if ((event.keyCode >= 48 && event.keyCode <= 57)
					||(event.keyCode >= 97 && event.keyCode <= 123)
					||(event.keyCode >= 65 && event.keyCode <= 122)
					)
				{
					if (event.keyCode >= 97 && event.keyCode <= 123)
					{
						event.keyCode = event.keyCode - 97  + 65;
					}	
				}
				else
				{
					event.keyCode = 0;  //Invalid Character.
				}
		break;
		case "STRING":
			// to upper 
			//alert("["+event.srcElement.id+"]");		
			if(event.keyCode >= 97 && event.keyCode <= 123)
			{	
				event.keyCode = event.keyCode - 97  + 65;
			}
			if (maskChars.length > 0) 
			mask(maskChars)	;
		break;	
		case "PHONE":
		//SAME AS STRING INCLUDING SPACE , COMMA AND '-'
		//32,44,45 ,[]()
			if(event.keyCode >= 97 && event.keyCode <= 123)
			{	
				event.keyCode = event.keyCode - 97  + 65;
			}
			if (maskChars.length > 0) 
			mask(maskChars)	;			
		break;			
				case "PAN":
			var ele = event.srcElement;
			if (event.keyCode >= 97 && event.keyCode <= 123)
			{
				event.keyCode = event.keyCode - 97  + 65;				
			}	
			
			if(event.keyCode < 48 || event.keyCode > 57)	
			{
				if(event.keyCode < 65 || event.keyCode >90)	
				{
					 event.keyCode = 0;
				}
			}
			
			if ((event.keyCode >= 48 && event.keyCode <= 57 && ele.value.length > 4 && ele.value.length <= 8)
				||(event.keyCode >= 65 && event.keyCode <= 92 && ele.value.length ==9 )
				||(event.keyCode >= 65 && event.keyCode <= 92 && ele.value.length >= 0 && ele.value.length <= 4)
				)
			{
				if (event.keyCode >= 97 && event.keyCode <= 123)
				{
					event.keyCode = event.keyCode - 97  + 65;				
				}	
			}
			else
			{
				event.keyCode = 0;  //Invalid Character.
			}
			if (maskChars.length > 0) 
			mask(maskChars)	;
		break;
	    //Added by Kajal on 27/06/2017 for GSTIN Number Masking
	    case "GSTIN":
	        var ele = event.srcElement;
	        if (event.keyCode >= 97 && event.keyCode <= 123) {
	            event.keyCode = event.keyCode - 97 + 65;
	        }

	        if (event.keyCode < 48 || event.keyCode > 57) {
	            if (event.keyCode < 65 || event.keyCode > 90) {
	                event.keyCode = 0;
	            }
	        }

	        if ((event.keyCode >= 48 && event.keyCode <= 57 && ele.value.length >= 0 && ele.value.length <= 1)
                || (event.keyCode >= 65 && event.keyCode <= 92 && ele.value.length >= 2 && ele.value.length <= 6)
               || (event.keyCode >= 48 && event.keyCode <= 57 && ele.value.length >= 7 && ele.value.length <= 10)
               || (event.keyCode >= 65 && event.keyCode <= 92 && ele.value.length == 11)
               || (event.keyCode >= 48 && event.keyCode <= 92 && ele.value.length == 12)
                || (event.keyCode >= 48 && event.keyCode <= 92 && ele.value.length == 13)
               || (event.keyCode >= 48 && event.keyCode <= 92 && ele.value.length == 14)
          ) {
	            if (event.keyCode >= 97 && event.keyCode <= 123) {
	                event.keyCode = event.keyCode - 97 + 65;
	            }
	        }

	        else {
	            event.keyCode = 0;  //Invalid Character.
	        }
	        if (maskChars.length > 0)
	            mask(maskChars);
	        break;
	}
	
	return;
}
function mask(maskArray)
{
	ErrorHandlerPageName = "CDSL/Scripts/CLI_CMAcct.js";
	ErrorHandlerFunctionName = "mask";

	var i;
	for(i=0;i<maskArray.length;++i)
	{
		if(maskArray.charCodeAt(i) == event.keyCode)
		{			
			event.keyCode = 0;
		}
	}

}
function ValidateEmailId(Ctrl,sEmailId)
{
	ErrorHandlerPageName = "CDSL/Scripts/CLI_CMAcct.js";
	ErrorHandlerFunctionName = "ValidateEmailId";

	if(sEmailId.length ==0)
		return;
	
	if(	(sEmailId.indexOf("@") == 0)||
		(sEmailId.indexOf("@") < 0)||
		(sEmailId.indexOf(".") < 0)||
		(sEmailId.indexOf("@@") >= 0)||
		(sEmailId.indexOf("@.") >= 0)||
		(sEmailId.indexOf(".@") >= 0)||
		(sEmailId.indexOf("..") >= 0)||
		(sEmailId.indexOf("_@") >= 0)||
		(sEmailId.indexOf("@_") >= 0)||
		(sEmailId.indexOf("_.") >= 0)||
		(sEmailId.indexOf("._") >= 0)||
		(sEmailId.indexOf("__") >= 0)||
		(sEmailId.indexOf("#") > 0) || (sEmailId.indexOf("~") > 0)|| (sEmailId.indexOf("`") > 0) ||
		(sEmailId.indexOf("!") > 0) || (sEmailId.indexOf("$") > 0)|| (sEmailId.indexOf("%") > 0) ||
		(sEmailId.indexOf("^") > 0) || (sEmailId.indexOf("&") > 0)|| (sEmailId.indexOf("*") > 0) ||
		(sEmailId.indexOf("(") > 0) || (sEmailId.indexOf(")") > 0)|| (sEmailId.indexOf("[") > 0) ||
		(sEmailId.indexOf("{") > 0) || (sEmailId.indexOf("}") > 0)|| (sEmailId.indexOf("]") > 0) ||
		(sEmailId.indexOf(",") > 0) || (sEmailId.indexOf(";") > 0)|| (sEmailId.indexOf(":") > 0) ||
		(sEmailId.indexOf("'") > 0) || (sEmailId.indexOf("?") > 0)|| (sEmailId.indexOf("/") > 0) ||
		(sEmailId.indexOf("+") > 0) || (sEmailId.indexOf("=") > 0)|| (sEmailId.indexOf("|") > 0) ||
		(sEmailId.indexOf("\\") > 0) || (sEmailId.indexOf("<") > 0)|| (sEmailId.indexOf(">") > 0) 
		)
	{
		alert("Invalid Email Id");
		Ctrl.focus();
		return;
	}
	
	var FirstOccur = sEmailId.indexOf("@");
	var LastOccur = sEmailId.lastIndexOf("@");

	if(FirstOccur != LastOccur)
		{
		alert("Invalide Email Id");
		Ctrl.focus();
		return;
	}
	
	var LastDOTOccur = sEmailId.lastIndexOf(".");
	var LastATOccur = sEmailId.lastIndexOf("@");
	
	if (((LastDOTOccur + 1)== sEmailId.length) ||
		((LastATOccur + 1) == sEmailId.length))
	{
		alert("Invalid Email Id");
		Ctrl.focus();
	}
	if(sEmailId.indexOf(".") == 0)
	{
		alert("Invalid Email Id, Email id should not start with dot.");			
		Ctrl.focus();
	}
	else if(sEmailId.indexOf(" ", 0) > 0)
	{
		alert("Invalid Email Id, Space(s) are not allowed");			
		Ctrl.focus();
	}
	return;
}
function addhandlers(f)
{  
	ErrorHandlerPageName = "CDSL/Scripts/CLI_CMAcct.js";
	ErrorHandlerFunctionName = "addhandlers";

    for(var i = 0; i < f.length; i++)
    {
         var e = f[i];    
         
         // check for input control 
         if(e.tagName.toUpperCase() != "INPUT")
         {
			continue;
         }   
        // Dates        
        if (e.name == "txtHolderDOB" || 
			e.name == "txtNomineeDOB"  ||
			e.name == "txtRBIApprovalDate" ||
			e.name == "txtPOASetUpdate" ||
			e.name == "txtPOAFromDate"||
			e.name == "txtPOAToDate"||
			e.name == "txtHldrDOB"||					
			e.name == "txtAcctOpeningDate" ||
			e.name == "txtReceiptDate"
			
			)			{        
				//e.onkeypress = new Function ("eventHandler('DATE','')") ;		
				e.onkeydown = new Function("date_onkeydown();");		
				
				continue;
				
			}        
        // numbers         
        else if (e.name == "txtCash"    ||
				 e.name == "txtChequeAmt"||
				 e.name == "txtDepositAmt"||
				 e.name == "txtFees" || 
				 e.name == "txtGroup" ||				 
				 e.name == "txtPOAUsrTxt3"  ||
				 e.name == "txtSecurityAccessCode" ||
				 e.name == "hdnBranch" ||
				 e.name == "txtAadharIdFirstHolder"
				 )
        {        
			e.onkeypress = new Function ("eventHandler('NUMBER','')") ;	
			continue;
        }   
        
                // numbers         
        else if (e.name == "txtSecHldrPAN"    ||
				 e.name == "txtTrdHldrPAN"||
				 e.name == "txtHldrPAN" ||
				 e.name == "txtPOAPANGIR" 
				 )
        {        
			e.onkeypress = new Function ("eventHandler('PAN','')") ;	
			continue;
        }

        else if (e.name == "txtGSTINNo") {
            e.onkeypress = new Function("eventHandler('GSTIN','')");
            continue;
        }
           else if( e.name == "txtFPhone" ||
				 e.name == "txtCPIN" ||
				 e.name == "txtNGPIN"||
				 e.name == "txtNRIFPIN"||
				 e.name == "txtNRILPin"||
				 e.name == "txtHldrCCID"||
				 e.name == "txtPOAPIN"||
				 e.name == "txtPOAPIN"||
				 e.name == "hdnGroup" ||
				 e.name == "txtRegPIN"||
				 e.name == "txtHldrPIN")               
				 
        {
			var genericMask  = "\.";            
        	e.onkeypress = new Function ("eventHandler('NUMBER','"+genericMask +"');") ;        	
			continue;
        }                       
        
        else if( e.name == "txtFPhone" ||
				e.name == "txtHldrPriPhone" ||
				e.name == "txtHldrSecPhone" ||
				e.name == "txtNGPhone" ||
				e.name == "txtNRIFPhone" ||
				e.name == "txtNRILAltPhone"||
				e.name == "txtNRILPhone"||
				e.name == "txtPOAAltPh"||
				e.name == "txtPOAPriPh"|| 
				e.name == "txtHldrPriPhone"||
				e.name == "txtHldrSecPhone"||
				e.name == "txtHldrFAX"||
				e.name == "txtNGFax" ||
				e.name == "txtNGPhone"||
				e.name == "txtGrdAltPhn"|| 
				e.name == "txtNRILPhone"||
				e.name == "txtNRILAltPhone"||
				e.name == "txtNRILFax"||
				e.name == "txtNRIFPhone"||
				e.name == "txtNRIFAltPhone"||
				e.name == "txtNRIFFax"||
				e.name == "txtCPhone"||
				e.name == "txtCFAX"||
				e.name == "txtPOAPriPh"||
				e.name == "txtPOAAltPh"||
				e.name == "txtPOAFAX"
				 )
        {			     
			var genericMask  = "!#$%\"^&*\\';:{}<>()_~[]\\\\?+=|\"@"; 
        	e.onkeypress = new Function ("eventHandler('PHONE','"+genericMask +"');") ;        	
			continue;
        }       
        
        else if(e.name == "txtPOAEmail"  ||								
				e.name == "txtHldrEmail"||
				e.name == "txtCE_mail"||				
				e.name == "txtCeMail" ||
				e.name == "txtCustodianEmailId")
        {
			/*
			var genericMask  = "!#$%^&*\\'{}<>?+=|/\"";            
			e.onkeypress = new Function ("eventHandler('EMAIL','"+genericMask +"');") ;
			continue;
			*/
			var genericMask  = " !#$%^&*\\'{}<>[]\\\\`~,;:()?+=|/\"";            
			e.onkeypress = new Function ("eventHandler('EMAIL','"+genericMask +"');") ;

			if(e.name == "txtPOAEmail")
				e.onblur = new Function ("ValidateEmailId(document.all('txtPOAEmail'),document.all('txtPOAEmail').value)");
			if(e.name == "txtHldrEmail")
				e.onblur = new Function ("ValidateEmailId(document.all('txtHldrEmail'),document.all('txtHldrEmail').value)");
			if(e.name == "txtCE_mail")
				e.onblur = new Function ("ValidateEmailId(document.all('txtCE_mail'),document.all('txtCE_mail').value)");
			if(e.name == "txtCeMail")
				e.onblur = new Function ("ValidateEmailId(document.all('txtCeMail'),document.all('txtCeMail').value)");
			if(e.name == "txtCustodianEmailId")
				e.onblur = new Function ("ValidateEmailId(document.all('txtCustodianEmailId'),document.all('txtCustodianEmailId').value)");
						
			continue;
        }       
        else if(e.name == "txtHldrCity"  ||
			e.name == "txtNGCity"||				
				e.name == "txtNRIFCity"  ||
				
				e.name == "txtPOACountry"  ||
				e.name == "txtNGCountry"  ||
				e.name == "txtHldrCountry"  ||
				e.name == "txtCountry"  ||
				e.name == "txtNRILCountry"  ||
				e.name == "txtNRIFCountry"  ||
				
				e.name == "txtPOAState"  ||
				e.name == "txtNGState"  ||			
				e.name == "txtState"  ||
				e.name == "txtNRILState"  ||
				e.name == "txtNRIFState"  ||
				e.name == "txtPOACity"||
				
				//Added on 14-11
				e.name == "txtHldrTitle"||
				e.name == "txtHldrSuffx"||
				
												
				e.name == "txtNRILCity")
        {
			var genericMask  = "!#$%^&*\\'()~_-{}<>1234567890?+=|/";            
			e.onkeypress = new Function ("eventHandler('STRING','"+genericMask +"');") ;
			continue;
        }    
        else if (e.name == "txtBillScheme")
		 {        
				e.onkeypress = new Function ("eventHandler('SLIP')") ;	
		 } 
        else if (e.name == "txtDivBankAccntNo"  ||
				 e.name == "txtChrBankCode"
				)
        {
			
			var genericMask  = "~!@#$%^&*_\\'{}<>`?+=-|/,.()";         
			e.onkeypress = new Function ("eventHandler('STRING','"+genericMask +"');") ;
			continue;
        }   
        else if ((e.name == "txtChrBankAccntNo") )
        {
				var genericMask  ="`!#$%&;:~*^()+_-[]/\{}\\<>,.=?@";
				e.onkeypress = new Function ("eventHandler('STRING','"+(genericMask + '"') +"');") ;							
				continue;			
        }     
        else
        {
			var genericMask  = "!@#\"$%^&*_\\'{}~_-<>?+=|";            
			e.onkeypress = new Function ("eventHandler('STRING','"+genericMask +"');") ;
			continue;
        } 
      }               
		 return true ;
      
}

function isNewValidation(strValidationMsg)
		{
			ErrorHandlerPageName = "CDSL/Scripts/CLI_CMAcct.js";
			ErrorHandlerFunctionName = "isNewValidation";
		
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
			 ///alert();
					return false; 			 
				}
			}
			return true;				
		}
		
//------------------------------------------------

function isNewValidation(strValidationMsg)
		{
			ErrorHandlerPageName = "CDSL/Scripts/CLI_CMAcct.js";
			ErrorHandlerFunctionName = "isNewValidation";
		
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
//------------------------------------------------	
function ValidateName(sName)
{
	ErrorHandlerPageName = "CDSL/Scripts/CLI_CMAcct.js";
	ErrorHandlerFunctionName = "ValidateName";

	var str = 1;
	try
	{
		str = 1* sName ;
		//alert(str);
		if(isPositiveInteger(str) == true)
		{
			
			//alert("Invalid Name");
			return false;
		}
		else
		{
			return true;
		}
	}
	catch(e)
	{
		alert("Exception in ValidateName()");
		return false;
	}
	
}
// Activate our form by adding all possible event handlers!
function validate()
{
	ErrorHandlerPageName = "CDSL/Scripts/CLI_CMAcct.js";
	ErrorHandlerFunctionName = "validate";

	var sErrMsg="";	
	clearErrorTable();	
	
	document.all("cmdSaveCopy").style.display="none";   

    if (document.all("lstBoCategory").value == "") {
        sErrMsg = "General : Please select valid BO category.";
        populateErrorTable(sErrMsg);
    }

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
		var retVal;
		retVal = confirm("Documents not submitted, continue saving ");		        
		if (!retVal){
		document.all("cmdSaveCopy").style.display="inline";   
			return false;
		}
	}	
	//ADDED BY KIRAN
    if (document.getElementById("lstHldrPriPhoneInd").value === "M" && document.getElementById("txtHldrPriPhone").value !== "") {
        if (document.getElementById("txtHldrPriPhone").value === document.getElementById("txtHldrSecPhone").value) {
            var Confirm = confirm("General : Primary Mobile no and Second holder Mobile no must not be same\n\n\n Do you want to continue ?")
            if (Confirm == false) {
                return false;
            }
        }
    }
  
    if (document.getElementById("lstHldrPriPhoneInd").value != "") {
       
        var priPhone = document.getElementById("lstHldrPriPhoneInd").value.trim();
        var priPhoneValue = document.getElementById("txtHldrPriPhone").value.trim();
        if (priPhone == "M" /*&& document.getElementById("txtHldrCountry").value.trim().toUpperCase() == "INDIA"*/) {
            if (priPhoneValue.length == 10) {
                var sMobNumbers = getKeyValueSetting('MOBILE_NO_START_DIGIT', 'CDSL');
                var arr = new Array();
                var iCnt = 0;

                if (sMobNumbers != "") {
                    arr = sMobNumbers.split(",");
                    var j = 0;
                    for (j = 0; j < arr.length; j++) {
                        if (arr[j] == priPhoneValue.substring(0, 1)) {
                            iCnt = 1;
                        }
                    }
                    if (iCnt == 0) {
                        sErrMsg = "General : Invalid Primary Phone number";
                        populateErrorTable(sErrMsg);
                    }
                }
            }
            else {
                sErrMsg = "General : Invalid Primary Phone number";
                populateErrorTable(sErrMsg);
            }
        }
    }


    //END
	
	if(document.getElementsByName("lstHolderNo").length != 0 )	
	{
		if(document.all("chkSMSFlag").checked == false)
		{			
			sErrMsg = "General: SMS alert is mandatory for client having POA,\nSelect SMS Flag Checkbox";			 
 			populateErrorTable(sErrMsg); 			
		}		
	}
	if(document.all("chkSMSFlag").checked)
	{
		var priPhone = document.getElementById("lstHldrPriPhoneInd").value.trim();
		var altPhone = document.getElementById("lstHldrSecPhoneInd").value.trim();
		var priPhoneValue = document.getElementById("txtHldrPriPhone").value.trim();
		var altPhoneValue = document.getElementById("txtHldrSecPhone").value.trim();
		
		if(priPhone !="M" && altPhone !="M")
		{
			populateErrorTable("General : To Select SMS Flag, Select one of the primary or alternate Phone as Mobile.");
			document.all("chkSMSFlag").checked = false;
		}
		else if(priPhone =="M" || altPhone =="M")
		{
			if(priPhone == "M")
			{
				if(priPhoneValue.length != 10)
				{
					populateErrorTable("General : To Select SMS Flag, Mobile No in Pri Ph Ind&No must be 10 digits long");
					document.all("chkSMSFlag").checked = false;
				}
			}
			else if(altPhone == "M")
			{
				if(altPhoneValue.length != 10)
				{
					populateErrorTable("General : To Select SMS Flag, Mobile in Alt Ph Ind&No No must be 10 digits long");
					document.all("chkSMSFlag").checked = false;
				}
			}
		}
	}
	 if(document.getElementById("lstHldrPriPhoneInd").value != "")
	{
		var priPhone = document.getElementById("lstHldrPriPhoneInd").value.trim();
		var priPhoneValue = document.getElementById("txtHldrPriPhone").value.trim();
		if(priPhone == "M")
		{
		
			if(priPhoneValue.length == 10)
			{
				var sMobNumbers=getKeyValueSetting('MOBILE_NO_START_DIGIT','CDSL') ;
					var arr = new Array();
					var iCnt=0;
					//alert(3)
					if(sMobNumbers != "")
					{
						arr = sMobNumbers.split(",");
						var j=0;
						for(j=0;j < arr.length; j++)
						{
							if(arr[j] == priPhoneValue.substring(0,1))
							{
								iCnt=1;
							}
						}
						if(iCnt == 0)
						{
							sErrMsg =  "General : Invalid Primary Phone number";
	 						populateErrorTable(sErrMsg);
						}
					}
			}
			else
				{
					sErrMsg =  "General : Invalid Primary Phone number";
	 				populateErrorTable(sErrMsg);
				}
		}
	}
	
	if(document.getElementById("lstHldrSecPhoneInd").value != "")
	{
		var altPhone = document.getElementById("lstHldrSecPhoneInd").value.trim();
		var altPhoneValue = document.getElementById("txtHldrSecPhone").value.trim();
		
		if(altPhone == "M")
		{
			if(altPhoneValue.length == 10)
			{
				var sMobNumbers=getKeyValueSetting('MOBILE_NO_START_DIGIT','CDSL') ;
					var arr = new Array();
					var iCnt=0;
					
					if(sMobNumbers != "")
					{
						arr = sMobNumbers.split(",");
						var j=0;
						for(j=0;j < arr.length; j++)
						{
							if(arr[j] == altPhoneValue.substring(0,1))
							{
								iCnt=1;
							}
						}
						if(iCnt == 0)
						{
							sErrMsg =  "General : Invalid Alternate Phone number";
	 						populateErrorTable(sErrMsg);
						}
					}
				}
				else
				{
					sErrMsg =  "General : Invalid Alternate Phone number";
	 				populateErrorTable(sErrMsg);
				}
			}
		}
		
		/*if(document.all("txtHldrPIN").value.trim() != "" && document.getElementById("txtHldrPIN").value.length <6)
		{  
			sErrMsg = "General: Correspondence Address PIN field must be 6 digit.";
			populateErrorTable(sErrMsg);	   
		}*/
		
	var fees;
	
	fees=document.all("txtFees").value;
	var Deposit;
	Deposit=document.all("txtDepositAmt").value;
	var cashAmount;
	cashAmount=document.all("txtCash").value;
	var chequeAmount;	
	chequeAmount=document.all("txtChequeAmt").value;	
	// min required fiels 	
	if(document.all("hdnClientMode").value != "MODIFY_EXST")
	{	
		if (document.all("txtHldrName").value.toString() == "" )
		{
 				sErrMsg =  "General : Name required";
 				populateErrorTable(sErrMsg);	 			
	 				  		
		}
	}
	if(document.all("txtHldrLastName").disabled == false || document.all("txtHldrLastName").readonly == false)
	{
		if (document.all("txtHldrLastName").value.toString() == "")
		{
 			sErrMsg =  "General : Last Name required";
 			populateErrorTable(sErrMsg);	 			
 		}
    }

   
	/*
	Commented on 15-11
	reason: since its not compulsory
	var Title = "";
	Title = document.all("txtHldrTitle").value;
	Title = Title.trim();
	if (Title.length < 1 )
	{
		sErrMsg =  "General : Title Required for Name.";
 			populateErrorTable(sErrMsg);	 	
	}*/
	
		 	
	/*
	if (document.all("txtHldrLastName").value.toString() == "")  
	{
			sErrMsg =  "General : Last Name  required";
 			populateErrorTable(sErrMsg);	
 				  			
	}	
	*/
	if(document.all("txtReceiptDate").value.trim()== "dd/mm/yyyy" )
	{	 
		sErrMsg =  "General : Receipt Date is required";		
		populateErrorTable(sErrMsg);					
	}
	else
	{
				if (isDate(document.all("txtReceiptDate").value.trim())!=1 )		
				{
					sErrMsg =  "General : Receipt date is incorrect";
					populateErrorTable(sErrMsg);					
				}
				else
				{
					var CurrentDate = window.parent.frames("Header").document.all('lblCDSLBusinessDate').innerText;			
					if(!compareDates(document.all("txtReceiptDate").value.trim(),CurrentDate))
					{
							sErrMsg =  "General : Receipt date must be less than future date.";
							populateErrorTable(sErrMsg);					
					}
				}	
	}
	
	if (document.all("hdnBranch").value.toString().trim() == "" )
	{
		sErrMsg =  "General : Branch is required";
		populateErrorTable(sErrMsg);	
			 
	}		
	
	if(document.all("chkBSDA").checked && !document.all("chkSMSFlag").checked)
	{
		var sErrMsg = "General : SMS flag is mandatory for BSDA clients."
		populateErrorTable(sErrMsg);
	}

	if(document.all("txtHldrEmail").value.trim() == "" && document.all("chkEmailRTA").checked)
	{
		var sErrMsg = "General : Email should be entered if Email Id Download To RTA is selected."
		populateErrorTable(sErrMsg);
	}
	
	if((fees*1) +(Deposit*1) != (cashAmount*1)+(chequeAmount*1))
	{			
 		sErrMsg =  "Payment Details : Payment mismatch";
 		populateErrorTable(sErrMsg);
 				  			
	}		

	if (document.all("optBoth").checked && chequeAmount.trim()!="")
	{		
		if(chequeAmount<=0 || cashAmount<=0 || chequeAmount <=0)
		{
			sErrMsg = "Payment Details :  Incorrect payment details ";
			populateErrorTable(sErrMsg);		 	
		}
	}	 
	if (document.all("optBoth").checked && cashAmount.trim()!="")
	{
		if(chequeAmount<=0 || cashAmount<=0 || chequeAmount <=0)
		{
			sErrMsg = "Payment Details :  Incorrect payment details ";
			populateErrorTable(sErrMsg);		 	
		}
	}
	
	if ((document.all("txtSecHldrName").value == "") && (document.all("txtTrdHldrName").value != ""))
	{
		sErrMsg =  "Holder Details : Can not enter 3rd Holder Details without 2nd Holder details ";
 		populateErrorTable(sErrMsg);
 			
	}
	
				
	/*
	if(document.all("txtSecHldrName").value != "" && (document.all("txtSecHldrPAN").value == "" || document.all("txtSecHldrPAN").value.length < 10))
	 {
	   sErrMsg =  "Holder : Enter Valid PAN for Second Holder";			
	   populateErrorTable(sErrMsg);	
	 }
	
	
	if(document.all("txtTrdHldrName").value != "" && (document.all("txtTrdHldrPAN").value == "" || document.all("txtTrdHldrPAN").value.length < 10)) 
	 {
	   sErrMsg =  "Holder : Enter valid PAN for Third Holder";
	   populateErrorTable(sErrMsg);	
	 }*/
	
	
	
	if (document.all("hdnClientId").value.length != 16)
	{
		if ((document.all("lstHldrPriPhoneInd").value.trim() == "") && (document.all("txtHldrPriPhone").value.trim() != ""))
		{
			sErrMsg =  "General: Select Primary Phone Indicator";
 			populateErrorTable(sErrMsg);
	 			
		}
	}
			
	//Primary Phone
	if ((document.all("lstHldrPriPhoneInd").value.trim() != "") && (document.all("txtHldrPriPhone").value.trim() == ""))
	{
		sErrMsg =  "General: Enter Primary Phone No";
 		populateErrorTable(sErrMsg);
 			
    }		

    if ((document.all("lstHldrPriPhoneInd").value.trim() != "") && (document.all("txtHldrPriPhone").value.trim() != "") && (document.all("txtISDCode").value.trim() == "")) {
        sErrMsg = "General: Enter ISD Code for Primary Phone No";
        populateErrorTable(sErrMsg);

    }
   

	if ((document.all("lstHldrSecPhoneInd").value.trim() == "") && (document.all("txtHldrSecPhone").value.trim() != ""))
	{
		sErrMsg =  "General: Select Secondary Phone Indicator";
 		populateErrorTable(sErrMsg);
 			
	}		
	if ((document.all("lstHldrSecPhoneInd").value.trim() != "") && (document.all("txtHldrSecPhone").value.trim() == ""))
	{	
		sErrMsg =  "General: Enter Secondary Phone Number";
 		populateErrorTable(sErrMsg);
	}	
	if (document.all("txtHldrSEBIRegNo").value.trim() == "")
	{
		var Product_Type=document.getElementById("lstProduct").value;			
		if(Product_Type!=38 && Product_Type != 42)
		{
			sErrMsg =  "Financial Details: SEBI Registration No missing";
 			populateErrorTable(sErrMsg);
 		}
	}	
	

	if (document.getElementById("txtGSTINNo").value != "") {
	    if ((document.getElementById("txtGSTINNo").value).length != 15 ){
	        sErrMsg = "Financial Details : GSTIN no should be of 15 digit";
	        populateErrorTable(sErrMsg);
	    }
	}
	
	/*if(document.all("txtCPIN").value.trim() != "" && document.getElementById("txtCPIN").value.length <6)
		{  
			sErrMsg = "Addresses: Permanent Address PIN field must be 6 digit.";
			populateErrorTable(sErrMsg);	   
		}*/
		
	//Validation for IFSC
	
		if(document.all("txtIFSC").value != "" )
		{
			if(document.all("txtIFSC").value.length < 11)
			{
				if(document.all("txtIFSC").value.toUpperCase() != "D")
				{
					sErrMsg =  "Financial Details : Enter Valid IFSC Code.";
					populateErrorTable(sErrMsg);
				}
			}
		}
		
	/*
	//Added on 03-08
	if(document.all("txtBankCode").value.trim()  != "")
	{
		//gggg
		if(document.all("txtBankCode").value.length != 9)
		{
			sErrMsg =  "Financial Details : Bank code Should be of nine digit";			
			populateErrorTable(sErrMsg);
		}
		
	}	*/

	//Added on 03-08
	//alert(document.all("txtDivBankCode").value);
	if(document.all("txtDivBankCode").value.trim()  != "")
	{
		//gggg
		if(document.all("txtDivBankCode").value.length != 9)
		{
			sErrMsg =  "Dividend Details : Dividend Bank code Should be of nine digit";			
			populateErrorTable(sErrMsg);
		}
		
	}	
	
	if (document.all("hdnClientId").value.length != 16)
	{
		if(document.all("txtDivBankName").value == "" || document.all("txtDivBankAccntNo").value == "" || document.all("lstDivBankAcctType").value ==  "-1")
		{
			if(!window.confirm("Dividend bank details are incomplete.\nDo you want to continue?"))
			{	    
				document.all("cmdSaveCopy").style.display="inline";   
				return(false);
			}
		}
	}
	 
	//Signatories
	if (document.all("hdnClientId").value.length != 16)
	{
		if ((document.all("lstPOAPriPhInd").value.trim() == "") && (document.all("txtPOAPriPh").value.trim() != ""))
		{
			sErrMsg =  "Signatories: Select Primary Phone Indicator";
 			populateErrorTable(sErrMsg);
		}
	}		
	
	if ((document.all("lstPOAPriPhInd").value.trim() != "") && (document.all("txtPOAPriPh").value.trim() == ""))
	{
		sErrMsg =  "Signatories: Enter Primary Phone No";
 		populateErrorTable(sErrMsg);
 			
	}		
	if ((document.all("lstPOAAltPhInd").value.trim() == "") && (document.all("txtPOAAltPh").value.trim() != ""))
	{
		sErrMsg =  "Signatories: Select Alternate Phone Indicator";
 		populateErrorTable(sErrMsg);
 			
	}		
	if ((document.all("lstPOAAltPhInd").value.trim() != "") && (document.all("txtPOAAltPh").value.trim() == ""))
		{
		sErrMsg =  "Signatories: Enter Alternate Phone Number";
 		populateErrorTable(sErrMsg);
	}

	//----------
 	//txtPOAFromDate
	//txtPOAToDate
/*
	if (
		(document.all("txtPOAFromDate").value != "dd/mm/yyyy" &&  document.all("txtPOAToDate").value == "dd/mm/yyyy")
		|| 
		(document.all("txtPOAFromDate").value == "dd/mm/yyyy" &&  document.all("txtPOAToDate").value != "dd/mm/yyyy")
	   )
	{
		sErrMsg = "POA  : Enter Valid Effective Date Range";
		populateErrorTable(sErrMsg);
	}
		
	if (document.all("txtPOAFromDate").value != "dd/mm/yyyy")
		{
			var fromDate = document.all("txtPOAFromDate").value;
			var toDate   = document.all("txtPOAToDate").value;		
			if((isDate(toDate,"dd-MM-yyyy")) || (isDate(toDate,"dd/MM/yyyy")))
				{
				var retValCompare = compareDates(fromDate,toDate);				
				//var retValCompare = false;				
				if(!retValCompare) 
					{
						sErrMsg = "POA  : To Effective date Must be grater than from Effective date";
						populateErrorTable(sErrMsg);					
					}
				}
		} ]
*/
	//----------
	//Signatories Details
	if (document.all("chkPOAOperateAcct").checked == true)
	{
		if (document.all("txtPOAFromDate").value.trim() == "dd/mm/yyyy" ||
					document.all("txtPOAFromDate").value.trim()=="")  
				{
					sErrMsg =  "POA From Date required";
 					populateErrorTable(sErrMsg);		  			 							
				}
		/*if (document.all("txtPOAToDate").value.trim() == "dd/mm/yyyy" ||
					document.all("txtPOAToDate").value.trim()=="")  
				{
					sErrMsg =  "POA To Date required";
 					populateErrorTable(sErrMsg);		  			 							
				}*/
		if(document.all("txtPOATitle").value.trim()=="")
		{
			sErrMsg = "Signatories : Title required";
			populateErrorTable(sErrMsg);			
		}		
		if(document.all("txtPOAFirstName").value.trim()=="")
		{
			sErrMsg = "Signatories : First name required";
			populateErrorTable(sErrMsg);			
		}
		if(document.all("txtPOAAddesss1").value.trim()=="")
		{
			sErrMsg = "Signatories : Address1 required";
			populateErrorTable(sErrMsg);
		}
		if(document.all("txtPOACity").value.trim()=="")
		{
			sErrMsg = "Signatories : City required";
			populateErrorTable(sErrMsg);			
		}
		if(document.all("txtPOACountry").value.trim()=="")
		{
			sErrMsg = "Signatories : Country required";
			populateErrorTable(sErrMsg);			
		}
 		if(document.all("txtPOAState").value.trim()=="")
		{
			sErrMsg = "Signatories : State required";
			populateErrorTable(sErrMsg);			
		}
 		/*if(document.all("txtPOAPIN").value.trim().length < 6 )
		{
			sErrMsg = "Signatories : 6 Digit PIN required";
			populateErrorTable(sErrMsg);			
		}	*/	
	
	}
	
	// fixed bug to make POA details compusory only if "POA To Operate an Account" is selected
	
	if (document.all("optPOAGPA").checked == true 
	    && document.all("chkPOAOperateAcct").checked == true  )
	{
		if(document.all("txtPOAFirstName").value.trim()=="")
		{
			sErrMsg = "Signatories : First name required";
			populateErrorTable(sErrMsg);			
		}

		if(document.all("txtPOAAddesss1").value.trim()=="")
		{
			sErrMsg = "Signatories : Address1 required";
			populateErrorTable(sErrMsg);
		}		 
		if(document.all("txtPOACity").value.trim()=="")
		{
			sErrMsg = "Signatories : City required";
			populateErrorTable(sErrMsg);			
		}
		 
		if(document.all("txtPOACountry").value.trim()=="")
		{
			sErrMsg = "Signatories : Country required";
			populateErrorTable(sErrMsg);			
		}
 
		if(document.all("txtPOAState").value.trim()=="")
		{
			sErrMsg = "Signatories : State required";
			populateErrorTable(sErrMsg);			
		}
 
		/*if(document.all("txtPOAPIN").value.trim().length < 6 )
		{
			sErrMsg = "Signatories : 6 Digit PIN required";
			populateErrorTable(sErrMsg);			
		}*/
			
	}

	//REQUIREMENTS FOR CAPTURING ACCOUNT 
	if (!document.all("chkRegisterOnly").checked )
	{
		// Modfied on 11-10 	
		//Financial	
		
		if(document.all("ChkFirstHldrPanExemption").checked == false)
		{	
			if((document.all("txtHldrName").value != "" && document.all("txtHldrPAN").value == "") || (document.all("txtHldrPAN").value.length < 10 ))
			{
				sErrMsg =  "Financial: Invalid PAN.";
 				populateErrorTable(sErrMsg);
			}
			
				
			if(document.all("txtHldrPIN").value == "")
			{
				sErrMsg =  "Invalid Pin No";
	 			populateErrorTable(sErrMsg);		 
			}
		}
		
		if(document.all("ddlCorpState").value == "Select")
		{
			sErrMsg =  "Correspondence Address : Invalid State";
	 		populateErrorTable(sErrMsg);		 
		}
		if(document.all("txtHldrCountry").value == "")
		{
			sErrMsg =  "Invalid Country";
	 		populateErrorTable(sErrMsg);		 
		}
		//end
		//added on 11-10-2006
		//new validations start
		if( document.all("txtHldrPriPhone").value.trim() != "" && document.all("txtHldrSecPhone").value.trim() != "" )
		{
			if(document.all("txtHldrPriPhone").value == document.all("txtHldrSecPhone").value)
			{
				sErrMsg =  "General Details : Primary and Alternate phone no cannot be same.";
				populateErrorTable(sErrMsg);	 
			}
		}
		
		if( document.all("txtPOAPriPh").value.trim() != "" && document.all("txtPOAAltPh").value.trim() != "" )
		{
			if(document.all("txtPOAPriPh").value == document.all("txtPOAAltPh").value)
			{
				sErrMsg =  "POA Details : Primary and Alternate phone no cannot be same.";
				populateErrorTable(sErrMsg);	 
			}
		}
		//new validations ends here		
		// charges bank 	
	if(document.all("txtChrBankAccntNo").value.trim() !="" || 
		document.all("txtChrBankName").value.trim() !="" ||	
		document.all("lstChrBankAccntType").value != "-1" ) 	
	{
		if(document.all("txtChrBankAccntNo").value.trim() =="" ||
		document.all("txtChrBankName").value.trim() =="" || 
		document.all("lstChrBankAccntType").value ==  "-1")
		{
			sErrMsg =  "Other Details : Charge Bank Details incomplete ";
	 		populateErrorTable(sErrMsg);
	 	}
	 		 	
	}
	//Added on 01-11-2006
	//Reason: to make Building, City, State,Country, and PIN conpulsory.
	
	if ((document.all("txtCCntPerson").value.trim() != "" && document.all("txtCAddress1").value.trim() != "")
		&&( document.all("txtCAddress3").value.trim() == "" || document.all("ddlNRILState").value.trim() == ""
		|| document.all("txtCPIN").value.trim() == "" || document.all("txtCAddress5").value.trim() == "" )
		)  
		{
				sErrMsg =  "Addresses : Permanent  Address incomplete ";
 				populateErrorTable(sErrMsg);
	 					  			
		}	
	
	//end 01-11
	
	//Added on 03-08				
		if(document.all("txtChrBankMICR").value  != "")
		{
			//gggg
			if(document.all("txtChrBankMICR").value.length != 9)
			{
				sErrMsg =  "Other Details : Charges Bank MICR No Should be of nine digit";			
				populateErrorTable(sErrMsg);
			}
		
		}	
	// charges bank 
	//added on 09-11
	var ProductCode = document.getElementById("lstProduct").value 
	var CCId = document.getElementById("txtHldrCCID").value ;
	//alert("ProductCode:"+ProductCode);
	//alert("CCId:"+CCId);
	if( ProductCode == "9"  || ProductCode == "11" )
	{
		if (CCId !=  "10" && CCId !=  "12"  && CCId !=  "13" )
		{
			sErrMsg =  "General : Invalid CC Id for Selected Product Code";
 			populateErrorTable(sErrMsg);
		}
	}
	if(document.all("txtTradingId").value.trim()=="")
	{
			sErrMsg =  "General : Trading Id required";
 			populateErrorTable(sErrMsg);
 				
	}
	if (document.all("txtHldrAddress1").value.trim() == "" || document.all("txtHldrCity").value.trim() == "")  
	{
			sErrMsg =  "General : Holder address incomplete ";
 			populateErrorTable(sErrMsg);
 					  			
	}	
	if (document.all("lstStmtFreq").value < 1 )
	{
			sErrMsg =  "Other Details : Statement Frequency required ";
 			populateErrorTable(sErrMsg);
 				
	}
	if (document.all("lstHldrStockEx").value < 1 )
	{
			sErrMsg =  "General : Stock exchange required";
 			populateErrorTable(sErrMsg);
 				
	}
	if (document.all("txtHldrCMID").value.trim()=="") 
	{
			sErrMsg =  "General : Clearing Member Id required ";
 			populateErrorTable(sErrMsg);
 				
	}	
	
		/*if (document.all("txtCCntPerson").value.trim() == "" )
		{
			sErrMsg =  "Permanent Address : Contact Person Name missing";
			populateErrorTable(sErrMsg);		  			
		}
		*/	
		
		if(document.all("hdnClientMode").value != "MODIFY_EXST")
		{
			if (document.all("txtCAddress1").value.trim() == "" )
			{
				sErrMsg =  "Permanent Address : Building missing";
				populateErrorTable(sErrMsg);		  			
	 					
			}	
			if( document.all("txtCAddress3").value.trim() == "")  
			{
				sErrMsg =  "Permanent Address : City missing";
				populateErrorTable(sErrMsg);		  			
			}
			if( document.all("ddlNRILState").value.trim() == "Select")  
			{
				sErrMsg =  "Permanent Address : State missing";
				populateErrorTable(sErrMsg);		  			
			}
			if( document.all("txtCPIN").value.trim() == "")  
			{
				sErrMsg =  "Permanent Address : Pin missing";
				populateErrorTable(sErrMsg);		  			
			}
			if( document.all("txtCAddress5").value.trim() == "")  
			{
				sErrMsg =  "Permanent Address : Country missing";
				populateErrorTable(sErrMsg);		  			
			}
		}
		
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
                sErrMsg =  "Signature : Reference missing ";
	 			populateErrorTable(sErrMsg);		 	 
	 			break;					
	 		}
	 	}	 		
	}	
	if (document.getElementsByName("txtReference").length != 0 )
	{
	 	var RefNo; 
	 	RefNo = document.getElementsByName("txtReference");
	 	var count = document.getElementsByName("txtReference").length
	 	for(var i=0 ; i < count ;i++ )
	 	{ 			 				 				 			
		 	if ((RefNo.item(i).value)* 1 == "0" )
	 		{
                sErrMsg =  "Signature :  Reference can not be zero. " ;
	 			populateErrorTable(sErrMsg);	 		
	 			break;			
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
                sErrMsg =  "Signature :  Name missing " ;
	 			populateErrorTable(sErrMsg);	 		
	 			break;			
	 		}	 					
	 	}	 
    }
    if (document.getElementsByName("txtSignatoryLastName").length != 0) {
        var SignatoryLastName;
        SignatoryLastName = document.getElementsByName("txtSignatoryLastName");
        var count = document.getElementsByName("txtReference").length
        for (var i = 0; i < count; i++) {
            if (SignatoryLastName.item(i).value == "") {
                sErrMsg = "Signature :  Last Name missing ";
                populateErrorTable(sErrMsg);
                break;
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
	 			sErrMsg =  "Signature : Category not mentioned ";
	 			populateErrorTable(sErrMsg);	
	 			break; 					
	 			}
	 	}	 	
	}
    //Added by Kajal
	if (document.getElementsByName("txtReference").length !== 0) {
	    var txtIsAadharverifyText;
	    txtIsAadharverifyText = document.getElementsByName("txtIsAadharverifyText");
	    var count = document.getElementsByName("txtReference").length
	    txtAadhar = document.getElementsByName("txtAadhar");

	    for (var i = 0 ; i < count; i++) {
	        if (txtIsAadharverifyText.item(i).value !== "--Select--" && txtAadhar.item(i).value === "") {
                sErrMsg = "Signature : Is Aadhar verified selected, So aadhar No is mandatory ";
	            populateErrorTable(sErrMsg);
	            break;
	        }
	    }
	}
    //end
// Signatory end.
//POA  Details
// validate Holder Selection.	
if(document.getElementsByName("lstHolderNo").length != 0 )	
{	
	var HolderNo;
		
	HolderNo = document.getElementsByName("lstHolderNo");
	var count = document.getElementsByName("lstHolderNo").length
	for(var i=0 ; i < count ;i++ )
	{ 					 				
	 	if (HolderNo.item(i).value== "0")
	 	{	 		
	 		sErrMsg =  "Signatories : Select Holder";
	 		populateErrorTable(sErrMsg);		 	 
	 		break;					
	 	}
	 	//Signatory details
		if (HolderNo.item(i).value== "2")
	 	{
	 		var sSecLastName = document.all("txtSecHldrLstName").value.trim()
			var sSecMiddleName = document.all("txtSecHldrName").value.trim()
			var sSecName = document.all("txtTrdHldrLstName").value.trim()			
			if((sSecLastName.trim()+''+sSecMiddleName.trim()+''+sSecName.trim()) == "")
			{				
				sErrMsg =  "Signatories :Second holder details are incomplete. You can't assign POA to Second Holder. ";
	 			populateErrorTable(sErrMsg);		 	 
	 			break;
			}
	 	}
	 	if (HolderNo.item(i).value== "3")
	 	{
	 		var sTrdLastName = document.all("txtTrdHldrLstName").value.trim()
			var sTrdMiddleName = document.all("txtTrdHldrName").value.trim()
			var sTrdName = document.all("txtTrdHldrMidName").value.trim()
			if((sTrdLastName.trim()+''+sTrdMiddleName.trim()+''+sTrdName.trim()) == "")
			{
				sErrMsg =  "Signatories : Third holder details are incomplete.You can't assign POA to Third Holder. ";
	 			populateErrorTable(sErrMsg);		 	 
	 			break;				
			}
	 	}
			 	
	}	 
    }

// UCC details validations by Abhilash
    //validate lstConsentFlag
if (document.getElementsByName("lstConsentflag").length != 0) {
    var consentflag;
    consentflag = document.getElementsByName("lstConsentflag");
    var count = document.getElementsByName("lstConsentflag").length
    for (var i = 0; i < count; i++) {
        if (consentflag.item(i).value == "0") {
            sErrMsg = "Signatories : Select Consentflag";
            populateErrorTable(sErrMsg);
            break;
        }
    }
}

if (document.getElementsByName("txtExchangeId").length != 0) {
    var UCCexchangeID;
    UCCexchangeID = document.getElementsByName("txtExchangeId");
    var count = document.getElementsByName("txtExchangeId").length
    for (var i = 0; i < count; i++) {
        if (UCCexchangeID.item(i).value == "") {
            sErrMsg = "Signatories :ExchangeId missing ";
            populateErrorTable(sErrMsg);
            break;
        }
    }
}

if (document.getElementsByName("txtUniqueClientCode").length != 0) {
    var UCC;
    UCC = document.getElementsByName("txtUniqueClientCode");
    var count = document.getElementsByName("txtUniqueClientCode").length
    for (var i = 0; i < count; i++) {
        if (UCC.item(i).value == "") {
            sErrMsg = "Signatories :Unique client code missing ";
            populateErrorTable(sErrMsg);
            break;
        }
    }
}

if (document.getElementsByName("txtSegmentcode").length != 0) {
    var Segmentcode;
    Segmentcode = document.getElementsByName("txtSegmentcode");
    var count = document.getElementsByName("txtSegmentcode").length
    for (var i = 0; i < count; i++) {
        if (Segmentcode.item(i).value == "") {
            sErrMsg = "Signatories :Segment code missing ";
            populateErrorTable(sErrMsg);
            break;
        }
    }
}

if (document.getElementsByName("txtCM_ID").length != 0) {
    var CMID;
    CMID = document.getElementsByName("txtCM_ID");
    var count = document.getElementsByName("txtCM_ID").length
    for (var i = 0; i < count; i++) {
        if (CMID.item(i).value == "") {
            sErrMsg = "Signatories :CMID missing ";
            populateErrorTable(sErrMsg);
            break;
        }
    }
}

if (document.getElementsByName("txtTMCode").length != 0) {
    var TMCode;
    TMCode = document.getElementsByName("txtTMCode");
    var count = document.getElementsByName("txtTMCode").length
    for (var i = 0; i < count; i++) {
        if (TMCode.item(i).value == "") {
            sErrMsg = "Signatories :TMCode missing ";
            populateErrorTable(sErrMsg);
            break;
        }
    }
}
    //ucc validations end
// Validate POA Type Selection.
if(document.getElementsByName("lstPoaType").length != 0 )	
{	
	var POAType;	 				
	POAType = document.getElementsByName("lstPoaType");
	var count = document.getElementsByName("lstPoaType").length
	for(var i=0 ; i < count ;i++ )
	{ 					 				
	 	if (POAType.item(i).value== "0")
	 	{
	 		sErrMsg =  "Signatories : Select POA Type";
	 		populateErrorTable(sErrMsg);		 	 
	 		break;					
	 	}		
	}	 
}
// Validate POA Type Selection.
if(document.getElementsByName("txtPoaId").length != 0 )	
{	
	var POAId;	 				
	POAId = document.getElementsByName("txtPoaId");
	var count = document.getElementsByName("txtPoaId").length
	var strCDSLDpId = window.parent.frames("Header").document.all('lblCDSLDpId').innerText.trim();
	for(var i=0 ; i < count ;i++ )
	{ 					 				
	 	if (POAId.item(i).value.length < 16)
	 	{
	 		sErrMsg =  "Signatories : POA Id should be 16 digit number.";
	 		populateErrorTable(sErrMsg);		 	 
	 		break;					
	 	}
		else
	 	{							
			var strPOAId = POAId.item(i).value.toString().trim();
			var strPOAId1 = strPOAId.substring(0,1);
			var strPOAId2 = strPOAId.substring(1,8);
			var CDSLDPID  = strCDSLDpId.substring(1,8);
						
			if(strPOAId1 != 2)
			{	
				sErrMsg =  "Signatories : Invalid POA Id, POA Id should start with number 2.";
	 			populateErrorTable(sErrMsg);				
			}
			else if(strPOAId2 != CDSLDPID)
			{	
				sErrMsg =  "Signatories : Invalid POA Id.";
	 			populateErrorTable(sErrMsg);					
			}							
		}		
	}	 
}
// validate User text1.
if(document.getElementsByName("txtUserTxt1").length != 0 )	
{	
	var UserTxt1;	 				
	UserTxt1 = document.getElementsByName("txtUserTxt1");
	var count = document.getElementsByName("txtUserTxt1").length
	for(var i=0 ; i < count ;i++ )
	{ 			
		if(document.getElementsByName("lstPoaType").length != 0 )	
		{	
			var POAType;	 				
			POAType = document.getElementsByName("lstPoaType");					 					 				
	 		if (UserTxt1.item(i).value.trim().length ==0 && POAType.item(i).value== "B")
	 		{
	 			sErrMsg =  "Signatories : Please enter remarks for POA operation allowed(User Text1).";
	 			populateErrorTable(sErrMsg);		 	 
	 			break;					
	 		}					 
		}	 				
	 			
	}	 
}	

 // Email Details validations
	var sEmailSupport=getKeyValueSetting('EMAIL_SUPPORT','CDSL') ;
	if(sEmailSupport == "Y")
	{
		var strEmailID1 = document.all('txtHldrEmail').value;
		if(document.all("lstGroup").value.toString() != "")
		{		
			if (document.all("lstGroup").value.toString() != "---Select Group---" || document.all("lstReportFormat").value.toString() != "0")
			{		
				if(strEmailID1 == "")
				{
					sErrMsg =  "General: Email id is mandatory for Group Email Service";
	 				populateErrorTable(sErrMsg);
				}
				if (document.all("lstReportFormat").value.toString() == "0")
				{
					sErrMsg =  "Other Details: Select report format for email service";
	 				populateErrorTable(sErrMsg);
				}			
			}
		}	
		if (document.all("lstReportFormat").value.toString() != "0")
		{	
			if (document.all("lstGroup").value.toString() == "---Select Group---")
			{
				sErrMsg =  "Other Details: Select Email Service Group";
	 			populateErrorTable(sErrMsg);
			}		
		}
	}
	
	if (sErrMsg != "" )	 			
	 {			
		 document.getElementById("errorDialog").style.visibility = "visible" ;
		 cmd_DisplayErrDialog_onclick();	
		var errDlg = parent.frames("main").Tblerror ;	
		if (errDlg.style.display == "none")		
		 errDlg.style.display = "inline";		
		 document.all("cmdSaveCopy").style.display="inline";  					
		 return(false) ;								
	  }
	else
	 {	
		var strBankAcctCSV = "";
		//if(document.all("txtChrBankAccntNo").value !=  "")
		//{
			var AcctType = document.all("lstChrBankAccntType").value;
			
			strBankAcctCSV = document.all("hdnSelectedItem").value + "," + document.all("txtChrBankAccntNo").value + "," + AcctType +  "," + document.all("txtChrBankCode").value;
			
			var PANDetails		= document.all("txtHldrPAN").value.trim() + "," + document.all("txtSecHldrPAN").value.trim() + "," + document.all("txtTrdHldrPAN").value.trim();
			var FirstHldrName   = document.all("txtHldrName").value.trim() + " " + document.all("txtHldrMiddleName").value.trim() + " " + document.all("txtHldrLastName").value.trim();
			var SecondHldrName  = document.all("txtSecHldrName").value.trim() + " " + document.all("txtSecHldrMidName").value.trim() + " " + document.all("txtSecHldrLstName").value.trim();
			var ThirdHldrName	= document.all("txtTrdHldrName").value.trim() + " " + document.all("txtTrdHldrMidName").value.trim() + " " + document.all("txtTrdHldrLstName").value;
			var HolderNames		= FirstHldrName.trim().replace(/  /," ") + "," + SecondHldrName.trim().replace(/  /," ") + "," + ThirdHldrName.trim().replace(/  /," ") + ",";
			
			strBankAcctCSV = strBankAcctCSV + "," + PANDetails + "," + HolderNames + ",";
			
			GET_DECRIPTION_FOR_CODE('','VALIDATEBANKACCTNO',strBankAcctCSV,'hdnBankAcctNoChkMsg');				
			var	sMsg =  document.all("hdnBankAcctNoChkMsg").value;
			if(sMsg != "")
			{					 					
	 			/*
	 			if(sMsg.match("Bank") == null)
	 			{		
	 				populateErrorTable(sMsg);
	 				document.getElementById("errorDialog").style.visibility = "visible" ;
					document.all("cmdSaveCopy").style.display="inline";
					return(false) ;	
	 			}
	 			else
	 			{
	 			*/	 				
					var bConfirm = confirm(sMsg);				
					if(!bConfirm)
					{
						document.all("cmdSaveCopy").style.display="inline";	
						return (false);
					}	
				//}						
			}
		//}		
		if((document.all("lstHldrPriPhoneInd").value == "M" ||document.all("lstHldrSecPhoneInd").value == "M")
		 && document.all("chkSMSFlag").checked == false)
		{			
			var sSMSMsg =  "Address : SMS Flag is not selected, Do you want to continue?";
			var bConfirmMsg = confirm(sSMSMsg);
			if(!bConfirmMsg)
			{
				document.all("cmdSaveCopy").style.display="inline";	
				return (false);
			}				
		}	 
	 	return (true);				
	}	 		 		
}


