<%@ Page language="c#" Codebehind="INST_AuthValueCfg.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.INST_AuthValueCfg" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>INST_AuthValueCfg</title>
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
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
		<DIV style="FONT-WEIGHT: bold; Z-INDEX: 1; LEFT: 50px; VISIBILITY: visible; WIDTH: 95%; COLOR: blue; POSITION: absolute; TOP: 10px"
			DESIGNTIMEDRAGDROP="1141"><SPAN id="lblTitle" class="pageTitle">Authorisation 
				Configuration</SPAN></DIV>
		<DIV style="Z-INDEX: 1; LEFT: 50px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 40px"
			DESIGNTIMEDRAGDROP="1141">
			<TABLE width="100%" align="center">
				<FORM id="INST_AuthValueCfg" action="INST_AuthValueCfg.aspx" method="post" runat="server">
			</TABLE>
			<TABLE id="Table2" style="BORDER-RIGHT: #000000 1px solid; BORDER-TOP: #000000 1px solid; BORDER-LEFT: #000000 1px solid; WIDTH: 352px; BORDER-BOTTOM: #000000 1px solid; HEIGHT: 70px; TEXT-ALIGN: left"
				cellSpacing="1" cellPadding="1" width="352" border="0">
				<TR>
					<TD colSpan="3">
						<TABLE id="TblInstructionAuthCfg" border="0" runat="server" name="TblInstructionAuthCfg">
							<TR>
								<TD style="HEIGHT: 14px" colSpan="3">
									<asp:Label id="lblMessage" runat="server" Width="236px" ForeColor="Red"></asp:Label></TD>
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
					<TD style="TEXT-ALIGN: right">
						<INPUT class="inputbutton" id="cmdSubmit" style="WIDTH: 90px; HEIGHT: 20px" type="submit"
							value="Submit" name="cmdSubmit" runat="server">
					</TD>
				</TR>
			</TABLE>
			</FORM></TABLE></DIV>
		</FONT>
		<P>&nbsp;</P>
		<P>&nbsp;</P>
		<P><BR>
			&nbsp;</P>
	</body>
</HTML>
