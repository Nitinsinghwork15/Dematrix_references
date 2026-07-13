function Check(){
	var Error = false;
	var MyTextBox1 = document.getElementById ("textISIN");
	var ISIN = "";
	if(MyTextBox1 != null){
		ISIN =MyTextBox1.value;	
		if(ISIN.length>12)Error= true;	
		else {
			var CheckText = ISIN.toLowerCase();
			var starPres=CheckText.split("*");	
			if(starPres.length <= 1){
				var starPres=CheckText.split("?");	
				if(starPres.length <= 1){					
					var starPres=CheckText.split("in");	
					if(starPres.length <= 1)Error= true;	
					else if((ISIN == "")||(ISIN == "undefined"))Error= true;				
				}
			}	
		}	
	}
	if(Error){alert("Invalid ISIN"); return;}
	else if(ISIN != ""){
		var ISINCode = document.getElementById ("ISINCode");
		if(ISINCode != null){				
			var ParmStr = "&FiledsRet=" + FiledsRetISIN + "&pageSize=" + pageSizeISIN + "&SearchInterface=" +SearchInterfaceISIN +"&EnableCompany= " +EnableCompanyISIN ;
			ISINCode.src = window.parent.serverPath + "/Controls/Con_ISIN/default.aspx?ISIN=" +ISIN +ParmStr;			
		}	
	}
	else {alert("Invalid ISIN"); return;}
}

function PutText(textStr, ComapanyName){	
	var tmptag = document.getElementById("textISIN");
	if(tmptag != null)tmptag.value = textStr;
	else alert('null');
}

function ShowPopUp(){
	var Error = false;
	var MyTextBox1 = document.getElementById ("textISIN");
	var ISIN = "*";
	if(MyTextBox1 != null){
		if(MyTextBox1.value != "")ISIN =MyTextBox1.value;	
		if(ISIN.length>12)Error= true;	
		else {
			var CheckText = ISIN.toLowerCase();
			var starPres=CheckText.split("*");	
			if(starPres.length <= 1){
				var starPres=CheckText.split("?");	
				if(starPres.length <= 1){					
					var starPres=CheckText.split("in");	
					if(starPres.length <= 1)Error= true;	
					else if((ISIN == "")||(ISIN == "undefined"))Error= true;				
				}
			}	
		}	
	}
	if(Error){alert("Invalid ISIN"); return;}
	else if(ISIN != ""){
		var ISINCode = document.getElementById ("ISINCode");
		if(ISINCode != null){				
			var ParmStr = "&FiledsRet=" + FiledsRetISIN + "&pageSize=" + pageSizeISIN + "&SearchInterface=true&EnableCompany= " +EnableCompanyISIN ;
			ISINCode.src = window.parent.serverPath + "/Controls/Con_ISIN/default.aspx?ISIN=" +ISIN +ParmStr;			
		}	
	}
	else {alert("Invalid ISIN"); return;}
}


