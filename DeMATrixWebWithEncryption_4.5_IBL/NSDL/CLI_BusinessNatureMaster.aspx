<%@ Page language="c#" Codebehind="CLI_BusinessNatureMaster.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.CLI_BusinessNatureMaster" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
  <HEAD>
		<title>Nature Of Business</title>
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
			document.getElementById("txtBusinessNature").focus();
		}
	
	function addhandlers(f)
		{
			for(var i = 0; i < f.length; i++)
			{
				var e = f[i];      
				if (e.name == "txtBusinessNature")
				{   
					e.onkeypress = new Function ("eventHandler('STRING')");		
				}        
				
			}
			return true;
		}				
		</script>
</HEAD>
	<body onload="addhandlers(document.all);InitializeMenuArea();Clear();">
		<DIV style="Z-INDEX: 1; LEFT: 56px; VISIBILITY: visible; WIDTH: 83.71%; POSITION: absolute; TOP: 5px; HEIGHT: 464px">
			<form id="Fin_Year" method="post" runat="server">
				<TABLE id="MainPanel" style="WIDTH: 830px; HEIGHT: 376px" cellSpacing="0" cellPadding="0"
					width="830" border="0">
					<TBODY>
						<TR>
							<TD colSpan="2"><asp:label id="lblTitle" runat="server" Font-Bold="True" Font-Size="X-Small" CssClass="pagetitle"
									Width="328px" Height="20px">Nature Of Business</asp:label></TD>
						</TR>
						<TR>
							<TD colSpan="2"><asp:label id="lblMessage" runat="server" WIDTH="608px" ForeColor="Red"></asp:label>
								<asp:Label id="lblCurrEndDate" runat="server" Width="80px" style="DISPLAY: none"></asp:Label></TD>
						</TR>
						<TR>
							<TD style="WIDTH: 426px" vAlign="top" width="426">
								<TABLE id="Table2" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; WIDTH: 368px; BORDER-BOTTOM: 1px solid; HEIGHT: 134px"
									cellSpacing="0" cellPadding="0" border="0">
									<TBODY>
										<TR>
											<TD style="WIDTH: 71px; HEIGHT: 19px"></TD>
											<TD style="WIDTH: 157px; HEIGHT: 19px" colSpan="3"><INPUT id="hdnUserId" style="WIDTH: 20px; HEIGHT: 16px" type="hidden" size="1" name="hdnUserId"
													runat="server"><INPUT id="hdnReasonId" style="WIDTH: 20px; HEIGHT: 16px" type="hidden" size="1" name="hdnUserId"
													runat="server"></TD>
										</TR>
										<TR>
											<TD style="WIDTH: 71px; HEIGHT: 40px">Nature Of Business</TD>
											<TD style="WIDTH: 134px; HEIGHT: 33px">
												<asp:TextBox id="txtBusinessNature" CssClass="InputText" runat="server" Width="208px" MaxLength="255"></asp:TextBox></TD>
										</TR>
										<TR>
											<TD align="right" colSpan="4">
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
									cellSpacing="1" cellPadding="1" width="100%" border="1">
									<TR>
										<TD colSpan="4">
											<asp:xml id="XmlInstPurposeHelplist" runat="server" TransformSource="css/BusinessNatureMaster.xslt"></asp:xml></TD>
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
