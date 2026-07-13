<%@ Page language="c#" Codebehind="FRM_RPT_BILL_StatewiseGST.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.FRM_RPT_BILL_StatewiseGST" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>FRM_RPT_BILL_StatewiseGST</title>
		<meta name="GENERATOR" Content="Microsoft Visual Studio .NET 7.1">
		<meta name="CODE_LANGUAGE" Content="C#">
		<meta name="vs_defaultClientScript" content="JavaScript">
		<meta name="vs_targetSchema" content="http://schemas.microsoft.com/intellisense/ie5">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<link href="css/eDPBOSS.CSS" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
		<script>
		    function cmdClear_onClick() {
		        document.all("txtFromDate").value = "dd/mm/yyyy";
		        document.all("txtToDate").value = "dd/mm/yyyy";
		        document.all("txtFromClientId").value = "";
		        document.all("txtToClientId").value = "";
		        document.all("ddlState").value = "";
		        document.all("rdoSummary").checked = true;
		        document.all("rdbStatewise").checked = true;
		        document.getElementById("trClientId").style.display = "none";
		    }
		    function onBodyLoad() {
		        document.getElementById("ReportFormat").style.display = "none";		        
		        if (document.all("rdbStatewise").checked == true) {
		            document.getElementById("trClientId").style.display = "none"
		        }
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
		            else if (e.name == "txtBranch") {
		                e.onkeypress = new Function("eventHandler('SLIP')");
		            }
		            else {
		                e.onkeypress = new Function("eventHandler('STRING')");
		            }
		        }
		        return true;
		    }
		    function cmdSearchClient_OnClick(Dest) {
		        var retVal;
		        retVal = window.showModalDialog("../FrameBOClientHelpList.htm");
		        if (retVal != null && Dest == "FROM")
		            document.all("txtFromClientId").value = retVal.ClientId;
		        else if (retVal != null && Dest == "TO")
		            document.all("txtToClientId").value = retVal.ClientId;
		        return;
		    }
		    function OpenPrintWin() {
		        window.open("PrintFile.aspx");
		    }
		    function submitMe() {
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
		    function Statewise() {
		        if (document.getElementById("rdbStatewise").checked == true) {
		            document.getElementById("trClientId").style.display = "none";
		            document.getElementById("txtFromDate").value = "dd/mm/yyyy";
		            document.getElementById("txtToDate").value = "dd/mm/yyyy";
		            document.getElementById("txtFromClientId").value = "";
		            document.getElementById("txtToClientId").value = "";
		            document.getElementById("ddlState").value = "";
		        }
		        else if (document.getElementById("rdbClientwise").checked == true) {
		            document.getElementById("trClientId").style.display = "inline";
		            document.getElementById("txtFromDate").value = "dd/mm/yyyy";
		            document.getElementById("txtToDate").value = "dd/mm/yyyy";
		            document.getElementById("txtFromClientId").value = "";
		            document.getElementById("txtToClientId").value = "";
		            document.getElementById("ddlState").value = "";
		        }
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

		    //function cmdClientIDTo_Onclick() {
		    //    var retVal;
		    //    var oArg = new Object();
		    //    oArg.AcctType = "All";
		    //    retVal = window.showModalDialog("FrameBOClientHelpList.htm", oArg);
		    //    if (retVal == null) {
		    //        return;
		    //    }
		    //    document.all("txtToClientId").value = retVal.ClientId;
        //}

		    function cmdSearchClient_OnClick(Dest) {
		        var retVal;
		        retVal = window.showModalDialog("FrameBOClientHelpList.htm");
		        if (retVal != null && Dest == "FROM")
		            document.all("txtFromClientId").value = retVal.ClientId.substring(8, 16);
		        else if (retVal != null && Dest == "TO")
		            document.all("txtToClientId").value = retVal.ClientId.substring(8, 16);
		        return;
		    }

		</script>
		<style type="text/css">
        .auto-style6 { WIDTH: 156px; HEIGHT: 21px }
		    .auto-style7 {
                WIDTH: 169px;
                HEIGHT: 19px
            }
            .auto-style9 {
                width: 169px;
            }
            .auto-style10 {
                WIDTH: 169px;
                HEIGHT: 21px;
            }
		</style>
	</HEAD>
	<body onload="InitializeMenuArea();addhandlers(document.all);onBodyLoad()">
		<div style="Z-INDEX: 1; LEFT: 50px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 10px"
			DESIGNTIMEDRAGDROP="1141">
			<form id="FRM_RPT_BILL_StatewiseGST" method="post" runat="server">
				<table>
					<tr>
						<td>
							<asp:Label id="lblTitle" runat="server" Width="213px" CssClass="pageTitle" BackColor="Transparent">Statewise GST Report</asp:Label>
						</td>
					</tr>
					<tr>
						<td>
							<asp:Label id="lblMessage" runat="server" Width="131px" CssClass="LabelError"></asp:Label></td>
					</tr>
				</table>
				<table id="Table1" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; Z-INDEX: 101; LEFT: 8px; BORDER-LEFT: 1px solid; BORDER-BOTTOM: 1px solid"
					cellSpacing="0" cellPadding="1" width="60%" border="0">
					<TR id="ReportFormat">
						<TD style="HEIGHT: 19px"></TD>
						<TD><input type="radio" id="rdoSummary" name="RadioSel" runat="server" checked VALUE="rdoSummary">
							Summary Report</TD>
						<TD style="HEIGHT: 19px"><input type="radio" id="rdoDetails" name="RadioSel" runat="server" value="1">
							Detail Report
						</TD>
					</TR>
					<TR>
						<TD style="HEIGHT: 21px">Report Type</TD>						
						<TD class="auto-style6" style="WIDTH: 157px"><input type="radio" id="rdbStatewise" onclick="Statewise();" name="radiostate" runat="server" checked
								VALUE="rdbStatewise"> Statewise Report
						</TD>
                        <TD ><input type="radio" id="rdbClientwise" name="radiostate" onclick="Statewise();" runat="server"
								 VALUE="rdbClientwise"> Clientwise Report&nbsp;</TD>
					</TR>
					<tr>
						<TD style="WIDTH: 109px">
							Date From</TD>
						<TD class="auto-style9">
							<INPUT class="inputtext" id="txtFromDate" style="WIDTH: 87px; HEIGHT: 20px" type="text"
								maxLength="10" size="7" value="dd/mm/yyyy" name="txtFromDate" runat="server">
							<FONT color="red">*</FONT>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
						</TD>
						<TD>To <INPUT class="inputtext" id="txtToDate" style="WIDTH: 87px; HEIGHT: 20px" type="text" maxLength="10"
								size="7" value="dd/mm/yyyy" name="txtToDate" runat="server">&nbsp;<FONT color="red"><BUTTON class="InputButton" id="cmdBillPeriodDetails" style="WIDTH: 20px; HEIGHT: 20px"
									onclick="ShowBillDetailsPeriods('CDSL','GN','txtFromDate,txtToDate');" tabIndex="5" name="cmdBillPeriodDetails" type="button" value="Save">...</BUTTON>&nbsp;*</FONT>&nbsp;</TD>
					</tr>
					<TR id="trClientId">
						<TD style="WIDTH: 109px">From Client</TD>
						<TD class="auto-style9"><INPUT class="InputText" id="txtFromClientDPID" style="WIDTH: 60px; HEIGHT: 20px" tabIndex="-1"
								readOnly maxLength="8" size="4" name="txtFromClientDPID" runat="server" Height="20px">
							<INPUT class="InputText" id="txtFromClientId" onchange="addZerosToLeft(this);CopyTo(this.value,'txtToClientId');"
								style="WIDTH: 60px; HEIGHT: 20px" tabIndex="0" maxLength="8" size="4" name="txtFromClientDPID"
								runat="server" Height="20px">&nbsp;<INPUT class="InputButton" id="cmdFromSearchClient" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchClient_OnClick('FROM');"
								type="button" value="..." name="Button2"><FONT color="red">*</FONT></TD>
						<TD>
							To <INPUT class="InputText" id="txtToClientDPID" style="WIDTH: 62px; HEIGHT: 20px" tabIndex="-1"
								readOnly maxLength="8" size="5" name="txtToClientDPID" runat="server" Height="20px">
							<INPUT class="InputText" id="txtToClientId" style="WIDTH: 60px; HEIGHT: 20px" tabIndex="0"
								maxLength="8" onchange="addZerosToLeft(this)" size="4" name="txtFromClientDPID" runat="server"
								Height="20px">&nbsp;<INPUT class="InputButton" id="cmdToSearchClient" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchClient_OnClick('TO');"
								type="button" value="..." name="cmdToSearchClient"><FONT color="red">*</FONT></TD>
					</TR>
					<%--<TR id="trClientId">
						<TD style="WIDTH: 113px; HEIGHT: 10px">From Client id</TD>
						<TD style="HEIGHT: 10px">
							<P><INPUT class="inputText" id="txtFromClientId" style="WIDTH: 87px; HEIGHT: 20px" type="text"
									maxLength="8" onchange="CopyTo(this.value,'txtToClientId')" size="9" name="txtFromClientId"
									runat="server">&nbsp;<BUTTON class="InputButton" id="cmdClientIDFrom" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdClientIDFrom_Onclick();"
								tabIndex="4" name="cmdClientIDFrom" type="button" runat="server" value="...">...</BUTTON>&nbsp<FONT color="#ff6666">*&nbsp; </FONT>To&nbsp; <INPUT class="inputText" id="txtToClientId" style="WIDTH: 87px; HEIGHT: 20px" type="text"
									maxLength="8" size="8" name="txtToClientId" runat="server">&nbsp;<BUTTON class="InputButton" id="cmdClientIDTo" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdClientIDTo_Onclick();"
								tabIndex="6" name="cmd" type="button" runat="server" value="...">...</BUTTON>&nbsp;<FONT color="#ff6666">*</FONT></P>
						</TD>
					</TR>--%>
					<TR>
						<TD style="WIDTH: 113px; HEIGHT: 10px">State</TD>
						<TD colspan="3">
							<asp:DropDownList ID="ddlState" Runat="server"></asp:DropDownList>
						</TD>
					</TR>
					<TR>
						<TD colSpan="5" align="right">
							<INPUT id="hdnPrintedStny" style="WIDTH: 22px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="N" name="hdnPrintedStny" runat="server"> <INPUT id="hdnTopMargin" style="WIDTH: 23px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnTopMargin" runat="server"> <INPUT id="hdnLeftMargin" style="WIDTH: 21px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnLeftMargin" runat="server"> <INPUT id="hdnLinesPerPage" style="WIDTH: 27px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="70" name="hdnLinesPerPage" runat="server"> <INPUT id="hdnCharsPerRow" style="WIDTH: 25px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="80" name="hdnCharsPerRow" runat="server"> <INPUT id="hdnBottomMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnBottomMargin" runat="server"> <INPUT id="hdnRightMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnRightMargin" runat="server"><INPUT id="ExportType" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="PDF" name="ExportType" runat="server"> <INPUT id="hdnFormFeed" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="Y" name="hdnFormFeed" runat="server">&nbsp;
							<asp:button id="cmdView" runat="server" CssClass="inputbutton" Text="View Report" Height="20px"
								Width="80px" accessKey="V"></asp:button>&nbsp; <INPUT class="InputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="C"
								onclick="cmdClear_onClick()" type="button" value="Clear" name="cmdClear"> <INPUT id="hdnSessionUserId" type="hidden" size="1" name="Hidden1" runat="server">
							<INPUT id="DisplayType" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								name="DisplayType" runat="server" value="VIEW"></TD>
					</TR>
				</table>
			</form>
		</div>
	</body>
</HTML>
