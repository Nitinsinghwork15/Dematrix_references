// Disable Right Click
document.oncontextmenu = new Function("return false");

// JavaScript Error Handler Start
var IsHandleError = true;
var ErrorHandlerPageName = "";
var ErrorHandlerFunctionName = "";
var FocusedElement=""
window.onerror = function JavaScriptErrorHandler(msg, url, line)
{
	// If do not want to use JavaScriptErrorHandler, set IsHandleError = false at line 1
	if(!IsHandleError)
		return false;

	// Errors to be suppressed are defined in IsSupressError() function
	if(IsSupressError(msg, url, line))
		return true;

	try
	{
		var vDebug = "JAVASCRIPT ERROR HANDLER\n\n";
		vDebug += "URL \t:  " + url + "\n";
		vDebug += "Page \t:  " + ErrorHandlerPageName + "\n";
		vDebug += "Function \t:  " + ErrorHandlerFunctionName + "\n";
		vDebug += "Line No \t:  " + line + "\n";
		vDebug += "Message \t:  " + msg;
		alert(vDebug);
	}
	catch(ex)
	{
		var vDebug = "JAVASCRIPT ERROR HANDLER EXCEPTION\n\n";
		vDebug += ex.message;
		alert(vDebug);
	}
	ErrorHandlerPageName = "";
	ErrorHandlerFunctionName = "";
	return true;
}

function IsSupressError(msg, url, line)
{
	if(msg == null) return true;
	switch(msg)
	{
		case "undefined":
		case "'XOffset' is undefined":
		case "Expected hexadecimal digit": return true;
	}
}
// JavaScript Error Handler End

//Static Slide Menu 6.5 © MaXimuS 2000-2001, All Rights Reserved.
//Site: http://www.absolutegb.com/maximus
//E-mail: maximus@nsimail.com
//Script featured on Dynamic Drive (http://www.dynamicdrive.com)


/*
Configure menu styles below
NOTE: To edit the link colors, go to the STYLE tags and edit the ssm2Items colors
*/
//var CurrentSubMenu = new Object();
YOffset=0; // no quotes!!
XOffset=0;
staticYOffset=0; // no quotes!!
slideSpeed=20 // no quotes!!
waitTime=100; // no quotes!! this sets the time the menu stays o	ut for after the mouse goes off it.
menuBGColor="#602020";
menuIsStatic="yes"; //this sets whether menu should stay static on the screen
menuWidth=150; // Must be a multiple of 10! no quotes!!
menuCols=2;
hdrFontFamily="verdana";
hdrFontSize="2";
hdrFontColor="white";
hdrBGColor="#602020";
hdrAlign="left";
hdrVAlign="center";
hdrHeight="15";
linkFontFamily="verdana";
linkFontSize="1";
linkBGColor="whitesmoke";// "#9999cc";"#EEE3BF";
linkOverBGColor= "#D0E0F0"//"#F5D351";
linkTarget="_top";
linkAlign="Left";
barBGColor="#FBF0C6";//"rgb(251,240,198)";//"#444444";
barFontFamily="verdana";
barFontSize="2";
barFontColor="white";
barVAlign="center";
barWidth=20; // no quotes!!
barText="SIDE MENU BAR"; // <IMG> tag supported. Put exact html for an image to show.


NS6 = (document.getElementById&&!document.all)
IE = (document.all)
NS = (navigator.appName=="Netscape" && navigator.appVersion.charAt(0)=="4")

tempBar='';
barBuilt=0;
ssmItems=new Array();

moving=setTimeout('null',1)
function moveOut() { 
ErrorHandlerPageName = "Core/Scripts/menu.js";
ErrorHandlerFunctionName = "moveOut";

//return;
try{
if ((NS6||NS)&&parseInt(ssm.left)<0 || IE && ssm.pixelLeft<0) {

clearTimeout(moving);moving = setTimeout('moveOut()', slideSpeed);slideMenu(10)}
else{clearTimeout(moving);moving=setTimeout('null',1);hideLists();}

ErrorHandlerPageName = ErrorHandlerFunctionName = "";
}
catch(ex){}
};

