<%@ Page language="c#" Codebehind="OperationManagement.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.Core.OperationManagement" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>OperationManagement</title>
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
	</HEAD>
	<body language="javascript" class="BodyColoured" MS_POSITIONING="GridLayout">
		<form id="OperationManagement" method="post" runat="server">
			<asp:button id="addOperation" style="Z-INDEX: 101; LEFT: 137px; POSITION: absolute; TOP: 130px" accessKey="R" tabIndex="3" runat="server" ForeColor="Black" CssClass="InputButton" Text="Add Operation" Width="94px" Height="20" CausesValidation="False"></asp:button><asp:button id="cmdManageRoles" style="Z-INDEX: 102; LEFT: 359px; POSITION: absolute; TOP: 131px" accessKey="O" tabIndex="4" runat="server" ForeColor="Black" CssClass="InputButton" Text="Manage Roles" Width="108px" Height="20px"></asp:button><asp:datagrid id="dGOperations" style="Z-INDEX: 103; LEFT: 10px; POSITION: absolute; TOP: 8px" runat="server" Width="455px" Height="76px" DataKeyField="OP_ID" PageSize="5" OnItemCommand="DataGrid_ItemCommand" OnPageIndexChanged="DataGrid_IndexChanged" AllowPaging="True" SelectedItemStyle-BackColor="#ffffff" AutoGenerateColumns="False" BorderWidth="0px" BorderStyle="None" ShowFooter="True" CellPadding="0" BorderColor="White" ForeColor="#400000">
				<SelectedItemStyle BackColor="Red"></SelectedItemStyle>
				<ItemStyle Font-Size="Smaller" Width="10%"></ItemStyle>
				<HeaderStyle Font-Bold="True" BackColor="Silver"></HeaderStyle>
				<Columns>
					<asp:BoundColumn DataField="OP_ID"></asp:BoundColumn>
					<asp:BoundColumn DataField="NAME"></asp:BoundColumn>
					<asp:ButtonColumn Text="Select" CommandName="select"></asp:ButtonColumn>
				</Columns>
				<PagerStyle NextPageText="Next &amp;gt;" PrevPageText="&amp;lt; Previous "></PagerStyle>
			</asp:datagrid><asp:panel id="pnlAddRole" style="Z-INDEX: 104; LEFT: 14px; POSITION: absolute; TOP: 151px" runat="server" Width="456px" Height="75px" BorderWidth="1px" Visible="False">
				<P>Add new Role
				</P>
				<P>Role Name &nbsp;
					<asp:TextBox id="txtRoleName" runat="server" Height="16px" Width="160px" CssClass="inputText"></asp:TextBox>&nbsp;
					<asp:button id="cmdAddNewRole" tabIndex="5" runat="server" Height="20" Width="43px" Text="Ok" CssClass="InputButton" DESIGNTIMEDRAGDROP="964"></asp:button></P>
			</asp:panel><asp:panel id="pnlUserManagement" style="Z-INDEX: 105; LEFT: 15px; POSITION: absolute; TOP: 233px" runat="server" Width="456px" Height="162px" BorderWidth="1px" Visible="False">
				<P>User Assignment&nbsp;
					<TABLE id="Table2" cellSpacing="0" cellPadding="0" width="300" align="center" border="0">
						<TR>
							<TD style="HEIGHT: 17px">&nbsp;&nbsp;Available&nbsp;
							</TD>
							<TD style="HEIGHT: 17px"></TD>
							<TD style="HEIGHT: 17px">Assigned
							</TD>
						</TR>
						<TR>
							<TD>&nbsp;
								<asp:ListBox id="lstAvailableUsers" runat="server" Height="112px" Width="104px" DESIGNTIMEDRAGDROP="746" SelectionMode="Multiple" DataValueField="USER_ID" DataTextField="NAME"></asp:ListBox></TD>
							<TD>
								<P>
									<asp:Button id="cmdAddUser" tabIndex="6" runat="server" Height="20px" Width="24px" Text=">" CssClass="inputButton"></asp:Button></P>
								<P>
									<asp:Button id="cmdRemoveUser" tabIndex="7" runat="server" Height="21px" Width="24px" Text="<" CssClass="inputButton"></asp:Button></P>
							</TD>
							<TD>
								<asp:ListBox id="lstRoleUsers" runat="server" Height="112px" Width="96px" SelectionMode="Multiple" DataValueField="USER_ID" DataTextField="NAME"></asp:ListBox>&nbsp;</TD>
						</TR>
						<TR>
							<TD></TD>
							<TD></TD>
							<TD></TD>
						</TR>
					</TABLE>
				</P>
			</asp:panel><asp:button id="cmdManageUsers" style="Z-INDEX: 106; LEFT: 248px; POSITION: absolute; TOP: 131px" accessKey="U" tabIndex="2" runat="server" ForeColor="Black" CssClass="InputButton" Text="Manage Users" Width="93px" Height="20px"></asp:button><asp:button id="cmdDeleteOperation" style="Z-INDEX: 107; LEFT: 14px; POSITION: absolute; TOP: 130px" accessKey="D" tabIndex="1" runat="server" ForeColor="Black" CssClass="InputButton" Text="Delete Operation" Width="106px" Height="20"></asp:button><INPUT id="SeletedItem" style="Z-INDEX: 108; LEFT: 89px; WIDTH: 69px; POSITION: absolute; TOP: 100px; HEIGHT: 19px" type="hidden" size="6" name="SeletedItem" runat="server">
			<INPUT id="CurrentPanel" style="Z-INDEX: 109; LEFT: 16px; WIDTH: 64px; POSITION: absolute; TOP: 100px; HEIGHT: 19px" type="hidden" size="5" name="CurrentPanel" runat="server">
			<asp:Label id="txtDebug" style="Z-INDEX: 110; LEFT: 175px; POSITION: absolute; TOP: 99px" runat="server" Width="351px" Height="18px">Label</asp:Label>
			<asp:Table id="tblAddNewRole" style="Z-INDEX: 111; LEFT: 481px; POSITION: absolute; TOP: 138px" runat="server" Height="206px" Width="130px" BorderColor="#404040" CellPadding="0" BorderWidth="1px" GridLines="Both" CellSpacing="0">
				<asp:TableRow></asp:TableRow>
				<asp:TableRow></asp:TableRow>
			</asp:Table>
		</form>
	</body>
</HTML>
