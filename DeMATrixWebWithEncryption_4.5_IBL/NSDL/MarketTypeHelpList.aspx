<%@ Page language="c#" Codebehind="MarketTypeHelpList.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.MarketTypeHelpList" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>FormatIdHelpList</title>
		<meta name="GENERATOR" Content="Microsoft Visual Studio 7.0">
		<meta name="CODE_LANGUAGE" Content="C#">
		<meta name="vs_defaultClientScript" content="JavaScript">
		<meta name="vs_targetSchema" content="http://schemas.microsoft.com/intellisense/ie5">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
	
	</HEAD>
	<body>
		<form id="FormatIdHelpList" method="post" runat="server">
			<TABLE id="Table1" style="WIDTH: 370px; HEIGHT: 45px" cellSpacing="1" cellPadding="1" width="370" border="0">
				<TR>
					<TD colSpan="4">
						<asp:Xml id="xmlMarketType" runat="server" TransformSource="css/MarketTypeHelpList.xslt"></asp:Xml></TD>
				</TR>
			</TABLE>
			&nbsp;
		</form>
	</body>
</HTML>
