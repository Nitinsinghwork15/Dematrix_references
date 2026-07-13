
/**********************************************************************/ 
/*Function name :isDigit(theDigit) */ 
/*Usage of this function :test for an digit */ 
/*Input parameter required:thedata=string for test whether is digit */ 
/*Return value :if is digit,return true */ 
/* else return false */ 
/**********************************************************************/ 
function isDigit(theDigit) 
{
ErrorHandlerPageName = "CDSL/Script/util.js";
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
ErrorHandlerPageName = "CDSL/Script/util.js";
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
ErrorHandlerPageName = "CDSL/Script/util.js";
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
return e 
} 
function checkDate(v) 
{ 
ErrorHandlerPageName = "CDSL/Script/util.js";
ErrorHandlerFunctionName = "checkDate";

var s=v.a.value; 
if (isDate(s,0)) //dd/mm/yyyy format 
alert("The inputted date value is valid!"); 
else 
alert("The inputted date value is not valid!"); 
return false; 
} 


function trimLeft(str)
{
	ErrorHandlerPageName = "CDSL/Script/util.js";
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
	ErrorHandlerPageName = "CDSL/Script/util.js";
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
	ErrorHandlerPageName = "CDSL/Script/util.js";
	ErrorHandlerFunctionName = "trim";

	return(trimLeft(trimRight(str))); 
}

String.prototype.trim = function () {
 return this.replace(/^\s*/, "").replace(/\s*$/, "");
 }
 String.prototype.padL = function (nLength, sChar) {
	var sreturn = this;  
	 while (sreturn.length < nLength)	
	 {
		sreturn = String(sChar) + sreturn;  
	 } 
	 return sreturn;
 }             
 function date_onkeydown() 
 {  
	ErrorHandlerPageName = "CDSL/Script/util.js";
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
     	if (text == 8 || text == 46) 
		{//back space
		
			if (!textEl.value.match(/^[mdy0-9]{2}\/[mdy0-9]{2}\/[mdy0-9]{4}$/))               textEl.value = "mm/dd/yyyy";          
				textEl.value = textEl.value.replace(/([mdy\/]*)[0-9]([mdy\/]*)$/,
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
       }
       }
 }
 
function storeCaret (textEl) 
{
	ErrorHandlerPageName = "CDSL/Script/util.js";
	ErrorHandlerFunctionName = "storeCaret";

       if (textEl.createTextRange) 
         textEl.caretPos = document.selection.createRange().duplicate();
}
function moveCaret(field,no) 
{
	ErrorHandlerPageName = "CDSL/Script/util.js";
	ErrorHandlerFunctionName = "moveCaret";

	if (field.createTextRange) 
	{
		var r = field.createTextRange();
		r.moveStart('character', no);
		r.collapse();
		r.select();	
	}
}
	function LoadControlDetails(value)
	{
		ErrorHandlerPageName = "CDSL/Script/util.js";
		ErrorHandlerFunctionName = "LoadControlDetails";

	 	var objHTTP = new ActiveXObject("Microsoft.XMLHTTP")	
		var sURL = "FRM_DescriptionByCode.aspx?MODE=GETINFO&CODE=CLIENTMODIFICATIONS&CODE_VALUE="+value;  
		objHTTP.Open('POST',sURL,false)
		//alert(sURL);	
		objHTTP.Send();
		var szReply = objHTTP.ResponseText;	
	
	 	var objXMLDOM = new ActiveXObject("Microsoft.XMLDOM");
		//alert(szReply);
		if(!objXMLDOM.loadXML(szReply))
		{		
			var Err = "Changed Control Details XML incorrect" ;
			alert(Err);		
		}
		else
		{
			var nodes = objXMLDOM.getElementsByTagName("CTL");	
			for(var i=0 ; i < nodes.length ; i++)
			{				
				var oElement;
				try
				{
					document.all(nodes.item(i).text).style.background="cyan";							
				}catch(e)
				{}
			}
		}
	}
/*
function CacheInstrSearchResult()
{
	alert("inside SCRIPT\util");
		var xmlDoc = new ActiveXObject("MSXML2.DOMDocument");
		xmlDoc.loadXML(XmlCacheInstr.xml) ;
		window.parent.frames("Footer").window.setCacheObject(xmlDoc);
		return;
}	*/
/*
function NavigateCachedInstructions(CurrInstId,Direction,NavigateTo)
{
//	alert("inside SCRIPT\util");
		alert(111);
		var xmlDoc = new ActiveXObject("MSXML2.DOMDocument");
		xmlDoc = window.parent.frames("Footer").window.getCacheObject()
		
		var InstrNode ;
		
		if(NavigateTo != null)
		{
			InstrNode = xmlDoc.selectSingleNode("NewDataSet/INSTRUCTIONS[INST_ID = \""+NavigateTo+"\"]");			
		}
		else
		{
			
			InstrNode = xmlDoc.selectSingleNode("NewDataSet/INSTRUCTIONS[INST_ID = \""+CurrInstId+"\"]");
			
			var RecordId = InstrNode.selectSingleNode("ID").text;
			if(Direction == 'N') 
				//RecordId++;
				RecordId--;
			else
				//RecordId--;
				RecordId++;
				
			InstrNode = xmlDoc.selectSingleNode("NewDataSet/INSTRUCTIONS[ID = \""+RecordId+"\"]");
		
		}
		return InstrNode;
}
*/