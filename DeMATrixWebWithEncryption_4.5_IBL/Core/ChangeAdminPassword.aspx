<%@ Page language="c#" Codebehind="ChangeAdminPassword.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.Core.ChangeAdminPassword" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>ChangeAdminPassword</title>
		<meta name="GENERATOR" Content="Microsoft Visual Studio 7.0">
		<meta name="CODE_LANGUAGE" Content="C#">
		<meta name="vs_defaultClientScript" content="JavaScript">
		<meta name="vs_targetSchema" content="http://schemas.microsoft.com/intellisense/ie5">
		<LINK rel="stylesheet" type="text/css" href="css/eDPBOSS.css">
		<LINK rel="stylesheet" type="text/css" href="css/menu.css">
		<SCRIPT language="Javascript" src="scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
	</HEAD>
	<body onload="InitializeMenuArea();">
		<DIV style="Z-INDEX: 1; LEFT: 25px; VISIBILITY: visible; WIDTH: 102.05%; POSITION: absolute; TOP: 10px; HEIGHT: 166px"
			DESIGNTIMEDRAGDROP="1141">
			<table width="90%" align="center">
				<tr>
					<td>
						<form id="ChangeAdminPassword" method="post" runat="server">
							<TABLE id="Table2" borderColor="#000000" cellSpacing="0" cellPadding="0" width="80%" align="center"
								border="1">
								<TR>
									<TD>
										<TABLE id="Table1" cellSpacing="1" cellPadding="1" width="100%" align="center" border="0">
											<TR>
												<TD style="WIDTH: 128px" colSpan="2">
													<asp:Label id="lblMessage" runat="server" ForeColor="Red" Width="312px"></asp:Label></TD>
											</TR>
											<TR>
												<TD style="WIDTH: 128px">User Id</TD>
												<TD>
													<asp:TextBox id="txtUserId" runat="server" CssClass="InputText"></asp:TextBox></TD>
											</TR>
											<TR>
												<TD style="WIDTH: 128px; HEIGHT: 29px">Old password</TD>
												<TD style="HEIGHT: 29px">
													<asp:TextBox id="txtOldPwd" runat="server" CssClass="InputText" TextMode="Password"></asp:TextBox>
													<asp:CompareValidator id="CompareValidator2" runat="server" Operator="NotEqual" ControlToValidate="txtOldPwd"
														ControlToCompare="txtNewPwd" ErrorMessage="New password should not be same as old password"></asp:CompareValidator></TD>
											</TR>
											<TR>
												<TD style="WIDTH: 128px">New password</TD>
												<TD>
													<asp:TextBox id="txtNewPwd" runat="server" CssClass="InputText" TextMode="Password"></asp:TextBox>&nbsp;
													<asp:RequiredFieldValidator id="RequiredFieldValidator1" runat="server" ControlToValidate="txtNewPwd" ErrorMessage="Enter new password"></asp:RequiredFieldValidator></TD>
											</TR>
											<TR>
												<TD style="WIDTH: 128px">Confirm password</TD>
												<TD>
													<asp:TextBox id="txtConfirmPwd" runat="server" CssClass="InputText" TextMode="Password"></asp:TextBox>
													<asp:CompareValidator id="CompareValidator1" runat="server" Width="128px" ControlToValidate="txtNewPwd"
														ControlToCompare="txtConfirmPwd" ErrorMessage="Confirm password"></asp:CompareValidator></TD>
											</TR>
											<TR>
												<TD style="WIDTH: 128px"></TD>
												<TD>
													<asp:Button id="cmdSave" runat="server" Width="64px" CssClass="InputButton" Text="Save"></asp:Button><INPUT id="HdnPassLen" style="WIDTH: 18px; HEIGHT: 19px" type="hidden" size="1" name="HdnmChar"
														runat="server"><INPUT id="HdnMinSpl" style="WIDTH: 18px; HEIGHT: 19px" type="hidden" size="1" name="HdnmChar"
														runat="server"><INPUT id="HdnMinNum" style="WIDTH: 18px; HEIGHT: 19px" type="hidden" size="1" name="HdnmChar"
														runat="server"><FONT color="#000099"><INPUT id="HdnMinChar" style="WIDTH: 18px; HEIGHT: 19px" type="hidden" size="1" name="HdnmChar"
															runat="server"></FONT></TD>
											</TR>
										</TABLE>
									</TD>
								</TR>
							</TABLE>
						</form>
					</td>
				</tr>
			</table>
		</DIV>
	</body>
</HTML>
