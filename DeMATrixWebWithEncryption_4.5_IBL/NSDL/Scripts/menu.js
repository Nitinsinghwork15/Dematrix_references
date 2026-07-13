// Disable Right Click
document.oncontextmenu = new Function("return false");

// JavaScript Error Handler Start
var IsHandleError = true;
var ErrorHandlerPageName = "";
var ErrorHandlerFunctionName = "";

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
YOffset=0; // no quotes!! 
XOffset=0;
staticYOffset=0; // no quotes!!
slideSpeed=20 // no quotes!!
waitTime=100; // no quotes!! this sets the time the menu stays out for after the mouse goes off it.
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
ErrorHandlerPageName = "NSDL/Scripts/menu.js";
ErrorHandlerFunctionName = "moveOut";

//return;
try{
if ((NS6||NS)&&parseInt(ssm.left)<0 || IE && ssm.pixelLeft<0) {

clearTimeout(moving);moving = setTimeout('moveOut()', slideSpeed);slideMenu(10)}
else{clearTimeout(moving);moving=setTimeout('null',1);hideLists();}
}
catch(ex){}
};

function moveBack()
{	
ErrorHandlerPageName = "NSDL/Scripts/menu.js";
ErrorHandlerFunctionName = "moveBack";

//return;	
	clearTimeout(moving);moving = setTimeout('moveBack1()', waitTime)
}
function moveBack1() 
{
ErrorHandlerPageName = "NSDL/Scripts/menu.js";
ErrorHandlerFunctionName = "moveBack1";

if ((NS6||NS) && parseInt(ssm.left)>(-menuWidth) || IE && ssm.pixelLeft>(-menuWidth)) {
clearTimeout(moving);moving = setTimeout('moveBack1()', slideSpeed);slideMenu(-10)}
else 
{clearTimeout(moving);moving=setTimeout('null',1);displayLists()}
}
function slideMenu(num){
ErrorHandlerPageName = "NSDL/Scripts/menu.js";
ErrorHandlerFunctionName = "slideMenu";

if (IE) {ssm.pixelLeft += num;}
}

function makeStatic() {
ErrorHandlerPageName = "NSDL/Scripts/menu.js";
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
}

//?/ comented to remove as not used anywhere
//?/ function buildBar() {
//?/ if(barText.indexOf('<IMG')>-1) {tempBar=barText}
//?/ else{for (b=0;b<barText.length;b++) {tempBar+=barText.charAt(b)+"<BR>"}}
//?/ document.write('<td align="center" rowspan="100" width="'+barWidth+'" bgcolor="'+barBGColor+'" valign="'+barVAlign+'"><p align="center"><font face="'+barFontFamily+'" Size="'+barFontSize+'" COLOR="'+barFontColor+'"><B>'+tempBar+'</B></font></p></TD>')
//?/ }

function initSlide() {
ErrorHandlerPageName = "NSDL/Scripts/menu.js";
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
	ErrorHandlerPageName = "NSDL/Scripts/menu.js";
	ErrorHandlerFunctionName = "showMenu";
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
} catch(e){}
	return;		
}
/// getMenuItem
/// This function returns html transformed using menu item xml and xsl.
/// Input - Menu name (main menu)
/// Output - None
/// Return - html string representing submenus
function getMenuItem(Menuname) 
{ 
	ErrorHandlerPageName = "NSDL/Scripts/menu.js";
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
	return(retVal);  
}
function hideLists()
{
	ErrorHandlerPageName = "NSDL/Scripts/menu.js";
	ErrorHandlerFunctionName = "hideLists";

	var allDocItems = document.getElementsByTagName("SELECT");
	var length =  allDocItems.length;	
	for (var i=0 ;i<length; i++)    
	{			
		allDocItems[i].style.display="none";		
	}		
}
function displayLists()
{
	ErrorHandlerPageName = "NSDL/Scripts/menu.js";
	ErrorHandlerFunctionName = "displayLists";

	var allDocItems = document.getElementsByTagName("SELECT");
	var length =  allDocItems.length;	
	for (var i=0 ;i<length; i++)    
	{			
		allDocItems[i].style.display="inline";		
	}	

} 
///InitializeMenuArea()
// This function must be called in all form where menu area side is to be shown
// This function inserts menu area tags at the begining of BODY tag
// Input - None
// Output - None
// Return - None
function InitializeMenuArea()
{
	ErrorHandlerPageName = "NSDL/Scripts/menu.js";
	ErrorHandlerFunctionName = "InitializeMenuArea";

	//if (!selectedMenu) return ;
	
	var menuAreaHtml="";
	
	menuAreaHtml = '<DIV ID="basessm" style="visibility:VISIBLE; Position : relative; Left : '+XOffset+'px ; Top : 0 ;Z-Index : 1000;width:'+(menuWidth+barWidth+10)+';">'	
	menuAreaHtml +=	'<DIV ID="thessm" style="visibility:VISIBLE; Position : relative ;Left : '+(-menuWidth)+'px ;Top : 0 ;Z-Index : 1000;" '
	menuAreaHtml +=	' onmouseout="moveBack();">'
	menuAreaHtml += '<table class="menuTable" border="0" cellpadding="0" cellspacing="0" width="(menuWidth+barWidth+2)" >';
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
	var headerFrameDoc = parent.frames.item("Header").window.document;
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
	}	
	
	//moveBack();
	//alert("arun");
	//alert(document.all("thessm").style);
	//document.all("thessm").style.visibility = "visible";
}			
/// getSideBarHtml
/// This function returns html string for side bar shown in menu area.
/// Text for the side bar title is current menu selected
/// Input - None
/// Output - None
/// Return - html string for side bar presentation
function getSideBarHtml(){
	ErrorHandlerPageName = "NSDL/Scripts/menu.js";
	ErrorHandlerFunctionName = "getSideBarHtml";

	var sHtml;
	tempBar = "";
	for (b=0;b<barText.length;b++) {tempBar+=barText.charAt(b)+"<BR>"}
	sHtml = '<td align="center" rowspan="100" width="'+barWidth+'" bgcolor="'+barBGColor+'" valign="'+barVAlign+'"><p align="center"><font face="'+barFontFamily+'" Size="'+barFontSize+'" COLOR="'+barFontColor+'"><B>'+tempBar+'</B></font></p></TD>';
	return sHtml;
}

