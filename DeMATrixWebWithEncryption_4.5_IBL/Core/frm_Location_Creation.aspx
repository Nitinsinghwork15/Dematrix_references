<%@ Page language="c#" Codebehind="frm_Location_Creation.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.Core.frm_Location_Creation" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>frm_Location_Creation</title>
		<meta name="GENERATOR" Content="Microsoft Visual Studio 7.0">
		<meta name="CODE_LANGUAGE" Content="C#">
		<meta name="vs_defaultClientScript" content="JavaScript">
		<meta name="vs_targetSchema" content="http://schemas.microsoft.com/intellisense/ie5">
	</HEAD>
	<body bgcolor="#ffffff" text="#000000" link="#ffffff" vlink="#ffffff" alink="#ffffff" leftmargin="0" topmargin="0">
		<form id="frm_Location_Creation" method="post" runat="server">
			<table width="100%" border="0" cellspacing="1" cellpadding="5" bgcolor="#000000">
				<tr>
					<td height="23" bgcolor="#efefef">
						<table width="100%" border="0" cellspacing="0" cellpadding="10">
							<tr>
								<td>
									<p align="center"><b><font face="Verdana, Arial, Helvetica, sans-serif" size="2">Create 
											Location</b></p>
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
									<td>
										<font face="Verdana" size="1">Location Id:</font>
									</td>
									<td>
										<asp:TextBox ID="LOCATION_ID" MaxLength="20" Runat="server"></asp:TextBox>
										<br>
										<asp:RequiredFieldValidator id="RequiredFieldValidator1" runat="server" ControlToValidate="LOCATION_ID" Font-Size="XX-Small" Font-Names="Verdana" ErrorMessage="*Location Id can not be empty"></asp:RequiredFieldValidator>
									</td>
									<td>
										<font face="Verdana" size="1">Name:</font>
									</td>
									<td>
										<asp:TextBox ID="NAME" MaxLength="20" Runat="server"></asp:TextBox>
										<br>
										<asp:RequiredFieldValidator id="RequiredFieldValidator2" runat="server" Font-Size="XX-Small" Font-Names="Verdana" ErrorMessage="*Location name can not be empty" ControlToValidate="NAME"></asp:RequiredFieldValidator>
									</td>
								</tr>
								<tr>
									<td>
										<font face="Verdana" size="1">Address1:</font>
									</td>
									<td>
										<asp:TextBox ID="Address1" MaxLength="20" Runat="server"></asp:TextBox></FONT>
									</td>
									<td><font face="Verdana" size="1">Pincode:</font></td>
									<td><asp:TextBox ID="PINCODE" MaxLength="20" Runat="server"></asp:TextBox>
									</td>
								</tr>
								<tr>
									<td>
										<font face="Verdana" size="1">Address2:</font></td>
									<td><asp:TextBox ID="Address2" MaxLength="20" Runat="server"></asp:TextBox></td>
									<td></td>
									<td></td>
								</tr>
								<tr>
									<td>
										<font face="Verdana" size="1">Address3:</font></td>
									<td><asp:TextBox ID="Address3" MaxLength="20" Runat="server"></asp:TextBox></FONT></td>
									<td></td>
									<td></td>
								</tr>
								<tr>
									<td><font face="Verdana" size="1">City:</font></td>
									<td><asp:TextBox ID="CITY" MaxLength="20" Runat="server"></asp:TextBox></td>
									<td><font face="Verdana" size="1">State:</font></td>
									<td><asp:TextBox ID="STATE" MaxLength="20" Runat="server"></asp:TextBox></td>
								</tr>
								<tr>
									<td><font face="Verdana" size="1">Email Id1:</font></td>
									<td><asp:TextBox ID="EMAIL1" MaxLength="20" Runat="server"></asp:TextBox></td>
									<td><font face="Verdana" size="1">Contact_No</font></td>
									<td><asp:TextBox ID="Contact_No" MaxLength="20" Runat="server"></asp:TextBox></td>
								</tr>
								<tr>
									<td><font face="Verdana" size="1">Email Id2:</font></td>
									<td><asp:TextBox ID="EMAIL2" MaxLength="20" Runat="server"></asp:TextBox></td>
									<td><font face="Verdana" size="1">Fax</font></td>
									<td><asp:TextBox ID="FAX" MaxLength="20" Runat="server"></asp:TextBox></td>
								</tr>
								<tr>
									<td><font face="Verdana" size="1">Email Id3:</font></td>
									<td><asp:TextBox ID="EMAIL3" MaxLength="20" Runat="server"></asp:TextBox>
									</td>
									<td></td>
									<td></td>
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
													<asp:Button id="Button1" runat="server" Text="Create" BackColor="#D90000" ForeColor="White" Font-Bold="True" Font-Underline="True" ToolTip="Create Location"></asp:Button>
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
