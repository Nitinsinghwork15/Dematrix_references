/**********************************************************************/ 
/*Function name :isDigit(theDigit) */ 
/*Usage of this function :test for an digit */ 
/*Input parameter required:thedata=string for test whether is digit */ 
/*Return value :if is digit,return true */ 
/* else return false */ 
/**********************************************************************/ 
function isDigit(theDigit) 
{ 
ErrorHandlerPageName = "Core/Scripts/util.js";
ErrorHandlerFunctionName = "isDigit";

var digitArray = new Array('0','1','2','3','4','5','6','7','8','9'),j; 

for (j = 0; j < digitArray.length; j++) 
{if (theDigit == digitArray[j]) 
return true 
} 
return false 

} 
/*************************************************************************/ 
/*Function name :isPositiveInteger(theString) */ 
/*Usage of this function :test for an +ve integer */ 
/*Input parameter required:thedata=string for test whether is +ve integer*/ 
/*Return value :if is +ve integer,return true */ 
/* else return false */ 
/*function require :isDigit */ 
/*************************************************************************/ 
function isPositiveInteger(theString) 
{ 
ErrorHandlerPageName = "Core/Scripts/util.js";
ErrorHandlerFunctionName = "isPositiveInteger";

var theData = new String(theString) 

if (!isDigit(theData.charAt(0))) 
if (!(theData.charAt(0)== '+')) 
return false 

for (var i = 1; i < theData.length; i++) 
if (!isDigit(theData.charAt(i))) 
return false 
return true 
} 
/**********************************************************************/ 
/*Function name :compareDates(from,to)*/ 
/*Usage of this function :To check from is  less than to */ 
/**********************************************************************/ 
  function compareDates(fromdt,todt){
  ErrorHandlerPageName = "Core/Scripts/util.js";
  ErrorHandlerFunctionName = "compareDates";

  //from = new Date(fromdt); 
  from = convertToDate(fromdt);  
  fromdate = new Date(from.getFullYear(), from.getMonth(), from.getDate()); 
  //to = new Date(todt); 
  to = convertToDate(todt);
  todate = new Date(to.getFullYear(), to.getMonth(), to.getDate()); 
   
   if(fromdate.getTime() > todate.getTime())
     {return false; }
   else{return true;}
}

/*
function get the difference in two dates passed as param; difference in terms of
no of days.
*/
/*
function getDateDiff(fromdt,todt){
ErrorHandlerPageName = "Core/Scripts/util.js";
ErrorHandlerFunctionName = "getDateDiff";
 alert(fromdt);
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
*/
/*
This function only for date format dd/MM/yyyy.
*/
function getDateDiff(fromdt,todt){
  var d1=fromdt.split("/"); 
  var d2=todt.split("/");
  var from = new Date(d1[1]+"/"+d1[0]+"/"+d1[2]); 
  var to = new Date(d2[1]+"/"+d2[0]+"/"+d2[2]);
  var DayDiff = 0;
  DayDiff=(to.getTime()-from.getTime())/1000/3600/24+1;
  //alert(DayDiff);
  return DayDiff;
}
function chkTextFile_onclick(ctrl)
{
//alert(ctrl.document);
//alert((ctrl.document("cmdConfig"));
}
/**********************************************************************/ 
/*Function name :CheckDate(this.value)*/ 
/*Usage of this function :To check entered date is valid or not 
	if not then prompt the message for same and set focus on the 
	date field. 
event : onblur
*/ 
/**********************************************************************/ 
function CheckInputDate(mDateCtrl)
{
ErrorHandlerPageName = "Core/Scripts/util.js";
ErrorHandlerFunctionName = "CheckInputDate";

	var mDate = mDateCtrl.value;
	if(mDate == "dd/mm/yyyy")
	  return;		
	if(!(isDate(mDate,"dd/MM/yyyy")||(mDate =="dd/mm/yyyy")))
	{
	alert("Invalid Date");
	mDateCtrl.focus();
	}
}

