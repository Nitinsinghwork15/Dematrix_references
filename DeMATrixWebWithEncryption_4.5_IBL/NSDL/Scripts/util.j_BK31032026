var ShowSignature = true;
var ShowSignatureToBranches = false;
var sHeadOfficeLocationId = '000000';
/**********************************************************************/ 
/*Function name :ShowSignatureToBranch(BranchCode) */ 
/*Usage of this function : validating whteher the signature is visible to branch or not */ 
/*Input parameter required: BranchCode */ 
/*Return value :true or false */ 
/**********************************************************************/ 
	
function showSignatureToBranch(BranchCode) 
{ 
	ErrorHandlerPageName = "NSDL/Scripts/util.js";
	ErrorHandlerFunctionName = "showSignatureToBranch";

	ShowSignature=getKeyValueSetting('ShowSignature','NSDL') ;
	ShowSignatureToBranches=getKeyValueSetting('ShowSignatureToBranches','NSDL') ;

	//incase the signature display is set off for all branches
	if(ShowSignature==false)
	{
		return false;
	}
	
	if(ShowSignatureToBranches == true)
	{
		return true;
	}
	else if((ShowSignatureToBranches == false) && (BranchCode == sHeadOfficeLocationId))
	{
		return true;
	}
	else
	{
		return false;
	}
}