function moveBack()
{	
ErrorHandlerPageName = "Core/Scripts/menu.js";
ErrorHandlerFunctionName = "moveBack";

//return;	
	clearTimeout(moving);moving = setTimeout('moveBack1()', waitTime)
	
ErrorHandlerPageName = ErrorHandlerFunctionName = "";
}
function moveBack1() 
{
ErrorHandlerPageName = "Core/Scripts/menu.js";
ErrorHandlerFunctionName = "moveBack1";

if ((NS6||NS) && parseInt(ssm.left)>(-menuWidth) || IE && ssm.pixelLeft>(-menuWidth)) {
clearTimeout(moving);moving = setTimeout('moveBack1()', slideSpeed);slideMenu(-10)}
else 
{clearTimeout(moving);moving=setTimeout('null',1);displayLists()}

ErrorHandlerPageName = ErrorHandlerFunctionName = "";
}
function slideMenu(num){
ErrorHandlerPageName = "Core/Scripts/menu.js";
ErrorHandlerFunctionName = "slideMenu";

if (IE) {ssm.pixelLeft += num;}

ErrorHandlerPageName = ErrorHandlerFunctionName = "";
}

function makeStatic() {
ErrorHandlerPageName = "Core/Scripts/menu.js";
ErrorHandlerFunctionName = "makeStatic";

if (IE) {winY = document.body.scrollTop;}
if (NS6||IE||NS) {
if (winY!=lastY&&winY>YOffset-staticYOffset) {
smooth = .2 * (winY - lastY - YOffset + staticYOffset);}
else if (YOffset-staticYOffset+lastY>YOffset-staticYOffset) {
smooth = .2 * (winY - lastY - (YOffset-(YOffset-winY)));}
else {smooth=0}
if(smooth > 0) smooth = Math.ceil(smooth);
else smooth = Math.floor(smooth);
//if (IE) bssm.pixelTop+=smooth;
//lastY = lastY+smooth;
setTimeout('makeStatic()', 1)}

ErrorHandlerPageName = ErrorHandlerFunctionName = "";
}

//?/ comented to remove as not used anywhere
//?/ function buildBar() {
//?/ if(barText.indexOf('<IMG')>-1) {tempBar=barText}
//?/ else{for (b=0;b<barText.length;b++) {tempBar+=barText.charAt(b)+"<BR>"}}
//?/ document.write('<td align="center" rowspan="100" width="'+barWidth+'" bgcolor="'+barBGColor+'" valign="'+barVAlign+'"><p align="center"><font face="'+barFontFamily+'" Size="'+barFontSize+'" COLOR="'+barFontColor+'"><B>'+tempBar+'</B></font></p></TD>')
//?/ }

function initSlide() {
ErrorHandlerPageName = "Core/Scripts/menu.js";
ErrorHandlerFunctionName = "initSlide";

//alert("init slide called");
//alert(document.getElementById("thessm"));
ssm=document.all("thessm").style;
bssm=document.all("basessm").style

if(ssm != null && bssm !=null)
{ 
	bssm.clip="rect(0 "+thessm.offsetWidth+" "+thessm.offsetHeight+" 0)";bssm.visibility = "visible";
}
if (menuIsStatic=="yes") makeStatic();

ErrorHandlerPageName = ErrorHandlerFunctionName = "";
}
//?/ comented to remove as not used anywhere
//?/ function buildMenu() {
//?/ if (IE||NS6) {document.write('<DIV ID="basessm"  style="z-index=1;visibility:hidden; Left : '+XOffset+' ;Top : '+YOffset+' ;Z-Index : 20;width:'+(menuWidth+barWidth+10)+'"><DIV ID="thessm" style="Position : Absolute ;Left : '+(-menuWidth)+' ;Top : 0 ;Z-Index : 20;" onmouseover="moveOut()" onmouseout="moveBack()">')
//?/ }
//?/ document.write('<table border="2" cellpadding="0" cellspacing="1" width="'+(menuWidth+barWidth+2)+'" bgcolor="'+menuBGColor+'">');				
//?/ document.write(getMenuItem("Instruction"));
//?/ buildBar();
//?/ barBuilt=1;
//?/ document.write("</TD></TR></TABLE>");
//?/ if (IE||NS6) {document.write('</DIV></DIV>')}
//?/ theleft=-menuWidth;lastY=0;setTimeout('initSlide();', 1)
//?/ }

