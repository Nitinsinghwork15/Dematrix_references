function initialize(Menuname) { 
ErrorHandlerPageName = "Core/Scripts/tree.js";
ErrorHandlerFunctionName = "initialize";

 var xmlString = "";
 var elementCount ;
 var xmlDoc;
 var xslDoc  ;
 xmlDoc = new ActiveXObject('Microsoft.XMLDOM');
 xmlDoc.async = false;
 xslDoc = new ActiveXObject('Microsoft.XMLDOM');
 xslDoc.async = false;
 //alrt();
 xmlDoc.loadXML(document.forms.item("Header").XmlMenu.value) ;
 xslDoc.load("css/tree.xsl")  ;
 
 elementCount =  xmlDoc.getElementsByTagName("tree/entity").length 
   xmlString = "";
 for (var i=0;i< elementCount ; i ++)
 {
 //alrt(xmlDoc.getElementsByTagName("tree/entity").item(i).attributes(0).text); 
 if (xmlDoc.getElementsByTagName("tree/entity").item(i).attributes(0).text + " " == ""+Menuname+"" )  
	 {	 
	   	xmlString = xmlDoc.getElementsByTagName("tree/entity").item(i).xml 
	} 
 
 }
  
 xmlDoc.loadXML(xmlString);
 parent.frames.item("LeftPane").window.document.all("folderTree").innerHTML = xmlDoc.documentElement.transformNode(xslDoc);
 
}

function clickOnEntity(entity) {
ErrorHandlerPageName = "Core/Scripts/tree.js";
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
ErrorHandlerPageName = "Core/Scripts/tree.js";
ErrorHandlerFunctionName = "expand";

  var oImage

  oImage = entity.childNodes(0).all["image"]
  oImage.src = entity.imageOpen

  for(i=0; i < entity.childNodes.length; i++) {
    if(entity.childNodes(i).tagName == "DIV") {
      entity.childNodes(i).style.display = "block"
    }
  }
  entity.open = "true"
}

function collapse(entity) {
ErrorHandlerPageName = "Core/Scripts/tree.js";
ErrorHandlerFunctionName = "collapse";

  var oImage
  var i

  oImage = entity.childNodes(0).all["image"]
  oImage.src = entity.image

  for(i=0; i < entity.childNodes.length; i++) {
      if(entity.childNodes(i).tagName == "DIV") {
        if(entity.id != "folderTree") entity.childNodes(i).style.display = "none"
        collapse(entity.childNodes(i))
      }
    }
  entity.open = "false"
}

function expandAll(entity) {
ErrorHandlerPageName = "Core/Scripts/tree.js";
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