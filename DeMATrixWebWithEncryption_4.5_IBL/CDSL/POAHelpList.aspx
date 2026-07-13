<%@ Page language="c#" Codebehind="POAHelpList.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.POAHelpList" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
  <HEAD>
		<title>BranchHelpList</title>
<meta content="Microsoft Visual Studio 7.0" name=GENERATOR>
<meta content=C# name=CODE_LANGUAGE>
<meta content=JavaScript name=vs_defaultClientScript>
<meta content=http://schemas.microsoft.com/intellisense/ie5 name=vs_targetSchema>
<SCRIPT language=Javascript src="../core/scripts/util.js"></SCRIPT>
<LINK href="css/eDPBOSS.css" type=text/css rel=stylesheet >
  </HEAD>
<body>
<form id=BranchHelpList method=post runat="server"><asp:label id=lblTitle runat="server" Font-Size="X-Small" CssClass="pagetitle" Width="198px" DESIGNTIMEDRAGDROP="100">POA</asp:label>
<TABLE id=Table1 
style="BORDER-RIGHT: black 1px solid; BORDER-TOP: black 1px solid; BORDER-LEFT: black 1px solid; WIDTH: 432px; BORDER-BOTTOM: black 1px solid" 
cellSpacing=1 cellPadding=1 border=0>
  <TR>
    <TD style="WIDTH: 231px">POA code <INPUT 
      class="inputText" id="txtSchemeCode" style="HEIGHT: 20px" type="text"
      maxLength="16" name="txtSchemeCode" runat="server"></TD>
    <TD>Title <INPUT class=inputText id=txtScheme 
      style="HEIGHT: 20px" type=text maxLength=35 name=txtScheme 
       runat="server"> </TD></TR>
  <TR>
    <TD style="WIDTH: 231px"><INPUT id=hdnLastPage 
      style="WIDTH: 48px; HEIGHT: 19px" type=hidden size=2 name=currentpg 
       runat="server"> <INPUT id=currentpg 
      style="WIDTH: 40px; HEIGHT: 19px" type=hidden size=1 value=1 
      name=currentpg runat="server"><INPUT id=hdnMode 
      style="WIDTH: 40px; HEIGHT: 19px" type=hidden size=1 name=hdnMode 
      runat="server"></TD>
    <TD align=right><INPUT class=inputbutton id=cmdSearch style="WIDTH: 90px; HEIGHT: 20px" accessKey=E type=button value=Search name=cmdSearch runat="server">&nbsp; 
    </TD></TR></TABLE>
<TABLE id=Table2 cellSpacing=0 cellPadding=0 border=0>
  <TR>
    <TD>&nbsp; <asp:button id=cmdFirst accessKey=[ runat="server" CssClass="InputButton" Width="20px" Height="20px" Visible="False" Text="<<"></asp:button><asp:button id=cmdPrev accessKey=, runat="server" CssClass="InputButton" Width="20px" Height="20px" Visible="False" Text="<"></asp:button><asp:label id=lblTotRecs runat="server" Width="120px"></asp:label><asp:button id=cmdNext accessKey=. runat="server" CssClass="InputButton" Width="20px" Height="20px" Visible="False" Text=">"></asp:button><asp:button id=cmdLast accessKey=] runat="server" CssClass="InputButton" Width="20px" Height="20px" Visible="False" Text=">>"></asp:button>&nbsp; 
<asp:label id=lblPageDetails runat="server" Width="96px"></asp:label></TD></TR>
  <TR>
    <TD><asp:label id=lblMsg runat="server" Width="408px"></asp:label></TD></TR>
  <TR>
    <TD><asp:xml id=XmlBillSchemes runat="server" TransformSource="css/POAHelpList.xslt"></asp:xml></TD></TR></TABLE></form>
	</body>
</HTML>