/// showMenu
/// This function updates the submenu items and side bar text in side menu bar
/// of conetent area.
/// Input - Menu name (main menu)
/// Outout - None
/// Return - None

function showMenu(MenuName)
{	
ErrorHandlerPageName = "Core/Scripts/menu.js";
ErrorHandlerFunctionName = "ShowMenu";

try {
	MenuName = trim(MenuName);
	barText = MenuName + "                     ";
	barText = barText.substr(0,20);
	//alert("selected Menu[" + MenuName+"]");
	//alert(parent.frames.item("Main").window.document.all("content").innerText);
	parent.frames.item("Main").window.document.all("content").innerHTML 
		= getMenuItem(MenuName);
	parent.frames.item("Main").window.document.all("sidebar").innerHTML
		= getSideBarHtml();	
	var docobj = parent.frames.item("Main").window.document;
	//alert(docobj.all("content").innerHTML);
	var fldr = docobj.getElementsByTagName("div");
	var cnt=0;
	for(var i=0;i<fldr.length;i++)
	{
	 if(fldr(i).name == "folderTree")
	 {
	 if(fldr(i).parentElement.name == "folderTree")
		collapse(fldr(i));
	 }
	}
} catch(e){}
	ErrorHandlerPageName = ErrorHandlerFunctionName = "";
	return;		
}
/// getMenuItem
/// This function returns html transformed using menu item xml and xsl.
/// Input - Menu name (main menu)
/// Output - None
/// Return - html string representing submenus
function getMenuItem(Menuname) 
{ 
ErrorHandlerPageName = "Core/Scripts/menu.js";
ErrorHandlerFunctionName = "getMenuItem";

	var xmlString = "";
	var elementCount;
	var xmlDoc;
	var xslDoc;
	var retVal;
	xmlDoc = new ActiveXObject('Microsoft.XMLDOM');
	xmlDoc.async = false;
	xslDoc = new ActiveXObject('Microsoft.XMLDOM');
	xslDoc.async = false; 
	//load complete menu xml
	var HeaderDoc = parent.frames.item("Header").window.document;
	if(HeaderDoc == "undefined" || HeaderDoc == null ) return ""; 
	xmlDoc.loadXML(HeaderDoc.forms.item("Header").XmlMenu.value) ; 	
	//load xsl
	xslDoc.load("css/menu.xsl") ; 	
	elementCount =  xmlDoc.getElementsByTagName("tree/entity").length 
	xmlString = "";   
	var curMenuItem;
	// search menu item in the list.
	for (var i=0;i< elementCount ; i ++)
	{
		curMenuItem = xmlDoc.getElementsByTagName("tree/entity").item(i).attributes(0).text
			 +" "; // workaround for space in parameter		
			if(curMenuItem  == ""+Menuname+"" )  
			{
				// get menu item xml
	   			xmlString = xmlDoc.getElementsByTagName("tree/entity").item(i).xml 
			}  
	}
	// load menu item xml
	xmlDoc.loadXML(xmlString);
	// transform using xsl
	retVal = xmlDoc.documentElement.transformNode(xslDoc);
	ErrorHandlerPageName = ErrorHandlerFunctionName = "";
	return(retVal);  
}
function hideLists()
{
ErrorHandlerPageName = "Core/Scripts/menu.js";
ErrorHandlerFunctionName = "hideLists";
	
	if(document.activeElement.id!="")
	FocusedElement = document.activeElement.id;
	var TagName = document.getElementById(document.activeElement.id).tagName;
	if(TagName=="SELECT")
		document.getElementById(document.activeElement.id).style["display"]="none";
		
	/*var x= document.parentWindow.frames[0]	
	if (typeof(x)== "undefined")
	{
    // do notthing     
    }
    else 
    {    
		var allDocItems0 = x.document.getElementsByTagName("SELECT");	
		var length0 =  allDocItems0.length;	
		for	 (var i=0 ;i<length0; i++)    
		{				
			//allDocItems0[i].style.display="none";	
			
		}	
	}	
	var allDocItems = document.getElementsByTagName("SELECT");
	var length =  allDocItems.length;	
	for (var i=0 ;i<length; i++)    
	{				
		//allDocItems[i].style.display="none";
	}*/
ErrorHandlerPageName = ErrorHandlerFunctionName = "";	
}
function displayLists()
{
ErrorHandlerPageName = "Core/Scripts/menu.js";
ErrorHandlerFunctionName = "displayLists";

	/*var x= document.parentWindow.frames[0]	 
    if (typeof(x)== "undefined")
    {
    // do notthing     
    }     
    else 
    {
		var allDocItems0 = x.document.getElementsByTagName("SELECT");	
		var length0 =  allDocItems0.length;	
		//	alert(length0);
		for (var i=0 ;i<length0; i++)    
			{				
				//allDocItems0[i].style.display="inline";	
			}			
	}			
	
	var allDocItems = document.getElementsByTagName("SELECT");
	var length =  allDocItems.length;	
	for (var i=0 ;i<length; i++)    
	{				
		//allDocItems[i].style.display="inline";		
	}*/
	try
	{
		document.getElementById(FocusedElement).style["display"]="inline";
	}
	catch(ex)
	{}
	FocusedElement="";
ErrorHandlerPageName = ErrorHandlerFunctionName = "";
} 
///InitializeMenuArea()
// This function must be called in all form where menu area side is to be shown
// This function inserts menu area tags at the begining of BODY tag
// Input - None
// Output - None
// Return - None
function InitializeMenuArea()
{
ErrorHandlerPageName = "Core/Scripts/menu.js";
ErrorHandlerFunctionName = "InitializeMenuArea";

	//if (!selectedMenu) return ;
	
	InputTextFocus();
	
	var menuAreaHtml="";
	
	menuAreaHtml = '<DIV ID="basessm" style="visibility:VISIBLE; Position : relative; Left : '+XOffset+'px ; Top : 0 ;Z-Index : 1000;width:'+(menuWidth+barWidth+10)+';">'	
	menuAreaHtml +=	'<DIV ID="thessm" style="visibility:VISIBLE; Position : relative ;Left : '+(-menuWidth)+'px ;Top : 0 ;Z-Index : 1000;" '
	menuAreaHtml +=	' onmouseout="moveBack();">'
	menuAreaHtml += '<table class="menuTable" border="0" cellpadding="0" cellspacing="0" width="(menuWidth+barWidth+2)">';
	menuAreaHtml += '<tr onmouseover="moveOut();"><td class="SideBarCell" >';	
	menuAreaHtml += '</td><td class="SideBarCell" >'
	menuAreaHtml += '<font face="'+barFontFamily+'" Size="'+barFontSize+'" COLOR="'+barFontColor+'">'
	menuAreaHtml += '&nbsp;&gt;</font></td></tr>'
	menuAreaHtml +=	'<TR><TD valign="top" ID="content" >'
	menuAreaHtml +=	'</TD>'	
	menuAreaHtml +=	'<td id="sidebar" class="SideBarCell" align="center" width="barWidth" rowspan="100" bgcolor="barBGColor" valign="barVAlign"><p align="center">'
	menuAreaHtml +=	'</td>'	
	menuAreaHtml +=	'</TR></table>'
	menuAreaHtml +=	'</DIV>'
	menuAreaHtml += '</DIV>'
	var docBody = document.getElementsByTagName("body");	
	docBody[0].insertAdjacentHTML("afterBegin",menuAreaHtml);
	//theleft=-menuWidth;
	lastY=0;
	//alert("arun");
	setTimeout('initSlide();', 1);			
	//alert("arun");
	var selectedMenu="";
	//alert(selectedMenu);
	try
	{
	var headerFrameDoc = parent.frames.item("Header").window.document;
	}
	catch(e)
	{
	//alert(e.description);
	}
	var i=0;
	/*
	while(headerFrameDoc.readyState != "complete" && i<6500)
	{
		//alert(headerFrameDoc.redyState);
		//alrt("fsd");
		headerFrameDoc = parent.frames.item("Header").window.document;		
		setTimeout('null',100);
		++i;
	};	
	alrt(headerFrameDoc.readyState);
	*/
	if (headerFrameDoc == "undefined" || headerFrameDoc == null) return;
	if(headerFrameDoc.all("currentMenu") != null) 
	{
		selectedMenu = headerFrameDoc.all("currentMenu").value;	
		showMenu(selectedMenu);
		/*var frmObj = parent.frames(0);
		var subMenu = frmObj.window.document.all("hdn1").value;
		var subMenuEntity = document.all(subMenu);
		if(subMenuEntity != null)
		{
			expand(subMenuEntity.parentElement); 
		}
		*/
	}	
	
	//moveBack();
	//alert("arun");
	//alert(document.all("thessm").style);
	//document.all("thessm").style.visibility = "visible";
	ErrorHandlerPageName = ErrorHandlerFunctionName = "";
}			
	function InputTextFocus()
	{	
	ErrorHandlerPageName = "Core/Scripts/menu.js";
	ErrorHandlerFunctionName = "InputTextFocus";

		try{	
		var CdslDpId = window.parent.frames("Header").document.all('lblCdslDpId').innerText;
		}catch(e){}
		
		var allDocItems0 = document.getElementsByTagName("input");	
		var length0 =  allDocItems0.length;	
		
		for	 (var i=0 ;i<length0; i++)    
		{	
			if(allDocItems0(i).type=="text")	
			{
				var ctrlVal = allDocItems0(i).value;
				var ctrlId = allDocItems0(i).id;
				if((ctrlVal.substring(2,3)=="/") && (ctrlVal.substring(5,6)=="/") && (ctrlVal.length == 10) && (allDocItems0(i).maxLength == 10) )
				{
					allDocItems0(i).onfocus=new Function ("moveCaret(this,0)")	;
					allDocItems0(i).maxLength=10;
					allDocItems0(i).onblur=new Function ("CheckInputDate(this)")	;
				}
				if((allDocItems0(i).maxLength==8)&&(ctrlId.search('lie')>0)&&(ctrlId.search('dp')==-1))
				{
					//allDocItems0(i).onblur=new Function ("addZerosToLeft(this)");				
				}
				if((allDocItems0(i).readOnly)&&(ctrlId.toUpperCase().search('DPID')>0))
				{
					allDocItems0(i).readOnly=false;
					allDocItems0(i).onblur=new Function ("CheckDpId(this)")	;
					//allDocItems0(i).onkeydown=new Function ("txtClientDpId_onkeydown()")	;
				}
			}						
			if(allDocItems0(i).id=="chkTextFile")	
			{
				allDocItems0(i).onclick=new Function ("chkTextFile_onclick(this)");
			}
		}
		
		// for all frames in the document e.g. report forms
		var FrameCnt = document.parentWindow.frames.length;

		if(FrameCnt == 0)
			return;

		for(var i=0;i<FrameCnt;i++)
		{
			var doc = document.parentWindow.frames(i).document;
			var allDocItems = doc.getElementsByTagName("input");	
			var len =  allDocItems.length;	
			//alert(len);		
			for	 (var j=0 ;j<len; j++)    
			{	
				var ctrlId = allDocItems(j).id;
				if(allDocItems(j).type=="text")	
				{
					var ctrlVal = allDocItems(j).value;
					if((ctrlVal.substring(2,3)=="/")&&(ctrlVal.substring(5,6)=="/"))
					{
						allDocItems(j).onfocus=new Function ("moveCaret(this,0)")	;
						allDocItems(j).maxLength=10;
						allDocItems(j).onblur=new Function ("CheckDate(this)")	;
					}
				}
				if(allDocItems(j).id=="chkTextFile")	
				{// to disable configure button on selection of text report option			
					allDocItems(j).onclick=new Function ("chkTextFile_onclick(this)");
				}
				if((allDocItems(j).readOnly)&&(ctrlId.toUpperCase().search('DPID')>0))
				{
					allDocItems(j).readOnly=false;
					allDocItems(j).onblur=new Function ("CheckDpId(this)")	;
					//allDocItems(j).onkeydown=new Function ("txtClientDpId_onkeydown()")	;
				}
			}		
		
		}
		ErrorHandlerPageName = ErrorHandlerFunctionName = "";
	}
	
