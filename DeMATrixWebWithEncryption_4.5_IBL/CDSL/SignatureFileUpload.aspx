<%@ Page language="c#" Codebehind="SignatureFileUpload.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.SignatureFileUpload" %>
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
		<SCRIPT language="Javascript" src="../CDSL/script/Singature.js"></SCRIPT>
		<meta http-equiv="Content-Type" content="text/html; charset=windows-1252">
		<meta content="Microsoft FrontPage 4.0" name="GENERATOR">
		<meta content="FrontPage.Editor.Document" name="ProgId">
		<!--<body onload="SignatureFileUpload_onLoad();">-->
	</HEAD>
	<body onload="SignatureFileUpload_onLoad();">
		<table>
			<tr>
				<td>&nbsp;&nbsp;</td>
				<td><input class="inputtext" id="ctrlBrowseFile" style="WIDTH: 288px; HEIGHT: 20px" type="file"
						size="28">
				</td>
				<td><input class="inputbutton" id="btnUpload" onclick="btnUploadFile_onclick();" type="button"
						value="Upload"></td>
				<td><input class="inputbutton" id="btnGetSign" onclick="btnGetSignFile_onclick();" type="button"
						value="Get Sign"></td>
			</tr>
			<tr>
				<td colSpan="5">
					<!-- <input type="text" id="txtAcctId" name="txtAcctId" maxLength="14">
				--></td>
			</tr>
		</table>
		<TABLE id="Table1" style="WIDTH: 442px; HEIGHT: 44px" cellSpacing="0" cellPadding="0" border="0">
			<tr>
				<td colSpan="2" style="HEIGHT: 118px"><iframe id="ifrmCliSignaturetoIIS" style="WIDTH: 465px; HEIGHT: 120px" src="SignatureUploadtoIIS.aspx">
				<
					</iframe>
				</td>
			</tr>
			<TR>
				<TD style="WIDTH: 161px">Signature Type:</TD>
				<TD><INPUT class="inputtext" id="txtSigType" style="WIDTH: 118px; BORDER-TOP-STYLE: none; BORDER-RIGHT-STYLE: none; BORDER-LEFT-STYLE: none; HEIGHT: 20px; BORDER-BOTTOM-STYLE: none"
						readOnly type="text" size="14" name="Text2" runat="server"></TD>
			</TR>
			<TR>
				<TD style="WIDTH: 114px">Acct Id</TD>
				<TD><INPUT class="inputtext" id="txtAcctId" style="WIDTH: 86px; COLOR: black; BORDER-TOP-STYLE: none; BORDER-RIGHT-STYLE: none; BORDER-LEFT-STYLE: none; HEIGHT: 20px; BORDER-BOTTOM-STYLE: none"
						readOnly type="text" size="9" name="Text2" runat="server">&nbsp; <INPUT id="hdncommand" style="WIDTH: 19px; HEIGHT: 19px" type="hidden" size="1" name="Hidden1"
						runat="server">&nbsp;&nbsp; <INPUT class="inputtext" id="txtClientId" style="WIDTH: 165px; BORDER-TOP-STYLE: none; BORDER-RIGHT-STYLE: none; BORDER-LEFT-STYLE: none; HEIGHT: 20px; BORDER-BOTTOM-STYLE: none"
						readOnly type="text" size="22" name="Text2" runat="server"></TD>
			</TR>
			<TR>
				<TD style="WIDTH: 161px">Remarks:</TD>
				<TD><TEXTAREA id="txtRemarks" style="WIDTH: 302px; HEIGHT: 44px" name="txtRemarks" rows="2" cols="35"
						runat="server">					</TEXTAREA></TD>
			</TR>
			<tr>
				<TD align="left" colSpan="2"><br>
					<iframe id="ifrmCliSignature" style="WIDTH: 456px; HEIGHT: 216px"></iframe>
				</TD>
			</tr>
		</TABLE>
	</body>
</HTML>
