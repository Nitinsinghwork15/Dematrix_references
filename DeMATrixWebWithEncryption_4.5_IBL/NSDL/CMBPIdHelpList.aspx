<%@ Page language="c#" Codebehind="CMBPIdHelpList.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.CMBPHelpList" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>FormatIdHelpList</title>
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../Core/Scripts/maskcontrols.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<script>
	function addhandlers(f)
		{
		
			for(var i = 0; i < f.length; i++)
			{
				var e = f[i];      				
				if (e.name == "txtSearchBPId" ||e.name == "txtDPId" ) 
				{
					e.onkeypress = new Function ("eventHandler('ISIN_FILTER')");	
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
				//alert(1);
				var DpId = oArgrequest.DPId;
				//alert("DpId:"+DpId);
				document.all("txtDPId").value = DpId;
				document.all("txtDPId").readOnly = true; 
			}	
			else
			{
				//alert(2);
				document.all("txtDPId").readOnly = false;
			}
	}
	
		
		</script>
	</HEAD>
	<body onload="body_onload();">
		<form id="FormatIdHelpList" method="post" runat="server">
			<asp:Label id="Label1" runat="server" Width="344px" CssClass="pagetitle">CM BP Id Helplist</asp:Label><BR>
			<TABLE id="Table3" style="BORDER-RIGHT: #000000 1px solid; BORDER-TOP: #000000 1px solid; BORDER-LEFT: #000000 1px solid; WIDTH: 392px; BORDER-BOTTOM: #000000 1px solid; HEIGHT: 80px"
				cellSpacing="1" cellPadding="1" width="392" border="1">
				<TR>
					<TD>BP ID
					</TD>
					<TD colSpan="2">
						<asp:textbox id="txtSearchBPId" runat="server" CssClass="InputText" Width="138px" Height="20px"
							Columns="8" MaxLength="8"></asp:textbox></TD>
					<TD>CM Name</TD>
					<TD>
						<asp:textbox id="txtSearchCMName" runat="server" CssClass="InputText" Width="138px" Height="20px"
							MaxLength="45"></asp:textbox></TD>
				</TR>
				<TR>
					<TD>DP ID</TD>
					<TD colSpan="2">
						<INPUT class="inputtext" id="txtDPId" style="WIDTH: 138px; HEIGHT: 20px" type="text" name="txtDPId"
							runat="server" maxLength="8"></TD>
					<TD></TD>
					<TD></TD>
				</TR>
				<TR>
					<TD>
					</TD>
					<TD colSpan="2"></TD>
					<TD></TD>
					<TD>
						<asp:button id="cmdSearchBoClient" runat="server" CssClass="InputButton" Width="101px" Height="22px"
							Font-Size="X-Small" Text="Search"></asp:button></TD>
				</TR>
			</TABLE>
			<BR>
			<TABLE id="Table2" style="WIDTH: 432px; HEIGHT: 93px" cellSpacing="1" cellPadding="1" width="432"
				border="0">
				<TR>
					<TD>&nbsp;
						<asp:button id="cmdFirst" runat="server" CssClass="InputButton" Width="20px" Height="20px" Text="<<"
							Visible="False"></asp:button>&nbsp;<asp:button id="cmdPrev" runat="server" CssClass="InputButton" Text="<" Visible="False" Width="20px"
							Height="20px"></asp:button>&nbsp;
						<asp:Label id="lblPageDetails" runat="server" Width="144px"></asp:Label>&nbsp;<asp:button id="cmdNext" runat="server" CssClass="InputButton" Text=">" Visible="False" Width="20px"
							Height="20px"></asp:button>&nbsp;
						<asp:button id="cmdLast" runat="server" CssClass="InputButton" Width="20px" Height="20px" Text=">>"
							Visible="False"></asp:button>&nbsp;&nbsp;&nbsp;
						<asp:Label id="lblTotRecs" runat="server" Width="136px"></asp:Label>&nbsp;&nbsp;<INPUT id="currentpg" style="WIDTH: 32px; HEIGHT: 19px" type="hidden" size="1" runat="server">
						<INPUT id="hdnLastPage" style="WIDTH: 40px; HEIGHT: 19px" type="hidden" size="1" runat="server"></TD>
				</TR>
				<TR>
					<TD><asp:xml id="XmlCMBPLookup" runat="server" TransformSource="css/CMBPHelpList.xslt"></asp:xml></TD>
				</TR>
			</TABLE>
		</form>
	</body>
</HTML>
