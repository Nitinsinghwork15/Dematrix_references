<%@ Page language="c#" Codebehind="CMMasterHelpList.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.CMMasterHelpList" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>DP Master Help List</title>
		<meta name="GENERATOR" Content="Microsoft Visual Studio 7.0">
		<meta name="CODE_LANGUAGE" Content="C#">
		<meta name="vs_defaultClientScript" content="JavaScript">
		<meta name="vs_targetSchema" content="http://schemas.microsoft.com/intellisense/ie5">
		<LINK href="../CDSL/css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<script>
		function body_onload()
		{
			if(document.all("hdnFrmSubOnload").value == "true")
			{
				var oArgrequest = window.dialogArguments;
				if(oArgrequest!= null&& typeof(oArgrequest) != "undefined" && typeof(oArgrequest) != "unknown")
				{
					document.all("txtCMEXID").value=oArgrequest.ExchangeId;				
					document.forms[0].submit(); 
				}
			}
		}
		</script>
	</HEAD>
	<body onload="body_onload();">
		<form id="DPMasterHelpList" method="post" runat="server">
			<TABLE id="Table1" cellSpacing="1" cellPadding="1" width="100%" border="0" style="BORDER-RIGHT: #000000 1px solid; BORDER-TOP: #000000 1px solid; BORDER-LEFT: #000000 1px solid; BORDER-BOTTOM: #000000 1px solid">
				<TR>
					<TD width="25%">Clearing House&nbsp;ID</TD>
					<TD width="15%">
						<INPUT class="InputText" id="txtCMCHID" style="WIDTH: 103px; HEIGHT: 20px" type="text" maxLength="7" runat="server"></TD>
					<TD width="20%">
						Exchange ID</TD>
					<TD width="40%">
						<INPUT class="InputText" id="txtCMEXID" style="WIDTH: 78px; HEIGHT: 20px" type="text" maxLength="4" name="txtCMEXID" runat="server"></TD>
				</TR>
				<TR>
					<TD>CM ID</TD>
					<TD>
						<INPUT class="InputText" id="txtCMID" style="WIDTH: 103px; HEIGHT: 20px" type="text" maxLength="8" name="txtCMID" runat="server"></TD>
					<TD>CM Name</TD>
					<TD>
						<INPUT class="InputText" id="txtCMName" style="WIDTH: 177px; HEIGHT: 20px" type="text" maxLength="100" size="24" name="txtCMName" runat="server"></TD>
				</TR>
				<TR>
					<TD></TD>
					<TD></TD>
					<TD></TD>
					<TD>
						<asp:Button id="cmdSearch" runat="server" Text="Search" CssClass="inputButton" Width="90px" Height="20px"></asp:Button></TD>
				</TR>
			</TABLE>
			<P>
				<TABLE id="Table2" border="0">
					<TR>
						<TD width="100%">&nbsp;
							<asp:Button id="cmdFirst" runat="server" CssClass="InputButton" Text="<<" Visible="False" Width="20px" Height="20px"></asp:Button>&nbsp;
							<asp:Button id="cmdPrev" runat="server" Text="<" CssClass="InputButton" Visible="False" Width="20px" Height="20px"></asp:Button>&nbsp;
							<asp:label id="lblPageDetails" runat="server" Width="136px"></asp:label>&nbsp;
							<asp:Button id="cmdNext" runat="server" Text=">" CssClass="InputButton" Visible="False" Width="20px" Height="20px"></asp:Button>&nbsp;
							<asp:Button id="cmdLast" runat="server" CssClass="InputButton" Text=">>" Visible="False" Width="20px" Height="20px"></asp:Button>
							<asp:label id="lblTotRecs" runat="server" Width="136px"></asp:label>
							<INPUT id="currentpg" style="WIDTH: 32px; HEIGHT: 19px" type="hidden" size="1" name="currentpg" runat="server">
							<INPUT id="hdnLastPage" style="WIDTH: 30px; HEIGHT: 19px" type="hidden" size="1" name="hdnLastPage" runat="server"></TD>
					</TR>
					<TR>
						<TD width="100%">
							<asp:Xml id="XmlCMLookup" runat="server" TransformSource="css/CMMasterHelpList.xslt"></asp:Xml></TD>
					</TR>
					<TR>
						<TD>
							<asp:Label id="lblMsg" runat="server" Width="399px" EnableViewState="False" ForeColor="Red"></asp:Label></TD>
					</TR>
				</TABLE>
				<BR>
			</P>
			<input type="hidden" id="hdnFrmSubOnload" name="hdnFrmSubOnload" value="true" runat="server">
		</form>
	</body>
</HTML>
