<%@ Page language="c#" Codebehind="frm_User_Creation.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.frm_User_Creation" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>frm_User_Creation</title>
		<meta name="GENERATOR" Content="Microsoft Visual Studio 7.0">
		<meta name="CODE_LANGUAGE" Content="C#">
		<meta name="vs_defaultClientScript" content="JavaScript">
		<meta name="vs_targetSchema" content="http://schemas.microsoft.com/intellisense/ie5">
	</HEAD>
	<body bgcolor="#ffffff" text="#000000" link="#ffffff" vlink="#ffffff" alink="#ffffff" leftmargin="0" topmargin="0">
		<form id="UserCreate" method="post" runat="server">
			<table width="100%" border="0" cellspacing="1" cellpadding="5" bgcolor="#000000">
				<tr>
					<td height="23" bgcolor="#efefef">
						<table width="100%" border="0" cellspacing="0" cellpadding="10">
							<tr>
								<td>
									<p align="center"><b><font face="Verdana, Arial, Helvetica, sans-serif" size="2">Create 
											User</b></p>
									</FONT>
								</td>
							</tr>
						</table>
					</td>
				</tr>
				<tr bgcolor="#ffffff">
					<td>
						<table border="0" width="100%">
							<TBODY>
								<tr>
									<td vAlign="top"><font face="Verdana" size="1">User Id:</font></td>
									<td vAlign="top"><asp:textbox id="USER_ID" Runat="server" MaxLength="20"></asp:textbox><br>
										<asp:requiredfieldvalidator id="RequiredFieldValidator1" runat="server" Font-Size="XX-Small" ErrorMessage="*User Id can not be empty" ControlToValidate="USER_ID" Font-Names="Verdana"></asp:requiredfieldvalidator></td>
									<td vAlign="top"><font face="Verdana" size="1">Name:</font></td>
									<td vAlign="top"><asp:textbox id="NAME" Runat="server" MaxLength="20"></asp:textbox><br>
										<asp:requiredfieldvalidator id="Requiredfieldvalidator2" runat="server" Font-Size="XX-Small" ErrorMessage="*User Name can not be empty" ControlToValidate="NAME" Font-Names="Verdana"></asp:requiredfieldvalidator></td>
								</tr>
								<tr>
									<td vAlign="top"><font face="Verdana" size="1">Password:</font></td>
									<td vAlign="top"><asp:textbox id="PWD" Runat="server" MaxLength="20" TextMode="Password"></asp:textbox></td>
									<td vAlign="top"><font face="Verdana" size="1">Zip:</font></td>
									<td vAlign="top"><asp:textbox id="Zip" Runat="server" MaxLength="20"></asp:textbox></td>
								</tr>
								<tr>
									<td vAlign="top"><font face="Verdana" size="1">First Address:</font></td>
									<td vAlign="top"><asp:textbox id="ADDRESS1" Runat="server" MaxLength="120"></asp:textbox></td>
									<td vAlign="top"></td>
									<td vAlign="top"></td>
								</tr>
								<tr>
									<td vAlign="top"><font face="Verdana" size="1">Second Address:</font></td>
									<td vAlign="top"><asp:textbox id="ADDRESS2" Runat="server" MaxLength="120"></asp:textbox></td>
									<td vAlign="top"></td>
									<td vAlign="top"></td>
								</tr>
								<tr>
									<td vAlign="top"><font face="Verdana" size="1">Third Address:</font></td>
									<td vAlign="top"><asp:textbox id="ADDRESS3" Runat="server" MaxLength="120"></asp:textbox></td>
									<td vAlign="top"></td>
									<td vAlign="top"></td>
								</tr>
								<tr>
									<td vAlign="top"><font face="Verdana" size="1">City:</font></td>
									<td vAlign="top"><asp:textbox id="CITY" Runat="server" MaxLength="20"></asp:textbox></td>
									<td vAlign="top"><font face="Verdana" size="1">State:</font></td>
									<td vAlign="top"><asp:textbox id="STATE" Runat="server" MaxLength="20"></asp:textbox></td>
								</tr>
								<tr>
									<td vAlign="top"><font face="Verdana" size="1">E-mail Id:</font></td>
									<td vAlign="top"><asp:textbox id="EMAIL" Runat="server" MaxLength="20"></asp:textbox></td>
									<td vAlign="top"><font face="Verdana" size="1">Contact No:</font></td>
									<td vAlign="top"><asp:textbox id="CONTACT_NO" Runat="server" MaxLength="20"></asp:textbox></td>
								</tr>
								<tr>
									<td vAlign="top"><font face="Verdana" size="1">Location No:</font></td>
									<td vAlign="top">
										<asp:DropDownList ID="LOCATION_ID" Runat="server"></asp:DropDownList>
										<br>
										<asp:requiredfieldvalidator id="Requiredfieldvalidator3" runat="server" Font-Size="XX-Small" ErrorMessage="*Location Id can not be empty" ControlToValidate="LOCATION_ID" Font-Names="Verdana"></asp:requiredfieldvalidator></td>
									<td vAlign="top"></td>
									<td vAlign="top"></td>
								</tr>
							</TBODY>
						</table>
					</td>
				</tr>
				<tr>
					<td height="2">
						<table width="100" border="0" cellspacing="0" cellpadding="2" align="center" bordercolorlight="#333333" bordercolordark="#cccccc">
							<tr>
								<td>
									<div align="center">
										<font size="3"><b><font face="Verdana, Arial, Helvetica, sans-serif" size="2" color="#ffffff">
													<asp:Button id="Create_User" runat="server" Text="Create" BackColor="#D90000" ForeColor="White" Font-Bold="True" Font-Underline="True" ToolTip="Create Location"></asp:Button>
												</font></b></font>
									</div>
								</td>
							</tr>
						</table>
					</td>
				</tr>
			</table>
		</form>
	</body>
</HTML>