/// getSideBarHtml
/// This function returns html string for side bar shown in menu area.
/// Text for the side bar title is current menu selected
/// Input - None
/// Output - None
/// Return - html string for side bar presentation
function getSideBarHtml(){
ErrorHandlerPageName = "Core/Scripts/menu.js";
ErrorHandlerFunctionName = "getSideBarHtml";

	var sHtml;
	tempBar = "";
	for (b=0;b<barText.length;b++) {tempBar+=barText.charAt(b)+"<BR>"}
	sHtml = '<td align="center" rowspan="100" width="'+barWidth+'" bgcolor="'+barBGColor+'" valign="'+barVAlign+'"><p align="center"><font face="'+barFontFamily+'" Size="'+barFontSize+'" COLOR="'+barFontColor+'"><B>'+tempBar+'</B></font></p></TD>';

ErrorHandlerPageName = ErrorHandlerFunctionName = "";
	return sHtml;
}

/// menu tree functions
function clickOnEntity(entity) {
ErrorHandlerPageName = "Core/Scripts/menu.js";
ErrorHandlerFunctionName = "clickOnEntity";

 var DPId= window.parent.parent.frames("Header").document.all('lblNSDLDpId').innerText;
 var nsdlBusinessDate= window.parent.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;
 
 if((DPId == "IN301098") && (entity.outerHTML.indexOf("/NSDL/") != '-1' || entity.outerHTML.indexOf("/nsdl/") != '-1' || entity.outerHTML.indexOf("/Nsdl/") != '-1'))
 {
	if(
		entity.innerText == "DTS Outward" ||
		entity.innerText == "POD" ||
		entity.innerText == "Courier Dispatch Report" ||
		entity.innerText == "Counter Rejection" ||
		entity.innerText == "Bill Scheme Definition"
	)
	{
		var dateCompare;
		var dateCompare2;
		dateCompare = getDateDiff(nsdlBusinessDate ,"17/01/2014"); 
		dateCompare2 = getDateDiff(nsdlBusinessDate ,"29/01/2014"); 
		if((dateCompare < 0) && (dateCompare2 >= 0))
		{
			//alert("License and Support for This menu option ["+entity.innerText+"] will expire on 29/01/2014.");
		
		}
		else
		{	if( dateCompare2 < 0)
			{
			//alert("License and Support for This menu option ["+entity.innerText+"] has been expired on 29/01/2014.");
			}
		}
	}
 }

//	CurrentSubMenu = entity;
  if(entity.open == "false") {
    expand(entity, true)
  }
  else {
    collapse(entity)
  }
  clean()
  window.event.cancelBubble = "true"
  
ErrorHandlerPageName = ErrorHandlerFunctionName = "";
}
function expand(entity) 
{
ErrorHandlerPageName = "Core/Scripts/menu.js";
ErrorHandlerFunctionName = "expand";

	/*var headerFrameDoc = parent.frames.item("Header").window.document;
	headerFrameDoc.all("currentMenu").value = entity.id;	
	*/
	var docobj = parent.frames.item("Main").window.document;
	var fldr = docobj.getElementsByTagName("div");
	//var frmObj = parent.frames(0);
	//frmObj.window.document.all("hdn1").value=entity.id;
	var cnt=0;
	for(var i=0;i<fldr.length;i++)
	{
		if(fldr(i).name == "folderTree")
		{
		if(fldr(i).parentElement.name == "folderTree")
			collapse(fldr(i));
		}
	}
  var oImage  
  for(i=0; i < entity.childNodes.length; i++) 
  {
    if(entity.childNodes(i).tagName == "DIV") {
      entity.childNodes(i).style.display = "block"
    }
  }
  entity.open = "true"  
  
ErrorHandlerPageName = ErrorHandlerFunctionName = "";
}
function collapse(entity) {
ErrorHandlerPageName = "Core/Scripts/menu.js";
ErrorHandlerFunctionName = "collapse";

  var oImage
  var i 

  for(i=0; i < entity.childNodes.length; i++) {
      if(entity.childNodes(i).tagName == "DIV") {
        if(entity.id != "folderTree") entity.childNodes(i).style.display = "none"
        collapse(entity.childNodes(i))
      }
    }
  entity.open = "false"
  
ErrorHandlerPageName = ErrorHandlerFunctionName = "";
}
function expandAll(entity) {
ErrorHandlerPageName = "Core/Scripts/menu.js";
ErrorHandlerFunctionName = "expandAll";

  var oImage
  var i
  expand(entity, false)

  for(i=0; i < entity.childNodes.length; i++) {
    if(entity.childNodes(i).tagName == "DIV") {
      expandAll(entity.childNodes(i))
    }
  }
  
ErrorHandlerPageName = ErrorHandlerFunctionName = "";
}
// end menu tree functions
//Context menu functions from Context.js
var appState = new applicationState()

