<%@ Page language="c#" Codebehind="testr.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.Core.Components.testr" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>testr</title>
		<meta name="GENERATOR" Content="Microsoft Visual Studio 7.0">
		<meta name="CODE_LANGUAGE" Content="C#">
		<meta name="vs_defaultClientScript" content="JavaScript">
		<meta name="vs_targetSchema" content="http://schemas.microsoft.com/intellisense/ie5">
	</HEAD>
	<body MS_POSITIONING="GridLayout">
		<form id="testr" method="post" runat="server" action="FormCollectionResult.aspx">
			<table border="0" width="100%" height="100%">
			<tr>
						<td colspan="2" align="middle" valign="top"><font face="Verdana" size="1" color="darkred">Create User</font><br>
						</td>
					</tr>
				<tr>
					<td>
						<font face="Verdana" size="1">USER_ID:</font><br>
						<asp:TextBox ID="USER_ID" MaxLength="20" Runat="server"></asp:TextBox></td>
					<td><font face="Verdana" size="1">NAME:</font><br>
						<asp:TextBox ID="NAME" MaxLength="20" Runat="server"></asp:TextBox></td>
				</tr>
				<tr>
					<td><font face="Verdana" size="1">PWD:</font><br>
						<asp:TextBox ID="PWD" MaxLength="20" Runat="server" TextMode="Password"></asp:TextBox></td>
					<td><font face="Verdana" size="1">Zip:</font><br>
						<asp:TextBox ID="Zip" MaxLength="20" Runat="server"></asp:TextBox></td>
				</tr>
				<tr>
					<td><font face="Verdana" size="1">ADDRESS1:<br>
							<asp:TextBox ID="ADDRESS1" MaxLength="20" Runat="server"></asp:TextBox>
							<br>
							ADDRESS2:<br>
							<asp:TextBox ID="ADDRESS2" MaxLength="20" Runat="server"></asp:TextBox>
							<br>
							ADDRESS3:<br>
							<asp:TextBox ID="ADDRESS3" MaxLength="20" Runat="server"></asp:TextBox></font></td>
					<td></td>
				<tr>
					<td><font face="Verdana" size="1">CITY:</font><br>
						<asp:TextBox ID="CITY" MaxLength="20" Runat="server"></asp:TextBox></td>
					<td><font face="Verdana" size="1">STATE:</font><br>
						<asp:TextBox ID="STATE" MaxLength="20" Runat="server"></asp:TextBox></td>
				</tr>
				<tr>
					<td><font face="Verdana" size="1">EMAIL:</font><br>
						<asp:TextBox ID="EMAIL" MaxLength="20" Runat="server"></asp:TextBox></td>
					<td><font face="Verdana" size="1">CONTACT_NO:</font><br>
						<asp:TextBox ID="CONTACT_NO" MaxLength="20" Runat="server"></asp:TextBox></td>
				</tr>
				<tr>
					<td><font face="Verdana" size="1">LOCATION_ID:</font><br>
						<asp:TextBox ID="LOCATION_ID" MaxLength="20" Runat="server"></asp:TextBox></td>
					<td></td>
				</tr>
			</table>
			</FONT>
			<asp:Button Runat="server" ID="Submit" Text="Click Me"></asp:Button>
		</form>
	</body>
</HTML>