function CheckDate(mDateCtrl)
{
ErrorHandlerPageName = "Core/Scripts/util.js";
ErrorHandlerFunctionName = "CheckDate";

	var mDate = mDateCtrl.value;
	if(mDate == "dd/mm/yyyy")
	  return;		
	if(!(isDate(mDate,"dd/MM/yyyy")||(mDate =="dd/mm/yyyy")))
	{
	alert("Invalid Date");
	mDateCtrl.focus();
	}
}

/**********************************************************************/ 
/*Function name :isDate(s,f) */ 
/*Usage of this function :To check s is a valid format */ 
/*Input parameter required:s=input string */ 
/* f=input string format */ 
/* =1,in mm/dd/yyyy format */ 
/* else in dd/mm/yyyy */ 
/*Return value :if is a valid date return 1 */ 
/* else return 0 */ 
/*Function required :isPositiveInteger() */ 
/**********************************************************************/ 
function isDate(s,f) 
{
ErrorHandlerPageName = "Core/Scripts/util.js";
ErrorHandlerFunctionName = "isDate";

var a1=s.split("/"); 
var a2=s.split("-"); 
var e=true; 
if ((a1.length!=3) && (a2.length!=3)) 
{ 
e=false; 
} 
else 
{if (a1.length==3) 
var na=a1; 
if (a2.length==3) 
var na=a2; 
if (isPositiveInteger(na[0]) && isPositiveInteger(na[1]) && isPositiveInteger(na[2])) 
{ if (f==1) 
{var d=na[1],m=na[0]; 
} 
else 
{var d=na[0],m=na[1]; 
} 
var y=na[2]; 
if (((e) && (y<1753)||y.length>4)) 
e=false 
if (e) 
{ 
v=new Date(m+"/"+d+"/"+y); 
if (v.getMonth()!=m-1) 
e=false; 
} 
} 
else 
{ 
e=false; 
} 
} 
return e 
} 
function checkDate(v) 
{ 
ErrorHandlerPageName = "Core/Scripts/util.js";
ErrorHandlerFunctionName = "checkDate";

var s=v.a.value; 
if (isDate(s,0)) //dd/mm/yyyy format 
alert("The inputted date value is valid!"); 
else 
alert("The inputted date value is not valid!"); 
return false; 
} 

/**********************************************************************/ 
/*Function name :convertToDate(s,f) */ 
/*Usage of this function :To check s is a valid format */ 
/*Input parameter required:s=input string */ 
/* f=input string format */ 
/* =1,in mm/dd/yyyy format */ 
/* else in dd/mm/yyyy */ 
/*Return value :if is a valid date return date */ 
/* else return null */ 
/*Function required :isPositiveInteger() */ 
/**********************************************************************/ 
function convertToDate(s,f) 
{
	ErrorHandlerPageName = "Core/Scripts/util.js";
	ErrorHandlerFunctionName = "ConvertToDate";

	var a1=s.split("/"); 
	var a2=s.split("-"); 
	var e=true; 
	var retVal = new Date();
	if ((a1.length!=3) && (a2.length!=3)) 
	{ 
	e=false; 
	} 
	else 
	{if (a1.length==3) 
	var na=a1; 
	if (a2.length==3) 
	var na=a2; 
	if (isPositiveInteger(na[0]) && isPositiveInteger(na[1]) && isPositiveInteger(na[2])) 
	{ if (f==1) 
	{var d=na[1],m=na[0]; 
	} 
	else 
	{var d=na[0],m=na[1]; 
	} 
	var y=na[2]; 
	if (((e) && (y<1000)||y.length>4)) 
	e=false 
	if (e) 
	{ 
	v=new Date(m+"/"+d+"/"+y); 
	if (v.getMonth()!=m-1) 
	e=false; 
	} 
	} 
	else 
	{ 
	e=false; 
	} 
	} 
	if(e)
		retVal = v;
	else
		retVal = null;	
		
	return retVal 
} 

