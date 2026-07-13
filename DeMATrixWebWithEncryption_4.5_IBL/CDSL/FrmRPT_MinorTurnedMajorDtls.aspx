<%@ Page language="c#" Codebehind="FrmRPT_MinorTurnedMajorDtls.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.FrmRPT_MinorTurnedMajorDtls" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" > 

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server" >
    <title>FrmRPT_MinorTurnedMajorDtls</title>
<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
<meta content="C#" name="CODE_LANGUAGE">
<meta content="JavaScript" name="vs_defaultClientScript">
<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet" >
<LINK href="css/menu.css" type="text/css" rel="stylesheet" >
<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet" >
<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
<SCRIPT language="Javascript" src="../CDSL/scripts/util.js"></SCRIPT>
<SCRIPT language="Javascript" src="scripts/tabsheet.js"></SCRIPT>
<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
<SCRIPT language="Javascript" src="scripts/CLI_SimpleAcct.js"></SCRIPT>

    <script language="javascript">

        function configOnclick() {
            var oArg = new Object();
            var oArgType = new Object();
            oArgType.ExportType = document.all("ExportType").value;
            var oReturnValue = window.showModalDialog("RPT_ExportType.aspx", oArgType, "dialogWidth:400px;dialogHeight:300px");
            document.all("ExportType").value = oReturnValue.ExportType;
            document.all("DisplayType").value = oReturnValue.Download;
            //alert(document.all("ExportType").value);
        }
        function cmdBranchSearch_onClick() {
            var oArg = null;
            var retVal = window.showModalDialog("FrameBranchHelpList.htm", oArg);
            if (retVal != null) {
                document.all("txtBranch").value = retVal.BranchCode;
            }
        }

        function ClearFilter() {
            document.all("txtFromClientId").value = "";
            document.all("txtToClientId").value = "";
            document.all("txtBranch").value = "";
            document.all("txtFromDate").value = "dd/mm/yyyy";
            document.all("txtToDate").value = "dd/mm/yyyy";
            document.all("lstMinorType").selectedIndex = 0;
            document.all("lstStatus").selectedIndex = 0;
            //document.all("optCSV").checked = false;
        }
        function addhandlers(f) {
            for (var i = 0; i < f.length; i++) {
                var e = f[i];
                // Dates      
                if (e.name == "txtFromDate" || e.name == "txtToDate") {
                    e.onkeydown = new Function("date_onkeydown();");
                }
                else if (e.name == "txtFromClientId" || e.name == "txtToClientId" || e.name == "txtBranch") {
                    e.onkeypress = new Function("eventHandler('NUMBER')");
                }
            }
            return true;
        }

        //function cmdClientIDFrom_Onclick() {
        //    var retVal;
        //    var oArg = new Object();
        //    oArg.AcctType = "All";
        //    retVal = window.showModalDialog("FrameBOClientHelpList.htm", oArg);
        //    if (retVal == null) {
        //        return;
        //    }
        //    document.all("txtFromClientId").value = retVal.ClientId;
        //}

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

        function cmdView1_onClick() {
            var sError = "";
            if ((document.all("txtFromClientId").value != "") && (document.all("txtToClientId").value != "")) {
                if ((document.all("txtFromClientId").value.length < 8) || (document.all("txtToClientId").value.length < 8)) {
                    sError = sError + "Enter 8 digits Client ID\n";
                    document.all("txtFromClientId").focus();
                }
                else if (document.all("txtFromClientId").value > document.all("txtToClientId").value) {
                    sError = sError + "From client Id should be less than To client id.\n";
                    document.all("txtFromClientId").focus();
                }
            }
            if ((document.all("txtFromDate").value != "dd/mm/yyyy") && (document.all("txtToDate").value != "dd/mm/yyyy")) {
                var retValCompare = compareDates(document.all("txtFromDate").value, document.all("txtToDate").value);
                if (!retValCompare) {
                    sError = sError + "From date should be less than To date.\n";
                }
            }
            if ((document.all("txtFromDate").value == "dd/mm/yyyy") || (document.all("txtToDate").value == "dd/mm/yyyy")) {
                sError = sError + "Enter Valid Date range.\n";
            }
            if ((document.all("txtFromDate").value != "dd/mm/yyyy") && (document.all("txtToDate").value == "dd/mm/yyyy")) {
                sError = sError + "Enter Valid Date range.\n";
            }
            if ((document.all("txtFromDate").value == "dd/mm/yyyy") && (document.all("txtToDate").value != "dd/mm/yyyy")) {
                sError = sError + "Enter Valid Date range.\n";
            }

            if ((document.all("txtFromClientId").value != "") && (document.all("txtToClientId").value == "")) {
                sError = sError + "Enter Valid Client range.\n";
            }
            if ((document.all("txtFromClientId").value == "") && (document.all("txtToClientId").value != "")) {
                sError = sError + "Enter Valid Client range.\n";
            }

            if (sError != "") {
                alert(sError);
                return false;
            }
            Get_DP_Details();
            var ExpType = "";
            ExpType = document.all("ExportType").value;
            var xml1 = "";
            var BranchCode = "";
            var FClientId = "";
            var TClientId = "";
            var FDate = "NULL";
            var TDate = "NULL";
            var MinorType = "";
            var Status = "";
            var FClientDesc = "";
            var TClientDesc = "";
            var BranchDesc = "";
            var NomineeName = "";
            var FromDateDesc = "NULL";
            var ToDateDesc = "NULL";
            Display = document.all("DisplayType").value;

            if (document.all("txtBranch").value != "") {
                BranchCode = document.all("txtBranch").value;
                BranchDesc = document.all("txtBranch").value;
            }
            else {
                BranchCode = "NULL";
                BranchDesc = "ALL";
            }

            if (document.all("txtFromClientId").value != "") {
                FClientId = document.all("txtFromClientId").value;
                FClientDesc = document.all("txtFromClientId").value;
            }
            else {
                FClientId = "NULL";
                FClientDesc = "ALL";
            }
            if (document.all("txtToClientId").value != "") {
                TClientId = document.all("txtToClientId").value;
                TClientDesc = document.all("txtToClientId").value;
            }
            else {
                TClientId = "NULL";
                TClientDesc = "ALL";
            }
            if (document.all("txtFromDate").value != "dd/mm/yyyy") {
                FDate = document.all("TxtfromDate").value;
                FromDateDesc = document.all("TxtfromDate").value;
            }
            else {
                FDate = "NULL";
                FromDateDesc = "ALL";
            }

            if (document.all("TxtToDate").value != "dd/mm/yyyy") {
                TDate = document.all("TxtToDate").value;
                ToDateDesc = document.all("TxtToDate").value;
            }
            else {
                TDate = "NULL";
                ToDateDesc = "ALL";
            }

            MinorType = document.all("lstMinorType").value;
            MinorDesc = document.all("lstMinorType").options[document.all("lstMinorType").selectedIndex].text;

            Status = document.all("lstStatus").value;
            StatusDesc = document.all("lstStatus").options[document.all("lstStatus").selectedIndex].text;

            xml1 += "<REQUEST>";
            xml1 += "<REPORT REPORTNAME=\"XYZ\" EXPORTTYPE=\"";
            xml1 += ExpType;
            xml1 += "\" RPTNAME=\"RPT_MinorTurnedMajorDetails.rpt\">";
            xml1 += "<PARAMETERS>";
            xml1 += "<PARAM NAME=\"@BRANCH_CODE\" VALUE=\"" + BranchCode + "\" TYPE=\"STRING\" SIZE=\"6\" />";
            xml1 += "<PARAM NAME=\"@FROM_CLIENT_ID\" VALUE=\"" + FClientId + "\" TYPE=\"INT\" SIZE=\"50\" />";
            xml1 += "<PARAM NAME=\"@TO_CLIENT_ID\" VALUE=\"" + TClientId + "\" TYPE=\"INT\" SIZE=\"50\" />";
            xml1 += "<PARAM NAME=\"@FROM_DATE\" VALUE=\"" + FDate + "\" TYPE=\"DATETIME\" SIZE=\"50\" />";
            xml1 += "<PARAM NAME=\"@TO_DATE\" VALUE=\"" + TDate + "\" TYPE=\"DATETIME\" SIZE=\"50\" />";
            xml1 += "<PARAM NAME=\"@MINOR_TYPE\" VALUE=\"" + MinorType + "\" TYPE=\"STRING\" SIZE=\"3\" />";
            xml1 += "<PARAM NAME=\"@STATUS\" VALUE=\"" + Status + "\" TYPE=\"STRING\" SIZE=\"3\" />";
            xml1 += "<PARAM NAME=\"@Nominee_Name\" VALUE=\"" + NomineeName + "\" TYPE=\"STRING\" SIZE=\"300\" />";
            xml1 += "</PARAMETERS>";
            xml1 += "<FORMULAFIELDS>";
            xml1 += "<FRMFLD NAME=\"a0\" VALUE=\"" + address0 + "\" />";
            xml1 += "<FRMFLD NAME=\"a1\" VALUE=\"" + address1 + "\" />";
            xml1 += "<FRMFLD NAME=\"a2\" VALUE=\"" + address2 + "\" />";
            xml1 += "<FRMFLD NAME=\"a3\" VALUE=\"" + address3 + "\" />";
            xml1 += "<FRMFLD NAME=\"sFClientId\" VALUE=\"" + FClientDesc + "\" />";
            xml1 += "<FRMFLD NAME=\"sTClientId\" VALUE=\"" + TClientDesc + "\" />";
            xml1 += "<FRMFLD NAME=\"sBranch\" VALUE=\"" + BranchDesc + "\" />";
            xml1 += "<FRMFLD NAME=\"FDate\" VALUE=\"" + FromDateDesc + "\" />";
            xml1 += "<FRMFLD NAME=\"TDate\" VALUE=\"" + ToDateDesc + "\" />";
            xml1 += "<FRMFLD NAME=\"MinorType\" VALUE=\"" + MinorDesc + "\" />";
            xml1 += "<FRMFLD NAME=\"Status\" VALUE=\"" + StatusDesc + "\" />";
            xml1 += "</FORMULAFIELDS>";
            xml1 += "<DISPLAYSETTING TYPE=\"" + Display + "\" />";
            xml1 += "</REPORT>";
            xml1 += "</REQUEST>";
           // alert(xml1);
            document.all("Rptxml").value = escape(xml1);
            return true;
        }
        function cmdSearchClient_OnClick(Dest) {
            var retVal;
            retVal = window.showModalDialog("FrameBOClientHelpList.htm");
            if (retVal != null && Dest == "FROM")
                document.all("txtFromClientId").value = retVal.ClientId.substring(8, 16);
            else if (retVal != null && Dest == "TO")
                document.all("txtToClientId").value = retVal.ClientId.substring(8, 16);
            else if (retVal != null && Dest == "SINGLE")
                document.all("txtSingleClient").value = retVal.ClientId.substring(8, 16);
            return;
        }
        function body_onload() {
           
            var CdslDpId = window.parent.parent.frames("Header").document.all('lblCDSLDpId').innerText;
            document.all("txtFromClientDPID").value = CdslDpId;
            document.all("txtToClientDPID").value = CdslDpId;
        }
		</script>

    <style type="text/css">
        .auto-style1 {
            width: 383px;
        }
        .auto-style2 {
            width: 288px;
        }
        .auto-style3 {
            width: 91px;
        }
        .auto-style4 {
            height: 10px;
            width: 147px;
        }
        .auto-style5 {
            width: 147px;
        }
    </style>

