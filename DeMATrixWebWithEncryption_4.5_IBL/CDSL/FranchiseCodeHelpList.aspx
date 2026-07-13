<%@ Page language="c#" Codebehind="FranchiseCodeHelpList.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.FranchiseCodeHelpList" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>DP Master Help List</title>
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="../CDSL/css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<script>
			
			function cmdClear_onClick()
			{
				document.all("txtSearchCode").value="";
				document.all("txtSearchName").value="";
			}
			
			function addhandlers(f)
			{
				for(var i = 0; i < f.length; i++)
				{
					var e = f[i];      
					if (e.name == "txtSearchCode") 
					{   
						e.onkeypress = new Function ("eventHandler('NUMBER')");		
					}        
					else 
					{
						e.onkeypress = new Function ("eventHandler('STRING')");	
					}       
					
				}
				return true;
			}
			
			function BodyOnLoad()
			{
				addhandlers(document.all);
			}
		
		</script>
	</HEAD>
	<body onload="BodyOnLoad();">
		<form id="FranchiseCodeHelpList" method="post" runat="server">
			<TABLE id="Table1" cellSpacing="0" cellPadding="0" width="400" border="1">
				<TR>
					<TD style="WIDTH: 100px">&nbsp;Franchise&nbsp;Code
					</TD>
					<TD><INPUT class="InputText" id="txtSearchCode" style="WIDTH: 152px; HEIGHT: 20px" tabIndex="0"
							type="text" maxLength="15" size="20" name="txtSearchCode" runat="server"></TD>
				</TR>
				<TR>
					<TD style="WIDTH: 100px; HEIGHT: 15px">&nbsp;Franchise&nbsp;Name</TD>
					<TD style="HEIGHT: 15px"><INPUT class="InputText" id="txtSearchName" style="WIDTH: 282px; HEIGHT: 20px" tabIndex="1"
							type="text" maxLength="125" size="41" name="txtSearchName" runat="server"></TD>
				</TR>
				<TR>
					<TD style="WIDTH: 100px">&nbsp;&nbsp;&nbsp;</TD>
					<TD align="right"><asp:button id="cmdSearch" accessKey="E" tabIndex="2" runat="server" CssClass="inputButton"
							Width="80px" Height="20px" Text="Search"></asp:button>&nbsp;<INPUT class="InputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="C"
							onclick="cmdClear_onClick()" tabIndex="3" type="button" value="Clear" name="cmdClear"></TD>
				</TR>
			</TABLE>
			<P>
				<TABLE id="Table2" border="0">
					<TR id="pnlSearch" style="DISPLAY: none" runat="server">
						<TD width="100%"><INPUT class="InputButton" id="cmdFirst" title="Move to First Page" style="DISPLAY: none; WIDTH: 20px; HEIGHT: 20px"
								disabled tabIndex="4" type="button" value="<<" name="cmdFirst" runat="server">
							<asp:button id="cmdPrev" tabIndex="5" runat="server" CssClass="InputButton" Width="20px" Height="20px"
								Text="<" Visible="False"></asp:button>&nbsp;Page&nbsp;
							<asp:label id="currentpg" runat="server" Width="16px">1</asp:label>&nbsp;&nbsp; 
							of&nbsp;
							<asp:label id="TotalPg" runat="server" Width="19px">1</asp:label><asp:button id="cmdNext" tabIndex="6" runat="server" CssClass="InputButton" Width="20px" Height="20px"
								Text=">" Visible="False"></asp:button><INPUT class="InputButton" id="cmdLast" title="Move to Last Page" style="DISPLAY: none; WIDTH: 20px; HEIGHT: 20px"
								disabled tabIndex="7" type="button" value=">>" name="cmdLast" runat="server">
							<INPUT id="currentpg1" style="WIDTH: 26px; HEIGHT: 19px" type="hidden" size="1" name="currentpg"
								runat="server">
							<asp:label id="lblPageDetails" runat="server" Width="149px"></asp:label></TD>
					</TR>
					<TR>
						<TD width="100%"><asp:xml id="XmlFranchiseLookup" runat="server" TransformSource="css/FranchiseMasterHelpList.xslt"></asp:xml></TD>
					</TR>
					<TR>
						<TD><asp:label id="lblMsg" runat="server" Width="399px" ForeColor="Red" EnableViewState="False"></asp:label></TD>
					</TR>
				</TABLE>
				<BR>
			</P>
		</form>
	</body>
</HTML>