function trimLeft(str)
{
	ErrorHandlerPageName = "Core/Scripts/util.js";
	ErrorHandlerFunctionName = "trimLeft";

	var instr = String(str);
	var outstr = '';
	var len = instr.length;	
	for(i=0;i<len;i++)
	{		
		if(instr.charAt(i) != ' ')
			break;
	}
	outstr = instr.substr(i,len)	
	return outstr;
}
function trimRight(str)
{
	ErrorHandlerPageName = "Core/Scripts/util.js";
	ErrorHandlerFunctionName = "trimRight";

	var instr = String(str);
	var outstr = '';
	var len = instr.length;	
	for(i=len;i>0;i++)
	{		
		if(instr.charAt(i) != ' ')
			break;
	}
	outstr = instr.substr(0,i)	
	return outstr;
}
function trim(str)
{
	ErrorHandlerPageName = "Core/Scripts/util.js";
	ErrorHandlerFunctionName = "trim";

	return(trimLeft(trimRight(str))); 
}


function ValidateDates(FromDate,ToDate)
{
ErrorHandlerPageName = "Core/Scripts/util.js";
ErrorHandlerFunctionName = "ValidateDates";

var sErrors="";

if(isDate(FromDate,"dd/MM/yyyy")||(FromDate =="dd/mm/yyyy"))
	{
	}
	else
	{
	sErrors = "\n\tInvalid From Date";
	}
if(isDate(ToDate,"dd/MM/yyyy")||(ToDate =="dd/mm/yyyy"))
	{
	}
	else
	{
	sErrors += "\n\tInvalid To Date";
	}
	
	return sErrors;
}

function ValidateDate(mDate)
{
	ErrorHandlerPageName = "Core/Scripts/util.js";
	ErrorHandlerFunctionName = "ValidateDate";

	if(isDate(mDate,"dd/MM/yyyy")||(mDate =="dd/mm/yyyy"))
	{
	return true;
	}
	else
	{
	return false;
	}
}


