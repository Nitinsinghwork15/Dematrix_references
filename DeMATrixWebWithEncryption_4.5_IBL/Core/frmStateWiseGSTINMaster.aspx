<%@ Page language="c#" Codebehind="frmStateWiseGSTINMaster.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.Core.frmStateWiseGSTINMaster" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>State Wise GSTIN Master</title>
		<meta content="Microsoft Visual Studio .NET 7.1" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/tabsheet.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<script>
		    function bodyOnLoad() {
		        InitializeMenuArea();
		        addhandlers(document.all)
		        document.getElementById("txtGSTINNo").focus;
		    }
		    function ValidateGSTIN()
		    {
		       
		            if ((document.getElementById("txtGSTINNo").value).length != 15) {
		                alert("GSTIN no should be of 15 digit");
		                return false;
		            }
		            if (document.getElementById("txtStateCode").value == "") {
		                alert("Please Enter State Code");
		                return false;
		            }
		    }
		    function addhandlers(f) {
		        for (var i = 0; i < f.length; i++) {
		            var e = f[i];

		             if (e.name == "txtGSTINNo") {
		                e.onkeypress = new Function("eventHandler('GSTIN','')");
		                continue;
		            }
		        }
		        return true;
		    }
		    function eventHandler(type, maskChars) {
		        ErrorHandlerPageName = "NSDL/Scripts/IndividualAccnt.js";
		        ErrorHandlerFunctionName = "eventHandler";

		        if (maskChars == "undefined")
		            maskChars = "";

		        switch (type) {
		           
		          
		            
		            case "GSTIN":
		                var ele = event.srcElement;
		                if (event.keyCode >= 97 && event.keyCode <= 123) {
		                    event.keyCode = event.keyCode - 97 + 65;
		                }

		                if (event.keyCode < 48 || event.keyCode > 57) {
		                    if (event.keyCode < 65 || event.keyCode > 90) {
		                        event.keyCode = 0;
		                    }
		                }

		                if ((event.keyCode >= 48 && event.keyCode <= 57 && ele.value.length >= 0 && ele.value.length <= 1)
                             || (event.keyCode >= 65 && event.keyCode <= 92 && ele.value.length >= 2 && ele.value.length <= 6)
                            || (event.keyCode >= 48 && event.keyCode <= 57 && ele.value.length >= 7 && ele.value.length <= 10)
                            || (event.keyCode >= 65 && event.keyCode <= 92 && ele.value.length == 11)
                            || (event.keyCode >= 48 && event.keyCode <= 92 && ele.value.length == 12)
                             || (event.keyCode >= 48 && event.keyCode <= 92 && ele.value.length == 13)
                            || (event.keyCode >= 48 && event.keyCode <= 92 && ele.value.length == 14)
                       ) {
		                    if (event.keyCode >= 97 && event.keyCode <= 123) {
		                        event.keyCode = event.keyCode - 97 + 65;
		                    }
		                }

		                else {
		                    event.keyCode = 0;  //Invalid Character.
		                }
		                if (maskChars.length > 0)
		                    mask(maskChars);
		                break;
		     
		        }
		        return;
		    }
		</script>
	</HEAD>
	<body onload="bodyOnLoad()">
		<DIV style="Z-INDEX: 1; LEFT: 50px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 10px; HEIGHT: 408px"><asp:label id="lblTitle" runat="server" Font-Bold="True" Font-Size="Small" Width="360px" CssClass="PageTitle">State Wise GSTIN Master</asp:label>
			<form id="form2" runat="server">
				<div style="WIDTH: 100%; HEIGHT: 500px">
					<div style="FLOAT: left; WIDTH: 43%">
						<table>
							<tr>
								<td colspan="2"><asp:label id="lblMessage" Font-Bold="True" Width="70%" ForeColor="#0000ff" Runat="server"></asp:label></td>
							</tr>
							<tr>
								<td>State Name</td>
								<td style="HEIGHT: 12px"><asp:dropdownlist id="ddlStateName" Width="250" Enabled="false"  Runat="server" Height="20"></asp:dropdownlist></td>
                                 <td> <input id="hdnddlstate"  type="hidden" name="hdnddlstate" runat="server"></td>
							</tr>
							<tr>
								<td>State Code</td>
								<td style="HEIGHT: 12px"><input class="InputText" id="txtStateCode" readOnly type="text" name="txtStateCode" runat="server"></td>    
							</tr>
							<tr>
								<td>GSTIN No</td>
								<td style="HEIGHT: 12px"><input class="InputText" id="txtGSTINNo" tabIndex="1" type="text" maxLength="15" name="txtGSTINNo"
										runat="server"></td>
							</tr>
							<tr>
								<td><input class="InputButton" id="cmdmodify" onclick="return ValidateGSTIN();" type="submit"
										value="Update" name="cmdmodify" runat="server"></td>
							</tr>
						</table>
					</div>
					<div style="FLOAT: right; WIDTH: 57%">
						<table style="WIDTH: 80%">
							<tr>
								<td></td>
								<td><asp:xml id="xmlStateWiseGSTINMaster" runat="server" TransformSource="css/StateWiseGSTINList.xslt"></asp:xml></td>
							</tr>
						</table>
					</div>
				</div>
			</form>
		</DIV>
	</body>
</HTML>
