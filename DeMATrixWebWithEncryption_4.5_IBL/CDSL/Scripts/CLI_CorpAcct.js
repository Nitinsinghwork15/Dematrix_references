var BENE_TYPE_NRI = 4;
var BENE_TYPE_FN = 7;

// Function adds a bunch of event handlers to every element in a form.
// It doesn't bother checking to see if the element supports the event handler,
// it just adds them all.  Note that the event handlers 
///Handler classifies each document 
///element in  STRING , NUMERIC  & DATE FIELD

function eventHandler(type, maskChars)
{ 
	ErrorHandlerPageName = "CDSL/Scripts/CLI_CorpAcct.js";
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
		case "EMAIL":
			// to upper 
			//alert("["+event.srcElement.id+"]");					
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
	ErrorHandlerPageName = "CDSL/Scripts/CLI_CorpAcct.js";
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
	ErrorHandlerPageName = "CDSL/Scripts/CLI_CorpAcct.js";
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
	ErrorHandlerPageName = "CDSL/Scripts/CLI_CorpAcct.js";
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
			e.name == "txtHldrRBIAppDate"||				
			e.name == "txtAcctOpeningDate" ||
			e.name == "txtReceiptDate")			{        
				//e.onkeypress = new Function ("eventHandler('DATE','')") ;		
				e.onkeydown = new Function("date_onkeydown();");		
				
				continue;
				
			}        
        // numbers         
        else if (e.name == "txtCash"    ||
				 e.name == "txtChequeAmt"||
				 e.name == "txtDepositAmt"||
				 e.name == "txtFees" ||				 
				 e.name == "hdnBranch" ||
				 e.name == "txtCUserText3" ||
				 e.name == "txtRegUserText3" ||
				 e.name == "txtAadharIdFirstHolder" || e.name == "txtPMSMobNo" || e.name == "txtPMSISDCode"
				  )
        {        
			e.onkeypress = new Function ("eventHandler('NUMBER','')") ;	
			continue;
        }  
        
           else if( e.name == "txtCPIN" ||
				 e.name == "txtNGPIN"||
				 e.name == "txtNRIFPIN"||
				 e.name == "txtNRILPin"||
				 e.name == "txtPOAPIN"||
				 e.name == "txtPOAPIN"||
				 e.name == "txtRegPIN"||
				 e.name == "hdnGroup" ||
				 e.name == "txtHldrPIN" ||				 
				 e.name == "txtPOAUsrTxt3"	 )
				 
        {
			var genericMask  = "\.";            
        	e.onkeypress = new Function ("eventHandler('NUMBER','"+genericMask +"');") ;        	
			continue;
        }               
        else if( 
        		e.name == "txtPOAAltPh"||
				e.name == "txtPOAPriPh"|| 
				e.name == "txtHldrSecPhone"||
				e.name == "txtHldrFAX"||
				e.name == "txtNGPhone"||
				e.name == "txtGrdAltPhn"||
				e.name == "txtNGFax" || 
				e.name == "txtFPhone" ||
				e.name == "txtNRIFPhone" ||
				e.name == "txtNRILAltPhone"||
				e.name == "txtNRILPhone"||
				e.name == "txtNRILFax"||
				e.name == "txtNRIFAltPhone"||
				e.name == "txtNRIFFax"||
				e.name == "txtCPhone"||
				e.name == "txtCFAX"||
				e.name == "txtPOAFAX" ||
				e.name == "txtHldrPriPhone" || e.name == "txtPMSMobNo")
        {
			var genericMask  = "!#$%^&*\\';:{}<>[]\\\\?+=|\"@"; 			        
        	e.onkeypress = new Function ("eventHandler('PHONE','"+genericMask +"');") ;        	
        	//e.onkeypress = new Function ("eventHandler('PHONE','a');") ;        	
			continue;
        }       
        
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
        
        else if(e.name == "txtPOAEmail"  ||
				e.name == "txtHldrEmail"||
				e.name == "txtCE_mail"||
				e.name == "txtCeMail" ||
				e.name == "txtCustodianEmailId" ||
                e.name == "txtPMSEmail"
				)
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
            if(e.name == "txtPMSEmail")
				e.onblur = new Function ("ValidateEmailId(document.all('txtPMSEmail'),document.all('txtPMSEmail').value)");
			
			
			continue;
        }   
        else if(e.name == "txtHldrCity"  ||
				e.name == "txtNGCity"||				
				e.name == "txtNRIFCity"  ||
				e.name == "txtPOACity"||	
				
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
				e.name == "txtSecHldrTitle"||	
				e.name == "txtSecHldrSuffx"||	
				e.name == "txtTrdHldrTitle"||	
				e.name == "txtTrdHldrSuffx"||	
				
				e.name == "txtNRILCity")
        {
			var genericMask  = "!#$%^&*\\~(){}_<>1234567890?+=|/";            
			e.onkeypress = new Function ("eventHandler('STRING','"+genericMask +"');") ;
			continue;
        }      
       
       	else if (e.name == "txtBillScheme")
		 {        
				e.onkeypress = new Function ("eventHandler('SLIP')") ;	
		 } 
        else if ( e.name == "txtChrBankCode" 
        		//|| e.name == "txtBankAcctNo" 
        		|| e.name == "txtDivBankAccntNo")
        {
		
			var genericMask  = "~!@#$%^&*_\\'{}<>`?+=-|/,.()"; 
			//var genericMask  = "~!@#$%^&*_'{}<>`?+=-|/,.()";         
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
			var genericMask  = "!@#\"$%^&*_\\'~{}_<>?+=|";            
			e.onkeypress = new Function ("eventHandler('STRING','"+genericMask +"');") ;
			continue;
        } 
        
      }               
		 return true ;
      
}

