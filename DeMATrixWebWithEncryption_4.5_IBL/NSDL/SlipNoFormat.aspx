<%@ Page language="c#" Codebehind="SlipNoFormat.aspx.cs" AutoEventWireup="false" Inherits="xmltestbsb.WebForm2" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>WebForm2</title>
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
	</HEAD>
	<body language="javascript" onload="InitializeMenuArea();">
		<DIV style="Z-INDEX: 1; LEFT: 50px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 10px">
			<table width="90%" align="center">
				<tr>
					<td>
						<form id="WebForm2" method="post" runat="server">
							<TABLE id="pnlCommand" style="HEIGHT: 19px" cellSpacing="1" cellPadding="1" width="100%" border="0">
								<TR>
									<TD style="WIDTH: 122px" colSpan="3">
										<asp:label id="lblTitle" runat="server" Width="413px" Height="20px" CssClass="pagetitle" Font-Bold="True" Font-Size="X-Small">Slip Book Configurations</asp:label></TD>
								</TR>
								<TR>
									<TD style="WIDTH: 122px" colSpan="3">
										<asp:Label id="lblMessage" runat="server" Width="464px" ForeColor="Red"></asp:Label></TD>
								</TR>
								<TR>
									<TD style="WIDTH: 122px"><asp:button id="cmdNewSlip" runat="server" CausesValidation="False" CssClass="Inputbutton" Text="New Slip No Format" Width="160px" Height="20px"></asp:button></TD>
									<TD style="WIDTH: 187px"><asp:button id="cmdEditSlip" runat="server" CausesValidation="False" CssClass="Inputbutton" Text="Modify/ View Slip No Format" Width="170px" Height="20px"></asp:button></TD>
									<TD><asp:button id="cmdSlipBooklvl" runat="server" CausesValidation="False" CssClass="Inputbutton" Text="Safety Level Configuration" Width="170px" Height="20px"></asp:button></TD>
								</TR>
							</TABLE>
							<TABLE id="pnlcreateSlipNoFormat" cellSpacing="1" cellPadding="1" width="100%" runat="server">
								<TR>
									<TD>
										<P><asp:datagrid id="DGNewSlipNoFormat" runat="server" Width="100%" ShowFooter="True" AutoGenerateColumns="False" Height="178px" BorderColor="#999999" BorderStyle="None" BorderWidth="1px" BackColor="White" CellPadding="3">
												<SelectedItemStyle Font-Bold="True" ForeColor="White" BackColor="#008A8C"></SelectedItemStyle>
												<ItemStyle ForeColor="Black" BackColor="#AABBCC"></ItemStyle>
												<HeaderStyle Font-Bold="True" ForeColor="Black" BackColor="Silver"></HeaderStyle>
												<FooterStyle ForeColor="Black" BackColor="#CCCCCC"></FooterStyle>
												<Columns>
													<asp:BoundColumn Visible="False" DataField="INST_CODE" ReadOnly="True" HeaderText="Inst Code"></asp:BoundColumn>
													<asp:BoundColumn DataField="description" HeaderText="Instruction Type">
														<HeaderStyle Width="50%"></HeaderStyle>
													</asp:BoundColumn>
													<asp:TemplateColumn>
														<HeaderStyle Width="25%"></HeaderStyle>
														<HeaderTemplate>
															Series Part Length
														</HeaderTemplate>
														<ItemTemplate>
															<asp:TextBox Height="20px" ID="SeriesLength" Runat="server" Columns="7" CssClass="InputText"></asp:TextBox>
														</ItemTemplate>
													</asp:TemplateColumn>
													<asp:TemplateColumn>
														<HeaderStyle Width="25%"></HeaderStyle>
														<HeaderTemplate>
															Number Part Length
														</HeaderTemplate>
														<ItemTemplate>
															<asp:TextBox Height="20px" ID="NumberLength" Runat="server" Columns="7" CssClass="InputText"></asp:TextBox>
														</ItemTemplate>
													</asp:TemplateColumn>
												</Columns>
												<PagerStyle HorizontalAlign="Center" ForeColor="Black" BackColor="#999999" Mode="NumericPages"></PagerStyle>
											</asp:datagrid></P>
									</TD>
								</TR>
								<TR>
									<TD align="right"><asp:button id="cmdCreateSlipNoFormat" runat="server" CssClass="InputButton" Text="Create" Width="50px" Height="20px"></asp:button></TD>
								</TR>
								<TR>
									<TD align="left"><asp:label id="lblNewSlipErr" runat="server" Width="58px"></asp:label></TD>
								</TR>
							</TABLE>
							<TABLE id="pnlEditSlipNoFormat" style="HEIGHT: 154px" cellSpacing="1" cellPadding="1" width="100%" border="0" runat="server">
								<TR>
									<TD vAlign="top"><STRONG>View Instructions By&nbsp; Type&nbsp; :</STRONG> &nbsp;
										<asp:dropdownlist id="ddlInstType" runat="server" Width="160px" AutoPostBack="True" Height="20px"></asp:dropdownlist></TD>
								</TR>
								<TR>
									<TD>
										<P><asp:datagrid id="DGSlipNoFormat" runat="server" Width="70%" AutoGenerateColumns="False" Height="95px" BorderStyle="Solid" BorderWidth="1px" BackColor="White" CellPadding="0" DataKeyField="SLIP_NO_FORMAT_ID">
												<SelectedItemStyle Font-Bold="True" ForeColor="White" BackColor="#008A8C"></SelectedItemStyle>
												<ItemStyle BorderWidth="1px" ForeColor="Black" BorderStyle="Solid" BackColor="#AABBCC"></ItemStyle>
												<HeaderStyle Font-Bold="True" Wrap="False" ForeColor="Black" BackColor="Silver"></HeaderStyle>
												<FooterStyle Wrap="False" ForeColor="Black" BackColor="#CCCCCC"></FooterStyle>
												<Columns>
													<asp:BoundColumn DataField="SLIP_NO_FORMAT_ID" ReadOnly="True" HeaderText="Slip No Format ID"></asp:BoundColumn>
													<asp:BoundColumn DataField="SERIES_PART_LEN" HeaderText="Series Part Length"></asp:BoundColumn>
													<asp:BoundColumn DataField="TOTAL_LEN" HeaderText="Total Length"></asp:BoundColumn>
													<asp:EditCommandColumn ButtonType="PushButton" UpdateText="Update" CancelText="Cancel" EditText="Edit">
														<ItemStyle CssClass="InputButton"></ItemStyle>
													</asp:EditCommandColumn>
												</Columns>
												<PagerStyle HorizontalAlign="Center" ForeColor="Black" BackColor="#999999" Wrap="False" Mode="NumericPages"></PagerStyle>
											</asp:datagrid></P>
									</TD>
								</TR>
								<TR>
									<TD><asp:label id="lblEditSlipErr" runat="server" Width="367px"></asp:label></TD>
								</TR>
							</TABLE>
							<TABLE id="pnlSlipBooklvlcfg" style="HEIGHT: 149px" cellSpacing="1" cellPadding="1" width="100%" border="0" runat="server">
								<TR>
									<TD></TD>
								</TR>
								<TR>
									<TD>
										<asp:datagrid id="DGSlipBookLvlCfg" runat="server" Width="100%" CellPadding="3" BackColor="White" BorderWidth="1px" BorderStyle="None" BorderColor="#999999" AutoGenerateColumns="False" DataKeyField="INST_CODE">
											<SelectedItemStyle Font-Bold="True" ForeColor="White" BackColor="#008A8C"></SelectedItemStyle>
											<ItemStyle BorderWidth="1px" ForeColor="Black" BorderStyle="Solid" BackColor="#AABBCC"></ItemStyle>
											<HeaderStyle Font-Bold="True" ForeColor="Black" BackColor="Silver"></HeaderStyle>
											<FooterStyle ForeColor="Black" BackColor="#CCCCCC"></FooterStyle>
											<Columns>
												<asp:BoundColumn Visible="False" DataField="INST_CODE" ReadOnly="True" HeaderText="INST CODE"></asp:BoundColumn>
												<asp:BoundColumn DataField="DESCRIPTION" ReadOnly="True" HeaderText="Instruction Type"></asp:BoundColumn>
												<asp:BoundColumn DataField="REORDER_LEVEL" HeaderText="Reorder Level"></asp:BoundColumn>
												<asp:BoundColumn DataField="SAFETY_LEVEL" HeaderText="Safety Level"></asp:BoundColumn>
												<asp:BoundColumn DataField="LAST_MODIFIED_ON" ReadOnly="True" HeaderText="Last Modified On"></asp:BoundColumn>
												<asp:EditCommandColumn ButtonType="PushButton" UpdateText="Update" CancelText="Cancel" EditText="Edit"></asp:EditCommandColumn>
											</Columns>
											<PagerStyle HorizontalAlign="Center" ForeColor="Black" BackColor="#999999" Mode="NumericPages"></PagerStyle>
										</asp:datagrid></TD>
								</TR>
								<TR>
									<TD>
										<asp:label id="lblBookLvlErr" runat="server" Width="385px"></asp:label></TD>
								</TR>
							</TABLE>
						</form>
					</td>
				</tr>
			</table>
		</DIV>
	</body>
</HTML>
