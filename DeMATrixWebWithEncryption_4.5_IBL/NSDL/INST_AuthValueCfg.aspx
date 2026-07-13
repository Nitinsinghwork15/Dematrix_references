<%@ Page language="c#" Codebehind="INST_AuthValueCfg.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.INST_AuthValueCfg" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>INST_AuthValueCfg</title>
		<meta name="GENERATOR" content="Microsoft Visual Studio 7.0">
		<meta name="CODE_LANGUAGE" content="C#">
		<meta name="vs_defaultClientScript" content="JavaScript">
		<meta name="vs_targetSchema" content="http://schemas.microsoft.com/intellisense/ie5">
		<LINK rel="stylesheet" type="text/css" href="css/eDPBOSS.css">
		<LINK rel="stylesheet" type="text/css" href="css/menu.css">
		<LINK rel="stylesheet" type="text/css" href="css/tabsheet.css">
		<SCRIPT language="Javascript" src="scripts/INST_AuthValueCfg.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<script>
	var XMLAuthCfg = "";
	function cmdClear_onClick()
	{
		var oTable = document.all("TblInstructionAuthCfg") ;
		var count = oTable.rows.length  ;
		for (var i=1 ; i<count ; i++)
		{	
			oTable.rows[i].all("txtFirstAuthValue").value = "";		
			oTable.rows[i].all("txtSecondValue").value = "";		
		}		
	}
	function text_onkeypress()
	{
	var genericMask  = "!@#$%^&*_\\'[]{}()<>?+=|/\"";            				
	eventHandler('NUMBER','"+genericMask +"');
	//document.all("txtSecondValue").onkeypress = new Function ("eventHandler('STRING','"+genericMask +"');") ;        		
	}
	function cmdChangeOnclick()
	{
	//var sAuthCfg = 
	var oTable = document.all("TblInstructionAuthCfg") ;
	var count = oTable.rows.length  ;
	for (var i=1 ; i<count ; i++)
	{	
//	alrt(oTable.rows[i].all("txtFirstAuthValue").length);		
	}
	
	
	}
	function cmdCancelOnclick()
	{
	
	}	
		</script>
	</HEAD>
	<body onload="InitializeMenuArea()">
		<FONT color="blue">&nbsp; </FONT>
		<DIV style="Z-INDEX: 1; POSITION: absolute; WIDTH: 72.72%; HEIGHT: 24px; VISIBILITY: visible; COLOR: blue; TOP: 10px; FONT-WEIGHT: bold; LEFT: 50px"
			DESIGNTIMEDRAGDROP="1141"><asp:label id="lblTitle" CssClass="pageTitle" runat="server" Width="344px">Authorisation Configuration </asp:label></DIV>
		<BR>
		<DIV style="Z-INDEX: 1; POSITION: absolute; WIDTH: 95%; VISIBILITY: visible; TOP: 40px; LEFT: 50px"
			DESIGNTIMEDRAGDROP="1141">
			<TABLE width="100%" align="center">
				<FORM id="INST_AuthValueCfg" method="post" action="INST_AuthValueCfg.aspx" runat="server">
			</TABLE>
			<TABLE style="BORDER-BOTTOM: #000000 1px solid; BORDER-LEFT: #000000 1px solid; WIDTH: 509px; HEIGHT: 61px; BORDER-TOP: #000000 1px solid; BORDER-RIGHT: #000000 1px solid"
				id="Table2" border="0" cellSpacing="1" cellPadding="1" width="509">
				<TR>
					<TD colSpan="3">
						<TABLE id="TblInstructionAuthCfg" border="0" runat="server" name="TblInstructionAuthCfg">
							<TR>
								<TD colSpan="4"><asp:label id="lblMessage" runat="server" Width="236px" ForeColor="Red"></asp:label></TD>
							</TR>
							<TR>
							</TR>
						</TABLE>
					</TD>
				</TR>
				<TR>
					<TD>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
					</TD>
					<TD>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
					</TD>
					<TD style="TEXT-ALIGN: right"><INPUT accessKey="S" style="WIDTH: 80px; HEIGHT: 20px" id="cmdSubmit" class="inputbutton"
							value="Save" type="submit" name="cmdSubmit" runat="server">
					</TD>
				</TR>
			</TABLE>
			</FORM></TABLE></DIV>
	</body>
</HTML>
