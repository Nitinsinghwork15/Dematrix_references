function ini(){		
ErrorHandlerPageName = "Core/Scripts/client.js";
ErrorHandlerFunctionName = "ini";

al(UserName)
	hostName=document.location.hostname;
	alert(hostName)
	var UserNameNode = 	document.getElementById("UserNameNode");
	if(UserNameNode != null)UserNameNode.innerText = UserName;
	
}