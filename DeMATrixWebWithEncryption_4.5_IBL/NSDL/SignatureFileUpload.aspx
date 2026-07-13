<%@ Page language="c#" Codebehind="SignatureFileUpload.aspx.cs" AutoEventWireup="false" Inherits="scanner.SignatureFileUpload" %>
<HTML>
	<HEAD>
		<title>New Page 1</title>
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../NSDL/scripts/Singature.js"></SCRIPT>
		<meta http-equiv="Content-Type" content="text/html; charset=windows-1252">
		<meta content="Microsoft FrontPage 4.0" name="GENERATOR">
		<meta content="FrontPage.Editor.Document" name="ProgId">
	</HEAD>
	<body onload="SignatureFileUpload_onload()">
		<br>
		<TABLE id="Table1" style="WIDTH: 442px; HEIGHT: 44px" cellSpacing="0" cellPadding="0" border="0">
			<tr>
				<td style="HEIGHT: 118px">&nbsp;</td>
				<td colSpan="2" style="HEIGHT: 118px"><iframe id="ifrmCliSignaturetoIIS" style="WIDTH: 465px; HEIGHT: 107px" src="SignatureUploadtoIIS.aspx">
					</iframe>
				</td>
			</tr>
			<TR>
				<td>&nbsp;&nbsp;</td>
				<TD style="WIDTH: 114px">Signature Type</TD>
				<TD><INPUT class="inputlabel" id="txtSigType" style="WIDTH: 118px; BORDER-TOP-STYLE: none; BORDER-RIGHT-STYLE: none; BORDER-LEFT-STYLE: none; HEIGHT: 20px; BACKGROUND-COLOR: transparent; BORDER-BOTTOM-STYLE: none"
						readOnly type="text" maxLength="0" size="14" name="Text2" runat="server"></TD>
			</TR>
			<TR>
				<td>&nbsp;&nbsp;</td>
				<TD style="WIDTH: 114px">Acct Id</TD>
				<TD><INPUT class="inputlabel" id="txtAcctId" style="WIDTH: 86px; COLOR: black; BORDER-TOP-STYLE: none; BORDER-RIGHT-STYLE: none; BORDER-LEFT-STYLE: none; HEIGHT: 20px; BACKGROUND-COLOR: transparent; BORDER-BOTTOM-STYLE: none"
						readOnly type="text" size="9" name="Text2" runat="server">&nbsp; <INPUT id="hdncommand" style="WIDTH: 19px; HEIGHT: 19px" type="hidden" size="1" name="Hidden1"
						runat="server">&nbsp;&nbsp; <INPUT class="inputlabel" id="txtClientId" style="WIDTH: 165px; BORDER-TOP-STYLE: none; BORDER-RIGHT-STYLE: none; BORDER-LEFT-STYLE: none; HEIGHT: 20px; BACKGROUND-COLOR: transparent; BORDER-BOTTOM-STYLE: none"
						readOnly type="text" size="22" name="Text2" runat="server"></TD>
			</TR>
			<TR>
				<TD></TD>
				<TD style="WIDTH: 114px">Remarks</TD>
				<TD><TEXTAREA id="txtRemarks" style="WIDTH: 302px; HEIGHT: 44px" rows="2" cols="35" runat="server">					</TEXTAREA></TD>
			</TR>
			<TR>
				<TD style="HEIGHT: 19px"></TD>
				<TD style="WIDTH: 114px; HEIGHT: 19px" colSpan="2"><INPUT class="inputbutton" id="btnGetSign" style="WIDTH: 120px; HEIGHT: 20px" onclick="btnGetSignFile_onclick();"
						type="button" value="Refresh Signature"></TD>
			</TR>
			<TR>
				<TD></TD>
				<TD style="WIDTH: 114px" colSpan="2">
					<P>
						<iframe id="ifrmCliSignature" style="WIDTH: 456px; HEIGHT: 250px"></iframe>
					</P>
				</TD>
			</TR>
		</TABLE>
	</body>
</HTML>
