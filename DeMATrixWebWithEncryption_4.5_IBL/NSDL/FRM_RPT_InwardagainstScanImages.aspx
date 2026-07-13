<%@ Page language="c#" Codebehind="FRM_RPT_InwardagainstScanImages.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.FRM_RPT_InwardagainstScanImages" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" > 

<html>
  <head>
    <title>Inward against Scan Images Uploaded</title>
	<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
	<meta content="C#" name="CODE_LANGUAGE">
	<meta content="JavaScript" name="vs_defaultClientScript">
	<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
    <LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
	<LINK href="css/menu.css" type="text/css" rel="stylesheet">
	<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
	<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
	<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
	<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
    <script language="javascript">

        function body_onload() {

            var businessdate = window.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;

            var dtFromDate = document.all("txtFromDate").value;
            var dtFromExeDate = document.all("txtFromExeDate").value;

            if (dtFromDate == "dd/mm/yyyy" && dtFromExeDate == "dd/mm/yyyy") {
                document.all("txtFromDate").value = businessdate;
                document.all("txtToDate").value = businessdate;
            }
           
            if (dtFromDate == "dd/mm/yyyy" && dtFromExeDate == "dd/mm/yyyy") {
                document.all("txtFromExeDate").value = businessdate;
                document.all("txtToExeDate").value = businessdate;
            }
            InitializeMenuArea();
            addhandlers(document.all);

        }

        function cmdSearchLocations_onclick() {
            var retVal;
            retVal = window.showModalDialog("../Core/frameLocationHelpList.htm");
            if (retVal != null) {
                document.all("txtLocation").value = retVal.LocationId;
                //document.all("txtLocationName").value = retVal.LocationName;
            }

        }

        function cmdSearchBranch_onclick() {
            var oArg = null;
            var retVal = window.showModalDialog("FrameBranchHelpList.htm", oArg);
            if (retVal != null) {
                document.all("txtBranch").value = retVal.BranchCode;
            }
        }

        function SearchUser2() {
            var retVal;
            retVal = window.showModalDialog("../Core/frameUserList.htm");
            if (retVal == null)
                return;
            document.all("txtUserId").value = retVal.UserId;
        }

        function ClearFilter() {
            var businessdate = window.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;

            document.all("OPtSum").checked = true;
            document.all("chkLate").checked = false;
		    document.all("chkavailable").checked = false;
		    document.all("txtFromExeDate").value = businessdate;
            document.all("txtToExeDate").value = businessdate;
			document.all("lstRcvdAtHo").value = "All";
            document.all("txtLocation").value = "";
		    document.all("txtFromDate").value = businessdate;
            document.all("txtToDate").value = businessdate;
			 document.all("ddlInstType").value = "All";
            document.all("lstInstRcptMode").value = "ALL";
            document.all("ddlImageStatus").value = "ALL";
            document.all("txtUserId").value = "";
            document.all("txtCopyClients").value = "";
			document.all("txtClientId").value = "";
			document.all("txtSlipNo").value = "";
			document.all("txtSlipSeries").value = "";
		
          //  document.all("txtLocationName").value = "";           
          //  document.all("txtBranch").value = "";                                                                 
          //  document.all("lstBranch").value = "";          
        }

        function addhandlers(f) {
            for (var i = 0; i < f.length; i++) {
                var e = f[i];

                // numbers  
                if (e.name == "txtClientId" || e.name == "txtSlipNo") {
                    e.onkeypress = new Function("eventHandler('NUMBER_FILTER')");
                }
                else if (e.name == "txtBranch") {
                    e.onkeypress = new Function("eventHandler('SLIP')");
                }
                else if (e.name == "txtSlipSeries") {
                    e.onkeypress = new Function("eventHandler('FILTER')");
                }
                else if (e.name == "txtFromDate" ||
                    e.name == "txtToDate" ||
                    e.name == "txtFromExeDate" ||
                    e.name == "txtToExeDate") {
                    e.onkeydown = new Function("date_onkeydown();");
                }
                else if (e.name == "txtLocation") {
                    e.onkeypress = new Function("eventHandler('FILTER')");
                }

            }
            return true;
        }

        function cmdAddLocations_onclick() {
            var txtLocation = document.getElementById("txtLocation");
            var lstlocation = document.all("lstlocation");
            var newoption;
            //if (txtLocation.value.length < 6) {
            //    alert("Enter 6 digit location");
            //    return;
            //}
            if (txtLocation.value != "") {
                var blocationExists;
                for (var i = lstlocation.length - 1; i >= 0; --i) {
                    if (lstlocation[i].text == txtLocation.value) {
                        blocationExists = true;
                    }
                }
                if (!blocationExists) {
                    newoption = document.createElement("OPTION");
                    newoption.text = txtLocation.value;
                    lstlocation.add(newoption);
                }
                else {
                    alert("This location already exist in list")
                }
            }
        }
        function cmdAddClientsInBulk_onclick() {
            var sBulkClients = document.all("txtCopyClients").value;
            if (sBulkClients.length == 0) {
                alert("No Client data found.");
                return;
            }
            var sBUlklocationArray = sBulkClients.split("\n");
            var newoption;
            var sError = "";
            var sPresent;
            var sSpace;
            count = 0;
            for (var i = 0; i < sBUlklocationArray.length; i++) {
                if (document.all("lstlocation").length < 100) {
                    if (count < 100) {
                        newoption = document.createElement("OPTION");
                        newoption.text = sBUlklocationArray[i].substring(0, 6);
                        //alert(1);
                        sPresent = "";
                        sSpace = "";
                        for (var j = 0; j < document.all("lstlocation").length; j++) {
                            if (document.all("lstlocation")(j).text == sBUlklocationArray[i].substring(0, 6)) {
                                sPresent = sBUlklocationArray[i].substring(0, 6);
                            }
                        }

                        for (var j = 1; j < 7; j++) {
                            if (sBUlklocationArray[i].substring(0, j) == " ") {
                                sSpace = "Y";
                                sError = "Non numeric data excluded.";
                            }
                        }

                        if (!isNaN(sBUlklocationArray[i].substring(0, 6)))
                            if (sSpace == "") {
                                if (sPresent == "") {
                                    document.all("lstlocation").add(newoption);
                                    count = count + 1;
                                }
                            }
                        if (isNaN(sBUlklocationArray[i].substring(0, 6))) {
                            sError = "Non numeric data excluded.";
                        }
                    }
                }
            }
            if (sError != "") {
                alert(sError);
                //cmdRemoveAlBranches_onclick();
                //document.all("lstBranch").innerHTML="";
            }
        }
        function cmdRemoveLocations_onclick() {
            var lstlocation = document.all("lstlocation");
            for (var i = lstlocation.length - 1; i >= 0; --i) {
                if (lstlocation[i].selected == true) {
                    lstlocation.remove(i);
                }
            }
        }
        function cmdRemoveAlLocations_onclick() {
            document.all("lstlocation").innerHTML = "";
        }


        function cmdView_onClick() {
            var retVal = false;

            var sFromDate = document.all("txtFromDate").value;
            var sToDate = document.all("txtToDate").value;

            retVal = isDate(sFromDate, "dd-MM-yyyy")
                && isDate(sToDate, "dd-MM-yyyy");

            if ((sFromDate == "dd/mm/yyyy") && (sToDate == "dd/mm/yyyy")) {
                return true;
            }
            if (!retVal) {
                alert("Enter valid date range");
            }
            if (retVal) {
                var retValCompare = compareDates(sFromDate, sToDate);
                if (!retValCompare) {
                    alert("Error, From Date is greater than To Date.");
                    return (retValCompare);
                }
            }
            

            var locationCSV = "";
            var locationCSVDesc = "";

            var slocations = "";
            for (var j = 0; j < document.all("lstlocation").length; j++) {
                slocations += document.all("lstlocation")(j).text + ",";

            }
            locationCSV = slocations;
            if (locationCSV != "") {
                locationCSV = locationCSV.substring(0, locationCSV.length - 1)
                document.all("hdnlocationList").value = locationCSV;
            }

            locationCSVDesc = slocations;
            if (locationCSVDesc != "")
                locationCSVDesc = locationCSVDesc.substring(0, locationCSVDesc.length - 1)


            return (retVal);
            
        }

        function configOnclick() {
            var oArg = new Object();
            var oArgType = new Object();
                oArgType.ExportType = document.all("ExportType").value;
                var oReturnValue = window.showModalDialog("../nsdl/RPT_ExportType.aspx", oArgType, "dialogWidth:400px;dialogHeight:300px");
                document.all("ExportType").value = oReturnValue.ExportType;
            }
        
	</script>
      <style type="text/css">
          .auto-style1 {
              width: 121px;
          }
          </style>
  </head>
    <body language="javascript" onload="body_onload()">
	<DIV style="Z-INDEX: 1; LEFT: 35px; VISIBILITY: visible; WIDTH: 98%; POSITION: absolute; TOP: 10px">
			<form id="InwardagainstScanImagesUploaded" method="post" runat="server">
				<table>
					<TR>
						<TD><asp:label id="lblTitle" runat="server" Width="469px" CssClass="pageTitle">Inward against Scan Images Uploaded Report</asp:label></TD>
					</TR>
				</table>
				<TABLE id="tblFilter" style="BORDER-RIGHT: none; BORDER-TOP: none; BORDER-LEFT: none; BORDER-BOTTOM: none"
					cellSpacing="0" cellPadding="0" width="100%" border="0">
                   <TR>
						<TD style="WIDTH: 130px; HEIGHT: 23px">Report Type</TD>
						<TD style="WIDTH: 309px; HEIGHT: 23px"><INPUT id="OPtSum" value="OPtSum" CHECKED type="radio" name="OPtRpt" runat="server">Summary
							<INPUT id="OPtDtl" value="OPtDtl" type="radio" name="OPtRpt" runat="server">&nbsp;Detail</TD>
					</TR>
					<TR>
						<TD>Instruction</TD>
						<TD><SELECT id="ddlInstType" style="WIDTH: 191px" name="ddlInstType" runat="server">
								<OPTION selected></OPTION>
							</SELECT></TD>
						<TD class="auto-style1">Slip No</TD>
						<TD style="WIDTH: 202px"><INPUT class="InputText" id="txtSlipSeries" style="WIDTH: 61px; HEIGHT: 20px" tabIndex="0"
								type="text" maxLength="8" size="4" name="txtSlipNo" runat="server"> <INPUT class="inputText" id="txtSlipNo" style="WIDTH: 108px; HEIGHT: 20px" type="text"
								maxLength="18" size="12" name="txtSlipNo" runat="server"></TD>
						<TD>&nbsp;</TD>
					</TR>
					<TR>
						<TD>Client Id</TD>
						<TD><INPUT class="inputText" id="txtClientId" style="WIDTH: 107px; HEIGHT: 20px" type="text"
								maxLength="8" size="12" name="txtClientId" runat="server">&nbsp;<INPUT id="hdnInstType" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="hdnInstType"
								runat="server"></TD>
                        <TD class="auto-style1">Recpt Mode</TD>
						<TD colSpan="2">
							<SELECT id="lstInstRcptMode" name="lstInstRcptMode" runat="server">
								<OPTION value="ALL" selected>All</OPTION>
								<OPTION value="0">By Hand</OPTION>
								<OPTION value="1">By Fax</OPTION>
								<OPTION value="2">By Branch Fax</OPTION>
							</SELECT>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; Received At HO&nbsp; &nbsp;
							<SELECT id="lstRcvdAtHo" style="WIDTH: 125px" name="lstRcvdAtHo" runat="server">
								<OPTION value="All" selected>All</OPTION>
								<OPTION value="Y">Received At Ho</OPTION>
								<OPTION value="N">Not Received At Ho</OPTION>
							</SELECT>
						</TD>
						<%--<TD class="auto-style1">
							Location</TD>
						<TD colSpan="2">
							<INPUT class="inputtext" id="txtLocation" style="WIDTH: 110px; HEIGHT: 20px" type="text"
								maxLength="15" onchange="ClearDescription('txtLocationName');" size="13" name="txtLocation"
								runat="server"> <INPUT class="inputbutton" id="cmdSearchLocations" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchLocations_onclick()"
								type="button" value="..." name="cmdSearchLocations" runat="server"> <INPUT class="inputtext" id="txtLocationName" style="WIDTH: 191px; HEIGHT: 20px" readOnly
								type="text" maxLength="15" size="26" name="txtLocationName" runat="server"></TD>--%>
					</TR>
                    <TR>
                        <TD>DIS Image Status</TD>
						<TD><SELECT id="ddlImageStatus" style="WIDTH: 191px" name="ddlImageStatus" runat="server">
							<OPTION value="NU"> Not uploaded </OPTION>
                            <OPTION value="U"> Uploaded </OPTION>
                            <OPTION value="A"> Authorised </OPTION>
                            <OPTION value="P"> Pending for Export </OPTION>
                            <OPTION value="E"> Exported </OPTION>
                            <OPTION value="R"> Rejected </OPTION>
                            <OPTION value="C"> Cancelled </OPTION>
                            <OPTION value="ALL" selected> All </OPTION>
							</SELECT></TD>
						
					    <TD class="auto-style1">User ID</TD>
						<%--<TD colSpan="2">
							<INPUT class="inputtext" id="txtBranch" onblur="addZerosToLeft(this)" style="HEIGHT: 20px"
							type="text" maxLength="6" size="11" name="Text2" runat="server"> <INPUT class="inputbutton" id="cmdSearchBranch" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchBranch_onclick();"
							type="button" value="..." name="Button1" runat="server"></TD>--%>
                        
					    <TD style="COLOR: red">
						    <INPUT class="inputText" id="txtUserId" style="HEIGHT: 20px" type="text" name="Text4" runat="server"
							    maxLength="8"> <INPUT class="InputButton" id="Button1" style="HEIGHT: 20px" onclick="SearchUser2()" type="button"
							    value="..." name="cmdUserSearch">&nbsp;</TD>	
                        
                    </TR>
					<TR>
						<TD>Entry Date</TD>
						<TD>
							<INPUT class="inputText" id="txtFromDate" style="WIDTH: 85px; HEIGHT: 20px" type="text"
								maxLength="10" size="8" value="dd/mm/yyyy" name="Text1" runat="server">&nbsp;To&nbsp;
							<INPUT class="inputText" id="txtToDate" style="WIDTH: 85px; HEIGHT: 20px" type="text" maxLength="10"
								size="12" value="dd/mm/yyyy" name="Text2" runat="server"></TD>
						<TD colSpan="2" style="WIDTH: 266px">
							<INPUT id="chkavailable" type="checkbox" name="chkavailable" runat="server">&nbsp;Available 
							Slips Only&nbsp;<INPUT id="chkLate" accessKey="l" type="checkbox" name="chkLate" runat="server">&nbsp;Late 
							Instructions</TD>
					</TR>
					<TR>
						<TD>Execution Date</TD>
						<TD><INPUT class="inputText" id="txtFromExeDate" style="WIDTH: 85px; HEIGHT: 20px" type="text"
								maxLength="10" value="dd/mm/yyyy" name="txtFromExeDate" runat="server">&nbsp;To&nbsp;
							<INPUT class="inputText" id="txtToExeDate" style="WIDTH: 85px; HEIGHT: 20px" type="text"
								maxLength="10" value="dd/mm/yyyy" name="txtToExeDate" runat="server"></TD>
												
					</TR>
                   <TR>				
                        <td colspan ="5">
                            	<table cellpadding="0" cellspacing="0">
                                	<tr>
                                    	<td colspan="2"><strong>&nbsp;locations</strong></td>
                                    </tr>
                                	<tr>
                                    	<td>
                                            <table cellpadding="3" cellspacing="0" tblLft??>
                                                <tr>
                                                    <td>
                                                        <table cellpadding="0" cellspacing="0">
                                                            <tr>
                                                                <td>Single Entry&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</td>
                                                                <TD colSpan="2">
							                                        <INPUT class="inputtext" id="txtLocation" style="WIDTH: 110px; HEIGHT: 20px" type="text"
								                                        maxLength="15" onchange="ClearDescription('txtLocationName');" size="13" name="txtLocation"
								                                        runat="server"> <INPUT class="inputbutton" id="Button2" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchLocations_onclick()"
								                                        type="button" value="..." name="cmdSearchLocations" runat="server"> <%--<INPUT class="inputtext" id="txtLocationName" style="WIDTH: 191px; HEIGHT: 20px" readOnly
								                                        type="text" maxLength="15" size="26" name="txtLocationName" runat="server">--%></TD>
                                                                <td>&nbsp;<INPUT class=InputButton id=cmdAdd style="WIDTH: 80px; HEIGHT: 20px" onclick=cmdAddLocations_onclick(); tabIndex=5 type=button value=Add name=cmdAdd runat="server">
                                                                </td>                                                                
                                                            </tr>
                                                        </table>
                                                    </td>
                                                </tr>
                                                <tr>
                                                    <td>
                                                        <table cellpadding="0" cellspacing="0">
                                                            <tr>
                                                                <td valign="top">Multi-line Entry&nbsp;&nbsp;&nbsp;</td>
                                                                <td><TEXTAREA id=txtCopyClients style="OVERFLOW: auto; WIDTH: 120px; HEIGHT: 120px" tabIndex=6 name=txtCopyClients rows=7 cols=12></TEXTAREA></td>
                                                                <td valign="bottom" style="PADDING-BOTTOM:7px">&nbsp;<INPUT class=InputButton id=cmdAddClientsInBulk style="WIDTH: 144px; HEIGHT: 20px" onclick=cmdAddClientsInBulk_onclick(); tabIndex=7 type=button value="Add location in Bulk >>" name=cmdAddClientsInBulk runat="server" >
                                                                </td>
                                                            </tr>
                                                        </table>
                                                    </td>
                                                </tr>
                                            </table>
                                        </td>
                                        <td valign="top">
                                            <table cellpadding="3" cellspacing="0" tblRgt>
                                              <tr>
                                                    <td></td>
                                                </tr>
                    <TR>
                      <TD>&nbsp;</TD></TR>
                    <TR>
                      <TD>locations</TD></TR>
                                                <tr>
                                                    <td>
                                                        <SELECT id=lstlocation style="WIDTH: 120px; HEIGHT: 130px" multiple size=7 
                                          name=lstlocation runat="server" tabIndex=8></SELECT>
                                                    </td>
                                                    <td valign="top">
                                                        <table cellpadding="0" cellspacing="0">
                                                        	<tr>
                                                                <td style="PADDING-BOTTOM:5px"><INPUT class=InputButton id=cmdRemove style="WIDTH: 80px; HEIGHT: 20px" onclick=cmdRemoveLocations_onclick(); tabIndex=9 type=button value="Remove" name=cmdRemove runat="server">
                                                                </td>
                                                             </tr>
                                                             <tr>   
                                                                <td><INPUT class=InputButton id=cmdRemoveAll style="WIDTH: 80px; HEIGHT: 20px" onclick=cmdRemoveAlLocations_onclick(); tabIndex=10 type=button value="Remove All" name=cmdRemoveAll runat="server">
                                                                </td>
                                                            </tr>
                                                        </table>
                                                    </td>
                                                </tr>
                                            </table>
                                        </td>
                                    </tr>
                                </table>
                            </td>
					</TR>
                    <tr>
                        <td></td>
                        <td><input type="hidden" id="hdnlocationList" name="hdnlocationList" runat="server" /></td>
                        <TD align="right" colSpan="2"><input type="checkbox" id="chkExcel" name="chkExcel" runat="server" />Excel Report&nbsp;<INPUT id="ExportType" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="PDF" name="ExportType" runat="server"><INPUT class="InputButton" id="cmdView" style="WIDTH: 88px; HEIGHT: 20px"
								tabIndex="4" type="submit" value="View Report" onClick="return cmdView_onClick();" name="cmdView" runat="server">&nbsp;<INPUT class="inputButton"  id="cmdConfig" style="WIDTH: 80px; HEIGHT: 20px; display:none" onclick="configOnclick()"
								type="button" value="Configure" name="cmdConfig" accessKey="f">&nbsp;<INPUT class="inputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="C"
								onclick="ClearFilter();" tabIndex="6" type="button" value="ClearP" name="cmdClear"></TD>
                    </tr>
				</TABLE>
				
			</form>
		</DIV>
  </body>
</html>