function date_onkeydown() 
 {  
	ErrorHandlerPageName = "Core/Scripts/util.js";
	ErrorHandlerFunctionName = "date_onkeydown";

	textEl = event.srcElement;
    text = event.keyCode;
    storeCaret(textEl);
	
	if(text=='27')
	{
	textEl.value = 'dd/mm/yyyy';
	moveCaret(textEl,0);
    return;
	}

	var str = document.selection.createRange().text;
    if(str.length > 0)
    {
     	window.event.returnValue = 0;   
     	 moveCaret(textEl,0);
		return;     
	}
     
     var pos=0;
     
     if(text == 46)
     {
     event.keyCode = 0;
		return 0;
     }
     
     	if (text == 8 || text == 46) 
		{//back space
		
			if (!textEl.value.match(/^[mdy0-9]{2}\/[mdy0-9]{2}\/[mdy0-9]{4}$/))               textEl.value = "mm/dd/yyyy";          
				textEl.value = textEl.value.replace("","");
				/*textEl.value = textEl.value.replace(/([mdy\/]*)[0-9]([mdy\/]*)$/,
				function ($0, $1, $2) 
				{                    
					var idx = textEl.value.search(/([mdy\/]*)[0-9]([mdy\/]*)$/);                  
					if (idx >= 5) 
					{   pos=pos-1;
						return $1 + "y" + $2;                    
					} 
					else if (idx >= 2) 
					{	pos=pos-1;
						return $1 + "m" + $2;
					}
					else 
					{   pos=pos-1;
						return $1 + "d" + $2;
					}
				}
				);
				*/
				window.event.returnValue = 0;   
				return;     
			}
        
     
     if (!window.event.shiftKey && !window.event.ctrlKey && !window.event.altKey) 
		{		
      var caretPos = textEl.caretPos;
      var s = textEl.createTextRange();
      var oldValue = textEl.value ;
      var newVal;

      if((text > 47) && (text < 58))
		newVal = text - 48;
      if((text > 95) && (text < 106))
		newVal = text - 96;
      
     
     
     	if(((text > 47) && (text < 58))|| ((text > 95) && (text < 106))||(text == 8) )
     	{
			document.selection.clear();
		}
		else
		{
			return;
		}
		
     
       if (textEl.createTextRange && textEl.caretPos) {
         var caretPos = textEl.caretPos;
         caretPos.text = 
           caretPos.text.charAt(caretPos.text.length - 1) == ' ' ? text +'$' : '|';
             var s = textEl.value;

             var r="|";
             
             var t = s.lastIndexOf(r);
             
             if(t == 2 || t== 5)
             {
             s = s.replace(s.substring(t,t+2),'/|');
             }
             t = s.lastIndexOf(r);
      
           if((t==0) && ((newVal) > 3))
             {
				event.keyCode =0;
				newVal = oldValue.substring(t,t+1);
				t = t-1;	
             }
     
				if((t==1)&&(s.substring(0,1)==3) && ((newVal) > 1))
				{
						event.keyCode =0;
						newVal = oldValue.substring(t,t+1);
						t = t-1;
				}
             
				if((t==3)&& ((newVal) > 1))
				{
						event.keyCode =0;
						newVal = oldValue.substring(t,t+1);
						t = t-1;
				}
             
				if((t==4) && (s.substring(3,4)==1) && ((newVal) > 2))
				{
						event.keyCode =0;
						newVal = oldValue.substring(t,t+1);
						t = t-1;
				}
             
             if((t==6) && ((newVal) < 1))
             {
			  	event.keyCode =0;
				newVal = oldValue.substring(t,t+1);
				t = t-1;	
             }
             
				if((t==7)&& (s.substring(6,7)==1) && ((newVal) < 8))
				{
						event.keyCode =0;
						newVal = oldValue.substring(t,t+1);
						t = t-1;
				}
             
	
             s = s.replace(r,newVal);
             textEl.value = s;
             moveCaret(textEl,t+1);
             if(t==-1)
				moveCaret(textEl,10);
		
       }
       }
 }

var mainWindow;
if (window.name == "main" ||
    window.name == "StatusBar" ||
    window.name == "FooterMiscLink" ||
    window.name == "Footer" ||
    window.name == "Header")
    mainWindow = window;
else mainWindow = window.opener;

function storeCaret (textEl) 
{
	ErrorHandlerPageName = "Core/Scripts/util.js";
	ErrorHandlerFunctionName = "storeCaret";

       if (textEl.createTextRange) 
         textEl.caretPos = document.selection.createRange().duplicate();
}
function moveCaret(field,no) 
{
	ErrorHandlerPageName = "Core/Scripts/util.js";
	ErrorHandlerFunctionName = "moveCaret";

	if (field.createTextRange) 
	{
	var r = field.createTextRange();
	r.moveStart('character', no);
	r.collapse();
	r.select();	
	}
}

function txtClientDpId_onkeydown() 
{  
	ErrorHandlerPageName = "Core/Scripts/util.js";
	ErrorHandlerFunctionName = "txtClientDpId_onkeydown";

     textEl = event.srcElement;
     text = event.keyCode;
     storeCaret(textEl);

	var str = document.selection.createRange().text;
    if(str.length > 0)
    {
     	window.event.returnValue = 0;   
     	 moveCaret(textEl,0);
		return;     
    }
     
     var pos=0;
     
     if(text == 46)
     {
		event.keyCode = 0;
		return 0;
     }
     	if (text == 8 || text == 46) 
		{//back space
				window.event.returnValue = 0;   
				return;     
		}
     
     if (!window.event.shiftKey && !window.event.ctrlKey && !window.event.altKey) 
		{		
      var caretPos = textEl.caretPos;
      var s = textEl.createTextRange();
      var oldValue = textEl.value ;
      var newVal;

      if((text > 47) && (text < 58))
		newVal = text - 48;
      if((text > 95) && (text < 106))
		newVal = text - 96;

     	if(((text > 47) && (text < 58))|| ((text > 95) && (text < 106))||(text == 8) )
     	{
			document.selection.clear();
		}
		else
		{
			return;
		}
		
     
       if (textEl.createTextRange && textEl.caretPos) {
         var caretPos = textEl.caretPos;
         caretPos.text = 
           caretPos.text.charAt(caretPos.text.length - 1) == ' ' ? text +'$' : '|';
             var s = textEl.value;

             var r="|";
             var t = s.lastIndexOf(r);
             if(t<6) 
             {
			  	event.keyCode =0;
			  	//alert(t);
				newVal = oldValue.substring(t,t+1);
				t = t-1;	
             }
             
             s = s.replace(r,newVal);
             textEl.value = s;
             moveCaret(textEl,t+1);
             if(t==-1)
				moveCaret(textEl,10);
		
       }
       }
 }



