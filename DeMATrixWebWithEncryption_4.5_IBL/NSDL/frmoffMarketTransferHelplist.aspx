<%@ Page Language="c#" AutoEventWireup="false" CodeBehind="frmoffMarketTransferHelplist.aspx.cs" Inherits="eDPBOS.NSDL.frmoffMarketTransferHelplist" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<html xmlns="http://www.w3.org/1999/xhtml">
<head >
   <title>OFF MARKET TRANSFER BETWEEN SPECIFIED FAMILY MEMBERS</title>
		<meta name="GENERATOR" Content="Microsoft Visual Studio 7.0">
		<meta name="CODE_LANGUAGE" Content="C#">
		<meta name="vs_defaultClientScript" content="JavaScript">
		<meta name="vs_targetSchema" content="http://schemas.microsoft.com/intellisense/ie5">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
</head>
<body>
    <form id="frmoffMarketTransferhelplist" ms_positioning="GridLayout" runat="server" method="post">
        <table align="center" border="1" width="480">
            <tr>
                <td align="center">
                    <asp:Label ID="Label1" runat="server" Width="344px" Font-Bold="True" Font-Size="X-Small" CssClass="pageTitle">OFF MARKET TRANSFER BETWEEN SPECIFIED FAMILY MEMBERS</asp:Label></td>
            </tr>
            <tr>
                <td>
                    <asp:Xml ID="XmloffMarketTransferhelplist" runat="server" DocumentSource="" TransformSource="css/offMarketTrasferHelplist.xslt"></asp:Xml></td>
            </tr>
        </table>

    </form>
</body>
</html>
