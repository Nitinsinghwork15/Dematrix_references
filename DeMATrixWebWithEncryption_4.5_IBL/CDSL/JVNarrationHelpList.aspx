<%@ Page language="c#" Codebehind="JVNarrationHelpList.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.Cdsl.JVNarrationHelpList" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
  <HEAD>
		<title>ISIN Help List</title>
<meta content="Microsoft Visual Studio 7.0" name=GENERATOR>
<meta content=C# name=CODE_LANGUAGE>
<meta content=JavaScript name=vs_defaultClientScript>
<meta content=http://schemas.microsoft.com/intellisense/ie5 name=vs_targetSchema><LINK href="../CDSL/css/eDPBOSS.css" type=text/css rel=stylesheet ><LINK href="css/menu.css" type=text/css rel=stylesheet ><LINK href="css/tabsheet.css" type=text/css rel=stylesheet >
<SCRIPT language=Javascript src="../core/scripts/menu.js"></SCRIPT>

<SCRIPT language=Javascript src="../core/scripts/util.js"></SCRIPT>

<SCRIPT language=Javascript src="../core/scripts/maskcontrols.js"></SCRIPT>

<script>
	
	function body_onload()
	{
	
	}
	
		</script>
</HEAD>
<body onload=body_onload();>
<form id=FormatIdHelpList method=post runat="server">
<TABLE id=Table1 cellSpacing=0 cellPadding=0 width="100%" border=1>
  <TR>
    <TD><asp:xml id=XmlNarrationDescLookup runat="server" TransformSource="css/JvNarrationHelpList.xslt"></asp:xml>
    </TD>
    </TR></TABLE>
    <asp:label id=lblMsg runat="server" Width="399px" ForeColor="Red" EnableViewState="False"></asp:label>
  
    </FORM>
    
	</body>
</HTML>
