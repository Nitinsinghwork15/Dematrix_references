<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="frmBSDA_EligibilityChecking.aspx.cs" Inherits="eDPBOS.NSDL.frmBSDA_EligibilityChecking" %>

<!DOCTYPE html>
<html>
<head>
    <title>BSDA Eligibility Checking</title>
    <meta name="GENERATOR" content="Microsoft Visual Studio 7.0">
		<meta name="CODE_LANGUAGE" content="C#">
		<meta name="vs_defaultClientScript" content="JavaScript">
		<meta name="vs_targetSchema" content="http://schemas.microsoft.com/intellisense/ie5">
		<link rel="stylesheet" type="text/css" href="css/eDPBOSS.css">
		<link rel="stylesheet" type="text/css" href="css/menu.css">
		<link rel="stylesheet" type="text/css" href="css/tabsheet.css">
		<script language="Javascript" src="../core/scripts/menu.js"></script>
		<script language="Javascript" src="../core/scripts/DefaultValues.js"></script>
		<script language="Javascript" src="scripts/util.js"></script>
		<script language="Javascript" src="../Core/scripts/util.js"></script>
		<script language="Javascript" src="scripts/tabsheet.js"></script>
		<script language="Javascript" src="scripts/IndividualAccnt.js"></script>
		<script language="Javascript" src="scripts/validations.js"></script>
    <style type="text/css">
        .auto-style1 {
            HEIGHT: 26px
        }
    </style>
    <script language="javascript">
        var bServerError = false;
        function body_onload() {
            InitializeMenuArea();           
        }

        function Validate() {
            debugger;
            if (document.getElementById("MyFile").value == "") {
                document.getElementById("lblMessage").value = "Please browse file to Upload.";
                alert("Please browse file to Upload.");
                return false;
            } else {
                return true;
            }            
        }

    </script>