/**********************************************************************/ 
/*Function name :isDigit(theDigit) */ 
/*Usage of this function :test for an digit */ 
/*Input parameter required:thedata=string for test whether is digit */ 
/*Return value :if is digit,return true */ 
/* else return false */ 
/**********************************************************************/ 
function isDigit(theDigit) 
{ 
	ErrorHandlerPageName = "NSDL/Scripts/util.js";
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
ErrorHandlerPageName = "NSDL/Scripts/util.js";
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
ErrorHandlerPageName = "NSDL/Scripts/util.js";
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
ErrorHandlerPageName = "NSDL/Scripts/util.js";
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
	ErrorHandlerPageName = "NSDL/Scripts/util.js";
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
	ErrorHandlerPageName = "NSDL/Scripts/util.js";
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
	ErrorHandlerPageName = "NSDL/Scripts/util.js";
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
	ErrorHandlerPageName = "NSDL/Scripts/util.js";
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
			textEl.value = textEl.value.replace("","");
			/*	textEl.value = textEl.value.replace(/([mdy\/]*)[0-9]([mdy\/]*)$/,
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
				);*/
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
 
function storeCaret (textEl) 
{
	ErrorHandlerPageName = "NSDL/Scripts/util.js";
	ErrorHandlerFunctionName = "storeCaret";

       if (textEl.createTextRange) 
         textEl.caretPos = document.selection.createRange().duplicate();
}
function moveCaret(field,no) 
{
	ErrorHandlerPageName = "NSDL/Scripts/util.js";
	ErrorHandlerFunctionName = "moveCaret";

	if (field.createTextRange) 
	{
		var r = field.createTextRange();
		r.moveStart('character', no);
		r.collapse();
		r.select();	
	}
}

 
 function setFocusOnControl(ctrl)
{	
	ErrorHandlerPageName = "NSDL/Scripts/util.js";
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

var mainWindow;
if(window.name == "main" || 
window.name =="StatusBar"  || 
window.name =="FooterMiscLink"  || 
window.name =="Footer"  || 
window.name =="Header")
	mainWindow = window;
else mainWindow = window.opener;


//

function CacheCmBpCcDetails()
{		
	ErrorHandlerPageName = "NSDL/Scripts/util.js";
	ErrorHandlerFunctionName = "CacheCmBpCcDetails";

		var xmlCmBpCc = mainWindow.parent.frames("Footer").document.all('xmlCmBpCcDtls');
		
		if(xmlCmBpCc.innerText == "")
		{
		var objXmlDom = new ActiveXObject("Microsoft.XMLDOM");
		var objHTTP = new ActiveXObject("Microsoft.XMLHTTP");
		var szURL = "DataCacheCmBp.aspx?CmBpId=";
		var szHttpMethod = "POST";
		var szRequest = "";
		
		objHTTP.Open(szHttpMethod, szURL, false);
		objHTTP.SetRequestHeader("Content-Type", "application/x-www-form-urlencoded");
		objHTTP.Send(szRequest);
		
		var szReply = objHTTP.ResponseText;		
		//xmlCmBpCc.innerText=objHTTP.ResponseText;
		if (objHTTP.status != 200)
		{
			szReply = "";
			alert("status " + objHTTP.status);
			return;
		}	
		if (!objXmlDom.loadXML(szReply))
		{
			var sErr = "Unable to get CmBpCc Cache Details, Response XML String is messed up." ;
			alert(sErr);
			return;
		}
		xmlCmBpCc.innerText=szReply;
		}
		return;
	}

function CacheInstrSearchResult()
{
	ErrorHandlerPageName = "NSDL/Scripts/util.js";
	ErrorHandlerFunctionName = "CacheInstrSearchResult";

		var xmlDoc = new ActiveXObject("MSXML2.DOMDocument");
		xmlDoc.loadXML(XmlCacheInstr.xml) ;
		mainWindow.parent.frames("Footer").window.setCacheObject(xmlDoc);
		return;
}		
function NavigateCachedInstructions(CurrInstId,Direction,NavigateTo)
{
	ErrorHandlerPageName = "NSDL/Scripts/util.js";
	ErrorHandlerFunctionName = "NavigateCachedInstructions";

		var xmlDoc = new ActiveXObject("MSXML2.DOMDocument");
		xmlDoc = mainWindow.parent.frames("Footer").window.getCacheObject()
		
		var InstrNode ;
		
		if(NavigateTo != null)
		{NewDataSet
			InstrNode = xmlDoc.selectSingleNode("/INSTRUCTIONS[INST_ID = \""+NavigateTo+"\"]");			
		}
		else
		{
			InstrNode = xmlDoc.selectSingleNode("NewDataSet/INSTRUCTIONS[INST_ID = \""+CurrInstId+"\"]");
			var RecordId = InstrNode.selectSingleNode("ID").text;
			
			if(Direction == 'N') 
				RecordId++;
			else
				RecordId--;
			
			InstrNode = xmlDoc.selectSingleNode("NewDataSet/INSTRUCTIONS[ID = \""+RecordId+"\"]");
		}
	
		return InstrNode;
}



/*
function CacheCmBpCcDetails()
{
		var xmlCmBpCc = window.parent.frames("Footer").document.all('xmlCmBpCcDtls');
		var objXmlDom = new ActiveXObject("Microsoft.XMLDOM");
		objXmlDom.load("Config.xml");
		xmlCmBpCc.innerText = "";
		if(xmlCmBpCc.innerText == "")
		{
		var nodes = objXmlDom.getElementsByTagName("PARAM[@NAME=\"LOADCACHE\"]");						
		var ParamName = nodes.item(0).getAttribute("NAME");
		var ParamValue =  nodes.item(0).getAttribute("VALUE");
			if((ParamName == "LOADCACHE") && (ParamValue == "N"))
			{
				alert(objXmlDom.xml);		
				xmlCmBpCc.innerText=objXmlDom.xml;	
				return;		
			}
			else
			{
				var objHTTP = new ActiveXObject("Microsoft.XMLHTTP");
				var szURL = "DataCacheCmBp.aspx?CmBpId=";
				var szHttpMethod = "POST";
				var szRequest = "";
				
				objHTTP.Open(szHttpMethod, szURL, false);
				objHTTP.SetRequestHeader("Content-Type", "application/x-www-form-urlencoded");
				objHTTP.Send(szRequest);
				
				var szReply = objHTTP.ResponseText;		
				
				if (objHTTP.status != 200)
				{
					szReply = "";
					alert("status " + objHTTP.status);
					return;
				}	
				if (!objXmlDom.loadXML(szReply))
				{
					var sErr = "Response XML String is messed up" ;
					alert(sErr);
					return;
				}
				xmlCmBpCc.innerText=szReply;
			}
		}
		return;
	}
*/	
	
	
	
	function getCcId(CmBpId)
	{
		ErrorHandlerPageName = "NSDL/Scripts/util.js";
		ErrorHandlerFunctionName = "getCcId";

		var xmlCmBpCc = mainWindow.parent.frames("Footer").document.all('xmlCmBpCcDtls');
		var objTypesXMLDOM = new ActiveXObject("Microsoft.XMLDOM");	
		if(!objTypesXMLDOM.loadXML(xmlCmBpCc.innerText))
		{		
		var Err = "XML string incorrect " ;
		alert(Err);		
		}
		else
		{
		var nodes = objTypesXMLDOM.getElementsByTagName("Cc/Cmbp");	
			for(var i=0 ; i < nodes.length ; i++)
			{	
				if (nodes.item(i).attributes.item(0).text == CmBpId )
				{
					return(nodes.item(i).parentNode.attributes.item(0).text);
				}	
			}	
			alert("Warning : Invalid of Inactive CM BP Id");	
			return null;
		}
	}
	
	function getCmCcId(ClientId)
	{
		ErrorHandlerPageName = "NSDL/Scripts/util.js";
		ErrorHandlerFunctionName = "getCmCcId";

		var xmlCmBpCc = mainWindow.parent.frames("Footer").document.all('xmlCmBpCcDtls');
		var objTypesXMLDOM = new ActiveXObject("Microsoft.XMLDOM");	
		if(!objTypesXMLDOM.loadXML(xmlCmBpCc.innerText))
		{		
		var Err = "XML string incorrect " ;
		alert(Err);		
		}
		else
		{
		var nodes = objTypesXMLDOM.getElementsByTagName("CmCc/Cc/Cm");	
			for(var i=0 ; i < nodes.length ; i++)
			{	
				if (nodes.item(i).attributes.item(0).text == ClientId )
				{
					return(nodes.item(i).parentNode.attributes.item(0).text);
				}	
			}	
			return null;
		}
	}
	
	function populateCcInfo(lstCcInfo,lstMarketType)
		{	
			ErrorHandlerPageName = "NSDL/Scripts/util.js";
			ErrorHandlerFunctionName = "populateCcInfo";
		
			var mlstCcInfo = document.getElementById(lstCcInfo);
			var xmlCmBpCc = mainWindow.parent.frames("Footer").document.all('xmlCmBpCcDtls');
			var objTypesXMLDOM = new ActiveXObject("Microsoft.XMLDOM");		
			if(!objTypesXMLDOM.loadXML(xmlCmBpCc.innerText))
			{		
			var Err = "XML string incorrect " ;
			alert(Err);		
			}
			else
			{
				var nodes = objTypesXMLDOM.getElementsByTagName("CC_MKT/CC");	
				for(var i=0 ; i < nodes.length ; i++)
				{	
				newoption = document.createElement("OPTION");
				newoption.value = nodes.item(i).attributes.item(0).text ;
				//newoption.text= nodes.item(i).attributes.item(0).text ;
				newoption.text = nodes.item(i).attributes.item(1).text + " (" + newoption.value +")" ;
				mlstCcInfo.add(newoption);											
				}	
			}			
	}
	
	function CcInfo_onchange(lstCcInfo,lstMarketType)
		{
		ErrorHandlerPageName = "NSDL/Scripts/util.js";
		ErrorHandlerFunctionName = "CcInfo_onchange";

		var mlstCcInfo = document.getElementById(lstCcInfo);
		mlstMarketType = document.getElementById(lstMarketType);
		var xmlCmBpCc = mainWindow.parent.frames("Footer").document.all('xmlCmBpCcDtls');
				
		var lstElement = mlstCcInfo
		var selectedItem = lstElement.value;			
		var objTypesXMLDOM = new ActiveXObject("Microsoft.XMLDOM");	
		var OptionSize = mlstMarketType.options.length-1 ;
		
		for (var i= OptionSize; i>0; i--)		  
		mlstMarketType.remove(i);			
		
		if(!objTypesXMLDOM.loadXML(xmlCmBpCc.innerText))
		{		
		var Err = "XML string incorrect " ;
		alert(Err);		
		}
		else
		{
		var nodes = objTypesXMLDOM.getElementsByTagName("CC_MKT/CC");	
						
		var listsize = mlstMarketType.options.length-1
			
			for(var i=0 ; i < nodes.length ; i++)
			{	
					if (nodes.item(i).attributes.item(0).text == selectedItem )
					{
						for(var j=0 ; j < nodes.item(i).childNodes.length ; j++)
						{
						
						newoption = document.createElement("OPTION");			
						newoption.value = nodes.item(i).childNodes.item(j).attributes(0).text;// nodes.item(i).attributes.item(0).text ;										
						newoption.text = nodes.item(i).childNodes.item(j).attributes(1).text  + " ("+ newoption.value + ")";//nodes.item(i).attributes.item(1).text  ;			
						mlstMarketType.add(newoption);				
						}
					}			
				}
			}	
		}
	function ReleaseInstruction(InstCode,InstId,ClientTimeStamp,var1)
	{
		ErrorHandlerPageName = "NSDL/Scripts/util.js";
		ErrorHandlerFunctionName = "ReleaseInstruction";

		var flag = confirm("Do you wish to release current instruction ?");
		var1 = 100;
		if(flag==false)
		return ;
			var objHTTP = new ActiveXObject("Microsoft.XMLHTTP")	
			var sURL = "INST_Search.aspx?OP_ID=Release&InstCode="+InstCode.trim()+"&InstId="+InstId.trim()+"&ClientTime="+ClientTimeStamp;  
			objHTTP.Open('POST',sURL,false)
			objHTTP.Send()
			var szReply = objHTTP.ResponseText;			
			if (objHTTP.status != 200)
			{
				//failure
				szReply = "";
				alert("Error in Processing Request. Status Code " + objHTTP.status);
				return null;
			}
			var objXmlDom = new ActiveXObject("Microsoft.XMLDOM");
			if (!objXmlDom.loadXML(szReply))
			{
				var sErr = "Response String is not valid" ;
				alert(sErr);		
				return null;
			}

			var nodeResType = objXmlDom.getElementsByTagName("RES/RELEASE");
			var nodeResCode = objXmlDom.getElementsByTagName("RES/RESCODE");
			var msg = nodeResType.item(0).text;
			var code = nodeResCode.item(0).text;
			
			alert(msg);
			//document.all("cmdRelease").disabled=true;
			if(code==0)
			{
			//document.all("txtInstrStatus").value = "Released at Bo";
			}
			return objXmlDom;
		
	}
	function CancelInstruction(InstCode,InstId,ClientTimeStamp,var1)
	{
		ErrorHandlerPageName = "NSDL/Scripts/util.js";
		ErrorHandlerFunctionName = "CancelInstruction";

		var flag = confirm("Do you wish to cancel current instruction ?");
		var1 = 100;
		if(flag==false)
		return ;
			var objHTTP = new ActiveXObject("Microsoft.XMLHTTP")	
			var sURL = "INST_Search.aspx?OP_ID=Cancel&InstCode="+InstCode.trim()+"&InstId="+InstId.trim()+"&ClientTime="+ClientTimeStamp;  
			objHTTP.Open('POST',sURL,false)
			objHTTP.Send()
			var szReply = objHTTP.ResponseText;			
			if (objHTTP.status != 200)
			{
				//failure
				szReply = "";
				alert("Error in Processing Request. Status Code " + objHTTP.status);
				return null;
			}
			var objXmlDom = new ActiveXObject("Microsoft.XMLDOM");
			if (!objXmlDom.loadXML(szReply))
			{
				var sErr = "Response String is not valid" ;
				alert(sErr);		
				return null;
			}

			var nodeResType = objXmlDom.getElementsByTagName("RES/CANCEL");
			var nodeResCode = objXmlDom.getElementsByTagName("RES/RESCODE");
			var msg = nodeResType.item(0).text;
			var code = nodeResCode.item(0).text;
			
			alert(msg);
			//document.all("cmdRelease").disabled=true;
			if(code==0)
			{
			//document.all("txtInstrStatus").value = "Released at Bo";
			}
			return objXmlDom;
		
	}
	function RejectInstruction(InstCode,InstId,ClientTimeStamp,var1)
	{
		ErrorHandlerPageName = "NSDL/Scripts/util.js";
		ErrorHandlerFunctionName = "RejectInstruction";

		var flag = confirm("Do you wish to reject current instruction ?");
		var1 = 100;
		if(flag==false)
		return ;
			var objHTTP = new ActiveXObject("Microsoft.XMLHTTP")	
			var sURL = "INST_Search.aspx?OP_ID=Reject&InstCode="+InstCode.trim()+"&InstId="+InstId.trim()+"&ClientTime="+ClientTimeStamp;  
			objHTTP.Open('POST',sURL,false)
			objHTTP.Send()
			var szReply = objHTTP.ResponseText;			
			if (objHTTP.status != 200)
			{
				//failure
				szReply = "";
				alert("Error in Processing Request. Status Code " + objHTTP.status);
				return null;
			}
			var objXmlDom = new ActiveXObject("Microsoft.XMLDOM");
			if (!objXmlDom.loadXML(szReply))
			{
				var sErr = "Response String is not valid" ;
				alert(sErr);		
				return null;
			}

			var nodeResType = objXmlDom.getElementsByTagName("RES/REJECT");
			var nodeResCode = objXmlDom.getElementsByTagName("RES/RESCODE");
			var msg = nodeResType.item(0).text;
			var code = nodeResCode.item(0).text;
			
			alert(msg);
			//document.all("cmdRelease").disabled=true;
			if(code==0)
			{
			//document.all("txtInstrStatus").value = "Released at Bo";
			}
			return objXmlDom;
		
	}
	function getValuation(IsinNo,Quantity,BusinessDate)
	{
		ErrorHandlerPageName = "NSDL/Scripts/util.js";
		ErrorHandlerFunctionName = "getValuation";

		if((Quantity == 0 ) || (Quantity.length == 0))
		{
			alert("Invalid Quantity");
			return;
		}
		if((IsinNo == 0) || (IsinNo.length != 12))
		{
			alert("Invalid Isin");
			return;
		}
		var objXmlDom = new ActiveXObject("Microsoft.XMLDOM");
		var objHTTP = new ActiveXObject("Microsoft.XMLHTTP");
		var szURL = "ISINHelpList.aspx?reqId=VALUE&ISIN="+IsinNo+"&DATE="+BusinessDate;
		var szHttpMethod = "POST";
		var szRequest = "";
		
		objHTTP.Open(szHttpMethod, szURL, false);
		objHTTP.SetRequestHeader("Content-Type", "application/x-www-form-urlencoded");
		objHTTP.Send(szRequest);
		
		var szReply = objHTTP.ResponseText;			
		if (objHTTP.status != 200)
		{
			//failure
			szReply = "";
			alert("Valuation not found, Invalid Isin or missing latest Isin rates");
			return;
		}	
		if (!objXmlDom.loadXML(szReply))
		{
			var sErr = "Response XML String is messed up or valuation is not available (getValuation)" ;
			alert(sErr);
			return;
		}
		var nodeResType = objXmlDom.getElementsByTagName("RES/VALUE_RATE");
		var ValuationRate = nodeResType.item(0).text;
		
		price=nodeResType.item(0).text;

		var nodeResType2 = objXmlDom.getElementsByTagName("RES/VALUE_DATE");
		var ValuationDate = nodeResType2.item(0).text;
		
		
		var valuation = ValuationRate * Quantity;
		valuation *= 100;
		valuation = Math.round(valuation);
		valuation /= 100;
		
		var sValuation = "Valuation Details \n";
		sValuation += "--------------------\n";
		sValuation += "Date \t:" + ValuationDate +"\n" ;
		sValuation += "Rate \t:Rs. " + BillformatCurrency(ValuationRate) +"\n" ;
		sValuation += "Quantity  :" + Quantity +"\n\n" ;
		sValuation += "Valuation :Rs. " + BillformatCurrency(valuation) ;
		
		
		alert(sValuation);		
		return;
	}
	function BillformatCurrency(num) 
{
	ErrorHandlerPageName = "NSDL/Scripts/util.js";
	ErrorHandlerFunctionName = "BillformatCurrency";

	//alert(num);
	num = num.toString().replace(/\$|\,/g,'');
	if(isNaN(num))
	num = "0";
	sign = (num == (num = Math.abs(num)));
	num = Math.floor(num*100+0.50000000001);
	cents = num%100;
	num = Math.floor(num/100).toString();
	if(cents < 10)
	cents = "0" + cents;
	//alert(num + '.' + cents);
	return (num + '.' + cents);
}
	function getClientSignature(AcctId,ClientId)
	{	
		ErrorHandlerPageName = "NSDL/Scripts/util.js";
		ErrorHandlerFunctionName = "getClientSignature";

		ShowSignature=getKeyValueSetting('ShowSignature','NSDL') ;
		ShowSignatureToBranches=getKeyValueSetting('ShowSignatureToBranches','NSDL') ;
		
		var CurrLocationId = mainWindow.parent.frames("Header").document.all('lblBranch').innerText;
		
		if(CurrLocationId != sHeadOfficeLocationId)
		{
			ShowSignature = false;
		}
		
		if(ShowSignatureToBranches == true)
		{
			ShowSignature = true;
		}
		
		if(ShowSignature == false)
		{
			try{
			document.all("SignatureFrame").style.display = "none";
			document.all("SignatureHead").style.display = "none";
			}catch(e){}
			return;
		}
		
		if(document.all("divErrors").style.display=="block")
		{
			return;
		}
		
		if(AcctId=='' && ClientId=='')
		{
		alert('Either account id or client id is missing');
		return ;
		}
		
		try
		{
		  document.all("frmClientSignature").src=src="../NSDL/SignatureMPOA.aspx?reqId=GET&SIGTYPE=CLIENT&TYPE=TIFF&ACCT_ID="+AcctId +"&ClientId=" + ClientId;	
		 //document.all("frmClientSignature").src=src="ViewSignature.aspx?reqId=GET&SIGTYPE=CLIENT&TYPE=TIFF&ACCT_ID="+AcctId +"&ClientId=" + ClientId;	
		 //document.all("frmClientSignature").src="../NSDL/Signature.aspx?reqId=GET&SIGTYPE=CLIENT&TYPE=TIFF&ACCT_ID="+AcctId +"&ClientId=" + ClientId;			
		 //document.all("frmClientSignature").src="../NSDL/signature.aspx?reqId=GET&SIGTYPE=CLIENT&TYPE=TIFF&ACCT_ID="+AcctId +"&ClientId=" + ClientId;			
		}
		catch(e){}
		try
		{
		document.all("frmPOASignature").src="../NSDL/SignatureMPOA.aspx?reqId=GET&SIGTYPE=POA&TYPE=TIFF&ACCT_ID="+AcctId +"&ClientId=" + ClientId;
		//document.all("frmPOASignature").src="../NSDL/signature.aspx?    reqId=GET&SIGTYPE=POA&TYPE=TIFF&ACCT_ID="+AcctId +"&ClientId=" + ClientId;			
		}
		catch(e){}
		//document.all("frmClientSignature").src="../NSDL/ViewScannedSignature.aspx?reqId=VIEW&SIGTYPE=CLIENT&ACCT_ID="+AcctId +"&ClientId=" + ClientId;			
	}
	
	function getPOASignature(AcctId,ClientId)
	{
		ErrorHandlerPageName = "NSDL/Scripts/util.js";
		ErrorHandlerFunctionName = "getPOASignature";

		if(AcctId=='' && ClientId=='')
		{
		alert('Either account id or client id is missing');
		return ;
		}
		document.all("frmPOASignature").src="../NSDL/signature.aspx?reqId=GET&SIGTYPE=POA&TYPE=TIFF&ACCT_ID="+AcctId +"&ClientId=" + ClientId;
	}
	function changeDateFormat(dtDateString,sFromat)
	{
		ErrorHandlerPageName = "NSDL/Scripts/util.js";
		ErrorHandlerFunctionName = "changeDateFormat";

		var dtNewFormat;
		dtNewFormat= dtDateString.substring(8,10) + "/" + dtDateString.substring(5,7) + "/" + dtDateString.substring(0,4);
		return dtNewFormat;
	}
	function getKeyValueSetting(mKey,mDpType)
	{	if(mainWindow!=null)
		{
			return mainWindow.parent.frames("Footer").window.getKeyValueSetting(mKey,mDpType);
		}
	}
	function ValidateFromClientId(FromClient)
	{
			return GET_DECRIPTION_FOR_CODE('','HOLDER',FromClient,'');
	}
	function ValidateClientId(FromClient,ToClient)
	{
		if(FromClient==ToClient)
			{
			return GET_DECRIPTION_FOR_CODE('','HOLDER',FromClient,'');
			}
	}
	function LogEmailRequest(strClientId, strStatementType, strStatementParameter)
	{
		ErrorHandlerPageName = "NSDL/Scripts/util.js";
		ErrorHandlerFunctionName = "LogEmailRequest";

		var objHTTP = new ActiveXObject("Microsoft.XMLHTTP")	
		//alert(value);
		
		
		var sURL = "../frmLogEmail.aspx?CLIENT_ID=" + strClientId + "&STATEMENT_TYPE=" + strStatementType +"&STATEMENT_PARAMETER=" + strStatementParameter;  
		
		objHTTP.Open('POST',sURL,false)
		
		
		objHTTP.Send()
		
		var szReply = objHTTP.ResponseText;		
		
		
		if (objHTTP.status != 200)
		{
			alert("Error in Processing Request. Status Code " + objHTTP.status);
			return null;
		}
		var objXmlDom = new ActiveXObject("Microsoft.XMLDOM");
		
		if (!objXmlDom.loadXML(szReply))
		{
			var sErr = "Response String is not valid" ;
			alert(sErr);		
			return null;
		}
		
		var nodes = objXmlDom.getElementsByTagName("RESULT");	
		
		
		var strResult = nodes.item(0).text;
		
		
		return strResult;
	}
		
	function GET_DECRIPTION_FOR_CODE_Reports(Instruction,Code,value,CtrlCSV)
	{
		ErrorHandlerPageName = "NSDL/Scripts/util.js";
		ErrorHandlerFunctionName = "GET_DECRIPTION_FOR_CODE_Reports";
		try
		{
			if(value=="")
				return;
			
			var objHTTP = new ActiveXObject("Microsoft.XMLHTTP")	
			var sURL = "../FRM_DescriptionByCode.aspx?MODE=GETINFO&CODE=" + Code +"&CODE_VALUE="+value; 
			objHTTP.Open('POST',sURL,false)
			
			
			objHTTP.Send()
			var szReply = objHTTP.ResponseText;		
			
			if (objHTTP.status != 200)
			{
				alert("Error in Processing Request. Status Code " + objHTTP.status);
				return null;
			}
			var objXmlDom = new ActiveXObject("Microsoft.XMLDOM");
			
			if (!objXmlDom.loadXML(szReply))
			{
				var sErr = "Response String is not valid" ;
				alert("NSDL : Execption in Get Description by Code Module : [" + sErr + "] Parameters : [" + Instruction +"] , ["+Code+"] , ["+value+"] , ["+CtrlCSV+"]");
				return null;
			}
		
			var nodes = objXmlDom.getElementsByTagName("RESPONSE/REQUEST/INFO");	
			var InstCount=null;
			var	ActualInst=null;
			
			for(var i=0 ; i < nodes.length ; i++)
			{
				if(Code=="HOLDINGRECO")
				{
					if(nodes.item(i).attributes.item(0).text=="MESSAGE")
					{		
						if(nodes.item(i).attributes.item(1).text != "")	
						{			
							alert(nodes.item(i).attributes.item(1).text);
							return false;
						}
						
					}
				}
				
			}
			return true;
		
		}
		catch(e)
		{
		
			alert("NSDL : Execption in Get Description by Code for Reports Module : [" + e.description + "] Parameters : [" + Instruction +"] , ["+Code+"] , ["+value+"] , ["+CtrlCSV+"]");
		}

	}
	function GET_DECRIPTION_FOR_CODE(Instruction,Code,value,CtrlCSV)
    {
       
		ErrorHandlerPageName = "NSDL/Scripts/util.js";
		ErrorHandlerFunctionName = "GET_DECRIPTION_FOR_CODE";
		
		try
		{
		/*alert(Code);
		alert(value);
		alert(CtrlCSV);*/
		//alert(value);
		var Allow_get="";
		
		if(Code=="HOLDER")
		{
			Allow_get=getKeyValueSetting('GET_HOLDER','NSDL') ;
			if(Allow_get == "FALSE")
				return;
		}
		
		if(Code=="ISIN")
		{
			Allow_get=getKeyValueSetting('GET_ISIN','NSDL') ;
			if(Allow_get == "FALSE")
				return;
		}
		if(Code=="MICR")
		{
			Allow_get=getKeyValueSetting('GET_MICR','NSDL') ;			
			if(Allow_get == "FALSE")
				return;
		}
		
		if(Code=="GETINWARDCLIENT")
		{	
			Allow_get=getKeyValueSetting('GET_GETINWARDCLIENT','NSDL') ;
			if(Allow_get == "FALSE")
				return;
		}

		if(Code=="CMBPID")
		{
			Allow_get=getKeyValueSetting('GET_CMBPID','NSDL') ;
			if(Allow_get == "FALSE")
				return;
		}
		
		
						
		if(Code=="INWARDSLIPS")
		{
			Allow_get=getKeyValueSetting('GET_INWARDSLIPS','NSDL') ;
			if(Allow_get == "FALSE")
				return;
		}
		
		var Ctrls=CtrlCSV.split(",");


		if(Instruction=="CMPOOL" && Code=="INWARDSLIPS")
		{	
			if(document.all(Ctrls[0]).checked==true)
				value="V,"+value;
			else
				value="R,"+value;
		}
			
		if(Instruction=="REMAT" && Code=="INWARDSLIPS")
		{	
			if(document.all(Ctrls[0]).checked==true)
				value="W,"+value;
			else
				value="B,"+value;
		}
							
		if(Instruction=="ACCTTRAN" && Code=="INWARDSLIPS")
		{
			if(document.all(Ctrls[0]).checked==true)
				value="E,"+value;
			else
				value="P,"+value;
		}

		if(Instruction=="INTERDP"&& Code=="INWARDSLIPS")
		{
			if(document.all(Ctrls[0]).checked==true)
				value="D,"+value;
			else
				value="Q,"+value;
		}
			
		if(Instruction=="PledgeInit"&& Code=="INWARDSLIPS")
		{
				value="F,"+value;
		}
		
		//alert(value);
		if(value=="")
			return;
		
		
							
		var objHTTP = new ActiveXObject("Microsoft.XMLHTTP")	
		//alert(value);
		if(mainWindow!=null)
		var sURL = "FRM_DescriptionByCode.aspx?MODE=GETINFO&CODE=" + Code +"&CODE_VALUE="+value; 
		else
		var sURL = "../FRM_DescriptionByCode.aspx?MODE=GETINFO&CODE=" + Code +"&CODE_VALUE="+value; 
		objHTTP.Open('POST',sURL,false)
		
		
		objHTTP.Send()
		
		var szReply = objHTTP.ResponseText;		
		
		//alert(szReply);
		
		if (objHTTP.status != 200)
		{
			alert("Error in Processing Request. Status Code " + objHTTP.status);
			return null;
		}
		var objXmlDom = new ActiveXObject("Microsoft.XMLDOM");
		
		if (!objXmlDom.loadXML(szReply))
		{
			var sErr = "Response String is not valid" ;
			alert("NSDL : Execption in Get Description by Code Module : [" + sErr + "] Parameters : [" + Instruction +"] , ["+Code+"] , ["+value+"] , ["+CtrlCSV+"]");
			return null;
		}
		
		var nodes = objXmlDom.getElementsByTagName("RESPONSE/REQUEST/INFO");	
		var InstCount=null;
		var	ActualInst=null;
		
			for(var i=0 ; i < nodes.length ; i++)
			{	
				if(Code == "INWARD_APP_NO")
				{
					if(nodes.item(i).attributes.item(0).text=="ERROR")
					{
						alert(nodes.item(i).attributes.item(1).text);
						return false;	
					}
					return true;
                }
                //Added by kiran for offmarket relation
                if (Code == "OFFMARKETTRANSFER") {
                    if (nodes.item(i).attributes.item(0).text == "ERROR") {
                        //alert(nodes.item(i).attributes.item(1).text);
                        return;
                    }
                    if (nodes.item(i).attributes.item(0).text == "RELATIONSHIP_DESCRIPTION") {
                        if (document.all(Ctrls[0]) != null)
                            document.all(Ctrls[0]).value = nodes.item(i).attributes.item(1).text;
                    }

                }
                //


				if(Code=="IPV")
				{
					//alert(document.all(Ctrls[2]).value);
					if(nodes.item(i).attributes.item(0).text=="ERROR")
					{						
						document.all(Ctrls[0]).value=nodes.item(i).attributes.item(1).text;
					}
                }



				if(Code=="VALIDATEBANKACCTNO")
				{
					if(nodes.item(i).attributes.item(0).text=="MESSAGE")
					{
						//hdnBankAcctNoChkMsg
						document.all(Ctrls[0]).value=nodes.item(i).attributes.item(1).text;
					}
				}
				
				if(Code=="VALIDATEDUPLICATEEMAILMOBILE")
				{	
					if(nodes.item(i).attributes.item(0).text=="ERROR")
					{
						if(nodes.item(i).attributes.item(1).text != "")
							document.all(Ctrls[0]).value=nodes.item(i).attributes.item(1).text + "\n";
					}
				}
				
				if(Code=="GETADDRPREFFLAG")
				{
					if(nodes.item(i).attributes.item(0).text=="MESSAGE")
					{
						//hdnBankAcctNoChkMsg
						document.all(Ctrls[0]).value=nodes.item(i).attributes.item(1).text;
					}
				}
				if(Code=="HOLDINGRECO")
				{
					if(nodes.item(i).attributes.item(0).text=="MESSAGE")
					{	
						if(nodes.item(i).attributes.item(1).text != "")
						{					
							alert(nodes.item(i).attributes.item(1).text);
							return;
						}
						else
						{
							return true;
						}
					}
					
				}
				
				if(Code=="HOLDER")
                {
						if(nodes.item(i).attributes.item(0).text=="ERROR"	)
						{	
							alert(nodes.item(i).attributes.item(1).text);
							return false;	
						}
						
						if(nodes.item(i).attributes.item(0).text=="FIRST_HOLDER_NAME"	)
						{	
							if(document.all(Ctrls[0])!=null)
								document.all(Ctrls[0]).value=nodes.item(i).attributes.item(1).text;
						}
						 
						if(nodes.item(i).attributes.item(0).text=="SECOND_HOLDER_NAME"	)
						{
							if(document.all(Ctrls[1])!=null)
								document.all(Ctrls[1]).value=nodes.item(i).attributes.item(1).text;
                        }
		 
						if(nodes.item(i).attributes.item(0).text=="THIRD_HOLDER_NAME")
						{
							if(document.all(Ctrls[2])!=null)
								document.all(Ctrls[2]).value=nodes.item(i).attributes.item(1).text;
                        }
                        
                        /*Name -: SiddheshG| 21/11/2025|P3NomineeCIRCULAR start*/
                        if (nodes.item(i).attributes.item(0).text == "FOURTH_HOLDER_NAME") {                         
                            if (document.all(Ctrls[3]) != null)
                                document.all(Ctrls[3]).value = nodes.item(i).attributes.item(1).text;
                        }

                        if (nodes.item(i).attributes.item(0).text == "FIFTH_HOLDER_NAME") {
                            if (document.all(Ctrls[4]) != null)
                                document.all(Ctrls[4]).value = nodes.item(i).attributes.item(1).text;
                        }

                        if (nodes.item(i).attributes.item(0).text == "SIXTH_HOLDER_NAME") {
                            if (document.all(Ctrls[5]) != null)
                                document.all(Ctrls[5]).value = nodes.item(i).attributes.item(1).text;
                        }

                        if (nodes.item(i).attributes.item(0).text == "SEVENTH_HOLDER_NAME") {
                            if (document.all(Ctrls[6]) != null)
                                document.all(Ctrls[6]).value = nodes.item(i).attributes.item(1).text;
                        }

                        if (nodes.item(i).attributes.item(0).text == "EIGHTH_HOLDER_NAME") {
                            if (document.all(Ctrls[7]) != null)
                                document.all(Ctrls[7]).value = nodes.item(i).attributes.item(1).text;
                        }

                        if (nodes.item(i).attributes.item(0).text == "NINTH_HOLDER_NAME") {
                            if (document.all(Ctrls[8]) != null)
                                document.all(Ctrls[8]).value = nodes.item(i).attributes.item(1).text;
                        }

                        if (nodes.item(i).attributes.item(0).text == "TENTH_HOLDER_NAME") {
                            if (document.all(Ctrls[9]) != null)
                                document.all(Ctrls[9]).value = nodes.item(i).attributes.item(1).text;
                        }
                        /*Name -: SiddheshG| 21/11/2025|P3NomineeCIRCULAR End*/
                        //SiddheshG| Commented the existing acct_type,RGESS_FLAG,MODIFIED_ON  as 4,5,6 holder names are appearing blank and 7-10 names appear correctly.
						
						//if(nodes.item(i).attributes.item(0).text=="ACCT_TYPE"	)
						//{
						//	if(document.all(Ctrls[3])!=null)
						//		document.all(Ctrls[3]).value=nodes.item(i).attributes.item(1).text;
						//}
						//	if(nodes.item(i).attributes.item(0).text=="RGESS_FLAG"	)
						//{
						//	if(document.all(Ctrls[4])!=null)
						//		document.all(Ctrls[4]).value=nodes.item(i).attributes.item(1).text;
						//}
						//	if (nodes.item(i).attributes.item(0).text == "MODIFIED_ON") {							    
					 //       if (document.all(Ctrls[5]) != null) 
						//	    document.all(Ctrls[5]).value = nodes.item(i).attributes.item(1).text;
					 //   }
							
											 
						//alert(nodes.item(i).attributes.item(0).text+":"+nodes.item(i).attributes.item(1).text);		
					}
					//For Divident Bank Details
					if(Code=="GET_DIVIDENT_BANK_DTL")
					{	
						if(nodes.item(i).attributes.item(0).text=="ERROR"	)
						{	
							alert(nodes.item(i).attributes.item(1).text);
							return;	
						}
						
						if(nodes.item(i).attributes.item(0).text=="BANK_ACCT_NO"	)
						{	
							if(document.all(Ctrls[0])!=null)
								document.all(Ctrls[0]).value=nodes.item(i).attributes.item(1).text;
						}
						 
						if(nodes.item(i).attributes.item(0).text=="BANK_NAME"	)
						{
							if(document.all(Ctrls[1])!=null)
								document.all(Ctrls[1]).value=nodes.item(i).attributes.item(1).text;
						}
						 
						if(nodes.item(i).attributes.item(0).text=="BANK_MICR"	)
						{
							if(document.all(Ctrls[2])!=null)
								document.all(Ctrls[2]).value=nodes.item(i).attributes.item(1).text;
						}
						
						if(nodes.item(i).attributes.item(0).text=="BANK_ACCT_TYPE"	)
						{
							if(document.all(Ctrls[3])!=null)
								document.all(Ctrls[3]).value=nodes.item(i).attributes.item(1).text;
						}
						
						if(nodes.item(i).attributes.item(0).text== "BANK_BRANCH_NAME"	)
						{
							if(document.all(Ctrls[4])!=null)
								document.all(Ctrls[4]).value=nodes.item(i).attributes.item(1).text;
						}
												 
						//alert(nodes.item(i).attributes.item(0).text+":"+nodes.item(i).attributes.item(1).text);		
					}
					//Holder Details
					if(Code=="HOLDER_DETAILS")
					{	
						if(nodes.item(i).attributes.item(0).text=="ERROR"	)
						{	
							alert(nodes.item(i).attributes.item(1).text);
							return;	
						}
						
						if(nodes.item(i).attributes.item(0).text=="FIRST_HOLDER_NAME"	)
						{	
							if(document.all(Ctrls[0])!=null)
								document.all(Ctrls[0]).value=nodes.item(i).attributes.item(1).text;
						}
						 
						if(nodes.item(i).attributes.item(0).text=="SECOND_HOLDER_NAME"	)
						{
							if(document.all(Ctrls[1])!=null)
								document.all(Ctrls[1]).value=nodes.item(i).attributes.item(1).text;
						}
						 
						if(nodes.item(i).attributes.item(0).text=="THIRD_HOLDER_NAME"	)
						{
							if(document.all(Ctrls[2])!=null)
								document.all(Ctrls[2]).value=nodes.item(i).attributes.item(1).text;
						}
						
						if(nodes.item(i).attributes.item(0).text=="MOBILE_NO"	)
						{
							if(document.all(Ctrls[3])!=null)
								document.all(Ctrls[3]).value=nodes.item(i).attributes.item(1).text;
						}
						
						if(nodes.item(i).attributes.item(0).text== "EMAIL_ID"	)
						{
							if(document.all(Ctrls[4])!=null)
								document.all(Ctrls[4]).value=nodes.item(i).attributes.item(1).text;
						}
						
						if(nodes.item(i).attributes.item(0).text== "EMAIL_ID2"	)
						{
							if(Ctrls.length>5 && document.all(Ctrls[5])!=null)
								document.all(Ctrls[5]).value=nodes.item(i).attributes.item(1).text;
						}
						
						if(nodes.item(i).attributes.item(0).text== "EMAIL_ID3"	)
						{
							if(Ctrls.length>6 && document.all(Ctrls[6])!=null)
								document.all(Ctrls[6]).value=nodes.item(i).attributes.item(1).text;
						}
												 
						//alert(nodes.item(i).attributes.item(0).text+":"+nodes.item(i).attributes.item(1).text);		
					}
					if(Code=="CLIENTINFO")
					{	
						if(nodes.item(i).attributes.item(0).text=="ERROR"	)
						{	
							alert(nodes.item(i).attributes.item(1).text);
							return;	
						}
						
						if(nodes.item(i).attributes.item(0).text=="FIRST_HOLDER_NAME"	)
						{	
							if(document.all(Ctrls[0])!=null)
								document.all(Ctrls[0]).value=nodes.item(i).attributes.item(1).text;
						}
						 
						if(nodes.item(i).attributes.item(0).text=="SECOND_HOLDER_NAME"	)
						{
							if(document.all(Ctrls[1])!=null)
								document.all(Ctrls[1]).value=nodes.item(i).attributes.item(1).text;
						}
						 
						if(nodes.item(i).attributes.item(0).text=="THIRD_HOLDER_NAME"	)
						{
							if(document.all(Ctrls[2])!=null)
								document.all(Ctrls[2]).value=nodes.item(i).attributes.item(1).text;
						}
						
						if(nodes.item(i).attributes.item(0).text=="ACCT_TYPE"	)
						{
							if(document.all(Ctrls[3])!=null)
								document.all(Ctrls[3]).value=nodes.item(i).attributes.item(1).text;
						}
						
						if(nodes.item(i).attributes.item(0).text=="BENEFICIARY_TYPE_CODE"	)
						{
							if(document.all(Ctrls[4])!=null)
								document.all(Ctrls[4]).value=nodes.item(i).attributes.item(1).text;
						}
						if(nodes.item(i).attributes.item(0).text=="BENEFICIARY_SUBTYPE_CODE"	)
						{
							if(document.all(Ctrls[5])!=null)
								document.all(Ctrls[5]).value=nodes.item(i).attributes.item(1).text;
						}
						if(nodes.item(i).attributes.item(0).text=="BENEFICIARY_CATEGORY_CODE"	)
						{
							if(document.all(Ctrls[6])!=null)
								document.all(Ctrls[6]).value=nodes.item(i).attributes.item(1).text;
						}
						if(nodes.item(i).attributes.item(0).text=="BENEFICIARY_STATUS_CODE"	)
						{
							if(document.all(Ctrls[7])!=null)
								document.all(Ctrls[7]).value=nodes.item(i).attributes.item(1).text;
						}
						if(nodes.item(i).attributes.item(0).text=="NOMINEE_GUARDIAN_INDICATOR"	)
						{
							if(document.all(Ctrls[8])!=null)
								document.all(Ctrls[8]).value=nodes.item(i).attributes.item(1).text;
						}
						if(nodes.item(i).attributes.item(0).text=="IS_ACHOLDER_MINOR"	)
						{
							if(document.all(Ctrls[9])!=null)
								document.all(Ctrls[9]).value=nodes.item(i).attributes.item(1).text;
						}
						if(nodes.item(i).attributes.item(0).text=="NOMINEE_GUARDIAN_APPLICABLE_COMBINATION_FLAG"	)
						{
							if(document.all(Ctrls[10])!=null)
								document.all(Ctrls[10]).value=nodes.item(i).attributes.item(1).text;
						}					 
						//alert(nodes.item(i).attributes.item(0).text+":"+nodes.item(i).attributes.item(1).text);		
					}
				
				if(Code=="ISIN")
				{
					if(nodes.item(i).attributes.item(0).text=="ERROR")
						{
							alert(nodes.item(i).attributes.item(1).text);
							return;	
						}
						
					if(nodes.item(i).attributes.item(0).text=="COMPANY_NAME")
							{
								if(document.all(Ctrls[0])!=null)
									document.all(Ctrls[0]).value=nodes.item(i).attributes.item(1).text;
							}
				}
                //added by kiran for ISIN security type code
                if (Code == "ISINSECURITYTYPECODE") {
                   
                    if (nodes.item(i).attributes.item(0).text == "ERROR") {
                        alert(nodes.item(i).attributes.item(1).text);
                        return;
                    }

                    if (nodes.item(i).attributes.item(0).text == "SECURITYTYPECODE") {
                        if (document.all(Ctrls[0]) != null)
                            document.all(Ctrls[0]).value = nodes.item(i).attributes.item(1).text;
                    }
                }

                
                if (Code == "HOLDERPAN") {

                    if (nodes.item(i).attributes.item(0).text == "ERROR") {
                        alert(nodes.item(i).attributes.item(1).text);
                        return;
                    }

                    if (nodes.item(i).attributes.item(0).text == "PAN") {
                        if (document.all(Ctrls[0]) != null)
                            document.all(Ctrls[0]).value = nodes.item(i).attributes.item(1).text;
                    }
                }




                //
				if(Code=="MICR")
				{
					if(nodes.item(i).attributes.item(0).text=="ERROR")
						{
							alert(nodes.item(i).attributes.item(1).text);
							return;	
						}
						
					if(nodes.item(i).attributes.item(0).text=="BANK_NAME")
							{
								if(document.all(Ctrls[0])!=null)
									document.all(Ctrls[0]).value=nodes.item(i).attributes.item(1).text;
							}
				}
				if(Code=="CORRADD")
				{
					if(nodes.item(i).attributes.item(0).text=="ERROR")
					{
						alert(nodes.item(i).attributes.item(1).text);
						return;	
					}
					if(Instruction == "CORRADD_VIEW")
					{
						if(nodes.item(i).attributes.item(0).text=="ADDRESS_1")
						{
							var sCorrAdd = "";
							sCorrAdd = sCorrAdd + "Correspondance Address " + "\n" ;
							sCorrAdd = sCorrAdd + "-----------------------------------------------------------" + "\n" ;
							sCorrAdd = sCorrAdd + "Address/Bldg : " + nodes.item(1).attributes.item(1).text  + "\n" ;
							sCorrAdd = sCorrAdd + "Street/Area   : " + nodes.item(2).attributes.item(1).text  + "\n" ;
							sCorrAdd = sCorrAdd + "Locality          : " + nodes.item(3).attributes.item(1).text  + "\n" ;
							sCorrAdd = sCorrAdd + "City                : " + nodes.item(4).attributes.item(1).text  + "\n" ;
							sCorrAdd = sCorrAdd + "PIN                : " + nodes.item(5).attributes.item(1).text  + "\n" ;
							sCorrAdd = sCorrAdd + "-----------------------------------------------------------" + "\n" ;
							alert(sCorrAdd);
							return;	
						}
					}
					else
					{
						if(nodes.item(i).attributes.item(0).text=="ADDRESS_1")
						{
							if(document.all(Ctrls[0])!=null)
								document.all(Ctrls[0]).value=nodes.item(i).attributes.item(1).text;
						}
						if(nodes.item(i).attributes.item(0).text=="ADDRESS_2")
						{
							if(document.all(Ctrls[1])!=null)
								document.all(Ctrls[1]).value=nodes.item(i).attributes.item(1).text;
						}
						if(nodes.item(i).attributes.item(0).text=="ADDRESS_3")
						{
							if(document.all(Ctrls[2])!=null)
								document.all(Ctrls[2]).value=nodes.item(i).attributes.item(1).text;
						}
						if(nodes.item(i).attributes.item(0).text=="ADDRESS_4")
						{
							if(document.all(Ctrls[3])!=null)
								document.all(Ctrls[3]).value=nodes.item(i).attributes.item(1).text;
						}
						if(nodes.item(i).attributes.item(0).text=="PIN")
						{
							if(document.all(Ctrls[4])!=null)
								document.all(Ctrls[4]).value=nodes.item(i).attributes.item(1).text;
						}
					}
				}
				

				if(Code=="GETHOLDERNUMER")
				{
					if(nodes.item(i).attributes.item(0).text=="ERROR")
						{
							alert(nodes.item(i).attributes.item(1).text);
							return;	
						}
						
					if(nodes.item(i).attributes.item(0).text=="FIRST_HOLDER_PRESENT")
					{
							if(nodes.item(i).attributes.item(1).text=="Y")
							{
								newoption = document.createElement("OPTION");			
								newoption.value ="1";
								newoption.text = "First Holder";
								document.all(Ctrls[0]).add(newoption);	
							}
					}

					if(nodes.item(i).attributes.item(0).text=="SECOND_HOLDER_PRESENT")
							{
									if(nodes.item(i).attributes.item(1).text=="Y")
									{
										newoption = document.createElement("OPTION");			
										newoption.value ="2";
										newoption.text = "Second Holder";
										document.all(Ctrls[0]).add(newoption);	
									}
							}		

					if(nodes.item(i).attributes.item(0).text=="THIRD_HOLDER_PRESENT")
							{
									if(nodes.item(i).attributes.item(1).text=="Y")
									{
										newoption = document.createElement("OPTION");			
										newoption.value ="3";
										newoption.text = "Third Holder";
										document.all(Ctrls[0]).add(newoption);	
									}
							}													
				}
				
				if(Code=="POATYPE")
				{
					if(nodes.item(i).attributes.item(0).text=="ERROR")
						{
							alert(nodes.item(i).attributes.item(1).text);
							return;	
						}
						
					if(nodes.item(i).attributes.item(0).text=="POA_TYPE")
							{//spnPOATypeNew
							
							 	if(document.all(Ctrls[0])!=null)
									document.all(Ctrls[0]).innerText=nodes.item(i).attributes.item(1).text;
							}
				}
				
				if(Code=="GETINWARDCLIENT")
				{
					if(nodes.item(i).attributes.item(0).text=="ERROR")
						{
							document.all(Ctrls[0]).value="";
							document.all(Ctrls[1]).checked=true;
							document.all(Ctrls[2]).checked=false;
							optClient_Click();
							return;	
						}
						
					if(nodes.item(i).attributes.item(0).text=="CLIENT_ID")
							{
								if(document.all(Ctrls[0])!=null)
									document.all(Ctrls[0]).value=nodes.item(i).attributes.item(1).text;
							}
							
					if(nodes.item(i).attributes.item(0).text=="ISSUE_TYPE")
							{	
								if(nodes.item(i).attributes.item(1).text=="C")
								{
									if(document.all(Ctrls[1])!=null)
									{
										document.all(Ctrls[1]).checked=true;
										document.all(Ctrls[2]).checked=false;
										optClient_Click();
									}
								}
								
								if(nodes.item(i).attributes.item(1).text=="P")
								{
									if(document.all(Ctrls[2])!=null)
									{
										document.all(Ctrls[2]).checked=true;
										document.all(Ctrls[1]).checked=false;
										optPOA_Click();
									}
								}
                                   //BYP
                                 
                                 if(nodes.item(i).attributes.item(1).text=="D")
								{
                               
									if(document.all(Ctrls[3])!=null)
									{
										document.all(Ctrls[2]).checked=false;
										document.all(Ctrls[1]).checked=false;

                                        document.all(Ctrls[3]).checked=true;
										optDDPI_Click();
									}
								}



							}
				}
				
				if(Code=="CMBPID")
				{
					
					if(nodes.item(i).attributes.item(0).text=="BP_NAME")
						{
							if(document.all(Ctrls[0])!=null)
								document.all(Ctrls[0]).value=nodes.item(i).attributes.item(1).text;
						}

					if(nodes.item(i).attributes.item(0).text=="DP_ID")
						{
							if(document.all(Ctrls[1])!=null)
								document.all(Ctrls[1]).value=nodes.item(i).attributes.item(1).text;
						}
								
					if(nodes.item(i).attributes.item(0).text=="DP_NAME")
						{
							if(document.all(Ctrls[2])!=null)
								document.all(Ctrls[2]).value=nodes.item(i).attributes.item(1).text;
						}
									
					if(nodes.item(i).attributes.item(0).text=="CC_ID")
						{
							if(document.all(Ctrls[3])!=null)
								document.all(Ctrls[3]).value=nodes.item(i).attributes.item(1).text;
						}
				}
				
				if(Code=="DPNAME")
				{
					
					if(nodes.item(i).attributes.item(0).text=="ERROR")
						{
							document.all(Ctrls[0]).value="";
							return;	
						}
						
					if(nodes.item(i).attributes.item(0).text=="DP_NAME")
						{
							if(document.all(Ctrls[0])!=null)
								document.all(Ctrls[0]).value=nodes.item(i).attributes.item(1).text;
						}
				}				

				if(Code=="PLEDGE911")
				{
					var NSDLDPId = window.parent.frames("Header").document.all('lblNSDLDpId').innerText;
					
						if(nodes.item(i).attributes.item(0).text == "PLEDGEE_DP_ID" )
						{
							
							if(nodes.item(i).attributes.item(1).text != NSDLDPId)
							{
								alert("Source Client is registered with other DP.");
								clearAll();
								return;
							}
						}
					
					
					if(nodes.item(i).attributes.item(0).text=="ERROR")
						{
							//document.all(Ctrls[0]).value="";
							alert(nodes.item(i).attributes.item(1).text	);
							return;	
						}

					//document.all("txtPledgeInstNo").value=retVal.INSTRUCTION_NO;
					if(nodes.item(i).attributes.item(0).text=="INSTRUCTION_NO")
						{
							if(document.all(Ctrls[0])!=null)
								document.all(Ctrls[0]).value=nodes.item(i).attributes.item(1).text;
						}					
						
					//document.all("txtPledgeeDepId").value=retVal.PLEDGOR_DP_ID ;	
					if(nodes.item(i).attributes.item(0).text=="PLEDGOR_DP_ID")
						{
							if(document.all(Ctrls[1])!=null)
								document.all(Ctrls[1]).value=nodes.item(i).attributes.item(1).text;
						}					
												
					
					//document.all("txtPledgeeDPName").value=retVal.DP_DETAILS;	
					if(nodes.item(i).attributes.item(0).text=="DP_DETAILS")
						{
							if(document.all(Ctrls[2])!=null)
								document.all(Ctrls[2]).value=nodes.item(i).attributes.item(1).text;
						}
											
					//document.all("txtPledgeeClientId").value=retVal.CLIENT_ID;
					if(nodes.item(i).attributes.item(0).text=="PLEDGOR_CLIENT_ID")
						{
							if(document.all(Ctrls[3])!=null)
								document.all(Ctrls[3]).value=nodes.item(i).attributes.item(1).text;
						}
											
					//document.all("txtClientId").value=retVal.PLEDGOR_CLIENT_ID;
					if(nodes.item(i).attributes.item(0).text=="CLIENT_ID")
						{
							if(document.all(Ctrls[4])!=null)
								document.all(Ctrls[4]).value=nodes.item(i).attributes.item(1).text;
						}
											
					//document.all("txtPledgeInstNo").value=retVal.PLEDGE_NO;
					if(nodes.item(i).attributes.item(0).text=="PLEDGE_NO")
						{
							if(document.all(Ctrls[5])!=null)
								document.all(Ctrls[5]).value=nodes.item(i).attributes.item(1).text;
						}
					
											
					//document.all("txtPledgeeClientName").value=retVal.CLIENT_DETAILS;	
					if(nodes.item(i).attributes.item(0).text=="PLEDGOR_CLIENT_NAME")
						{
							if(document.all(Ctrls[6])!=null)
								document.all(Ctrls[6]).value=nodes.item(i).attributes.item(1).text;
						}
						
											
					//document.all("txtISINNo").value=retVal.ISIN ;
					if(nodes.item(i).attributes.item(0).text=="ISIN")
						{
							if(document.all(Ctrls[7])!=null)
								document.all(Ctrls[7]).value=nodes.item(i).attributes.item(1).text;
						}
											
					//document.all("txtISINShortName").value=retVal.ISIN_DETAILS;	
					if(nodes.item(i).attributes.item(0).text=="ISIN_DETAILS")
						{
							if(document.all(Ctrls[8])!=null)
								document.all(Ctrls[8]).value=nodes.item(i).attributes.item(1).text;
						}
											
					//document.all("txtPendingQty").value=retVal.PENDING_QTY;	
					if(nodes.item(i).attributes.item(0).text=="PENDING_QTY")
						{
							if(document.all(Ctrls[9])!=null)
								document.all(Ctrls[9]).value=nodes.item(i).attributes.item(1).text;
						}
											
					//document.all("txtQty").value=retVal.CLOSED_QTY;	
					if(nodes.item(i).attributes.item(0).text=="CLOSED_QTY")
						{
							if(document.all(Ctrls[10])!=null)
								document.all(Ctrls[10]).value=nodes.item(i).attributes.item(1).text;
						}
											
					//document.all("txtPledgedQty").value=retVal.PLEDGE_QTY;	
					if(nodes.item(i).attributes.item(0).text=="PLEDGE_QTY")
						{
							if(document.all(Ctrls[11])!=null)
								document.all(Ctrls[11]).value=nodes.item(i).attributes.item(1).text;
						}
											
					//document.all("txtAgreementNo").value=retVal.AGREEMENT_NO;	
					if(nodes.item(i).attributes.item(0).text=="AGREEMENT_NO")
						{
							if(document.all(Ctrls[12])!=null)
								document.all(Ctrls[12]).value=nodes.item(i).attributes.item(1).text;
						}
											
					//document.all("txtClosureDate").value=retVal.CLOSURE_DATE;
					if(nodes.item(i).attributes.item(0).text=="CLOSURE_DATE")
						{
							if(document.all(Ctrls[13])!=null)
								document.all(Ctrls[13]).value=nodes.item(i).attributes.item(1).text;
						}
						//document.all("txtClientName").value=retVal.CLIENT_NAME;
					if(nodes.item(i).attributes.item(0).text=="CLIENT_NAME")
						{
							if(document.all(Ctrls[14])!=null)
								document.all(Ctrls[14]).value=nodes.item(i).attributes.item(1).text;
						}
					//document.all("txtExecutionDate").value=retVal.CLIENT_DETAILS;	
					if(nodes.item(i).attributes.item(0).text=="EXECUTION_DATE")
					{
							if(document.all(Ctrls[15])!=null)
								document.all(Ctrls[15]).value=nodes.item(i).attributes.item(1).text;
                    }
                    if (nodes.item(i).attributes.item(0).text == "ORIGINAL_ORDER_REFERENCE") {
                        if (document.all(Ctrls[16]) != null)
                            document.all(Ctrls[16]).value = nodes.item(i).attributes.item(1).text;
                    }
                    if (nodes.item(i).attributes.item(0).text == "MARGIN_PLEDGE_REPLEDGE_INDICATOR") {
                        if (document.all(Ctrls[17]) != null)
                            document.all(Ctrls[17]).value = nodes.item(i).attributes.item(1).text;
                    }
                    if (nodes.item(i).attributes.item(0).text == "CHANNEL_INDICATOR") {
                        if (document.all(Ctrls[18]) != null)
                            if (nodes.item(i).attributes.item(1).text != "")
                            document.all(Ctrls[18]).value = nodes.item(i).attributes.item(1).text;
                    }
												
				}

				if(Code=="PLEDGEINV")
				{
					var NSDLDPId = window.parent.frames("Header").document.all('lblNSDLDpId').innerText;
					if(nodes.item(i).attributes.item(0).text == "PLEDGEE_DP_ID" )
						{
							if(nodes.item(i).attributes.item(1).text != NSDLDPId)
							{
								alert("Source Client is registered with other DP.");
								clearAll();
								return;
							}
						}
					
					if(nodes.item(i).attributes.item(0).text=="ERROR")
						{
							//document.all(Ctrls[0]).value="";
							alert(nodes.item(i).attributes.item(1).text	);
							return;	
						}

					//ddocument.all("txtAgreementNo").value  = retVal.AGREEMENT_NO  ;  
					if(nodes.item(i).attributes.item(0).text=="AGREEMENT_NO")
						{
							if(document.all(Ctrls[0])!=null)
								document.all(Ctrls[0]).value=nodes.item(i).attributes.item(1).text;
						}					
						
					//document.all("txtClientId").value  = retVal.CLIENT_ID ;
					if(nodes.item(i).attributes.item(0).text=="CLIENT_ID")
						{
							if(document.all(Ctrls[1])!=null)
								document.all(Ctrls[1]).value=nodes.item(i).attributes.item(1).text;
						}					
												
					
					//document.all("txtPledgorClientId").value  = retVal.PLEDGOR_CLIENT_ID ;
					if(nodes.item(i).attributes.item(0).text=="PLEDGOR_CLIENT_ID")
						{
							if(document.all(Ctrls[2])!=null)
								document.all(Ctrls[2]).value=nodes.item(i).attributes.item(1).text;
						}
											
					//document.all("txtClientName").value  = retVal.CLIENT_DETAILS;
					if(nodes.item(i).attributes.item(0).text=="CLIENT_DETAILS")
						{
							if(document.all(Ctrls[3])!=null)
								document.all(Ctrls[3]).value=nodes.item(i).attributes.item(1).text;
						}
											
					//document.all("txtISINNo").value  = retVal.ISIN ;
					if(nodes.item(i).attributes.item(0).text=="ISIN")
						{
							if(document.all(Ctrls[4])!=null)
								document.all(Ctrls[4]).value=nodes.item(i).attributes.item(1).text;
						}
											
					//document.all("txtISINShortName").value  = retVal.ISIN_DETAILS ;
					if(nodes.item(i).attributes.item(0).text=="ISIN_DETAILS")
						{
							if(document.all(Ctrls[5])!=null)
								document.all(Ctrls[5]).value=nodes.item(i).attributes.item(1).text;
						}
											
					//document.all("txtPledgedQty").value  = retVal.PLEDGE_QTY ;
					if(nodes.item(i).attributes.item(0).text=="PLEDGE_QTY")
						{
							if(document.all(Ctrls[6])!=null)
								document.all(Ctrls[6]).value=nodes.item(i).attributes.item(1).text;
						}
											
					//document.all("txtPledgeInstNo") .value  = retVal.PLEDGE_NO;
					if(nodes.item(i).attributes.item(0).text=="PLEDGE_NO")
						{
							if(document.all(Ctrls[7])!=null)
								document.all(Ctrls[7]).value=nodes.item(i).attributes.item(1).text;
						}
											
					//document.all("txtPledgorDPId").value  = retVal.PLEDGOR_DP_ID ;
					if(nodes.item(i).attributes.item(0).text=="PLEDGOR_DP_ID")
						{
							if(document.all(Ctrls[8])!=null)
								document.all(Ctrls[8]).value=nodes.item(i).attributes.item(1).text;
						}
											
					//document.all("txtPledgorDPName").value  = retVal.DP_DETAILS ;
					if(nodes.item(i).attributes.item(0).text=="DP_DETAILS")
						{
							if(document.all(Ctrls[9])!=null)
								document.all(Ctrls[9]).value=nodes.item(i).attributes.item(1).text;
						}
									
					
												
					//document.all("txtClosureDate").value =  retVal.CLOSURE_DATE	;
					if(nodes.item(i).attributes.item(0).text=="CLOSURE_DATE")
						{
							
							if(document.all(Ctrls[10])!=null)
								document.all(Ctrls[10]).value=nodes.item(i).attributes.item(1).text;
						}
											
					//document.all("txtActualQty").value = retVal.INVOKED_QTY ;	
					if(nodes.item(i).attributes.item(0).text=="INVOKED_QTY")
						{
							if(document.all(Ctrls[11])!=null)
								document.all(Ctrls[11]).value=nodes.item(i).attributes.item(1).text;
						}
											
					//document.all("txtPendingQty").value = retVal.PENDING_QTY ;
					if(nodes.item(i).attributes.item(0).text=="PENDING_QTY")
						{
							if(document.all(Ctrls[12])!=null)
								document.all(Ctrls[12]).value=nodes.item(i).attributes.item(1).text;
						}
						
					//document.all("txtPledgorClientName").value=retVal.CLIENT_DETAILS;	
					if(nodes.item(i).attributes.item(0).text=="PLEDGOR_CLIENT_NAME")
					{
							if(document.all(Ctrls[13])!=null)
								document.all(Ctrls[13]).value=nodes.item(i).attributes.item(1).text;
					}		
									
					//document.all("txtExecutionDate").value=retVal.CLIENT_DETAILS;	
					if(nodes.item(i).attributes.item(0).text=="EXECUTION_DATE")
					{
							if(document.all(Ctrls[14])!=null)
								document.all(Ctrls[14]).value=nodes.item(i).attributes.item(1).text;
					}
					if(nodes.item(i).attributes.item(0).text=="TRANS_TYPE")
					{
							if(nodes.item(i).attributes.item(1).text =="P")
							{
								document.all("optPledge").checked = true  ;
								document.all("optHypothication").style.display = "none";
								document.all("lblHypothication").style.display = "none";
							}
							else if (retVal.TRANS_TYPE =="H")
							{	
								document.all("optHypothication").checked  = true ;
								document.all("optPledge").style.display = "none";
								document.all("lblPledge").style.display = "none";
							}
                    }
                    if (nodes.item(i).attributes.item(0).text == "ORIGINAL_ORDER_REFERENCE") {
                        debugger;
                        if (document.all(Ctrls[15]) != null)
                            document.all(Ctrls[15]).value = nodes.item(i).attributes.item(1).text;
                    }
                    if (nodes.item(i).attributes.item(0).text == "MARGIN_PLEDGE_REPLEDGE_INDICATOR") {
                        if (document.all(Ctrls[16]) != null)
                            document.all(Ctrls[16]).value = nodes.item(i).attributes.item(1).text;
                    }
                    if (nodes.item(i).attributes.item(0).text == "CHANNEL_INDICATOR") {
                        if (document.all(Ctrls[17]) != null)
                            if (nodes.item(i).attributes.item(1).text != "")
                                document.all(Ctrls[17]).value = nodes.item(i).attributes.item(1).text;
                    }
				}			
				
				if(Code=="PLEDGE919")
				{

					if(nodes.item(i).attributes.item(0).text=="ERROR")
						{
							//document.all(Ctrls[0]).value="";
							alert(nodes.item(i).attributes.item(1).text	);
							return;	
						}

					//document.all("txtAgreementNo").value  = retVal.AGREEMENT_NO    
					if(nodes.item(i).attributes.item(0).text=="AGREEMENT_NO")
						{
							if(document.all(Ctrls[0])!=null)
								document.all(Ctrls[0]).value=nodes.item(i).attributes.item(1).text;
						}					
						
					//document.all("txtClientName").value  = retVal.CLIENT_DETAILS
					if(nodes.item(i).attributes.item(0).text=="CLIENT_DETAILS")
						{
							if(document.all(Ctrls[1])!=null)
								document.all(Ctrls[1]).value=nodes.item(i).attributes.item(1).text;
						}					
												
					
					//document.all("txtClientId").value  = retVal.CLIENT_ID;
					if(nodes.item(i).attributes.item(0).text=="CLIENT_ID")
						{
							if(document.all(Ctrls[2])!=null)
								document.all(Ctrls[2]).value=nodes.item(i).attributes.item(1).text;
						}
											
					//document.all("txtPledgorClientId").value  = retVal.PLEDGOR_CLIENT_ID;
					if(nodes.item(i).attributes.item(0).text=="PLEDGOR_CLIENT_ID")
						{
							if(document.all(Ctrls[3])!=null)
								document.all(Ctrls[3]).value=nodes.item(i).attributes.item(1).text;
						}
											
					//document.all("txtISINNo").value  = retVal.ISIN 
					if(nodes.item(i).attributes.item(0).text=="ISIN")
						{
							if(document.all(Ctrls[4])!=null)
								document.all(Ctrls[4]).value=nodes.item(i).attributes.item(1).text;
						}
											
					//document.all("txtISINShortName").value  = retVal.ISIN_DETAILS 
					if(nodes.item(i).attributes.item(0).text=="ISIN_DETAILS")
						{
							if(document.all(Ctrls[5])!=null)
								document.all(Ctrls[5]).value=nodes.item(i).attributes.item(1).text;
						}
											
					//document.all("txtPledgeInstNo") .value  = retVal.PLEDGE_NO
					if(nodes.item(i).attributes.item(0).text=="PLEDGE_NO")
						{
							if(document.all(Ctrls[6])!=null)
								document.all(Ctrls[6]).value=nodes.item(i).attributes.item(1).text;
						}
											
					//document.all("txtInstNumber") .value  = retVal.INSTRUCTION_NO	
					if(nodes.item(i).attributes.item(0).text=="INSTRUCTION_NO")
						{
							if(document.all(Ctrls[7])!=null)
								document.all(Ctrls[7]).value=nodes.item(i).attributes.item(1).text;
						}
											
					//document.all("txtPendingQty").value =	retVal.PENDING_QTY 
					if(nodes.item(i).attributes.item(0).text=="PENDING_QTY")
						{
							if(document.all(Ctrls[8])!=null)
								document.all(Ctrls[8]).value=nodes.item(i).attributes.item(1).text;
						}
											
					//document.all("txtQty").value =			retVal.CLOSED_QTY 
					if(nodes.item(i).attributes.item(0).text=="CLOSED_QTY")
						{
							if(document.all(Ctrls[9])!=null)
								document.all(Ctrls[9]).value=nodes.item(i).attributes.item(1).text;
						}
											
					//document.all("txtPledgorDPId").value  = retVal.PLEDGOR_DP_ID 
					if(nodes.item(i).attributes.item(0).text=="PLEDGOR_DP_ID")
						{
							if(document.all(Ctrls[10])!=null)
								document.all(Ctrls[10]).value=nodes.item(i).attributes.item(1).text;
						}
											
					//document.all("txtPledgorDPName").value  = retVal.DP_DETAILS
					if(nodes.item(i).attributes.item(0).text=="DP_DETAILS")
						{
							if(document.all(Ctrls[11])!=null)
								document.all(Ctrls[11]).value=nodes.item(i).attributes.item(1).text;
						}
											
					document.all("txtRejReason1").value  = "";
					document.all("txtRejReason2").value  = "";
					document.all("txtRejReason3").value  = "";
					document.all("txtRejReason4").value  = "";
					document.all("optNormal").checked  = true ;
					document.all("optUnilateral").style.display = "none";
					document.all("lblUnilateral").style.display = "none";
				
					//document.all("hdnRejReason1").value  = retVal.REJECT_REASON_CODE_1
					if(nodes.item(i).attributes.item(0).text=="REJECT_REASON_CODE_1")
						{
							if(document.all(Ctrls[12])!=null)
								document.all(Ctrls[12]).value=nodes.item(i).attributes.item(1).text;
						}

					//document.all("hdnRejReason2").value  = retVal.REJECT_REASON_CODE_2 ;
					if(nodes.item(i).attributes.item(0).text=="REJECT_REASON_CODE_2")
						{
							if(document.all(Ctrls[13])!=null)
								document.all(Ctrls[13]).value=nodes.item(i).attributes.item(1).text;
						}
						
					//document.all("hdnRejReason3").value  = retVal.REJECT_REASON_CODE_3	;
					if(nodes.item(i).attributes.item(0).text=="REJECT_REASON_CODE_3")
						{
							if(document.all(Ctrls[14])!=null)
								document.all(Ctrls[14]).value=nodes.item(i).attributes.item(1).text;
						}
						
					//document.all("hdnRejReason4").value  = retVal.REJECT_REASON_CODE_4 	;
					if(nodes.item(i).attributes.item(0).text=="REJECT_REASON_CODE_4")
						{
							if(document.all(Ctrls[15])!=null)
								document.all(Ctrls[15]).value=nodes.item(i).attributes.item(1).text;
						}																													

					//document.all("txtRemarks").value  = retVal.REMARKS ; 
					if(nodes.item(i).attributes.item(0).text=="REMARKS")
						{
							if(document.all(Ctrls[16])!=null)
								document.all(Ctrls[16]).value=nodes.item(i).attributes.item(1).text;
						}																													

					//document.all("txtClosureDate").value =  retVal.CLOSURE_DATE;	
					if(nodes.item(i).attributes.item(0).text=="CLOSURE_DATE")
						{
							if(document.all(Ctrls[17])!=null)
								document.all(Ctrls[17]).value=nodes.item(i).attributes.item(1).text;
						}																													

					if(nodes.item(i).attributes.item(0).text=="TRANS_TYPE")
					{
						if(nodes.item(i).attributes.item(1).text =="P")
							document.all("optPledge").checked = true  ;
						else if (nodes.item(i).attributes.item(1).text =="H")
							document.all("optHypothication").checked  = true ;
					}
					
					
					// this code is not going to executr so we will write else part outside the if
					if(nodes.item(i).attributes.item(0).text=="CLOSURE_TYPE")
					{
						if(nodes.item(i).attributes.item(1).text =="U")
						{
							document.all("optUnilateral").checked = true  ;
							document.all("optNormal").style.display = "none";
							document.all("lblNormal").style.display = "none";
							
						}
						else
						{ 
							document.all("optNormal").checked  = true ;
							document.all("optUnilateral").style.display = "none";
							document.all("lblUnilateral").style.display = "none";
						}
					}				
				
				}					
								
								
				if(Code=="PLEDGEINVCNF")
				{
				
							

					if(nodes.item(i).attributes.item(0).text=="ERROR")
						{
							//document.all(Ctrls[0]).value="";
							alert(nodes.item(i).attributes.item(1).text	);
							return;	
						}
					
					//document.all("txtAgreementNo").value  = retVal.AGREEMENT_NO  ;  
					if(nodes.item(i).attributes.item(0).text=="AGREEMENT_NO")
						{
							if(document.all(Ctrls[0])!=null)
								document.all(Ctrls[0]).value=nodes.item(i).attributes.item(1).text;
						}					
						
					//document.all("txtClientName").value  = retVal.CLIENT_DETAILS;
					if(nodes.item(i).attributes.item(0).text=="CLIENT_DETAILS")
						{
							if(document.all(Ctrls[1])!=null)
								document.all(Ctrls[1]).value=nodes.item(i).attributes.item(1).text;
						}					
												
					
					//document.all("txtISINNo").value  = retVal.ISIN ;
					if(nodes.item(i).attributes.item(0).text=="ISIN")
						{
							if(document.all(Ctrls[2])!=null)
								document.all(Ctrls[2]).value=nodes.item(i).attributes.item(1).text;
						}
											
					//document.all("txtISINShortName").value  = retVal.ISIN_DETAILS ;
					if(nodes.item(i).attributes.item(0).text=="ISIN_DETAILS")
						{
							if(document.all(Ctrls[3])!=null)
								document.all(Ctrls[3]).value=nodes.item(i).attributes.item(1).text;
						}
											
					//document.all("txtPledgedQty").value  = retVal.PLEDGE_QUANTITY;	
					if(nodes.item(i).attributes.item(0).text=="PLEDGE_QUANTITY")
						{
							if(document.all(Ctrls[4])!=null)
								document.all(Ctrls[4]).value=nodes.item(i).attributes.item(1).text;
						}
											
					//document.all("txtActualQty").value = retVal.INVOKED_QUANTITY;
					if(nodes.item(i).attributes.item(0).text=="INVOKED_QUANTITY")
						{
							if(document.all(Ctrls[5])!=null)
								document.all(Ctrls[5]).value=nodes.item(i).attributes.item(1).text;
						}
											
					//document.all("txtPledgeInstNo").value  = retVal.PLEDGE_NO;
					if(nodes.item(i).attributes.item(0).text=="PLEDGE_NO")
						{
							if(document.all(Ctrls[6])!=null)
								document.all(Ctrls[6]).value=nodes.item(i).attributes.item(1).text;
						}
											
					//document.all("txtInstructionNo").value  = retVal.INSTRUCTION_NO	;
					if(nodes.item(i).attributes.item(0).text=="INSTRUCTION_NO")
						{
							if(document.all(Ctrls[7])!=null)
								document.all(Ctrls[7]).value=nodes.item(i).attributes.item(1).text;
						}
											
					//document.all("txtClientId").value  = retVal.PLEDGOR_CLIENT_ID ;
					if(nodes.item(i).attributes.item(0).text=="PLEDGOR_CLIENT_ID")
						{
							if(document.all(Ctrls[8])!=null)
								document.all(Ctrls[8]).value=nodes.item(i).attributes.item(1).text;
						}
											
					//document.all("txtPledgorClientId").value  = retVal.CLIENT_ID ;
					if(nodes.item(i).attributes.item(0).text=="CLIENT_ID")
						{
							if(document.all(Ctrls[9])!=null)
								document.all(Ctrls[9]).value=nodes.item(i).attributes.item(1).text;
						}
											
			
					//document.all("txtPledgorDPId").value  = retVal.PLEDGOR_DP_ID ;
					if(nodes.item(i).attributes.item(0).text=="PLEDGOR_DP_ID")
						{
							if(document.all(Ctrls[10])!=null)
								document.all(Ctrls[10]).value=nodes.item(i).attributes.item(1).text;
						}

					//document.all("txtPledgorDPName").value  = retVal.DP_DETAILS ;
					if(nodes.item(i).attributes.item(0).text=="DP_DETAILS")
						{
							if(document.all(Ctrls[11])!=null)
								document.all(Ctrls[11]).value=nodes.item(i).attributes.item(1).text;
						}
						
					//document.all("txtClosureDate").value =  retVal.CLOSURE_DATE	;
					if(nodes.item(i).attributes.item(0).text=="CLOSURE_DATE")
						{
							if(document.all(Ctrls[12])!=null)
								document.all(Ctrls[12]).value=nodes.item(i).attributes.item(1).text;
						}
						
					if(nodes.item(i).attributes.item(0).text=="TRANS_TYPE")
						{						
							if(nodes.item(i).attributes.item(1).text == "P")
							{
								document.all("optPledge").checked = true;
								document.all("optHypothication").style.display= "none";
								document.all("lblHypothication").style.display= "none";
								document.all("hdnTransType").value = "P";
							}
							else
							{
								document.all("optHypothication").checked = true;
								document.all("optPledge").style.display= "none";
								document.all("lblPledge").style.display= "none";
								document.all("hdnTransType").value = "H";
							}
					}
				}					
												
				if(Code=="PLEDGE916")
				{
					
					if(nodes.item(i).attributes.item(0).text=="ERROR")
						{
							//document.all(Ctrls[0]).value="";
							alert(nodes.item(i).attributes.item(1).text	);
							return;	
						}
					
					//document.all("txtPledgeInstNo").value=retVal.INSTRUCTION_NO;
					if(nodes.item(i).attributes.item(0).text=="INSTRUCTION_NO")
						{
							
							if(document.all(Ctrls[0])!=null)
								document.all(Ctrls[0]).value=nodes.item(i).attributes.item(1).text;
						}
					
					//document.all("txtPledgorDPId").value=retVal.PLEDGEE_DP_ID ;
					if(nodes.item(i).attributes.item(0).text=="PLEDGEE_DP_ID")
						{
							if(document.all(Ctrls[1])!=null)
								document.all(Ctrls[1]).value=nodes.item(i).attributes.item(1).text;
						}
						
					//document.all("txtPledgorDPName").value=retVal.DP_DETAILS;	
					if(nodes.item(i).attributes.item(0).text=="DP_DETAILS")
						{
							if(document.all(Ctrls[2])!=null)
								document.all(Ctrls[2]).value=nodes.item(i).attributes.item(1).text;
						}

					//document.all("txtClientId").value=retVal.PLEDGEE_CLIENT_ID;
					if(nodes.item(i).attributes.item(0).text=="PLEDGEE_CLIENT_ID")
						{
							if(document.all(Ctrls[3])!=null)
								document.all(Ctrls[3]).value=nodes.item(i).attributes.item(1).text;
						}							
								
					//document.all("txtPledgorClientId").value=retVal.CLIENT_ID;
					if(nodes.item(i).attributes.item(0).text=="CLIENT_ID")
						{
							if(document.all(Ctrls[4])!=null)
								document.all(Ctrls[4]).value=nodes.item(i).attributes.item(1).text;
						}	
						
					//document.all("txtPledgorClientName").value=retVal.PLEDGEE_DETAILS;
					if(nodes.item(i).attributes.item(0).text=="PLEDGEE_DETAILS")
						{
							if(document.all(Ctrls[5])!=null)
								document.all(Ctrls[5]).value=nodes.item(i).attributes.item(1).text;
						}																	
					
					if(nodes.item(i).attributes.item(0).text=="TRANS_TYPE")
					{
						if(nodes.item(i).attributes.item(1).text=="P")
						{
							document.all("optPledge").style.display= "inline";
							document.all("lblPledge").style.display= "inline";
							document.all("optPledge").checked = true;
							//alert(1);
							document.all("optHypothication").style.display= "none";
							document.all("lblHypothication").style.display= "none";
							document.all("hdnTransType").value = "P";
						}
						else
						{
							//alert(2);
							document.all("optHypothication").style.display= "inline";
							document.all("lblHypothication").style.display= "inline";
							document.all("optHypothication").checked = true;
							document.all("optPledge").style.display= "none";
							document.all("lblPledge").style.display= "none";
							document.all("hdnTransType").value = "H";
						}
					}
					
					//document.all("txtISINNo").value=retVal.ISIN;
					if(nodes.item(i).attributes.item(0).text=="ISIN")
						{
							if(document.all(Ctrls[6])!=null)
								document.all(Ctrls[6]).value=nodes.item(i).attributes.item(1).text;
						}	
											
					//document.all("txtISINShortName").value=retVal.ISIN_DETAILS;
					if(nodes.item(i).attributes.item(0).text=="ISIN_DETAILS")
						{
							if(document.all(Ctrls[7])!=null)
								document.all(Ctrls[7]).value=nodes.item(i).attributes.item(1).text;
						}	

					//document.all("txtPledgedQty").value=retVal.PENDING_QTY;	
					if(nodes.item(i).attributes.item(0).text=="PENDING_QTY")
						{
							if(document.all(Ctrls[8])!=null)
								document.all(Ctrls[8]).value=nodes.item(i).attributes.item(1).text;
						}						
					
					//document.all("txtAgreementNo").value=retVal.AGREEMENT_NO;	
					if(nodes.item(i).attributes.item(0).text=="AGREEMENT_NO")
						{
							if(document.all(Ctrls[9])!=null)
								document.all(Ctrls[9]).value=nodes.item(i).attributes.item(1).text;
						}		
									
					//document.all("txtClosureDate").value=retVal.CLOSURE_DATE;
					if(nodes.item(i).attributes.item(0).text=="CLOSURE_DATE")
						{
							if(document.all(Ctrls[10])!=null)
								document.all(Ctrls[10]).value=nodes.item(i).attributes.item(1).text;
                        }
                    if (nodes.item(i).attributes.item(0).text == "ORIGINAL_ORDER_REFERENCE") {
                        if (document.all(Ctrls[11]) != null)
                            document.all(Ctrls[11]).value = nodes.item(i).attributes.item(1).text;
                    }
                    if (nodes.item(i).attributes.item(0).text == "MARGIN_PLEDGE_REPLEDGE_INDICATOR") {
                        if (document.all(Ctrls[12]) != null)
                            document.all(Ctrls[12]).value = nodes.item(i).attributes.item(1).text;
                    }
                    if (nodes.item(i).attributes.item(0).text == "CHANNEL_INDICATOR") {
                        if (document.all(Ctrls[13]) != null && document.all(Ctrls[13]) != "")
                            if (nodes.item(i).attributes.item(1).text != "")
                            document.all(Ctrls[13]).value = nodes.item(i).attributes.item(1).text;
                    }
					
				}
				
				
				if(Code=="INWARDSLIPS")
				{
					if(nodes.item(i).attributes.item(0).text=="ERROR")
						{
							alert(nodes.item(i).attributes.item(1).text);
							return;	
						}

					if(nodes.item(i).attributes.item(0).text=="SLIP_SERIES")
						{
							if(document.all(Ctrls[1])!=null)
								document.all(Ctrls[1]).value=nodes.item(i).attributes.item(1).text;
						}				
						
					if(nodes.item(i).attributes.item(0).text=="SLIP_NO")
						{
							if(document.all(Ctrls[2])!=null)
								document.all(Ctrls[2]).value=nodes.item(i).attributes.item(1).text;
						}	

									
					if(InstCount==null)
					{						
						if(nodes.item(i).attributes.item(0).text=="INST_COUNT")
							{
								InstCount=nodes.item(i).attributes.item(1).text;
							}
					}
					if(ActualInst==null)
					{
						if(nodes.item(i).attributes.item(0).text=="ACTUAL_INST_PUNCHED")
							{
								ActualInst=nodes.item(i).attributes.item(1).text;
							}									
					}
					
					if(	InstCount!=null && 	ActualInst!=null)
					{	
						if(InstCount*1 > ActualInst*1)
						{	
							if(document.all(Ctrls[3])!=null)
							{	
								document.all(Ctrls[3]).value=(ActualInst * 1) + 1;
							}
						}
					}			

					if(nodes.item(i).attributes.item(0).text=="CLIENT_ID")
						{
							
							if(document.all(Ctrls[4])!=null)
								document.all(Ctrls[4]).value=nodes.item(i).attributes.item(1).text;
						}

					if(nodes.item(i).attributes.item(0).text=="FAX_INDEMNITY")
						{
							if(document.all(Ctrls[6])!=null)
							{	
								if(nodes.item(i).attributes.item(1).text=="Y")
									{
										document.all(Ctrls[6]).checked=true;
									}
								else
									{
										document.all(Ctrls[6]).checked=false;
									}								
							}
						}
							
					if(nodes.item(i).attributes.item(0).text=="CC_ID")
						{
							if(document.all(Ctrls[7])!=null)
								document.all(Ctrls[7]).value=nodes.item(i).attributes.item(1).text;
						}							
																	
					if(nodes.item(i).attributes.item(0).text=="EXECUTION_DATE")
						{
							try
							{
							if(document.all(Ctrls[8])!=null)
								document.all(Ctrls[8]).value=nodes.item(i).attributes.item(1).text;
							}
							catch(e){}
						}			
					
				}
				
				if(Code=="OUTSTANDING")
				{
					if(nodes.item(i).attributes.item(0).text=="ERROR")
						{
							var bVal = "";
							return confirm(nodes.item(i).attributes.item(1).text + '\n' + 'Do you want to proceed?');
						}
						else
						{
							return true;
						}
				}
				
				if(Code == "GETKYCSTATUS")
				{
					document.all(Ctrls[0]).innerText = "";
					
					if(document.all(Ctrls[0]) != null && nodes.item(i).attributes.item(1).text != "")
						document.all(Ctrls[0]).innerText = "[KYC: " + nodes.item(i).attributes.item(1).text + "]";
				}
				
				if(Code == "VALIDATEKYCSTATUS")
				{
					return nodes.item(i).attributes.item(1).text;
                }

                if (Code == "STAMPDUTYRATE") {
                    document.all(Ctrls[0]).innerText = "";

                    if (document.all(Ctrls[0]) != null && nodes.item(i).attributes.item(1).text != "")
                        document.all(Ctrls[0]).innerText = nodes.item(i).attributes.item(1).text;
                }

               
			}
		}catch(e)
		{
			alert("NSDL : Execption in Get Description by Code Module : [" + e.description + "] Parameters : [" + Instruction +"] , ["+Code+"] , ["+value+"] , ["+CtrlCSV+"]");
		}
	}
	
	
		function ShowBillDetailsPeriods(Folder,BillType,mCtrl)
		{
			ErrorHandlerPageName = "NSDL/Scripts/util.js";
			ErrorHandlerFunctionName = "ShowBillDetailsPeriods";

			var retVal; 
			
			//var BillType=document.all("cmbBillType").value;
			
			if(BillType!="GN" && BillType!="PS" && BillType!="AY" && BillType!="NS" &&	BillType!="CL" && BillType!="TM" )
			{
				BillType="GN";
			}
			
			if(BillType=="G")
			{
				BillType="GN"
			}
			
			if(BillType=="P")
			{
				BillType="PS"
			}
			
			if(BillType=="A")
			{
				BillType="AY"
			}

			if(BillType=="N")
			{
				BillType="NS"
			}
						
			if(BillType=="C")
			{
				BillType="CL"
			}
			
			if(BillType=="T")
			{
				BillType="TM"
			}						
			//var BillType="GN";
			
			if(Folder=="NSDL")
			{
				retVal = window.showModalDialog("./FRMBillPeriods.aspx?MODE=GET&BILLTYPE="+BillType); 
			}
			
			if(Folder=="REPORT")
			{
				retVal = window.showModalDialog("../FRMBillPeriods.aspx?MODE=GET&BILLTYPE="+BillType);
			}
			
		
			var Ctrls=mCtrl.split(",");
			if (retVal != null)
			{
				document.all(Ctrls[0]).value=retVal.FromDate;
				document.all(Ctrls[1]).value=retVal.ToDate;
			}
			return;
		}
		function LoadControlDetails(value)
		{
		ErrorHandlerPageName = "NSDL/Scripts/util.js";
		ErrorHandlerFunctionName = "LoadControlDetails";

	 	var objHTTP = new ActiveXObject("Microsoft.XMLHTTP")	
		var sURL = "FRM_DescriptionByCode.aspx?MODE=GETINFO&CODE=CLIENTMODIFICATIONS&CODE_VALUE="+value;  
		
		
		objHTTP.Open('POST',sURL,false)
			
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
					var strCtrlName = nodes.item(i).text;
					if(strCtrlName == "tbGeneral" || strCtrlName == "tbAddresses" || strCtrlName == "tbHolderNomineeDetails" ||
					strCtrlName == "tbFinancialDetails" ||strCtrlName == "tbSignatories" ||
					strCtrlName == "tbOtherDetails" || strCtrlName == "tbPOADetails")
					{
						document.all(nodes.item(i).text).style.color	  = "red";									
					}
					else
					{
						document.all(nodes.item(i).text).style.background="#99CCFF";									
					}
					
				}catch(e)
				{}
			}
		}
	}
	// Display all textboxes in readonly mode when VIEW is selected
	function View_ReadOnly(document)
    {
		ErrorHandlerPageName = "NSDL/Scripts/util.js";
		ErrorHandlerFunctionName = "View_ReadOnly";

		for(var i = 0; i < document.all.length; i++)
		{
			var e = document.all[i];      
			if (e.type == "text")
			{
				e.disabled = false;
				e.readOnly = true;
			}
		}
	}

    function getdpID()
    {
        var NSDLDPId = window.parent.frames("Header").document.all('lblNSDLDpId').innerText;
        return NSDLDPId
    }

	//getting DP Details [Common for all crystal reports(Forms under Reports folder).]	
		function Get_DP_DetailsForReport()
		{		
			var str="Search";
			var Address=new Object;
			
			var objHTTP = new ActiveXObject("Microsoft.XMLHTTP")	
			
			var sURL = "../FRM_DescriptionByCode.aspx?MODE=DPInfo";  
			objHTTP.Open('POST',sURL,false)
			objHTTP.Send()
			var szReply = objHTTP.ResponseText;	
			//alert(szReply)	
			if (objHTTP.status != 200)
			{
				//failure
				szReply = "";
				alert("Error in Processing Request. Status Code " + objHTTP.status);
				return null;
			}

			var objXmlDom = new ActiveXObject("Microsoft.XMLDOM");
			for (var i = 0; i < szReply.length; i++)
				if(szReply.indexOf("&") != -1)
					szReply=szReply.replace("&","amp;")
			
			//alert(szReply)
			if (!objXmlDom.loadXML(szReply))
			{
				var sErr = "Response String is not valid" ;
				alert(sErr);		
				return null;
			}
			
			var nodeFHolder = objXmlDom.getElementsByTagName("ADDRESS/ADDRESS0");
			if(nodeFHolder.item(0).text=="No Records Found")
			{ 
				alert("No Records Found");
				return null;
			}
			
			address0 = objXmlDom.getElementsByTagName("ADDRESS/ADDRESS0").item(0).text;
			address1 = objXmlDom.getElementsByTagName("ADDRESS/ADDRESS1").item(0).text;
			address2 = objXmlDom.getElementsByTagName("ADDRESS/ADDRESS2").item(0).text;
			address3 = objXmlDom.getElementsByTagName("ADDRESS/ADDRESS3").item(0).text;
			address4 = objXmlDom.getElementsByTagName("ADDRESS/ADDRESS4").item(0).text;
			address5 = objXmlDom.getElementsByTagName("ADDRESS/ADDRESS5").item(0).text;	
			address6 = objXmlDom.getElementsByTagName("ADDRESS/ADDRESS6").item(0).text;	
			
			return true;
		}		
	/// View  IPV details
	function ViewIPV_Details(AcctId)
		{
			ErrorHandlerPageName = "NSDL/Scripts/util.js";
			ErrorHandlerFunctionName = "ViewIPV_Details";

			var oArg = new Object();
			oArg.AcctId = AcctId;				
			if(AcctId != "0" && AcctId != "")			
			{
				oArg.PAN = "-1" ;
				var retVal = window.showModalDialog("FrameIVPImagePopUp.htm",oArg,"dialogWidth:660px; dialogHeight:550px; resizable=no; scrollbars=no;");			
			}
			else 
			{
				var sError = "";
				var PANCSV = "";	
				var sCtrlFstHldrName = 	document.getElementById('txtName');
				var sCtrlSecHldrName = 	document.getElementById('txtSecHolderName');
				var sCtrlTrdHldrName = 	document.getElementById('txtTrdHolderName');				
				if(sCtrlFstHldrName != null)
				{					
					if( document.all("txtName").value != "")
					{
						if(document.all("txtITPANo").value.length < 10)
						{
							sError = sError + "First Holder PAN";
						}
						else
						{
							PANCSV = PANCSV + document.all("txtITPANo").value;
						} 
					}
				}
				if(sCtrlSecHldrName != null)
				{
					if( document.all("txtSecHolderName").value != "")
					{
						if(document.all("txtSecPAN").value.length < 10)
						{
							if(sError != "")
								sError = sError + ", Second Holder PAN";
							else
								sError = sError + "Second Holder PAN";
						} 
						else
						{
							
							PANCSV = PANCSV + ',' + document.all("txtSecPAN").value;
						} 
					}
				}
				if(sCtrlTrdHldrName != null)
				{
					if( document.all("txtTrdHolderName").value != "")
					{
						if(document.all("txtTrdPAN").value.length < 10)
						{
							if(sError != "")
								sError = sError + ", Third Holder PAN";
							else
								sError = sError + "Third Holder PAN";
						} 
						else
						{
							PANCSV = PANCSV +  ',' + document.all("txtTrdPAN").value;
						} 
					}	
				}			
				if(sError != "")
				{
					alert("For In-Person Verification " + sError + " is required.")
				}
				else
				{
					if(PANCSV != "")
					{
						oArg.PAN = PANCSV;					
						var retVal = window.showModalDialog("FrameIVPImagePopUp.htm",oArg,"dialogWidth:660px; dialogHeight:550px; resizable=no; scrollbars=no;");			
					}
					else
					{
						alert("Holder details are required for In-Person Verification.");
					}
				}
			}
		}
	//getting DP Details (Common for all crystal reports.)	
		function Get_DP_Details()
		{		
			var str="Search";
			var Address=new Object;
			
			var objHTTP = new ActiveXObject("Microsoft.XMLHTTP")	
			
			var sURL = "FRM_DescriptionByCode.aspx?MODE=DPInfo";  
			objHTTP.Open('POST',sURL,false)
			objHTTP.Send()
			var szReply = objHTTP.ResponseText;	
			//alert(szReply)	
			if (objHTTP.status != 200)
			{
				//failure
				szReply = "";
				alert("Error in Processing Request. Status Code " + objHTTP.status);
				return null;
			}

			var objXmlDom = new ActiveXObject("Microsoft.XMLDOM");
			/*for (var i = 0; i < szReply.length; i++)
				if(szReply.indexOf("&") != -1)
					szReply=szReply.replace("&","amp;")
					alert(szReply)
			
			alert(szReply)*/
			
			if (!objXmlDom.loadXML(szReply))
			{
				var sErr = "Response String is not valid" ;
				alert(sErr);		
				return null;
			}
			
			var nodeFHolder = objXmlDom.getElementsByTagName("ADDRESS/ADDRESS0");
			if(nodeFHolder.item(0).text=="No Records Found")
			{ 
				alert("No Records Found");
				return null;
			}
			
			address0 = objXmlDom.getElementsByTagName("ADDRESS/ADDRESS0").item(0).text;
			address1 = objXmlDom.getElementsByTagName("ADDRESS/ADDRESS1").item(0).text;
			address2 = objXmlDom.getElementsByTagName("ADDRESS/ADDRESS2").item(0).text;
			address3 = objXmlDom.getElementsByTagName("ADDRESS/ADDRESS3").item(0).text;
			address4 = objXmlDom.getElementsByTagName("ADDRESS/ADDRESS4").item(0).text;
			address5 = objXmlDom.getElementsByTagName("ADDRESS/ADDRESS5").item(0).text;	
			address6 = objXmlDom.getElementsByTagName("ADDRESS/ADDRESS6").item(0).text;	
			
			return true;
		}		
		
		function Get_Reg_Address_Details()
		{		
			var str="Search";
			var Address=new Object;
			
			var objHTTP = new ActiveXObject("Microsoft.XMLHTTP")	
			
			var sURL = "FRM_DescriptionByCode.aspx?MODE=RegAddressInfo";  
			objHTTP.Open('POST',sURL,false)
			objHTTP.Send()
			var szReply = objHTTP.ResponseText;	
			//alert(szReply)	
			if (objHTTP.status != 200)
			{
				//failure
				szReply = "";
				alert("Error in Processing Request. Status Code " + objHTTP.status);
				return null;
			}

			var objXmlDom = new ActiveXObject("Microsoft.XMLDOM");
			/*for (var i = 0; i < szReply.length; i++)
				if(szReply.indexOf("&") != -1)
					szReply=szReply.replace("&","amp;")
					alert(szReply)
			
			alert(szReply)*/
			
			if (!objXmlDom.loadXML(szReply))
			{
				var sErr = "Response String is not valid" ;
				alert(sErr);		
				return null;
			}
			
			var nodeFHolder = objXmlDom.getElementsByTagName("ADDRESS/ADDRESS0");
			if(nodeFHolder.item(0).text=="No Records Found")
			{ 
				//alert("No Records Found");
				return null;
			}
			
			address0 = objXmlDom.getElementsByTagName("ADDRESS/ADDRESS0").item(0).text;
			address1 = objXmlDom.getElementsByTagName("ADDRESS/ADDRESS1").item(0).text;
			address2 = objXmlDom.getElementsByTagName("ADDRESS/ADDRESS2").item(0).text;
			address3 = objXmlDom.getElementsByTagName("ADDRESS/ADDRESS3").item(0).text;
			address4 = objXmlDom.getElementsByTagName("ADDRESS/ADDRESS4").item(0).text;
			address5 = objXmlDom.getElementsByTagName("ADDRESS/ADDRESS5").item(0).text;	
		
			return true;
		}		
		
