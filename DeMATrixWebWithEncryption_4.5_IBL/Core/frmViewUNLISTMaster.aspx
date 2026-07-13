<%@ Page language="c#" Codebehind="frmViewUNLISTMaster.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.frmViewUNLISTMaster" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
  <HEAD>
		<title>frmViewUNLISTMaster</title>
<meta content="Microsoft Visual Studio 7.0" name=GENERATOR>
<meta content=C# name=CODE_LANGUAGE>
<meta content=JavaScript name=vs_defaultClientScript>
<meta content=http://schemas.microsoft.com/intellisense/ie5 name=vs_targetSchema><LINK href="css/eDPBOSS.css" type=text/css rel=stylesheet ><LINK href="css/menu.css" type=text/css rel=stylesheet >
<SCRIPT language=Javascript src="scripts/menu.js"></SCRIPT>

<SCRIPT language=Javascript src="scripts/util.js"></SCRIPT>

<SCRIPT language=Javascript src="scripts/maskcontrols.js"></SCRIPT>

<script>
		
	function cmdClear_onclick()
	{	
		document.all("txtName").value = "";
		document.all("txtNationality").value = "";	
		document.all("lstImportType").selectedIndex=0;
	}

	function addhandlers(f)
	{
      for(var i = 0; i < f.length; i++){
       var e = f[i];             
		//txtSearchCompanyCode		
		//txtSearchCompanyName                     
		
        // Dates        
        if (e.name == "txtName" || e.name == "txtNationality" )
			{        
				e.onkeypress = new Function ("eventHandler('STRING')") ;	
			}    			
		}  
		 return true ;
	}
	function bodyOnload()
	{
		InitializeMenuArea();
		addhandlers(document.all)
	}
	
	function GetUnlistOtherDetails(sDataID)
	{
		var retVal;
		retVal = window.showModalDialog("frmUNLISTOtherDetails.aspx?DATAID="+sDataID,null,"dialogHeight:300px;dialogWidth:600px"); 
	}
		
		
		</script>
</HEAD>
<body onload=bodyOnload()>
<DIV 
style="Z-INDEX: 1; LEFT: 40px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 5px; HEIGHT: 217px">
<form id=frmViewUNLISTMaster method=post runat="server">
<TABLE id=MainPanel cellSpacing=1 cellPadding=1 width="100%" border=0>
  <TR>
    <TD vAlign=top><asp:label id=lblTitle runat="server" CssClass="pageTitle" Width="328px">UN-LIST Master</asp:label></TD></TR>
  <TR>
    <TD><asp:label id=lblMessage runat="server" CssClass="clsMsg" Width="464px" ForeColor="Red"></asp:label></TD></TR>
  <TR id=RowHelpList runat="server">
    <TD vAlign=top width="30%">
      <TABLE id=Table1 
      style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; BORDER-BOTTOM: 1px solid" 
      cellSpacing=0 cellPadding=0 width="100%" border=0>
        <TR>
          <TD style="HEIGHT: 21px"></TD>
          <TD style="WIDTH: 102px; HEIGHT: 21px">Name 
          Like</TD>
          <TD style="WIDTH: 300px; HEIGHT: 21px"><INPUT 
            class=InputText id=txtName style="WIDTH: 290px; HEIGHT: 20px" 
            tabIndex=1 type=text maxLength=225 size=42 name=txtName 
             runat="server" WIDTH="134px" Height="20px"></TD>
          <TD style="HEIGHT: 21px">List 
            Type&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<SELECT 
            id=lstImportType style="WIDTH: 112px" tabIndex=2 name=lstImportType 
             runat="server"> <OPTION value=ALL selected 
              >ALL</OPTION> <OPTION value=I 
              >Individual</OPTION> <OPTION value=E 
              >Entity</OPTION></SELECT></TD></TR>
        <TR>
          <TD style="HEIGHT: 21px"></TD>
          <TD style="WIDTH: 102px; HEIGHT: 21px" 
            >Nationality Like</TD>
          <TD style="WIDTH: 300px; HEIGHT: 21px"><INPUT 
            class=InputText id=txtNationality style="WIDTH: 290px; HEIGHT: 20px" 
            tabIndex=3 type=text maxLength=100 size=42 name=txtNationality 
             runat="server" WIDTH="134px" Height="20px"></TD>
          <TD style="HEIGHT: 21px" align=left></TD></TR>
        <TR>
          <TD></TD>
          <TD style="WIDTH: 102px"></TD>
          <TD style="WIDTH: 300px"></TD>
          <TD align=right><INPUT class=InputButton id=cmdSearch style="WIDTH: 80px; HEIGHT: 20px" accessKey=e tabIndex=4 type=submit value=Search name=cmdSearch runat="server">&nbsp;<INPUT class=inputButton id=cmdClear style="WIDTH: 85px; HEIGHT: 20px" accessKey=c onclick=cmdClear_onclick() tabIndex=5 type=button value=Clear name=cmdClear CssClass="inputButton" Width="90px" Height="20px" Text="Clear"></TD></TR></TABLE>
      <TABLE id=Table2 
      style="BORDER-RIGHT: lightsteelblue 1px solid; BORDER-TOP: lightsteelblue 1px solid; BORDER-LEFT: lightsteelblue 1px solid; BORDER-BOTTOM: lightsteelblue 1px solid" 
      cellSpacing=0 cellPadding=0 width="100%" border=0>
        <TR>
          <TD style="HEIGHT: 17px"><asp:button id=cmdFirst tabIndex=6 runat="server" CssClass="InputButton" Width="20px" Height="20px" Text="<<"></asp:button>&nbsp;<asp:button id=cmdPrev accessKey=, tabIndex=7 runat="server" CssClass="InputButton" Width="20px" Height="20px" Text="<"></asp:button>&nbsp;Page 
<asp:label id=currentpg runat="server" Width="16px">1</asp:label>&nbsp;of&nbsp; 
<asp:label id=TotalPg runat="server" Width="19px">1</asp:label><asp:button id=cmdNext accessKey=. tabIndex=8 runat="server" CssClass="InputButton" Width="20px" Height="20px" Text=">"></asp:button>&nbsp;<asp:button id=cmdLast accessKey=] tabIndex=9 runat="server" CssClass="InputButton" Width="20px" Height="20px" Text=">>"></asp:button></TD></TR>
        <TR>
          <TD><asp:xml id=XmlUNLIST runat="server" TransformSource="css/ViewUNLISTDetails.xslt"></asp:xml></TD></TR></TABLE></TD></TR></TABLE></FORM></DIV>
	</body>
</HTML>
