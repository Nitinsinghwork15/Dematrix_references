<%@ Page language="c#" Codebehind="frmScanViewDoc.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.frmScanViewDoc" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>View Scanned Documents</title>
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/maskcontrols.js"></SCRIPT>
		<script>
		
		
	function ShowImage(ImgId)
	{
		document.all("ifrmScanImg").src = "frmViewScanedDocImage.aspx?IMAGEID="+ImgId;
	}

	
		function bodyOnload()
		{
			
		}
		</script>
	</HEAD>
	<body onload="bodyOnload()">
		<DIV style="Z-INDEX: 1; LEFT: 0px; VISIBILITY: visible; WIDTH: 100%; POSITION: absolute; TOP: 0px;">
			<form id="frmScanViewDoc" method="post" runat="server">
				<TABLE id="MainPanel" cellSpacing="1" cellPadding="1" width="100%" border="0">
					<TR>
						<TD><INPUT id="hdnDocId" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="hdnDocId"
								runat="server">
							<asp:label id="lblMessage" runat="server" CssClass="clsMsg" Width="464px" ForeColor="Red"></asp:label></TD>
					</TR>
					<TR id="RowHelpList" runat="server">
						<TD><asp:xml id="XmlScanViewDoc" runat="server" TransformSource="css/ViewScanDetails.xslt"></asp:xml></TD>
					</TR>
				</TABLE>
			</form>
		</DIV>
	</body>
</HTML>
