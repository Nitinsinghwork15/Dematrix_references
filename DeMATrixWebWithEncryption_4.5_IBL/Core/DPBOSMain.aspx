<%@ Page language="c#" Codebehind="DPBOSMain.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.Core.DPBOSMain" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<title>DeMATrix</title>
<Header>
	<SCRIPT ID="clientEventHandlersJS" LANGUAGE="javascript">

<!--

function subMenu_onmouseover() {
//alert(document.getElementById("subMenuSpan").style.width);   
/*document.getElementById("SubMenu").style.width = "30%";
document.getElementById("Main").style.width = "70%";
*/
}
function Logout()
{
	document.all("hdnSSOUserId").value = "";
//alert('bye');
	var objXmlDom = new ActiveXObject("Microsoft.XMLDOM");
	var objHTTP = new ActiveXObject("Microsoft.XMLHTTP");
	var szURL = "Login.aspx?ERR=SESSION TIMEOUT";
	var szHttpMethod = "POST";
	var szRequest = "";
	objHTTP.Open(szHttpMethod, szURL, false);
	objHTTP.SetRequestHeader("Content-Type", "application/x-www-form-urlencoded");
	objHTTP.Send(szRequest);
//alert('bye1');

}

function Main_onmouseover(){
/*document.getElementById("SubMenu").style.width = "2%";
document.getElementById("Main").style.width = "98%";
*/
}
//-->


var scrtxt="Developed @ WINSOFT TECHNOLOGIES By:- Arun,Pushpendra,Neetu,Ashish,Michael and Basavraj...." 
var lentxt=scrtxt.length;
var width=100;
var pos=1-width;

function scroll() {
  pos++;
  var scroller="";
  if (pos==lentxt) {
    pos=1-width;
  }
  if (pos<0) {
    for (var i=1; i<=Math.abs(pos); i++) {
      scroller=scroller+" ";}
    scroller=scroller+scrtxt.substring(0,width-i+1);
  }
  else {
    scroller=scroller+scrtxt.substring(pos,width+pos);
  }
  window.status = scroller;
  setTimeout("scroll()",150);
  }

function Body_OnLoad()
  {
	document.body.style.overflow ='hidden';	
	var UserId = document.all("hdnSSOUserId").value;		
	if(UserId != "" && UserId != "-1")
	{		
		document.all("main").src            = "login.aspx?SSOID="+ UserId;		
		document.all("FooterMiscLink").src	= "FooterMiscLink.htm";
	}
		 
  }
	</SCRIPT>
</Header>
<Body leftmargin="0" topMargin="0" onload="Body_OnLoad();" onunload="Logout()">
	<form name="frmDPBosMain">
		<INPUT id="hdnSSOUserId" type="hidden" size="1" value="-1" name="hdnSSOUserId" runat="server">
		<INPUT id="hdnSSOUrl" type="hidden" size="1" name="hdnSSOUrl" runat="server">
	</form>
	<iframe style="BORDER-RIGHT:0em solid; BORDER-TOP:0em solid; BORDER-LEFT:0em solid; BORDER-BOTTOM:0em solid"
		name="Header" width="100%" height="12%" src="Header.aspx" frameborder="0" scrolling="no"></iframe>
	<!--<iframe onmouseover="subMenu_onmouseover()" Id="main" name = "Main" width=23% height=  70%    src= "submenu.htm" frameborder=0 scrolling=no> </iframe> -->
	<iframe style="BORDER-RIGHT:0em solid; BORDER-TOP:0em solid; BORDER-LEFT:0em solid; BORDER-BOTTOM:0em solid"
		id="main" name="main" width="100%" height="82%" src="login.aspx" scrolling="yes"></iframe>
	<iframe style="BORDER-RIGHT:0em solid; BORDER-TOP:0em solid; BORDER-LEFT:0em solid; BORDER-BOTTOM:0em solid"
		name="StatusBar" width="65%" height="4%" src="StatusBar.htm" frameborder="0" scrolling="no"></iframe>
	<iframe style="BORDER-RIGHT:0em solid; BORDER-TOP:0em solid; BORDER-LEFT:0em solid; BORDER-BOTTOM:0em solid"
		name="FooterMiscLink" width="35%" height="4%" src="FooterMiscLink.htm" frameborder="0"
		scrolling="no"></iframe>
	<iframe style="BORDER-RIGHT:0em solid; BORDER-TOP:0em solid; BORDER-LEFT:0em solid; BORDER-BOTTOM:0em solid"
		name="Footer" width="100%" height="3%" src="Footer.htm" frameborder="0" scrolling="no"></iframe>
</Body>
