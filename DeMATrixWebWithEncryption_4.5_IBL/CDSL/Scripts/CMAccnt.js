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
		case "NUMBER":
			if ((event.keyCode >= 48 && event.keyCode <= 57) || event.keyCode == 46 )
			{// valid input char
			
			} 
			else
			{// invalid character
				event.keyCode = 0; 
			}
		break;
		case "STRING":
			// to upper 			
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

function addhandlers(f)
{
	ErrorHandlerPageName = "CDSL/Scripts/CLI_CMAcct.js";
	ErrorHandlerFunctionName = "addhandlers";

    for(var i = 0; i < f.length; i++)
    {
         var e = f[i];      
         if(e.tagName.toUpperCase() != "INPUT")
         {
			continue;
         }
         switch(e.name)
         {
			case  "txtRelId" :
				 case"txtFZIP" :  				 
				 case"txtCPIN" :   				 
				 case"txtLPIN" :				 				 
				 case "txtNGZIP" :
				 case "txtBnkPIN" :
				 case "txtPDFees" :
				 case "txtPDDepositAmt" :							
				 case "txtPDCash" :
				 case "txtPDChequeAmount" :
				 e.onkeypress = new Function ("eventHandler('NUMBER','');") ;
				 break;
			case "txtRBIApprovalDate" :							
				 e.onkeydown = new Function("date_onkeydown();");						 				 
				 break;
			case "txtLFax"   :
			case "txtCPhone" :
			case "txtFPhone" : 
			case "txtLPhone" :
			case "txtFFax"   :   
			{				
				var genericMask  = "!#$%^&*\\';:{}<>?+=|/\"";          
				e.onkeypress = new Function ("eventHandler('PHONE','');") ;
				break ;
			}

			case "txtEmail" :
			{	
				var genericMask  = "!#$%^&*\\'{}<>?+=|/\"";            
				e.onkeypress = new Function ("eventHandler('EMAIL','"+genericMask +"');") ;							
				break;			         
			}
						
			default:
			{	
				var genericMask  = "!@#$%~^&*_\\'{}<>?+=|/\"";            
				e.onkeypress = new Function ("eventHandler('STRING','"+genericMask +"');") ;							
				break;			         
			}
         }          
      }              
	return true ;
      
}
// Activate our form by adding all possible event handlers!
function validateEntryForm()
 {      
 	ErrorHandlerPageName = "CDSL/Scripts/CLI_CMAcct.js";
	ErrorHandlerFunctionName = "valildateEntryForm";
    
	var sErrMsg="NO_ERR";	
	clearErrorTable();	
	
//1 MINIMUM REQUIRED FIELDS 
//---------------------------------------
		// Client's name 
		if (document.all("txtName").value.toString() == "")
		{				
	 		sErrMsg =  "General : Name required";
	 		populateErrorTable(sErrMsg);		 
	 	}	 		
	 	// Short Name 	 			
	 	if (document.all("txtShortName").value.toString() == "")
	 	{				
	 		sErrMsg =  "General : Short name required ";
	 		populateErrorTable(sErrMsg);		 
	 	}	 		
	 	//General : Account type , Account sub-type 
	 	if (document.all("lstAccntType").value.toString() == "" 
	 		|| document.all("lstAcctSubType").value.toString() == "" )
	 	{				
	 		sErrMsg =  "General : Account type not selected";
	 		populateErrorTable(sErrMsg);		 
	 	}
	 	
	 	if (document.all("txtBranchCode").value.toString() == "" )
	 	{
	 		sErrMsg =  "General : Branch is required";
	 		populateErrorTable(sErrMsg);		 
	 	
	 	}	
	
//2 CHECK FIELD FORMATS & RULES
//--------------------------------------		
	//Payment details 	 			 		
	fees = 0;
	deposit = 0 ;
	chequeAmount = 0;
	cashAmount = 0;	
	fees = document.all("txtPDFees").value;
	deposit = document.all("txtPDDepositAmt").value ;
	chequeAmount = document.all("txtPDChequeAmount").value;
	if (document.all("txtPDCash").value == "")
	cashAmount = 0;			 			 			 			 			 
	else 
	cashAmount = document.all("txtPDCash").value;			 			 			 			 			 	
	if ((fees*1 + deposit*1 ) != (chequeAmount*1 + cashAmount*1 ))
	{			 
	sErrMsg = "Payment Details :  Payment mismatch ";
	populateErrorTable(sErrMsg);		 
	}				
	
	// signatory table 	
	var cnt = document.getElementsByName("txtReference").length;
	//alert("cnt: "+cnt);
	if( cnt <2 )
	{  
	 	sErrMsg =  "Signatory : There Should be atleast 2 References specified.";
	 	populateErrorTable(sErrMsg);
	}
	if (cnt > 10)
	{
	 	sErrMsg =  "Signatory : Cannot enter more than 10 References.";
	 	populateErrorTable(sErrMsg);
	}
	
	if (document.getElementsByName("txtReference").length != 0 )	 			
	{	 			
		var Reference;	  				
		Reference = document.getElementsByName("txtReference");
		var count = document.getElementsByName("txtReference").length		
		for(var i=0 ; i < count ;i++ )
		{ 			 			 			
	 		if (Reference.item(i).value== "")
	 		{
	 			sErrMsg =  "Signatory : Reference missing ";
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
	 				sErrMsg =  "Signatory :  Name missing " ;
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
	 				sErrMsg =  "Signatory : Category not mentioned ";
	 				populateErrorTable(sErrMsg);	
	 				break; 					
	 				}
	 		}	 	 			
	 	}
		
		
//3 FORM IS NOT REGISTER ONLY ,REQUIRED FIELDS 
//------------------------------------------------
if (! document.all("chkRegisterOnly").checked ) 	 		
	{	 			
	 //Addresses 					 				
	 if (document.all("txtLAddress1").value.toString() == "" 
	 	||document.all("txtLPIN").value.toString() == ""  )
	 	{				
	 		sErrMsg =  "Address : Local Address Required PIN /ADDRESS fields";
	 		populateErrorTable(sErrMsg);		 
	 	}	 				 			 		
	 	// Financial details 
	 if (document.all("txtBnkAccntNo").value.toString() == "")
	 {				
	 	sErrMsg =  "Financial : Bank account number required";
	 	populateErrorTable(sErrMsg);		 
	 }	 				 			
	 if (document.all("txtBnkAddress").value.toString() == "")
	 {				
	 	sErrMsg =  "Financial : Bank Address1 required";
	 	populateErrorTable(sErrMsg);		 
	  }	 				 			
	 if (document.all("txtBnkPIN").value.toString() == "")
	 {				
	 	sErrMsg =  "Financial : Bank Address PIN required";
	 	populateErrorTable(sErrMsg);		 
	  }	 		 			
	 if (document.all("lstBnkAccntType").value.toString() == "")
	 {				
	 	sErrMsg =  "Financial : Bank account type  required";
	 	populateErrorTable(sErrMsg);		 
	 }	 		 				
	 
	 var sdate = document.all("txtRBIApprovalDate").value.toString();	 			
	 if ( sdate != "dd/mm/yyyy" ){	 			
			if (isDate(sdate)==0)
			{	 				 			
	 		sErrMsg = "Financial :  RBI Approval date format ";
	 		populateErrorTable(sErrMsg);		 
	 		}
	 	}
	 	else 
	 	{
	 		sErrMsg = "Financial :  RBI Approval date Required";
	 		populateErrorTable(sErrMsg);		 
	 	}	 			
	 	
	}	
	//Added on 03-08
	if(document.all("txtBankCode").value  != "")
	{
		//gggg
		if(document.all("txtBankCode").value.length != 9)
		{
			sErrMsg =  "Financial Details : Bank code Should be of nine digit";			
			populateErrorTable(sErrMsg);
		}
		
	}	

	//Dividend bank
	//Added on 03-08
	if(document.all("txtDivBankCode").value  != "")
	{
		//gggg
		if(document.all("txtDivBankCode").value.length != 9)
		{
			sErrMsg =  "Dividend Details : Dividend Bank code Should be of nine digit";			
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
		
	//checkDocuments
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
			    return false;
			}
		}	 					
	 	// check if error return false 						 			
		if (sErrMsg != "NO_ERR" ){	 			
	 		return (false);	 					
			}			
		else{
			return (true);
		}			

}