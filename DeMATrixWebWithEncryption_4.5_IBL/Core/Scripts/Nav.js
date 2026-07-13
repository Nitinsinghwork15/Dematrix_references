var objList=new Array();
var count=0;
function MItem(){
	var id
	var name
	var parent
	var firstChild
	var nextSibling;
	var design;
}


function CreateArr(){
	ar str = "<b><a id='main1' parent='root' name = 'main1'>";
   str += "<a id='mainchild1' parent='main1' name = 'mainchild1'/>";
   str += "</a><a parent='root' id='main2' name = 'main2'/></b>";
   var tmpTagNode = window.document.getElementById("tmpTag");
	if(tmpTagNode != null) {
		var nav = document.getElementById("nav");
		tmpTagNode.innerHTML = str;
		var i = 1;
		var CurrNode= nav;
		while(tmpTagNode.firstChild != null){
			var tmpTagNode = tmpTagNode.firstChild;
			curr = new MItem();
			curr.id = tmpTagNode.id;
			curr.name = tmpTagNode.name		
			objList[count]=curr;
			count=count+1;	
			presNode(curr.id, curr.name, CurrNode);
		}
	}

}


function presNode(idref, name, node){

	var navStreee="<table id='nav"+idref+"' cellspacing='0' cellpadding='1' border='0' width='100%'><tr><td width='6%'></td><td width='94%' id='nav"+idref+"_c'><font style='cursor:pointer;cursor:hand' onClick=javascript:alert('hello') onMouseOver=window.status='"+idref+"';changeCol('"+idref+"',false); onMouseOut=window.status='';changeCol('"+idref+"',true);><strong><font id='nav"+idref+"_f' face='verdana' color='blue' size='1' >"+name+"</font></strong></font></td></tr></table>";
	var tmpDiv = document.getElementById("tmp");
	if(tmpDiv!=null){		
		tmpDiv.innerHTML =navStreee;
		var navStId = tmpDiv.firstChild.id;
		var tmpRef = document.getElementById(navStId);
		node.insertBefore(tmpRef, null);
		//node.parentNode.insertBefore(tmpRef, node.nextSibling);
		alert(node.innerHTML)
	}	
	else alert("null");
}

function iniNav(){	
	//document.getElementById("leftFrame").src = "http://"+hostName+AppName+"/core/testnav.xml";
	CreateArr();
}