<%@ Page language="c#" Codebehind="frmFileUpload.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.frmFileUpload" %>
<HTML>
	<HEAD>
		<title>File Upload</title>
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
		var retVal = new Object();	
		function body_onLoad()
		{
			if ( document.all("hdnStatus").value == "SUCCESS" && document.all("hdnStatus").value != "ERROR" )
			{
				retVal.FilePathName = document.all("hdnFilePath").value;
				retVal.FileName = document.all("hdnFileName").value;
				window.returnValue = retVal;
				window.close();
			}
			document.all("MyFile").focus();
		}
		function window_onunload()
		{
			
			retVal.FilePathName = document.all("hdnFilePath").value;
			retVal.FileName = document.all("hdnFileName").value;
			window.returnValue = retVal;
			return true;    
		}
		
		function ValidateFilePath()
		{
			if (document.all("MyFile").value == "")
			{
				alert("Please select a file to upload");
				return false;
			}
			return true;
		}
		</script>
		<!--
			<script runat="server">
				void UploadBtn_Click(Object sender, EventArgs e)
				{
					//Display information about posted file
					FileName.InnerHtml = MyFile.PostedFile.FileName;
					MyContentType.InnerHtml = MyFile.PostedFile.ContentType; 
					ContentLength.InnerHtml = MyFile.PostedFile.ContentLength.ToString();
					FileDetails.Visible = true;
			        
					// Save uploaded file to server
					MyFile.PostedFile.SaveAs("c:\\Uploadedfiles\\uploadfile.txt");
					hdnFileName.Value = MyFile.PostedFile.FileName;
				}
			</script>
		-->
	</HEAD>
	<body onload="body_onLoad();" onunload="window_onunload();">
		<form id="frmFileUpload" action="frmFileUpload.aspx" method="post" encType="multipart/form-data"
			runat="server">
			<table>
					<tr>
						<td colspan="3"><span style="FONT-WEIGHT: bold; COLOR: blue">Instruction File Upload</span></td>
					</tr>
				<tr>
					<td style="WIDTH: 155px">File</td>
					<td><input class="inputtext" id="MyFile" style="WIDTH: 352px; HEIGHT: 20px" type="file" size="39"
							name="MyFile" runat="server"></td>
					<td><INPUT class="inputbutton" id="Submit1" style="WIDTH: 65px; HEIGHT: 20px" type="submit"
							value="Upload" name="Submit1" runat="server" onclick="return ValidateFilePath();"></td>
				</tr>
				<tr>
					<td style="WIDTH: 155px; HEIGHT: 14px"><INPUT id="hdnFileName" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="hdnFileName"
							runat="server"><INPUT id="hdnStatus" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="hdnStatus"
							runat="server"><INPUT id="hdnFilePath" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="hdnFilePath"
							runat="server"></td>
					<td style="HEIGHT: 14px" align="right"><INPUT id="txtStatus" type="text" name="txtStatus" runat="server" style="DISPLAY: none"></td>
					<td style="HEIGHT: 14px"></td>
				</tr>
			</table>
			<!--<input type="submit" value="Upload!" OnServerclick="UploadBtn_Click" runat="server" ID="Submit2"
				NAME="Submit1">-->
			<div id="FileDetails" runat="server" Visible="false">
				<table width="100%">
					
					<tr>
						<td>File Name:</td>
						<td><span id="FileName" runat="server"></span></td>
					</tr>
					<tr>
						<td style="WIDTH: 155px"></td>
						<td><span id="lblMessage" style= "COLOR: red"  runat="server"></span></td>
					</tr>
					<tr>
						<td>Content Type:</td>
						<td><span id="MyContentType" runat="server"></span></td>
					</tr>
					<tr>
						<td>Content Length (Bytes)</td>
						<td><span id="ContentLength" runat="server"></span></td>
					</tr>
					
				</table>
			</div>
		</form>
	</body>
</HTML>
