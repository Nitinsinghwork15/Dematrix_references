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

	 if (document.all("lstInstType").value.toString() == "") {
		 sErrMsg = "Select Instruction Type";
		 populateErrorTable(sErrMsg);
	 }

	 if (document.all("OptOtherDepFlagYes").checked == false && document.all("OptOtherDepFlagNo").checked == false)
	 {
		 sErrMsg = "Other Depository flag required";
		 populateErrorTable(sErrMsg);
	 }
     
	 if (document.all("txtSourceClientId").value.toString() == "")
	{				
		sErrMsg =  "Valid Source Client Id of 16 digit required";
		populateErrorTable(sErrMsg);		 
     }

     if (document.all("txtSourceClientId").value.trim().length != 16) {
         sErrMsg = "Valid Source Client Id of 16 digit required";
         populateErrorTable(sErrMsg);
     }


	 if (document.all("OptOtherDepFlagNo").checked == true) {
		 if (document.all("txtTargetClientId").value.toString() == "" || document.all("txtTargetClientId").value.length != 16) {
			 sErrMsg = "Valid Target Client Id of 16 digit required";
			 populateErrorTable(sErrMsg);
		 }
	 }
	 //else
  //   {
  //       //if (document.all("txtTargetClientId").value.toString() == "" || document.all("txtTargetClientId").value.length != 8) {
  //       //    sErrMsg = "Valid Target Client Id of 8 digit required";
  //       //    populateErrorTable(sErrMsg);
  //       //}
  //       document.all("txtOtherDepClientCode").value = "";
  //   }

     //if (document.all("OptOtherDepFlagYes").checked == true) {
     //    if (document.all("txtOtherDepClientCode").value.toString() == "" || document.all("txtOtherDepClientCode").value.length < 16) {
     //        sErrMsg = "Valid Other DP Client Id required";
     //        populateErrorTable(sErrMsg);
     //    }
     //}
     if (document.all("OptOtherDepFlagYes").checked == true) {
         
         var val = document.all("txtOtherDepClientCode").value.toString().trim();

         if (val == "" || val.length != 8 || isNaN(val)) {
             sErrMsg = "Valid Other DP Client Id required";
             populateErrorTable(sErrMsg);
         }

         if (document.all("txtTargetDPId").value.toString() == "IN" || document.all("txtTargetDPId").value.toString() == "") {
             sErrMsg = "Other Depository DP ID is mandatory.";
             populateErrorTable(sErrMsg);
         }

         var regex = /^IN[0-9]{6}$/;

         if (!regex.test(document.all("txtTargetDPId").value)) {
             sErrMsg = "Invalid Other Depository DP ID. Example : IN300159";
             populateErrorTable(sErrMsg);
         }

     }
     //else
     //{
     //    document.all("txtOtherDepClientCode").value = "";
     //}
     
	 if (document.all("lstPanExemption").value.toString() == "")
	{				
		sErrMsg =  "Pan Exemption flag is required.";
		populateErrorTable(sErrMsg);		 
	}
	
	 if (document.all("lstPanExemption").value.toString() == "N") {
		 if (document.all("txtPAN").value == "" || document.all("txtPAN").value.trim().length != 10) {
			 sErrMsg = "Enter valid PAN";
			 populateErrorTable(sErrMsg);
		 }
	 }
	 else
	 {
		 if (document.all("txtPAN").value.trim() != "") {
			 document.all("txtPAN").value = ""}
     }
	
		
	 if (warningMsg != "") {
		 if (!window.confirm(warningMsg)) {
			 warningMsg = "";
			 return (false);
		 }
	 }

	 warningMsg = "";



	 // check if error return false 						 			
	 if (sErrMsg != "") {
		 return (false);
	 }
	 else {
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