//Changes Made for SBI CAP
		//Function to Get Controls By ClassName
function getElementsByClassName (className, tag, elm){
	if (document.getElementsByClassName) {
		getElementsByClassName = function (className, tag, elm) {
			elm = elm || document;
			var elements = elm.getElementsByClassName(className),
				nodeName = (tag)? new RegExp("\\b" + tag + "\\b", "i") : null,
				returnElements = [],
				current;
			for(var i=0, il=elements.length; i<il; i+=1){
				current = elements[i];
				if(!nodeName || nodeName.test(current.nodeName)) {
					returnElements.push(current);
				}
			}
			return returnElements;
		};
	}
	else if (document.evaluate) {
		getElementsByClassName = function (className, tag, elm) {
			tag = tag || "*";
			elm = elm || document;
			var classes = className.split(" "),
				classesToCheck = "",
				xhtmlNamespace = "http://www.w3.org/1999/xhtml",
				namespaceResolver = (document.documentElement.namespaceURI === xhtmlNamespace)? xhtmlNamespace : null,
				returnElements = [],
				elements,
				node;
			for(var j=0, jl=classes.length; j<jl; j+=1){
				classesToCheck += "[contains(concat(' ', @class, ' '), ' " + classes[j] + " ')]";
			}
			try	{
				elements = document.evaluate(".//" + tag + classesToCheck, elm, namespaceResolver, 0, null);
			}
			catch (e) {
				elements = document.evaluate(".//" + tag + classesToCheck, elm, null, 0, null);
			}
			while ((node = elements.iterateNext())) {
				returnElements.push(node);
			}
			return returnElements;
		};
	}
	else {
		getElementsByClassName = function (className, tag, elm) {
			tag = tag || "*";
			elm = elm || document;
			var classes = className.split(" "),
				classesToCheck = [],
				elements = (tag === "*" && elm.all)? elm.all : elm.getElementsByTagName(tag),
				current,
				returnElements = [],
				match;
			for(var k=0, kl=classes.length; k<kl; k+=1){
				classesToCheck.push(new RegExp("(^|\\s)" + classes[k] + "(\\s|$)"));
			}
			for(var l=0, ll=elements.length; l<ll; l+=1){
				current = elements[l];
				match = false;
				for(var m=0, ml=classesToCheck.length; m<ml; m+=1){
					match = classesToCheck[m].test(current.className);
					if (!match) {
						break;
					}
				}
				if (match) {
					returnElements.push(current);
				}
			}
			return returnElements;
		};
	}
	return getElementsByClassName(className, tag, elm);
};


