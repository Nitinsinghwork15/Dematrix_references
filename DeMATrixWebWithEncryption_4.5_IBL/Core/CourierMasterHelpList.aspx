<%@ Page language="c#" Codebehind="CourierMasterHelpList.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CourierMasterHelpList" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>CourierMasterHelpList</title>
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="../Core/css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<script>
		function addhandlers(f)
		{
			for(var i = 0; i < f.length; i++)
			{
				var e = f[i];      
		         
				if (e.name == "txtCourierCode")
					{        
						e.onkeypress = new Function ("eventHandler('NUMBER')") ;	
					}    
			}  
		 return true ;
	}
		</script>
	</HEAD>
	<body language="javascript" onload="addhandlers(document.all);">
		<form id="CourierMasterHelpList" method="post" runat="server">
			<TABLE id="Table1" cellSpacing="0" cellPadding="0" width="480" border="1" bordercolor="#ffffff"
				style="WIDTH: 480px">
				<TR>
					<TD vAlign="top" style="WIDTH: 472px" colspan="4"><asp:label id="lblTitle" runat="server" CssClass="pageTitle" Width="328px">Courier Details</asp:label></TD>
				</TR>
				<TR>
					<TD style="WIDTH: 472px; HEIGHT: 2px" colspan="4">
						<asp:label id="lblMessage" runat="server" ForeColor="Red" WIDTH="326px"></asp:label></TD>
				</TR>
				<TR>
					<TD style="WIDTH: 106px; HEIGHT: 7px">Courier Code</TD>
					<TD style="WIDTH: 137px; HEIGHT: 7px"><input type="text" name="txtCourierCode" id="txtCourierCode" runat="server" style="WIDTH: 103px; HEIGHT: 20px"
							maxLength="4" size="11"></TD>
					<td style="WIDTH: 110px; HEIGHT: 7px">Courier Name</td>
					<td style="WIDTH: 133px; HEIGHT: 7px"><input type="text" id="txtCourierName" name="txtCourierName" runat="server" style="WIDTH: 132px; HEIGHT: 20px"
							maxLength="31" size="16"></td>
				</TR>
				<tr>
					<td colspan="4" align="right" style="WIDTH: 472px; HEIGHT: 21px">
						<asp:button id="cmdSearch" runat="server" Width="72px" CssClass="InputButton" Text="Search"
							Height="20px"></asp:button>
					</td>
				</tr>
				<TR>
					<TD colspan="4" style="WIDTH: 472px">
						<asp:xml id="XmlCourierMaster" runat="server" TransformSource="css/CouerierMasterHelpList.xslt"></asp:xml></TD>
				</TR>
			</TABLE>
		</form>
	</body>
</HTML>
