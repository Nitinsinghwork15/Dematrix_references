
function CheckClientID(){
	var Error = false;
	var MyTextBox1 = document.getElementById ("textClientID");
	var Client_ID = "";
	if(MyTextBox1 != null){
	
		if(MyTextBox1.value != "")Client_ID =MyTextBox1.value;	
		if(Client_ID.length>8)Error= true;	
		else {
			var CheckText = Client_ID.toLowerCase();
			var starPres=CheckText.split("*");	
			if(starPres.length <= 1){
				var starPres=CheckText.split("?");	
				if(starPres.length <= 1){					
					if((Client_ID == "")||(Client_ID == "undefined"))Error= true;				
				}
			}	
		}	
	}
	if(Error){alert("Invalid Client_ID"); return;}
	else if(Client_ID != ""){
		var Client_IDCode = document.getElementById ("tmpTag");
		if(Client_IDCode != null){				
				var ParmStr = "&FiledsRet=" + FiledsRetClinetID + "&pageSize=" + pageSizeClinetID + "&SearchInterface=" +SearchInterfaceClientID +"&EnableCName=" +EnableClientName ;
			Client_IDCode.src = window.parent.serverPath + "/Controls/Ctrl_Client_Id/default.aspx?Client_ID=" +Client_ID +ParmStr;			
		}	
	}
	else {alert("Invalid Client_ID"); return;}
}

function PutText(textStr, ComapanyName){	
	var tmptag = document.getElementById("textISIN");
	if(tmptag != null)tmptag.value = textStr;
	else alert('null');
}

function ShowPopUpClient(){
var Error = false;
	var MyTextBox1 = document.getElementById ("textClientID");
	var Client_ID = "*";
	if(MyTextBox1 != null){
		if(MyTextBox1.value != "")Client_ID =MyTextBox1.value;	
		if(Client_ID.length>8)Error= true;	
		else {
			var CheckText = Client_ID.toLowerCase();
			var starPres=CheckText.split("*");	
			if(starPres.length <= 1){
				var starPres=CheckText.split("?");	
				if(starPres.length <= 1){					
					if((Client_ID == "")||(Client_ID == "undefined"))Error= true;				
				}
			}	
		}	
	}
	if(Error){alert("Invalid Client_ID"); return;}
	else if(Client_ID != ""){
		var Client_IDCode = document.getElementById ("tmpTag");
		if(Client_IDCode != null){				
			var ParmStr = "&FiledsRet=" + FiledsRetClinetID + "&pageSize=" + pageSizeClinetID + "&SearchInterfaceClient_Id=" +SearchInterfaceClientID +"&EnableCName= " +EnableClientName ;
			Client_IDCode.src = window.parent.serverPath + "/Controls/Ctrl_Client_Id/default.aspx?Client_ID=" +Client_ID +ParmStr;			
		}	
	}
	else {alert("Invalid ISIN"); return;}
}