function ShowMessage(Msg)
{
	ErrorHandlerPageName = "Core/Scripts/util.js";
	ErrorHandlerFunctionName = "ShowMessage";

	alert(Msg);
	//document.all("divErrors").style.display ="block";
}


function SessionExpire()
{		
	ErrorHandlerPageName = "Core/Scripts/util.js";
	ErrorHandlerFunctionName = "SessionExpire";

	alert('Session is expired. Please login again. ');	
	window.onerror = function HandleJSErrorOnSessionExpire() {return true;}
	
	if(window.parent.parent.name!= "")
	return;
	var objXmlDom = new ActiveXObject("Microsoft.XMLDOM");
	var objHTTP = new ActiveXObject("Microsoft.XMLHTTP");
	var szURL = "Login.aspx?ERR=SESSION TIMEOUT";
	var szHttpMethod = "POST";
	var szRequest = "";
	objHTTP.Open(szHttpMethod, szURL, false);
	objHTTP.SetRequestHeader("Content-Type", "application/x-www-form-urlencoded");
	objHTTP.Send(szRequest);
	
	var SSOUserId = parent.window.document.all("hdnSSOUserId").value;
	var SSOURL    = parent.window.document.all("hdnSSOUrl").value;	
	
	if(SSOUserId != "" && SSOUserId != "-1")
	{
		window.parent.location  = SSOURL;
	}
	else
	{
		window.parent.parent.location.reload();
	}
}

function CopyTo(mVal,ctrl)
{
	ErrorHandlerPageName = "Core/Scripts/util.js";
	ErrorHandlerFunctionName = "CopyTo";

	document.all(ctrl).value=mVal;
}

function ClearDescription(ctrl)
{
	ErrorHandlerPageName = "Core/Scripts/util.js";
	ErrorHandlerFunctionName = "ClearDescription";

	document.all(ctrl).value="";
}
function setFocusOnControl(ctrl)
{	
	ErrorHandlerPageName = "Core/Scripts/util.js";
	ErrorHandlerFunctionName = "setFocusOnControl";

	try
	{	
		if(ctrl != "undefined")
		{
			if((ctrl.style.visibility!="hidden")
			 && (ctrl.style.display !="none")
			 && (!ctrl.disabled))
			ctrl.focus();	         
		}
	}
	catch(e)
	{
	}
			
}
function SetReportConfig(oRetValue)
{
	ErrorHandlerPageName = "Core/Scripts/util.js";
	ErrorHandlerFunctionName = "SetReportConfig";

	if(oRetValue == null)
	{							
		return ;
	}
	else 
	{				
		// set values 	
		document.all("hdnTopMargin").value = oRetValue.topMargin ;
		document.all("hdnLeftMargin").value = oRetValue.leftMargin;
		document.all("hdnCharsPerRow").value = oRetValue.colPerLine;
		document.all("hdnLinesPerPage").value = oRetValue.linesPerPage;
		document.all("hdnPrintedStny").value = oRetValue.printedStationary;										
	    // new values set 				                
		document.all("hdnBottomMargin").value = oRetValue.bottomMargin ;					
		document.all("hdnRightMargin").value=  oRetValue.RightMargin ;
		document.all("hdnFormFeed").value=  oRetValue.formFeed ;				
		return ;
	}
}

