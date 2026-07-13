<%@ Page language="c#" Codebehind="frm_ChangePassword.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.frm_ChangePassword" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>Change Password</title>
		<meta name="GENERATOR" Content="Microsoft Visual Studio 7.0">
		<meta name="CODE_LANGUAGE" Content="C#">
		<meta name="vs_defaultClientScript" content="JavaScript">
		<meta name="vs_targetSchema" content="http://schemas.microsoft.com/intellisense/ie5">
	</HEAD>
	<body bgcolor="#ffffff" text="#000000" link="#ffffff" vlink="#ffffff" alink="#ffffff" leftmargin="0" topmargin="0">
		<form id="frm_ChangePassword" method="post" runat="server">
			<table width="400" border="0" cellspacing="1" cellpadding="5" bgcolor="#000000">
				<tr>
					<td height="23" bgcolor="#efefef">
						<table width="100%" border="0" cellspacing="0" cellpadding="10">
							<tr>
								<td>
									<p align="center"><b><font face="Verdana, Arial, Helvetica, sans-serif" size="2">Change 
											Password</b></p>
									</FONT>
								</td>
							</tr>
						</table>
					</td>
				</tr>
				<tr bgcolor="#ffffff">
					<td>
						<div align="center"><font face="Verdana, Arial, Helvetica, sans-serif" size="2"><b><font color="#000000">
										<font face="Verdana" size="1">Old PassWord</font><br>
										<asp:TextBox ID="OldPwd" MaxLength="20" Runat="server" TextMode="Password"></asp:TextBox>
										<br>
										<font face="Verdana" size="1">New PassWord</font><br>
										<asp:TextBox ID="NewPwd" MaxLength="20" Runat="server" TextMode="Password"></asp:TextBox>
										<br>
										<font face="Verdana" size="1">Confirm Password</font><br>
										<asp:TextBox ID="ConfirmPwd" MaxLength="20" Runat="server" TextMode="Password"></asp:TextBox><br>
										<asp:CompareValidator id="CompareValidator1" runat="server" ErrorMessage="*Confirm password failed" Font-Names="Verdana" Font-Size="XX-Small" ControlToCompare="NewPwd" ControlToValidate="ConfirmPwd"></asp:CompareValidator>
									</font></b></font>
						</div>
					</td>
				</tr>
				<tr>
					<td height="2">
						<table width="100" border="0" cellspacing="0" cellpadding="2" align="center" bordercolorlight="#333333" bordercolordark="#cccccc">
							<tr>
								<td>
									<div align="center">
										<font size="3"><b><font face="Verdana, Arial, Helvetica, sans-serif" size="2" color="#ffffff">
													<asp:Button id="Button1" runat="server" Text="Change" BackColor="#D90000" ForeColor="White" Font-Bold="True" Font-Underline="True" ToolTip="Change Password"></asp:Button>
												</font></b></font>
									</div>
								</td>
								<td>
									<div align="center">
										<font size="3"><b><font face="Verdana, Arial, Helvetica, sans-serif" size="2" color="#ffffff">
													<asp:Button id="Button4" runat="server" Text="Cancel" BackColor="#D90000" ForeColor="White" Font-Bold="True" Font-Underline="True" ToolTip="Cancel Change"></asp:Button>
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
