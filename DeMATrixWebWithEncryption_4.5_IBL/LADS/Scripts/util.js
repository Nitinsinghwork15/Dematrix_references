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
 	ErrorHandlerPageName = "LADS/Scripts/util.js";
	ErrorHandlerFunctionName = "showSignatureToBranch";
	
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
ErrorHandlerPageName = "LADS/Scripts/util.js";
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
ErrorHandlerPageName = "LADS/Scripts/util.js";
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
ErrorHandlerPageName = "LADS/Scripts/util.js";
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
ErrorHandlerPageName = "LADS/Scripts/util.js";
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
	ErrorHandlerPageName = "LADS/Scripts/util.js";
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
	ErrorHandlerPageName = "LADS/Scripts/util.js";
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
	ErrorHandlerPageName = "LADS/Scripts/util.js";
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
	ErrorHandlerPageName = "LADS/Scripts/util.js";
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
	ErrorHandlerPageName = "LADS/Scripts/util.js";
	ErrorHandlerFunctionName = "storeCaret";

       if (textEl.createTextRange) 
         textEl.caretPos = document.selection.createRange().duplicate();
}
function moveCaret(field,no) 
{
	ErrorHandlerPageName = "LADS/Scripts/util.js";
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
	ErrorHandlerPageName = "LADS/Scripts/util.js";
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

function CacheCmBpCcDetails()
{
		ErrorHandlerPageName = "LADS/Scripts/util.js";
		ErrorHandlerFunctionName = "CacheCmBpCcDetails";

		var xmlCmBpCc = window.parent.frames("Footer").document.all('xmlCmBpCcDtls');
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
		
		if (objHTTP.status != 200)
		{
			szReply = "";
			alert("status " + objHTTP.status);
			return;
		}	
		if (!objXmlDom.loadXML(szReply))
		{
			var sErr = "Response XML String is messed up or valuation not available \n" ;
			alert(sErr);
			return;
		}
		xmlCmBpCc.innerText=szReply;
		}
		return;
	}

