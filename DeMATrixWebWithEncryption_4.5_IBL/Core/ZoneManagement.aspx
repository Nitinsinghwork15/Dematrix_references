<%@ Page language="c#" Codebehind="ZoneManagement.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.ZoneManagement" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>ZoneManagement</title>
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/Masking.js"></SCRIPT>
	</HEAD>
	<body onload="InitializeMenuArea();addhandlers(document.all)" topmargin="0">
		<DIV style="Z-INDEX: 1; LEFT: 50px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 0px"
			DESIGNTIMEDRAGDROP="1141">
			<FORM id="Form1" runat="server">
				<table width="100%" align="center">
					<TR>
						<TD vAlign="top" width="70%"><asp:label id="lblTitle" runat="server" CssClass="pagetitle" Font-Size="X-Small" Font-Bold="True"
								Width="413px">Label</asp:label></TD>
						<TD vAlign="top" width="30%"></TD>
					</TR>
					<tr>
						<td vAlign="top" width="70%">
							<TABLE id="Table1" cellSpacing="1" cellPadding="1" width="95%" border="0">
								<TR>
									<TD><asp:label id="lblMessage" runat="server" CssClass="LabelError" Width="429px"></asp:label></TD>
								</TR>
							</TABLE>
							<TABLE id="pnlCommand" cellSpacing="0" cellPadding="0" border="0">
								<TR>
									<TD>
										<P><asp:button id="cmdNew" runat="server" CssClass="Inputbutton" Width="80px" Text="Add Zone" CausesValidation="False"
												Height="20px" accessKey="N"></asp:button></P>
									</TD>
									<TD>&nbsp;<asp:button id="cmdEdit" runat="server" CssClass="Inputbutton" Width="90px" Text="Modify" CausesValidation="False"
											Height="20px" accessKey="M"></asp:button></TD>
									<TD>&nbsp;<asp:button id="cmdDelete" runat="server" CssClass="Inputbutton" Width="90px" Text="Delete "
											CausesValidation="False" Height="20px" accessKey="D"></asp:button></TD>
									<TD>&nbsp;<asp:button id="cmdLocationRights" runat="server" CssClass="Inputbutton" Width="90px" Text="Users "
											CausesValidation="False" Height="20px"></asp:button></TD>
								</TR>
							</TABLE>
							<TABLE id="pnlSelectedLocation" cellSpacing="1" cellPadding="1" width="100%" border="0"
								runat="server">
								<TR>
									<TD width="15%" colSpan="2"><FONT color="#000099">Zone ID </FONT>
										<asp:label id="lbllocid" runat="server" Width="62px" ForeColor="Black"></asp:label>
										<INPUT id="hdnLastModifiedDate" style="WIDTH: 17px; HEIGHT: 8px" type="hidden" size="1"
											name="hdnLastModifiedDate" runat="server"></TD>
									<TD width="15%" colSpan="2"></FONT><FONT color="#000099">Name </FONT>
										<asp:label id="lbllocname" runat="server" Width="123px" ForeColor="Black"></asp:label>&nbsp;&nbsp;</TD>
								</TR>
							</TABLE>
							<TABLE id="pnlAddModifyLocation" cellSpacing="0" cellPadding="0" width="100%" border="0"
								runat="server" style="BORDER-RIGHT: #000000 1px solid; BORDER-TOP: #000000 1px solid; BORDER-LEFT: #000000 1px solid; BORDER-BOTTOM: #000000 1px solid">
								<tbody>
									<tr>
										<td style="BORDER-RIGHT: #999999 1px solid; BORDER-TOP: #999999 1px solid; BORDER-LEFT: #999999 1px solid; BORDER-BOTTOM: #999999 1px solid">
											<table id="pnlUserDetails" cellSpacing="0" cellPadding="0" width="100%" style="BORDER-RIGHT: #000000 1px solid; BORDER-TOP: #000000 1px solid; BORDER-LEFT: #000000 1px solid; BORDER-BOTTOM: #000000 1px solid">
												<TR>
													<TD style="HEIGHT: 22px"><FONT color="#000099"> ID&nbsp;<BR>
														</FONT>
													</TD>
													<TD style="WIDTH: 183px; COLOR: red; HEIGHT: 22px" colSpan="2"><asp:textbox id="txtZoneID" runat="server" CssClass="InputText" Width="170px" Height="20px" MaxLength="20"></asp:textbox>&nbsp;*<FONT color="#000099"></FONT></TD>
													<TD style="HEIGHT: 23px"><FONT color="#000099">
															<P><asp:requiredfieldvalidator id="RequiredFieldValidator1" runat="server" Height="6px" ControlToValidate="txtZoneId"
																	ErrorMessage="ID required"></asp:requiredfieldvalidator>
																<asp:regularexpressionvalidator id="Regularexpressionvalidator4" runat="server" Width="94px" Height="6px" ErrorMessage="Invalid format"
																	ControlToValidate="txtZoneId" ValidationExpression="\w*"></asp:regularexpressionvalidator></P>
														</FONT>
													</TD>
												</TR>
												<TR>
													<TD style="HEIGHT: 20px"><FONT color="#000099"> Name&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</FONT></TD>
													<TD style="WIDTH: 183px; COLOR: red; HEIGHT: 20px" colSpan="2"><asp:textbox id="txtZoneName" runat="server" CssClass="inputText" Width="170px" Height="19px"
															MaxLength="100"></asp:textbox>&nbsp;*</TD>
													<TD style="HEIGHT: 20px">
														<asp:requiredfieldvalidator id="RequiredFieldValidator2" runat="server" ErrorMessage="Zone Name Required." ControlToValidate="txtZoneName"></asp:requiredfieldvalidator></TD>
												</TR>
												<TR>
													<TD style="HEIGHT: 2px"><FONT color="#000099"> Remark</FONT></TD>
													<TD style="WIDTH: 183px; HEIGHT: 2px" colSpan="2"><asp:textbox id="txtRemark" runat="server" CssClass="InputText" Width="448px" Height="20" MaxLength="255"></asp:textbox></TD>
													<TD style="HEIGHT: 2px"><FONT color="#000099"></FONT></TD>
												</TR>
												<TR>
													<TD style="WIDTH: 299px" colSpan="3"><FONT color="#000099"></FONT></TD>
													<TD vAlign="bottom" align="right"><asp:button id="cmdSaveLocation" runat="server" CssClass="inputButton" Width="90px" Text="Save"
															Height="20px" accessKey="S"></asp:button></TD>
												</TR>
											</table>
										</td>
									</tr>
								</tbody>
							</TABLE>
							<TABLE id="pnlUsers" cellSpacing="0" cellPadding="0" width="100%" border="0" runat="server">
								<tbody>
									<tr>
										<td style="BORDER-RIGHT: #999999 1px solid; BORDER-TOP: #999999 1px solid; BORDER-LEFT: #999999 1px solid; BORDER-BOTTOM: #999999 1px solid">
											<table width="100%" style="BORDER-RIGHT: #000000 1px solid; BORDER-TOP: #000000 1px solid; BORDER-LEFT: #000000 1px solid; BORDER-BOTTOM: #000000 1px solid">
												<TR>
													<TD><FONT color="#660099">Assign to User&nbsp;</FONT></TD>
													<TD></TD>
												</TR>
												<TR>
													<TD colSpan="2">
														<asp:CheckBox id="chkAllUsers" runat="server" Text="Select All Users" AutoPostBack="True"></asp:CheckBox>
														<asp:checkboxlist id=ChkLstUsers runat="server" ForeColor="Black" RepeatColumns="4" RepeatDirection="Horizontal" DataSource="<%# oDVUsers %>" width="100%">
														</asp:checkboxlist>
													</TD>
												</TR>
												<TR>
													<TD></TD>
													<TD align="right"><asp:button id="cmdSaveUsers" runat="server" CssClass="inputbutton" Width="90px" Text="Save"
															Height="20px" accessKey="S"></asp:button></TD>
												</TR>
											</table>
										</td>
									</tr>
								</tbody>
							</TABLE>
							<TABLE id="pnlDelLocation" borderColor="#000000" cellSpacing="0" cellPadding="1" width="100%"
								border="0" runat="server" style="BORDER-RIGHT: #000000 1px solid; BORDER-TOP: #000000 1px solid; BORDER-LEFT: #000000 1px solid; BORDER-BOTTOM: #000000 1px solid">
								<TR>
									<TD><FONT color="#000099">Delete Zone</FONT></TD>
									<TD></TD>
								</TR>
								<TR>
									<TD style="HEIGHT: 16px"><asp:textbox id="lbldelLocationId" runat="server" CssClass="inputtext" Width="160px" Height="20px"
											MaxLength="15" ReadOnly="True"></asp:textbox><asp:requiredfieldvalidator id="LocIdValidator" runat="server" Width="135px" Height="13px" ControlToValidate="lbldelLocationId"
											ErrorMessage="Zone id not selected"></asp:requiredfieldvalidator></TD>
									<TD style="HEIGHT: 16px"></TD>
								</TR>
								<TR>
									<TD colSpan="2">
										<P>
											<asp:label id="lbldelLocationName" runat="server" Width="160px" CssClass="inputtext" Height="20px"
												EnableViewState="False"></asp:label>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</P>
									</TD>
								</TR>
								<TR>
									<TD align="right" colSpan="2">
										<asp:button id="cmdDeleteRole" accessKey="D" tabIndex="1" runat="server" Width="90px" CssClass="InputButton"
											Height="20px" Text="OK" ForeColor="Black"></asp:button></TD>
								</TR>
							</TABLE>
						</td>
						<TD vAlign="top" width="30%">
							<TABLE id="pnlFilterLocation" width="100%" border="0" runat="server">
								<TR>
									<TD style="BORDER-RIGHT: #999999 1px solid; BORDER-TOP: #999999 1px solid; BORDER-LEFT: #999999 1px solid; BORDER-BOTTOM: #999999 1px solid">
										<TABLE width="100%">
											<TR>
												<TD colSpan="3"><FONT color="#000099"><STRONG><FONT color="#000000">Zones</FONT></STRONG>
													</FONT>
													<asp:textbox id="txtSearchLocationName" runat="server" Width="120px" CssClass="inputText" Height="20px"
														MaxLength="20"></asp:textbox><FONT color="#000099">
														<asp:button id="cmdSearchUser" runat="server" Width="90px" CssClass="InputButton" Height="20px"
															CausesValidation="False" Text="Search" accessKey="E"></asp:button></FONT></TD>
											</TR>
											<TR>
												<TD colSpan="3">
													<P>&nbsp;</P>
												</TD>
											</TR>
										</TABLE>
									</TD>
								</TR>
							</TABLE>
							<TABLE id="pnlSearchResult" cellSpacing="0" cellPadding="0" width="100%" border="0" runat="server">
								<TR>
									<TD style="BORDER-RIGHT: #999999 1px solid; BORDER-TOP: #999999 1px solid; BORDER-LEFT: #999999 1px solid; BORDER-BOTTOM: #999999 1px solid">
										<TABLE width="100%">
											<TR>
												<TD><FONT color="#660099">Search Result</FONT></TD>
											</TR>
											<TR>
												<TD>
													<asp:datagrid id=DGZones runat="server" Font-Size="XX-Small" ForeColor="Black" width="278px" DataSource="<%# oDVZones %>" OnItemCommand="DataGrid_ItemCommand" DataKeyField="ZONE_ID" AutoGenerateColumns="False" PageSize="20" AllowPaging="True" OnPageIndexChanged="DGZones_PageIndexChanged">
														<SelectedItemStyle BackColor="LightGray"></SelectedItemStyle>
														<ItemStyle BackColor="#AABBCC"></ItemStyle>
														<HeaderStyle BackColor="Silver"></HeaderStyle>
														<Columns>
															<asp:ButtonColumn DataTextField="ZONE_ID" HeaderText="ZONE ID" CommandName="select"></asp:ButtonColumn>
															<asp:BoundColumn DataField="ZONE_NAME" HeaderText="NAME"></asp:BoundColumn>
														</Columns>
														<PagerStyle NextPageText="Next&amp;gt;" PrevPageText="&amp;lt;Previous "></PagerStyle>
													</asp:datagrid></TD>
											</TR>
											<TR>
												<TD>
													<INPUT id="SelectedItem" style="WIDTH: 70px; HEIGHT: 19px" type="hidden" size="6" runat="server">
													<INPUT id="SelectedPanel" style="WIDTH: 94px; HEIGHT: 19px" type="hidden" size="10" runat="server">
												</TD>
											</TR>
										</TABLE>
									</TD>
								</TR>
							</TABLE>
						</TD>
					</tr>
					</TD></TR></table>
			</FORM>
		</DIV>
		<INPUT id="hdnHelpFileName" style="WIDTH: 18px; HEIGHT: 19px" type="hidden" size="1" value="Help/1033/ps_p10_A_ManageLocations.htm">
		<SCRIPT>
		</SCRIPT>
	</body>
</HTML>
