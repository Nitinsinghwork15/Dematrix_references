<%@ Page language="c#" Codebehind="FRM_RPT_Track_Bounced_Emails.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.FRM_RPT_Track_Bounced_Emails" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
  <HEAD>
    <title>Track Bounced Emails<</title>
    <meta name="GENERATOR" Content="Microsoft Visual Studio .NET 7.1">
    <meta name="CODE_LANGUAGE" Content="C#">
    <meta name=vs_defaultClientScript content="JavaScript">
    <meta name=vs_targetSchema content="http://schemas.microsoft.com/intellisense/ie5">
    <LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
	<LINK href="css/menu.css" type="text/css" rel="stylesheet">
	<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
	<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
	<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
	<SCRIPT language="Javascript" src="scripts/tabsheet.js"></SCRIPT>
	<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>

		<script language="javascript">

        function btnClear_onClick() {
        document.all("txtFromDate").value = "dd/mm/yyyy";
        document.all("txtToDate").value = "dd/mm/yyyy";
        document.all("txtFromClientId").value = "";
        document.all("txtToClientId").value = "";
        document.all("ddlEmailType").value = "0";
        }

        function CopyTo(mVal, ctrl) {
            document.all(ctrl).value = mVal;
        }

        function body_onload() {

            var businessdate = window.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;
            
            if (document.all("txtFromDate").value == "dd/mm/yyyy")
                document.all("txtFromDate").value = businessdate;
            if (document.all("txtToDate").value == "dd/mm/yyyy")
                document.all("txtToDate").value = businessdate;

        }

        function addhandlers(f) {
            for (var i = 0; i < f.length; i++) {
                var e = f[i];
                if (e.name == "txtFromClientId"
                    || e.name == "txtToClientId"
                ) {
                    e.onkeypress = new Function("eventHandler('NUMBER')");
                }
                else if (e.name == "txtFromDate"
                    || e.name == "txtToDate"
                ) {
                    e.onkeydown = new Function("date_onkeydown();");
                }
                else {
                    e.onkeypress = new Function("eventHandler('STRING')");
                }
            }
            return true;
        }
        
        function GererateReport() {
            var retVal = false;
            var sYear = new String()
            var sFromDate = document.all("txtFromDate").value;
            var sToDate = document.all("txtToDate").value;

            retVal = isDate(sFromDate, "dd/MM/yyyy")
                && isDate(sToDate, "dd/MM/yyyy");


            if (!retVal) {
                alert("Enter valid date range")
            }
            if (retVal) {
                sYear = sFromDate;
                if (sYear.substr(6, 4) * 1 < 1753) {
                    alert("Invalid From Date");
                    return false;
                }

                var retValCompare = compareDates(sFromDate, sToDate);
                if (!retValCompare) {
                    alert("Error, From Date is greater than To Date.");
                    return (retValCompare);
                }
            }
            return (retVal);
        }

        function cmdClientIDFrom_Onclick() {
            var retVal;
            var oArg = new Object();
            oArg.AcctType = "All";
            retVal = window.showModalDialog("FrameBOClientHelpList.htm", oArg);
            if (retVal == null) {
                return;
            }
            document.all("txtFromClientId").value = retVal.ClientId;
        }

        function cmdClientIDTo_Onclick() {
            var retVal;
            var oArg = new Object();
            oArg.AcctType = "All";
            retVal = window.showModalDialog("FrameBOClientHelpList.htm", oArg);
            if (retVal == null) {
                return;
            } 
            document.all("txtToClientId").value = retVal.ClientId;
        }
        </script>
