<%@ Page language="c#" Codebehind="Frm_Modify_User.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.Core.Frm_Modify_User" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>frm_Modify_User</title>
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
	</HEAD>
	<body bgcolor="#ffffff" text="#000000" link="#ffffff" vlink="#ffffff" alink="#ffffff" leftmargin="0" topmargin="0" onload="HideReq()">
		<form id="frm_User_Edit" method="post" runat="server">
			<table width="100%" border="0" cellspacing="1" cellpadding="5" bgcolor="#000000">
				<tr>
					<td height="23" bgcolor="#efefef">
						<table width="100%" border="0" cellspacing="0" cellpadding="10">
							<tr>
								<td>
									<p align="center"><b><font face="Verdana, Arial, Helvetica, sans-serif" size="2">Edit 
											User</b></p>
									</FONT>
								</td>
							</tr>
						</table>
					</td>
				</tr>
				<tr bgcolor="#ffffff" id="EditForm">
					<td>
						<table border="0" width="100%">
							<TBODY>
								<tr>
									<td vAlign="top"><font face="Verdana" size="1">User Id:</font></td>
									<td vAlign="top"><asp:textbox id="USER_ID" Runat="server" AutoPostBack="True" ></asp:textbox><br>
									</td>
									<td vAlign="top">
										<font runat="server" id="ResetPass" style="CURSOR:hand" face="Verdana" size="1" color="darkred" onclick="ChangePassWord()">
											<u>Reset Password</u></font>
									</td>
									<td vAlign="top" id="PassText"><asp:textbox TextMode="Password" id="NewPass" MaxLength="20" Runat="server"></asp:textbox>
									</td>
								</tr>
								<tr>
									<td vAlign="top"><font face="Verdana" size="1">Name:</font></td>
									<td vAlign="top">
										<asp:textbox id="User_Name" MaxLength="20" Runat="server" Enabled="False"></asp:textbox><br>
										<asp:requiredfieldvalidator id="Requiredfieldvalidator1" runat="server" Font-Size="XX-Small" Font-Names="Verdana" ControlToValidate="User_Name" ErrorMessage="*User Name can not be empty"></asp:requiredfieldvalidator></td>
									<td vAlign="top" id="NewPassLabel">
										<font face="Verdana" size="1" color="black">
											<asp:label id="ConfirmLabel" runat="server">Confirm Password</asp:label>
										</font>
									</td>
									<td vAlign="top" id="NewPassText"><asp:textbox id="ConfirmPass" TextMode="Password" MaxLength="20" Runat="server"></asp:textbox>
										<br>
										<asp:CompareValidator Font-Size="XX-Small" Font-Names="Verdana" id="CompareValidator1" runat="server" ErrorMessage="*Password mismatch" ControlToCompare="NewPass" ControlToValidate="ConfirmPass"></asp:CompareValidator>
									</td>
								</tr>
								<tr>
									<td vAlign="top"><font face="Verdana" size="1">First Address:</font></td>
									<td vAlign="top"><asp:textbox id="ADDRESS1" MaxLength="120" Runat="server" Enabled="False"></asp:textbox></td>
									<td vAlign="top"><font face="Verdana" size="1">Zip:</font></td>
									<td vAlign="top"><asp:textbox id="Zip" MaxLength="20" Runat="server" Enabled="False"></asp:textbox></td>
								</tr>
								<tr>
									<td vAlign="top"><font face="Verdana" size="1">Second Address:</font></td>
									<td vAlign="top"><asp:textbox id="ADDRESS2" MaxLength="120" Runat="server" Enabled="False"></asp:textbox></td>
									<td vAlign="top"></td>
									<td vAlign="top"></td>
								</tr>
								<tr>
									<td vAlign="top"><font face="Verdana" size="1">Third Address:</font></td>
									<td vAlign="top"><asp:textbox id="ADDRESS3" MaxLength="120" Runat="server" Enabled="False"></asp:textbox></td>
									<td vAlign="top"></td>
									<td vAlign="top"></td>
								</tr>
								<tr>
									<td vAlign="top"><font face="Verdana" size="1">City:</font></td>
									<td vAlign="top"><asp:textbox id="CITY" MaxLength="20" Runat="server" Enabled="False"></asp:textbox></td>
									<td vAlign="top"><font face="Verdana" size="1">State:</font></td>
									<td vAlign="top"><asp:textbox id="STATE" MaxLength="20" Runat="server" Enabled="False"></asp:textbox></td>
								</tr>
								<tr>
									<td vAlign="top"><font face="Verdana" size="1">E-mail Id:</font></td>
									<td vAlign="top"><asp:textbox id="EMAIL" MaxLength="20" Runat="server" Enabled="False"></asp:textbox></td>
									<td vAlign="top"><font face="Verdana" size="1">Contact No:</font></td>
									<td vAlign="top"><asp:textbox id="CONTACT_NO" MaxLength="20" Runat="server" Enabled="False"></asp:textbox></td>
								</tr>
								<tr>
									<td vAlign="top"><font face="Verdana" size="1">Location No:</font></td>
									<td vAlign="top"><asp:dropdownlist id="LOCATION_ID" Runat="server" Enabled="False"></asp:dropdownlist><br>
										<asp:requiredfieldvalidator id="Requiredfieldvalidator3" runat="server" Font-Size="XX-Small" Font-Names="Verdana" ControlToValidate="LOCATION_ID" ErrorMessage="*Location Id can not be empty"></asp:requiredfieldvalidator></td>
									<td vAlign="top"></td>
									<td vAlign="top"></td>
								</tr>
							</TBODY>
						</table>
					</td>
				</tr>
				<tr id="EditButtons">
					<td height="2">
						<table width="100" border="0" cellspacing="0" cellpadding="2" align="center" bordercolorlight="#333333" bordercolordark="#cccccc">
							<tr>
								<td>
									<div align="center">
										<font size="3"><b><font face="Verdana, Arial, Helvetica, sans-serif" size="2" color="#ffffff">
													<asp:Button id="Edit_User" runat="server" Text="Submit" BackColor="#D90000" ForeColor="White" Font-Bold="True" Font-Underline="True" ToolTip="Create Location"></asp:Button>
												</font></b></font>
									</div>
								</td>
							</tr>
						</table>
					</td>
				</tr>
			</table>
		</form>
		</TR></TBODY></TABLE>
		<script>
