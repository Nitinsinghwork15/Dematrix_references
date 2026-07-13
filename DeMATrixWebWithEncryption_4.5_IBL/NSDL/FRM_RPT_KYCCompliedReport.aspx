<%@ Page language="c#" Codebehind="FRM_RPT_KYCCompliedReport.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.FRM_RPT_KYCCompliedReport" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" > 

<html>
  <head>
    <title>FRM_RPT_KYCCompliedReport</title>
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/tabsheet.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/IndividualAccnt.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<script>


		    function CopyTo(mVal, ctrl) {
		        document.all(ctrl).value = mVal;
		    }

		    function configOnclick() {
		        var oArg = new Object();
		        var oArgType = new Object();
		        oArgType.ExportType = document.all("ExportType").value;
		        var oReturnValue = window.showModalDialog("RPT_ExportType.aspx", oArgType, "dialogWidth:400px;dialogHeight:300px");
		        document.all("ExportType").value = oReturnValue.ExportType;
		        document.all("DisplayType").value = oReturnValue.Download;
		    }

		    function ClearFilter() {
		        document.all("txtFromKRAId").value = "";
		        document.all("txtToKRAId").value = "";
		        document.all("txtHolderName").value = "";
		        document.all("txtPAN").value = "";
		        document.all("txtFromEntry").value = "dd/mm/yyyy";
		        document.all("txtToEntry").value = "dd/mm/yyyy";
		        document.all("lstKRAStatus").selectedIndex = 0;
		        document.all("lstKRAType").selectedIndex = 0;
		        document.all("lstTATRange").selectedIndex = 0;
		        document.all("optSummary").checked = true;
		        document.all("lstReportType").selectedIndex = 0;
		        document.all("optDaywise").checked = true;
		        EnableDisable();
		    }

		    function cmdView_onClick() {
		        var sRetValue = true
		        var txtFromEntry = document.all("txtFromEntry").value;
		        var txtToEntry = document.all("txtToEntry").value;

		        var txtFromKRAId = document.all("txtFromKRAId").value;
		        var txtToKRAId = document.all("txtToKRAId").value;

		        var sError = "";


		        if ((txtFromKRAId == "" && txtToKRAId != "") || (txtToKRAId == "" && txtFromKRAId != "")) {
		            sError = sError + "Enter valid KRA Id range" + "\n";
		        }
		        if (txtFromKRAId != "" && txtToKRAId != "") {
		            if (parseInt(txtFromKRAId) > parseInt(txtToKRAId))
		                sError = sError + "To KRA Id must be greater than From KRA Id" + "\n";
		        }


		        if ((txtFromEntry == "dd/mm/yyyy" && txtToEntry != "dd/mm/yyyy") || (txtToEntry == "dd/mm/yyyy" && txtFromEntry != "dd/mm/yyyy")) {
		            sError = sError + "Enter valid Entry date range" + "\n";
		        }

		        if (txtFromEntry != "dd/mm/yyyy" && txtToEntry != "dd/mm/yyyy") {
		            if ((isDate(txtFromEntry, 'dd/mm/yyyy')) && isDate(txtToEntry, 'dd/mm/yyyy')) {
		                if (!compareDates(txtFromEntry, txtToEntry)) {
		                    sError = sError + "Entry To date must be greater than Entry From date" + "\n";

		                }
		            }
		            else {
		                return false;
		            }
		        }

		        if (sError != "") {
		            alert(sError);
		            return false;
		        }
		        return true;     
                
		    }
		    function body_onload() {
		        //alert(document.all("hdnMode").value)

		        if (document.all("hdnMode").value == "NDML" || document.all("hdnMode").value == "CKYC") {
		            loadjscssfile("../NSDL/css/eDPBOSS.css", "css");
		            loadjscssfile("../NSDL/css/tabsheet.css", "css");
		            loadjscssfile("../NSDL/css/menu.css", "css");
		        }
		        else {
		            loadjscssfile("../CDSL/css/eDPBOSS.css", "css");
		            loadjscssfile("../CDSL/css/tabsheet.css", "css");
		            loadjscssfile("../CDSL/css/menu.css", "css");
		        }

		        EnableDisable();

		        //Hide KYC Status Combo
		        document.all("lstKRAStatus").selectedIndex = 0;
		        //document.all("tdKYCStatus").style.display="none";
		        //document.all("lstKRAStatus").style.display = "none";
		        document.all("spKYCStatus").style.display = "none";		       
		    }

		    function UserHelplistEnableDisble()
		    {
		        alert(1);
		        if (document.all("lstReportType").value == "USERWISE_REPORTUSERWISE_REPORT")
		        {
		            //document.all("lstReportType").style.display = "none";
		            //document.all("lstReportType")

		            document.all("lstReportType").parentElement.parentElement.style["display"] = "none";
		        }
		    }
		    function loadjscssfile(filename, filetype) {
		        if (filetype == "js") { //if filename is a external JavaScript file
		            var fileref = document.createElement('script')
		            fileref.setAttribute("type", "text/javascript")
		            fileref.setAttribute("src", filename)
		        }
		        else if (filetype == "css") { //if filename is an external CSS file
		            var fileref = document.createElement("link")
		            fileref.setAttribute("rel", "stylesheet")
		            fileref.setAttribute("type", "text/css")
		            fileref.setAttribute("href", filename)
		        }
		        if (typeof fileref != "undefined")
		            document.getElementsByTagName("head")[0].appendChild(fileref)
		    }

		    function addhandlers(f) {
		        for (var i = 0; i < f.length; i++) {
		            var e = f[i];

		            // Dates        
		            if (e.name == "txtFromEntry" ||
                     e.name == "txtToEntry") {
		                e.onkeydown = new Function("date_onkeydown();");
		            }
		            else if (e.name == "txtHolderName") {
		                e.onkeypress = new Function("eventHandler('STRING')");
		            }
		            else if (
                    e.name == "txtFromKRAId" ||
                    e.name == "txtToKRAId"
                    ) {
		                e.onkeypress = new Function("eventHandler('NUMBER')");
		            }

		            if (e.name == "txtPAN") {
		                e.onkeypress = new Function("eventHandler('PAN','')");
		            }
		        }
		        return true;
		    }

		    function EnableDisable() {
		        //Hide KYC Status Combo
		        document.all("lstKRAStatus").selectedIndex = 0;
		        //document.all("tdKYCStatus").style.display="none";
		      //  document.all("lstKRAStatus").style.display = "none";
		        document.all("spKYCStatus").style.display = "none";


		        if (document.all("lstReportType").value == "PAN_WISE_REPORT") {
		            //alert("Statuswise");
		            if (document.all("optDetails").checked == true) {
		                //alert("Statuswise details");
		                document.all("trTAT").style.display = "inline";
		                document.all("lstTATRange").selectedIndex = 0;
		                document.all("lstTATRange").disabled = true;
		                document.all("optDaywise").checked = false;
		                document.all("optDaywise").disabled = true;
		                document.all("optKRAwise").checked = true;
		                document.all("optKRAwise").disabled = true;
		                document.all("trPAN").style.display = "inline";
		                document.all("txtFromKRAId").disabled = false;
		                document.all("txtToKRAId").disabled = false;
		            }
		            else {
		                //alert("Statuswise summary");
		                document.all("trTAT").style.display = "none";
		                document.all("trPAN").style.display = "none";
		                document.all("txtFromKRAId").disabled = true;
		                document.all("txtToKRAId").disabled = true;
		            }
		        }
		        else {
		            if (document.all("optDetails").checked == true) {
		                //alert("TATwise");
		                document.all("trTAT").style.display = "inline";
		                document.all("lstTATRange").disabled = false;
		                document.all("optDaywise").checked = true;
		                document.all("optKRAwise").disabled = false;
		                document.all("optDaywise").disabled = false;
		                document.all("trPAN").style.display = "inline";
		                document.all("txtFromKRAId").disabled = false;
		                document.all("txtToKRAId").disabled = false;
		            }
		            else {
		                document.all("trPAN").style.display = "none";
		                document.all("txtFromKRAId").disabled = true;
		                document.all("txtToKRAId").disabled = true;
		                document.all("trTAT").style.display = "inline";
		                document.all("optKRAwise").disabled = false;
		                document.all("optDaywise").disabled = false;

		            }
		        }
		    }

		    function cmdSearchUsers_onclick() {
		        var retVal;
		        retVal = window.showModalDialog("../Core/frameUserList.htm");

		        if (retVal == null)
		            return;

		        document.all("txtUserId").value = retVal.UserId;
		    }
		</script>

  </head>
  <body onload="InitializeMenuArea();addhandlers(document.all);body_onload();">
	<DIV style="Z-INDEX: 1; LEFT: 50px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 5px; HEIGHT: 200px">
    <form id="FRM_RPT_KYCCompliedReport" method="post" runat="server">
				<TABLE id="Table1" cellSpacing="0" cellPadding="0" width="100%" border="0">
					<TR>
						<TD style="HEIGHT: 10px"><asp:label id="lblTitle" runat="server" CssClass="PageTitle" Width="334px">KYC Complied Report</asp:label><INPUT id="hdnFilterFlag" style="WIDTH: 18px; HEIGHT: 19px" type="hidden" size="1" name="Hidden1"
								runat="server"> <INPUT id="hdnDematDispatch" style="WIDTH: 18px; HEIGHT: 19px" type="hidden" size="1" name="hdnDematDispatch"
								runat="server"> <INPUT id="hdnDematDispatchAddress" style="WIDTH: 18px; HEIGHT: 19px" type="hidden" size="1"
								name="hdnDematDispatch" runat="server"> <INPUT id="hdnPanel" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="hdnDematDispatch"
								runat="server"> <INPUT id="hdnCourierPin" style="WIDTH: 18px; HEIGHT: 19px" type="hidden" size="1" name="hdnCourierPin"
								runat="server"> <INPUT id="hdnDispatchMode" style="WIDTH: 18px; HEIGHT: 19px" type="hidden" size="1" name="hdnDematDispatch"
								runat="server"> <INPUT id="hdnDocType" style="WIDTH: 8px; HEIGHT: 19px" type="hidden" size="1" name="hdnDematDispatch"
								runat="server"><INPUT id="hdnMode" style="WIDTH: 8px; HEIGHT: 19px" type="hidden" size="1" name="hdnMode"
								runat="server"><INPUT id="hdnKRAType" style="WIDTH: 8px; HEIGHT: 19px" type="hidden" size="1" name="hdnMode"
								runat="server"></TD>
					</TR>
					<TR>
						<TD><asp:label id="lblMessage" runat="server" ForeColor="Red" WIDTH="444px"></asp:label>&nbsp;&nbsp;&nbsp;</TD>
					</TR>
					<tr>
						<td style="HEIGHT: 80px">
							<TABLE id="pnltbHeader" style="BORDER-RIGHT: lightsteelblue 1px solid; BORDER-TOP: lightsteelblue 1px solid; BORDER-LEFT: lightsteelblue 1px solid; BORDER-BOTTOM: lightsteelblue 1px solid"
								cellSpacing="1" cellPadding="1" width="100%" border="0">
								<TR>
									<TD>Report Type</TD>
									<TD colSpan="3"><SELECT id="lstReportType" style="WIDTH: 238px" name="lstReportType" runat="server" >
											<OPTION value="USERWISE_REPORT" selected>User wise Report</OPTION>
											<OPTION value="PAN_WISE_REPORT">PAN wise Report</OPTION>
                                        											
										</SELECT></TD>
								

								<TR>
									<TD style="WIDTH: 165px" width="165">Report Category</TD>
									<TD style="WIDTH: 259px" colSpan="2">
										<INPUT id="optSummary" type="radio" CHECKED value="optSummary" name="RadioGroup" onclick="EnableDisable();"
											runat="server">&nbsp;Summary&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
										<INPUT id="optDetails" type="radio" value="optDetails" name="RadioGroup" onclick="EnableDisable();"
											runat="server">&nbsp;Details</TD>
									<TD style="WIDTH: 291px">
										<span id="spKYCStatus">
											<%--<asp:dropdownlist id=lstKRAStatus style="DISPLAY: none" runat="server" Width="248px" DataValueField="KYC_STATUS_CODE" DataTextField="DESCRIPTION" DataSource="<%# oDTKYCStatus %>" Height="20px">
											</asp:dropdownlist>--%>
										</span>
									</TD>
								</TR>
                                
                                <tr id="UserTr">
					                <TD style="WIDTH: 107px">User</TD>
					                <TD style="HEIGHT: 15px" colSpan="3"><INPUT class="InputText" id="txtUserId" style="WIDTH: 80px; HEIGHT: 20px" maxLength="8"
							                size="8" name="txtUserId" runat="server">&nbsp;<BUTTON class="InputButton" id="txtSearchUser" style="WIDTH: 20px" onclick="cmdSearchUsers_onclick();"
							                name="cmdSaveBtn" type="button" runat="server">...</BUTTON>&nbsp;&nbsp;</TD>
				                </tr>

								<TR>
									<td style="WIDTH: 165px" width="165">KRA&nbsp;Type</td>
									<td style="WIDTH: 259px"><asp:dropdownlist id="lstKRAType" style="WIDTH: 238px" name="lstKRAType" runat="server" AutoPostBack="true" OnSelectedIndexChanged="lstKRAType_SelectedIndexChanged">
										
										</asp:dropdownlist></td>
									<td style="WIDTH: 172px" width="172">Entry Date From</td>
									<td style="WIDTH: 291px"><INPUT class="InputText" id="txtFromEntry" style="WIDTH: 80px; HEIGHT: 20px" tabIndex="0"
											type="text" maxLength="10" size="8" value="dd/mm/yyyy" name="txtFromEntry" runat="server">&nbsp;To
										<INPUT class="InputText" id="txtToEntry" style="WIDTH: 80px; HEIGHT: 20px" tabIndex="0"
											type="text" maxLength="10" size="8" value="dd/mm/yyyy" name="txtToEntry" runat="server"></FONT></td>
								</TR>
								<tr id="trPAN">
									<TD style="WIDTH: 165px" width="165">PAN</TD>
									<TD style="WIDTH: 259px" width="259"><INPUT class="InputText" id="txtPAN" style="WIDTH: 88px; HEIGHT: 20px" type="text" maxLength="10"
											size="9" name="txtPAN" runat="server"></TD>
									<TD style="WIDTH: 172px" width="172">Holder Name</TD>
									<TD style="WIDTH: 291px" width="291"><INPUT class="InputText" id="txtHolderName" style="WIDTH: 264px; HEIGHT: 20px" tabIndex="0"
											type="text" maxLength="105" size="38" name="txtHolderName" runat="server"></TD>
								</tr>
								<TR>
									<TD style="WIDTH: 165px">KRA&nbsp;Acknowledge&nbsp;No. From</TD>
									<TD style="WIDTH: 259px"><INPUT class="InputText" id="txtFromKRAId" style="WIDTH: 88px; HEIGHT: 20px" type="text"
											maxLength="16" onchange="CopyTo(this.value,'txtToKRAId')" size="9" name="txtFromKRAId" runat="server">&nbsp; 
										To <INPUT class="InputText" id="txtToKRAId" style="WIDTH: 88px; HEIGHT: 20px" type="text"
											maxLength="16" size="9" name="txtToKRAId" runat="server"></TD>
									<TD style="WIDTH: 142px">KYC Status</TD>
									<TD style="WIDTH: 234px"><asp:dropdownlist id=lstKRAStatus  runat="server" Width="248px" DataValueField="KYC_STATUS_CODE" DataTextField="DESCRIPTION" DataSource="<%# oDTKYCStatus %>" Height="20px" >
											</asp:dropdownlist></TD>
								</TR>
								<TR id="trTAT">
									<TD style="WIDTH: 165px">Sort Order</TD>
									<TD style="WIDTH: 259px"><INPUT id="optDaywise" type="radio" CHECKED value="optDaywise" name="sort" runat="server">&nbsp;Daywise&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<INPUT id="optKRAwise" type="radio" value="optKRAwise" name="sort" runat="server">&nbsp;KRAwise</TD>
									<TD style="WIDTH: 172px; display:none">TAT Range</TD>
									<TD style="WIDTH: 291px; display:none"><SELECT id="lstTATRange" style="WIDTH: 238px" name="lstTATRange" runat="server">
											<OPTION value="ALL" selected>ALL</OPTION>
											<OPTION value="LT30">Less than 30</OPTION>
											<OPTION value="BTN30AND60">Between 30 to 60</OPTION>
											<OPTION value="BTN60AND90">Between 60 to 90</OPTION>
											<OPTION value="ABOVE90">Above 90</OPTION>
										</SELECT></TD>
								</TR>
								<TR>
									<TD align="right" colSpan="4"><INPUT id="HdnDpId" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
											name="HdnDpId" runat="server"><INPUT id="hdnReportName" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
											size="1" name="hdnBottomMargin" runat="server"><INPUT id="RptXml" style="WIDTH: 32px; HEIGHT: 19px" type="hidden" size="1" name="RptXml"
											runat="server"><INPUT id="ExportType" style="WIDTH: 19px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
											value="PDF" name="ExportType" runat="server"><INPUT id="DisplayType" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
											value="Y" name="DisplayType" runat="server"><INPUT class="InputButton" id="cmdView" style="WIDTH: 88px; HEIGHT: 20px" onclick="return cmdView_onClick();"
											tabIndex="0" type="submit" value="View Report" name="cmdView" runat="server" accessKey="V">&nbsp;<%--<INPUT class="InputButton" id="cmdConfig" style="WIDTH: 80px; HEIGHT: 20px" onclick="configOnclick();"
											tabIndex="0" type="button" value="Config" name="cmdConfig" accessKey="F">--%>&nbsp;<INPUT class="inputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="C"
											onclick="ClearFilter()" tabIndex="0" type="button" value="Clear" name="cmdClear"></TD>
								</TR>
							</TABLE>
						</td>
					</TR></TABLE>
        
     </form>
	</DIV>
  </body>
</html>
