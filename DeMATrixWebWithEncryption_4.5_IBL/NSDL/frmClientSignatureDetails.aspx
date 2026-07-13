<%@ Page language="c#" Codebehind="frmClientSignatureDetails.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.frmClientSignatureDetails" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>frmClientSignatureDetails</title>
		<meta name="GENERATOR" Content="Microsoft Visual Studio .NET 7.1">
		<meta name="CODE_LANGUAGE" Content="C#">
		<meta name="vs_defaultClientScript" content="JavaScript">
		<meta name="vs_targetSchema" content="http://schemas.microsoft.com/intellisense/ie5">
		<script>
				
				function getPOASignature(POAID)
				{
					parent.document.all("iFrmPOASignature").src="../NSDL/ViewSignature.aspx?reqId=GET&SIGTYPE=HOLDERPOA&TYPE=TIFF&ACCT_ID="+"" +"&ClientId=" + POAID;
				}
				
		</script>
	</HEAD>
	<body MS_POSITIONING="GridLayout">
		<form id="Form1" method="post" runat="server">
			<asp:Xml id="xmlClientDetails" runat="server" TransformSource="css/ClientDetails.xslt"></asp:Xml>
			<asp:Xml id="xmlPOASignatoryDetails" runat="server" TransformSource="css/POADetails.xslt"></asp:Xml>
		</form>
	</body>
</HTML>