function ChangePassWord(){	
	var tmpTag = document.getElementById ("PassText");
	if(tmpTag != null){
		tmpTag.style.position="relative";
		tmpTag.style.visibility="visible";
	}
	tmpTag = document.getElementById ("NewPassLabel");
	if(tmpTag != null){
		tmpTag.style.position="relative";
		tmpTag.style.visibility="visible";	

	}
	tmpTag = document.getElementById ("NewPassText");
	if(tmpTag != null){
		tmpTag.style.position="relative";
		tmpTag.style.visibility="visible";
	}
	tmpTag = document.getElementById ("ResetPass");
	if(tmpTag != null){
		tmpTag.color = "black"
		tmpTag.innerText = "New Password"
	}
}

function HideReq(){
	var tmpTag = document.getElementById ("PassText");
	if(tmpTag != null){
		tmpTag.style.position="absolute";
		tmpTag.style.visibility="hidden";
	}
	tmpTag = document.getElementById ("NewPassLabel");
	if(tmpTag != null){
		tmpTag.style.position="absolute";
		tmpTag.style.visibility="hidden";
	}
	tmpTag = document.getElementById ("NewPassText");
	if(tmpTag != null){
		tmpTag.style.position="absolute";
		tmpTag.style.visibility="hidden";
	}
}
		</script>
	</body>
</HTML>