/// menu tree functions
function clickOnEntity(entity) {
	ErrorHandlerPageName = "NSDL/Scripts/menu.js";
	ErrorHandlerFunctionName = "clickOnEntity";

  if(entity.open == "false") {
    expand(entity, true)
  }
  else {
    collapse(entity)
  }
  clean()
  window.event.cancelBubble = "true"
}
function expand(entity) {
	ErrorHandlerPageName = "NSDL/Scripts/menu.js";
	ErrorHandlerFunctionName = "expand";

  var oImage  
  for(i=0; i < entity.childNodes.length; i++) {
    if(entity.childNodes(i).tagName == "DIV") {
      entity.childNodes(i).style.display = "block"
    }
  }
  entity.open = "true"  
}
function collapse(entity) {
	ErrorHandlerPageName = "NSDL/Scripts/menu.js";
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
}
function expandAll(entity) {
	ErrorHandlerPageName = "NSDL/Scripts/menu.js";
	ErrorHandlerFunctionName = "expandAll";

  var oImage
  var i
  expand(entity, false)

  for(i=0; i < entity.childNodes.length; i++) {
    if(entity.childNodes(i).tagName == "DIV") {
      expandAll(entity.childNodes(i))
    }
  }
}
// end menu tree functions
//Context menu functions from Context.js
var appState = new applicationState()

function applicationState() {
	ErrorHandlerPageName = "NSDL/Scripts/menu.js";
	ErrorHandlerFunctionName = "applicationState";

  this.contextMenu = null
}

function loadContextMenu(path) {
	ErrorHandlerPageName = "NSDL/Scripts/menu.js";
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
}
function loadContextMenuSub(obj) {
	ErrorHandlerPageName = "NSDL/Scripts/menu.js";
	ErrorHandlerFunctionName = "loadContextMenuSub";

  var contextMenu
  var parentMenu

  parentMenu = returnContainer(obj)
  contextMenu = document.all[obj.id + "Sub"]
  contextMenu.style.display = "block"
  contextMenu.style.top = obj.offsetTop + parentMenu.style.pixelTop
  contextMenu.style.left = obj.offsetWidth + parentMenu.style.pixelLeft
  parentMenu.subMenu = contextMenu
}
function contextHighlightRow(obj) {
	ErrorHandlerPageName = "NSDL/Scripts/menu.js";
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
}
function clean() {
	ErrorHandlerPageName = "NSDL/Scripts/menu.js";
	ErrorHandlerFunctionName = "clean";

  var contextMenu  
  // remove and destroy context menu
  if(appState.contextMenu != null) {
    contextMenu = appState.contextMenu.removeNode(true)
    contextMenu = null
	}
}
function returnContainer(container) {
	ErrorHandlerPageName = "NSDL/Scripts/menu.js";
	ErrorHandlerFunctionName = "returnContainer";

  while(container.tagName != "DIV") {
    container = container.parentNode  
  }
  return container
}
// end context menu functions
