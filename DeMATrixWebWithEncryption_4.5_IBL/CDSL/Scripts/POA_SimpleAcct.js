

var warningMsg = "";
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
			{	event.keyCode = 0;  	}
		break;
		case "EMAIL":							
			if (maskChars.length > 0) 
			mask(maskChars)	;
		break;			
		case "NUMBER":
			if ((event.keyCode >= 48 && event.keyCode <= 57) || event.keyCode == 46 )
			{								
			} 
			else
			{
				event.keyCode = 0; 
			}
			if (maskChars.length > 0) 
			mask(maskChars)	;
		break;			
		case "STRING":			
			if(event.keyCode >= 97 && event.keyCode <= 123)
			{	
				event.keyCode = event.keyCode - 97  + 65;
			}
			if (maskChars.length > 0) 
			mask(maskChars)	;
		break;			
		case "PHONE":		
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

function ValidateEmailId(Ctrl,sEmailId)
{	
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
			(sEmailId.indexOf("__") >= 0))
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

	//return;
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
			e.name == "txtHldrRBIAppDate"||
			e.name == "txtHldrDOB" )						
			{        		
				e.onkeydown = new Function("date_onkeydown();");										
				continue;				
			}        
        else if(  e.name == "txtHldrPIN" )				 
        {
			var genericMask  = "\.";            
        	e.onkeypress = new Function ("eventHandler('NUMBER','"+genericMask +"');") ;        	
			continue;
        }               
        else if(e.name == "txtHldrPriPhone" ||
				e.name == "txtHldrSecPhone" ||				
				e.name == "txtHldrPriPhone" ||
				e.name == "txtHldrSecPhone"  )
        {
			var genericMask  = "!#$%^&*\\';:()~{}<>[]\\\\?+=|\"@";            
        	e.onkeypress = new Function ("eventHandler('PHONE','"+genericMask +"');") ;        	
			continue;
        }
        else if ( e.name == "txtHldrPAN"  )
        {        
			e.onkeypress = new Function ("eventHandler('PAN','')") ;	
			continue;
        }  
        else if(
				e.name == "txtHldrEmail")
        {
						
			var genericMask  = "!#$%^&*\\'{}<>[]\\\\`~,;:()?+=|/\"";            
			e.onkeypress = new Function ("eventHandler('EMAIL','"+genericMask +"');") ;

			
			if(e.name == "txtHldrEmail")
				e.onblur = new Function ("ValidateEmailId(document.all('txtHldrEmail'),document.all('txtHldrEmail').value)");
			
			continue;
        }       
        else if(e.name == "txtHldrCity"  ||				
				e.name == "txtHldrCountry"  ||
				e.name == "txtCountry"  ||			
				e.name == "txtHldrState"  
						)
        {
			var genericMask  = "!#$%^&*\\'\"{}~<>1234567890?+=|";            
			e.onkeypress = new Function ("eventHandler('STRING','"+genericMask +"');") ;
			continue;
        }    
         
        else if ((e.name == "txtNatureOfBusiness") )
        {
			var genericMask  = "~!@#$%^&*_\\'{}<>?+=|";                   
			e.onkeypress = new Function ("eventHandler('STRING','"+(genericMask + '"') +"');") ;							
			continue;
        }        
        else
        {
			var genericMask  = "~!@#$%^&*_\\'{}<>?+=|";            
			e.onkeypress = new Function ("eventHandler('STRING','"+genericMask +"');") ;
			continue;
        } 
      }               
	 return true ;      
}

//------------------------------------------------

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

