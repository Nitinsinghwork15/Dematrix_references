<%@ Page language="c#" Codebehind="FA_Trading_Account_Master_History.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.FA_Trading_Account_Master_History" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>Trading Account History</title>
		<meta content="Microsoft Visual Studio .NET 7.1" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<script>
				
				
		function cmdSearchClients_onclick() 
			{
				var retVal;
				retVal = window.showModalDialog("../NSDL/FrameBOClientHelpList.htm"); 
				if(retVal != null)
				{	
				document.all("txtClientId").value=retVal.ClientId; 
				document.all("txtClientName").value=retVal.ShortName;
				document.all("txtTradingId").focus();
				}
			}
			
	
	function cmdClear_onClick()
	{
	document.all("txtClientCd").value="";
			document.all("txtTradingCd").value="";
			document.all("txtTradingCdName").value="";
	}
			
	function Body_onLoad()
	{
		var oArgrequest = window.dialogArguments;
		if(oArgrequest != null )
		{	
		document.all("txtClientId").value=oArgrequest.ClientID;
		}	
	}		
		</script>
	</HEAD>
	<body onload="Body_onLoad();">
		<DIV style="Z-INDEX: 1; LEFT: 40px; VISIBILITY: visible; WIDTH: 43.78%; POSITION: absolute; TOP: 5px; HEIGHT: 264px">
			<form id="View_Courier_master" method="post" runat="server">
				<TABLE id="MainPanel" style="WIDTH: 528px; HEIGHT: 240px" cellSpacing="0" cellPadding="0"
					width="528" border="0">
					<TR>
						<TD style="HEIGHT: 19px" colSpan="2"><asp:label id="lblTitle" runat="server" Font-Bold="True" Font-Size="X-Small" CssClass="pagetitle"
								Width="328px" Height="20px"> Trading Account History</asp:label></TD>
					</TR>
					<TR>
						<TD colSpan="2"><asp:label id="lblMessage" runat="server" WIDTH="526px" ForeColor="Red"></asp:label></TD>
					</TR>
					<TR>
						<TD vAlign="top">
							<div style="POSITION: relative"></div>
						</TD>
						<TD vAlign="top">
							<TABLE id="Table1" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; WIDTH: 528px; BORDER-BOTTOM: 1px solid; HEIGHT: 208px"
								cellSpacing="1" cellPadding="1" border="1">
								<TR>
									<TD style="WIDTH: 488px; HEIGHT: 18px">
										Client ID&nbsp;&nbsp; <INPUT class="InputText" id="txtClientId" style="WIDTH: 69px; HEIGHT: 20px" tabIndex="9"
											type="text" maxLength="8" name="txtClientId" runat="server" Width="138px" Height="20px" readOnly></TD>
								</TR>
								<TR>
									<TD vAlign="top" align="left"><asp:xml id="XmlTradingAccountDetails" runat="server" TransformSource="css/FA_TraderClients_History.xslt"></asp:xml></TD>
								</TR>
							</TABLE>
						</TD>
					</TR>
				</TABLE>
			</form>
		</DIV>
	</body>
</HTML>
