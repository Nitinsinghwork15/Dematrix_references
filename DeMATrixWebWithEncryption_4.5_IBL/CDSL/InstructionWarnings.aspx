<%@ Page language="c#" Codebehind="InstructionWarnings.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.InstructionWarnings" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>Instruction Warnings</title>
		<meta name="GENERATOR" Content="Microsoft Visual Studio 7.0">
		<meta name="CODE_LANGUAGE" Content="C#">
		<meta name="vs_defaultClientScript" content="JavaScript">
		<meta name="vs_targetSchema" content="http://schemas.microsoft.com/intellisense/ie5">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<script language="javascript">
		
		function body_onload()
		{
			/*
			var oArgrequest = window.dialogArguments;	
			if (oArgrequest != null && typeof(oArgrequest) != "undefined" && typeof(oArgrequest) != "unknown")	
			{			
				var InstId =oArgrequest.InstId;
				alert("InstId:"+InstId)
				document.all("hdnInstId").value = InstId;
				alert("hdnInstId:"+document.all("hdnInstId").value )
				
			}
			else
			{
				document.all("hdnInstId").value = "";
			}	
			*/							
		}
		
	
		
		
		</script>
	</HEAD>
	<body onload="body_onload();">
		<form id="InstructionWarnings" method="post" runat="server">
			<TABLE id="Table1" cellSpacing="1" cellPadding="1" width="100%" border="1" style="BORDER-RIGHT: lightsteelblue 1px solid; BORDER-TOP: lightsteelblue 1px solid; BORDER-LEFT: lightsteelblue 1px solid; BORDER-BOTTOM: lightsteelblue 1px solid">
				<TR>
					<TD colSpan="4">
						<asp:Label id="lblTitle" runat="server" Width="302px" CssClass="pageTitle">Instruction Warnings</asp:Label>&nbsp;</TD>
				</TR>
			</TABLE>
			<TABLE id="Table2" cellSpacing="1" cellPadding="1" width="100%" border="1" style="BORDER-RIGHT: lightsteelblue 1px solid; BORDER-TOP: lightsteelblue 1px solid; BORDER-LEFT: lightsteelblue 1px solid; BORDER-BOTTOM: lightsteelblue 1px solid">
				<TR>
					<TD>
						<input type="hidden" id="hdnInstId" runat="server" style="WIDTH: 16px; HEIGHT: 17px" size="1">
					</TD>
				</TR>
				<TR>
					<TD>
						<asp:button id="cmdFirst" runat="server" CssClass="InputButton" Text="<<" Width="20px" Height="20px"></asp:button>
						<asp:button id="CmdPrev" runat="server" CssClass="Inputbutton" Text="<" Width="20px" Height="20px"
							CausesValidation="False"></asp:button>&nbsp;Page
						<asp:label id="currentpg" runat="server" Width="21px">1</asp:label>of&nbsp;
						<asp:label id="TotalPg" runat="server" Width="23px">1</asp:label>&nbsp;
						<asp:button id="cmdNext" runat="server" CssClass="Inputbutton" Text=">" Width="20px" Height="20px"
							CausesValidation="False"></asp:button>
						<asp:button id="cmdLast" runat="server" CssClass="InputButton" Text=">>" Width="20px" Height="20px"></asp:button></TD>
				</TR>
				<TR>
					<TD>
						<asp:Xml id="XmlInstructionWarnings" runat="server" TransformSource="css/InstructionWarnings.xslt"></asp:Xml></TD>
				</TR>
			</TABLE>
		</form>
	</body>
</HTML>