function CacheInstrSearchResult()
{
		ErrorHandlerPageName = "LADS/Scripts/util.js";
		ErrorHandlerFunctionName = "CacheInstrSearchResult";

		var xmlDoc = new ActiveXObject("MSXML2.DOMDocument");
		xmlDoc.loadXML(XmlCacheInstr.xml) ;
		window.parent.frames("Footer").window.setCacheObject(xmlDoc);
		return;
}		
function NavigateCachedInstructions(CurrInstId,Direction,NavigateTo)
{
		ErrorHandlerPageName = "LADS/Scripts/util.js";
		ErrorHandlerFunctionName = "NavigateCachedInstructions";

		var xmlDoc = new ActiveXObject("MSXML2.DOMDocument");
		xmlDoc = window.parent.frames("Footer").window.getCacheObject()
		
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
					var sErr = "Response XML String is messed up or valuation not available \n" ;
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
		ErrorHandlerPageName = "LADS/Scripts/util.js";
		ErrorHandlerFunctionName = "getCcId";

		var xmlCmBpCc = window.parent.frames("Footer").document.all('xmlCmBpCcDtls');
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
		ErrorHandlerPageName = "LADS/Scripts/util.js";
		ErrorHandlerFunctionName = "getCmCcId";

		var xmlCmBpCc = window.parent.frames("Footer").document.all('xmlCmBpCcDtls');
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
			ErrorHandlerPageName = "LADS/Scripts/util.js";
			ErrorHandlerFunctionName = "populateCcInfo";
		
			var mlstCcInfo = document.getElementById(lstCcInfo);
			var xmlCmBpCc = window.parent.frames("Footer").document.all('xmlCmBpCcDtls');
			var objTypesXMLDOM = new ActiveXObject("Microsoft.XMLDOM");		
			if(!objTypesXMLDOM.loadXML(xmlCmBpCc.innerText))
			{		
			var Err = "XML string incorrect " ;
			alert(Err);		
			}
			else
			{
				var nodes = objTypesXMLDOM.getElementsByTagName("CC");						
				for(var i=0 ; i < nodes.length ; i++)
				{	
				newoption = document.createElement("OPTION");
				newoption.value = nodes.item(i).attributes.item(0).text ;
				newoption.text = nodes.item(i).attributes.item(1).text + " (" + newoption.value +")" ;
				mlstCcInfo.add(newoption);											
				}	
			}			
	}
	
	function CcInfo_onchange(lstCcInfo,lstMarketType)
		{
		ErrorHandlerPageName = "LADS/Scripts/util.js";
		ErrorHandlerFunctionName = "CcInfo_onchange";

		var mlstCcInfo = document.getElementById(lstCcInfo);
		mlstMarketType = document.getElementById(lstMarketType);
		var xmlCmBpCc = window.parent.frames("Footer").document.all('xmlCmBpCcDtls');
				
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
		ErrorHandlerPageName = "LADS/Scripts/util.js";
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
		ErrorHandlerPageName = "LADS/Scripts/util.js";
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
		ErrorHandlerPageName = "LADS/Scripts/util.js";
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
		ErrorHandlerPageName = "LADS/Scripts/util.js";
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
			var sErr = "Response XML String is messed up or valuation not available \n" ;
			alert(sErr);
			document.write(szReply); 
			return;
		}
		var nodeResType = objXmlDom.getElementsByTagName("RES/VALUE_RATE");
		var ValuationRate = nodeResType.item(0).text;
		
		price=nodeResType.item(0).text;

		var nodeResType2 = objXmlDom.getElementsByTagName("RES/VALUE_DATE");
		var ValuationDate = nodeResType2.item(0).text;
		
		var valuation = ValuationRate * Quantity;
		var sValuation = "Valuation Details \n";
		sValuation += "--------------------\n";
		sValuation += "Date \t:" + ValuationDate +"\n" ;
		sValuation += "Rate \t:Rs. " + ValuationRate +"\n" ;
		sValuation += "Quantity  :" + Quantity +"\n\n" ;
		sValuation += "Valuation :Rs. " + valuation ;
		alert(sValuation);		
		return;
	}
	
	function getClientSignature(AcctId,ClientId)
	{
		ErrorHandlerPageName = "LADS/Scripts/util.js";
		ErrorHandlerFunctionName = "getClientSignature";

		var CurrLocationId = window.parent.frames("Header").document.all('lblBranch').innerText;
		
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
		document.all("frmClientSignature").src="../NSDL/signature.aspx?reqId=GET&SIGTYPE=CLIENT&TYPE=TIFF&ACCT_ID="+AcctId +"&ClientId=" + ClientId;			
		document.all("frmPOASignature").src="../NSDL/signature.aspx?reqId=GET&SIGTYPE=POA&TYPE=TIFF&ACCT_ID="+AcctId +"&ClientId=" + ClientId;			
		//document.all("frmClientSignature").src="../NSDL/ViewScannedSignature.aspx?reqId=VIEW&SIGTYPE=CLIENT&ACCT_ID="+AcctId +"&ClientId=" + ClientId;			
	}
	
	function getPOASignature(AcctId,ClientId)
	{
		ErrorHandlerPageName = "LADS/Scripts/util.js";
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
		ErrorHandlerPageName = "LADS/Scripts/util.js";
		ErrorHandlerFunctionName = "changeDateFormat";

		var dtNewFormat;
		dtNewFormat= dtDateString.substring(8,10) + "/" + dtDateString.substring(5,7) + "/" + dtDateString.substring(0,4);
		return dtNewFormat;
	}
	
	function getLADSMappedDPClients(AcctID)
	{	
		ErrorHandlerPageName = "LADS/Scripts/util.js";
		ErrorHandlerFunctionName = "getLADSMappedDPClients";

		if(AcctID=="" || AcctID.length <= 8 )
			return;
		var str="Search";
		var objHTTP = new ActiveXObject("Microsoft.XMLHTTP")	
		var sURL = "frmLoanRequest.aspx?MODE=GET&LADS_ACCTID="+AcctID;  
		objHTTP.Open('POST',sURL,false)
		objHTTP.Send()
		var szReply = objHTTP.ResponseText;		
	
		if (objHTTP.status != 200)
		{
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
		var nodes = objXmlDom.getElementsByTagName("Acct/DP_ID");	
		var nodes1 = objXmlDom.getElementsByTagName("Acct/CLIENT_ID");
		var nodes2 = objXmlDom.getElementsByTagName("Acct/FIRST_HOLDER_NAME");
		var nodes3=objXmlDom.getElementsByTagName("Acct/ACCT_NAME");
		var nodes4=objXmlDom.getElementsByTagName("RES/Acct/LADS_ACCT_ID");
		

		if(nodes4.item(i).childNodes.item(0).text=="No Records Found")
		{
			alert("No Records Found");
			return;
		}

		document.all("txtAcctName").value=nodes3.item(i).childNodes.item(0).text;
		
		
		var OptionSize = document.getElementById("lstClient").options.length-1 ;
		// remove all items 		
		for (var i= OptionSize; i>=0; i--)		  
			document.getElementById("lstClient").remove(i);	
		
				for(var i=0 ; i < nodes.length ; i++)
				{					
					newoption = document.createElement("OPTION");
					newoption.text = nodes.item(i).childNodes.item(0).text +"|"+ nodes1.item(i).childNodes.item(0).text+"|"+nodes2.item(i).childNodes.item(0).text;	
					newoption.value = nodes.item(i).childNodes.item(0).text +"|"+ nodes1.item(i).childNodes.item(0).text ;			
					document.getElementById("lstClient").add(newoption);	
				}			
	}
	
	function getLADSMappedDPClientsName(AcctId)
	{
		ErrorHandlerPageName = "LADS/Scripts/util.js";
		ErrorHandlerFunctionName = "getLADSMappedDPClientsName";

		if(AcctId=="")
			return;
		var str="Search";
		var objHTTP = new ActiveXObject("Microsoft.XMLHTTP")	
		var sURL = "frmLoanRequest.aspx?MODE=GET&LADS_ACCTID="+AcctId;  
		objHTTP.Open('POST',sURL,false)
		objHTTP.Send()
		var szReply = objHTTP.ResponseText;		
	
		if (objHTTP.status != 200)
		{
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

		var nodes=objXmlDom.getElementsByTagName("Acct/ACCT_NAME");
		var nodes4=objXmlDom.getElementsByTagName("RES/Acct/LADS_ACCT_ID");
		

		if(nodes4.item(0).childNodes.item(0).text=="No Records Found")
		{
			document.all("txtAcctName").value="";
			alert("Client Mapping not done.");
			return;
		}
		document.all("txtAcctName").value=nodes.item(0).childNodes.item(0).text;
	}
	function getLADSMappedDPClientsNameForDPMapClient(AcctId)
	{
		ErrorHandlerPageName = "LADS/Scripts/util.js";
		ErrorHandlerFunctionName = "getLADSMappedDPClientsNameForDPMapClient";

		if(AcctId=="")
			return;
		var str="Search";
		var objHTTP = new ActiveXObject("Microsoft.XMLHTTP")	
		var sURL = "frmLADSDPClientMapping.aspx?MODE=GET&LADS_ACCTID="+AcctId;  
		objHTTP.Open('POST',sURL,false)
		objHTTP.Send()
		var szReply = objHTTP.ResponseText;		
	
		if (objHTTP.status != 200)
		{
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

		var nodes=objXmlDom.getElementsByTagName("Acct/ACCT_NAME");
		var nodes4=objXmlDom.getElementsByTagName("RES/Acct/LADS_ACCT_ID");
		

		if(nodes4.item(0).childNodes.item(0).text=="No Records Found")
		{
			document.all("txtAcctName").value="";
			alert("Client Mapping not done.");
			return;
		}
		document.all("txtAcctName").value=nodes.item(0).childNodes.item(0).text;
	}
	function ShowLadsAcctHelpList(Seqno,AcctID,AcctName,FirstHName,SecondHName,ThirdHName)
	{
		ErrorHandlerPageName = "LADS/Scripts/util.js";
		ErrorHandlerFunctionName = "ShowLadsAcctHelpList";

		var retVal; 
		var oArg = new Object();	
		oArg.Seqno  = document.all(Seqno).value ;	
		oArg.BranchCode = window.parent.frames("Header").document.all('lblBranch').innerText;			
		retVal = window.showModalDialog("FrameAcctIdHelpList.htm",oArg,"dialogHeight:500px;status:no;dialogWidth:635px"); 
		if (retVal != null)
		{
			if(Seqno!=null)
				document.all(Seqno).value=retVal.LADS_ACCT_ID.substring(0,7);
			if(AcctID!=null)
				document.all(AcctID).value=retVal.LADS_ACCT_ID.substring(7,14);
			
			if(AcctName !=null)
				document.all(AcctName).value=retVal.ACCT_NAME;
			if(FirstHName !=null)
				document.all(FirstHName).value=retVal.FIRST_HOLDER_NAME;
			if(SecondHName !=null)
				document.all(SecondHName).value=retVal.SECOND_HOLDER_NAME;
			if(ThirdHName !=null)
				document.all(ThirdHName).value=retVal.THIRD_HOLDER_NAME;
		} 
	}
	
	function ShowLadsScripHelpList(ISIN,NSECODE,BSECODE,CompanyName)
	{	
		ErrorHandlerPageName = "LADS/Scripts/util.js";
		ErrorHandlerFunctionName = "ShowLadsScripHelpList";

		var retVal; 
		retVal = window.showModalDialog("FrameScripsHelpList.htm"); 
		if (retVal != null)
		{
			if(ISIN !=null)
				document.all(ISIN).value=retVal.ISIN;
			if(NSECODE !=null)
				document.all(NSECODE).value=0;
			if(BSECODE !=null)
				document.all(BSECODE).value=retVal.BSECODE;
			if(CompanyName !=null)
				document.all(CompanyName).value=retVal.COMPANY_NAME;
		}
	}



