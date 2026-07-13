function eventHandler(type, maskChars)
{
	ErrorHandlerPageName = "Core/Scripts/Masking.js";
	ErrorHandlerFunctionName = "eventHandler";

	if(maskChars == "undefined")
		maskChars = "";
		
	if (type=="DATE")	
	{
		if (event.keyCode < 48 ||  event.keyCode > 57)	
		if ( event.keyCode!=47 && event.keyCode != 45 ){
		event.keyCode = 0; 
	} 
	}	
	if (type == "NUMBER")
	{
		if ((event.keyCode >= 48 && event.keyCode <= 57) || event.keyCode == 46 )
		{// valid input char
		
		}
		else
		{// invalid character
			event.keyCode = 0; 
		}	
	}
	if (type == "PHONE")
	{
		if ((event.keyCode >= 48 && event.keyCode <= 57) || event.keyCode == 46 )
		{// valid input char 
		// numeric entries 
		}
		else if((event.keyCode == 40) ||(event.keyCode == 41)||(event.keyCode == 45)||(event.keyCode == 32)||(event.keyCode == 47))
		{
		//special characters :  (,),-, ,/  
		}
		else
		 {// invalid character
			event.keyCode = 0; 
		}	
	}
	if (type=="STRINGONLY")
	{
		if( event.keyCode ==32 
		|| event.keyCode == 47)
		event.keyCode = 0;
		
	}
	if (type=="STRINGQUOTES")			
	{		
		
	}
	if (type=="STRING")			
	{
		event.keyCode = event.keyCode
	//if(event.keyCode == 39)
		{
		//event.keyCode=0;
		}

	}
	
}

function addhandlers(f)
{
	ErrorHandlerPageName = "Core/Scripts/Masking.js";
	ErrorHandlerFunctionName = "addhandlers";
   
    for(var i = 0; i < f.length; i++){
         var e = f[i];      
         
        // Dates        
        if (e.name == "txtHolderDOB" || 
						e.name == "txtNomineeDOB"  ||
						e.name == "txtToDate"  ||
						e.name == "txtFromDate"  ||
						e.name == "txtAcctOpeningDate"  ||
						e.name == "txtExecutionDate")
			{        
				e.onkeypress = new Function ("eventHandler('DATE')") ;		
			}        
        // numbers         
        
        else if (
        		 e.name == "txtPIN"	||
        		 e.name == "txtBranch" ||
        		 e.name == "txtFromClientId" ||
        		 e.name == "txtToClientId" ||
        		 e.name == "txtSlipSerialNo" ||
				 e.name == "txtSourceClientId" ||
				 e.name == "txtTargetClientId" ||
				 e.name == "txtTargetCleintIdOffMkt" 
        		)
        {        
			e.onkeypress = new Function ("eventHandler('NUMBER')") ;	
        }  
        else if (
        		 e.name == "txtfax"	||
        		 e.name =="txtContactNumber"       		 
       		 
        		)
        {        
			e.onkeypress = new Function ("eventHandler('PHONE')") ;	
        }  
         else if (        					
				 e.name == "txtAddress1" ||
				 e.name == "txtAddress2" ||
				 e.name == "txtAddress3" 
				  )
        {        
     
			e.onkeypress = new Function ("eventHandler('STRINGQUOTES')") ;	
        }       
         else if ( e.name == "txtCity" ||	 e.name == "txtState" )
        {
       
			e.onkeypress = new Function ("eventHandler('STRINGQUOTES')") ;	
        }        
      //  else
	  //{
        // e.onkeypress = new Function ("eventHandler('STRING')") ;	
       // } 
         }               
		 return true ;
      
}
		