function addZerosToLeft(ctrl)
{
	ErrorHandlerPageName = "Core/Scripts/util.js";
	ErrorHandlerFunctionName = "addZerosToLeft";

	if(ctrl.value.length==0)
		return;
	var ctrlValue = ctrl.value;
	var Zeros= '';
	for(var i=0;i < ctrl.maxLength - ctrlValue.length;i++)
	{
		Zeros=Zeros+'0';
	}
	ctrl.value= Zeros + ctrl.value;
}

function autoFillSeries(SeedCtrl)
{
	ErrorHandlerPageName = "Core/Scripts/util.js";
	ErrorHandlerFunctionName = "autoFillSeries";

	var SeedCtrlName = SeedCtrl.name;
	var SeedCtrlValue = SeedCtrl.value;
	alert(SeedCtrlName);
	var CtrlList = document.all(SeedCtrlName);
	alert(CtrlList.length);
	if(CtrlList(0) == SeedCtrl)
	{
		for(var i=1;i<CtrlList.length;i++)
		{
			CtrlList(i).value = (SeedCtrlValue * 1)+ (i*1);
		}
	}
}

function CheckDpId(mCtrl)
{
	ErrorHandlerPageName = "Core/Scripts/util.js";
	ErrorHandlerFunctionName = "CheckDpId";

	var CdslDpId = window.parent.frames("Header").document.all('lblCdslDpId').innerText;
	var mDpId = mCtrl.value;

	if(mDpId.substring(0,2) == "IN")
	{
		if(mDpId.length<8)
		{
			alert("Invalid DP Id");
			mCtrl.focus();
		}
		else
			return;
	}

	if((mDpId.length<8)||(CdslDpId.substring(0,6)!=mDpId.substring(0,6)))
	{
		alert("Invalid DP Id");
		mCtrl.focus();
	}
}
function trimCharge(strCharge) 
	{
	ErrorHandlerPageName = "Core/Scripts/util.js";
	ErrorHandlerFunctionName = "trimCharge";

	var sCharge=strCharge.split("."); 
	var elem;
	elem=sCharge[0]+ '.'+ sCharge[1].substr(0,2);
	return elem; 
} 

