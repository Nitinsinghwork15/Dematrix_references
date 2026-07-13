<%@ Page Language="c#" AutoEventWireup="false" CodeBehind="FRM_RPT_BILL_Outstanding_Recovery_Report.aspx.cs" Inherits="eDPBOS.NSDL.FRM_RPT_BILL_Outstanding_Recovery_Report" %>

<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>FRM_RPT_BILL_Outstanding_Recovery_Report</title>
    <meta name="GENERATOR" content="Microsoft Visual Studio .NET 7.1">
    <meta name="CODE_LANGUAGE" content="C#">
    <meta name="vs_defaultClientScript" content="JavaScript">
    <meta name="vs_targetSchema" content="http://schemas.microsoft.com/intellisense/ie5">
    <link href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
    <link href="css/menu.css" type="text/css" rel="stylesheet">
    <script language="Javascript" src="../core/scripts/maskcontrols.js"></script>
    <script language="Javascript" src="../core/scripts/util.js"></script>
    <script language="Javascript" src="../nsdl/scripts/util.js"></script>
    <script language="Javascript" src="../core/scripts/menu.js"></script>
    <script language="javascript">
        function cmdClear_onClick() {
            document.all("txtFromClientId").value = "";
            document.all("txtToClientId").value = "";
        }

        function addhandlers(f) {
            for (var i = 0; i < f.length; i++) {
                var e = f[i];
                // numbers  
                if (e.name == "txtFromClientId" || e.name == "txtToClientId") {
                    e.onkeypress = new Function("eventHandler('NUMBER')");
                }
            }
            return true;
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
    <style type="text/css">
        .auto-style1 {
            width: 170px;
        }
    </style>
</head>
<body onload="InitializeMenuArea();addhandlers(document.all)">
    <div style="border-top-width: 1px; border-left-width: 1px; border-left-color: white; left: 50px; visibility: visible; border-bottom-width: 1px; border-bottom-color: white; width: 70%; border-top-color: white; position: absolute; top: 5px; border-right-width: 1px; border-right-color: white">
        <form id="FRM_RPT_BILL_GST_Recovery_Report" method="post" runat="server">
            <table>
                <tr>
                    <td>
                        <asp:Label ID="lblTitle" runat="server" Width="300px" CssClass="pagetitle" BackColor="Transparent">Outstanding Recovery Report</asp:Label>
                    </td>
                </tr>
                <tr>
                    <td>
                        <asp:Label ID="lblMessage" runat="server" Width="131px" CssClass="LabelError"></asp:Label></td>
                </tr>
            </table>
            <table id="Table1" style="border-right: 1px solid; border-top: 1px solid; z-index: 101; left: 8px; border-left: 1px solid; border-bottom: 1px solid"
                cellspacing="0" cellpadding="1" width="60%" border="0">

                <tr>
                    <td>Client ID From</td>
                    <td class="auto-style1">
                        <input class="InputText" id="txtFromClientId" style="width: 111px; height: 20px" tabindex="8"
                            type="text" maxlength="8" onchange="CopyTo(this.value,'txtToClientId');" size="13"
                            name="txtFromClientId" runat="server" width="271px" height="20px">&nbsp;
                        <button class="InputButton" id="cmdClientIDFrom" style="width: 20px; height: 20px" onclick="cmdClientIDFrom_Onclick();"
                                tabindex="9" name="cmdClientIDFrom" type="button" runat="server" value="...">
                                ...</button>
                        &nbsp;&nbsp;
                    </td>
                    <td>Client ID To</td>
                    <td>
                        <input class="InputText" id="txtToClientId" style="width: 96px; height: 20px" tabindex="10"
                            type="text" maxlength="8" size="10" name="txtToClientId" runat="server" width="271px" height="20px">&nbsp;
                        <button class="InputButton" id="cmdClientIDTo" style="width: 20px; height: 20px" onclick="cmdClientIDTo_Onclick();"
                                tabindex="11" name="cmd" type="button" runat="server" value="...">
                                ...</button></td>
                </tr>
                <tr>
                    <td style="width: 113px; height: 10px" colspan="3"></td>
                </tr>
                <tr>
                    <td colspan="5" align="right">
                        <input id="hdnPrintedStny" style="width: 22px; height: 19px" type="hidden" maxlength="2"
                            size="1" value="N" name="hdnPrintedStny" runat="server">
                        <input id="hdnTopMargin" style="width: 23px; height: 19px" type="hidden" maxlength="2"
                            size="1" value="0" name="hdnTopMargin" runat="server">
                        <input id="hdnLeftMargin" style="width: 21px; height: 19px" type="hidden" maxlength="2"
                            size="1" value="0" name="hdnLeftMargin" runat="server">
                        <input id="hdnLinesPerPage" style="width: 27px; height: 19px" type="hidden" maxlength="2"
                            size="1" value="70" name="hdnLinesPerPage" runat="server">
                        <input id="hdnCharsPerRow" style="width: 25px; height: 19px" type="hidden" maxlength="2"
                            size="1" value="80" name="hdnCharsPerRow" runat="server">
                        <input id="hdnBottomMargin" style="width: 20px; height: 19px" type="hidden" maxlength="2"
                            size="1" value="0" name="hdnBottomMargin" runat="server">
                        <input id="hdnRightMargin" style="width: 20px; height: 19px" type="hidden" maxlength="2"
                            size="1" value="0" name="hdnRightMargin" runat="server"><input id="ExportType" style="width: 15px; height: 19px" type="hidden" maxlength="2" size="1"
                                value="PDF" name="ExportType" runat="server">
                        <input id="hdnFormFeed" style="width: 20px; height: 19px" type="hidden" maxlength="2" size="1"
                            value="Y" name="hdnFormFeed" runat="server">&nbsp;
							<asp:Button ID="cmdView" runat="server" CssClass="inputbutton" Text="View Report" Height="20px"
                                Width="80px" AccessKey="V"></asp:Button>&nbsp;
                        <input class="InputButton" id="cmdClear" style="width: 80px; height: 20px" accesskey="C"
                            onclick="cmdClear_onClick()" type="button" value="Clear" name="cmdClear">
                        <input id="hdnSessionUserId" type="hidden" size="1" name="Hidden1" runat="server">
                        <input id="DisplayType" style="width: 15px; height: 19px" type="hidden" maxlength="2" size="1"
                            name="DisplayType" runat="server" value="VIEW"></td>
                </tr>
            </table>
        </form>
    </div>
</body>
</html>
