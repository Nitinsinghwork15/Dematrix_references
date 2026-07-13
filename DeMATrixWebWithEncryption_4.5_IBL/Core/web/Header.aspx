<%@ Page language="c#" Codebehind="Header.aspx.cs" AutoEventWireup="false" Inherits="eBOS.Header" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
  <HEAD>
		<title>Header</title>
		<LINK rel="stylesheet" type="text/css" href="css/eDPBOSS.css">
		<SCRIPT language="Javascript" src="scripts/tree.js"></SCRIPT>
		<SCRIPT language="javascript" id="clientEventHandlersJS">
		

<!--
var oXmlDoc
function window_onload() {
var tableRow;
var tableCell;
var strCellText;

oXmlDoc = new ActiveXObject('Microsoft.XMLDOM');
oXmlDoc.loadXML(document.forms.item("Header").XmlMenu.value);
tableRow = menu.insertRow();
	for (var i=0 ; i< oXmlDoc.getElementsByTagName('tree/entity').length ; i++)
	{
	strCellText = oXmlDoc.getElementsByTagName('tree/entity').item(i).childNodes(0).text ;
	menu.insertRow ;
	tableCell = tableRow.insertCell();
	tableCell = tableRow.insertCell();
	tableCell.innerHTML = "<STRONG><FONT STYLE:cursor=hand face='MS Sans Serif' size=1 >" + strCellText + "   </FONT></STRONG>" ;
	//tableCell.Bgcolor = "#eeeeee"
	tableCell.id   = strCellText	;
	tableCell.attachEvent("onclick", MenuSelect );

	}
	return 0;
}
function  MenuSelect( )
{
initialize(event.srcElement.innerText)
}
//-->
		</SCRIPT>
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
  </HEAD>
	<body class="BodyColoured" leftMargin="0" topMargin="0" onload="window_onload()" MS_POSITIONING="GridLayout">
		<form id="Header" name="Header" method="post" runat="server">
			<TABLE class="BodyColoured" id="Header" style="WIDTH: 718px; HEIGHT: 5px" cellSpacing="0" cellPadding="0" width="718" border="0">
				<TR>
					<TD style="WIDTH: 225px"><IMG src="images/logo2.gif" style="WIDTH: 136px; HEIGHT: 56px" height=56 width=136></TD>
    <TD>&nbsp;&nbsp;&nbsp;&nbsp; <FONT class=HeaderText>User&nbsp;: 
<asp:label id=lblUser runat="server"></asp:label></FONT></TD>
					<TD><FONT class=HeaderText>Branch : 
<asp:label id=lblBranch runat="server"></asp:label></FONT></TD>
					<TD><STRONG><FONT color="aliceblue" size="6"><FONT 
      class=HeaderText>Date&nbsp;:<EM> </EM>
<asp:Label id=lblDate runat="server"></asp:Label></FONT></FONT></STRONG></TD>
				</TR>
			</TABLE>
			<INPUT id="XmlMenu" style="Z-INDEX: 101; LEFT: 39px; POSITION: absolute; TOP: 103px" type="hidden" name="XmlMenu" runat="server">
			<TABLE class="Menu" id="menu" border="0" cellPadding="3" cellSpacing="0">
			</TABLE>
		</form>
	</body>
</HTML>
