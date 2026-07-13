<%@ Page language="c#" Codebehind="DPMRejectionReasonHelpList.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.DPMRejectionReasonHelpList" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>DPM Rejection Reasons</title>
		<meta name="GENERATOR" Content="Microsoft Visual Studio 7.0">
		<meta name="CODE_LANGUAGE" Content="C#">
		<meta name="vs_defaultClientScript" content="JavaScript">
		<meta name="vs_targetSchema" content="http://schemas.microsoft.com/intellisense/ie5">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<script>
	
	function body_onload()
	{
		var oArg = window.dialogArguments;	
		if(document.all("hdnInstType").value =="" && oArg != null )
		{
			document.all("hdnInstType").value  = oArg.InstType;			
			document.forms("DPMRejReasonHelpList").submit();										
		}
		
	}
	
		</script>
	</HEAD>
	<body onload="body_onload();">
		<form id="DPMRejReasonHelpList" method="post" runat="server">
			<P>
				<TABLE id="Table2" border="0">
					<TR>
						<TD width="100%">
							<asp:Label id="Label1" runat="server" Width="233px">Label</asp:Label></TD>
					</TR>
					<TR>
						<TD width="100%">&nbsp;&nbsp; <INPUT class="InputButton" id="cmdPrev" type="button" value="<" name="cmdPrev" runat="server">&nbsp;
							<INPUT class="InputButton" id="cmdNext" type="button" value=">" name="cmdNext" runat="server">
							<INPUT id="currentpg" style="WIDTH: 67px; HEIGHT: 19px" type="hidden" size="5" name="currentpg" runat="server">
							<INPUT id="hdnInstType" style="WIDTH: 24px; HEIGHT: 19px" type="hidden" size="1" name="hdnInstType" runat="server"></TD>
					</TR>
					<TR>
						<TD width="100%">
							<asp:Xml id="XmlPledgeInstLookup" runat="server" TransformSource="css/DPMRejectionHelpList.xslt"></asp:Xml></TD>
					</TR>
					<TR>
						<TD>
							<asp:Label id="lblMsg" runat="server" Width="399px" EnableViewState="False" ForeColor="Red"></asp:Label></TD>
					</TR>
				</TABLE>
				<BR>
			</P>
		</form>
	</body>
</HTML>
