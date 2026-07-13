<%@ Page language="c#" Codebehind="SlipUploadtoIIS.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.SlipUploadtoIIS" %>
<HTML>
	<HEAD>
		<meta content="Microsoft Visual Studio .NET 7.1" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
		<script language="javascript">
	
	// 1.
	//window.onerror=null;
			
		
	// 2.
	window.onerror=stopError;
	function stopError() 
	{
		return true;
	}
	
	function main()
	{
		window.onerror=stopError;		
	}
	// end 2

	
	
	
	// OBJ
	// TEST	
		var oArg = window.dialogArguments;		
		var sInstCode = oArg.InstCode;
		var sSlipNo = oArg.SlipNo;
		var sCommand =oArg.Command; 
		var sSlipSeries = oArg.SlipSeries;
	
		function body_onload()
		{
			document.all("hdnSlipNo").value = oArg.SlipNo;
			document.all("hdnInstCode").value = oArg.InstCode ;
			document.all("hdnSlipSeries").value = oArg.SlipSeries;	
			
			// Initialize
			lblSlipNo.innerHTML = oArg.SlipNo;
			lblInstCode.innerHTML = oArg.InstCode;
		}
		</script>
	</HEAD>
	<body onload="body_onload();">
		<form id="SignatureUploadtoIIS" action="SignatureUploadtoIIS.aspx" method="post" encType="multipart/form-data"
			runat="server">
			<br>
			<div class="pageTitle">Slip Image&nbsp;File Upload</div>
			<table width="100%" border="1">
				<tr>
					<td colSpan="3"><font color="red"><span id="lblMessage" runat="server"></span></font>&nbsp;
					</td>
				</tr>
				<tr>
					<td style="WIDTH: 155px">File</td>
					<td><input class="inputtext" id="MyFile" style="HEIGHT: 20px" type="file" size="50" name="MyFile"
							runat="server">
					</td>
					<td style="HEIGHT: 14px" align="right"><INPUT class="inputbutton" id="Submit1" style="WIDTH: 66px; HEIGHT: 20px" onclick="main();"
							type="submit" value="Upload" name="Submit1" runat="server"></td>
				</tr>
			</table>
			<br>
			<br>
			<table width="100%" border="1">
				<tr>
					<td width="100">Slip No</td>
					<td><span id="lblSlipNo" runat="server"></span></td>
				</tr>
				<tr>
					<td>Instruction Type</td>
					<td><span id="lblInstCode" runat="server"></span></td>
				</tr>
				<tr>
					<td>Remarks</td>
					<td><input id="txtRemarks" style="HEIGHT: 19px" type="text" size="50" name="txtRemarks" runat="server"></td>
				</tr>
				<tr>
					<td>&nbsp;</td>
					<td><input id="hdnFileName" type="hidden" size="4" name="hdnFileName" runat="server"><INPUT id="hdnFilePath" type="hidden" size="4" name="hdnFilePath" runat="server">
						<INPUT id="hdnSlipNo" style="WIDTH: 32px; HEIGHT: 19px" type="hidden" size="1" name="hdnSlipNo"
							runat="server"><INPUT id="hdnRemark" style="WIDTH: 32px; HEIGHT: 19px" type="hidden" size="1" name="hdnRemark"
							runat="server"><INPUT id="hdnInstCode" style="WIDTH: 32px; HEIGHT: 19px" type="hidden" size="1" name="hdnInstCode"
							runat="server"><INPUT id="hdnUserId" style="WIDTH: 32px; HEIGHT: 19px" type="hidden" size="1" name="hdnUserId"
							runat="server"> <INPUT id="hdnSlipSeries" style="WIDTH: 32px; HEIGHT: 19px" type="hidden" size="1" name="hdnSlipSeries"
							runat="server">
					</td>
				</tr>
				<TR>
					<TD>File Details</TD>
					<TD>&nbsp;</TD>
				</TR>
				<tr>
					<td>File Name</td>
					<td><span id="FileName" runat="server"></span></td>
				</tr>
				<tr>
					<td>Content Type</td>
					<td><span id="MyContentType" runat="server"></span></td>
				</tr>
				<tr>
					<td>Content Length (Bytes)</td>
					<td><span id="ContentLength" runat="server"></span></td>
				</tr>
				<tr>
					<td style="WIDTH: 155px"></td>
				</tr>
			</table>
		</form>
	</body>
</HTML>
