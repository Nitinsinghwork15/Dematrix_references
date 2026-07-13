<%@ Page language="c#" Codebehind="frmViewIPVImage.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.frmViewIPVImage" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>frmViewIPVImage</title>
		<meta content="Microsoft Visual Studio .NET 7.1" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/tabsheet.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<script language="javascript">
		
		
		
		function body_Onload()
		{		
			var HolderIndicator = "-1";	
			var AcctId = document.all("hdnAcctId").value;	
			var PAN = "-1";					
			//ViewIVPImage(AcctId,HolderIndicator,PAN);		
		}		
		function ViewIPVImage(AcctId,HolderIndicator,PAN)
		{
			document.all("imgIVP").src = "../CDSL/frmInPersonVerification.aspx?PAN=" + PAN + " &HolderIndicator="+ HolderIndicator + "&ACCT_ID="+ AcctId;					
		}
					
		</script>
	</HEAD>
	<body onload="body_Onload();">
		<DIV style="Z-INDEX: 1; LEFT: 10px; VISIBILITY: visible; WIDTH: 100%; POSITION: absolute; TOP: 10px">
			<form id="Form1" method="post" encType="multipart/form-data" runat="server">
				<table id="tblMain" style="WIDTH: 100%; BORDER-TOP-STYLE: none; BORDER-RIGHT-STYLE: none; BORDER-LEFT-STYLE: none; HEIGHT: 100%; BORDER-BOTTOM-STYLE: none">
					<TR>
						<TD align="left"><span class="pageTitle">In-Person Verification</span><INPUT id="hdnAcctId" style="WIDTH: 24px; HEIGHT: 19px" type="hidden" size="1" name="hdnAcctId"
								runat="server"><asp:label id="lblMessage" runat="server" Width="330px" ForeColor="Red"></asp:label></TD>
					</TR>
					<TR>
						<TD align="left"></TD>
					</TR>
					<TR>
						<TD align="left">&nbsp;<asp:xml id="xmlIPVDetails" runat="server" TransformSource="css/ViewInPersonVerificationDetails.xslt"></asp:xml>
						</TD>
					</TR>
					<tr>
						<td width="45%"><strong>In-Person Verification Image</strong>
						</td>
					</tr>
				</table>
				<DIV id="divImg" align="left"><IMG id="imgIVP"></DIV>
			</form>
		</DIV>
	</body>
</HTML>
