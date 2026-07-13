<%@ Page language="c#" Codebehind="SignatureUploadtoIIS.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.SignatureUploadtoIIS" %>
<HTML>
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
		
		
		var oArg = window.dialogArguments;		
		var sSigType = oArg.SigType;
		var sAcctId = oArg.AcctId;
		sCommand =oArg.Command; 				
		
		
		/*
		// get querystring and parse 
		var oArg = new Object();
		function querySt(ji) 
		{
			a = window.location.search.substring(1);
			b = a.split("&");
			for (i=0;i<b.length;i++) 
			{
				ft = b[i].split("=");
				if (ft[0] == ji) 
				{
					return ft[1];
				}
			}
		}
		//AcctId="+oArg.AcctId+"&Command="+oArg.Command+"&SigType"+oArg.SigType); // Test
		var AcctId = querySt("AcctId");
		var Command =  querySt("Command");
		var SigType = querySt("SigType");
		
		oArg.sAcctId = AcctId;
		oArg.sCommand = Command;
		oArg.sSigType = SigType;
		
		// End
		*/
							
		function body_onload()
		{			
			document.all("hdnAccountID").value = oArg.AcctId;
			document.all("hdnSigType").value = oArg.SigType;	
			
			// Initialize
			lblAccountID.innerHTML = oArg.AcctId;
			lblCientType.innerHTML = oArg.SigType;			
		}
	</script>
	<body onload="body_onload();">
		<form id="SignatureUploadtoIIS" action="SignatureUploadtoIIS.aspx" method="post" encType="multipart/form-data"
			runat="server">
			<br>
			<div class='pageTitle'>Signature File Upload</div>
			<table border="1" width="100%">
				<tr>
					<td colSpan="3">
						<font color="red"><span id="lblMessage" runat="server"></span></font>&nbsp;
					</td>
				</tr>
				<tr>
					<td style="WIDTH: 40px">File</td>
					<td>
						<input class="inputtext" id="MyFile" style="HEIGHT: 20px" type="file" size="50" name="MyFile"
							runat="server">
					</td>
					<td>
						<INPUT class="inputbutton" id="Submit1" style="HEIGHT: 20px" type="submit" size="22" value="Upload"
							name="Submit1" runat="server">
					</td>
				</tr>
			</table>
			<br>
			<table border="1">
				<tr>
					<td width="100">Account Id</td>
					<td><span id="lblAccountID" runat="server"></span></td>
				</tr>
				<tr>
					<td>Signature&nbsp;Type</td>
					<td><span id="lblCientType" runat="server"></span></td>
				</tr>
				<tr>
					<td>Remarks</td>
					<td><input type="text" id="txtRemarks" runat="server" name="txtRemarks" style="HEIGHT: 19px"
							size="50"></td>
				</tr>
				<tr>
					<td colspan="2">
						<input id="hdnFileName" type="hidden" size="4" name="hdnFileName" runat="server"><INPUT id="hdnFilePath" type="hidden" size="4" name="hdnFilePath" runat="server">
						<INPUT id="hdnAccountID" style="WIDTH: 32px; HEIGHT: 19px" type="hidden" size="1" name="hdnAccountID"
							runat="server"><INPUT id="hdnRemark" style="WIDTH: 32px; HEIGHT: 19px" type="hidden" size="1" name="hdnRemark"
							runat="server"><INPUT id="hdnSigType" style="WIDTH: 32px; HEIGHT: 19px" type="hidden" size="1" name="hdnSigType"
							runat="server"><INPUT id="hdnReloadOuterWindow" style="WIDTH: 32px; HEIGHT: 19px" type="hidden" size="1"
							name="hdnReloadOuterWindow" runat="server"><INPUT id="hdnUserId" style="WIDTH: 32px; HEIGHT: 19px" type="hidden" size="1" name="hdnUserId"
							runat="server">
					</td>
				</tr>
				<TR>
					<TD>File Details</TD>
					<TD></TD>
				</TR>
				<tr>
					<td>File Name:</td>
					<td><span id="FileName" runat="server"></span></td>
				</tr>
				<tr>
					<td>Content Type:</td>
					<td><span id="MyContentType" runat="server"></span></td>
				</tr>
				<tr>
					<td style="HEIGHT: 18px">Content Length (Bytes)</td>
					<td style="HEIGHT: 18px"><span id="ContentLength" runat="server"></span></td>
				</tr>
				<tr>
					<td style="WIDTH: 155px">File Properties</td>
					<td style="HEIGHT: 18px"><span id="FileProperties" runat="server"></span></td>
				</tr>
			</table>
		</form>
	</body>
</HTML>
