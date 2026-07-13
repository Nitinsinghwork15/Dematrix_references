var BENE_TYPE_NRI = 4;
var BENE_TYPE_FN = 7;
var warningMsg = "";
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
			if (maskChars.length > 0) 
			mask(maskChars)	;
		break;
		case "EMAIL":			
			if (maskChars.length > 0) 
			mask(maskChars)	;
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
		case "SLIP":
			if ((event.keyCode >= 48 && event.keyCode <= 57)
				 ||(event.keyCode >= 97 && event.keyCode <= 122)
				 ||(event.keyCode >= 65 && event.keyCode <= 90)
			   )
			{
				if (event.keyCode >= 97 && event.keyCode <= 122)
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
        if (e.name == "txtExpiryDate")
        	{        
				//e.onkeypress = new Function ("eventHandler('DATE','')") ;		
				e.onkeydown = new Function("date_onkeydown();");		
				
				continue;
				
			}    
		// PAN Number	
		else if (e.name == "txtPAN")
		{      
				e.onkeypress = new Function ("eventHandler('PAN','')") ;
					
				continue;
				
			}   	     
        // numbers         
        
        else if (e.name == "txtMinNoOfSignatory" || e.name == "txtPIN" || e.name == "txtBranchCode" || e.name == "txtMobNo")
        {        
			e.onkeypress = new Function ("eventHandler('NUMBER','.')") ;				
			continue;
        }
        else if( e.name == "txtPhone" ||
				 e.name == "txtFax"   )
        {
			var genericMask  = "\\\\!#$%^&*\\';:{}<>[]?+=|\"";            
        	e.onkeypress = new Function ("eventHandler('PHONE','"+genericMask +"');") ;        	
			continue;
        }       
        else if(e.name == "txtEmail")
        {
			var genericMask  = " !#$%^&*\\'{}<>[]\\\\`~,;:()?+=|/\"";            
			e.onkeypress = new Function ("eventHandler('EMAIL','"+genericMask +"');") ;

			if(e.name == "txtEmail")
				e.onblur = new Function ("ValidateEmailId(document.all('txtEmail'),document.all('txtEmail').value)");
			continue;
        }       
        else if (e.name == "txtPOAShortName" || e.name == "txtSigShortName")
        {	
				var genericMask  = "!@#$%^&*_\\'{}\\\\<>[]?+=|\"";            
				e.onkeypress = new Function ("eventHandler('STRING','"+genericMask +"');") ;							
				continue;			
        }
       
        else if ((e.name == "txtPOAName") || 
				(e.name == "txtSignatoryName") )
        {	
			
			//  var genericMask  = "!#$%&*\\'{}\\\\>[]=\"";            
				var genericMask  ="!#$%&;:~*\{}\\>=";
				e.onkeypress = new Function ("eventHandler('STRING','"+genericMask +"');") ;							
				continue;			
        }
        
		else
        {
			var genericMask  = "!@#$%^&*_\\'{}<>[]-?+=|/\"";            
			e.onkeypress = new Function ("eventHandler('STRING','"+genericMask +"');") ;
			continue;
        } 
      }        
		 return true ;
      
}
function ValidateName(sName)
{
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
	if(sEmailId.length ==0)
		return;
	//var genericMask  = " !#$%^&*\\'{}<>[]\\\\`~,;:()?+=|/\"";    
	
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


// Activate our form by adding all possible event handlers!
function validateEntryForm()
 {
 try
 {

	//return true;
	
  var sErrMsg="";	
  var sErrors="";
 clearErrorTable();		
 var Tblerror = document.all("Tblerror");
 
 // Client's name 	
	if (document.all("txtPOAName").value.toString() == "")
	{				
		sErrMsg =  "POA Name required";
		populateErrorTable(sErrMsg);		 
	}	 		
	
	// Short Name 	 				
	if (document.all("txtPOAShortName").value.toString() == "")
	{				
		sErrMsg =  "Short name required ";
		populateErrorTable(sErrMsg);		 
	}
	
	// Branch 	 				
	if (document.all("txtBranchCode").value.toString() == "")
	{				
		sErrMsg =  "Branch required ";
		populateErrorTable(sErrMsg);		 
	}
	if(document.all("txtMinNoOfSignatory").value != "" && document.all("txtTotalSignatory").value != "")
	{
		if(parseInt(document.all("txtMinNoOfSignatory").value) > parseInt(document.all("txtTotalSignatory").value))
		{
			sErrMsg = "Minimum No Of Signatory can not be greater than Total Signatories";
			populateErrorTable(sErrMsg);
		}
	}
			
	if(document.all("optPOA").checked == true)
			{
				if(document.all("lstType").value == "I")
				{
					if(document.all("lstSignatureType").value == "D")
					{
						
						if (document.all("txtCAName").value.toString() == "")
						{				
							sErrMsg =  "Certifying Authority Name required";
							populateErrorTable(sErrMsg);		 
						}	
						if (document.all("txtCertNumber").value.toString() == "")
						{				
							sErrMsg =  "Certificate Number required";
							populateErrorTable(sErrMsg);		 
						}
						if (document.all("txtExpiryDate").value.toString() == "dd/mm/yyyy")
						{				
							sErrMsg =  "Certificate expiry date required";
							populateErrorTable(sErrMsg);		 
						}
					}
					else
					{
						
					}
				}
				else
				{
					if (document.all("txtMinNoOfSignatory").value.toString() == "")
					{				
						sErrMsg =  "Minimum Number Of Signatory required ";
						populateErrorTable(sErrMsg);		 
					}
					
					if (document.all("txtTotalSignatory").value.toString() == "")
					{				
						sErrMsg =  "Total Number Of Signatory required ";
						populateErrorTable(sErrMsg);		 
					}
				
				}
			}
			else
			{
				if(document.all("lstType").value == "I")
				{
					if(document.all("lstSignatureType").value == "D")
					{
						if (document.all("txtCAName").value.toString() == "")
						{				
							sErrMsg =  "Certifying Authority Name required";
							populateErrorTable(sErrMsg);		 
						}	
						if (document.all("txtCertNumber").value.toString() == "")
						{				
							sErrMsg =  "Certificate Number required";
							populateErrorTable(sErrMsg);		 
						}
						if (document.all("txtExpiryDate").value.toString() == "dd/MM/yyyy")
						{				
							sErrMsg =  "Certificate expiry date required";
							populateErrorTable(sErrMsg);		 
						}
					}
					else
					{
						
					}
					
				}
				else
				{
					if (document.all("txtMinNoOfSignatory").value.toString() == "")
					{				
						sErrMsg =  "Minimum Number Of Signatory required ";
						populateErrorTable(sErrMsg);		 
					}
					
					if (document.all("txtTotalSignatory").value.toString() == "")
					{				
						sErrMsg =  "Total Number Of Signatory required ";
						populateErrorTable(sErrMsg);		 
					}
				
				}
			}
			
			if(document.all("chkPANFlag").checked)
			{
				if(document.all("txtPAN").value =="")
				{
					sErrMsg="Enter PAN";
					populateErrorTable(sErrMsg);
				}
			}
	
		if (document.getElementsByName("txtReference").length != 0 )
		{
			var count = document.getElementsByName("txtReference").length;
			for(var i=0 ; i < count;i++ )
			{
				var SigName = document.getElementsByName("txtSignatoryName")[i].value;
				
				if(SigName == "")
				{
					sErrMsg =  "Enter Signatory Name for Row No : " + (i + 1);
	 				populateErrorTable(sErrMsg);	
				}
				
			}
		}
 //1 MINIMUM REQUIRED FIELDS 
//---------------------------------------
	
	
	
	/*if (document.all("txtMinNoOfSignatory").value.toString() == "")
	{				
		sErrMsg =  "Minimum Number Of Signatory required ";
		populateErrorTable(sErrMsg);		 
	}
	
	if (document.all("txtTotalSignatory").value.toString() == "")
	{				
		sErrMsg =  "Total Number Of Signatory required ";
		populateErrorTable(sErrMsg);		 
	}
	
	if (document.all("txtRemarks").value.toString() == "")
	{				
		sErrMsg =  "Remarks required ";
		populateErrorTable(sErrMsg);		 
	}
	
	if (document.all("txtAddress1").value.toString() == "")
	{				
		sErrMsg =  "Address1 required ";
		populateErrorTable(sErrMsg);		 
	}
	
	if (document.all("txtAddress2").value.toString() == "")
	{				
		sErrMsg =  "Address2 required ";
		populateErrorTable(sErrMsg);		 
	}
		
	if (document.all("txtAddress3").value.toString() == "")
	{				
		sErrMsg =  "Address3 required ";
		populateErrorTable(sErrMsg);		 
	}
	
	if (document.all("txtCity").value.toString() == "")
	{				
		sErrMsg =  "City required ";
		populateErrorTable(sErrMsg);		 
	}
	
	if (document.all("txtState").value.toString() == "")
	{				
		sErrMsg =  "State required ";
		populateErrorTable(sErrMsg);		 
	}
	if (document.all("txtPIN").value.toString() == "")
	{				
		sErrMsg =  "PIN required ";
		populateErrorTable(sErrMsg);		 
	}
	
	if (document.all("txtEmail").value.toString() == "")
	{				
		sErrMsg =  "Email required ";
		populateErrorTable(sErrMsg);		 
	}
	
	if (document.all("txtPhoneNo").value.toString() == "")
	{				
		sErrMsg =  "Phone required ";
		populateErrorTable(sErrMsg);		 
	}
	
	if (document.all("txtFAX").value.toString() == "")
	{				
		sErrMsg =  "Fax required ";
		populateErrorTable(sErrMsg);		 
	}
	
	if (document.all("txtPAN").value.toString() == "")
	{				
		sErrMsg =  "PAN required ";
		populateErrorTable(sErrMsg);		 
	}
	
	if (document.all("txtITCircleWard").value.toString() == "")
	{				
		sErrMsg =  "IT Circle Ward required ";
		populateErrorTable(sErrMsg);		 
	}*/
	
	// Short Name
	/*if (document.all("lstSignatureType").value == "D"
	{
		if(document.all("txtCAName").value == "" )
		{
			
		}
		if(document.all("txtCertNumber").value == "" )
		{
			sErrMsg =  "Certificate Number Name required";
			populateErrorTable(sErrMsg);}
		}
		if(document.all("txtExpiryDate").value == "dd/MM/yyyy" )
		{
			sErrMsg =  "Certificate Expiry Date required";
			populateErrorTable(sErrMsg);}
		}
	}*/
	
		
		
		
///  PIN should not start with '0' check addded	

if (document.all("txtPIN").value.toString() != "")
	{		
		if (document.all("txtPIN").value.toString().substring(0,1) == "0")
		{
			sErrMsg =  "PIN should not start with '0'";
	 		populateErrorTable(sErrMsg);		
		}
	 }	
	
if (warningMsg != "")
{
 if(!window.confirm(warningMsg))
  {
   warningMsg = "" ;
   return(false);
  }
}

warningMsg = "" ;


	
// check if error return false 						 			
	if (sErrMsg != "" )
	{	 			
		return (false);	 					
	}			
	else
	{
		return (true);
	}
	
}
	catch(ex)
	{
		alert(ex.message);
    	return(false);
	}
}

function getDateDiff(fromdt,todt){
  from = convertToDate(fromdt);  
  to = convertToDate(todt);  
  
  fromMonth = from.getMonth();
  fromYear = from.getFullYear();
  fromDay = from.getDate();
  
  toMonth = to.getMonth();
  toYear = to.getFullYear();
  toDay = to.getDate();
  
  var DayDiff = 0;
  
  DayDiff = ((toYear - fromYear) * 365 ) + ((toMonth - fromMonth) * 30 ) + toDay - fromDay;
  
  return DayDiff;
   
}

