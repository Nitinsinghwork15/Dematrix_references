<%@ Page language="c#" Codebehind="UNListImport.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.UNListImport" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
  <HEAD>
		<title>Consolidated List Import</title>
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
	<body onload="InitializeMenuArea();">
		<DIV style="Z-INDEX: 1; LEFT: 40px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 5px">
			<form id="View_Courier_master" method="post" runat="server">
				<TABLE id="MainPanel" cellSpacing="0" cellPadding="0" width="100%" border="0">
					<TR>
						<TD colSpan="2"><asp:label id="lblTitle" runat="server" Font-Bold="True" Font-Size="X-Small" CssClass="pagetitle"
								Width="328px" Height="20px">Consolidated List Import</asp:label></TD>
					</TR>
					<TR>
						<TD colSpan="2"><asp:label id="lblMessage" runat="server" WIDTH="526px" ForeColor="Red"></asp:label></TD>
					</TR>
				</TABLE>
				<TABLE style="BORDER-RIGHT: white 1px solid; BORDER-TOP: white 1px solid; BORDER-LEFT: white 1px solid; BORDER-BOTTOM: white 1px solid">
					<tr id="trUpload" runat="server">
						<td>File Name:</td>
						<td style="WIDTH: 324px"><INPUT class="inputtext" id="MyFile" style="WIDTH: 333px; HEIGHT: 20px"
								tabIndex="5" type="file" size="36" name="MyFile" runat="server"></td>
						<TD><INPUT class="InputButton" id="cmdUpload" style="WIDTH: 90px; HEIGHT: 20px" accessKey="e"
								onclick="return UploadOnClick();" type="submit" value="Upload" name="cmdProcess" runat="server"></TD>
					</tr>
					<tr>
						<td style="WIDTH: 388px" colSpan="2"><asp:label id="lblStatus" runat="server" Width="392px"></asp:label></td>
						<td><INPUT id="hdnFileName" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="hdnFileName"
								runat="server"><INPUT id="hdnStatus" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="hdnStatus"
								runat="server"><INPUT id="hdnFilePath" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="hdnFilePath"
								runat="server"></td>
					</tr>
					<TR id="trImport" runat="server">
						<TD style="WIDTH: 388px" colSpan="2"><asp:label id="lblFileName" runat="server" Width="392px"></asp:label></TD>
						<TD><INPUT class="InputButton" id="cmdProcess" style="DISPLAY: inline; WIDTH: 90px; HEIGHT: 20px"
								accessKey="e" type="submit" value="Import" name="cmdProcess" runat="server"></TD>
					</TR>
				</TABLE>
				<div id="FileDetails" style="DISPLAY: none" runat="server">
					<table width="100%">
						<tr>
							<td>File Name:</td>
							<td><span id="FileName" runat="server"></span></td>
						</tr>
						<tr>
							<td style="WIDTH: 155px"></td>
							<td><span id="lblMsg" style="COLOR: red" runat="server"></span></td>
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
		</DIV>
	</body>
</HTML>
