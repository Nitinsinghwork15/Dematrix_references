<%@ Page language="c#" Codebehind="INST_PurposeMasterEntry.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.INST_PurposeMasterEntry" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
  <HEAD>
		<title>Financial Year Management</title>
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/tabsheet.js"></SCRIPT>
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<script>
			
		function Clear()
		{				
			document.getElementById("txtInstReason").focus();
		}
	
	function addhandlers(f)
		{
			for(var i = 0; i < f.length; i++)
			{
				var e = f[i];      
				if (e.name == "txtInstReason")
				{   
					e.onkeypress = new Function ("eventHandler('STRINGN')");		
				}        
				
			}
			return true;
		}				
		</script>
</HEAD>
	<body onload="addhandlers(document.all);InitializeMenuArea();Clear();">
		<DIV style="Z-INDEX: 1; LEFT: 56px; VISIBILITY: visible; WIDTH: 83.71%; POSITION: absolute; TOP: 5px; HEIGHT: 272px">
			<form id="Fin_Year" method="post" runat="server">
				<TABLE id="MainPanel" style="WIDTH: 830px; HEIGHT: 280px" cellSpacing="0" cellPadding="0"
					width="830" border="0">
					<TBODY>
						<TR>
							<TD colSpan="2" style="HEIGHT: 21px"><asp:label id="lblTitle" runat="server" Font-Bold="True" Font-Size="X-Small" CssClass="pagetitle"
									Width="328px" Height="20px">Instruction Reason/Purpose Master Entry</asp:label></TD>
						</TR>
						<TR>
							<TD colSpan="2"><asp:label id="lblMessage" runat="server" WIDTH="608px" ForeColor="Red"></asp:label>
								<asp:Label id="lblCurrEndDate" runat="server" Width="80px" style="DISPLAY: none"></asp:Label></TD>
						</TR>
						<TR>
							<TD style="WIDTH: 426px" vAlign="top" width="426">
								<TABLE id="Table2" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; WIDTH: 416px; BORDER-BOTTOM: 1px solid; HEIGHT: 92px"
									cellSpacing="0" cellPadding="0" border="0">
									<TBODY>
        <TR>
          <TD style="WIDTH: 116px; HEIGHT: 21px">Instruction Reason/Purpose</TD>
											<TD >
												<asp:TextBox id="txtInstReason" CssClass="InputText" runat="server" Width="294px" MaxLength="255"></asp:TextBox></TD></TR>
        <TR>
          <TD style="WIDTH: 116px; HEIGHT: 21px"></TD>
          <TD><INPUT id=chkIsMandetory type=checkbox name=chkIsMandetory 
            runat="server">&nbsp;Consideration Mandetory</TD></TR>
										<TR>
											<TD align="right" colSpan="4"><INPUT id=hdnReasonId 
            style="WIDTH: 20px; HEIGHT: 16px" type=hidden size=1 name=hdnUserId 
            runat="server"><INPUT id=hdnUserId style="WIDTH: 20px; HEIGHT: 16px" 
            type=hidden size=1 name=hdnUserId runat="server">
												<INPUT class="inputbutton" id="cmdNew" onclick="Clear();" style="WIDTH: 80px; HEIGHT: 20px"
													accessKey="n" type="button" value="New" name="cmdNew" runat="server" tabIndex="2">
												<INPUT class="inputbutton" id="cmdUpdate" onclick="Clear();" style=" WIDTH: 80px; HEIGHT: 20px" accessKey="u"
													type="submit" value="Update" name="cmdUpdate" runat="server" tabIndex="3">
											  <INPUT class="inputbutton" id="cmdDelete" onclick="Clear();" style="WIDTH: 80px; HEIGHT: 20px"
													accessKey="d" type="submit" value="Delete" name="cmdDelete" runat="server" tabIndex="4">
												<INPUT class="inputbutton" id="cmdSave" onclick="Clear();" style="WIDTH: 80px; HEIGHT: 20px"
													accessKey="s" type="submit" value="Save" name="cmdSave" runat="server" tabIndex="5">
											</TD>
										</TR>
									</TBODY>
								</TABLE>
							</TD>
							<TD style="WIDTH: 426px" vAlign="top" width="426">
									<TABLE id="Table1" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; WIDTH: 100%; BORDER-BOTTOM: 1px solid; HEIGHT: 52px"
									cellSpacing="1" cellPadding="1" width="100%" border="0">
									<TR>
										<TD colSpan="4">
											<asp:xml id="XmlInstPurposeHelplist" runat="server" TransformSource="css/InstPurposeMasterHelpList.xslt"></asp:xml></TD>
									</TR>
								</TABLE>
								
							</TD>
						</TR>
					</TBODY>
				</TABLE>
			</form>
		</DIV>
	</body>
</HTML>
