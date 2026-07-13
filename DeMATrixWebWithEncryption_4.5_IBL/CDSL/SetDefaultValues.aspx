<%@ Page language="c#" Codebehind="SetDefaultValues.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.SetDefaultValues" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>Default Values</title>
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/tabsheet.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/IndividualAccnt.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<script>
		function cmdShowDefValScreen_onclick()
		{
			var sPath= document.all("lstDefValScreens").value;
			window.open(sPath,"HoldingWindow","scrollbars=yes,status=no,toolbar=no,menubar=no,location=no,width=800px,height=480px,left=0px");
		}	
		</script>
	</HEAD>
	<body onload="InitializeMenuArea()">
		<DIV style="Z-INDEX: 1; LEFT: 40px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 10px">
			<form id="SetDefaultValues" method="post" runat="server">
				<TABLE id="MainPanel" cellSpacing="0" cellPadding="0" width="100%" border="0" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; BORDER-BOTTOM: 1px solid">
					<TR>
						<TD colSpan="2"><asp:label id="lblTitle" runat="server" Font-Bold="True" Font-Size="X-Small" Width="328px" Height="20px" CssClass="pageTitle">Default Values</asp:label></TD>
					</TR>
					<TR>
						<TD colSpan="2"><asp:label id="lblMessage" runat="server" WIDTH="526px" ForeColor="Red" CssClass="clsMsg"></asp:label></TD>
					</TR>
					<TR>
						<TD colSpan="2"></TD>
					</TR>
					<TR>
						<TD colSpan="2">
							<TABLE id="Table1" cellSpacing="0" cellPadding="0" width="100%" border="0">
								<TR>
									<TD>Form Name</TD>
									<TD><SELECT id="lstDefValScreens" style="WIDTH: 254px" name="lstDefValScreens">
											<OPTION value="../CDSL/CLI_CMAcct.aspx?OP_ID=DefVal">CM A/c Opening
											</OPTION>
											<OPTION value="../CDSL/CLI_CorpAcct_MPOA.aspx?OP_ID=DefVal">Corp A/c Opening</OPTION>
											<OPTION value="../CDSL/CLI_SimpleAcct_MPOA.aspx?OP_ID=DefVal">Simple A/c Opening</OPTION>
										</SELECT>
									</TD>
									<TD>&nbsp; <INPUT class="inputbutton" id="cmdShowDefValScreen" style="WIDTH: 80px; HEIGHT: 20px" type="submit" value="Show" name="cmdShowDefValScreen" onclick="cmdShowDefValScreen_onclick();"></TD>
								</TR>
								<TR>
									<TD></TD>
									<TD></TD>
									<TD></TD>
								</TR>
							</TABLE>
						</TD>
					</TR>
				</TABLE>
			</form>
		</DIV>
	</body>
</HTML>
