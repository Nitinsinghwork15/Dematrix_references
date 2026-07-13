function eventHandler(type, maskChars)
{
	ErrorHandlerPageName = "NSDL/Scripts/INST_UserInstValueCfg.js";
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
			//alert("["+event.srcElement.id+"]");		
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


function text_onkeypress()
	{
	ErrorHandlerPageName = "NSDL/Scripts/INST_UserInstValueCfg.js";
	ErrorHandlerFunctionName = "text_onkeypress";

	var genericMask  = "!@#$%^&*_\\'[]{}()<>?+=|/\"";            				
	eventHandler('NUMBER','"+genericMask +"');
	//document.all("txtSecondValue").onkeypress = new Function ("eventHandler('STRING','"+genericMask +"');") ;        		
	}
