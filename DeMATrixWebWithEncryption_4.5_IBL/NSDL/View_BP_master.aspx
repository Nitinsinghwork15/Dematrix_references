<%@ Page language="c#" Codebehind="View_BP_master.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.View_BP_master" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>View_BP_master</title>
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/tabsheet.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/IndividualAccnt.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<script>
	function cmdClear_onclick()
	{
		document.all("txtSearchBPId").value = "" ;
		document.all("txtSearchBPName").value = "" ;
		document.all("lstBpRole").selectedIndex  = 0 ;
		document.all("lstBpStatus").selectedIndex  = 0 ;
	}
		</script>
	</HEAD>
	<body onload="InitializeMenuArea()">
		<DIV style="Z-INDEX: 1; LEFT: 40px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 5px">
			<form id="View_BP_master" method="post" runat="server">
				<TABLE id="MainPanel" cellSpacing="0" cellPadding="0" width="100%" border="0" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; BORDER-BOTTOM: 1px solid">
					<TR>
						<TD colSpan="2"><asp:label id="lblTitle" runat="server" Font-Bold="True" Font-Size="X-Small" Width="328px" Height="20px" CssClass="pageTitle">BP Master</asp:label></TD>
					</TR>
					<TR>
						<TD colSpan="2"><asp:label id="lblMessage" runat="server" WIDTH="526px" ForeColor="Red" CssClass="clsMsg"></asp:label></TD>
					</TR>
					<TR>
						<TD vAlign="top">
							<TABLE id="Table2" cellSpacing="0" cellPadding="0" width="100%" border="0" style="BORDER-RIGHT: lightsteelblue 1px solid; BORDER-TOP: lightsteelblue 1px solid; BORDER-LEFT: lightsteelblue 1px solid; BORDER-BOTTOM: lightsteelblue 1px solid">
								<TR>
									<TD></TD>
									<TD></TD>
								</TR>
								<TR>
									<TD>BP Id</TD>
									<TD>&nbsp;<INPUT class="InputText" id="txtBpId" style="WIDTH: 72px; HEIGHT: 20px" readOnly type="text" maxLength="8" size="6" name="Text1" runat="server" Width="138px" Height="20px">&nbsp;<INPUT class="InputText" id="txtBpName" style="WIDTH: 189px; HEIGHT: 20px" readOnly type="text" maxLength="8" size="26" name="Text1" runat="server" Width="138px" Height="20px"></TD>
								</TR>
								<TR>
									<TD>Role</TD>
									<TD>&nbsp;<INPUT class="InputText" id="txtRole" style="WIDTH: 136px; HEIGHT: 20px" readOnly type="text" size="17" name="Text2" runat="server" Width="138px" Height="20px"></TD>
								</TR>
								<TR>
									<TD>Status</TD>
									<TD>&nbsp;<INPUT class="InputText" id="txtStatus" style="WIDTH: 136px; HEIGHT: 20px" readOnly type="text" maxLength="8" size="17" name="Text1" runat="server" Width="138px" Height="20px"></TD>
								</TR>
								<TR>
									<TD colSpan="2">CM Details</TD>
								</TR>
								<TR>
									<TD>CC Id</TD>
									<TD>&nbsp;<INPUT class="InputText" id="txtCcId" style="WIDTH: 72px; HEIGHT: 20px" readOnly type="text" maxLength="8" size="6" name="Text1" runat="server" Width="138px" Height="20px">&nbsp;<INPUT class="InputText" id="txtCCName" style="WIDTH: 192px; HEIGHT: 20px" readOnly type="text" maxLength="8" size="26" name="Text1" runat="server" Width="138px" Height="20px"></TD>
								</TR>
								<TR>
									<TD>DP Id</TD>
									<TD>&nbsp;<INPUT class="InputText" id="txtDpId" style="WIDTH: 72px; HEIGHT: 20px" readOnly type="text" maxLength="8" size="6" name="Text1" runat="server" Width="138px" Height="20px">&nbsp;<INPUT class="InputText" id="txtDpName" style="WIDTH: 192px; HEIGHT: 20px" readOnly type="text" maxLength="8" size="26" name="Text1" runat="server" Width="138px" Height="20px"></TD>
								</TR>
								<TR>
									<TD>CC-CM Id</TD>
									<TD>&nbsp;<INPUT class="InputText" id="txtCcCmId" style="WIDTH: 72px; HEIGHT: 20px" readOnly type="text" maxLength="8" size="6" name="Text1" runat="server" Width="138px" Height="20px"></TD>
								</TR>
								<TR>
									<TD>Address 1</TD>
									<TD>&nbsp;<INPUT class="InputText" id="txtAddress1" style="WIDTH: 264px; HEIGHT: 20px" readOnly type="text" maxLength="8" size="38" name="Text1" runat="server" Width="138px" Height="20px"></TD>
								</TR>
								<TR>
									<TD>Address 2</TD>
									<TD>&nbsp;<INPUT class="InputText" id="txtAddress2" style="WIDTH: 264px; HEIGHT: 20px" readOnly type="text" maxLength="8" size="38" name="Text1" runat="server" Width="138px" Height="20px"></TD>
								</TR>
								<TR>
									<TD>Address 3</TD>
									<TD>&nbsp;<INPUT class="InputText" id="txtAddress3" style="WIDTH: 264px; HEIGHT: 20px" readOnly type="text" maxLength="8" size="38" name="Text1" runat="server" Width="138px" Height="20px"></TD>
								</TR>
								<TR>
									<TD>Pin
									</TD>
									<TD>&nbsp;<INPUT class="InputText" id="txtPin" style="WIDTH: 144px; HEIGHT: 20px" readOnly type="text" maxLength="8" size="18" name="Text1" runat="server" Width="138px" Height="20px"></TD>
								</TR>
								<TR>
									<TD>Phone No.</TD>
									<TD>&nbsp;<INPUT class="InputText" id="txtPhone" style="WIDTH: 264px; HEIGHT: 20px" readOnly type="text" maxLength="8" size="38" name="Text1" runat="server" Width="138px" Height="20px"></TD>
								</TR>
								<TR>
									<TD>Fax</TD>
									<TD>&nbsp;<INPUT class="InputText" id="txtFax" style="WIDTH: 264px; HEIGHT: 20px" readOnly type="text" maxLength="8" size="38" name="Text1" runat="server" Width="138px" Height="20px"></TD>
								</TR>
							</TABLE>
						</TD>
						<TD vAlign="top">
							<TABLE id="Table1" style="BORDER-RIGHT: lightsteelblue 1px solid; BORDER-TOP: lightsteelblue 1px solid; BORDER-LEFT: lightsteelblue 1px solid; WIDTH: 100%; BORDER-BOTTOM: lightsteelblue 1px solid; HEIGHT: 52px" cellSpacing="1" cellPadding="1" width="488" border="1">
								<TR>
									<TD>BP ID</TD>
									<TD><input class="InputText" onkeypress="eventHandler('ISIN_FILTER')" id="txtSearchBPId" style="HEIGHT: 20px" type="text" maxLength="8" name="txtSearchBPId" runat="server" Width="138px" Height="20px">&nbsp;</TD>
									<TD>Name <INPUT class="InputText" id="txtSearchBPName" type="text" name="txtSearchBPName" runat="server" style="WIDTH: 136px; HEIGHT: 20px" maxLength="30" size="17"></TD>
								</TR>
								<TR>
									<TD>
										Status</TD>
									<TD>
										<SELECT id="lstBpStatus" style="WIDTH: 118px" tabIndex="12" name="lstOccupation" runat="server">
											<OPTION value="" selected></OPTION>
										</SELECT></TD>
									<TD>Role &nbsp;<SELECT id="lstBpRole" style="WIDTH: 146px" name="Select1" runat="server"></SELECT></TD>
								</TR>
								<TR>
									<TD align="right" colSpan="3">
										<INPUT class="inputbutton" id="cmdSearchBoClient" style="WIDTH: 80px; HEIGHT: 20px" type="submit" value="Search" runat="server" accessKey="e">&nbsp;
										<INPUT class="inputButton" id="cmdClear" style="WIDTH: 90px; HEIGHT: 20px" onclick="cmdClear_onclick()" type="button" value="Clear" name="cmdClear" CssClass="inputButton" Height="20px" Width="90px" Text="Clear" accessKey="c"></TD>
								</TR>
								<TR>
									<TD colSpan="4"><asp:button id="cmdFirst" runat="server" CssClass="InputButton" Text="<<" Height="20px" Width="20px" accessKey="["></asp:button><asp:button id="cmdPrev" runat="server" CssClass="InputButton" Width="20px" Text="<" Height="20px" accessKey=","></asp:button>&nbsp;Page&nbsp;
										<asp:label id="currentpg" runat="server" Width="16px">1</asp:label>&nbsp;&nbsp; 
										of&nbsp;
										<asp:label id="TotalPg" runat="server" Width="19px">1</asp:label>&nbsp;&nbsp;
										<asp:button id="cmdNext" runat="server" CssClass="InputButton" Width="20px" Text=">" Height="20px" accessKey="."></asp:button><asp:button id="cmdLast" runat="server" CssClass="InputButton" Text=">>" Height="20px" Width="20px" accessKey="]"></asp:button></TD>
								</TR>
								<TR>
									<TD colSpan="4"><asp:xml id="XmlBPDetails" runat="server" TransformSource="css/View_BP_Master.xslt"></asp:xml></TD>
								</TR>
							</TABLE>
						</TD>
					</TR>
				</TABLE>
			</form>
		</DIV>
	</body>
</HTML>
