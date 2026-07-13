var BENE_TYPE_NRI = 4;
var BENE_TYPE_FN = 7;

// Function adds a bunch of event handlers to every element in a form.
// It doesn't bother checking to see if the element supports the event handler,
// it just adds them all.  Note that the event handlers 
///Handler classifies each document 
///element in  STRING , NUMERIC  & DATE FIELD
function eventHandler(type, maskChars)
{
	ErrorHandlerPageName = "NSDL/Scripts/CMAccnt.js";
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
				if (maskChars.length > 0) 
					mask(maskChars)	;			
			} 
			else
			{// invalid character
				event.keyCode = 0; 
			}
		break;
		case "EMAIL":
			// to upper 						
			if (maskChars.length > 0) 
			mask(maskChars)	;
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
		case "PAN":
			var ele = event.srcElement;
			if (event.keyCode >= 97 && event.keyCode <= 123)
			{
				event.keyCode = event.keyCode - 97  + 65;				
			}	
			
			if(event.keyCode < 48 || event.keyCode > 57)	
			{
				if(event.keyCode < 65 || event.keyCode > 90)	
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
	ErrorHandlerPageName = "NSDL/Scripts/CMAccnt.js";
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


function ValidateName(sName)
{
	ErrorHandlerPageName = "NSDL/Scripts/CMAccnt.js";
	ErrorHandlerFunctionName = "ValidateName";

	var str = 1;
	sName=sName.replace(" ","0");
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

function ValidateEmailId(Ctrl,sEmailId)
{
	ErrorHandlerPageName = "NSDL/Scripts/CMAccnt.js";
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
		(sEmailId.indexOf("__") >= 0) ||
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
	ErrorHandlerPageName = "NSDL/Scripts/CMAccnt.js";
	ErrorHandlerFunctionName = "addhandlers";

    for(var i = 0; i < f.length; i++)
    {
         var e = f[i];      
         if(e.tagName.toUpperCase() != "INPUT" && e.tagName.toUpperCase() != "TEXTAREA")
         {
			continue;
         }
         switch(e.name)
         {
			case  "txtPDFees" :
				 case "txtPDDepositAmt" :							
				 case "txtPDCash" :
				 case "txtPDChequeAmount" :
				 case "txtAadharIdFirstHolder" :
				 e.onkeypress = new Function ("eventHandler('NUMBER','');") ;
				 break;
			case  "txtITPANo" :
			case  "txtITPANo1" :
				 case "txtSecPAN" :							
				 case "txtTrdPAN" :
				 e.onkeypress = new Function ("eventHandler('PAN','');") ;
				 break;
             case "txtGSTIN" :
				     e.onkeypress = new Function("eventHandler('GSTIN','')");
				     break;
				 
			 case "txtGroupID" :
				 case "txtRelId" :
				 case "txtBranchCode" :
				 case "txtFZIP" :  				 
				 case "txtCPIN" :   				 
				 case "txtLPIN" :				 				 
				 case "txtNGZIP" :
				 case "txtBnkPIN" :
				 case "txtCMICR" :
				 case "txtBnkMICR" :	
				 case "hdnGroupId" :
				 case "txtPoaId" :
				 var genericMask  = ".";            
				 e.onkeypress = new Function ("eventHandler('NUMBER','.');") ;											 
				break; 
			case "txtRBIApprovalDate" :	
            case "txtSIExecDate":	
            case "txtNetWorthDt":
            case "txtDtInception":
				 e.onkeydown = new Function("date_onkeydown();");						 				 
				 break;
			case "txtLFax"   :
			case "txtCPhone" :
			case "txtFPhone" : 
			case "txtLPhone" :
			case "txtFFax"   :   
			{				
				var genericMask  = "\\\\!#$%^&*\\';:{}<>[]?+=|\"";          
				e.onkeypress = new Function ("eventHandler('PHONE','"+genericMask+"');") ;
				break ;
			}

			case "txtEmail" :
			{	
				var genericMask  = " !#$%^&*\\'{}<>?+=[]-|/\"";            
				e.onkeypress = new Function ("eventHandler('EMAIL','"+genericMask +"');") ;		
				e.onblur = new Function ("ValidateEmailId(document.all('txtEmail'),document.all('txtEmail').value)");					
				break;			         
			}
			case "txtShortName" : 
			{
				var genericMask  = "!@#$%^&*_\\'{}\\\\<>[]?+=|\"";            
				e.onkeypress = new Function ("eventHandler('STRING','"+genericMask +"');") ;							
				break;			
			}
			case "txtCMBPID" :
			{
				var genericMask  = "!@#$%^&*_\\'{}\\\\<>[]-?+=|\"";            
				e.onkeypress = new Function ("eventHandler('STRING','"+genericMask +"');") ;
				break;
			}	
			
			case  "txtBnkAddress"  :
			case  "txtBnkAddress2"  :
			case  "txtBnkAddress3"  :
			case  "txtBnkAddress4"  :
			case  "txtCAddress1" :
			case  "txtCAddress2" :
			case  "txtCAddress3" :
			case  "txtLAddress1" :
			case  "txtLAddress2" :
			case  "txtLAddress3" :
			case  "txtLAddress4" :
			{
			    var genericMask  ="!#$%&;:~*\{}\\>=";           
				e.onkeypress = new Function ("eventHandler('STRING','"+genericMask +"');") ;
				break;
			} 	
			
			case "txtPMLARemarks" :
			{	
					var genericMask  = "!@#$%^&*_\\'{}\\\<>[]?+=|\"";            
					e.onkeypress = new Function ("eventHandler('STRING','"+genericMask +"');") ;
										
					break;			
			}
        
			case "txtCBankAcctNumber" : 
			{
				var genericMask  ="`!#$%&;:~*^()+/_-[]\{}\\<>,.=?@";
				e.onkeypress = new Function ("eventHandler('STRING','"+(genericMask + '"') +"');") ;							
				break;	
			}
			case "txtReference"	:
			{
				if(document.all("hdnDPMVersion").value == "12.0")
				{
					var genericMask  = "!*@{}.[]:-#$%^";            
					e.onkeypress = new Function ("eventHandler('NUMBER','"+genericMask +"');") ;
					continue;
					
				}
				else
				{
					var genericMask  = "!*@{}[]:-#$%^";
					e.onkeypress = new Function ("eventHandler('STRING','"+genericMask +"');") ;
					continue;
				}
			}								
			default:
			{	
				var genericMask  = "!@#$%^&*_\\'{}<>?+=|[]-/\"";            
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
 	ErrorHandlerPageName = "NSDL/Scripts/CMAccnt.js";
	ErrorHandlerFunctionName = "validateEntryForm";
    
	var sErrMsg="";	
	clearErrorTable();		
	
//1 MINIMUM REQUIRED FIELDS 
//---------------------------------------
		if (document.all("txtName").value.toString().trim() == "" )
	 	{
	 		sErrMsg =  "General : Name required";
	 		populateErrorTable(sErrMsg);	 	 	
	 	}	
	 	
	 	if (document.all("txtBranchCode").value.toString() == "" )
	 	{
	 		sErrMsg =  "General : Branch required";
	 		populateErrorTable(sErrMsg);	 
	 	
	 	}	
	 	// Short Name 	 			
	 	if (document.all("txtShortName").value.toString() == "")
	 	{				
	 		sErrMsg =  "General : Short name required ";
	 		populateErrorTable(sErrMsg);		 
	 	}
	 	
	 	if(((document.all("txtITPANo").value == "") || (document.all("txtITPANo").value.length != 10)))
	{
			sErrMsg =  "Financial : Invalid PAN No";
	 		populateErrorTable(sErrMsg);		 
	}
	else
	{
		var i = 0;
		var isValid = 1;
		var strPan = document.all("txtITPANo").value.toString().trim();
		var strPan1 = strPan.substring(0,5);
		var strPan2 = strPan.substring(5,9);
		var strPan3 = strPan.substring(9);
				
		for(i=0;i < strPan1.length; i++)
		{
			if(strPan1.toUpperCase().charCodeAt(i) < 65 || strPan1.toUpperCase().charCodeAt(i) > 91)
			{
				isValid = 0;
				break;
			}
		}
		for(i = 0; i < strPan2.length; i++)
		{
			if(isNaN(strPan2.charAt(i)))
			{
				isValid = 0;
				break;
			}
		}
		if(strPan3.toUpperCase().charCodeAt(0) < 65 || strPan1.toUpperCase().charCodeAt(0) > 91)
		{
			isValid = 0;
		}
		
		if(isValid == 0)
		{
			sErrMsg =  "Financial : Invalid PAN No";
	 		populateErrorTable(sErrMsg);		 
		}	
	}
          // Name -: Nauman shaikh| 22/08/2025|CIRCULAR-7.94
          if (document.all("ddlPan_Flag").value.toString() == "N") {
              sErrMsg = "Financial : Account opening is not permitted for the selected PAN flag as per DPM version 7.94 guidelines. Please verify the PAN status and try again.";
              populateErrorTable(sErrMsg);
          }
       // Name -: Nauman shaikh| 22/08/2025|CIRCULAR-7.94 end
	if (! document.all("chkRegisterOnly").checked ) 	 		
	{		 		
	 	if (document.all("hdnInwardMandetory").value.toString() == "Y")
		{
			if(document.all("txtARN").value=="")
			{			
				sErrMsg =  "General : Document Inward Id required.";
				populateErrorTable(sErrMsg);
			}		 
		}	 	
	 	//General : Account type , Account sub-type 
	 	if (document.all("lstAccntType").value.toString() == "" 
	 		|| document.all("lstAcctSubType").value.toString() == "" )
	 	{				
	 		sErrMsg =  "General : Account type Required";
	 		populateErrorTable(sErrMsg);		 
	 	}	 	
	 	
	 	
		if(document.all("chkBSDA").checked && document.all("txtFstMobileNo").value == "")
		{
			var sErrMsg = "General : Mobile number is mandatory for BSDA clients."
			populateErrorTable(sErrMsg);
		}
		
		if(document.all("chkBSDA").checked && !document.all("chkFstSMSFlag").checked)
		{
			var sErrMsg = "General : SMS flag is mandatory for BSDA clients."
			populateErrorTable(sErrMsg);
		}

        if (document.all("ddlGIncomeRange").value.toString() == 0) {
            sErrMsg = "General : Gross Annual Income Range Required";
            populateErrorTable(sErrMsg);
        }

        if (document.all("txtNetWorthDt").value.trim() != "dd/mm/yyyy") {
            if (document.all("txtNetWorth").value.trim() == "" || document.all("txtNetWorth").value.trim() == "") {
                sErrMsg = "General : Net Worth required";
                populateErrorTable(sErrMsg);
            }
        }

        if (document.all("txtNetWorth").value.trim() != "") {
            if (document.all("txtNetWorthDt").value.trim() == "dd/mm/yyyy") {
                sErrMsg = "General : Net Worth Date required";
                populateErrorTable(sErrMsg);
            }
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
	cashAmount = document.all("txtPDCash").value.trim();			 			 			 			 			 
	if ((fees*1 + deposit*1 ) != (chequeAmount*1 + cashAmount*1 ))
	{			 
	sErrMsg = "Payment Details :  Payment mismatch ";
	populateErrorTable(sErrMsg);		 
	}				
	if (document.all("lstPDPM").value.toUpperCase().trim()== "B" && chequeAmount.trim()!="")
	{
		if(chequeAmount<=0 || cashAmount<=0)
		{
			sErrMsg = "Payment Details :  Incorrect payment details ";
			populateErrorTable(sErrMsg);		 	
		}
	}
	
	if (document.all("lstPDPM").value.toUpperCase().trim()== "B" && cashAmount !="")
	{
		if(chequeAmount<=0 || cashAmount<=0)
		{
			sErrMsg = "Payment Details :  Incorrect payment details ";
			populateErrorTable(sErrMsg);		 	
		}
	}	
	// signatory table 	
	/*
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
    */	
    if(document.all("hdnDPMVersion").value == "12.0")
	{ 			
		if (document.getElementsByName("txtReference").length != 0 )	 			
		{	 			
			var Reference;	  				
			Reference = document.getElementsByName("txtReference");
			var SigReference;	 				
	 		SigReference = document.getElementsByName("txtSigReference");
			var count = document.getElementsByName("txtReference").length		
			for(var i=0 ; i < count ;i++ )
			{ 			 			 			
	 			if (Reference.item(i).value== "" && SigReference.item(i).value== "")
	 			{
	 				sErrMsg =  "Signatory : Signatory Id missing or Reference missing";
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
	 			if(RefNo.item(i).value != "")
	 			{		 				 				 			
		 			if ((RefNo.item(i).value)*1 == "0" )
	 				{
	 					sErrMsg =  "Signatory :  Reference can not be zero. " ;
	 					populateErrorTable(sErrMsg);	 		
	 					break;			
	 				}	
	 			} 					
	 		}	 
		}		
	}
	else
	{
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
	 				sErrMsg =  "Signatory : Reference missing ";
	 				populateErrorTable(sErrMsg);		 	 
	 				break;					
	 			}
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
	 				sErrMsg =  "Signatory :  Name required " ;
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
	 				sErrMsg =  "Signatory : Category required ";
	 				populateErrorTable(sErrMsg);	
	 				break; 					
	 				}
	 		}	 	 			
	 	}
	


if (document.getElementsByName("txtCategoryText").length != 0 &&
		document.getElementsByName("txtReference").length != 0 &&
		document.getElementsByName("txtSignatoryName").length != 0 )	
		{
		var CategoryText;
		CategoryText = document.getElementsByName("txtCategoryText");
		var count = document.getElementsByName("txtReference").length
		var iFirstHldrAuthSignCnt = 0;
		
	 		for(var i=0 ; i < count;i++ )
	 		{ 			 				 				 			
	 			if (CategoryText.item(i).value!= "" )
	 				{	 					
	 					if(CategoryText.item(i).value == "1st Holder Authorised signaroty")
							iFirstHldrAuthSignCnt++;
									
	 				}
		 			
	 		}
	 		
	 		if(iFirstHldrAuthSignCnt  > 0 && document.all("chkFirstHolderAuthFlag").checked==false)
	 		{
	 		sErrMsg =  "Signatory : If first holder auth siganotory details are provided then auth flag for first holder must be selected ";
	 				populateErrorTable(sErrMsg);
	 		}
	 		
		}	
		
		
		if(	document.all("chkFirstHolderAuthFlag").checked)
		{
		var sCategoryText;
		sCategoryText = document.getElementsByName("txtCategoryText");
		var icount = document.getElementsByName("txtReference").length
		var iFirstCnt = 0;
		
	 		for(var i=0 ; i < icount;i++ )
	 		{ 			 				 				 			
	 			if (sCategoryText.item(i).value!= "" )
	 				{	
	 					if(sCategoryText.item(i).value == "1st Holder Authorised signaroty")
	 					{
	 						iFirstCnt++;
						}
					}
		 			
	 		}
	 		
	 		if(iFirstCnt < 1 && document.all("chkFirstHolderAuthFlag").checked==true)
	 		{
	 		sErrMsg =  "Signatory : If auth flag for first holder is selected then Provide atleast one first holder first auth signatory ";
	 				populateErrorTable(sErrMsg);
	 		}
	 		
		}
		
//POA Details
if (document.getElementsByName("lstPoaType").length != 0 )
{
	var count = document.getElementsByName("lstPoaType").length;
	for(var i=0 ; i < count;i++ )
	{
		var HolderIndicator = document.getElementsByName("lstHolderNo")[i].value;
		var POAId = document.getElementsByName("txtPoaId")[i].value;
		var POAType = document.getElementsByName("lstPoaType")[i].value;
		var CreationDate = document.getElementsByName("txtEffectiveFrom")[i].value;
        var DeactivationDate = document.getElementsByName("txtEffectiveTo")[i].value;
        var RegistrationDate = document.getElementsByName("txtPOARegisterDt")[i].value;
        var DeRegistrationDate = document.getElementsByName("txtPOADeRegisterDt")[i].value;
        var POABusinessDate = window.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;
		
		if(HolderIndicator == "0")
		{
			sErrMsg =  "POA Details : Select Holder for Row No : " + (i + 1);
	 		populateErrorTable(sErrMsg);	
		}
		if(POAType == "0")
		{
			sErrMsg =  "POA Details : Select POA Type for Row No : " + (i + 1);
	 		populateErrorTable(sErrMsg);	
		}
		if(POAId == "")
		{
			sErrMsg =  "POA Details : POA Id not mentioned for Row No : " + (i + 1);
	 		populateErrorTable(sErrMsg);	
		}
		if(CreationDate != "dd/mm/yyyy")
		{
			if (isDate(CreationDate)==0)
			{
				sErrMsg =  "POA Details : Invalid Effective From Date for Row No : " + (i + 1);
	 			populateErrorTable(sErrMsg);	
			}
			
			var retValComparePOA = compareDates(POABusinessDate,CreationDate);
				/*if(!retValComparePOA)
				{
					sErrMsg =  "POA Details : Effective From date should be equal to or greater than business date for Row No : " + (i + 1);
	 				populateErrorTable(sErrMsg);
				}*/
		}
		
		if(DeactivationDate != "dd/mm/yyyy")
		{
			if (isDate(DeactivationDate)==0)
			{
				sErrMsg =  "POA Details : Invalid Effective To Date for Row No : " + (i + 1);
	 			populateErrorTable(sErrMsg);	
			}	
			
		}
		if(CreationDate == "dd/mm/yyyy")
		{
			sErrMsg =  "POA Details : Creation Date not mentioned for Row No : " + (i + 1);
	 		populateErrorTable(sErrMsg);	
		}
		
		if(CreationDate == "dd/mm/yyyy" && (DeactivationDate != "dd/mm/yyyy" && isDate(DeactivationDate)!=0 ))
		{
			sErrMsg =  "POA Details : Effective From date not mentioned for Row No : " + (i + 1);
	 		populateErrorTable(sErrMsg);	
	 		
		}
		if(CreationDate != "dd/mm/yyyy" && DeactivationDate != "dd/mm/yyyy" && isDate(DeactivationDate)!=0 && isDate(CreationDate)!=0)
		{
			var retValCompare = getDateDiff(CreationDate,DeactivationDate);
			if(retValCompare < 0)
			{
				sErrMsg =  "POA Details : Effective From date cannot be greater than Effective To date for Row No : " + (i + 1);
	 			populateErrorTable(sErrMsg);
	 		}
		}
		
		if(DeactivationDate != "dd/mm/yyyy")
		{
			
			var POABusinessDate = window.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;
			var retValComparePOA = compareDates(POABusinessDate,DeactivationDate);
				if(!retValComparePOA)
				{
					sErrMsg =  "POA Details : Effective To date should be equal to or greater than business date for Row No : " + (i + 1);
	 				populateErrorTable(sErrMsg);
				}
        }

        //NSDL POA
        if (RegistrationDate == "dd/mm/yyyy") {
            sErrMsg = "POA Details : Registration request received date not mentioned for Row No : " + (i + 1);
            populateErrorTable(sErrMsg);
        }

        if (RegistrationDate != "dd/mm/yyyy") {

            if (isDate(RegistrationDate) == 0) {
                sErrMsg = "POA Details : Registration request received date not mentioned for Row No : " + (i + 1);
                populateErrorTable(sErrMsg);
            }

            if (areDatesNotEqual(CreationDate, RegistrationDate,"Compare")) {
                sErrMsg = "POA Details : Effective From date should be greater than or equal to the Registration request received date for Row No : " + (i + 1);
                populateErrorTable(sErrMsg);
            }

            if (areDatesNotEqual(POABusinessDate, RegistrationDate,"Equal")) {
                sErrMsg = "POA Details : Registration request received date should be equal to the Business Date for Row No : " + (i + 1);
                populateErrorTable(sErrMsg);
            }
        }

        if (DeRegistrationDate != "dd/mm/yyyy") {
            sErrMsg = "POA Details : Deregistration request received date not required while adding POA client mapping for Row No : " + (i + 1);
            populateErrorTable(sErrMsg);
        }

        if (DeRegistrationDate != "dd/mm/yyyy") {
            if (isDate(DeRegistrationDate) == 0) {
                sErrMsg = "POA Details : Deregistration request received date not mentioned for Row No : " + (i + 1);
                populateErrorTable(sErrMsg);
            }
        }        
        //NSDL POA
	}
	var arrPOADetails=new Array(); 
	for(var i=0 ; i < count;i++ )
	{
		var HolderIndicator = document.getElementsByName("lstHolderNo")[i].value;
		var POAId = document.getElementsByName("txtPoaId")[i].value;
		var CreationDate = document.getElementsByName("txtEffectiveFrom")[i].value;
		
		var POADetails = HolderIndicator.trim()+POAId.trim() + CreationDate.trim();
		arrPOADetails[i] = POADetails;	
	}
	
	for(var i = 0; i < arrPOADetails.length; i++)
	{
		for(var j = i+1; j < arrPOADetails.length; j++)
		{
			if(arrPOADetails[i] == arrPOADetails[j])
			{
				sErrMsg =  "POA Details : POA is mapped already mapped to the same Holder for Row No " + (j+1);
	 			populateErrorTable(sErrMsg);	
			}
		}
	}	
}
		
	//POA Details
	if (document.getElementsByName("lstPoaType").length != 0 )
	{
		var count = document.getElementsByName("lstPoaType").length;
		for(var i=0 ; i < count;i++ )
		{
			var HolderIndicator = document.getElementsByName("lstHolderNo")[i].value;
			var POAId = document.getElementsByName("txtPoaId")[i].value;
			var POAType = document.getElementsByName("lstPoaType")[i].value;
			var CreationDate = document.getElementsByName("txtEffectiveFrom")[i].value;
			var DeactivationDate = document.getElementsByName("txtEffectiveTo")[i].value;
			
			if(HolderIndicator == "0")
			{
				sErrMsg =  "POA Details : Select Holder for Row No : " + (i + 1);
	 			populateErrorTable(sErrMsg);	
			}
			if(POAType == "0")
			{
				sErrMsg =  "POA Details : Select POA Type for Row No : " + (i + 1);
	 			populateErrorTable(sErrMsg);	
			}
			if(POAId == "")
			{
				sErrMsg =  "POA Details : POA Id not mentioned for Row No : " + (i + 1);
	 			populateErrorTable(sErrMsg);	
			}
			if(CreationDate == "dd/mm/yyyy")
			{
				sErrMsg =  "POA Details : Creation Date not mentioned for Row No : " + (i + 1);
	 			populateErrorTable(sErrMsg);	
			}
			
			if(CreationDate == "dd/mm/yyyy" && DeactivationDate != "dd/mm/yyyy")
			{
				sErrMsg =  "POA Details : Effective From date not mentioned for Row No : " + (i + 1);
	 			populateErrorTable(sErrMsg);	
			}
			if(CreationDate != "dd/mm/yyyy" && DeactivationDate != "dd/mm/yyyy")
			{
				var retValCompare = getDateDiff(CreationDate,DeactivationDate);
				if(retValCompare < 0)
				{
					sErrMsg =  "POA Details : Effective From date cannot be greater than Effective To date for Row No : " + (i + 1);
	 				populateErrorTable(sErrMsg);	
	 			}
			}
		}
		var arrPOADetails=new Array(); 
		for(var i=0 ; i < count;i++ )
		{
			var HolderIndicator = document.getElementsByName("lstHolderNo")[i].value;
			var POAId = document.getElementsByName("txtPoaId")[i].value;
			var CreationDate = document.getElementsByName("txtEffectiveFrom")[i].value;
			
			var POADetails = HolderIndicator.trim()+POAId.trim() + CreationDate.trim();
			arrPOADetails[i] = POADetails;	
		}
		
		for(var i = 0; i < arrPOADetails.length; i++)
		{
			for(var j = i+1; j < arrPOADetails.length; j++)
			{
				if(arrPOADetails[i] == arrPOADetails[j])
				{
					sErrMsg =  "POA Details : POA is mapped already mapped to the same Holder for Row No " + (j+1);
	 				populateErrorTable(sErrMsg);	
				}
			}
		}	
	}
		
//3 FORM IS NOT REGISTER ONLY ,REQUIRED FIELDS 
//------------------------------------------------
 	
	
	if (document.all("txtCMBPID").value.toString() == ""  )
	{				
	 	sErrMsg =  "General : CM BP ID Required";
	 	populateErrorTable(sErrMsg);		 
	}	 	
	//MICR Code Missing
//	if(document.all("txtCBankCode").value.toString().trim() == "" && document.all("txtCMICR").value.toString().trim() != "" )
//	{			
//	
//				var MICR=document.all("txtCMICR").value;
//				var bConfirmMsg = confirm("Entered MICR code "+ MICR +" is missing in Bank Branch Master, Do you want to continue?(Yes/No)");
//				if(!bConfirmMsg)
//				{					
//					return (false);
//				}			
//				
//	}
	// charges bank 
	if(document.all("txtCBankAcctNumber").value !="" || 
		document.all("txtCBankName").value !="" ||	
		document.all("lstCBankAccntType").value != "-1" ) 	
	{
		if (document.all("txtCBankAcctNumber").value =="" ||
		document.all("txtCBankName").value =="" || 
		document.all("lstCBankAccntType").value ==  "-1")
		{
			sErrMsg =  "Other Details : Charge Bank Details incomplete ";
	 		populateErrorTable(sErrMsg);	 	
	 	}
	 	
	 	
	 	if ((document.all("txtCMICR").value.toString().trim().length != 9 ) && (document.all("txtCMICR").value.toString().trim().length != 0 ))	 					 			
		{				
	 		sErrMsg =  "Other Details: Invalid MICR Code, should be of 9 digits";
	 		populateErrorTable(sErrMsg);
		}
	
	}
	
	// Validations fpr PMLA
	
	if ((document.all("txtPMLARemarks").value.toString().trim().length > 255 ) && (document.all("txtPMLARemarks").value.toString().trim().length != 0 ))	 					 			
	{				
	 	sErrMsg =  "Other Details: Only 255 characters are allowed in PMLA Remarks";
	 	populateErrorTable(sErrMsg);
	}
	
	
	//
  // charge bank ends 	 	

	if(!document.all("chkFirstEmailRTA").checked && document.all("txtEmail").value.trim() == "")
	{
		var sErrMsg = "Address : Email is mandatory if No Email Download To RTA is not selected."
		populateErrorTable(sErrMsg);
	}
	
	if (document.all("txtLAddress1").value.toString() == ""  )
	{				
	 	sErrMsg =  "Address : Local Address Required Bldg/Street field";
	 	populateErrorTable(sErrMsg);		 
	}	 	
	if (document.all("txtLAddress4").value.toString() == ""  )
	{				
	 	sErrMsg =  "Address : Local Address Required State field";
	 	populateErrorTable(sErrMsg);		 
	}	 	
	if (document.all("txtLPIN").value.toString().trim().length < 6 )
	{				
	 	sErrMsg =  "Address : Local Address Required atleast 6 Digit PIN field";
	 	populateErrorTable(sErrMsg);		 
	}	 	
	if(isNaN(document.all("txtLPIN").value.toString().trim()))
	{
		sErrMsg =  "Address : Local Address PIN must be numeric";
		populateErrorTable(sErrMsg);		 
	}
	else
	{
		var i = 0;
		var strPin = document.all("txtLPIN").value.toString().trim();
		for(i = 0; i < strPin.length; i++)
		{
			if(isNaN(strPin.charAt(i)))
			{
				sErrMsg =  "Address : Local Address PIN must be numeric and a non decimal number";
				populateErrorTable(sErrMsg);
				break;		 
			}
		}
    }
    //Validation For state Code DPM 7.5 Cicular
    //if (document.all("ddlDState").value.toString() == "25") {
    //    sErrMsg = "Address : Local Address Invalid state code, Please select valid state code";
    //    populateErrorTable(sErrMsg);
    //}
        /*
    if (document.all("ddlLCountry").value.toString().trim() == "") {
        sErrMsg = "Address : Please select Local Address Country";    
        populateErrorTable(sErrMsg);
        
    }
    if (document.all("ddlLCountry").value.toString().trim() == "356") {
        if (document.all("ddlDState").value.toString().trim() == "") {
            sErrMsg = "Address : Local Address State DPM field Required";
            populateErrorTable(sErrMsg);
        }
    }*/
	if(document.all("txtCPIN").value.toString().trim().length > 0 )
	{
		if (document.all("txtCPIN").value.toString().trim().length != 6 )
		{				
	 		sErrMsg =  "Address : Correspondence Address Required 6 Digit PIN field";
	 		populateErrorTable(sErrMsg);		 
		}	 
	}
	if (document.all("txtFstMobileNo").value.toString().trim().length > 0 &&  document.all("txtFstMobileNo").value.toString().trim().length < 10 )
	{				
	 	sErrMsg =  "Address : Invalid First holder mobile number";
	 	populateErrorTable(sErrMsg);		 
    }

    if (document.all("txtFstMobileNo").value.trim() == "") {
        sErrMsg = "Address: Enter First Holder Mobile Number";
        populateErrorTable(sErrMsg);

    }

    if (document.all("txtisdcodecm").value.trim() == "") {
        sErrMsg = "Address: Enter ISD Code For First Holder Mobile Number";
        populateErrorTable(sErrMsg);
    }

    if (document.all("txtisdcodecm").value.trim().length > 6) {
        sErrMsg = "Address: ISD Code Length Should Be 6";
        populateErrorTable(sErrMsg);
    }

	if (document.all("txtFstMobileNo").value.toString().trim().length > 0 &&  document.all("txtFstMobileNo").value.toString().trim().length == 10 )
		{
			var sMobNo=document.all("txtFstMobileNo").value.toString().trim();
			
				var sMobNumbers=getKeyValueSetting('MOBILE_NO_START_DIGIT','NSDL') ;
				var arr = new Array();
				var iCnt=0;
				
				if(sMobNumbers != "")
				{
					arr = sMobNumbers.split(",");
					var j=0;
					for(j=0;j < arr.length; j++)
					{
						if(arr[j] == sMobNo.substring(0,1))
						{
							iCnt=1;
						}
					}
					if(iCnt == 0)
					{
						sErrMsg =  "Address : Invalid First holder mobile number";
	 					populateErrorTable(sErrMsg);
					}
				}
		}
	
	
	
	if (document.all("txtFstMapinId").value.toString().trim().length > 0 &&  document.all("txtFstMapinId").value.toString().trim().length < 9 )
	{				
	 	sErrMsg =  "General : Invalid First holder MAPIN Id";
	 	populateErrorTable(sErrMsg);		 
	}

	 	
	 	// Financial details 
	 /* THIS CHECK IS NOT REQUIRED	
	 if(document.all("txtBnkMICR").value == "")
	  {
	  sErrMsg =  "Financial : MICR No. is required";
	 		populateErrorTable(sErrMsg);		 
	  }*/	
	
	if(document.all("txtBnkMICR").value != "")
	  {
	  	if (document.all("txtBnkMICR").value.toString().trim().length != 9)	 					 			
		{				
	 		sErrMsg =  "Financial Details: Invalid MICR Code, should be of 9 digits";
	 		populateErrorTable(sErrMsg);
		}
	  }	
	  
	
		
	 if (document.all("txtBnkAccntNo").value.toString() == "")
	 {				
	 	sErrMsg =  "Financial : Bank account number required";
	 	populateErrorTable(sErrMsg);	
	 }	 	

     if (document.all("ddlPan_Flag").value.toString() == "") {
         sErrMsg = "Financial : Pan Flag required";
         populateErrorTable(sErrMsg);
     }

	 //if (document.all("lstBnkAccntType").value.toString() == "-1")
	 //{				
	// 	sErrMsg =  "Financial : Bank account type required";
	// 	populateErrorTable(sErrMsg);	
	// }	 	
	 
	 			 			
	 if (document.all("txtBnkAddress").value.toString() == "")
	 {				
	 	sErrMsg =  "Financial : Bank Address:Branch required";
	 	populateErrorTable(sErrMsg);		 
	  }	 				  	 		
	  if (document.all("txtBnkAddress4").value.toString() == "")
		 {				
			sErrMsg =  "Financial : Bank Area/Locality/City required";
			populateErrorTable(sErrMsg);			 	
		 	
	 	}
	  //if(document.all("lblClient").innerText.length !="")
	 // {	
			if (document.all("txtBnkPIN").value.toString().trim().length != 6)
			{				
	 			sErrMsg =  "Financial : Bank Address 6 Digit PIN required";
	 			populateErrorTable(sErrMsg);		 
			}
			
	    // }	 		 	

	 if (document.all("lstBnkAccntType").value.toString() == "")
	 {				
	 	sErrMsg =  "Financial : Bank account type  required";
	 	populateErrorTable(sErrMsg);		 
	 }	 		 				
	 if (document.all("lstBnkAccntType").value.toString() == "")
	 {				
	 	sErrMsg =  "Financial : Bank account type  required";
	 	populateErrorTable(sErrMsg);		 
	 }

	 	    if (document.getElementById("txtGSTIN").value != "") {
	 	        if ((document.getElementById("txtGSTIN").value).length != 15) {
	 	            sErrMsg = "Financial : GSTIN no should be of 15 digit";
	 	            populateErrorTable(sErrMsg);
	 	        }
	 	    }
	 	    if ((document.getElementById("txtGSTIN").value != "") && (document.getElementById("txtITPANo").value != "")) {
	 	        var Str = document.getElementById("txtGSTIN").value;
	 	        var PAN = document.getElementById("txtITPANo").value;
	 	        var Res = Str.substring(2, 12);
	 	        if (Res == PAN) {
	 	        }
	 	        else {
	 	            sErrMsg = "Financial : PAN No incorporated in GSTIN No does not match with Holder PAN please enter Vallid GSTIN No";
	 	            populateErrorTable(sErrMsg);
	 	        }
	 	    }
	 	    // Check for PIN code
	 	    if (document.all("txtBnkPIN").value.toString() != "")
	 	    {		
	 	        if (document.all("txtBnkPIN").value.toString().substring(0,1) == "0")
	 	        {
	 	            sErrMsg =  "Financial : PIN should not start with '0'";
	 	            populateErrorTable(sErrMsg);		
	 	        }
		
	 	        if(document.getElementById("txtBnkPIN").value.length <6)
	 	        {  
	 	            sErrMsg = "Financial :  PIN field must be 6 digit.";
	 	            populateErrorTable(sErrMsg);	   
	 	        }
	 	    }
	 	    if (document.all("txtLPIN").value.toString() != "")
	 	    {		
	 	        if (document.all("txtLPIN").value.toString().substring(0,1) == "0")
	 	        {
	 	            sErrMsg =  "Local Address : PIN should not start with '0'";
	 	            populateErrorTable(sErrMsg);		
	 	        }
	 	    }	
	 	    if (document.all("txtCPIN").value.toString() != "")
	 	    {		
	 	        if (document.all("txtCPIN").value.toString().substring(0,1) == "0")
	 	        {
	 	            sErrMsg =  "Correspondence Address: PIN should not start with '0'";
	 	            populateErrorTable(sErrMsg);		
	 	        }
	 	    }
	 	    //if ((document.all("txtContactPerson").value.toString() != "") || (document.all("txtCAddress1").value.toString() != "") ||
            //    (document.all("txtCAddress2").value.toString() != "") || (document.all("txtCAddress3").value.toString() != "")) {
                    if (document.all("ddlCState").value == "") {
	 	                    sErrMsg = "Correspondence Address: State Required";
	 	                    populateErrorTable(sErrMsg);
	 	                }
	 	    //}

    //Validation For state Code DPM 7.5 Cicular
    if (document.all("ddlCState").value.toString() == "DAMAN AND DIU") {
        sErrMsg = "Correspondance Address : Invalid GST state code, Please select valid state code";
        populateErrorTable(sErrMsg);
    }
                   

                    

	 var sdate = document.all("txtRBIApprovalDate").value.toString();	 			
	 if ( sdate != "dd/mm/yyyy" ){	 			
			if (isDate(sdate)==0)
			{	 				 			
	 		sErrMsg = "Financial :  RBI/IRDA Approval date format ";
	 		populateErrorTable(sErrMsg);		 
	 		}
	 	}	 	
	 	
	}
	
	// Email Details validations
	var sEmailSupport=getKeyValueSetting('EMAIL_SUPPORT','NSDL') ;
	if(sEmailSupport == "Y")
	{
		var strEmailID1 = document.all('txtEmail').value;	
		if(document.all("lstGroup").value.toString() != "")
		{	
			if (document.all("lstGroup").value.toString() != "---Select Group---" || document.all("lstReportFormat").value.toString() != "0")
			{		
				if(strEmailID1 == "" )
				{
					sErrMsg =  "Address: Email id is mandatory for email service";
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
				sErrMsg =  "Other Details: Select email service group";
	 			populateErrorTable(sErrMsg);
			}		
		}
		//  Bill Scheme Details
		var strMANDATORYSCHMEATACCTOPEN = getKeyValueSetting('MANDATORYSCHMEATACCTOPEN','NSDL') ;	
		if(strMANDATORYSCHMEATACCTOPEN == 'Y')
		{
			if (document.all("txtBillScheme").value.trim().toString() == "" || document.all("txtBillSchemeDesc").value.trim().toString() == "")
			{		
				sErrMsg =  "Other Details : Bill Scheme Details required.";
				populateErrorTable(sErrMsg);			
			}	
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
		if (sErrMsg != "" )
		{	 			
	 		return (false);	 					
		}			
		else
		{
		 	var strBankAcctCSV = "";			
			//if(document.all("txtCBankAcctNumber").value !=  "")
			//{
				var AcctType = document.all("lstCBankAccntType").value;
				strBankAcctCSV = document.all("hdnSelectedItem").value + "," + document.all("txtCBankAcctNumber").value + "," + AcctType +  "," + document.all("txtCBankCode").value;
				
				var PANNo			 = document.all("txtITPANo").value + "," + '' + "," + '';
				var strHolderNameCSV = document.all("txtName").value   + "," + '' + "," + ''+",";
								
				GET_DECRIPTION_FOR_CODE('','VALIDATEBANKACCTNO',strBankAcctCSV + ","+ PANNo + ","+ strHolderNameCSV + "," ,'hdnBankAcctNoChkMsg');	
				
				var	sMsg =  document.all("hdnBankAcctNoChkMsg").value;
				if(sMsg != "")
				{	 				
					/*if(sMsg.match("Bank") == null)
	 				{		
	 					populateErrorTable(sMsg);				
						return(false) ;	
	 				}
	 				else
	 				{*/	 				
						var bConfirm = confirm(sMsg);				
						if(!bConfirm)
						{
							document.all("cmdSave").style.display="inline";	
							return (false);
						}
					//}		
				}				
			//}
				
			if(document.all("txtFstMobileNo").value.length == 10 && document.all("chkFstSMSFlag").checked == false)
			{				
				var sSMSMsg =  "Address : SMS Flag is not selected, Do you want to continue?";
				var bConfirmMsg = confirm(sSMSMsg);
				if(!bConfirmMsg)
				{
					document.all("cmdSave").style.display="inline";	
					return (false);
				}					
			}
							
			return (true);
		}			

}

//NSDL POA
function parseDate(dateString) {
    // Split the date string by slash (assuming format MM/DD/YYYY)
    var parts = dateString.split('/');
    if (parts.length === 3) {
        // Return a Date object using ISO format
        return new Date(parts[0],parts[2],parts[1] - 1); // Month is zero-based (0 = January)
    }
    return new Date(dateString); // Fallback to normal parsing if the format is not MM/DD/YYYY
}
 
function areDatesNotEqual(date1, date2, mode) {
    // Parse the dates
    var d1 = parseDate(date1);
    var d2 = parseDate(date2);
 
    // Validate dates
    if (isNaN(d1.getTime()) || isNaN(d2.getTime())) {
        return false; // Consider invalid dates as not equal
    }
 
    // Compare year, month, and day for inequality
    if (mode === "Equal") {
        // Return true if the dates are not equal
        return (
            d1.getFullYear() !== d2.getFullYear() ||
            d1.getMonth() !== d2.getMonth() ||
            d1.getDate() !== d2.getDate()
        );
    } else {
        // Check if d1 is greater than d2
        if (
            d1.getFullYear() >= d2.getFullYear() ||
            (d1.getFullYear() === d2.getFullYear() && d1.getMonth() >= d2.getMonth()) ||
            (d1.getFullYear() === d2.getFullYear() && d1.getMonth() === d2.getMonth() && d1.getDate() >= d2.getDate())
        ) {
            return false; // d1 is greater than d2, return false
        }
        // Otherwise, return true (d1 is not greater than d2 and is not equal)
        return true;
    }
}
