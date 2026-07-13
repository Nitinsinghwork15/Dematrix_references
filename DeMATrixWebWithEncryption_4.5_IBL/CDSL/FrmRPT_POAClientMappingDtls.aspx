<%@ Page language="c#" Codebehind="FrmRPT_POAClientMappingDtls.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.FrmRPT_POAClientMappingDtls" %>
<!DOCTYPE html>
<HTML>
	<HEAD id="Head1">
		<title></title>
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
	<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
        <SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../Core/Scripts/maskcontrols.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/tabsheet.js"></SCRIPT>
        <script language="javascript">
        function cmdSearchClient_OnClick(Dest) {

            var oArg = new Object();
            retVal = window.showModalDialog("FrameBOClientHelpList.htm", oArg);
            if (retVal != null && Dest == "FROM")
                document.all("txtFromClient").value = retVal.ClientId;
            else if (retVal != null && Dest == "TO")
                document.all("txtToClient").value = retVal.ClientId;
            return;
        }
        
        function ClearFilter() {
            document.all("txtFromClient").value = "";
            document.all("txtToClient").value = "";          
            document.all("txtFromBusinessDate").value = "dd/mm/yyyy";
            document.all("txtToBusinessDate").value = "dd/mm/yyyy";
            document.all("txtAsonDate").value = "dd/mm/yyyy";
           
            
        }
        function configOnclick() {
            var oArg = new Object();
            var oArgType = new Object();       
            
            oArgType.ExportType = document.all("ExportType").value;
            var oReturnValue = window.showModalDialog("../nsdl/RPT_ExportType.aspx", oArgType, "dialogWidth:400px;dialogHeight:300px");
            document.all("ExportType").value = oReturnValue.ExportType;
            document.all("DisplayType").value = oReturnValue.Download;
            
        }
        function ValidateForm() {            
            var sError = "";

            var FromDate = document.all("txtFromBusinessDate").value;
            var ToDate = document.all("txtToBusinessDate").value;

            if (!ValidateDate(FromDate)) {
                sError = sError + "Invalid Serach Filter From Date \n";
            }

            if (!ValidateDate(ToDate)) {
                sError = sError + " Invalid Serach Filter To Date \n";
            }


            if ((FromDate == "dd/mm/yyyy" && ToDate != "dd/mm/yyyy") || (ToDate == "dd/mm/yyyy" && FromDate != "dd/mm/yyyy")) {
                sError = sError + "Enter Valid Date Range \n";
            }

            if ((isDate(FromDate, 'dd/mm/yyyy')) && isDate(ToDate, 'dd/mm/yyyy')) {
                if (!compareDates(FromDate, ToDate)) {
                    sError = sError + "To Date Must be Greater than From Date \n";

                }
            }
        }
		</script>
		<style type="text/css">
        .auto-style1 { WIDTH: 189px }
        #FRMRPT_POAClientMappingDtls { HEIGHT: 268px }
		</style>
	</HEAD>
	<body onload="InitializeMenuArea();">
		<DIV style="Z-INDEX: 1; LEFT: 50px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 10px">
			<form id="FRMRPT_POAClientMappingDtls" method="post" runat="server">
				<div style="FLOAT: left; WIDTH: 57%; TOP: 0px; Heigth: 500px">
					<input id="hdnbenifistatus" type="hidden" runat="server" NAME="hdnbenifistatus">
					<fieldset>
						<TABLE>
							<TR>
								<TD><asp:label id="lblTitle" runat="server" CssClass="PageTitle" Width="281px" Height="23px">
										<font size="2">POA Client Mapping Details Report</font></asp:label></TD>
							</TR>
							<tr>
								<td></td>
							</tr>
							<tr>
								<td></td>
							</tr>
							<TR>
								<TD><asp:label id="lblMsg" runat="server" Width="199px" ForeColor="Black"></asp:label></TD>
							</TR>
						</TABLE>
						<table style="WIDTH: 100%; heigth: 500px">
							<tr>
								<td class="auto-style1">Date From</td>
								<td><INPUT class="InputText" id="txtFromBusinessDate" onkeydown="date_onkeydown()" style="WIDTH:75px; HEIGHT:16px"
										type="text" maxLength="10" value="dd/mm/yyyy" runat="server" NAME="txtFromBusinessDate">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 
									To&nbsp; <INPUT class="InputText" id="txtToBusinessDate" onkeydown="date_onkeydown()" style="WIDTH:75px; HEIGHT:16px"
										type="text" maxLength="10" value="dd/mm/yyyy" runat="server" NAME="txtToBusinessDate">
								</td>
							</tr>
							<tr>
								<td class="auto-style1">As on Date</td>
								<td><INPUT class="InputText" id="txtAsonDate" onkeydown="date_onkeydown()" style="WIDTH:75px; HEIGHT:16px"
										type="text" maxLength="10" value="dd/mm/yyyy" runat="server" NAME="txtAsonDate"></td>
							</tr>
							<tr>
								<td class="auto-style1">Client ID</td>
								<td><input class="InputText" id="txtFromClient" type="text" style="HEIGHT:16px" maxLength="16"
										onchange="CopyTo(this.value,'txtToClient');" name="txtFromClient" size="17" runat="server">&nbsp;<INPUT class="InputButton" id="cmdFromSearchClient" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchClient_OnClick('FROM');"
										type="button" value="...">&nbsp; To <INPUT class="InputText" id="txtToClient" type="text" style="HEIGHT:16px" maxLength="16"
										name="txtToClient" size="17" runat="server">&nbsp;<INPUT class="InputButton" id="cmdToSearchClient" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchClient_OnClick('TO');"
										type="button" value="...">
								</td>
							</tr>
							<tr>
								<td vAlign="top" class="auto-style1">Selective Beneficiary Status</td>
								<td>
									<div id="divcheck" runat="server"></div>
								</td>
								<td></td>
								<td></td>
							</tr>
							<tr>
								<td class="auto-style1"></td>
							</tr>
							<tr>
								<td class="auto-style1"></td>
							</tr>
							<tr>
								<td class="auto-style1"></td>
							</tr>
							<tr>
								<td class="auto-style1"></td>
							</tr>
							<tr>
								<td class="auto-style1">
								</td>
							</tr>
							<TR>
								<TD class="auto-style1"></TD>
								<TD style="HEIGHT: 12px" colSpan="3"><INPUT id="ExportType" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
										value="PDF" name="ExportType" runat="server"><INPUT id="hdnLeftMargin" style="WIDTH: 14px; HEIGHT: 19px" type="hidden" maxLength="2"
										size="1" value="0" name="hdnLeftMargin" runat="server"><INPUT id="hdnLinesPerPage" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
										size="1" value="75" name="hdnLinesPerPage" runat="server"><INPUT id="hdnPrintedStny" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" maxLength="2"
										size="1" value="N" name="hdnPrintedStny" runat="server"><INPUT id="hdnCharsPerRow" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
										size="1" value="90" name="hdnCharsPerRow" runat="server"><INPUT id="hdnTopMargin" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2"
										size="1" value="2" name="hdnTopMargin" runat="server"><INPUT id="hdnBottomMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
										size="1" value="0" name="hdnBottomMargin" runat="server"><INPUT id="hdnRightMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
										size="1" value="0" name="hdnRightMargin" runat="server"><INPUT id="hdnFormFeed" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
										value="Y" name="hdnFormFeed" runat="server"><INPUT id="DisplayType" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
										value="VIEW" name="DisplayType" runat="server"></TD>
							</TR>
							<TR>
								<TD colspan="4" align="right" height="20">
									<INPUT class="inputbutton" id="cmdViewReport" style="WIDTH: 80px; HEIGHT: 20px" accessKey="V"
										onclick="return ValidateForm();" type="submit" value="View Report" name="cmdViewReport"
										runat="server">&nbsp;<INPUT class="inputButton" id="cmdConfig" style="WIDTH: 80px; HEIGHT: 20px" accessKey="F"
										onclick="configOnclick()" type="button" value="Configure" name="cmdConfig"> <INPUT class="inputbutton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="c"
										onclick="ClearFilter()" type="button" value="Clear" name="cmdClear"><INPUT id="hdnSessionUserId" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="hdnSessionUserId"
										runat="server"></TD>
							</TR>
						</table>
					</fieldset>
				</div>
			</form>
		</DIV>
	</body>
</HTML>
