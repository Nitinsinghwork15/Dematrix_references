<%@ Page language="c#" Codebehind="LocationManagement.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.LocationManagement" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>LocationManagement</title>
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
										<P><asp:button id="cmdNew" runat="server" CssClass="Inputbutton" Width="80px" Text="Add Location"
												CausesValidation="False" Height="20px" accessKey="N"></asp:button></P>
									</TD>
									<TD><asp:button id="cmdEdit" runat="server" CssClass="Inputbutton" Width="90px" Text="Modify" CausesValidation="False"
											Height="20px" accessKey="M"></asp:button></TD>
									<TD><asp:button id="cmdDelete" runat="server" CssClass="Inputbutton" Width="90px" Text="Delete "
											CausesValidation="False" Height="20px" accessKey="D"></asp:button></TD>
									<TD><asp:button id="cmdLocationRights" runat="server" CssClass="Inputbutton" Width="90px" Text="Users "
											CausesValidation="False" Height="20px"></asp:button></TD>
								</TR>
							</TABLE>
							<TABLE id="pnlSelectedLocation" cellSpacing="1" cellPadding="1" width="100%" border="0"
								runat="server">
								<TR>
									<TD width="15%" colSpan="2"><FONT color="#000099">Location Id </FONT>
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
													<TD style="HEIGHT: 22px"><FONT color="#000099"> Id&nbsp;<BR>
														</FONT>
													</TD>
													<TD style="WIDTH: 183px; COLOR: red; HEIGHT: 22px" colSpan="2"><asp:textbox id="txtLocationID" runat="server" CssClass="InputText" Width="170px" Height="20px"
															MaxLength="6"></asp:textbox>&nbsp;*<FONT color="#000099"></FONT></TD>
													<TD style="HEIGHT: 23px"><FONT color="#000099">
															<P><asp:requiredfieldvalidator id="RequiredFieldValidator1" runat="server" Height="6px" ControlToValidate="txtLocationid"
																	ErrorMessage="ID required"></asp:requiredfieldvalidator>
																<asp:regularexpressionvalidator id="Regularexpressionvalidator4" runat="server" Width="94px" Height="6px" ErrorMessage="Id must be numeric and 6 digits"
																	ControlToValidate="txtLocationID" ValidationExpression="\d{6}"></asp:regularexpressionvalidator></P>
														</FONT>
													</TD>
												</TR>
												<TR>
													<TD style="HEIGHT: 20px"><FONT color="#000099"> Name&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</FONT></TD>
													<TD style="WIDTH: 183px; COLOR: red; HEIGHT: 20px" colSpan="2"><asp:textbox id="txtLocationName" runat="server" CssClass="inputText" Width="170px" Height="19px"
															MaxLength="50"></asp:textbox>&nbsp;*</TD>
													<TD style="HEIGHT: 20px">
														<asp:requiredfieldvalidator id="RequiredFieldValidator2" runat="server" ErrorMessage="Location Name Required."
															ControlToValidate="txtLocationName"></asp:requiredfieldvalidator></TD>
												</TR>
												<TR>
													<TD style="HEIGHT: 2px"><FONT color="#000099">Address 1</FONT></TD>
													<TD style="WIDTH: 183px; HEIGHT: 2px" colSpan="2"><asp:textbox id="txtAddress1" runat="server" CssClass="InputText" Width="170px" Height="20" MaxLength="120"></asp:textbox></TD>
													<TD style="HEIGHT: 2px"><FONT color="#000099"></FONT></TD>
												</TR>
												<TR>
													<TD><FONT color="#000099"><FONT color="#000099">Address 2</FONT></FONT></TD>
													<TD style="WIDTH: 183px" colSpan="2"><FONT color="#000099"><asp:textbox id="txtAddress2" runat="server" CssClass="InputText" Width="170px" Height="20px"
																MaxLength="120"></asp:textbox></FONT></TD>
													<TD><FONT color="#000099"><FONT color="#000099"></FONT></FONT></TD>
												</TR>
												<TR>
													<TD><FONT color="#000099"><FONT color="#000099"><FONT color="#000099"><FONT color="#000099"><FONT color="#000099">Address 
																			3</FONT></FONT></FONT></FONT></FONT></TD>
													<TD style="WIDTH: 186px" colSpan="2"><FONT color="#000099"><asp:textbox id="txtAddress3" runat="server" CssClass="InputText" Width="170px" Height="20" MaxLength="120"></asp:textbox></FONT></TD>
													<TD><FONT color="#000099"><FONT color="#000099"></FONT></FONT></TD>
												</TR>
												<TR>
													<TD><FONT color="#000099">City</FONT></TD>
													<TD><asp:textbox id="txtCity" runat="server" CssClass="InputText" Width="100px" Height="20px" MaxLength="50"></asp:textbox></TD>
													<TD style="WIDTH: 70px" colSpan="2"><FONT color="#000099"></FONT>
													</TD>
												</TR>
												<TR>
													<TD><FONT color="#000099"><FONT color="#000099"><FONT color="#000099"><FONT color="#000099"><FONT color="#000099"><FONT color="#000099">PIN</FONT></FONT></FONT></FONT></FONT></FONT></TD>
													<TD><asp:textbox id="txtPIN" runat="server" CssClass="InputText" Width="100px" Height="20px" MaxLength="50"
															EnableViewState="False"></asp:textbox></TD>
													<TD style="WIDTH: 70px"><FONT color="#000099"><FONT color="#000099"><FONT color="#000099"><FONT color="#000099"><FONT color="#000099">&nbsp;E-Mail 
																			Id&nbsp;1</FONT></FONT></FONT></FONT></FONT></TD>
													<TD><asp:textbox id="txtemail1" runat="server" CssClass="InputText" Width="100px" Height="20px" MaxLength="50"></asp:textbox></TD>
												</TR>
												<TR>
													<TD><FONT color="#000099"><FONT color="#000099"><FONT color="#000099"><FONT color="#000099"><FONT color="#000099"><FONT color="#000099"><FONT color="#000099"><FONT color="#000099"><FONT color="#000099"><FONT color="#000099"><FONT color="#000099">State&nbsp;</FONT></FONT></FONT></FONT></FONT>&nbsp;
																			</FONT></FONT></FONT></FONT></FONT></FONT>
													</TD>
													<TD><asp:textbox id="txtState" runat="server" CssClass="InputText" Width="100px" Height="20" MaxLength="50"></asp:textbox></TD>
													<TD style="WIDTH: 70px"><FONT color="#000099"><FONT color="#000099">&nbsp;E-Mail Id 2</FONT></FONT></TD>
													<TD><asp:textbox id="txtemail2" runat="server" CssClass="InputText" Width="100px" Height="20px" MaxLength="50"></asp:textbox></TD>
												</TR>
												<TR>
													<TD style="HEIGHT: 22px"><FONT color="#000099"><FONT color="#000099"><FONT color="#000099"><FONT color="#000099"><FONT color="#000099"><FONT color="#000099"><FONT color="#000099"><FONT color="#000099">Phone</FONT></FONT></FONT></FONT></FONT></FONT></FONT></FONT></TD>
													<TD style="HEIGHT: 22px"><FONT color="#000099"><asp:textbox id="txtContactNumber" runat="server" CssClass="InputText" Width="104px" Height="20px"
																MaxLength="50"></asp:textbox></FONT></TD>
													<TD style="WIDTH: 70px; HEIGHT: 22px"><FONT color="#000099"><FONT color="#000099"><FONT color="#000099"><FONT color="#000099"><FONT color="#000099"><FONT color="#000099">&nbsp;E-Mail 
																				Id 3</FONT></FONT></FONT></FONT></FONT></FONT></TD>
													<TD style="HEIGHT: 22px"><FONT color="#000099"><asp:textbox id="txtemail3" runat="server" CssClass="InputText" Width="100px" Height="20px" MaxLength="50"></asp:textbox></FONT></TD>
												</TR>
												<TR>
													<TD style="HEIGHT: 22px"><FONT color="#000099"><FONT color="#000099">FAX</FONT></FONT></TD>
													<TD style="HEIGHT: 22px"><asp:textbox id="txtfax" runat="server" CssClass="InputText" Width="104px" Height="20px" MaxLength="50"></asp:textbox></TD>
													<TD style="WIDTH: 70px; HEIGHT: 22px"><FONT color="#000099">View Only</FONT></TD>
													<TD style="HEIGHT: 22px">
														<INPUT id="ChkViewOnly" type="checkbox" name="ChkViewOnly" runat="server">
													</TD>
												</TR>
												<TR>
													<TD style="WIDTH: 299px" colSpan="3"><FONT color="#000099"><asp:regularexpressionvalidator id="RegularExpressionValidator1" runat="server" Width="128px" ControlToValidate="txtemail1"
																ErrorMessage="Invalid Email Id 1" ValidationExpression="\w+([-+.]\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*"></asp:regularexpressionvalidator><br>
															<asp:regularexpressionvalidator id="Regularexpressionvalidator2" runat="server" Width="128px" ControlToValidate="txtemail2"
																ErrorMessage="Invalid Email Id 2" ValidationExpression="\w+([-+.]\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*"></asp:regularexpressionvalidator><br>
															<asp:regularexpressionvalidator id="Regularexpressionvalidator3" runat="server" Width="128px" ControlToValidate="txtemail3"
																ErrorMessage="Invalid Email Id 3" ValidationExpression="\w+([-+.]\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*"></asp:regularexpressionvalidator></FONT></TD>
													<TD vAlign="bottom" align="right"><asp:button id="cmdSaveLocation" runat="server" CssClass="inputButton" Width="80px" Text="Save"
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
									<TD><FONT color="#000099">Delete Location</FONT></TD>
									<TD></TD>
								</TR>
								<TR>
									<TD style="HEIGHT: 16px"><asp:textbox id="lbldelLocationId" runat="server" CssClass="inputtext" Width="160px" Height="20px"
											MaxLength="15" ReadOnly="True"></asp:textbox><asp:requiredfieldvalidator id="LocIdValidator" runat="server" Width="135px" Height="13px" ControlToValidate="lbldelLocationId"
											ErrorMessage="Location id not selected"></asp:requiredfieldvalidator></TD>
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
										<asp:button id="cmdDeleteRole" accessKey="D" tabIndex="1" runat="server" Width="80px" CssClass="InputButton"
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
												<TD colSpan="3"><FONT color="#000099"><STRONG><FONT color="#000000">Location Name</FONT></STRONG>
													</FONT>
													<asp:textbox id="txtSearchLocationName" runat="server" Width="120px" CssClass="inputText" Height="20px"
														MaxLength="15"></asp:textbox><FONT color="#000099">
														<asp:button id="cmdSearchUser" runat="server" Width="80px" CssClass="InputButton" Height="20px"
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
													<asp:datagrid id=DGLocations runat="server" Font-Size="XX-Small" ForeColor="Black" width="278px" DataSource="<%# oDVLocation %>" OnItemCommand="DataGrid_ItemCommand" DataKeyField="LOCATION_ID" AutoGenerateColumns="False" PageSize="20" AllowPaging="True" OnPageIndexChanged="DGLocations_PageIndexChanged">
														<SelectedItemStyle BackColor="LightGray"></SelectedItemStyle>
														<ItemStyle BackColor="#AABBCC"></ItemStyle>
														<HeaderStyle BackColor="Silver"></HeaderStyle>
														<Columns>
															<asp:ButtonColumn DataTextField="LOCATION_ID" HeaderText="LOCATION ID" CommandName="select"></asp:ButtonColumn>
															<asp:BoundColumn DataField="NAME" HeaderText="NAME"></asp:BoundColumn>
															<asp:BoundColumn DataField="IS_VIEWONLY" HeaderText="IS_VIEWONLY" Visible="False"></asp:BoundColumn>
														</Columns>
														<PagerStyle NextPageText="Next&amp;gt;" PrevPageText="&amp;lt;Previous "></PagerStyle>
													</asp:datagrid></TD>
											</TR>
											<TR>
												<TD>
													<INPUT id="SelectedItem" style="WIDTH: 70px; HEIGHT: 19px" type="hidden" size="6" runat="server">
													<INPUT id="SelectedPanel" style="WIDTH: 94px; HEIGHT: 19px" type="hidden" size="10" runat="server">
													<INPUT id="hdnIsViewOnly" style="WIDTH: 70px; HEIGHT: 19px" type="hidden" size="6" runat="server" NAME="hdnIsViewOnly">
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