</head>

<body language="javascript"  onload ="InitializeMenuArea();addhandlers(document.all);body_onload();">
		<DIV style="LEFT: 50px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 5px">
			<form id="FRM_RPT_MinorNomineeAttainingMajority" method="post" runat="server">
				<TABLE width="100%">
                    <tr>
                        <td></td>
                    </tr>
					<TR>
						<TD><asp:label id="lblTitle" runat="server" CssClass="PageTitle" Width="560px" BackColor="Transparent"> Minor attaining Majority</asp:label></TD>
					</TR>
					<TR>
						<TD><asp:label id="lblMessage" runat="server" CssClass="LabelError" Width="131px"></asp:label></TD>
					</TR>
				</TABLE>
				<TABLE id="Table1" style="border-style: solid; border-color: inherit; border-width: 1px; WIDTH: 857px; HEIGHT: 112px"
					cellSpacing="0" cellPadding="1" border="0">
					<TR>
						<TD class="auto-style3">Branch</TD>
						<TD class="auto-style2"><INPUT class="InputText" id="txtBranch" style="WIDTH: 128px; HEIGHT: 20px" tabIndex="1"
								type="text" maxLength="6" size="16" name="txtBranch" runat="server">&nbsp;<INPUT class="inputbutton" id="cmdSearchBranchCode" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdBranchSearch_onClick();"
								tabIndex="2" type="button" value="..." name="cmdSearchBranchCode"></TD>
						
                         
                    <TD class="auto-style4">Client Id From</td>
					<td><INPUT style="WIDTH: 63px; HEIGHT: 20px" id="txtFromClientDPID" class="inputtext" readOnly
							maxLength="16" size="5" name="txtFromClientDPID" runat="server"> <INPUT style="WIDTH: 63px; HEIGHT: 20px" id="txtFromClientId" class="inputtext" onchange="addZerosToLeft(this);CopyTo(this.value,'txtToClientId');"
							maxLength="8" runat="server"> <INPUT style="WIDTH: 20px; HEIGHT: 20px" id="cmdFromSearchClient" class="InputButton" onclick="cmdSearchClient_OnClick('FROM');"
							value="..." type="button" name="Button1">
					To	
					<INPUT style="WIDTH: 62px; HEIGHT: 20px" id="txtToClientDPID" class="inputtext" readOnly
							maxLength="16" size="5" name="txtToClientDPID" runat="server"> <INPUT style="WIDTH: 63px; HEIGHT: 20px" id="txtToClientId" name="txtToClientId" class="inputtext" onchange="addZerosToLeft(this);"
							maxLength="8" runat="server"> <INPUT style="WIDTH: 20px; HEIGHT: 20px" id="cmdToSearchClient" class="InputButton" onclick="cmdSearchClient_OnClick('TO');"
							value="..." type="button" name="Button2"></TD>
						<%--<TD style="WIDTH: 87px">Client Id From</TD><TD><INPUT class="InputText" id="txtFromClientId" style="WIDTH: 87px; HEIGHT: 20px" tabIndex="3"
								type="text" maxLength="8" onchange="CopyTo(this.value,'txtToClientId')" size="9" name="txtFromClientId"
								runat="server">&nbsp;<BUTTON class="InputButton" id="cmdClientIDFrom" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdClientIDFrom_Onclick();"
								tabIndex="4" name="cmdClientIDFrom" type="button" runat="server" value="...">...</BUTTON>&nbsp;To
							<INPUT class="InputText" id="txtToClientId" style="WIDTH: 85px; HEIGHT: 20px" tabIndex="5"
								type="text" maxLength="8" size="8" name="txtToClientId" runat="server">&nbsp;<BUTTON class="InputButton" id="cmdClientIDTo" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdClientIDTo_Onclick();"
								tabIndex="6" name="cmd" type="button" runat="server" value="...">...</BUTTON></TD>--%>
					</TR>
					<TR>
						<TD class="auto-style3">Minor Type</TD>
						<TD class="auto-style2"><SELECT id="lstMinorType" style="WIDTH: 152px" tabIndex="7" name="lstMinorType" runat="server">
								<OPTION value="MH" selected>Minor Holder</OPTION>
								<OPTION value="MN">Minor Nominee</OPTION>
								<OPTION value="MHN">Minor Holder Or Nominee</OPTION>
							</SELECT></TD>
						<TD class="auto-style5">Status</TD>
						<TD class="auto-style1"><SELECT id="lstStatus" style="WIDTH: 136px" tabIndex="8" name="lstStatus" runat="server">
								<OPTION value="ALL" selected>ALL</OPTION>
								<OPTION value="R">Guardian Removed</OPTION>
								<OPTION value="NR">Guardian not Removed</OPTION>
							</SELECT></TD>
					</TR>
					<TR>
						<TD class="auto-style3">Date From</TD>
						<TD class="auto-style2"><INPUT class="InputText" id="txtFromDate" style="HEIGHT: 20px" tabIndex="9" type="text"
								maxLength="10" size="12" value="dd/mm/yyyy" name="txtFromDate" runat="server"><FONT color="red">*</FONT>&nbsp; 
							Date To <INPUT class="InputText" id="txtToDate" style="WIDTH: 85px; HEIGHT: 20px" tabIndex="10"
								type="text" maxLength="10" size="12" value="dd/mm/yyyy" name="txtToDate" runat="server"><FONT color="red">*</FONT>&nbsp;&nbsp;</TD>
						<TD class="auto-style5"></TD>
						<TD class="auto-style1"></TD>
					</TR>
					<TR>
						<TD align="right" colSpan="4"><%--<INPUT id=optCSV type=radio value=optCSV name=ReportType runat="server">&nbsp;CSV&nbsp;--%>
                            <INPUT id="hdnSessionUserId" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="hdnSessionUserId"
							runat="server"><INPUT id="hdnReportName" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" name="hdnBottomMargin" runat="server"><INPUT id="RptXml" style="WIDTH: 32px; HEIGHT: 19px" type="hidden" size="1" name="RptXml"
								runat="server"><INPUT id="ExportType" style="WIDTH: 19px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="PDF" name="ExportType" runat="server"><INPUT id="hdnPrintedStny" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="N" name="hdnPrintedStny" runat="server"><INPUT id="DisplayType" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="Y" name="DisplayType" runat="server"> <INPUT class="InputButton" id="cmdView1" style="WIDTH: 88px; HEIGHT: 20px" onclick="return cmdView1_onClick();"
								tabIndex="11" type="submit" value="View Report" name="cmdView1" runat="server">&nbsp;<INPUT class="InputButton" id="cmdConfig" style="WIDTH: 80px; HEIGHT: 20px" onclick="configOnclick();"
								tabIndex="12" type="button" value="Config" name="cmdConfig">&nbsp;<INPUT class="inputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="C"
								onclick="ClearFilter()" tabIndex="13" type="button" value="Clear" name="cmdClear">
						</TD>
                        <td>
                            <INPUT id=hdnCharsPerRow style="WIDTH: 27px; HEIGHT: 19px" type=hidden maxLength=2 size=1 value=125 name=hdnCharsPerRow runat="server">
                            <INPUT id=hdnLinesPerPage style="WIDTH: 29px; HEIGHT: 19px" type=hidden maxLength=2 size=1 value=53 name=hdnLinesPerPage runat="server">
                        </td>
					</TR>
					<TR>
						<TD align="right" colSpan="4">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
						</TD>
					</TR>
				</TABLE>
			</form>
		</DIV>
	</body>
</html>
