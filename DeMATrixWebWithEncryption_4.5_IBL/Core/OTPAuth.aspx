<%@ Page Language="c#" AutoEventWireup="false" CodeBehind="OTPAuth.aspx.cs" Inherits="eDPBOS.Core.OTPAuth" %>
<!DOCTYPE html HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN">
<HTML>
	<HEAD>
		<title>User Authentication </title>
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<link href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<link href="css/menu.css" type="text/css" rel="stylesheet">
		<script language="Javascript" src="scripts/menu.js"></script>
		<script language="Javascript" src="scripts/util.js"></script>
		<script language="javascript" src="Scripts/Encrypt.js"></script>
		<style type="text/css">
        .auto-style1 { Z-INDEX: 101; HEIGHT: 147px }
		</style>
		
		<script>

        function addhandlers(f) {
          
            ErrorHandlerPageName = "SYS/OTPAuth.aspx";
            ErrorHandlerFunctionName = "addhandlers";
            for (var i = 0; i < f.length; i++) {

                var e = f[i];
                //// check for input control 
                //if (e.tagName.toUpperCase() != "INPUT" && e.tagName.toUpperCase() != "TEXTAREA") {
                //    continue;
                //}
                if (e.name == "TxtOTP") {
                    e.onkeypress = new Function("eventHandler('NUMBER','.')");
                    continue;
                }               
            }
            return true;
        }

        function eventHandler(type, maskChars) {

            ErrorHandlerPageName = "SYS/OTPAuth.aspx";
            ErrorHandlerFunctionName = "eventHandler";

            if (maskChars == "undefined")
                maskChars = "";

            switch (type) {

                case "NUMBER":
                    if ((event.keyCode >= 48 && event.keyCode <= 57) || event.keyCode == 46) {// valid input char

                    }
                    else {// invalid character
                        event.keyCode = 0;
                    }
                    break;
                case "STRING":
                    // to upper 
                    //alert("["+event.srcElement.id+"]");		
                    if (event.keyCode >= 97 && event.keyCode <= 123) {
                        event.keyCode = event.keyCode - 97 + 65;
                    }
                    if (maskChars.length > 0)
                        mask(maskChars);
                    break;
            }
            return;
        }
    </script>

		
		<%-- <script>
        InitializeMenuArea();
    </script--%>
	</HEAD>
	<BODY onload="addhandlers(document.all)">
		&nbsp;
		<div style="Z-INDEX: 1; POSITION: absolute; WIDTH: 95%; VISIBILITY: visible; TOP: 10px; LEFT: 25px">
			<form id="OTPAuth" method="post" runat="server" autocomplete="off">
				<table style="BORDER-BOTTOM: black 1px solid; BORDER-LEFT: black 1px solid; BACKGROUND-COLOR: gainsboro; WIDTH: 500px; VERTICAL-ALIGN: middle; BORDER-TOP: black 1px solid; BORDER-RIGHT: black 1px solid"
					align="center">
					<tr>
						<td style="PADDING-BOTTOM: 50px;PADDING-LEFT: 50px;PADDING-RIGHT: 50px;PADDING-TOP: 50px">
							<table id="Table2" style="WIDTH: 400px; HEIGHT: auto" align="center" border="0" class="auto-style1">
								<tr>
									<td colspan="2" align="center">
										<asp:Label ID="lblLoggedInUserMobileNo" align="center" runat="server" CssClass="InputLabel"
											EnableViewState="False" ForeColor="Red"></asp:Label>
									</td>
								</tr>
								<tr>
									<td align="right">
										<asp:Label ID="lblLoggedInUsername" runat="server" CssClass="InputLabel" EnableViewState="False"
											Style="FLOAT: right" ForeColor="black"></asp:Label>
									</td>
									<td align="left">
										<asp:Button ID="btnGenerateOTP" runat="server" Text="Generate OTP"  />
                                        <%--OnClick="btnGenerateOTP_Click"--%>
									</td>
								</tr>
								<tr>
									<td align="center" colspan="2">
										<asp:Label ID="lblOTPSENT" runat="server" align="centor" Width="380px" Text="OTP SENT" CssClass="InputLabel"
											EnableViewState="False" ForeColor="red"></asp:Label>
									</td>
								</tr>
								<tr>
									<td align="right">
										<asp:Label ID="lblEnterOtp" runat="server" Text="Enter OTP" CssClass="InputLabel" EnableViewState="False"
											ForeColor="Black"></asp:Label>
									</td>
									<td align="left">
										<asp:TextBox ID="TxtOTP" MaxLength="6" Width="120px" runat="server"></asp:TextBox>
									</td>
								</tr>
								<tr>
									<td align="center"></td>
									<td align="left">
										<asp:Button ID="btnVerifyOTP" runat="server" Width="120px" Text="Verify OTP"  />
                                        <%--OnClick="btnVerifyOTP_Click"--%>
									</td>
								</tr>
								<tr>
									<td colspan="2" align="center">
										<asp:Label ID="lblStatus" runat="server" CssClass="InputLabel" EnableViewState="False" ForeColor="Red"></asp:Label>
									</td>
								</tr>
							</table>
						</td>
					</tr>
				</table>
				<input type="hidden" id="hdnMobileNO" name="hdnMobileNO" runat="server"> <input type="hidden" ID="hdnReferenceId" name="hdnReferenceId" runat="server">
				<input type="hidden" ID="hdnOTP" name="hdnOTP" runat="server"> <input type="hidden" ID="hdnURL" name="hdnURL" runat="server">
			</form>
		</div>
	</BODY>
</HTML>
