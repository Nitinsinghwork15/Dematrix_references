<%@ Page language="c#" Codebehind="EditLocation.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.EditLocation" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>EditLocation</title>
		<meta name="GENERATOR" Content="Microsoft Visual Studio 7.0">
		<meta name="CODE_LANGUAGE" Content="C#">
		<meta name="vs_defaultClientScript" content="JavaScript">
		<meta name="vs_targetSchema" content="http://schemas.microsoft.com/intellisense/ie5">
	</HEAD>
	<body MS_POSITIONING="GridLayout">
		<form id="EditLocation" method="post" runat="server">
			<table border="0" width="100%" height="100%">
				<TBODY>
					<tr>
						<td colspan="2" align="middle" valign="top"><font face="Verdana" size="1" color="darkred">Edit 
								Location</font><br>
						</td>
					</tr>
					<tr>
						<td>
							<font face="Verdana" size="1">Location_Id:</font><br>
							<asp:TextBox ID="LOCATION_ID" MaxLength="20" Runat="server"></asp:TextBox></td>
						<td><font face="Verdana" size="1">Name:</font><br>
							<asp:TextBox ID="NAME" MaxLength="20" Runat="server"></asp:TextBox></td>
					</tr>
					<tr>
						<td><font face="Verdana" size="1">Address1:<br>
								<asp:TextBox ID="ADDRESS1" MaxLength="20" Runat="server"></asp:TextBox>
								<br>
								Address2:<br>
								<asp:TextBox ID="ADDRESS2" MaxLength="20" Runat="server"></asp:TextBox>
								<br>
								Address3:<br>
								<asp:TextBox ID="ADDRESS3" MaxLength="20" Runat="server"></asp:TextBox></font></td>
						<td></td>
					<tr>
						<td><font face="Verdana" size="1">City:</font><br>
							<asp:TextBox ID="CITY" MaxLength="20" Runat="server"></asp:TextBox></td>
						<td><font face="Verdana" size="1">State:</font><br>
							<asp:TextBox ID="STATE" MaxLength="20" Runat="server"></asp:TextBox></td>
					</tr>
					<tr>
						<td><font face="Verdana" size="1">PIN:</font><br>
							<asp:TextBox ID="PINCODE" MaxLength="20" Runat="server"></asp:TextBox>
						</td>
						<td></td>
					</tr>
					<tr>
						<td><font face="Verdana" size="1">Email Id1:</font><br>
							<asp:TextBox ID="EMAIL1" MaxLength="20" Runat="server"></asp:TextBox>
						</td>
						<td>
							<font face="Verdana" size="1">Contact_No</font><br>
							<asp:TextBox ID="Textbox1" MaxLength="20" Runat="server"></asp:TextBox></td>
					</tr>
					<tr>
						<td><font face="Verdana" size="1">Email Id2:</font><br>
							<asp:TextBox ID="EMAIL2" MaxLength="20" Runat="server"></asp:TextBox>
						</td>
						<td>
							<font face="Verdana" size="1">Fax</font><br>
							<asp:TextBox ID="FAX" MaxLength="20" Runat="server"></asp:TextBox></td>
					</tr>
					<tr>
						<td><font face="Verdana" size="1">Email Id3:</font><br>
							<asp:TextBox ID="EMAIL3" MaxLength="20" Runat="server"></asp:TextBox>
						</td>
						<td></td>
					</tr>
					<tr>
						<td>
							<asp:Button Runat="server" ID="Submit" Text="Click Me"></asp:Button></td>
					</tr>
		</form>
		</TBODY></TABLE>
	</body>
</HTML>
