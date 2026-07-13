<%@ Page language="c#" Codebehind="Header.aspx.cs" AutoEventWireup="false" validateRequest="false" Inherits="eDPBOS.Header" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>Header</title>
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<!--<SCRIPT language="Javascript" src="scripts/tree.js"></SCRIPT>-->
		<SCRIPT language="Javascript" src="scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
		<SCRIPT language="javascript" id="clientEventHandlersJS">
		
<!--
var oXmlDoc
function window_onload() {
var tableRow;
var tableCell;
var strCellText;
var strCellTextOpId;


oXmlDoc = new ActiveXObject('Microsoft.XMLDOM');
oXmlDoc.loadXML(document.forms.item("Header").XmlMenu.value);
tableRow = menu.insertRow();
	for (var i=0 ; i< oXmlDoc.getElementsByTagName('tree/entity').length ; i++)
	{
	strCellText = oXmlDoc.getElementsByTagName('tree/entity').item(i).childNodes(0).text ;
	strCellTextOpId = oXmlDoc.getElementsByTagName('tree/entity').item(i).childNodes(1).text ;
	menu.insertRow ;
	tableCell = tableRow.insertCell();
	tableCell = tableRow.insertCell();
	tableCell.innerHTML = "<STRONG> &nbsp; <FONT STYLE:cursor=hand face='MS Sans Serif' size=1 >" + strCellText + "  </FONT></STRONG>" ;
	//tableCell.innerHTML = "<b><FONT STYLE:cursor=hand face='MS Sans Serif' size=1 >" + strCellText + "</b> | </FONT>" ;
	//tableCell.Bgcolor = "#eeeeee"
	tableCell.id   = strCellText	;
	tableCell.name = strCellTextOpId	;
	tableCell.attachEvent("onclick", MenuSelect);
	}
	//buildMenu();
	try
	{
	var subMenuWindow = parent.frames.item('main').window;
	
	subMenuWindow.location.reload();
	}catch(e){}
	return 0;
}
function  MenuSelect( )
{	
	
	var currentMenuOpId;
	currentMenuOpId = event.srcElement.parentElement.parentElement.name;
	//alert(currentMenuOpId);
	LoadXmlMenuForCurrentMenu(currentMenuOpId);
	document.all("currentMenu").value = event.srcElement.innerText;	
	showMenu(document.all("currentMenu").value);
//initialize(event.srcElement.innerText)
}