</head>
<body class="body" onload="body_onload()" leftmargin="0" topmargin="0">
    <div style="z-index: 1; position: absolute; width: 95%; visibility: visible; top: 10px; left: 30px">
        <asp:Label ID="Label1" runat="server" CssClass="PageTitle" Width="360px" Font-Size="Small"
            Font-Bold="True">BSDA Eligibility Checking</asp:Label>        
        <form id="BulkUploadHelplist" method="post" runat="server">
            <div>
                <table>
                    <tr>
                        <td>
                            <asp:Label ID="lblMessage" Width="99%" Font-Bold="True" ForeColor="#0000ff" runat="server"></asp:Label>
                            
                        </td>

                    </tr>
                    <tr>
                        <td class="auto-style1">
                            <input id="MyFile" size="35" type="file" runat="server" name="MyFile">&nbsp;<input type="submit" onclick="return Validate();" runat="server" id="cmdBulkUpload" name="cmdBulkUpload" value="Upload">
                        </td>
                    </tr>
                    <tr>
                        <td colspan="2">
                            <asp:Label ID="lblStatus" runat="server" Width="500px"></asp:Label>&nbsp;<input id="hdnFileName" type="hidden" runat="server" name="hdnFileName">&nbsp;<input id="hdnStatus" style="width: 16px; height: 19px" type="hidden" size="1" name="hdnStatus"
                                runat="server">
                        </td>
                    </tr>
                    <tr>
                        <td align="right">
                            <input type="button" runat="server" id="btnPreview" name="btnPreview" visible="false" value="Preview">
                            <input type="button" runat="server" id="btnDownload" name="btnDownload" visible="false" value="Download">
                        </td>
                    </tr>
                    <tr>
                        <td><asp:Label ID="lblReportpath" Width="99%" Font-Bold="True" ForeColor="#0000ff" runat="server"></asp:Label><br />
                            <asp:Label ID="lblReportpath1" Width="99%" Font-Bold="True" ForeColor="#0000ff" runat="server"></asp:Label>
                        </td>
                    </tr>                    
                    <tr>
                        <td>
                            <asp:Button ID="cmdFirst" AccessKey="[" runat="server" Width="20px" CssClass="InputButton" Height="20px"
                                Text="<<" Visible="False"></asp:Button>&nbsp;<asp:Button ID="cmdPrev" AccessKey="," runat="server" Width="20px" DESIGNTIMEDRAGDROP="84" CssClass="inputButton"
                                    Height="20px" Text="<" Visible="False"></asp:Button>&nbsp;<asp:Label ID="lblPageDetails" runat="server" Width="208px"></asp:Label><asp:Button ID="cmdNext" AccessKey="." runat="server" Width="20px" CssClass="inputButton" Height="20px"
                                        Text=">" Visible="False"></asp:Button>
                            <asp:Button ID="cmdLast" AccessKey="]" runat="server" Width="20px" CssClass="InputButton" Height="20px"
                                Text=">>" Visible="False"></asp:Button><asp:Label ID="lblTotRecs" runat="server" Width="168px"></asp:Label>&nbsp;<input id="hdnCurrentPage" style="width: 32px; height: 19px" type="hidden" size="1" name="hdnCurrentPage"
                                    runat="server">
                            <input id="htxtAcctType" style="width: 32px; height: 19px" type="hidden" size="1" name="htxtAcctType"
                                runat="server">
                            <input id="hdnNumberOfRecords" style="width: 24px; height: 19px" type="hidden" size="1"
                                name="hdnNumberOfRecords" runat="server">&nbsp;
                            <input id="hdnLastPage" style="width: 24px; height: 16px" type="hidden" size="1" name="currentpg"
                                runat="server">&nbsp;<input id="hdbBillRateCode" style="width: 24px; height: 16px" type="hidden" size="1" name="hdbBillRateCode"
                                    runat="server"><input id="hdnAcctType" style="width: 24px; height: 16px" type="hidden" size="1" name="hdnAcctType"
                                        runat="server">
                            <input id="currentpg" style="width: 32px; height: 16px" type="hidden" size="1" name="currentpg" runat="server"></td>
                    </tr>
                    <tr>
                        <td>
                            <asp:Label ID="Label2" Visible="false" Width="99%" Font-Bold="True" ForeColor="#0000ff" runat="server">Updated BSDA Records</asp:Label></td>
                    </tr>
                    <tr>
                        <td>
                            <asp:Xml ID="XmlBSDARemoved" runat="server" TransformSource="css/XmlBSDARemoved.xslt"></asp:Xml>
                        </td>
                    </tr>
                    <tr>
                        <td>
                            <asp:Label ID="Label3" Visible="false" Width="99%" Font-Bold="True" ForeColor="#0000ff" runat="server">Removed BSDA Records</asp:Label></td>
                    </tr>
                    <tr>
                        <td>
                            <asp:Xml ID="XmlBSDAUpdated" runat="server" TransformSource="css/XmlBSDAUpdated.xslt"></asp:Xml>
                        </td>
                    </tr>
                </table>
            </div>
        </form>
        <div></div>
        <%--<div style="z-index: 100; border-bottom: #ffffcc 1px solid; position: absolute; filter: CheckerBoard; border-left: #ffffcc 1px solid; background-color: #ffffcc; width: 300px; visibility: hidden; border-top: #ffffcc 1px solid; top: 5px; border-right: #ffffcc 1px solid; left: 28px"
            id="errorDialog" runat="server">
            <table id="TblerrorHeader">
                <tr>
                    <th>
                        <font color="#0000f">Validation summary&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 
								&nbsp;&nbsp;&nbsp;</font></th>
                    <th>
                        <a accesskey="V" id="DisplayErrDialog" onclick="return cmd_DisplayErrDialog_onclick()"
                            href="#" name="DisplayErrDialog">V </a>
                    </th>
                </tr>
                <tr>
                    <th>
                        <table style="display: none" id="Tblerror" runat="server">
                        </table>
                    </th>
                </tr>
            </table>
        </div>--%>
    </div>
</body>
</html>
