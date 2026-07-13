<%@ Page language="c#" Codebehind="frmJVNarrationeMaster.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.frmJVNarrationeMaster" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>JV Narration Master</title>
	</HEAD>
	<BODY onload="addhandlers(document.all);InitializeMenuArea();Clear();">
		&nbsp;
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
			document.getElementById("txtNarrationDesc").focus();
			//document.getElementById("chkChargeServiceTax").checked=false;
		}
		function CmdNew_OnClick()
		{	
			document.getElementById("txtNarrationDesc").value	="";	
			document.getElementById("txtNarrationCode").value="";
			
			document.all("cmdSave").disabled=false;
			document.all("cmdUpdate").disabled=true;
			document.getElementById("txtNarrationDesc").focus();			
		}
	
	function addhandlers(f)
		{
			for(var i = 0; i < f.length; i++)
			{
				var e = f[i];      
				if (e.name == "txtNarrationDesc")
				{   
					e.onkeypress = new Function ("eventHandler('STRINGN')");		
				}        
				
			}
			return true;
		}
		
	function CmdSave_OnClick()
	{
		if(document.all("txtNarrationDesc").value == "")
		{
			alert("Enter Narration description.")
			return false;
		}
		return true;
	}
	
	function AdhocDesc_onKeypress(str)
		{
			if (str.length >= 100)
			{
			alert("Maximum 100 characters are allowed for reason description.");
				return false;
			}
		}
					
		</script>
		<DIV style="Z-INDEX: 1; LEFT: 56px; VISIBILITY: visible; WIDTH: 83.71%; POSITION: absolute; TOP: 5px; HEIGHT: 272px">
			<form id="Fin_Year" method="post" runat="server">
				<TABLE id="MainPanel" style="WIDTH: 830px; HEIGHT: 280px" cellSpacing="0" cellPadding="0"
					width="830" border="0">
					<TBODY>
						<TR>
							<TD style="HEIGHT: 21px" colSpan="2"><asp:label id="lblTitle" runat="server" Height="20px" Width="328px" CssClass="pagetitle" Font-Size="X-Small"
									Font-Bold="True">JV Narration Master</asp:label></TD>
						</TR>
						<TR>
							<TD colSpan="2"><asp:label id="lblMessage" runat="server" ForeColor="Red" WIDTH="608px"></asp:label><asp:label id="lblCurrEndDate" style="DISPLAY: none" runat="server" Width="80px"></asp:label></TD>
						</TR>
						<TR>
							<TD style="WIDTH: 466px" vAlign="top" width="466">
								<TABLE id="Table2" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; WIDTH: 424px; BORDER-BOTTOM: 1px solid; HEIGHT: 92px"
									cellSpacing="0" cellPadding="0" border="0">
									<TBODY>
										<TR>
											<TD style="WIDTH: 123px; HEIGHT: 20px">Narration Code</TD>
											<TD style="HEIGHT: 20px"><INPUT class="inputText" id="txtNarrationCode" style="HEIGHT: 20px" tabIndex="2" readOnly
													type="text" maxLength="50" name="txtNarrationCode" runat="server"></TD>
										</TR>
										<TR>
											<TD style="WIDTH: 123px; HEIGHT: 17px" vAlign="top">Narration Description</TD>
											<TD style="HEIGHT: 17px"><FONT color="red"><INPUT class="inputText" id="txtNarrationDesc" style="WIDTH: 299px; HEIGHT: 20px" tabIndex="1"
														type="text" maxLength="100" size="44" name="txtNarrationDesc" runat="server">*</FONT></TD>
										</TR>
										<TR>
											<TD align="right" colSpan="4"><INPUT id="hdnCode" style="WIDTH: 20px; HEIGHT: 16px" type="hidden" size="1" name="hdnCode"
													runat="server"><INPUT id="hdnUserId" style="WIDTH: 20px; HEIGHT: 16px" type="hidden" size="1" name="hdnUserId"
													runat="server"> <INPUT class="inputbutton" id="cmdNew" style="WIDTH: 80px; HEIGHT: 20px" accessKey="n"
													onclick="CmdNew_OnClick();" tabIndex="2" type="button" value="New" name="cmdNew" runat="server">
												<INPUT class="inputbutton" id="cmdUpdate" style="WIDTH: 80px; HEIGHT: 20px" accessKey="u"
													onclick="Clear();return CmdSave_OnClick()" tabIndex="3" type="submit" value="Update"
													name="cmdUpdate" runat="server"> <INPUT class="inputbutton" id="cmdSave" style="WIDTH: 80px; HEIGHT: 20px" accessKey="s"
													onclick="Clear(); return CmdSave_OnClick()" tabIndex="5" type="submit" value="Save" name="cmdSave" runat="server">
											</TD>
										</TR>
									</TBODY>
								</TABLE>
								<INPUT id="hdnRejReasonLastPage" style="WIDTH: 46px; HEIGHT: 19px" type="hidden" size="2"
									name="hdnRejReasonLastPage" runat="server"><INPUT id="hdnRejReasonPage" style="WIDTH: 46px; HEIGHT: 19px" type="hidden" size="2" name="hdnRejReasonPage"
									runat="server">
							</TD>
							<TD style="WIDTH: 426px" vAlign="top" width="426">
								<TABLE id="Table1" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; WIDTH: 100%; BORDER-BOTTOM: 1px solid; HEIGHT: 52px"
									cellSpacing="1" cellPadding="1" width="100%" border="0">
									<TR>
										<TD colSpan="4"><asp:xml id="XmlJvNarrationMaster" runat="server" TransformSource="css/JvNarrationMaster.xslt"></asp:xml></TD>
									</TR>
								</TABLE>
							</TD>
						</TR>
					</TBODY>
				</TABLE>
			</form>
		</DIV>
	</BODY>
</HTML>