function  LoadXmlMenuForCurrentMenu(currentMenuOpId)
{
	oXmlDoc = new ActiveXObject('Microsoft.XMLDOM');
	oXmlDoc.loadXML(document.forms.item("Header").XmlMenu.value);
	var oMainMenuEntity = oXmlDoc.selectSingleNode("tree/entity[OP_ID = '"+ currentMenuOpId+"' ]");
	var oMenuEntity = oXmlDoc.selectSingleNode("tree/entity[OP_ID = '"+ currentMenuOpId+"' ]/contents");
	if(oMenuEntity != null && oMenuEntity.childNodes.length == 0)
	{
		///code for XML HTTP call to get the UserMenuXML for selected menu
		///////////////////////////////////////////////////////////////////
		//test string
		//var strCurrentMenuXml ='<tree><entity id="Admin"><description>Admin</description><OP_ID>1</OP_ID><PARENT_ID>0</PARENT_ID><link></link><contents>	<entity id="Manage Users">	<description>Manage Users</description>	<OP_ID>30</OP_ID><PARENT_ID>1</PARENT_ID><link>../Core/UserManagement.aspx</link><contents></contents></entity></contents></entity></tree>';
		var strCurrentMenuXml; 
		
		var objHTTP = new ActiveXObject("Microsoft.XMLHTTP")	
		var sURL = "Header.aspx?MODE=GETMENUXML&OP_ID=" + currentMenuOpId;;  
		objHTTP.Open('POST',sURL,false)
		objHTTP.Send()
		var szReply = objHTTP.ResponseText;		
		
		if (objHTTP.status != 200)
		{	//failure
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
		strCurrentMenuXml = objXmlDom.xml;
		///////////////////////////////////////////////////////////////////
		
		//Load the menu xml in XML object for processing
		var oXmlCurrentMenu;
		oXmlCurrentMenu = new ActiveXObject('Microsoft.XMLDOM');
		oXmlCurrentMenu.loadXML(strCurrentMenuXml);
		//find out the child nodes and append them to the main menu xml entity
		var oCurrentMenuContents = oXmlCurrentMenu.selectSingleNode("tree/entity[OP_ID = '"+ currentMenuOpId+"' ]");
		
		var ichildCnt =oMainMenuEntity.childNodes.length - 1;
		for (var i=ichildCnt-1 ; i>= 0 ; i--)
		{
			var eleChild = oMainMenuEntity.childNodes(i);
			oMainMenuEntity.removeChild(eleChild);
		}
		
		if(oCurrentMenuContents != null)
		{
			for (var i=0 ; i< oCurrentMenuContents.childNodes.length; i++)
			{
				oMainMenuEntity.appendChild(oCurrentMenuContents.childNodes(i));
			}
			//store the updated xml back to header hidden field
			document.forms.item("Header").XmlMenu.value=oXmlDoc.xml;
		}
		else
		{
			alert("Unable to load the menu details");
		}
	}
}
			
//-->
		</SCRIPT>
		<script type="text/Jscript">
			
		function cmdYearList_onclick() 
		{	
			var retVal="";
			var oArg = new Object();
			oArg.FinYear = document.getElementById("lblFinYear").innerText;
			oArg.NSDLDPID = document.getElementById("lblNSDLDpId").innerText;
			oArg.CDSLDPID = document.getElementById("lblCDSLDpId").innerText;
			retVal=window.showModalDialog("../Core/frameFinancialYearHelpList.htm",oArg,"dialogHeight:340px;dialogWidth:350px; resizable=yes; scrollbars=no;"); 		
			if(retVal.sYearDescription != "")
			{				
				document.getElementById("lblFinYear").innerText = retVal.sYearDescription;
				document.getElementById("lblNSDLDpId").innerText = retVal.sNsdlDpId;
				document.getElementById("lblCDSLDpId").innerText = retVal.sCdslDpId;
				return true; 
			}
			else
			{
				return false ;
			}
			return false;
		}
		
		function showHideDpDetails()
		{
			if(document.getElementById("lblNSDLDpId").innerText=="--NA--")
			{
				document.getElementById("lblNSDLDP").style.display = "none";
				document.getElementById("lblNSDLDpId").style.display = "none";
				document.getElementById("cmdNSDLDPHelpList").style.display = "none";
				document.getElementById("lblNSDLDate").style.display = "none";
				document.getElementById("lblNSDLBusinessDate").style.display = "none";
			}
			if(document.getElementById("lblCDSLDpId").innerText=="--NA--")
			{
				document.getElementById("lblCDSLDate").style.display = "none";
				document.getElementById("lblCDSLDP").style.display = "none";
				document.getElementById("lblCDSLDpId").style.display = "none";
				document.getElementById("cmdCDSLDPHelp").style.display = "none";
				document.getElementById("lblCDSLBusinessDate").style.display = "none";
			}
		}
		
		</script>
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
	</HEAD>
	<body class="BodyColoured" tabIndex="-1" leftMargin="0" topMargin="0" onload="window_onload();showHideDpDetails()"
		MS_POSITIONING="GridLayout">
		<form id="Header" name="Header" method="post" runat="server">
			<INPUT id="hdnVersionNo" style="Z-INDEX: 102; LEFT: 344px; POSITION: absolute; TOP: 56px"
				type="hidden" name="hdnVersionNo" runat="server">
			<TABLE class="BodyColoured" id="Header1" style="HEIGHT: 8px" cellSpacing="0" cellPadding="0"
				width="100%" border="0">
				<TR>
					<TD style="WIDTH: 5%; HEIGHT: 45px" rowSpan="3"><IMG style="WIDTH: 100px; HEIGHT: 50px" src="images/logo3.gif">&nbsp;
					</TD>
					<TD style="HEIGHT: 5px" align="right"><INPUT id="hdn1" style="WIDTH: 17px; HEIGHT: 18px" type="hidden" size="1">User 
						:
					</TD>
					<TD style="WIDTH: 20%; HEIGHT: 5px"><FONT class="HeaderText"><b>&nbsp;&nbsp;<asp:label id="lblUser" runat="server" EnableViewState="False"></asp:label>
							</b></FONT>
					</TD>
					<TD style="WIDTH: 8%; HEIGHT: 5px" align="right"><asp:label id="lblCDSLDP" runat="server" EnableViewState="False">CDSL DP :</asp:label><EM></EM></TD>
					<td style="WIDTH: 15%; HEIGHT: 5px"><FONT color="aliceblue" size="6"><FONT class="HeaderText"><b>&nbsp;
									<asp:label id="lblCDSLDpId" runat="server" EnableViewState="False"></asp:label>&nbsp;</FONT></FONT></STRONG><STRONG><FONT color="aliceblue" size="6"><FONT class="HeaderText">&nbsp;
									<INPUT class="inputButton" id="cmdCDSLDPHelp" style="WIDTH: 18px; HEIGHT: 15px" onclick="return cmdYearList_onclick();"
										type="submit" value="D" name="Button1" runat="server"></B></FONT></FONT></STRONG></td>
					<TD style="WIDTH: 8%; HEIGHT: 5px" align="right"><asp:label id="lblNSDLDP" runat="server" EnableViewState="False">NSDL DP :</asp:label><EM></EM></TD>
					<TD style="WIDTH: 15%; HEIGHT: 5px"><FONT color="aliceblue" size="6"><FONT class="HeaderText"><B>&nbsp;
									<asp:label id="lblNSDLDpId" runat="server" EnableViewState="False"></asp:label>&nbsp;&nbsp;</FONT></FONT></STRONG><STRONG><FONT color="aliceblue" size="6"><FONT class="HeaderText">
									<INPUT class="inputButton" id="cmdNSDLDPHelpList" style="WIDTH: 18px; HEIGHT: 15px" onclick="return cmdYearList_onclick();"
										type="submit" value="D" name="Button2" runat="server"></B></FONT></FONT></STRONG></TD>
					<TD style="WIDTH: 8%; HEIGHT: 5px">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Year :</TD>
					<TD style="HEIGHT: 5px"><FONT color="aliceblue" size="6"><FONT class="HeaderText"><B></B><asp:label id="lblFinYear" runat="server" EnableViewState="False"></asp:label>&nbsp;&nbsp;<INPUT class="inputButton" id="cmdYearHelpList" style="WIDTH: 18px; HEIGHT: 15px" onclick="return cmdYearList_onclick();"
									type="submit" value="Y" name="Button1" runat="server"></FONT></FONT></STRONG><STRONG><FONT color="aliceblue" size="6"><FONT class="HeaderText"></B></FONT></FONT></STRONG></TD>
				</TR>
				<TR>
					<TD style="HEIGHT: 18px" align="right">
					Branch :
					<TD style="WIDTH: 351px; HEIGHT: 18px"><FONT class="HeaderText"><B>&nbsp;
								<asp:label id="lblBranch" runat="server" EnableViewState="False"></asp:label>
								<asp:label id="lblLastLoginTime" runat="server" EnableViewState="False"></asp:label></B></FONT></TD>
					<TD style="WIDTH: 99px; HEIGHT: 18px" align="right"><asp:label id="lblCDSLDate" runat="server" EnableViewState="False">Date :</asp:label></TD>
					<TD style="WIDTH: 282px; HEIGHT: 18px"><FONT color="aliceblue" size="6"><FONT class="HeaderText"><B>&nbsp;
									<asp:label id="lblCDSLBusinessDate" runat="server" EnableViewState="False"></asp:label></FONT></FONT></STRONG><STRONG><FONT color="aliceblue" size="6"><FONT class="HeaderText"></B></FONT></FONT></STRONG></TD>
					<TD style="WIDTH: 172px; HEIGHT: 18px" align="right"><asp:label id="lblNSDLDate" runat="server" EnableViewState="False">Date :</asp:label></TD>
					<TD style="WIDTH: 166px; HEIGHT: 18px"><FONT color="aliceblue" size="6"><FONT class="HeaderText"><B>&nbsp;
									<asp:label id="lblNSDLBusinessDate" runat="server" EnableViewState="False"></asp:label></FONT></FONT></STRONG><STRONG><FONT color="aliceblue" size="6"><FONT class="HeaderText"></B></FONT></FONT></STRONG></TD>
					<TD style="WIDTH: 37px; HEIGHT: 18px">&nbsp;Category :</TD>
					<TD style="HEIGHT: 18px"><asp:label id="lblUserCategory" runat="server" EnableViewState="False"></asp:label></TD>
				</TR>
				</FONT>
				<TR>
					<TD style="HEIGHT: 2px" colSpan="8">
						<TABLE class="Menu" id="menu" cellSpacing="0" cellPadding="0" width="99%" align="left"
							border="0">
						</TABLE>
					</TD>
				</TR>
			</TABLE>
			<INPUT id="XmlMenu" style="Z-INDEX: 101; LEFT: 39px; POSITION: absolute; TOP: 103px" type="hidden"
				name="XmlMenu" runat="server" DESIGNTIMEDRAGDROP="95"> <INPUT id="currentMenu" type="hidden" value="Home " name="currentMenu">
			<INPUT id="currentSubMenu" type="hidden" name="currentSubMenu">&nbsp;
		</form>
	</body>
</HTML>
