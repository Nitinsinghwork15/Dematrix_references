var BENE_TYPE_NRI = 4;
var BENE_TYPE_FN = 7;

// Function adds a bunch of event handlers to every element in a form.
// It doesn't bother checking to see if the element supports the event handler,
// it just adds them all.  Note that the event handlers 
///Handler classifies each document 
///element in  STRING , NUMERIC  & DATE FIELD
function eventHandler(type, maskChars)
{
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
	}
	
	return;
}
function mask(maskArray)
{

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
			e.name == "txtAcctOpeningDate" )			{        
				//e.onkeypress = new Function ("eventHandler('DATE','')") ;		
				e.onkeydown = new Function("date_onkeydown();");		
				
				continue;
				
			}        
        // numbers         
        else if (e.name == "txtRelId" ||
				 e.name == "txtFZIP"  ||
				 e.name == "txtCPIN"   ||				 
				 e.name == "txtLPIN"   ||
				 e.name == "txtNGZIP"  ||
				 e.name == "txtBnkPIN" ||
				 e.name == "txtPDFees" ||
				 e.name == "txtPDDepositAmt" ||							
				 e.name == "txtPDCash" ||
				 e.name == "txtPDChequeAmount" 			 
				  )
        {        
			e.onkeypress = new Function ("eventHandler('NUMBER','')") ;	
			continue;
        }  
        else if( e.name == "txtFPhone" ||
				 e.name == "txtLFax"   ||
				 e.name == "txtLPhone" ||				 
				 e.name == "txtCPhone" ||
				 e.name == "txtFFax"   )
        {
			var genericMask  = "!#$%^&*\\';:{}<>?+=|/\"";            
        	e.onkeypress = new Function ("eventHandler('PHONE','"+genericMask +"');") ;        	
			continue;
        }       
        
        else if(e.name == "txtEmail")
        {
			var genericMask  = "!#$%^&*\\'{}<>?+=|/\"";            
			e.onkeypress = new Function ("eventHandler('STRING','"+genericMask +"');") ;
			continue;
        }       
        else
        {
			var genericMask  = "!@#$%^&*_\\'{}<>?+=|/\"";            
			e.onkeypress = new Function ("eventHandler('STRING','"+genericMask +"');") ;
			continue;
        } 
      }               
		 return true ;
      
}
// Activate our form by adding all possible event handlers!
function validateEntryForm()
 {          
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
	if ((fees*1 + deposit*1) != (chequeAmount*1 + cashAmount*1))
	{			 
	sErrMsg = "Payment Details :  Payment mismatch ";
	populateErrorTable(sErrMsg);		 
	}	

//2. If type is NRI or Foreign National check for credentials 
if(document.all("lstAccntType").value == BENE_TYPE_NRI || document.all("lstAccntType").value == BENE_TYPE_FN )
{	 
	// RBI reference number  
	if (document.all("txtRBIRefNo").value.toString() == "")
	{				
	 	sErrMsg =  "Financial : RBI reference number required ";
	 	populateErrorTable(sErrMsg);		 
	}	 			
	//RBI approval 
	if (document.all("txtRBIApprovalDate").value.toString() == "dd/mm/yyyy" )
	{
		sErrMsg = "Financial :  RBI Approval date Required ";
	 	populateErrorTable(sErrMsg);		 
	}
	//Foreign address 
	if (document.all("txtFAddress1").value.toString() == "")
	{				
	 	sErrMsg =  "Address : NRI Address required ";
	 	populateErrorTable(sErrMsg);		 
	}	 					
}

// RBI approval date  format 	
	var sdate = document.all("txtRBIApprovalDate").value.toString();	 			
	if ( sdate != "dd/mm/yyyy" )
	{	 			
		if (isDate(sdate)==0)
		{	 				 			
	 		sErrMsg = "Financial :  RBI Approval date format";
	 		populateErrorTable(sErrMsg);		 
	 	}
	}
		
			
//Nominee 
if(document.all("optNominee").checked )
	{
	 	//Minor nominee	 	
	 	if(document.all("chkMinor").checked )
	 	{	 					 				
	 		var sDate ;
	 		sDate = document.all("txtNomineeDOB").value.toString();
	 		if (sDate == "dd/mm/yyyy" )
	 		{						 						 		
	 			sErrMsg =  "Nominee : DOB Required ";
	 			populateErrorTable(sErrMsg);		 	 			
	 		}else if (isDate(sDate)==0)
			{					
	 			sErrMsg = "Nominee :  Date Of Birth format";
	 			populateErrorTable(sErrMsg);		 	 		 		
	 		}
	 	}
	}		
//Guardian 
if ( document.all("optGuardian").checked )
{
	var sDate ;
	 		sDate = document.all("txtHolderDOB").value.toString();
	 		if (sDate != "dd/mm/yyyy" )
	 		{						 						 		
	 			if (isDate(sDate)==0)
					{					
	 					sErrMsg = "Nominee :  Date format , Holder Date";
	 					populateErrorTable(sErrMsg);		 	 		 		
	 				}
	 		}

}

//signatory table 		 				 			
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
// form applicant is not for registration validate all the details 	
if (! document.all("chkRegisterOnly").checked ) 	 		
{
	//General form validation 	 				 				 				 				 			
	//General : Occupation 
	if (document.all("lstOccupation").value.toString() == "")
	{				
	 	sErrMsg =  "General : Occupation required ";
	 	populateErrorTable(sErrMsg);		 
	}	 				 			 			
	//-------------------------------------------------------------
	//Addresses 					 			
	//Addresses : Address1	 			
	if (document.all("txtLAddress1").value.toString() == "" 
	||document.all("txtLPIN").value.toString() == ""  )
	{				
	 	sErrMsg =  "Address : Local Address Required PIN /ADDRESS fields";
	 	populateErrorTable(sErrMsg);		 
	}	 	
			 				 			
	//-------------------------------------------------------------	 				
	 
	if (! document.all("optNone").checked )
	{
	 	//Name
	 	if (document.all("txtNGName").value.toString() == "")
	 	{					 				
	 		sErrMsg =  "Nominee/guardian : Name required ";
	 		populateErrorTable(sErrMsg);		 
	 	}	 	 			
	 	//Relation 
	 	if (document.all("lstRelation").value.toString() == "" ||
	 		document.all("lstRelation").value.toString() == "-1" )
	 	{					 				
	 		sErrMsg =  "Nominee/guardian : Relation required ";
	 		populateErrorTable(sErrMsg);		 
	 	}	 	 			
	 	//Address
	 	if (document.all("txtNGAddress1").value.toString() == "" )
	 	{					 				
	 		sErrMsg =  "Nominee/guardian : Address required ";
	 		populateErrorTable(sErrMsg);		 
	 	}
	}	 					 			
	// Financial details 
	if (document.all("txtBnkAccntNo").value.toString() == ""){				
	sErrMsg =  "Financial : Bank account number required";
	populateErrorTable(sErrMsg);		 
	}	 				 			
	if (document.all("txtBnkAddress").value.toString() == ""){				
	sErrMsg =  "Financial : Bank Address1 required";
	populateErrorTable(sErrMsg);		 
	}	 				 			
	if (document.all("txtBnkPIN").value.toString() == ""){				
	sErrMsg =  "Financial : Bank Address PIN required";
	populateErrorTable(sErrMsg);		 
	}	 				 			
	if (document.all("lstBnkAccntType").value.toString() == ""){				
	sErrMsg =  "Financial : Bank account type  required";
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