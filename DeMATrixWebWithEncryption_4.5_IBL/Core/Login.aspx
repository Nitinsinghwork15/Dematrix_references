<%@ Page language="c#" Codebehind="Login.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.Core.Login" ValidateRequest="false"%>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>Login</title>
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
        <script language="javascript" src="Scripts/Encrypt.js"></script>
		<script type="text/javascript">		
		function body_onload()
		{
			InitializeMenuArea();
			document.all("txtUserId").focus();
			
		}
		
        /// new code added by navnath password encryption
		function encryptpass()
		{
		    //alert("");
            encryptpassword();
            //uyiuusa
		}
		
		</script>
	</HEAD>
	<BODY onload="body_onload();">
		<DIV style="Z-INDEX: 1; LEFT: 25px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 10px"><br>
			<br>
			<br>
			<FORM id="Login" method="post" runat="server" autocomplete="off">
				<table id="Table2" style="Z-INDEX: 101" cellSpacing="0" borderColorDark="black" cellPadding="0"
					width="40%" align="center" bgColor="gainsboro" border="0">
					<tr>
						<td style="HEIGHT: 12px" align="center"><asp:label id="lblMessage" runat="server" Width="268px" CssClass="InputLabel" EnableViewState="False"
								ForeColor="Red"></asp:label></td>
					</tr>
					<TR>
						<TD style="HEIGHT: 98px">
							<TABLE id="Table1" style="WIDTH: 279px; HEIGHT: 100px" cellSpacing="5" cellPadding="0"
								width="279" align="center" border="0">
								<TR>
									<TD style="HEIGHT: 30px" vAlign="middle" align="right" colSpan="1" rowSpan="1"><asp:label id="Label1" runat="server" Width="56px" CssClass="InputLabel" Height="8px">User Id</asp:label></TD>
									<TD style="HEIGHT: 30px"><asp:textbox id="txtUserId" runat="server" Width="152px" CssClass="InputText" Height="20px" MaxLength="8"
											autocomplete="off"></asp:textbox>
                                        
									</TD>
								</TR>
								<TR>
									<TD style="HEIGHT: 23px" align="right"><asp:label id="Label2" runat="server" CssClass="InputLabel" EnableViewState="False">Password</asp:label></TD>
									<TD style="HEIGHT: 23px"><asp:textbox id="txtPwd" runat="server" Width="152px" CssClass="InputText" Height="20px" MaxLength="100" 
									TextMode="Password"></asp:textbox>
                                        
									</TD>
								</TR>
								<TR>
									<TD style="HEIGHT: 23px" align="right"><asp:label id="Label3" runat="server" CssClass="InputLabel" EnableViewState="False">Year</asp:label></TD>
									<TD style="HEIGHT: 23px"><asp:dropdownlist id="ddlDbYearList" runat="server" Width="152px" Height="24px" AutoPostBack="True"></asp:dropdownlist></TD>
								</TR>
								<TR style="DISPLAY: none">
									<TD style="HEIGHT: 23px" align="right"><asp:label id="Label4" runat="server" CssClass="InputLabel" EnableViewState="False">NSDL DPID</asp:label></TD>
									<TD style="HEIGHT: 23px"><asp:dropdownlist id="ddlDbNSDLDpId" runat="server" Width="152px" Height="24px"></asp:dropdownlist></TD>
								</TR>
								<TR style="DISPLAY: none">
									<TD style="HEIGHT: 23px" align="right"><asp:label id="Label5" runat="server" CssClass="InputLabel" EnableViewState="False">CDSL DPID</asp:label></TD>
									<TD style="HEIGHT: 23px"><asp:dropdownlist id="ddlDbCDSLDpId" runat="server" Width="152px" Height="24px"></asp:dropdownlist></TD>
                                   <td><INPUT id="hkjhglkj" style="WIDTH: 20px; HEIGHT: 20px" type="hidden"  runat="server" NAME="hjhgjjh"></td>
								</TR>
								<TR>
									<TD style="HEIGHT: 27px" align="right"><INPUT id="hdnSSOUserId" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="hdnSSOUserId"
											runat="server" value="-1"></TD>
									<TD style="HEIGHT: 27px"><asp:button id="cmdLogin" accessKey="L" runat="server" Width="80px"  CssClass="InputButton" Height="20px"
											Text="Login"></asp:button>&nbsp;<asp:button id="cmdCancel" runat="server" Width="80px" CssClass="InputButton" Height="20px"
											Text="Cancel" CausesValidation="False"></asp:button></TD>
								</TR>
							</TABLE>
							<asp:requiredfieldvalidator id="rqrdUserIdValidator" runat="server" ControlToValidate="txtUserId" ErrorMessage="User Id required"></asp:requiredfieldvalidator>
							<asp:requiredfieldvalidator id="rqrdUserPassword" runat="server" ControlToValidate="txtPwd" ErrorMessage="Password required"></asp:requiredfieldvalidator>
                            
                            <INPUT id="uyiuusa" style="WIDTH: 20px; HEIGHT: 20px" type="hidden"  runat="server" NAME="kjkjkgkh">
						</TD>
					</TR>
				</table>
			</FORM>
		</DIV>
	</BODY>
</HTML>
