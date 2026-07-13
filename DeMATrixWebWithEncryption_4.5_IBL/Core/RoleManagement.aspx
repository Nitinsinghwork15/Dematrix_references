<%@ Page language="c#" Codebehind="RoleManagement.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.RoleManagement" enableViewState="True" enableViewStateMac="False"%>
<%@ Register TagPrefix="iewc" Namespace="Microsoft.Web.UI.WebControls" Assembly="Microsoft.Web.UI.WebControls" %>
<%@ import Namespace="System.Data" %>
<%@ import Namespace="System.Data.SqlClient" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>RoleManager</title>
		<meta content="True" name="vs_showGrid">
		<script language="C#" runat="server">   
		</script>
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
		<script language="javascript" id="clientEventHandlersJS">
		
		

function cmdAddRole_onclick() {
AddRole.style.visibility = true ; 

}

function body_onload()
{

}



		</script>
	</HEAD>
	<body language="javascript" class="BodyWhite" topMargin="0" onload="InitializeMenuArea();body_onload()">
		<DIV style="Z-INDEX: 1; LEFT: 50px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 0px" DESIGNTIMEDRAGDROP="1141">
			<form id="RoleManager" method="post" runat="server">
				<table width="100%" align="center">
					<tr vAlign="top">
						<td>
							<TABLE id="pnlTools" borderColor="#000000" cellSpacing="0" cellPadding="0" width="100%" border="0" runat="server">
								<TR>
									<TD colSpan="4"><asp:label id="lblTitle" runat="server" CssClass="pagetitle" Font-Bold="True" Font-Size="X-Small" Width="264px"></asp:label></TD>
								</TR>
								<TR>
									<TD colSpan="4"><INPUT id="CurrentPanel" type="hidden" size="5" name="CurrentPanel" runat="server">
										<INPUT id="SeletedItem" type="hidden" size="6" name="SeletedItem" runat="server">
										<asp:label id="lblMessage" runat="server" CssClass="LabelError" Height="16px"></asp:label></TD>
								</TR>
								<TR>
									<TD colSpan="4"><asp:button id="addRole" accessKey="N" tabIndex="3" runat="server" CssClass="InputButton" Width="80px" Height="20" Text="Add Role" ForeColor="Black" CausesValidation="False"></asp:button><asp:button id="deleteRole" accessKey="D" runat="server" CssClass="InputButton" Width="80px" Height="20px" Text="Delete Role"></asp:button><asp:button id="cmdManageUsers" accessKey="M" tabIndex="2" runat="server" CssClass="InputButton" Width="80px" Height="20px" Text="Manage Users" ForeColor="Black"></asp:button><asp:button id="cmdManageOperations" accessKey="O" tabIndex="4" runat="server" CssClass="InputButton" Width="80px" Height="20px" Text="Operations" ForeColor="Black"></asp:button></TD>
								</TR>
								<TR>
									<TD colSpan="2"><FONT color="#000099">Selected Role</FONT></TD>
									<TD colSpan="2"><asp:label id="lblSelectedRoleName" runat="server" Width="195px"></asp:label>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
										<INPUT id="hdnLastUserModOn" style="WIDTH: 33px; HEIGHT: 19px" type="hidden" size="1" runat="server">&nbsp;
										<INPUT id="hdnLastOperationModOn" style="WIDTH: 26px; HEIGHT: 19px" type="hidden" size="1" runat="server"></TD>
								</TR>
							</TABLE>
							<TABLE id="pnlAddRoles" style="BORDER-RIGHT: #000000 1px solid; BORDER-TOP: #000000 1px solid; BORDER-LEFT: #000000 1px solid; WIDTH: 100%; BORDER-BOTTOM: #000000 1px solid" borderColor="black" cellSpacing="1" cellPadding="1" border="0" runat="server">
								<TR>
									<TD colSpan="3"><FONT color="#000099">Add new Role</FONT></TD>
								</TR>
								<TR>
									<td class="InputLabel">Role Name
									</td>
									<TD colSpan="2"><asp:textbox id="txtRoleName" runat="server" CssClass="inputText" Width="157px" Height="20px" MaxLength="30"></asp:textbox><asp:regularexpressionvalidator id="RegularExpressionValidator1" runat="server" Width="164px" ErrorMessage="Invalid Role Name" ControlToValidate="txtRoleName" ValidationExpression="\w*"></asp:regularexpressionvalidator><asp:button id="cmdAddNewRole" accessKey="S" runat="server" CssClass="InputButton" Width="80px" Height="20px" Text="Save"></asp:button><BR>
									</TD>
								</TR>
								<TR>
									<TD colSpan="3"></TD>
								</TR>
							</TABLE>
							<TABLE id="pnlUserMgmt" style="BORDER-RIGHT: #000000 1px solid; BORDER-TOP: #000000 1px solid; BORDER-LEFT: #000000 1px solid; WIDTH: 100%; BORDER-BOTTOM: #000000 1px solid" border="0" runat="server">
								<TR>
									<TD colSpan="4"><FONT color="#330099">User Assignment&nbsp;&nbsp;</FONT></TD>
								</TR>
								<TR>
									<TD style="HEIGHT: 66px" colSpan="4">&nbsp;
										<asp:checkbox id="chkallusers" runat="server" Width="114px" Text="Select All" AutoPostBack="True"></asp:checkbox><asp:checkboxlist id="ChkLstUsers" runat="server" Width="100%" ForeColor="Black" RepeatColumns="4" RepeatDirection="Horizontal" DataValueField="ROLE_ID"></asp:checkboxlist>
										<P></P>
										<P align="right"><asp:button id="cmdSaveUsers" accessKey="S" runat="server" CssClass="inputbutton" Width="80px" Height="20px" Text="Save"></asp:button></FONT></P>
									</TD>
								</TR>
							</TABLE>
							<TABLE id="pnlDelRole" style="BORDER-RIGHT: #000000 1px solid; BORDER-TOP: #000000 1px solid; BORDER-LEFT: #000000 1px solid; BORDER-BOTTOM: #000000 1px solid" borderColor="#000000" cellSpacing="1" cellPadding="1" width="100%" border="0" runat="server">
								<TR>
									<TD><FONT color="#000099">Delete Role</FONT></TD>
									<TD></TD>
								</TR>
								<TR>
									<TD><asp:label id="lblRoleId" runat="server" CssClass="inputtext" Width="160px" Height="20px"></asp:label></TD>
									<TD align="right"><asp:button id="cmdDeleteRole" accessKey="K" tabIndex="1" runat="server" CssClass="InputButton" Width="80px" Height="20px" Text="OK" ForeColor="Black"></asp:button></TD>
								</TR>
								<TR>
									<TD>
										<P><asp:label id="lblRoleName" runat="server" CssClass="inputtext" Width="160px" Height="20px" EnableViewState="False"></asp:label></P>
									</TD>
									<TD></TD>
								</TR>
							</TABLE>
							<TABLE id="pnlOprtnMgmt" style="BORDER-RIGHT: #000000 1px solid; BORDER-TOP: #000000 1px solid; BORDER-LEFT: #000000 1px solid; BORDER-BOTTOM: #000000 1px solid" cellSpacing="0" cellPadding="0" width="100%" border="0" runat="server">
								<TR>
									<TD><FONT id="FONT1" color="#330099">Manage operation</FONT></TD>
									<TD></TD>
								</TR>
								<TR>
									<TD vAlign="top" width="100%" colSpan="2"><iewc:treeview id="TreeView1" runat="server" Width="100%"></iewc:treeview></TD>
								</TR>
								<tr>
									<td></td>
									<td align="right"><asp:button id="cmdSetOprtn" accessKey="U" runat="server" CssClass="InputButton" Width="80px" Height="20px" Text="Update"></asp:button></td>
								</tr>
							</TABLE>
						</td>
						<td vAlign="top">
							<TABLE id="pnlRoleSearch" borderColor="#000000" cellSpacing="0" cellPadding="0" width="100%" border="0" runat="server">
								<TR>
									<TD><BR>
										<BR>
										<BR>
										<FONT color="#000000"><STRONG>Roles</STRONG> &nbsp;</FONT>
										<BR>
										<BR>
										<asp:datagrid id=dGRoles runat="server" Font-Size="X-Small" Width="100%" ForeColor="#000040" BackColor="#AABBCC" OnPageIndexChanged="DataGrid_PageChange" AllowPaging="True" DataKeyField="ROLE_ID" AutoGenerateColumns="False" CellPadding="0" OnItemCommand="DataGrid_ItemCommand" PageSize="20" DataSource="<%# oDV %>">
											<SelectedItemStyle BackColor="LightGray"></SelectedItemStyle>
											<ItemStyle Font-Size="Smaller" BorderColor="#AABBCC" Width="10%"></ItemStyle>
											<HeaderStyle Font-Bold="True" BackColor="Silver"></HeaderStyle>
											<Columns>
												<asp:BoundColumn DataField="ROLE_ID" HeaderText="ROLE IDENTITY"></asp:BoundColumn>
												<asp:ButtonColumn DataTextField="NAME" HeaderText="ROLE NAME" CommandName="select"></asp:ButtonColumn>
											</Columns>
											<PagerStyle NextPageText="Next &amp;gt;" PrevPageText="&amp;lt; Previous "></PagerStyle>
										</asp:datagrid></TD>
								</TR>
							</TABLE>
						</td>
					</tr>
				</table>
			</form>
		</DIV>
		<INPUT id="hdnHelpFileName" style="WIDTH: 18px; HEIGHT: 19px" type="hidden" size="1" value="Help/1033/ps_p10_A_ManageRoles.htm">
	</body>
</HTML>
