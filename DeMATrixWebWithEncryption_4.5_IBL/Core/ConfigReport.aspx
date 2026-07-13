<%@ Page language="c#" Codebehind="ConfigReport.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.Core.ConfigReport" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
  <HEAD>
		<title>ConfigReport</title>
<LINK href="css/eDPBOSS.css" type=text/css rel=stylesheet ><LINK href="css/menu.css" type=text/css rel=stylesheet >
<meta content="Microsoft Visual Studio 7.0" name=GENERATOR>
<meta content=C# name=CODE_LANGUAGE>
<meta content=JavaScript name=vs_defaultClientScript>
<meta content=http://schemas.microsoft.com/intellisense/ie5 name=vs_targetSchema>
<SCRIPT language=Javascript src="scripts/menu.js"></SCRIPT>

<SCRIPT language=Javascript src="scripts/util.js"></SCRIPT>

<SCRIPT language=Javascript src="../core/scripts/maskcontrols.js"></SCRIPT>

<SCRIPT>	
	
	function body_onload()
	{	
	InitializeMenuArea();
	}
		</SCRIPT>
</HEAD>
<body onload=body_onload()>
<form id=ConfigReport method=post runat="server">
<DIV 
style="Z-INDEX: 1; LEFT: 50px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 0px">
<TABLE id=pnlFilter 
style="BORDER-RIGHT: #000000 1px solid; BORDER-TOP: #000000 1px solid; Z-INDEX: 101; LEFT: 8px; BORDER-LEFT: #000000 1px solid; WIDTH: 647px; BORDER-BOTTOM: #000000 1px solid; POSITION: absolute; TOP: 8px; HEIGHT: 58px" 
cellSpacing=0 cellPadding=0 width=647 border=0 name="pnlFilter">
  <TR>
    <TD></TD>
    <TD>Name</TD>
    <TD><INPUT class=inputText id=txtSearchRptName 
      style="WIDTH: 153px; HEIGHT: 20px" type=text maxLength=6 size=20 
      name=txtSearchRptName runat="server"></TD>
    <TD>Depository&nbsp;&nbsp;&nbsp; </TD>
    <TD><asp:dropdownlist id=lstDepository runat="server" Width="154px">
								<asp:ListItem Value="-1">--ALL--</asp:ListItem>
								<asp:ListItem Value="NSDL">NSDL</asp:ListItem>
								<asp:ListItem Value="CDSL">CDSL</asp:ListItem>
							</asp:dropdownlist></TD></TR>
  <TR>
    <TD></TD>
    <TD></TD>
    <TD><INPUT id=hdnLastPage 
      style="WIDTH: 39px; HEIGHT: 19px" type=hidden size=1 name=hdnLastPage 
      runat="server">&nbsp; <INPUT id=hdnCurrPge 
      style="WIDTH: 37px; HEIGHT: 19px" type=hidden size=1 name=hdnCurrPge 
      runat="server"></TD>
    <TD></TD>
    <TD><INPUT class=InputButton id=cmdSearch style="WIDTH: 90px; HEIGHT: 20px" type=button value=Search name=cmdSearch runat="server"></TD></TR></TABLE>
<TABLE id=Table1 
style="BORDER-RIGHT: #000000 1px solid; BORDER-TOP: #000000 1px solid; Z-INDEX: 102; LEFT: 11px; BORDER-LEFT: #000000 1px solid; WIDTH: 641px; BORDER-BOTTOM: #000000 1px solid; POSITION: absolute; TOP: 78px; HEIGHT: 283px" 
cellSpacing=0 cellPadding=0 width=641 border=0>
  <TR>
    <TD style="WIDTH: 50%" vAlign=top align=left colSpan=3><asp:button id=cmdFirst accessKey=[ runat="server" Width="20px" Height="20px" Text="<<" CssClass="inputButton"></asp:button><asp:button id=cmdprev accessKey=, runat="server" Width="20px" Height="20px" Text="<" CssClass="inputButton"></asp:button><asp:label id=lblPage runat="server" Width="76px"></asp:label><asp:button id=cmdnext accessKey=. runat="server" Width="20px" Height="20px" Text=">" CssClass="inputButton"></asp:button><asp:button id=cmdLast accessKey=] runat="server" Width="20px" Height="20px" Text=">>" CssClass="inputButton"></asp:button><asp:label id=lblTotalRecords runat="server" Width="158px"></asp:label><BR 
      ><asp:xml id=XMLReportList runat="server" TransformSource="css/XMLReportList.xslt"></asp:xml></TD>
    <TD vAlign=top align=left width="50%">
      <TABLE id=Table2 cellSpacing=1 cellPadding=1 width=300 border=1 
      >
        <TR>
          <TD>Report Name</TD>
          <TD><INPUT class=inputText id=txtRptName 
            style="WIDTH: 117px; HEIGHT: 20px" type=text maxLength=6 size=14 
            name=txtRptName runat="server"></TD></TR>
        <TR>
          <TD>Lines per Page</TD>
          <TD><asp:textbox id=txtLinesPerPage runat="server" Width="119px" Height="20px" CssClass="inputtext"></asp:textbox></TD></TR>
        <TR>
          <TD>Columns per line </TD>
          <TD><asp:textbox id=txtColPerLine runat="server" Width="119px" Height="20px" CssClass="inputtext"></asp:textbox></TD></TR>
        <TR>
          <TD>Top Margin</TD>
          <TD><asp:textbox id=txtTopMargin runat="server" Width="119px" Height="20px" CssClass="inputtext"></asp:textbox></TD></TR>
        <TR>
          <TD>Left&nbsp;Margin</TD>
          <TD><asp:textbox id=txtLeftMargin runat="server" Width="119px" Height="20px" CssClass="inputtext"></asp:textbox></TD></TR>
        <TR>
          <TD colSpan=3><asp:checkbox id=chkPrePrinted runat="server" Width="193px" Text="Pre Printed Stationary     " TextAlign="Left" BorderStyle="None"></asp:checkbox><INPUT 
            id=hdnSelectedItem style="WIDTH: 30px; HEIGHT: 19px" type=text 
            size=1 name=hdnSelectedItem runat="server" 
            ></TD></TR>
        <TR>
          <TD align=right colSpan=3><INPUT class=inputButton style="WIDTH: 90px; HEIGHT: 20px" type=button value=Modify>&nbsp;<asp:button id=cmdUpdate runat="server" Width="90px" Height="20px" Text="Update" CssClass="inputButton"></asp:button>&nbsp;</TD></TR></TABLE></TD></TR></TABLE></DIV></form>
	</body>
</HTML>