function RenderXslt(XML,styleSheet,DIVID)
{	
	ErrorHandlerPageName = "Core/Scripts/util.js";
	ErrorHandlerFunctionName = "RenderXslt";

	var xml = new ActiveXObject("Microsoft.XMLDOM");
	var xsl = new ActiveXObject("Microsoft.XMLDOM");
	
	xml.async = false
	xml.loadXML(XML)// Load XSL
	xsl.async = false
	xsl.load(styleSheet)// Transform
	document.all(DIVID).innerHTML=xml.transformNode(xsl);
}
		
		
	// function to check is inst consideration required.
	
	function IsConsiderationRequired(mReason)
	{			
		ErrorHandlerPageName = "Core/Scripts/util.js";
		ErrorHandlerFunctionName = "IsConsiderationRequired";

		if(mReason.match("GIFT")== "GIFT")
			return false;
		else if(mReason.match("DONATION")== "DONATION")
			return false;
		else
			return true;		
}	
function getKeyValueSetting(mKey, mDpType) {
    if (mainWindow != null) {
        return mainWindow.parent.frames("Footer").window.getKeyValueSetting(mKey, mDpType);
    }
}
/// Verify PAN Online.		
	function ValidatePANOnline(PANNo,DPNAME,HLDRNAME,DOB)
    {        
		ErrorHandlerPageName = "Core/Scripts/util.js";
		ErrorHandlerFunctionName = "ValidatePANOnline";

		var ValidatePANOnline = getKeyValueSetting('VALIDATE_PAN_ONLINE',DPNAME); 
		var sRequest = "";						
		if(ValidatePANOnline == "Y")
		{
			var ValidatePANOnlineUrl = getKeyValueSetting('ONLINE_PAN_VERIFICATION_URL',DPNAME); 
			if(ValidatePANOnlineUrl != "")
            {	
                //old
                //sRequest = sRequest + "<PANDTLS><PANNO>" + PANNo + "</PANNO></PANDTLS>";
                sRequest = sRequest + "<PANDTLS><PANNO>" + PANNo + "</PANNO></PANDTLS>&PAN_HDL_DOB=" + DOB + "&PAN_NAME_ON_CARD=" + HLDRNAME;
                
				var objHTTP = new ActiveXObject("Microsoft.XMLHTTP");	
				var sURL	= ValidatePANOnlineUrl+"?VALIDATE_PAN_REQ_XML="+ sRequest;				
				objHTTP.Open('POST',sURL,false)
				objHTTP.Send()
				
				var sResponse = objHTTP.ResponseText;			
				if (objHTTP.status != 200)
				{
					sResponse = "";
					alert("Error in Processing Request. Status Code " + objHTTP.status);
					return null;
				}
				else
				{						
					var objXmlDom = new ActiveXObject("Microsoft.XMLDOM");
                    if (!objXmlDom.loadXML(sResponse)) {
                        var sErr = "Response String is not valid";
                        alert(sErr);
                        return null;
                    }
                    else {
                        sResponse = sResponse.replace("#HLDRNAME#", HLDRNAME);
                        winPAN = window.open('', '', 'width=800,height=250,left=100');
                        sResponse = "<html><title>Online PAN Verification Details</title><body><p><b>Online PAN verification Details</b></p>" + sResponse;
                        sResponse = sResponse + "<br /><br /><center><input type='button' value='OK' onclick='window.close();' style='width: 90px' /></center></body></html>";
                        winPAN.document.write(sResponse);
                        return true;
                    }
				}								
			}
			else
			{
				alert("Unable to verify PAN online due to Online PAN Verification Url is not configured.");
				return false;
			}
		}
		else
		{
			alert("Unable to verify PAN online due to online PAN verification option is not available.");
			return false;
		}
	}
	
	// Verifying Quantity
	function ValidateQuantity(Qty)
	{	
		ErrorHandlerPageName = "Core/Scripts/util.js";
		ErrorHandlerFunctionName = "ValidatePANOnline";
		
		var DecimalPointPos = Qty.indexOf(".");
		//alert(DecimalPointPos);
		if(DecimalPointPos != -1)
		{
			if(DecimalPointPos > 12)
			{
				alert("Please enter valid quantity, Quantity exceeding maximum limit.");
				return false;
			}
			else
			{
				return true;
			}
		}
		else
		{
			if(Qty.length > 12)	
			{
				alert("Please enter valid quantity, Quantity exceeding maximum limit.");
				return false;
			}
			else
			{
				return true;
			}
		}
		
	}
	
	
			String.prototype.trim = function () {
 return this.replace(/^\s*/, "").replace(/\s*$/, "");
    }


function getEstimatedStampDuty(considerationAmount, StampDutyRate) {
    debugger;
    ErrorHandlerPageName = "Core/Scripts/util.js";
    ErrorHandlerFunctionName = "getEstimatedStampDuty";

    if ((considerationAmount == 0) || (considerationAmount.length == 0)) {
        alert("Invalid Amount");
        return;
    }
    var sEstStpDuty = "Estimated Stamp Duty Details \n";
    sEstStpDuty += "-------------------------------\n";
    sEstStpDuty += "Stamp Duty : " + StampDutyRate + "%\n";
    sEstStpDuty += "Amount : Rs. " + considerationAmount + "\n\n";
    sEstStpDuty += "Estimated Stamp Duty :Rs. " + parseFloat(((StampDutyRate / 100) * considerationAmount)).toFixed(4);
    
    alert(sEstStpDuty);
    return;
}