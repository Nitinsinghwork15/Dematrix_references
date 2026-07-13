<%@ Page language="c#" Codebehind="Courier_master.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.Courier_Master" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>View_Courier_master</title>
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
	</HEAD>
	<body onload="InitializeMenuArea()">
		<DIV style="Z-INDEX: 1; LEFT: 40px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 5px">
			<form id="View_Courier_master" method="post" runat="server">
				<TABLE id="MainPanel" cellSpacing="0" cellPadding="0" width="100%" border="0">
					<TR>
						<TD colSpan="2"><asp:label id="lblTitle" runat="server" Font-Bold="True" Font-Size="X-Small" CssClass="pagetitle" Width="328px" Height="20px">Courier Master</asp:label></TD>
					</TR>
					<TR>
						<TD colSpan="2"><asp:label id="lblMessage" runat="server" WIDTH="526px" ForeColor="Red"></asp:label></TD>
					</TR>
					<TR>
						<TD vAlign="top">
							<TABLE id="Table2" cellSpacing="0" cellPadding="0" width="100%" border="0">
								<TR>
									<TD></TD>
									<TD></TD>
								</TR>
								<TR>
									<TD>Courier&nbsp;Id</TD>
									<TD><INPUT class="InputText" id="txtCourierId" style="WIDTH: 72px; HEIGHT: 20px" readOnly type="text" maxLength="8" size="6" name="Text1" runat="server" Width="138px" Height="20px">&nbsp;</TD>
								</TR>
								<TR>
									<TD>Name</TD>
									<TD>
										<INPUT class="InputText" id="txtCourierName" style="WIDTH: 189px; HEIGHT: 20px" readOnly type="text" maxLength="8" size="26" name="Text1" runat="server" Height="20px" Width="138px"></TD>
								</TR>
								<TR>
									<TD>Address 1</TD>
									<TD><INPUT class="InputText" id="txtAddress1" style="WIDTH: 264px; HEIGHT: 20px" readOnly type="text" maxLength="8" size="38" name="Text1" runat="server" Width="138px" Height="20px"></TD>
								</TR>
								<TR>
									<TD>Address 2</TD>
									<TD><INPUT class="InputText" id="txtAddress2" style="WIDTH: 264px; HEIGHT: 20px" readOnly type="text" maxLength="8" size="38" name="Text1" runat="server" Width="138px" Height="20px"></TD>
								</TR>
								<TR>
									<TD>Address 3</TD>
									<TD><INPUT class="InputText" id="txtAddress3" style="WIDTH: 264px; HEIGHT: 20px" readOnly type="text" maxLength="8" size="38" name="Text1" runat="server" Width="138px" Height="20px"></TD>
								</TR>
								<TR>
									<TD>Pin
									</TD>
									<TD><INPUT class="InputText" id="txtPin" style="WIDTH: 144px; HEIGHT: 20px" readOnly type="text" maxLength="8" size="18" name="Text1" runat="server" Width="138px" Height="20px"></TD>
								</TR>
								<TR>
									<TD>Phone No.</TD>
									<TD><INPUT class="InputText" id="txtPhone" style="WIDTH: 264px; HEIGHT: 20px" readOnly type="text" maxLength="8" size="38" name="Text1" runat="server" Width="138px" Height="20px"></TD>
								</TR>
								<TR>
									<TD>Fax</TD>
									<TD><INPUT class="InputText" id="txtFax" style="WIDTH: 264px; HEIGHT: 20px" readOnly type="text" maxLength="8" size="38" name="Text1" runat="server" Width="138px" Height="20px"></TD>
								</TR>
								<TR>
									<TD>Remarks</TD>
									<TD>
										<INPUT class="InputText" id="txtRemarks" style="WIDTH: 264px; HEIGHT: 20px" readOnly type="text" maxLength="8" size="38" name="Text1" runat="server" Height="20px" Width="138px"></TD>
								</TR>
								<TR>
									<TD></TD>
									<TD style="WIDTH: 80px; HEIGHT: 20px" align="right">
										<INPUT class="inputbutton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" type="submit" value="Clear" name="Submit1">
										<INPUT class="inputbutton" id="cmdSave" style="WIDTH: 80px; HEIGHT: 20px" type="submit" value="Save" runat="server">
										<INPUT class="inputbutton" id="cmdUpdate" style="WIDTH: 80px; HEIGHT: 20px" type="submit" value="Update" name="Submit1" runat="server"></TD>
								</TR>
							</TABLE>
						</TD>
						<TD vAlign="top">
							<TABLE id="Table1" style="WIDTH: 100%; HEIGHT: 52px" cellSpacing="1" cellPadding="1" width="488" border="1">
								<TR>
									<TD></TD>
									<TD></TD>
									<TD align="right"></TD>
								</TR>
								<TR>
									<TD colSpan="4"><asp:xml id="XmlCouerierDetails" runat="server" TransformSource="css/Couerier_Master.xslt"></asp:xml></TD>
								</TR>
							</TABLE>
						</TD>
					</TR>
				</TABLE>
			</form>
		</DIV>
	</body>
</HTML>
