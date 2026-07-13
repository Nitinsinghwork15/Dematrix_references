<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="FRM_RPT_Dormant_ClientDetails.aspx.cs" Inherits="eDPBOS.NSDL.FRM_RPT_Dormant_ClientDetails" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<!DOCTYPE html>
<html>
<head runat="server">
    <title>Dormant Client Details</title>
    
		<meta content="Microsoft Visual Studio .NET 7.1" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../cdsl/script/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../scripts/util.js"></SCRIPT>
		<script>
		    function onLoad() {
		        InitializeMenuArea();
		    }

		    function cmdClearOnclick() {
		        document.all("txtBranch").value = "";
		        document.all("txtFromClientId").value = "";
		        document.all("txtToClientId").value = "";
		        document.all("txtFromDate").value = "dd/mm/yyyy";
		        document.all("txtToDate").value = "dd/mm/yyyy";
		    }

		    function submitMe() {

		        var retVal = false;
		        var sFromDate = document.all("txtFromDate").value;
		        var sToDate = document.all("txtToDate").value;

		        if (sFromDate == "dd/mm/yyyy") {
		            //alert("Enter From Date")
		            retVal = false;
		        }
		        if (sFromDate == "dd/mm/yyyy") {
		            //alert("Enter To Date")
		            retVal = false;
		        }

		        retVal = isDate(sFromDate, "dd/MM/yyyy")
					&& isDate(sToDate, "dd/MM/yyyy");

		        if (!retVal) {
		            alert("Enter valid date range")
		        }
		        if (retVal) {
		            var retValCompare = compareDates(sFromDate, sToDate);
		            if (!retValCompare) {
		                alert("Error, From Date is greater than To Date.");
		                return (retValCompare);
		            }
		        }

		        return (retVal);

		    }

		    function configOnclick() {
		        var oArg = new Object();
		        var oArgType = new Object();

		            oArgType.ExportType = document.all("ExportType").value;
		            var oReturnValue = window.showModalDialog("../../nsdl/RPT_ExportType.aspx", oArgType, "dialogWidth:400px;dialogHeight:300px");
		            //SetReportConfig(oRetValue);
		            //SetReportConfig(oReturnValue);
		            //SetReportTypeConfig(oReturnValue);

		            document.all("ExportType").value = oReturnValue.ExportType;
		            document.all("DisplayType").value = oReturnValue.Download;

		            //document.all("ExportType").value = "EXCEL";
		            //alert(document.all("ExportType").value)
		    }

		    function cmdSearchBranch_onclick() {
		        var oArg = null;
		        var retVal = window.showModalDialog("../nsdl/FrameBranchHelpList.htm", oArg);
		        if (retVal != null) {
		            document.all("txtBranch").value = retVal.BranchCode;
		        }
		    }

		    function addhandlers(f) {
		        for (var i = 0; i < f.length; i++) {
		            var e = f[i];

		            // Dates        
		            if (e.name == "txtFromDate" ||
                        e.name == "txtToDate") {
		                //old event e.onkeypress = new Function ("eventHandler('DATE')") ;		
		                e.onkeydown = new Function("date_onkeydown();");
		            }
		            else if (e.name == "txtFromClientId" ||
                        e.name == "txtToClientId"
                        || e.name == "txtBranch") {
		                e.onkeypress = new Function("eventHandler('NUMBER')");
		            }
		        }
		        return true;
		    }

		    function callFuncs()
		    {
		        onLoad();
		        addhandlers(document.all);
		        return true;
		    }
		</script>