</HEAD>
  <body onload="InitializeMenuArea();addhandlers(document.all);body_onload()">
	
     <DIV style="Z-INDEX: 1; LEFT: 40px; VISIBILITY: visible; WIDTH: 96.54%; POSITION: absolute; TOP: 10px; HEIGHT: 194px">
    <form id="FRM_RPT_Track_Bounced_Emails" runat="server">
            <table width="60%">
                <tr>
                    <td>
                        <asp:label id="lblTitle" runat="server" backcolor="#EBF2FF" cssclass="pagetitle" width="291px">Track Bounced Emails</asp:label>
                    </td>
                </tr>
                <tr>
                    <td>
                        <asp:label id="lblMessage" runat="server" cssclass="LabelError" width="131px"></asp:label>
                    </td>
                </tr>
            </table>
            <table id="Table1" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; Z-INDEX: 101; LEFT: 8px; BORDER-LEFT: 1px solid; BORDER-BOTTOM: 1px solid"
                cellspacing="0" cellpadding="0" width="60%" border="0">
                <tr>
                    <td width="15%">From Date
                         <input id="hdnSessionUserId" style="WIDTH: 9px; HEIGHT: 19px" type="hidden" size="1" name="Hidden1" runat="server">
                    </td>
                    <td width="25%">
                        <INPUT class="inputtext" id="txtFromDate" style="WIDTH: 90px; HEIGHT: 20px" type="text"
								maxLength="10" size="7" value="dd/mm/yyyy" name="txtFromDate" runat="server">
							<FONT color="red">*</FONT>
                    </td>
                    <td width="15%">To Date
                    </td>
                    <td>
                         <INPUT class="inputtext" id="txtToDate" style="WIDTH: 90px; HEIGHT: 20px" type="text" maxLength="10"
								size="7" value="dd/mm/yyyy" name="txtToDate" runat="server">&nbsp;<FONT color="red">&nbsp;*</FONT>&nbsp;
                    </td>
                </tr>
                <tr>
                    <td>From Client Id
                    </td>
                    <td>
                        <P><INPUT class="inputText" id="txtFromClientId" style="WIDTH: 90px; HEIGHT: 20px" type="text"
									maxLength="8" onchange="CopyTo(this.value,'txtToClientId')" size="9" name="txtFromClientId"
									runat="server">&nbsp;<BUTTON class="InputButton" id="cmdClientIDFrom" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdClientIDFrom_Onclick();"
									tabIndex="4" name="cmdClientIDFrom" type="button" runat="server" value="...">...</BUTTON>&nbsp;
							</P>

                    </td>
                    <td>To Client Id
                    </td>
                    <td>
                        <p>
								<INPUT class="inputText" id="txtToClientId" style="WIDTH: 90px; HEIGHT: 20px" type="text"
									maxLength="8" size="8" name="txtToClientId" runat="server">&nbsp;<BUTTON class="InputButton" id="cmdClientIDTo" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdClientIDTo_Onclick();"
									tabIndex="6" name="cmd" type="button" runat="server" value="...">...</BUTTON>&nbsp;</p>
                    </td>
                </tr>
                <tr>
                    <td>Email Type</td>
                    <td>
                        <asp:dropdownlist id="ddlEmailType" runat="server" Width="120px">
                            <asp:ListItem Value="0">--Select--</asp:ListItem>
                            <asp:ListItem Value="1" Selected ="true">Welcome Letter</asp:ListItem>
                            <asp:ListItem Value="2">Modification Letter</asp:ListItem>
                            <asp:ListItem Value="3">Closure Letter</asp:ListItem>
                            <asp:ListItem Value="4">Transaction Report</asp:ListItem>
                            <asp:ListItem Value="5">Holding Report</asp:ListItem>
                        </asp:dropdownlist><FONT color="#ff6666">*</FONT>
                    </td>
                    <td></td>
                    <td></td>
                </tr>
                <tr align="center">
                    <td colspan="4" align="right">
                        <asp:button id="btnGenerateReport" runat="server" CssClass="InputButton" onclientClick="GererateReport()" text="View Report" onclick="btnGenerateReport_Click" Width="12%" />
                        &nbsp;
                        <asp:button id="btnClear" runat="server" CssClass="InputButton" onclientClick="btnClear_onClick()" text="Clear" Width="12%"  />
                        &nbsp;
                    </td>
                </tr>
            </table>
    </form>
        </DIV>
	
  </body>
</HTML>