//
function isNewValidation(strValidationMsg)
		{
			ErrorHandlerPageName = "CDSL/Scripts/CLI_CorpAcct.js";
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
//----------------------------------------------
function ValidateName(sName)
{
	ErrorHandlerPageName = "CDSL/Scripts/CLI_CorpAcct.js";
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
	ErrorHandlerPageName = "CDSL/Scripts/CLI_CorpAcct.js";
	ErrorHandlerFunctionName = "validate";

	var sErrMsg="";		
	clearErrorTable();	
	document.all("cmdSaveCopy").style.display="none";   	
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





    
	if(document.getElementsByName("lstHolderNo").length != 0 )	
	{
		if(document.all("chkSMSFlag").checked == false)
		{	
			if(!(document.all("lstAccntType").value == 25 && (document.all("lstAcctSubType").value == 45)
                || (document.all("lstAccntType").value == 30 && document.all("lstAcctSubType").value == 46)
                || (document.all("lstAcctSubType").value == 51)
				)
			)			
			sErrMsg = "General: SMS alert is mandatory for client having POA,\nSelect SMS Flag Checkbox";			 
 			populateErrorTable(sErrMsg); 			
		}		
	}
	if(document.all("chkSMSFlag").checked)
	{
		var priPhone = document.getElementById("lstHldrPriPhoneInd").value.trim();
		//var altPhone = document.getElementById("lstHldrSecPhoneInd").value.trim();
		var priPhoneValue = document.getElementById("txtHldrPriPhone").value.trim();
		//var altPhoneValue = document.getElementById("txtHldrSecPhone").value.trim();
		
		if(priPhone !="M")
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
			/*else if(altPhone == "M")
			{
				if(altPhoneValue.length != 10)
				{
					populateErrorTable("General : To Select SMS Flag, Mobile in Alt Ph Ind&No No must be 10 digits long");
					document.all("chkSMSFlag").checked = false;
				}
			}*/
		}
	}
	
	if(document.getElementById("lstHldrPriPhoneInd").value != "")
    {
		var priPhone = document.getElementById("lstHldrPriPhoneInd").value.trim();
        var priPhoneValue = document.getElementById("txtHldrPriPhone").value.trim();
        if (document.all("lstAcctSubType").value.trim() != 22 && document.all("lstAcctSubType").value.trim() != 28 && document.all("lstAcctSubType").value.trim() != 9 &&
            document.all("lstAcctSubType").value.trim() != 8 && document.all("lstAcctSubType").value.trim() != 34 && document.all("lstAcctSubType").value.trim() != 85 &&
            document.all("lstAcctSubType").value.trim() != 83 && document.all("lstAcctSubType").value.trim() != 98 && document.all("lstAcctSubType").value.trim() != 97 &&
            document.all("lstAcctSubType").value.trim() != 96 && document.all("lstAcctSubType").value.trim() != 95) {
            if (priPhone == "M") {

                if (priPhoneValue.length == 10) {
                    var sMobNumbers = getKeyValueSetting('MOBILE_NO_START_DIGIT', 'CDSL');
                    var arr = new Array();
                    var iCnt = 0;
                    //alert(3)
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
	}
	
	/*if(document.getElementById("lstHldrSecPhoneInd").value != "")
	{
		var altPhone = document.getElementById("lstHldrSecPhoneInd").value.trim();
		var altPhoneValue = document.getElementById("txtHldrSecPhone").value.trim();
        if (document.all("lstAcctSubType").value.trim() != 22 && document.all("lstAcctSubType").value.trim() != 28 && document.all("lstAcctSubType").value.trim() != 9 &&
            document.all("lstAcctSubType").value.trim() != 8 && document.all("lstAcctSubType").value.trim() != 34 && document.all("lstAcctSubType").value.trim() != 85 &&
            document.all("lstAcctSubType").value.trim() != 83 && document.all("lstAcctSubType").value.trim() != 98 && document.all("lstAcctSubType").value.trim() != 97 &&
            document.all("lstAcctSubType").value.trim() != 96 && document.all("lstAcctSubType").value.trim() != 95) {
            if (altPhone == "M") {
                if (altPhoneValue.length == 10) {
                    var sMobNumbers = getKeyValueSetting('MOBILE_NO_START_DIGIT', 'CDSL');
                    var arr = new Array();
                    var iCnt = 0;

                    if (sMobNumbers != "") {
                        arr = sMobNumbers.split(",");
                        var j = 0;
                        for (j = 0; j < arr.length; j++) {
                            if (arr[j] == altPhoneValue.substring(0, 1)) {
                                iCnt = 1;
                            }
                        }
                        if (iCnt == 0) {
                            sErrMsg = "General : Invalid Alternate Phone number";
                            populateErrorTable(sErrMsg);
                        }
                    }
                }
                else {
                    sErrMsg = "General : Invalid Alternate Phone number";
                    populateErrorTable(sErrMsg);
                }
            }
        }
		} */
		
		/*if(document.all("txtHldrPIN").value.trim() != "" && document.getElementById("txtHldrPIN").value.length != 6)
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
	// min required fields 	
	if (document.all("txtHldrName").value.toString() == "")
	{	
 			sErrMsg =  "General : Name required";
 			populateErrorTable(sErrMsg);
 					  		
	}
	if(document.all("txtHldrLastName").disabled == false || document.all("txtHldrLastName").readonly == false)
	{
		if (document.all("txtHldrLastName").value.toString() == "")
		{	
 				sErrMsg =  "General : Last Name required";
 				populateErrorTable(sErrMsg); 					  		
		}
	}

    //CDSL DP - 119 Circular 2023
    if((((document.all("lstAccntType").value == 25) && (document.all("lstAcctSubType").value == 76 || document.all("lstAcctSubType").value == 91 || document.all("lstAcctSubType").value == 156))
                || (document.all("lstAccntType").value == 30 && document.all("lstAcctSubType").value == 157)
                || (document.all("lstAccntType").value == 29 && document.all("lstAcctSubType").value == 77)
                || (document.all("lstAccntType").value == 22)))
       {
            if (document.all("txtPMSFirstName").value.trim() == "") {
                sErrMsg = "General : PMS First Name Required";
                populateErrorTable(sErrMsg);
            }
            
            if (document.all("txtPMSMiddleName").value.trim() == "") {
                sErrMsg = "General : PMS Middle Name Required";
                populateErrorTable(sErrMsg);
            } 

            if (document.all("txtPMSLastName").value.trim() == "") {
                sErrMsg = "General : PMS Last Name Required";
                populateErrorTable(sErrMsg);
            } 

            if (document.all("txtPMSSebiRegNo").value.trim() == "") {
                sErrMsg = "General : PMS PMS Sebi Register No. Required";
                populateErrorTable(sErrMsg);
            } 

            if (document.all("txtPMSEmail").value.trim() == "") {
                sErrMsg = "General : PMS Email Id Required";
                populateErrorTable(sErrMsg);
            }     

            /*if (document.all("txtPMSEmail").value.trim() != "") {
                var PMSEmail = document.all("txtPMSEmail").value.trim();  
                var Filter = /^([a-zA-Z0-9_\.\-])+\@(([a-zA-Z0-9\-])+\.)+([a-zA-Z0-9]{2,4})+$/;  
                if (!Filter.test(PMSEmail.value)) {
                    sErrMsg = "General : Invalid PMS Email Id";
                    populateErrorTable(sErrMsg); 
                }
            }*/

            if (document.all("txtPMSMobNo").value.trim() == "") {
                sErrMsg = "General : PMS Mobile No. Required";
                populateErrorTable(sErrMsg);
            }

            if (document.all("txtPMSMobNo").value.trim() != "") {
                if (document.all("txtPMSMobNo").value.trim().length < 10) {
                    sErrMsg = "General : 10 digit PMS Mobile No. Required";
                    populateErrorTable(sErrMsg);
                }
            }

            if ((document.all("txtPMSISDCode").value.trim() == "" && document.all("txtPMSMobNo").value.trim() != "")) {
                sErrMsg = "General : PMS ISD Code Required";
                populateErrorTable(sErrMsg);
            }        
       }

        if ((document.all("txtHldrName").value.trim() != "" && document.all("txtSecHldrName").value.trim() != "")) {
                if(document.all("lstCommunPreference").value.trim() == "0"){
                    sErrMsg = "General : Communication Preference Required";
                    populateErrorTable(sErrMsg);
                }
            }
       //End

	if(document.all("ChkFirstHldrPanExemption").checked == false)
		{
			if(document.all("txtHldrPAN").value == "" || document.all("txtHldrPAN").value.length < 10)
			{
				sErrMsg =  "Invalid PAN for First Holder";
	 			populateErrorTable(sErrMsg);		 
			}
		}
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
    //Fatca Validation
    //16-1-2017
	if (document.all("chkFATCAIncome").checked == true) {
	    if (
             (document.all("txtTINCountry").value == "") ||
             (document.all("txtTINNo").value == "") || (document.all("txtTINType").value == "")) {
	        sErrMsg = "General : Enter Fatca Details";
	        populateErrorTable(sErrMsg);
	    }
	}
		
	/*
	if (document.all("txtHldrLastName").value.toString() == "")  
	{
			sErrMsg =  "General : Last Name  required";
 			populateErrorTable(sErrMsg);
 					  			
	}*/	
	if (!document.all("chkRegisterOnly").checked )
	{
	var sMANDATORY_FIU_FIELDS = getKeyValueSetting('MANDATORY_FIU_FIELDS','CDSL') ;
	
	if (document.all("hdnClientId").value.length != 16 && (sMANDATORY_FIU_FIELDS == 'Y'))
	{
		if (document.all("txtNatureOfBusiness").value.trim().toString() == "") 
		{				
			sErrMsg =  "General : Nature Of Business required";
			populateErrorTable(sErrMsg);		 
		}
	}
		
	if (document.all("txtHldrDOB").value == "dd/mm/yyyy")
	  {
		sErrMsg = "General :Inception Date is mandetory for corporate accounts.";
					populateErrorTable(sErrMsg);
	  }
	
	if (document.all("hdnBranch").value.toString().trim() == "" )
	{
		sErrMsg =  "General: Branch is required";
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
	{			sErrMsg =  "Payment Details : Payment mismatch";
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
			sErrMsg =  "Can not enter 3rd Holder Details without 2nd Holder details ";
 			populateErrorTable(sErrMsg);
 				
	}
	
	if( document.all("txtSecHldrPAN").value.trim() != "")
	{
		if(document.all("txtSecHldrName").value.trim() == "")
		{
			sErrMsg =  "Holder : Can not enter PAN without entering Second Holder Name";			
			populateErrorTable(sErrMsg);	
		}
		
	}
	if( document.all("txtTrdHldrPAN").value.trim() != "")
	{
		if(document.all("txtTrdHldrName").value.trim() == "")
		{
			sErrMsg =  "Holder : Can not enter PAN without entering Third Holder Name";			
			populateErrorTable(sErrMsg);	
		}
		
	}
	
	if(document.all("txtSecHldrName").value != "" && (document.all("txtSecHldrPAN").value == "" || document.all("txtSecHldrPAN").value.length < 10))
	 {
	   sErrMsg =  "Holder : Invalid PAN for Second Holder";			
	   populateErrorTable(sErrMsg);	
	 }
	 
	 if(document.all("txtTrdHldrName").value != "" && (document.all("txtTrdHldrPAN").value == "" || document.all("txtTrdHldrPAN").value.length < 10))
	 {
	   sErrMsg =  "Holder : Invalid PAN for Third Holder";
	   populateErrorTable(sErrMsg);	
	 }
	 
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
		
	if (document.all("txtHldrRBIAppDate").value != "dd/mm/yyyy")
		{
			var BusinessDate = window.parent.frames("Header").document.all('lblCDSLBusinessDate').innerText;
			var ExecutionDate = document.all("txtHldrRBIAppDate").value;

			if((isDate(ExecutionDate,"dd-MM-yyyy")) || (isDate(ExecutionDate,"dd/MM/yyyy")))
			{
			var retValCompare = compareDates(ExecutionDate,BusinessDate);
				if(!retValCompare)
				{
					sErrMsg = "Financial :RBI Approval Date must be less or equal to Business Date.";
					populateErrorTable(sErrMsg);
					
				}
			}	
			else
			{
					sErrMsg = "Financial :RBI Approval Date incorrect format";
					populateErrorTable(sErrMsg);
									
			}
		}
	
	// 12-10	
	//alert(document.all("lstHldrTaxDedStat").value);	
	/*
	Allowed Combinations are:
	ACCT_TYPE DESC
	========= ========================
		22    FI
		23	  FII
		25	  Corporate
		28	  Mutual Funds
		29	  Trusts
		30	  Bank
		31	  Clearing House
		32	  Other Depository Account
	CORP  - 5 - DOMESTIC COMPANIES
		6 - OVERSEAS CORPORATE BODIES
		7 - FOREIGN COMPANIES
		9 - DOUBLE TAXATION TRATY

	INDIAN FINANTIAL INSTITUTION
		5 - dOMESTIC COMPANIES
		6 - OVERSEAS CORPORATE BODIES
	FII
		7 - FORIEGN COMPANIES
		9 - DOUBLE TAXATION TREATY
	MF
		8 - MF
	BANK 
		10 - OTHERS
		7 - FOREIGN COMPANIES
		9 - DOUBLE TAXATION TREATY
		5 - dOMESTIC COMPANIES
	Clearing House 
		5 -  dOMESTIC COMPANIES
		10 - OTHERS
	Trust 
		5 -  dOMESTIC COMPANIES
		10 - OTHERS
	Other DP Account 
		5 - DOMESTIC COMPANIES
		6 - OVERSEAS CORPORATE BODIES
		7 - FOREIGN COMPANIES
		9 - DOUBLE TAXATION TRATY
	*/
	/*
	var TaxDeductionStatus = "";
	TaxDeductionStatus = document.all("lstHldrTaxDedStat").value;
	var AcctType = "";
	AcctType = document.all("lstAccntType").value;
	
	//alert("AcctType :"+AcctType );
	//alert("TaxDeductionStatus:"+TaxDeductionStatus);
	
	if(AcctType == "22")
	{
		if( TaxDeductionStatus != "5" && TaxDeductionStatus != "6" && document.all("chkRegisterOnly").checked == false)
		{
			sErrMsg =  "Financial Details : Invalid Tax Deduction Status for selected Account Type.";			
			populateErrorTable(sErrMsg);
		}
	}
	else if(AcctType == "23")
	{
		
		if ( TaxDeductionStatus != "7"  && TaxDeductionStatus != "9" && document.all("chkRegisterOnly").checked == false)
		{
			
			sErrMsg =  "Financial Details : Invalid Tax Deduction Status for selected Account Type.";			
			populateErrorTable(sErrMsg);
		}
		
	}
	else if(AcctType == "25")
	{
		if( TaxDeductionStatus != "5" && TaxDeductionStatus != "6" && TaxDeductionStatus != "7" && TaxDeductionStatus != "9" && document.all("chkRegisterOnly").checked == false)
		{
			sErrMsg =  "Financial Details : Invalid Tax Deduction Status for selected Account Type.";			
			populateErrorTable(sErrMsg);
		}
	}	
	else if(AcctType == "28")
	{
		
		if ( TaxDeductionStatus != "8" && document.all("chkRegisterOnly").checked == false)
		{
			
			sErrMsg =  "Financial Details : Invalid Tax Deduction Status for selected Account Type.";			
			populateErrorTable(sErrMsg);
		}
		
	}
	else if(AcctType == "29")
	{
		if( TaxDeductionStatus != "5" ||  TaxDeductionStatus != "10" && document.all("chkRegisterOnly").checked == false)
		{
			sErrMsg =  "Financial Details : Invalid Tax Deduction Status for selected Account Type.";			
			populateErrorTable(sErrMsg);
		}
	}	
	else if(AcctType == "30")
	{
		
		if ( TaxDeductionStatus != "10"  && TaxDeductionStatus != "7"  && TaxDeductionStatus != "9" && TaxDeductionStatus != "5" && document.all("chkRegisterOnly").checked == false)
		{
			
			sErrMsg =  "Financial Details : Invalid Tax Deduction Status for selected Account Type.";			
			populateErrorTable(sErrMsg);
		}
		
	}
	else if(AcctType == "31")
	{
		if( TaxDeductionStatus != "5" &&  TaxDeductionStatus != "10" && document.all("chkRegisterOnly").checked == false)
		{
			sErrMsg =  "Financial Details : Invalid Tax Deduction Status for selected Account Type.";			
			populateErrorTable(sErrMsg);
		}
	}	 
	else if(AcctType == "32")
	{
		
		if ( TaxDeductionStatus != "10"  && TaxDeductionStatus != "7"  && TaxDeductionStatus != "9" && TaxDeductionStatus != "5" && document.all("chkRegisterOnly").checked == false)
		{
			
			sErrMsg =  "Financial Details : Invalid Tax Deduction Status for selected Account Type.";			
			populateErrorTable(sErrMsg);
		}
		
	}*/
	
	// END
	//Added on 03-08
	/*if(document.all("txtBankCode").value  != "")
	{
		//gggg
		if(document.all("txtBankCode").value.length != 9)
		{
			sErrMsg =  "Financial Details : Bank code Should be of nine digit";			
			populateErrorTable(sErrMsg);
		}
		
	}*/

	
	//-------------
	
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
				if(!retValCompare) 
					{
						sErrMsg = "POA  : To Effective date Must be grater than from Effective date";
						populateErrorTable(sErrMsg);					
					}
				}
		} 
	//----------
	
*/
	
	
	// all Requirements 
			
	
		if (document.all("lstAccntType").value.trim() == "")
			{
				sErrMsg = "General :Select A/c Type";
				populateErrorTable(sErrMsg);		  
			}
		if (document.all("lstAccntType").value.trim() == FI)
			{				
				// stmtr cycle code 
				if(document.all("lstStmtFreq").value == "" ) 	
				{
					sErrMsg = "Select Statement Frequency";
					populateErrorTable(sErrMsg);
								
				}		
			}
		
		if ((document.all("txtHldrCity").value.trim() == "") || (document.all("txtHldrAddress1").value.trim() == ""))  
		{			
			sErrMsg =  "General : Holder address incomplete ";
 			populateErrorTable(sErrMsg);
 					  			
		}
		else
		{		
			if ((document.all("txtHldrAddress1").value.trim() == ""))  
			{			
			    sErrMsg = "Correspondence Address : Building Details Required"
 				populateErrorTable(sErrMsg);
 			}
		/*	if ((document.all("txtHldrAddress2").value.trim() == ""))  
			{			
				sErrMsg =  "Correspondence Address : Street Details Incomplete ";
 				populateErrorTable(sErrMsg);
 			}
			if ((document.all("txtHldrAddress3").value.trim() == ""))  
			{			
				sErrMsg =  "Correspondence Address : Area/Locality Details Incomplete ";
 				populateErrorTable(sErrMsg);
 			}
 		*/
			if ((document.all("txtHldrCity").value.trim() == ""))  
			{			
			    sErrMsg = "Correspondence Address : City Required";
 				populateErrorTable(sErrMsg);
            }
            if (document.all("txtHldrCountry").value.toUpperCase() != "INDIA") {
                if ((document.all("txtState").value.trim() == "")) {
                    sErrMsg = "Correspondence Address : State Required"
                    populateErrorTable(sErrMsg);
                }
            }
            else {
                if ((document.all("ddlState").value.trim() == "Select")) {
                    sErrMsg = "Correspondence Address : State Required"
                    populateErrorTable(sErrMsg);
                }
            }
 			if ((document.all("txtHldrPIN").value.trim() == ""))  
			{			
				sErrMsg =  "Correspondence Address : Enter Pin No"
 				populateErrorTable(sErrMsg);
 			}
 			if ((document.all("txtHldrCountry").value.trim() == ""))  
			{			
				sErrMsg =  "Correspondence Address : Enter Country "
 				populateErrorTable(sErrMsg);
 			}
 		}
		//modified on 11-10 start
		/*if (document.all("txtHldrSuffx").value.toString() == "")
		{	
 				sErrMsg =  "General : Suffix Name required";
 				populateErrorTable(sErrMsg);
	 					  		
		}*/
		
		
		
		//get pin value
		var pin = 0;
		if(document.all("txtHldrPIN").value.trim() == "")
		{
			pin = 0;
		}
		else
		{
			pin = document.all("txtHldrPIN").value.trim();
		}
		if(pin == 0)
		{
			sErrMsg =  " Invalid Pin No for First Holder";
	 		populateErrorTable(sErrMsg);		 
		}
		
		if(document.all("ddlState").value == "")
		{
			sErrMsg =  "Invalid State for First Holder";
	 		populateErrorTable(sErrMsg);		 
		}
		
		if(document.all("txtHldrCountry").value == "")
		{
			sErrMsg =  "Invalid Country for First Holder";
	 		populateErrorTable(sErrMsg);		 
		}
		//end
		
		//added on 11-10-2006
		//new validations starttxtRegAltPhn
		if( document.all("txtHldrPriPhone").value.trim() != "" && document.all("txtHldrSecPhone").value.trim() != "" )
		{
			if(document.all("txtHldrPriPhone").value == document.all("txtHldrSecPhone").value)
			{
				sErrMsg =  "General Details : Primary and Alternate addresses cannot be same.";
				populateErrorTable(sErrMsg);	 
			}
		}
		if( document.all("txtNRILPhone").value.trim() != "" && document.all("txtNRILAltPhone").value.trim() != "" )
		{
			if(document.all("txtNRILPhone").value == document.all("txtNRILAltPhone").value)
			{
				sErrMsg =  "NRI Local Details: Primary and Alternate addresses cannot be same.";
				populateErrorTable(sErrMsg);	 
			}
		}
		if( document.all("txtRegPriPhn").value.trim() != "" && document.all("txtRegPriPhn").value.trim() != "" )
		{
			if(document.all("txtRegPriPhn").value == document.all("txtRegAltPhn").value)
			{
				sErrMsg =  "Registered Address : Primary and Alternate phone no cannot be same.";
				populateErrorTable(sErrMsg);	 
			}
		}
		if( document.all("txtNRIFPhone").value.trim() != "" && document.all("txtNRIFAltPhone").value.trim() != "" )
		{
			if(document.all("txtNRIFPhone").value == document.all("txtNRIFAltPhone").value)
			{
				sErrMsg =  "Foreign Details : Primary and Alternate phone no cannot be same.";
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
		
		/*if(document.all("txtCPIN").value.trim() != "" && document.getElementById("txtCPIN").value.length <6)
		{  
			sErrMsg = "Addresses: Permanent Address PIN field must be 6 digit.";
			populateErrorTable(sErrMsg);	   
		}*/
		/*
		if(document.all("txtRegPIN").value.trim() != "" && document.getElementById("txtRegPIN").value.length <6)
		{  
			sErrMsg = "Addresses: Registered Address PIN field must be 6 digit.";
			populateErrorTable(sErrMsg);	   
		}
		if(document.all("txtNRILPin").value.trim() != "" && document.getElementById("txtNRILPin").value.length <6)
		{  
			sErrMsg = "Addresses: Foreign Address PIN field must be 6 digit.";
			populateErrorTable(sErrMsg);	   
		}
		*/
		
		//new validations ends here				
		if (document.all("lstAccntType").value == FII)
		{					
			//nationality 
			if (document.all("lstHldrNationality").value < 1  )
			{
				sErrMsg = "General : Select Nationality ";
				populateErrorTable(sErrMsg);
									
			}	
			//sebi reg number
			//rbi ref number 
			/*
			if(document.all("txtHldrRBIRefNo").value.trim()== "" ) 	
			{
				sErrMsg = "RBI reference number required";
				populateErrorTable(sErrMsg);
							
			}						
			//rbi appdate
			if(document.all("txtHldrRBIAppDate").value.trim() == "dd/mm/yyyy" ) 					
			{
				sErrMsg = "RBI Approval Date required";
				populateErrorTable(sErrMsg);
							
			}
			*/			
			// stmtr cycle code 
			if(document.all("lstStmtFreq").value == "" ) 	
			{
				sErrMsg = "Select Statement Frequency";
				populateErrorTable(sErrMsg);
			}
		}
	//txtDivBankCode
	//txtBankCode
	//.length		
	// div bank if ecs is mandatory 	
	//alert(document.all("lstDivBankAcctType").value.trim());			
	//if (document.all("chkDivBankECS").checked )
	//{
	if (document.all("hdnClientId").value.length != 16)
	{
		if (document.all("txtDivBankName").value.trim() =="")
		{
			sErrMsg =  "Financial Details : Dividend Bank Details required ";
	 		populateErrorTable(sErrMsg);
		 			
		}		
		else if(document.all("txtDivBankAccntNo").value.trim() !="" || 
			document.all("txtDivBankName").value.trim() !="" ) 	
		{
			if (document.all("txtDivBankAccntNo").value.trim() =="" ||
			document.all("txtDivBankName").value.trim() ==""	||	
			document.all("lstDivBankAcctType").value.trim() =="-1")		
			{
				sErrMsg =  "Financial Details : Dividend Bank Details incomplete ";
				populateErrorTable(sErrMsg);
			}
		}
	}
	
	//Added on 03-08
	//if (document.all("chkDivBankECS").checked == true )
	//{
		if(document.all("txtDivBankCode").value  != "")
		{
			//gggg
			if(document.all("txtDivBankCode").value.length != 9)
			{
				sErrMsg =  "Dividend Details : Dividend Bank code Should be of nine digit";			
				populateErrorTable(sErrMsg);
			}
			
		}	
	//}	
	
	if(document.all("txtHldrPAN").value == "" || document.all("txtHldrPAN").value.length < 10)
		{
			sErrMsg =  "Financial Details : Invalid PAN for First Holder";
	 		populateErrorTable(sErrMsg);		 
	}

	if (document.getElementById("txtGSTINNo").value != "") {
	    if ((document.getElementById("txtGSTINNo").value).length != 15) {
	        sErrMsg = "Financial Details : GSTIN no should be of 15 digit";
	        populateErrorTable(sErrMsg);
	    }
	}

	
	// bank financial details 	
	//txtBankName
	//txtBankCode
	//txtBankAcctNo
	//lstBankAcctType
	//lstBankCurrency
	/*
	if(document.all("txtBankAcctNo").value.trim() !="" || 
		document.all("txtBankName").value.trim() !="" ) 	
		{
			
			if (document.all("txtBankAcctNo").value.trim() =="" ||
			document.all("txtBankName").value.trim() =="" )		
			{
				sErrMsg =  "Financial Details : Bank Details incomplete ";
				populateErrorTable(sErrMsg);
			}
			
		}
	*/
	
	/*if((document.all("txtBankAcctNo").value == "" && document.all("txtBankName").value !="" ) ||
	  (document.all("txtBankAcctNo").value != "" && document.all("txtBankName").value =="" ))
	  {
	  sErrMsg =  "Financial Details : Bank Details incomplete ";
      populateErrorTable(sErrMsg);
	  }*/
	// charges bank 	
	if(document.all("txtChrBankAccntNo").value.trim() !="" || 
		document.all("txtChrBankName").value.trim() !="" ||	
		document.all("lstChrBankAccntType").value != "-1" ||
		document.all("txtChrBankCode").value.trim() !="" 
		) 	
		{
			if (document.all("txtChrBankAccntNo").value.trim() =="" ||
			document.all("txtChrBankName").value.trim() =="" || 
			document.all("txtChrBankCode").value.trim() =="" || 
			document.all("lstChrBankAccntType").value ==  "-1")
			{		
				sErrMsg =  "Other Details : Charge Bank Details incomplete ";
	 			populateErrorTable(sErrMsg);
	 		}	 			 	
		} 
			
		// charges bank
		//Added on 03-08				
		if(document.all("txtChrBankMICR").value  != "")
		{
			//gggg
			if(document.all("txtChrBankMICR").value.length != 9)
			{
				sErrMsg =  "Charges Bank Details : MICR No Should be of nine digit";			
				populateErrorTable(sErrMsg);
			}
		
		}	
	
		if (document.all("lstAccntType").value.trim() == Corporate)
		{					
			if (document.all("lstHldrNationality").value < 1  )
			{
				sErrMsg = "General : Select Nationality ";
				populateErrorTable(sErrMsg);
									
			}					
			if(document.all("lstStmtFreq").value == "" ) 	
			{
				sErrMsg = "Select Statement Frequency";
				populateErrorTable(sErrMsg);
							
			}
		}		
		if (document.all("lstAccntType").value.trim() ==clearingHouse)
		 {
				if(document.all("lstStmtFreq").value < 1 ) 	
				{
					sErrMsg = "Select Statement Frequency";
					populateErrorTable(sErrMsg);
								
				}				
		}	
		if (document.all("lstAccntType").value.trim() == Mfund)
		{
			if (document.all("txtHldrDOB").value.trim()== "dd/mm/yyyy")
			{
				sErrMsg = "General : Date of inception required ";
				populateErrorTable(sErrMsg);
																			
			}	
			if (document.all("lstHldrNationality").value < 1  )
			{
				sErrMsg = "General : Select Nationality ";
				populateErrorTable(sErrMsg);
									
			}					
			if(document.all("lstStmtFreq").value < 1 ) 	
			{
				sErrMsg = "Select Statement Frequency";
				populateErrorTable(sErrMsg);
							
			}					
		}
		if (document.all("lstAccntType").value.trim() == Trust)
		{
			if (document.all("txtHldrDOB").value.trim()== "dd/mm/yyyy")
			{
				sErrMsg = "General : Date of inception required ";
				populateErrorTable(sErrMsg);
																			
			}
			if (document.all("lstHldrNationality").value < 1  )
			{
				sErrMsg = "General : Select Nationality ";
				populateErrorTable(sErrMsg);
									
			}					
			if(document.all("lstStmtFreq").value < 1  ) 	
			{
				sErrMsg = "Select Statement Frequency";
				populateErrorTable(sErrMsg);
							
			}										
		}		
		
		//alert(document.all("lstAccntType").value.trim() );
		//alert(document.all("lstAcctSubType").value.trim() );
		
		if (document.all("lstAccntType").value.trim() == 25 && document.all("lstAcctSubType").value.trim() == 22)
		{
			if(document.all("txtHldrRBIRefNo").value == "" ) 	
			{
				sErrMsg = "Financial : RBI reference number required";
				populateErrorTable(sErrMsg);
							
			}			
			if(document.all("txtHldrRBIAppDate").value.trim() == "dd/mm/yyyy" ) 					
			{
				sErrMsg = "Financial : RBI Approval Date required";
				populateErrorTable(sErrMsg);
							
			}			
		}						
		
		if (document.all("lstAccntType").value.trim() == Bank)
		{
			if (document.all("txtHldrDOB").value.trim()== "dd/mm/yyyy")
			{
				sErrMsg = "General : Date of inception required ";
				populateErrorTable(sErrMsg);
																			
			}
			if (document.all("lstHldrNationality").value < 1  )
			{
				sErrMsg = "General : Select Nationality ";
				populateErrorTable(sErrMsg);
									
			}					
			if(document.all("lstStmtFreq").value < 1 ) 	
			{
				sErrMsg = "Financial : Select Statement Frequency";
				populateErrorTable(sErrMsg);
							
			}			
			if(document.all("txtHldrRBIRefNo").value == "" ) 	
			{
				sErrMsg = "Financial : RBI reference number required";
				populateErrorTable(sErrMsg);
							
			}			
			if(document.all("txtHldrRBIAppDate").value.trim() == "dd/mm/yyyy" ) 					
			{
				sErrMsg = "Financial : RBI Approval Date required";
				populateErrorTable(sErrMsg);
							
			}			
		}
		
		if (document.all("lstAccntType").value.trim() == OtherDepositoryAccnt)
		{
			if(document.all("lstStmtFreq").value < 1 ) 	
			{
				sErrMsg = " Select Statement Frequency";
				populateErrorTable(sErrMsg);
							
			}
		}	
		
	  
	  
	/*if (document.all("hdnClientId").value.length != 16)
	{
		if ((document.all("lstHldrPriPhoneInd").value.trim() == "") && (document.all("txtHldrPriPhone").value.trim() != ""))
		{
			sErrMsg =  "General: Select Primary Phone Indicator";
 			populateErrorTable(sErrMsg);
		}
	}		*/
	
	if ((document.all("lstHldrPriPhoneInd").value.trim() != "") && (document.all("txtHldrPriPhone").value.trim() == ""))
	{
		sErrMsg =  "General: Enter Primary Phone No";
 		populateErrorTable(sErrMsg);
 			
    }

    if ((document.all("lstHldrPriPhoneInd").value.trim() != "") && (document.all("txtHldrPriPhone").value.trim() != "") && (document.all("txtISDCode").value.trim() == "") ) {
        sErrMsg = "General: Enter ISD Code for Primary Phone No";
        populateErrorTable(sErrMsg);

    }
	/*if ((document.all("lstHldrSecPhoneInd").value.trim() == "") && (document.all("txtHldrSecPhone").value.trim() != ""))
	{
		sErrMsg =  "General: Select Alternate Phone Indicator";
 		populateErrorTable(sErrMsg);
 			
	}		
	if ((document.all("lstHldrSecPhoneInd").value.trim() != "") && (document.all("txtHldrSecPhone").value.trim() == ""))
	{
		sErrMsg =  "General: Enter Alternate Phone Number";
 		populateErrorTable(sErrMsg);
	}*/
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
	
	if (document.all("hdnClientId").value.length != 16)
	{
		var cnt = document.getElementsByName("txtReference").length;
		if( cnt < 1 )
		{  
			sErrMsg =  "Signature : There Should be atleast 1 References specified.";
	 		populateErrorTable(sErrMsg);
		}
	}
	
	//Local Address Phone
	/*if (document.all("hdnClientId").value.length != 16)
	{
		if ((document.all("lstNRILPhnInd").value.trim() == "") && (document.all("txtNRILPhone").value.trim() != ""))
		{
			sErrMsg =  "Address Local: Select Primary Phone Indicator";
 			populateErrorTable(sErrMsg);
		}
	}*/
	
	//perm address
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
            if (document.all("txtCCountry").value.toUpperCase() != "INDIA") {
                if (document.all("txtNRICState").value.trim() == "") {
                    sErrMsg = "Permanent Address : State missing";
                    populateErrorTable(sErrMsg);
                }
            }
            else {
                if (document.all("ddlNRILState").value.trim() == "Select") {
                    sErrMsg = "Permanent Address : State missing";
                    populateErrorTable(sErrMsg);
                }
            }
			if( document.all("txtCCountry").value.trim() == "")  
			{
				sErrMsg =  "Permanent Address : Country missing";
				populateErrorTable(sErrMsg);		  			
			}
			if( document.all("txtCPIN").value.trim() == "")  
			{
				sErrMsg =  "Permanent Address : Pin missing";
				populateErrorTable(sErrMsg);		  			
			}
		}
	
	if ((document.all("lstNRILPhnInd").value.trim() != "") && (document.all("txtNRILPhone").value.trim() == ""))
	{
		sErrMsg =  "Address Local: Enter Primary Phone No";
 		populateErrorTable(sErrMsg);
 			
	}		
/*	if ((document.all("lstNRILAltPhnInd").value.trim() == "") && (document.all("txtNRILAltPhone").value.trim() != ""))
	{
		sErrMsg =  "Address Local: Select Alternate Phone Indicator";
 		populateErrorTable(sErrMsg);
 			
	}		
	if ((document.all("lstNRILAltPhnInd").value.trim() != "") && (document.all("txtNRILAltPhone").value.trim() == ""))
	{
		sErrMsg =  "Address Local: Enter Alternate Phone Number";
 		populateErrorTable(sErrMsg);
	}*/
	
	//Forign Address Phone
/*	if (document.all("hdnClientId").value.length != 16)
	{
		if ((document.all("lstNRIFPhoneInd").value.trim() == "") && (document.all("txtNRIFPhone").value.trim() != ""))
		{
			sErrMsg =  "Address Foreign: Select Primary Phone Indicator";
 			populateErrorTable(sErrMsg);
		}
	}		
	
	if ((document.all("lstNRIFPhoneInd").value.trim() != "") && (document.all("txtNRIFPhone").value.trim() == ""))
	{
		sErrMsg =  "Address Foreign: Enter Primary Phone No";
 		populateErrorTable(sErrMsg);
 			
	}		*/
	/*if ((document.all("lstNRIFAltPhoneInd").value.trim() == "") && (document.all("txtNRIFAltPhone").value.trim() != ""))
	{
		sErrMsg =  "Address Foreign: Select Alternate Phone Indicator";
 		populateErrorTable(sErrMsg);
 			
	}		
	if ((document.all("lstNRIFAltPhoneInd").value.trim() != "") && (document.all("txtNRIFAltPhone").value.trim() == ""))
	{
		sErrMsg =  "Address Foreign: Enter Alternate Phone Number";
 		populateErrorTable(sErrMsg);
	}*/

	//Register Address
/*	if (document.all("hdnClientId").value.length != 16)
	{
		if ((document.all("lstRegPriPhInd").value.trim() == "") && (document.all("txtRegPriPhn").value.trim() != ""))
		{
			sErrMsg =  "Address Register: Select Primary Phone Indicator";
 			populateErrorTable(sErrMsg);
		}
	}		
	
	if ((document.all("lstRegPriPhInd").value.trim() != "") && (document.all("txtRegPriPhn").value.trim() == ""))
	{
		sErrMsg =  "Address Register: Enter Primary Phone No";
 		populateErrorTable(sErrMsg);
 			
	}		*/
/*	if ((document.all("lstRegAltPhInd").value.trim() == "") && (document.all("txtRegAltPhn").value.trim() != ""))
	{
		sErrMsg =  "Address Register: Select Alternate Phone Indicator";
 		populateErrorTable(sErrMsg);
 			
	}		
	if ((document.all("lstRegAltPhInd").value.trim() != "") && (document.all("txtRegAltPhn").value.trim() == ""))
	{
		sErrMsg =  "Address Register: Enter Alternate Phone Number";
 		populateErrorTable(sErrMsg);
	}*/
	// make date of inception mandetory
	
	  
	  if (document.all("txtHldrDOB").value != "dd/mm/yyyy")
	  {
			var BusinessDate = window.parent.frames("Header").document.all('lblCDSLBusinessDate').innerText;
			var ExecutionDate = document.all("txtHldrDOB").value;
			if((isDate(ExecutionDate,"dd-MM-yyyy")) || (isDate(ExecutionDate,"dd/MM/yyyy")))
			{
				var retValCompare = compareDates(ExecutionDate,BusinessDate);
				if(!retValCompare)
				{
					sErrMsg = "General :DOI must be less or equal to Business Date.";
					populateErrorTable(sErrMsg);
					
				}
			}
			else
			{
				sErrMsg = "General :Applicant DOI incorrect format";
				populateErrorTable(sErrMsg);
				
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
		 	if ((RefNo.item(i).value)*1 == "0" )
	 		{
                sErrMsg =  "Signature :  Reference can not be zero. " ;
	 			populateErrorTable(sErrMsg);	 		
	 			break;			
	 		}	 					
	 	}	 
	}	
    //   if (document.getElementsByName("txtSignatoryMidname").length != 0 )
    //{
    //	var SignatoryMidName; 
    //       SignatoryMidName = document.getElementsByName("txtSignatoryMidname");
    //	var count = document.getElementsByName("txtReference").length
    //	for(var i=0 ; i < count ;i++ )
    //	{ 			 				 				 			
    //           if (SignatoryMidName.item(i).value== "" )
    // 		{
    // 			sErrMsg =  "Signatory :  MidName missing " ;
    // 			populateErrorTable(sErrMsg);	 		
    // 			break;			
    // 		}	 					
    //	}	 
    //   }	

    if (document.getElementsByName("txtSignatoryLastname").length != 0) {
        var SignatoryLastName;
        SignatoryLastName = document.getElementsByName("txtSignatoryLastname");
        var count = document.getElementsByName("txtReference").length
        for (var i = 0; i < count; i++) {
            if (SignatoryLastName.item(i).value == "") {
                sErrMsg = "Signatory : Last Name missing ";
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
//POA Details	
if(document.getElementsByName("lstPoaType").length == "0" )	
{		
	var sAcctSubType = document.all("lstAcctSubType").value ;
	if( sAcctSubType == "43" || sAcctSubType == "53" || sAcctSubType == "55")
	{
		sErrMsg =  "Signatories :  POA registration is mandatory for this type of account.";
		populateErrorTable(sErrMsg);		 	 
	}
}
// Validation For Holder selection.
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
	}	 
}
// POA Type Selection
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
// Validate POA ID.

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
	//POA Validations
	var POAEffectiveFromDates = document.getElementsByName("txtEffectiveFrom");
	var POAEffectiveToDates = document.getElementsByName("txtEffectiveTo");



    
	
	if(POAEffectiveFromDates.length > 0 && POAEffectiveToDates.length > 0)
	{
		for(i=0; i < POAEffectiveFromDates.length; i++)
		{
			var POAEffectiveFromDate =  POAEffectiveFromDates[i].value;
			var POAEffectiveToDate =  POAEffectiveToDates[i].value;
			
			if(POAEffectiveFromDate == "dd/mm/yyyy" && POAEffectiveToDate != "dd/mm/yyyy")
			{
				sErrMsg = "Signatories :Cannot enter POA Effective To date without From date on Line No " + (i+1);
				populateErrorTable(sErrMsg);		  
			}
					
			if(POAEffectiveFromDate != "dd/mm/yyyy")
			{
				if(!isDate(POAEffectiveFromDate,"dd/MM/yyyy"))
				{
					sErrMsg = "Signatories :POA Effective From date on Line No " + (i+1) + " is invalid";
					populateErrorTable(sErrMsg);		  
				}
			}
			if(POAEffectiveToDate != "dd/mm/yyyy")
			{
				if(!isDate(POAEffectiveToDate,"dd/MM/yyyy"))
				{
					sErrMsg = "Signatories :POA Effective To date on Line No " + (i+1) + " is invalid";
					populateErrorTable(sErrMsg);		  
				}
			}
			if(POAEffectiveFromDate != "dd/mm/yyyy" && POAEffectiveToDate != "dd/mm/yyyy")
			{
				if(isDate(POAEffectiveFromDate,"dd/MM/yyyy") && isDate(POAEffectiveToDate,"dd/MM/yyyy"))
				{
					if(!compareDates(POAEffectiveFromDate,POAEffectiveToDate))
					{
						sErrMsg = "Signatories  : POA Effective From date cannot be greater than POA Effective To date for Line No : " + (i+1);
						populateErrorTable(sErrMsg);					
					}
				}
			}
		}
	} 
}	
//added by kiran for ucc validation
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
            sErrMsg = "Signatories :Segmentcode missing ";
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


    //

// Validate UserText1.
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
   //validation for estatement
	if ((document.all("ChkEStatement").checked == true) && (document.all("txtHldrEmail").value == "")) {
	    sErrMsg = "Other Details: Please Enter first holder Email to Subscribe for E-Statement. ";
	    populateErrorTable(sErrMsg);
	}
	//Add validation to validate trading id length should not be greadter than key value set in table
	if(document.all("txtTradingId").value!="")
	{
		var sTradingIdLen = getKeyValueSetting('TRADING_ID_LENGTH','CDSL') ;
		if (document.all("txtTradingId").value.length > sTradingIdLen )
		{
			sErrMsg="Other Details:Trading Id should not be greater than " + sTradingIdLen + " digits";
			populateErrorTable(sErrMsg);
		}
	}
	}
if (sErrMsg != "")	 			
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
		//if(document.all("txtChrBankAccntNo").value !=  "" )
		//{
			var AcctType = document.all("lstChrBankAccntType").value;
			strBankAcctCSV = document.all("hdnSelectedItem").value + "," + document.all("txtChrBankAccntNo").value + "," + AcctType +  "," + document.all("txtChrBankCode").value;
			
			var PANDetails		= document.all("txtHldrPAN").value.trim() + "," + document.all("txtSecHldrPAN").value.trim() + "," + document.all("txtTrdHldrPAN").value.trim();
			var FirstHldrName   = document.all("txtHldrName").value.trim() + " " + document.all("txtHldrMiddleName").value.trim() + " " + document.all("txtHldrLastName").value.trim();
			var SecondHldrName  = document.all("txtSecHldrName").value.trim() + " " + document.all("txtSecHldrMidName").value.trim() + " " + document.all("txtSecHldrLstName").value.trim();
			var ThirdHldrName	= document.all("txtTrdHldrName").value.trim() + " " + document.all("txtTrdHldrMidName").value.trim() + " " + document.all("txtTrdHldrLstName").value.trim();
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
	if((document.all("lstHldrPriPhoneInd").value == "M")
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
 