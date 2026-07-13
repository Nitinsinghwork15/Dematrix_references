<%@ Page language="c#" Codebehind="frmDTSViewReport.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.frmDTSViewReport" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title></title>
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<script> 
	function body_onload()
	{
	window.close(); 
	}
	
	
	function cmdCancel_onclick()
	{
		//window.returnValue = null ;	
		//window.close(); 		
	
	}
	function cmdClear_onclick()
	{
		window.close(); 
	}
		</script>
	</HEAD>
	<body onload="body_onload()" MS_POSITIONING="GridLayout">
		<form id="frmDTSViewReport" name="frmDTSViewReport" target="tmpFrame" method="post" runat="server">
			<TABLE id="PnlRejectionReason" style="Z-INDEX: 101; LEFT: 8px; WIDTH: 688px; POSITION: absolute; TOP: 8px; HEIGHT: 108px"
				cellSpacing="1" cellPadding="1" width="688" border="1">
				<TR>
					<TD colSpan="4">
						<asp:label id="lblMessage" runat="server" ForeColor="Red"></asp:label></TD>
				</TR>
				<TR>
					<TD align="right" colSpan="4"><INPUT id="ExportType" style="WIDTH: 19px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
							value="PDF" name="ExportType" runat="server"><INPUT id="RptXml" style="WIDTH: 32px; HEIGHT: 19px" type="hidden" size="1" name="RptXml"
							runat="server"><INPUT id="hdnBatchNo" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
							name="hdnBatchNo" runat="server"><INPUT id="hdnUserId" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
							name="hdnUserId" runat="server"></TD>
				</TR>
			</TABLE>
		</form>
		<IFRAME id="tmpFrame" style="DISPLAY: none; Z-INDEX: 102; LEFT: 27px; WIDTH: 374px; POSITION: absolute; TOP: 295px; HEIGHT: 15px"
			name="tmpFrame"></IFRAME>
	</body>
</HTML>
