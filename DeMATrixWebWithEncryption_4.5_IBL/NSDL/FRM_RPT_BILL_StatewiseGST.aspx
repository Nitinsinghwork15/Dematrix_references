<%@ Page language="c#" Codebehind="FRM_RPT_BILL_StatewiseGST.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.FRM_RPT_BILL_StatewiseGST" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>FRM_RPT_BILL_StatewiseGST</title>
		<meta name="GENERATOR" Content="Microsoft Visual Studio .NET 7.1">
		<meta name="CODE_LANGUAGE" Content="C#">
		<meta name="vs_defaultClientScript" content="JavaScript">
		<meta name="vs_targetSchema" content="http://schemas.microsoft.com/intellisense/ie5">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../nsdl/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<script language="javascript">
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
		        //document.getElementById("trClientId").style.display = "none";
		        //document.all("rdbStatewise").checked = true;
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
                WIDTH: 129px;
                HEIGHT: 21px;
            }
        .auto-style3 { WIDTH: 129px; 
HEIGHT: 10px
            }
		    .auto-style4 {
                width: 129px;
            }
		</style>
	</HEAD>
	<body onload="InitializeMenuArea();addhandlers(document.all);onBodyLoad()">
		<DIV style="BORDER-TOP-WIDTH: 1px; BORDER-LEFT-WIDTH: 1px; BORDER-LEFT-COLOR: white; LEFT: 50px; VISIBILITY: visible; BORDER-BOTTOM-WIDTH: 1px; BORDER-BOTTOM-COLOR: white; WIDTH: 95%; BORDER-TOP-COLOR: white; POSITION: absolute; TOP: 5px; BORDER-RIGHT-WIDTH: 1px; BORDER-RIGHT-COLOR: white">
			<form id="FRM_RPT_BILL_ServiceTax" method="post" runat="server">
				<table>
					<TR>
						<TD>
							<asp:Label id="lblTitle" runat="server" Width="213px" CssClass="pagetitle" BackColor="Transparent">Statewise GST Report</asp:Label>
						</TD>
					</TR>
					<TR>
						<TD>
							<asp:Label id="lblMessage" runat="server" Width="131px" CssClass="LabelError"></asp:Label></TD>
					</TR>
				</table>
				<TABLE id="Table1" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; Z-INDEX: 101; LEFT: 8px; BORDER-LEFT: 1px solid; BORDER-BOTTOM: 1px solid"
					cellSpacing="0" cellPadding="1" width="60%" border="0">
					<TR id="ReportFormat">
						<TD style="HEIGHT: 21px"></TD>
						<TD class="auto-style1"><input type="radio" id="rdoSummary" name="RadioSel" runat="server" checked VALUE="rdoSummary">
							Summary Report&nbsp;</TD>
						<TD><input type="radio" id="rdoDetails" name="RadioSel" runat="server" VALUE="rdoDetails">
							Detail Report
						</TD>
					</TR>
					<TR>
						<TD style="HEIGHT: 21px">Report Type</TD>
                        <TD class="auto-style4"><input type="radio" id="rdbStatewise" onclick="Statewise();" name="radiostate" runat="server"
							checked	VALUE="rdbStatewise"> Statewise Report
						</TD>
						<TD ><input type="radio" id="rdbClientwise" name="radiostate" onclick="Statewise();" runat="server"
								 VALUE="rdbClientwise"> Clientwise Report&nbsp;</TD>						
					</TR>
					<tr>
						<TD style="WIDTH: 113px; HEIGHT: 10px">Date From</TD>
						<TD class="auto-style4" ><INPUT class="inputtext" id="txtFromDate" style="WIDTH: 87px; HEIGHT: 20px" type="text"
								maxLength="10" size="7" value="dd/mm/yyyy" name="txtFromDate" runat="server">
							<FONT color="red">*</FONT>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
						</TD>
						<TD>To&nbsp; <INPUT class="inputtext" id="txtToDate" style="WIDTH: 87px; HEIGHT: 20px" type="text" maxLength="10"
								size="7" value="dd/mm/yyyy" name="txtToDate" runat="server">&nbsp;<FONT color="red"><BUTTON class="InputButton" id="cmdBillPeriodDetails" style="WIDTH: 20px; HEIGHT: 20px"
									onclick="ShowBillDetailsPeriods('NSDL','GN','txtFromDate,txtToDate');" tabIndex="5" name="cmdBillPeriodDetails" type="button" value="Save">...</BUTTON>&nbsp;*</FONT>&nbsp;</TD>
					</tr>
					<TR id="trClientId">
						<TD style="WIDTH: 113px; HEIGHT: 10px">From Client id</TD>
						<TD class="auto-style3">
							<P><INPUT class="inputText" id="txtFromClientId" style="WIDTH: 87px; HEIGHT: 20px" type="text"
									maxLength="8" onchange="CopyTo(this.value,'txtToClientId')" size="9" name="txtFromClientId"
									runat="server">&nbsp;<BUTTON class="InputButton" id="cmdClientIDFrom" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdClientIDFrom_Onclick();"
									tabIndex="4" name="cmdClientIDFrom" type="button" runat="server" value="...">...</BUTTON>&nbsp;<FONT color="#ff6666">*
								</FONT>
							</P>
						</TD>
						<TD>
							<p>
								To&nbsp; <INPUT class="inputText" id="txtToClientId" style="WIDTH: 87px; HEIGHT: 20px" type="text"
									maxLength="8" size="8" name="txtToClientId" runat="server">&nbsp;<BUTTON class="InputButton" id="cmdClientIDTo" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdClientIDTo_Onclick();"
									tabIndex="6" name="cmd" type="button" runat="server" value="...">...</BUTTON>&nbsp;<FONT color="#ff6666">*</FONT></p>
						</TD>
					</TR>
					<TR>
						<TD style="WIDTH: 113px; HEIGHT: 10px">State</TD>
						<TD style="HEIGHT: 10px" colspan="3">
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
				</TABLE>
			</form>
		</DIV>
	</body>
</HTML>