function SetValueForDropDown(Select,Val)
{
	
	var sel = document.getElementById(Select);
	sel.value = Val;
	if(sel.value=="" && Val!="")
	{
		var option = document.createElement("option");
		option.value=Val;
		option.text=Val;
		sel.options.add(option);
		sel.value = Val;
	}
	/*for (var i=0 ; i < sel.options.length; j++) {
		if (sel.options[i].value.toUpperCase() == Val.toUpperCase())
		{
			sel.value = Val;
			return;
		}
	}*/
	
}

// Function Added for Number to Word
function NumberstoWords(str, strWordsControl) {
  
    var th = ['', 'THOUSAND', 'MILLION', 'BILLION', 'TRILLION'];

    var dg = ['ZERO', 'ONE', 'TWO', 'THREE', 'FOUR', 'FIVE', 'SIX', 'SEVEN', 'EIGHT', 'NINE'];

    var tn = ['TEN', 'ELEVEN', 'TWELVE', 'THIRTEEN', 'FOURTEEN', 'FIFTEEN', 'SIXTEEN', 'SEVENTEEN', 'EIGHTEEN', 'NINETEEN'];

    var tw = ['TWENTY', 'THIRTY', 'FORTY', 'FIFTY', 'SIXTY', 'SEVENTY', 'EIGHTY', 'NINETY'];

    var s = document.all(str).value.toString();

    s = s.replace(/[\, ]/g, '');
    if (s != parseFloat(s)) { document.all(strWordsControl).value = "NOT A NUMBER"; }
    var x = s.indexOf('.');
    if (x == -1) x = s.length;
    if (x > 15) { document.all(strWordsControl).value = "TOO BIG"; }
    var n = s.split('');
    var str = '';
    var sk = 0;
    for (var i = 0; i < x; i++) {
        if ((x - i) % 3 == 2) {
            if (n[i] == '1') {
                str += tn[Number(n[i + 1])] + ' ';
                i++;
                sk = 1;
            } else if (n[i] != 0) {
                str += tw[n[i] - 2] + ' ';
                sk = 1;
            }
        } else if (n[i] != 0) {
            str += dg[n[i]] + ' ';
            if ((x - i) % 3 == 0) str += 'HUNDRED ';
            sk = 1;
        }
        if ((x - i) % 3 == 1) {
            if (sk) str += th[(x - i - 1) / 3] + ' ';
            sk = 0;
        }
    }
    if (x != s.length) {
        var y = s.length;
        str += 'POINT ';
        for (var i = x + 1; i < y; i++) str += dg[n[i]] + ' ';
    }
    document.all(strWordsControl).innerText = str.replace(/\s+/g, ' ');

}