// validate 
function validate()
{	 	
	var sErrMsg="";		
	clearErrorTable();	
	document.all("cmdSaveCopy").style.display="None";	
	
	
					
	//DOCUMENT SUBMITTED 
	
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
		warningMsg = warningMsg + "\n" +  "Documents not submitted \nDo you want to continue?" ;
	}
		
	if(warningMsg != "")
	 {
	   if(!window.confirm(warningMsg))
	    {	
	      warningMsg = "" ;  
	      document.all("cmdSaveCopy").style.display="inline";   
	      return(false);
	    }
	 }	 
	
	warningMsg = "" ;
		
	// MIN REQUIRED FIELS 
	if (document.all("txtHldrName").value.toString() == "")
	{	
			sErrMsg =  "General : Name required";  			
 			populateErrorTable(sErrMsg);		  		 			 			
	}		
	if (document.all("txtHldrName").value.toString() == "")
	{	
			sErrMsg =  "General : Name required";  			
 			populateErrorTable(sErrMsg);		  		 			 			
	}	 		
	if (document.all("txtHldrLastName").value.trim() == "")  
	{		
			sErrMsg =  "General : Last Name required";				
 			populateErrorTable(sErrMsg);		  	 					
	}		
	
	if (document.all("hdnBranch").value.trim()== "" )
	{	 
		sErrMsg =  "General : Branch is required";	
		populateErrorTable(sErrMsg);					
	}

	if ((document.all("lstHldrPriPhoneInd").value.trim() == "") && (document.all("txtHldrPriPhone").value.trim() != ""))
	{
		sErrMsg =  "General: Select Primary Phone Indicator";
 		populateErrorTable(sErrMsg);
	}		
	
	if ((document.all("lstHldrPriPhoneInd").value.trim() != "") && (document.all("txtHldrPriPhone").value.trim() == ""))
	{
		sErrMsg =  "General: Enter Primary Phone No";
 		populateErrorTable(sErrMsg);
 			
	}		
	if ((document.all("lstHldrSecPhoneInd").value.trim() == "") && (document.all("txtHldrSecPhone").value.trim() != ""))
	{
		sErrMsg =  "General: Select Alternate Phone Indicator";
 		populateErrorTable(sErrMsg);
 			
	}		
	if ((document.all("lstHldrSecPhoneInd").value.trim() != "") && (document.all("txtHldrSecPhone").value.trim() == ""))
	{
		sErrMsg =  "General: Enter Alternate Phone Number";
 		populateErrorTable(sErrMsg);
	}
	
	if(document.all("lstProduct").value == 8 && document.all("optNominee").checked == true)
	 {
	  sErrMsg =  "General : Nominee entries are not allowed for this product.";
 	  populateErrorTable(sErrMsg);
	 }
		
	var sMANDATORY_FIU_FIELDS = getKeyValueSetting('MANDATORY_FIU_FIELDS','CSDL') ;
	if ((document.all("txtNatureOfBusiness").value.trim().toString() == "") && (sMANDATORY_FIU_FIELDS == 'Y'))
	{				
		sErrMsg =  "General : Nature Of Business required";
		populateErrorTable(sErrMsg);		 
	}	
		
	
	
	var TaxDeductionStatus = "";
	TaxDeductionStatus = document.all("lstHldrTaxDedStat").value;
	var AcctType = "";
	AcctType = document.all("lstAccntType").value;
		
	if(AcctType == "21")
	{
		//for individual account code only Residential individula will be allowed
		if( TaxDeductionStatus != "2")
		{
			sErrMsg =  "Financial Details : Invalid Tax Deduction Status for selected Account Type.";			
			populateErrorTable(sErrMsg);
		}
	}
	else if(AcctType == "24")
	{
		
		if ( TaxDeductionStatus != "2"  && TaxDeductionStatus != "3"  && TaxDeductionStatus != "4" && TaxDeductionStatus != "10")
		{
			
			sErrMsg =  "Financial Details : Invalid Tax Deduction Status for selected Account Type.";			
			populateErrorTable(sErrMsg);
		}
		
	}
	else if(AcctType == "27")
	{
		if( TaxDeductionStatus != "10" )
		{
			sErrMsg =  "Financial Details : Invalid Tax Deduction Status for selected Account Type.";			
			populateErrorTable(sErrMsg);
		}
	}	
	
	
	
	//-------------------------------
	//if Charge bank selected then Ac No and Type should present	
	//REQUIREMENTS FOR CAPTURING ACCOUNT 	 
	
	if ( document.all("chkRegisterOnly").checked == false)
	{
		if ( document.all("txtHldrAddress1").value.trim() == "" ||
			 document.all("txtHldrCity").value.trim() == ""  ||
			 document.all("txtHldrPIN").value.trim() == ""  ||
			 document.all("txtHldrState").value.trim() == ""  ||
			 document.all("txtHldrCountry").value.trim() == "" 
			) 
		{
			
			sErrMsg =  "General : Holder address incomplete ";			
 			populateErrorTable(sErrMsg);		  			
 					
		}
		//new validations start
		if( document.all("txtHldrPriPhone").value.trim() != "" && document.all("txtHldrSecPhone").value.trim() != "" )
		{
			if(document.all("txtHldrPriPhone").value == document.all("txtHldrSecPhone").value)
			{
				sErrMsg =  "General Details : Primary and Alternate phone cannot be same.";
				populateErrorTable(sErrMsg);	 
			}
		}
		
		
		if(document.all("txtHldrPAN").value == "" || document.all("txtHldrPAN").value.length < 10)
		{
			sErrMsg =  "Financial Details : Invalid PAN for First Holder";
	 		populateErrorTable(sErrMsg);		 
		}		
   }		
}   
		 
		
		if (document.all("lstAcctSubType").value.toString() == "")  
			{
				sErrMsg =  "Account type /subtype required ";
 				populateErrorTable(sErrMsg);		  			 						
			}											
					
		if (document.all("lstHldrTaxDedStat").value < 1 )  
			{
				sErrMsg =  " Tax deduct status required";
 				populateErrorTable(sErrMsg);		  			 							
			}						
		//RBI Approval Date
		if (document.all("txtHldrRBIAppDate").value.trim() == "dd/mm/yyyy" ||
				document.all("txtHldrRBIAppDate").value.trim()=="")  
			{
				sErrMsg =  "RBI Approval Date required";
 				populateErrorTable(sErrMsg);		  			 							
			}						
		//RBI Reference No
		if (document.all("txtHldrRBIRefNo").value.trim() == "")  
			{
				sErrMsg =  "RBI Reference Number required ";
 				populateErrorTable(sErrMsg);		  			 							
			}							
					
						
		//Nationality Code
		if (document.all("lstHldrNationality").value.toString() == "")  
			{
				sErrMsg =  "Nationality required";
 				populateErrorTable(sErrMsg);		  			 							
			}			
		
		//Occupation
		if (document.all("lstHldrOccupation").value.toString() == "")  
			{
				sErrMsg =  "Occupation Info required";
 				populateErrorTable(sErrMsg);		  			 							
			}										
				
	//-----------------------------------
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
		//Holder 

		
		if (document.all("txtHldrDOB").value != "dd/mm/yyyy")
		{
			var BusinessDate = window.parent.frames("Header").document.all('lblCDSLBusinessDate').innerText;
			var ExecutionDate = document.all("txtHldrDOB").value;

			if((isDate(ExecutionDate,"dd-MM-yyyy")) || (isDate(ExecutionDate,"dd/MM/yyyy")))
			{
				var retValCompare = compareDates(ExecutionDate,BusinessDate);
				if(!retValCompare)
				{
					sErrMsg = "General :Applicant DOB must be less or equal to Business Date.";
					populateErrorTable(sErrMsg);
					
				}
				var DateDiff =  getDateDiff(ExecutionDate,BusinessDate) ;
				
				
				if(document.all("lstProduct").value != 8 && document.all("lstAcctSubType").value != 4)
				{
					if(DateDiff < 6570 && !document.all("optGuardian").checked)
					{
						sErrMsg = "Nominee : Enter Guardian Details";
						populateErrorTable(sErrMsg);
					}
				}
				  
				 
			if(DateDiff < 6570  )
			{ 				
				sErrMsg = "General :Applicant DOB incorrect format";
				populateErrorTable(sErrMsg);				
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
			return (true);				
		}	 		 			
}