<%@ Page language="c#" Codebehind="UsersAddModify.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.Core.UsersAddModify" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>UsersAddModify</title>
		<meta name="GENERATOR" Content="Microsoft Visual Studio 7.0">
		<meta name="CODE_LANGUAGE" Content="C#">
		<meta name="vs_defaultClientScript" content="JavaScript">
		<meta name="vs_targetSchema" content="http://schemas.microsoft.com/intellisense/ie5">
		<LINK rel="stylesheet" type="text/css" href="css/eDPBOSS.css">
	</HEAD>
	<body>
		<form id="UsersAddModify" method="post" runat="server">
			<P>
				<asp:Label id="lblMessage" CssClass="AlertText" runat="server" Width="200px">Label</asp:Label></P>
			<P>&nbsp;</P>
			<div>
			</div>
			<DIV>
				<table border="0" width="100%">
					<TBODY>
						<tr>
							<td vAlign="top" style="WIDTH: 101px">
								<asp:Label id="lblUserId" runat="server" CssClass="InputLabel">User Id:</asp:Label></td>
							<td vAlign="top"><asp:textbox id="txtUserId" Runat="server" MaxLength="20" CssClass="InputText"></asp:textbox><br>
								<asp:requiredfieldvalidator id="RequiredFieldValidator1" runat="server" Font-Size="XX-Small" ErrorMessage="*User Id can not be empty" ControlToValidate="txtUserId" Font-Names="Verdana"></asp:requiredfieldvalidator></td>
							<td vAlign="top" style="WIDTH: 74px"><asp:Label id="Label1" runat="server" CssClass="InputLabel">Name:</asp:Label></td>
							<td vAlign="top"><asp:textbox id="txtName" Runat="server" MaxLength="20" CssClass="InputText"></asp:textbox><br>
								<asp:requiredfieldvalidator id="Requiredfieldvalidator2" runat="server" Font-Size="XX-Small" ErrorMessage="*User Name can not be empty" ControlToValidate="txtName" Font-Names="Verdana"></asp:requiredfieldvalidator></td>
						</tr>
						<tr>
							<td vAlign="top" style="WIDTH: 101px"><asp:Label id="Label2" runat="server" CssClass="InputLabel">Password:</asp:Label></td>
							<td vAlign="top"><asp:textbox id="txtPwd" Runat="server" MaxLength="20" TextMode="Password" CssClass="InputText"></asp:textbox></td>
							<td vAlign="top" style="WIDTH: 74px"><asp:Label id="Label3" runat="server" CssClass="InputLabel">ZIP:</asp:Label></td>
							<td vAlign="top"><asp:textbox id="txtZipNo" Runat="server" MaxLength="20" CssClass="InputText"></asp:textbox></td>
						</tr>
						<tr>
							<td vAlign="top" style="WIDTH: 101px"><asp:Label id="Label4" runat="server" CssClass="InputLabel">Address 1:</asp:Label></td>
							<td vAlign="top"><asp:textbox id="txtAddress1" Runat="server" MaxLength="120" CssClass="InputText"></asp:textbox></td>
							<td vAlign="top" style="WIDTH: 74px"></td>
							<td vAlign="top"></td>
						</tr>
						<tr>
							<td vAlign="top" style="WIDTH: 101px"><asp:Label id="Label5" runat="server" CssClass="InputLabel">Address 2:</asp:Label></td>
							<td vAlign="top"><asp:textbox id="txtAddress2" Runat="server" MaxLength="120" CssClass="InputText"></asp:textbox></td>
							<td vAlign="top" style="WIDTH: 74px"></td>
							<td vAlign="top"></td>
						</tr>
						<tr>
							<td vAlign="top" style="WIDTH: 101px"><font face="Verdana" size="1"><asp:Label id="Label6" runat="server" CssClass="InputLabel">Address 3:</asp:Label></font></td>
							<td vAlign="top"><asp:textbox id="txtAddress3" Runat="server" MaxLength="120" CssClass="InputText"></asp:textbox></td>
							<td vAlign="top" style="WIDTH: 74px"></td>
							<td vAlign="top"></td>
						</tr>
						<tr>
							<td vAlign="top" style="WIDTH: 101px"><asp:Label id="Label7" runat="server" CssClass="InputLabel">City:</asp:Label></td>
							<td vAlign="top"><asp:textbox id="txtCity" Runat="server" MaxLength="20" CssClass="InputText"></asp:textbox></td>
							<td vAlign="top" style="WIDTH: 74px"><asp:Label id="Label8" runat="server" CssClass="InputLabel">State:</asp:Label></td>
							<td vAlign="top"><asp:textbox id="txtState" Runat="server" MaxLength="20" CssClass="InputText"></asp:textbox></td>
						</tr>
						<tr>
							<td vAlign="top" style="WIDTH: 101px"><asp:Label id="Label9" runat="server" CssClass="InputLabel">Email Id:</asp:Label></td>
							<td vAlign="top"><asp:textbox id="txtEmail" Runat="server" MaxLength="20" CssClass="InputText"></asp:textbox></td>
							<td vAlign="top" style="WIDTH: 74px"><asp:Label id="Label10" runat="server" CssClass="InputLabel">Contact No:</asp:Label></td>
							<td vAlign="top"><asp:textbox id="txtContactNo" Runat="server" MaxLength="20" CssClass="InputText"></asp:textbox></td>
						</tr>
						<tr>
							<td vAlign="top" style="WIDTH: 101px"><asp:Label id="Label11" runat="server" CssClass="InputLabel">Branch Location:</asp:Label></td>
							<td vAlign="top">
								<asp:DropDownList ID="txtLocationId" Runat="server" Width="119px"></asp:DropDownList>
								<br>
								<asp:requiredfieldvalidator id="Requiredfieldvalidator3" runat="server" Font-Size="XX-Small" ErrorMessage="*Location Id can not be empty" ControlToValidate="txtLocationId" Font-Names="Verdana"></asp:requiredfieldvalidator></td>
							<td vAlign="top" style="WIDTH: 74px"></td>
							<td vAlign="top"></td>
						</tr>
						<TR>
							<TD vAlign="top" colspan="4">
								<P align="right">
									<asp:Button id="cmdSave" accessKey="S" runat="server" Text="Save" CssClass="InputButton"></asp:Button>&nbsp;&nbsp;
									<asp:Button id="cmdCancel" accessKey="S" runat="server" Text="Cancel" CssClass="InputButton"></asp:Button>&nbsp;&nbsp;
								</P>
							</TD>
						</TR>
					</TBODY>
				</table>
			</DIV>
		</form>
	</body>
</HTML>
