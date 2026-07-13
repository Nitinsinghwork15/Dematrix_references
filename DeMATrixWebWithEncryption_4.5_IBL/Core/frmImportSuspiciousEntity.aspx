<%@ Page language="c#" Codebehind="frmImportSuspiciousEntity.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.Core.frmImportSuspiciousEntity" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>frmImportSuspiciousEntity</title>
		<meta content="Microsoft Visual Studio .NET 7.1" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.CSS" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<script type="text/javascript">
		function on_load()
		{
					InitializeMenuArea(); 
			setTimeout(function () {
			
			document.getElementById("lblMessage").innerText="";
			document.getElementById("lblStatus").innerText="";
		
			}, 15000);		
		}
		
			
		 function UploadOnClick()
		 {
			var strFileName = document.all("MyFile").value;	
		
				
			if(strFileName.length == 0)
			{
				alert("Select File To Upload");
				return false;
			}	
		 }		

		</script>
	</HEAD>
	<body onload="on_load()">
		<div style="Z-INDEX: 1; LEFT: 50px; VISIBILITY: visible; WIDTH: 94%; POSITION: absolute; TOP: 5px">
			<form id="frmimportSuspiciousEntity" method="post" runat="server">
				<h4>Import Suspicious Entity</h4>
				<asp:label id="lblMessage" Width="99%" Font-Bold="True" ForeColor="#0000ff" Runat="server"></asp:label>
				<div style="WIDTH: 60%">
					<fieldset><legend><B>Import File</B>
						</legend>
						<table cellSpacing="0" width="100%" border="0">
							<tr>
								<td width="20%">File Name:</td>
								<td><INPUT class="inputtext" id="MyFile" style="WIDTH: 350px; HEIGHT: 20px" type="file" size="36"
										name="MyFile" runat="server">&nbsp;<INPUT class="InputButton" id="cmdUpload" style="WIDTH: 90px; HEIGHT: 20px" accessKey="U"
										onclick="return UploadOnClick();" type="submit" value="Import" name="cmdUpload" runat="server"></td>
							</tr>
							<tr>
								<td colSpan="2"><asp:label id="lblStatus" runat="server" Width="500px"></asp:label><INPUT id="hdnFileName" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="hdnFileName"
										runat="server"><INPUT id="hdnStatus" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="hdnStatus"
										runat="server"></td>
							</tr>
						
						</table>
					</fieldset>
				</div>
			</form>
		</div>
	</body>
</HTML>
