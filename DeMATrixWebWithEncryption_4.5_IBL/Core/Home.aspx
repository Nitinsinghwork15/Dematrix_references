<%@ Page language="c#" Codebehind="Home.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.Core.Home" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
  <HEAD>
		<title>Home</title>
<meta content="Microsoft Visual Studio 7.0" name=GENERATOR>
<meta content=C# name=CODE_LANGUAGE>
<meta content=JavaScript name=vs_defaultClientScript>
<meta content=http://schemas.microsoft.com/intellisense/ie5 name=vs_targetSchema><LINK href="css/eDPBOSS.css" type=text/css rel=stylesheet ><LINK href="css/menu.css" type=text/css rel=stylesheet >
<SCRIPT language=Javascript src="scripts/menu.js"></SCRIPT>

<SCRIPT language=Javascript src="scripts/util.js"></SCRIPT>

<SCRIPT language=Javascript src="../NSDL/scripts/util.js"></SCRIPT>

<script>
		function getSYSKeyValueXML()
		{
			
			if(document.all("SYSKeyValueDetails") == null)
			{
				//alert("DeMATrix dll and User Password system does not match.\r\nPlease check that dll and user password, both are of type USM / NonUSM.\r\nContact DeMATrix support for more details.");
				return;
			}
			//var ResponseXMLDOM = new ActiveXObject("MSXML2.DOMDocument");												
			//ResponseXMLDOM.loadXML(KeyValueDetails);
			var xmlSYSKeyValue = "";
			xmlSYSKeyValue = document.all("SYSKeyValueDetails").xml;
			//alert(xmlNSDLKeyValue);
			window.parent.frames("Footer").window.xmlSYSKeyValue.innerText =xmlSYSKeyValue ;
			
		}
		function getNSDLKeyValueXML()
		{
			
			if(document.all("NSDLKeyValueDetails") == null)
			{
				//alert("DeMATrix dll and User Password system does not match.\r\nPlease check that dll and user password, both are of type USM / NonUSM.\r\nContact DeMATrix support for more details.");
				return;
			}
			//var ResponseXMLDOM = new ActiveXObject("MSXML2.DOMDocument");												
			//ResponseXMLDOM.loadXML(KeyValueDetails);
			var xmlNSDLKeyValue = "";
			xmlNSDLKeyValue = document.all("NSDLKeyValueDetails").xml;
			//alert(xmlNSDLKeyValue);
			window.parent.frames("Footer").window.xmlNSDLKeyValue.innerText =xmlNSDLKeyValue ;
			
		}
		function getCDSLKeyValueXML()
		{
			if(document.all("CDSLKeyValueDetails") == null)
			{
				return;
			}
			//var ResponseXMLDOM = new ActiveXObject("MSXML2.DOMDocument");												
			//ResponseXMLDOM.loadXML(KeyValueDetails);
			var xmlCDSLKeyValue = "";
			xmlCDSLKeyValue  = document.all("CDSLKeyValueDetails").xml;
			//alert(xmlNSDLKeyValue);
			window.parent.frames("Footer").window.xmlCDSLKeyValue.innerText =xmlCDSLKeyValue  ;
		}
		function checkBODProcessRequired()
		{		
			return;
			var sNSDL = getKeyValueSetting('BEGIN_OF_DAY_PROCESS_REQUIRED','NSDL') ;
			var sCDSL = getKeyValueSetting('BEGIN_OF_DAY_PROCESS_REQUIRED','CDSL') ;
			
			var sNSDLText = document.getElementById("lblMessage").innerText.substring(0,67);
			var sCDSLText = document.getElementById("lblMessage").innerText.substring(68,136);
			document.getElementById("lblMessage").innerText = "";
			if(sNSDL == "Y")
			{
				document.getElementById("lblMessage").innerText = document.getElementById("lblMessage").innerText + sNSDLText;
			}
			if(sCDSL == "Y")
			{
				document.getElementById("lblMessage").innerText = document.getElementById("lblMessage").innerText + sCDSLText;
			}
		}
		</script>
</HEAD>
<body 
onload=getNSDLKeyValueXML();getCDSLKeyValueXML();getSYSKeyValueXML();checkBODProcessRequired();InitializeMenuArea();>
<DIV 
style="Z-INDEX: 1; LEFT: 25px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 10px">
<form id=Home method=post runat="server"><STRONG>
<span id='lblTitle' style="display:none">Home</span>
<P align=center></P>
<P align=center>Home Page </P>
<P align=center><asp:label id=lblMessage runat="server" Height="24px" Width="469px">Label</asp:label></P></STRONG><iframe 
style="Z-INDEX: 1; LEFT: 25px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 76px; HEIGHT: 264px" 
src="..\Messages\Messages.htm" frameBorder=no scrolling=auto>
				</iframe></form></DIV>
	</body>
</HTML>