function applicationState() {
ErrorHandlerPageName = "Core/Scripts/menu.js";
ErrorHandlerFunctionName = "applicationState";

  this.contextMenu = null
  
ErrorHandlerPageName = ErrorHandlerFunctionName = "";
}

function loadContextMenu(path) {
ErrorHandlerPageName = "Core/Scripts/menu.js";
ErrorHandlerFunctionName = "loadContextMenu";

  var xmlDoc
  var xslDoc
  var contextMenu

  if(path != "") {
    xmlDoc = new ActiveXObject('MSXML2.DOMDocument')
    xmlDoc.async = false;

    xslDoc = new ActiveXObject('MSXML2.DOMDocument')
    xslDoc.async = false;

    xmlDoc.load(path)
    xslDoc.load("../css/context.xsl")   

    if(appState.contextMenu != null) appState.contextMenu.removeNode(true)
  
    document.body.insertAdjacentHTML("beforeEnd", xmlDoc.documentElement.transformNode(xslDoc))
    contextMenu = document.body.childNodes(document.body.childNodes.length-1)

    contextMenu.style.left = window.event.x
    contextMenu.style.top = window.event.y

    appState.contextMenu = contextMenu
    window.event.cancelBubble = true
  }
  
ErrorHandlerPageName = ErrorHandlerFunctionName = "";
}
function loadContextMenuSub(obj) {
ErrorHandlerPageName = "Core/Scripts/menu.js";
ErrorHandlerFunctionName = "loadContextMenuSub";

  var contextMenu
  var parentMenu

  parentMenu = returnContainer(obj)
  contextMenu = document.all[obj.id + "Sub"]
  contextMenu.style.display = "block"
  contextMenu.style.top = obj.offsetTop + parentMenu.style.pixelTop
  contextMenu.style.left = obj.offsetWidth + parentMenu.style.pixelLeft
  parentMenu.subMenu = contextMenu
  
ErrorHandlerPageName = ErrorHandlerFunctionName = "";
}
function contextHighlightRow(obj) {
ErrorHandlerPageName = "Core/Scripts/menu.js";
ErrorHandlerFunctionName = "contextHighlightRow";

  var parentMenu
  var subMenu
  var i

  parentMenu = returnContainer(obj)

  if(obj.selected == "false") {
    for(i=0; i < obj.childNodes.length; i++) {
      obj.childNodes(i).style.borderTop = "1px solid white"
      obj.childNodes(i).style.borderBottom = "1px solid white"

      if(obj.childNodes(i).cellIndex == 0) {
        obj.childNodes(i).style.borderLeft = "1px solid white"
      }
      else if (obj.childNodes(i).cellIndex == obj.cells.length-1) {
        obj.childNodes(i).style.borderRight = "1px solid white"
      }
    }

    if(parentMenu.subMenu != null && parentMenu != parentMenu.subMenu) {
      subMenu = parentMenu.subMenu

      while(subMenu != null) {
        subMenu.style.display = "none"
        subMenu = subMenu.subMenu
      }
    }
    obj.selected = "true"
  }
  else {
    for(i=0; i < obj.childNodes.length; i++) {
      if(i == 0) {
        obj.childNodes(i).style.borderTop = "1px solid " + obj.titlebar
        obj.childNodes(i).style.borderBottom = "1px solid " + obj.titlebar
      }
      else {
        obj.childNodes(i).style.borderTop = "1px solid " + obj.background
        obj.childNodes(i).style.borderBottom = "1px solid " + obj.background
      }
      
      if(obj.childNodes(i).cellIndex == 0) {
        obj.childNodes(i).style.borderLeft = "1px solid " + obj.titlebar
      }
      else if (obj.childNodes(i).cellIndex == obj.cells.length-1) {
        obj.childNodes(i).style.borderRight = "1px solid " + obj.background
      }
    }
    obj.selected = "false"
  }
ErrorHandlerPageName = ErrorHandlerFunctionName = "";
}
function clean() {
ErrorHandlerPageName = "Core/Scripts/menu.js";
ErrorHandlerFunctionName = "clean";

  var contextMenu  
  // remove and destroy context menu
  if(appState.contextMenu != null) {
    contextMenu = appState.contextMenu.removeNode(true)
    contextMenu = null
	}
ErrorHandlerPageName = ErrorHandlerFunctionName = "";
}
function returnContainer(container) {
ErrorHandlerPageName = "Core/Scripts/menu.js";
ErrorHandlerFunctionName = "returnContainer";

  while(container.tagName != "DIV") {
    container = container.parentNode  
  }
ErrorHandlerPageName = ErrorHandlerFunctionName = "";
  return container
}
// end context menu functions


// Added by Sachin Parasher
document.onkeydown = checkKeys

function checkKeys(e)
{
ErrorHandlerPageName = "Core/Scripts/menu.js";
ErrorHandlerFunctionName = "checkKeys";

	if(document.all)
	{
	/*
		if (event.keyCode==116) //This is for F5
		{
			alert('No refresh !');
			event.keyCode=0;
			return false;
		}
	*/
		if (event.keyCode==123) //This is for F12
		{
			// alert('F12 captured !');
			
			// Frame name : FooterMiscLink
			// Function showSig()
			parent.frames.item('FooterMiscLink').window.showSig();
			
			event.keyCode=0; // 0 = disable key event OR remove this line for release F12 event
			ErrorHandlerPageName = ErrorHandlerFunctionName = "";
			return false;
		}
	}
ErrorHandlerPageName = ErrorHandlerFunctionName = "";
}

// End
