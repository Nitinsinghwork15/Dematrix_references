<%@ Page Language="C#"  AutoEventWireup="true" CodeBehind="Instruction_By_Fax.aspx.cs" Inherits="eDPBOS.NSDL.Instruction_By_Fax" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN">
<%--added by mayur--%>
<HTML>
	<HEAD>
		<title>Fax</title>
		<meta name="GENERATOR" content="Microsoft Visual Studio .NET 7.1">
		<meta name="CODE_LANGUAGE" content="C#">
		<meta name="vs_defaultClientScript" content="JavaScript">
		<meta name="vs_targetSchema" content="http://schemas.microsoft.com/intellisense/ie5">
		<LINK rel="stylesheet" type="text/css" href="css/eDPBOSS.css">
		<LINK rel="stylesheet" type="text/css" href="css/menu.css">
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../nsdl/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<script language="javascript">

            function cmdSearchBranch_onclick() {
                var oArg = null;
                var retVal = window.showModalDialog("FrameBranchHelpList.htm", oArg);
                if (retVal != null) {
                    document.all("txtBranch").value = retVal.BranchCode;
                }
            }
            function cmdSearchClient_OnClick(Dest) {
                var oArg = new Object();
                retVal = window.showModalDialog("FrameBOClientHelpList.htm", oArg);
                if (retVal != null && Dest == "FROM") {
                    document.all("txtFromClient").value = retVal.ClientId;
                    document.all("txtToClient").value = retVal.ClientId;
                }
                else if (retVal != null && Dest == "TO")
                    document.all("txtToClient").value = retVal.ClientId;
                return;
            }

            function cmdClear_onclick() {
                document.all("lstInstructionCode").selectedIndex = 0;
                document.all("lstInstructionCode").selectedIndex = 0;
                document.all("txtFromClient").value = "";
                document.all("txtToClient").value = "";
                document.all("txtInstFromDate").value = "dd/mm/yyyy";
                document.all("txtInstToDate").value = "dd/mm/yyyy";
                document.all("txtExeDtFrom").value = "dd/mm/yyyy";
                document.all("txtExeDtTo").value = "dd/mm/yyyy";
               
                return;
            }
            function addhandlers(f) {
                for (var i = 0; i < f.length; i++) {
                    var e = f[i];
                    if (e.name == "txtFromClient" || e.name == "txtToClient") {
                        e.onkeypress = new Function("eventHandler('NUMBER')");
                    }
                    else if (e.name == "txtInstFromDate" || e.name == "txtInstToDate" || e.name == "txtExeDtFrom" || e.name == "txtExeDtTo") {
                        e.onkeydown = new Function("date_onkeydown();");
                        
                    }
                }
                return true;
            }
            function cmdView_onClick() {
                var Errors = "";
                var sFromCliId = document.all("txtFromClient").value;
                var sToCliId = document.all("txtToClient").value;
                var FromDate = document.all("txtInstFromDate").value;
                var ToDate = document.all("txtInstToDate").value;
                var ExeFromDate = document.all("txtExeDtFrom").value;
                var ExeToDate = document.all("txtExeDtTo").value;


                if (trim(sFromCliId) == "" && trim(sToCliId) != "") {
                    Errors = Errors + "Invalid Client Id range.\n";
                    document.all("txtFromClient").focus();
                }
                else if (trim(sFromCliId) != "" && trim(sToCliId) == "") {
                    Errors = Errors + "Invalid Client Id range.\n";
                    document.all("txtFromClient").focus();

                }
                else if (trim(sFromCliId) != "" && trim(sToCliId) != "") {
                    var ClientIdFrom = parseInt(trim(sFromCliId));
                    var ClientIdTo = parseInt(trim(sToCliId));

                    if (ClientIdFrom > ClientIdTo) {
                        Errors = Errors + "Client Id From cannot be greater than Client To.\n";
                        document.all("txtFromClient").focus();
                    }

                }
                if (!ValidateDate(FromDate))
                    Errors = Errors + "\n Invalid Serach Filter From Date";
                if (FromDate != "dd/mm/yyyy" || ToDate != "dd/mm/yyyy") {
                    if (FromDate == "dd/mm/yyyy") {
                        alert("Enter valid Instruction From Date");
                        return false;
                    }
                    if (ToDate == "dd/mm/yyyy") {
                        alert("Enter valid Instruction To Date");
                        return false;
                    }

                }
                if (!ValidateDate(ToDate))
                    Errors = Errors + "\n Invalid Serach Filter To Date";
                if ((FromDate != "dd/mm/yyyy") || (ToDate != "dd/mm/yyyy")) {
                    var retValCompare = compareDates(FromDate, ToDate);
                    if (retValCompare == false) {
                        alert("Error, Instruction Date From is greater than Instruction To Date.");
                        return false;
                    }
                }
                if (ExeFromDate != "dd/mm/yyyy" || ExeToDate != "dd/mm/yyyy") {
                    if (ExeFromDate == "dd/mm/yyyy") {
                        alert("Enter valid From Execution Date");
                        return false;
                    }
                    if (ExeToDate == "dd/mm/yyyy") {
                        alert("Enter valid Execution To Date");
                        return false;
                    }

                }
                if (!ValidateDate(ExeToDate))
                    Errors = Errors + "\n Invalid Serach Filter To Date";
                if ((ExeFromDate != "dd/mm/yyyy") || (ExeToDate != "dd/mm/yyyy")) {
                    var retValCompare = compareDates(ExeFromDate, ExeToDate);
                    if (retValCompare == false) {
                        alert("Error, Execution Date From is greater than Execution To Date.");
                        return false;
                    }
                }
                if (sToCliId == "" && sFromCliId == "" && ExeFromDate == "dd/mm/yyyy" && ExeToDate == "dd/mm/yyyy" && FromDate == "dd/mm/yyyy" && ToDate == "dd/mm/yyyy") {
                    alert("Enter either valid Client id or Execution Date or Instruction Entry Date.");
                    return false;
                }
                if (Errors != "") {
                    alert(Errors);
                    return false;
                }

                var INST_CODE;
                var ClientIdFrom;
                var ClientIdTo;
                var FromDate;
                var ToDate;
                var FromExecDate;
                var ToExecDate;
                var ReportType;
                var Display;

                //if (document.all("OPtSum").checked == true)
                //    //ReportType = "S";
                ////else
                //    ReportType = "D";
                if (document.all("lstInstructionCode").value != "ALL")
                    INST_CODE = document.all("lstInstructionCode").value;
                else
                    INST_CODE = "ALL";
                if (document.all("txtFromClient").value != "")
                    ClientIdFrom = document.all("txtFromClient").value;
                else
                    ClientIdFrom = null;
                if (document.all("txtToClient").value != "")
                    ClientIdTo = document.all("txtToClient").value;
                else
                    ClientIdTo = null;
                if (document.all("txtInstFromDate").value != "dd/mm/yyyy")
                    FromDate = document.all("txtInstFromDate").value;
                else
                    FromDate = null;
                if (document.all("txtInstToDate").value != "dd/mm/yyyy")
                    ToDate = document.all("txtInstToDate").value;
                else
                    ToDate = null;
                //if (document.all("txtBranch").value != "")
                //    BranchCode = document.all("txtBranch").value;
                //else
                //    BranchCode = null;
                if (document.all("txtExeDtFrom").value != "dd/mm/yyyy")
                    FromExecDate = document.all("txtExeDtFrom").value;
                else
                    FromExecDate = null;
                if (document.all("txtExeDtTo").value != "dd/mm/yyyy")
                    ToExecDate = document.all("txtExeDtTo").value;
                else
                    ToExecDate = null;
                //if (document.all("txtHighValueLimit").value != "")
                //    HighValueLimit = document.all("txtHighValueLimit").value;
                //else
                //    HighValueLimit = "0";
                Display = document.all("DisplayType").value;
                //var ExpType = document.all("ExportType").value
                var xml1 = "";
                xml1 += "<REQUEST>";
                xml1 += "<REPORT REPORTNAME=\"XYZ\" EXPORTTYPE=\"";
                //xml1 += ExpType;
                //if (document.all("OPtDtl").checked)
                //    xml1 += "\" RPTNAME=\"\">";
                //else
                xml1 += "\" RPTNAME=\"RPT_InstructionByFaxReports.rpt\">";
                xml1 += "<PARAMETERS>";
                xml1 += "<PARAM NAME=\"@INST_CODE\" VALUE=\"" + INST_CODE + "\" TYPE=\"STRING\" SIZE=\"3\" />";
                xml1 += "<PARAM NAME=\"@FromClientId\" VALUE=\"" + ClientIdFrom + "\" TYPE=\"INT\" />";
                xml1 += "<PARAM NAME=\"@ToClientId\" VALUE=\"" + ClientIdTo + "\" TYPE=\"INT\" />";
                //xml1 += "<PARAM NAME=\"@BranchCode\" VALUE=\"" + BranchCode + "\" TYPE=\"CHAR\" SIZE=\"6\" />";
                xml1 += "<PARAM NAME=\"@businessDateFrom\" VALUE=\"" + FromExecDate + "\" TYPE=\"DATETIME\" SIZE=\"8\" />";
                xml1 += "<PARAM NAME=\"@businessDateTo\" VALUE=\"" + ToExecDate + "\" TYPE=\"DATETIME\" SIZE=\"8\" />";
                xml1 += "<PARAM NAME=\"@exeDateFrom\" VALUE=\"" + FromDate + "\" TYPE=\"DATETIME\" SIZE=\"8\" />";
                xml1 += "<PARAM NAME=\"@exeDateTo\" VALUE=\"" + ToDate + "\" TYPE=\"DATETIME\" SIZE=\"8\" />";
                //xml1 += "<PARAM NAME=\"@TransAmount\" VALUE=\"" + HighValueLimit + "\" TYPE=\"NUMERIC\" SIZE=\"18\" />";
                xml1 += "<PARAM NAME=\"@Report_type\" VALUE=\"" + ReportType + "\" TYPE=\"CHAR\" SIZE=\"1\" />";
                xml1 += "</PARAMETERS>";
                xml1 += "<DISPLAYSETTING TYPE=\"" + Display + "\" />";
                xml1 += "</REPORT>";
                xml1 += "</REQUEST>";
                //alert(xml1);
                document.all("Rptxml").value = escape(xml1);
                return true;
            }


                function optReportType_Click() {
                    var IsDisabled = document.getElementById("OPtSum").checked;
                    document.all("txtFromClient").disabled = IsDisabled;
                    document.all("txtToClient").disabled = IsDisabled;
                    document.all("cmdFromSearchClient").disabled = IsDisabled;
                    document.all("cmdToSearchClient").disabled = IsDisabled;
                    document.all("lstExceptionType").disabled = IsDisabled;
                }
            //}
            //function addhandlers(f) {
            //    for (var i = 0; i < f.length; i++) {
            //        var e = f[i];
            //        if (e.type == "text") {
            //            //SetBlankValue(e);
            //            //  e.onfocus = new Function ("SetControlFocus(this)") ;	
            //            //  e.onblur = new Function ("SetBlankValue(this)") ;	
            //        }

            //        // Dates        
            //        if (e.name == "txtRecievedOnFrom" ||
            //            e.name == "txtExecutionDate" ||
            //            e.name == "txtRecievedOnTo") {

            //            e.onkeydown = new Function("date_onkeydown();");
            //        }
            //        // numbers  

            //        else if (e.name == "txtInstCount" || e.name == "txtSlipNo" || e.name == "txtNoOfAnnexture") {
            //            e.onkeypress = new Function("eventHandler('NUMBER')");
            //        }
            //        else if (e.name == "txtSeries") {
            //            e.onkeypress = new Function("eventHandler('SLIP')");
            //        }
            //        else if (e.name == "txtSearchSlipSeries") {
            //            e.onkeypress = new Function("eventHandler('FILTER')");
            //        }
            //        else if (e.name == "txtSearchSlipNo") {
            //            e.onkeypress = new Function("eventHandler('NUMBER_FILTER')");
            //        }
            //        else if (e.name == "txtLocation" || e.name == "txtSearchClientId") {
            //            e.onkeypress = new Function("eventHandler('NUMBER')");
            //        }

            //    }
            //    return true;
            //    }
            function body_onload() {
                //var businessDate = window.parent.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;
                //if(document.all("txtInstFromDate").value == "dd/mm/yyyy")
                //{
                //	document.all("txtInstFromDate").value =  businessDate;
                //	document.all("txtInstToDate").value= businessDate;
                //}
            }


            //<SCRIPT>
       </SCRIPT>
	    <style type="text/css">
            .auto-style1 {
                height: 17px;
                width: 412px;
            }
            .auto-style2 {
                height: 23px;
                width: 412px;
            }
            .auto-style6 {
                width: 500px;
                height: 145px;
            }
        </style>
	</HEAD>
    <body onload="InitializeMenuArea();addhandlers(document.all);body_onload()">
		<DIV style="POSITION: absolute; WIDTH: 95%; VISIBILITY: visible; TOP: 5px; LEFT: 50px">
			<form id="Instruction_By_Fax" method="post" runat="server">
				<table>
					<TR>
						<TD style="HEIGHT: 20px" colSpan="3"><asp:label id="Label1" runat="server" Width="264px" CssClass="pagetitle">Instruction By Fax Reports</asp:label></TD>
					</TR>
					<TR>
						<TD style="HEIGHT: 20px" colSpan="3"><asp:label id="lblMessage" runat="server" Width="142px" CssClass="LabelError"></asp:label><INPUT style="WIDTH: 16px; HEIGHT: 20px" id="hdnSessionUserId" size="1" type="hidden" name="Hidden1"
								runat="server"></TD>
					</TR>
				</table>
				<TABLE style="border-style: solid; border-color: inherit; border-width: 1px;"
					id="Table2" border="0" cellSpacing="0" cellPadding="1" class="auto-style6">

                    
                    <TR>
						<TD style="HEIGHT: 17px">Instruction Type</TD>
						<TD class="auto-style1"><SELECT style="WIDTH: 145px" id="lstInstructionCode" name="lstInstructionCode" runat="server">
								<OPTION selected></OPTION>
							</SELECT>
						</TD>
					</TR>
                    					<TR>
						<TD style="WIDTH: 130px; HEIGHT: 23px">Client Id</TD>
						<TD class="auto-style2"><%--<INPUT style="Z-INDEX: 0; WIDTH: 70px; HEIGHT: 20px" id="txtFromClientDPID" class="inputtext"
								readOnly maxLength="16" size="6" name="txtFromDPID" runat="server">&nbsp;--%><INPUT style="Z-INDEX: 0; WIDTH: 75px; HEIGHT: 20px" id="txtFromClient" class="inputtext"
								onchange="addZerosToLeft(this);CopyTo(this.value,'txtToClient');" maxLength="8" name="txtFromClient" runat="server">&nbsp;<INPUT style="Z-INDEX: 0; WIDTH: 20px; HEIGHT: 20px" id="cmdFromSearchClient" class="InputButton"
								onclick="cmdSearchClient_OnClick('FROM');" value="..." type="button" name="cmdFromSearchClient">&nbsp;To
							<%--<INPUT style="Z-INDEX: 0; WIDTH: 70px; HEIGHT: 20px" id="txtToClientDPID" class="inputtext"
								readOnly maxLength="16" size="6" name="txtToClientDPID" runat="server">--%> <INPUT style="Z-INDEX: 0; WIDTH: 79px; HEIGHT: 20px" id="txtToClient" class="inputtext"
								onchange="addZerosToLeft(this);" maxLength="8" size="7" name="txtToClient" runat="server">&nbsp;<INPUT style="Z-INDEX: 0; WIDTH: 20px; HEIGHT: 20px" id="cmdToSearchClient" class="InputButton"
								onclick="cmdSearchClient_OnClick('TO');" value="..." type="button" name="cmdToSearchClient"></TD>
					</TR>
                   <%--<td width="30%"><INPUT class="InputText" id="txtSlipSeries" style="WIDTH: 46px; HEIGHT: 20px" tabIndex="1"
											maxLength="8" size="6" name="txtSlipSeries" runat="server">--%>


                    	<%--<td width="20%">Inst&nb;</td>
									<td width="30%"><INPUT class="InputText" id="txtSlipSrNo" style="WIDTH: 74px; HEIGHT: 20px" tabIndex="2"
											size="7" name="txtSlipSrNo" runat="server">--%>
                    <%--<TR>
                    <TD style="HEIGHT: 23px">Slip No</TD>
									<TD class="auto-style2"><INPUT class="InputText" id="id="txtSeries" style="WIDTH: 55px; HEIGHT: 20px" tabIndex="2"
											size="3" name="txtSeries" runat="server"><INPUT class="InputText" id="txtSlipNo" style="WIDTH: 80px; HEIGHT: 20px" tabIndex="2"
														 size="8" name="txtSlipNo" runat="server"></TD>
                                        </TR>--%>
                    <%--<TR>
                    <TD style="HEIGHT: 23px">Slip No</TD>
									<TD class="auto-style2"><INPUT class="InputText" id="txtSeries" style="WIDTH: 55px; HEIGHT: 20px" tabIndex="2"
											size="3" name="txtSeries" runat="server"><INPUT class="InputText" id="txtSlipNo" style="WIDTH: 80px; HEIGHT: 20px" tabIndex="2"
														 size="8" name="txtSlipNo" runat="server"></TD>
                                        </TR>--%>
                    	<TR>
												<TD style="HEIGHT: 23px">Slip No</TD>
												<TD class="auto-style2"><INPUT class="InputText" id="txtSeries" style="WIDTH: 55px; HEIGHT: 20px" maxLength="8" size="3" name="txtSeries" runat="server">
                                                    <INPUT class="InputText" id="txtSlipNo" style="WIDTH: 80px; HEIGHT: 20px" maxLength="10" size="8" name="txtSlipNo" runat="server"></TD>
                            </TR>
                    <TR>
						<TD style="HEIGHT: 17px">Entry Date Range</TD>
						<TD style="HEIGHT: 17px"><INPUT style="WIDTH: 77px; HEIGHT: 19px" id="txtInstFromDate" class="inputtext" tabIndex="13" value="dd/mm/yyyy"
								maxLength="10" size="8" name="txtInstFromDate" runat="server"> To <INPUT style="WIDTH: 77px; HEIGHT: 19px" id="txtInstToDate" class="inputtext" tabIndex="13" value="dd/mm/yyyy"
								maxLength="10" size="8" name="txtInstToDate" runat="server"></TD>
					</TR>

               
					<TR>
						<TD style="HEIGHT: 17px">Execution Date Range</TD>
						<TD class="auto-style1"><INPUT style="WIDTH: 77px; HEIGHT: 19px" id="txtExeDtFrom" class="inputtext" value="dd/mm/yyyy"
								maxLength="10" size="8" name="txtExeDtFrom" runat="server"> To <INPUT style="WIDTH: 77px; HEIGHT: 19px" id="txtExeDtTo" class="inputtext" value="dd/mm/yyyy"
								maxLength="10" size="8" name="txtExeDtTo" runat="server"></TD>
					</TR>
                    <TR>
						<TD colSpan="6" align="right"><INPUT style="Z-INDEX: 0; WIDTH: 32px; HEIGHT: 19px" id="RptXml" size="1" type="hidden" name="RptXml" runat="server">
                            <INPUT style="Z-INDEX: 0; WIDTH: 32px; HEIGHT: 19px" id="ExportType" size="1" type="hidden" name="ExportType" runat="server">
                            <INPUT style="WIDTH: 20px; HEIGHT: 19px" id="hdnBottomMargin" value="0" maxLength="2" size="1"
								type="hidden" name="hdnBottomMargin" runat="server"> <INPUT style="WIDTH: 20px; HEIGHT: 19px" id="hdnRightMargin" value="0" maxLength="2" size="1"
								type="hidden" name="hdnRightMargin" runat="server"> <INPUT style="WIDTH: 20px; HEIGHT: 19px" id="hdnFormFeed" value="Y" maxLength="2" size="1"
								type="hidden" name="hdnFormFeed" runat="server"> <INPUT style="WIDTH: 25px; HEIGHT: 19px" id="hdnTopMargin" value="0" maxLength="2" size="1"
								type="hidden" name="hdnTopMargin" runat="server"> <INPUT style="WIDTH: 27px; HEIGHT: 19px" id="hdnCharsPerRow" value="90" maxLength="2" size="1"
								type="hidden" name="hdnCharsPerRow" runat="server"> <INPUT style="WIDTH: 24px; HEIGHT: 19px" id="hdnPrintedStny" value="Y" maxLength="2" size="1"
								type="hidden" name="hdnPrintedStny" runat="server"> <INPUT style="WIDTH: 29px; HEIGHT: 19px" id="hdnLinesPerPage" value="70" maxLength="2"
								size="1" type="hidden" name="hdnLinesPerPage" runat="server"> <INPUT style="WIDTH: 21px; HEIGHT: 19px" id="hdnLeftMargin" value="0" maxLength="2" size="1"
								type="hidden" name="hdnLeftMargin" runat="server"><INPUT style="WIDTH: 15px; HEIGHT: 19px" id="DisplayType" value="VIEW" maxLength="2" size="1"
								type="hidden" name="DisplayType" runat="server">&nbsp;&nbsp;&nbsp;&nbsp; <INPUT accessKey="V" style="WIDTH: 88px; HEIGHT: 20px" id="cmdView" class="InputButton"
								tabIndex="0" onclick="return cmdView_onClick();" value="View Report" type="submit" name="cmdView" runat="server">

							<%--<INPUT accessKey="f" style="WIDTH: 80px; HEIGHT: 20px" id="cmdConfig" class="inputButton"
								onclick="configOnclick()" value="Configure" type="button" name="cmdConfig">--%> <INPUT accessKey="C" style="WIDTH: 80px; HEIGHT: 20px" id="cmdClear" class="inputButton"
								onclick="cmdClear_onclick()" value="Clear" type="button" name="cmdClear"></TD>
					</TR>
                    </TABLE>
			</form>
		</DIV>
	</body>
</HTML>
                    
			