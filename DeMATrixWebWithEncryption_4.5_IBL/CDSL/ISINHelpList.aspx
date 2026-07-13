<%@ Page language="c#" Codebehind="ISINHelpList.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.Cdsl.ISINHelpList" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>ISIN Help List</title>
		<meta name="GENERATOR" Content="Microsoft Visual Studio 7.0">
		<meta name="CODE_LANGUAGE" Content="C#">
		<meta name="vs_defaultClientScript" content="JavaScript">
		<meta name="vs_targetSchema" content="http://schemas.microsoft.com/intellisense/ie5">
		<LINK href="../CDSL/css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<script>
	function addhandlers(f)
	{
		for(var i = 0; i < f.length; i++)
		{
			var e = f[i];      
			if (e.name == "txtSearchISINCode")
			{   
				e.onkeypress = new Function ("eventHandler('NUMBER')");		
			}        
			
		}
		return true;
	}
	function body_onload()
	{
		addhandlers(document.all);
		var oArgrequest = window.dialogArguments;		
		if (oArgrequest != null && typeof(oArgrequest) != "undefined" && typeof(oArgrequest) != "unknown")	
		{
			if(oArgrequest.AcctType == "ACTIVE")
			{
				document.all("optActiveISIN").checked=true;
				document.all("optAllISIN").disabled="disabled";
			}
		}
	
	}
	
		</script>
	</HEAD>
	<body onload="body_onload();">
		<form id="FormatIdHelpList" method="post" runat="server">
			<TABLE id="Table1" cellSpacing="0" cellPadding="0" width="100%" border="1">
				<TR>
					<TD>
						ISIN.</TD>
					<TD>
						<asp:TextBox id="txtSearchIsinNo" runat="server" Width="138px" CssClass="InputText" Height="20px"
							MaxLength="12"></asp:TextBox></TD>
					<TD>ISIN Short Name</TD>
					<TD>
						<asp:TextBox id="txtSearchIsinShortName" runat="server" Width="152px" CssClass="InputText" Height="20px"></asp:TextBox></TD>
				</TR>
				<TR>
					<TD>
						ISIN Code&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</TD>
					<TD>
						<asp:TextBox id="txtSearchISINCode" runat="server" Width="141px" CssClass="InputText" MaxLength="9"
							Height="20px"></asp:TextBox></TD>
					<TD>Old Company Name</TD>
					<TD>
						<asp:TextBox id="txtOldCompanyName" runat="server" Height="20px" CssClass="InputText" Width="152px"
							MaxLength="100"></asp:TextBox></TD>
				</TR>
				<TR>
					<TD></TD>
					<TD>
						<INPUT id="optAllIsin" type="radio" runat="server" CHECKED>
						<DIV style="DISPLAY: inline; WIDTH: 19px; HEIGHT: 15px" ms_positioning="FlowLayout">
							<P>All</P>
						</DIV>
						&nbsp; <INPUT id="optActiveIsin" type="radio" runat="server">
						<DIV style="DISPLAY: inline; WIDTH: 37px; HEIGHT: 15px" ms_positioning="FlowLayout">Active</DIV>
					</TD>
					<TD colspan="2"><input type="checkbox" name="ChkIsPendingForDemat" id="ChkIsPendingForDemat" runat="server">
						Most Pending ISIN for Demat</TD>
					<TD></TD>
				</TR>
				<TR>
					<TD colSpan="4">
						&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
						<asp:Button id="CmdSeachISIN" runat="server" Width="72px" Text="Search" CssClass="InputButton"
							Height="21px" Font-Size="X-Small" accessKey="E"></asp:Button></TD>
				</TR>
			</TABLE>
			<TABLE id="Table2" cellSpacing="0" cellPadding="0" width="100%" border="0">
				<TR>
					<TD>&nbsp;
						<asp:Button id="cmdFirst" accessKey="[" runat="server" Height="20px" CssClass="InputButton"
							Width="20px" Text="<<" Visible="False"></asp:Button>
						<asp:Button id="cmdPrev" runat="server" Text="<" CssClass="InputButton" Visible="False" accessKey=","
							Height="20px" Width="20px"></asp:Button>&nbsp;
						<asp:Label id="lblPageDetails" runat="server" Width="121px"></asp:Label>&nbsp;&nbsp;
						<asp:Button id="cmdNext" runat="server" Text=">" CssClass="InputButton" Visible="False" accessKey="."
							Height="20px" Width="20px"></asp:Button>
						<asp:Button id="cmdLast" accessKey="]" runat="server" Height="20px" CssClass="InputButton" Width="20px"
							Text=">>" Visible="False"></asp:Button>
						<asp:Label id="lblTotRecs" runat="server" Width="168px"></asp:Label>&nbsp; <INPUT id="currentpg" style="WIDTH: 23px; HEIGHT: 14px" type="hidden" size="1" runat="server"
							NAME="currentpg">&nbsp; <INPUT id="hdnLastPage" style="WIDTH: 23px; HEIGHT: 14px" type="hidden" size="1" name="hdnLastPage"
							runat="server"></TD>
				</TR>
				<TR>
					<TD>
						<asp:Xml id="XmlISINLookup" runat="server" TransformSource="css/ISINHelpList.xslt"></asp:Xml></TD>
				</TR>
			</TABLE>
			<asp:Label id="lblMsg" runat="server" Width="399px" EnableViewState="False" ForeColor="Red"></asp:Label>
		</form>
	</body>
</HTML>