</head>
<body  onload="callFuncs()">
    <div style="Z-INDEX: 1; POSITION: absolute; WIDTH: 94%; VISIBILITY: visible; TOP: 5px; LEFT: 50px">
    <form id="form1" runat="server">
    <div>
        <TABLE id="Table1" style="LEFT: 8px" cellSpacing="0" cellPadding="0" width="100%" border="0">
				<TR>
					<TD><asp:label id="lblTitle" runat="server" Width="264px" CssClass="pagetitle">Dormant Clients Details</asp:label></TD>
				</TR>
				<TR>
					<TD align="left">&nbsp;
						<asp:label id="lblMessage" runat="server" Width="261px" CssClass="LabelError"></asp:label>
						<INPUT id="hdnSessionUserId" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="hdnSessionUserId" runat="server"></TD>
				</TR>
			</TABLE>
        <table style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; WIDTH: 406px; BORDER-BOTTOM: 1px solid; HEIGHT: 138px" cellPadding="1">
				<tr>
					<td>Branch</td>
					<td>
						<INPUT class="inputtext" id="txtBranch" style="WIDTH: 80px; HEIGHT: 20px" type="text" maxLength="6" size="8" name="txtBranch" runat="server">&nbsp;
						<INPUT class="inputbutton" id="cmdSearchBranch" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchBranch_onclick()" type="button" value="..." name="cmdSearchLocations" runat="server"></td>
				</tr>
				<tr>
					<td>Client Id From</td>
					<td>
						<INPUT class="InputText" id="txtFromClientId" onchange="CopyTo(this.value,'txtToClientId');" style="WIDTH: 80px; HEIGHT: 20px" type="text" maxLength="8" size="8" name="txtFromDate" runat="server">&nbsp;&nbsp; 
						To&nbsp; <INPUT class="InputText" id="txtToClientId" style="WIDTH: 80px; HEIGHT: 20px" type="text" maxLength="8" size="8" name="txtFromDate" runat="server"></td>
				</tr>
				<tr>
					<td>Date&nbsp;From</td>
					<td>
						<INPUT class="InputText" id="txtFromDate" style="WIDTH: 80px; HEIGHT: 20px" type="text" maxLength="10" size="8" value="dd/mm/yyyy" name="txtFromDate" runat="server">&nbsp;&nbsp; 
						To&nbsp; <INPUT class="InputText" id="txtToDate" style="WIDTH: 81px; HEIGHT: 20px" type="text" maxLength="10" size="8" value="dd/mm/yyyy" name="txtToDate" runat="server"></td>
				</tr>
				<TR>
					<TD colSpan="2" align="right">
						<INPUT id="hdnLeftMargin" style="WIDTH: 21px; HEIGHT: 19px" type="hidden" maxLength="2" size="1" value="2" name="hdnLeftMargin" runat="server">
						<INPUT id="hdnLinesPerPage" style="WIDTH: 29px; HEIGHT: 19px" type="hidden" maxLength="2" size="1" value="75" name="hdnLinesPerPage" runat="server">
						<INPUT id="hdnPrintedStny" style="WIDTH: 24px; HEIGHT: 19px" type="hidden" maxLength="2" size="1" value="N" name="hdnPrintedStny" runat="server">
						<INPUT id="hdnCharsPerRow" style="WIDTH: 27px; HEIGHT: 19px" type="hidden" maxLength="2" size="1" value="80" name="hdnCharsPerRow" runat="server">
						<INPUT id="hdnTopMargin" style="WIDTH: 25px; HEIGHT: 19px" type="hidden" maxLength="2" size="1" value="2" name="hdnTopMargin" runat="server">
						<INPUT id="hdnBottomMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1" value="0" name="hdnBottomMargin" runat="server">
						<INPUT id="hdnRightMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1" value="0" name="hdnRightMargin" runat="server">
						<INPUT id="hdnFormFeed" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1" value="Y" name="hdnFormFeed" runat="server">
						<INPUT id="DisplayType" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"	name="DisplayType" runat="server" value="VIEW">&nbsp;
						<INPUT id="ExportType" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1" value="PDF" name="ExportType" runat="server">
						<asp:button id="cmdView" accessKey="v" runat="server" CssClass="inputbutton" Width="80px" Text="View Report" Height="20px"></asp:button>
						<INPUT class="inputButton" id="cmdConfig" style="WIDTH: 80px; HEIGHT: 20px" accessKey="f" onclick="configOnclick()" type="button" value="Configure" name="cmdConfig">
						<INPUT class="inputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="C" onclick="cmdClearOnclick()" type="button" value="Clear" name="cmdClear"></TD>
				</TR>
			</table>
    </div>
    </form>
        </div>
</body>
</html>
