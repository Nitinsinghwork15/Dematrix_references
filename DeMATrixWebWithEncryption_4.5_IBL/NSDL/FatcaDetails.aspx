<%@ Page language="c#" Codebehind="FatcaDetails.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.FatcaDetails" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>ClientChargesBankMngr</title>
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
		<SCRIPT>

		    var UPDATE_FLAG = "0";
		    function attachDateMaskEvent() {
		        document.all("txtFromDate").onkeydown = new Function("date_onkeydown()");
		        document.all("txtToDate").onkeydown = new Function("date_onkeydown()");

		    }
		    function searchvalidate() {
		        if (document.all("chkFATCAIncome").checked == true) {
		            if (
                        
                         (document.all("txtTINCountry").value == "") ||
                         (document.all("txtTINNo").value == "") || (document.all("txtTINType").value == "")) {
		                sErrMsg = "Enter First Holder Fatca Details";
		                alert(sErrMsg);
		                return false;
		            }
		        }
		        if (document.all("chkSecHldrFATCAIncome").checked == true) {
		            if (
                  (document.all("txtSechlderTINCountry").value == "") ||
                  (document.all("txtSecHldrTINNo").value == "") || (document.all("txtSecHlderTINType").value == "")) {
		                sErrMsg = "Enter Second Holder Fatca Details";
		                alert(sErrMsg);
		                return false;
		            }
		        }
		        if (document.all("chkTrdHldrFATCAIncome").checked == true) {
		            if (
                         (document.all("txtTrdHldrTINCountry").value == "") ||
                         (document.all("txtTrdHldrTINNo").value == "") || (document.all("txtTrdHldrTINType").value == "")) {
		                sErrMsg = "Enter Third Holder Fatca Details";
		                alert(sErrMsg);
		                return false;
		            }
		        }
		    }
		    function body_onload() {
		        addhandlers(document.all);
		        UPDATE_FLAG = "0";
		        //Decide fiter panel stat 
		        document.all("TABLE_1").style.display = document.all("hdnFilterPanel").value;
		        document.all("pnlSearchButton").style.display = document.all("hdnFilterPanel").value;

		        

		       // FatcaDetailsShowHide(document.all("chkFATCAIncome").checked);
		        
		        //SecHldrFatcaDetailsShowHide(document.all("chkSecHldrFATCAIncome").checked);
		       
		       // ThirdHldrFatcaDetailsShowHide(document.all("chkTrdHldrFATCAIncome").checked);
		      
		       
		    }
		    function addhandlers(f) {
		        for (var i = 0; i < f.length; i++) {
		            var e = f[i];

		            if (e.name == "txtClientName" || e.name == "txtShortName") {
		                var maskChars = "!@#$%^&*_\\'{}\\\\<>?+=|\"";
		                e.onkeypress = new Function("eventHandler('STRING2','" + maskChars + "')");
		            }
		            if (e.name == "txtClientId" || e.name == "txtAcctId") {
		                e.onkeypress = new Function("eventHandler('NUMBER_FILTER')");
		            }

		        }
		        return true;


		    }
		    function toggleFilterPanel() {
		        if (document.all("TABLE_1").style.display == "none") {
		            document.all("TABLE_1").style.display = "inline";
		            ///document.all("pnlSearchButton").style.display = "inline" ; 	
		            document.all("hdnFilterPanel").value = "inline";
		        }
		        else {
		            document.all("TABLE_1").style.display = "none";
		            ///document.all("pnlSearchButton").style.display = "none" ;
		            document.all("hdnFilterPanel").value = "none";
		        }
		    }
		    function gridDoubleClick() {
		        document.all("pnlSrchRslt").style.display = "none";
		      // document.all("pnlChgDetails").style.display = "inline";
		        document.all("pnlSearchButton").style.display = "none";
		      
		        if ((window.parent.frames("Header").document.all("lblNSDLDpId").innerText == 'IN301975') || (window.parent.frames("Header").document.all("lblNSDLDpId").innerText == 'IN300159')) {
		            document.getElementById("tblKYCRefnoDetails").style.display = "inline";
		        }

		        if(document.all("txtFirstName").value != "")
		        {
		            if ((window.parent.frames("Header").document.all("lblNSDLDpId").innerText == 'IN301975') || (window.parent.frames("Header").document.all("lblNSDLDpId").innerText == 'IN300159')) {
		                document.all("tblKYCRefnoDetails").style.display = "inline";
		                document.all("tbl1stholdKYCRefnoDetails").style.display = "inline";
		            }
		            document.all("tblfatcainfo").style.display = "inline";
		           
		            if (document.getElementById("chkFATCAIncome").checked == true)
		                document.all("tblFirstHldrfatcainfo").style.display = "inline";
		               
		        }
		        else {
		            document.all("tblfatcainfo").style.display = "none";
		            document.all("tblFirstHldrfatcainfo").style.display = "none";
		            document.all("tblKYCRefnoDetails").style.display = "none";
		            document.all("tbl1stholdKYCRefnoDetails").style.display = "none";
		        }
		        if (document.all("txtSecondHolderName").value != "") {
		            if ((window.parent.frames("Header").document.all("lblNSDLDpId").innerText == 'IN301975') || (window.parent.frames("Header").document.all("lblNSDLDpId").innerText == 'IN300159')) {
		                document.all("tbl2ndholdKYCRefnoDetails").style.display = "inline";
		            }
		            document.all("tblSecHldrfatcainfo").style.display = "inline";
		            if (document.getElementById("chkSecHldrFATCAIncome").checked == true)
		                document.all("tblSecHldrfatcaDetail").style.display = "inline";
		            
		        }
		        else
		        {
		            document.all("tblSecHldrfatcainfo").style.display = "none";
		            document.all("tblSecHldrfatcaDetail").style.display = "none";
		            document.all("tbl2ndholdKYCRefnoDetails").style.display = "none";
		        }
		        if (document.all("txtThirdHolderName").value != "") {
		            if ((window.parent.frames("Header").document.all("lblNSDLDpId").innerText == 'IN301975') || (window.parent.frames("Header").document.all("lblNSDLDpId").innerText == 'IN300159')) {
		                document.all("tbl3rdholdKYCRefnoDetails").style.display = "inline";
		            }
		            document.all("tblThirdHldrfatcainfo").style.display = "inline";
		            if (document.getElementById("chkTrdHldrFATCAIncome").checked == true)
		                document.all("tblThirdHldrfatcaDetail").style.display = "inline";
		            
		        }
		        else
		        {
		            document.all("tblThirdHldrfatcainfo").style.display = "none";
		            document.all("tblThirdHldrfatcaDetail").style.display = "none";
		            document.all("tbl3rdholdKYCRefnoDetails").style.display = "none";
		        }
		        document.all("tblClearSave").style.display = "inline";
		    }
		   
		    function ValidateDetails() {
		       
		        if ((document.getElementById("chkFATCAIncome").checked == true) &&
                    ((document.all("txtFatcaCountryofBirth").value == "") ||
                    (document.all("txtFatcaPlaceofBirth").value == "") ||
                    (document.all("txtTINCountry").value == "") ||
                    (document.all("txtTINNo").value == "") ||
                    (document.all("txtTINType").value == ""))) {
		            alert("Please enter First Holder details.");
		            setFocusOnControl((document.all("chkFATCAIncome")));
		            return false;
		        }        
		       
		      else  if ((document.getElementById("chkSecHldrFATCAIncome").checked == true) &&
                    ((document.all("txtSecHldeFatcaCountryofBirth").value == "") ||
                    (document.all("txtSecHlderFatcaPlaceofBirth").value == "") ||
                    (document.all("txtSechlderTINCountry").value == "") ||
                    (document.all("txtSecHldrTINNo").value == "") ||
                    (document.all("txtSecHlderTINType").value == ""))) {
		            
		            alert("Please enter Second Holder details.");
		            setFocusOnControl((document.all("chkSecHldrFATCAIncome")));
		            return false;
		      }

		      else if ((document.getElementById("chkTrdHldrFATCAIncome").checked == true) &&
                      ((document.all("txtTrdHldrFatcaCountryofBirth").value == "") ||
                      (document.all("txtTrdHlderFatcaPlaceofBirth").value == "") ||
                      (document.all("txtTrdHldrTINCountry").value == "") ||
                      (document.all("txtTrdHldrTINNo").value == "") ||
                      (document.all("txtTrdHldrTINType").value == ""))) {

		                  alert("Please enter Third Holder details.");
		                  setFocusOnControl((document.all("chkTrdHldrFATCAIncome")));
		                  return false;
		      }
		        else
		            return true;
		    }
		    function FatcaDetailsShowHide() {

		        if (document.getElementById("chkFATCAIncome").checked == true && document.all("txtFirstName").value != "") {

		            document.getElementById("tblFirstHldrfatcainfo").style.display = "inline";
		            if (document.getElementById("txtTINType").value == "") {
		                document.getElementById("txtTINType").value = "TIN";
		            }
		        }
		        else {
		           

		            if (((document.all("txtFatcaCountryofBirth").value != "") || (document.all("txtFatcaPlaceofBirth").value != "") ||
                        (document.all("txtTINCountry").value != "") ||
                        (document.all("txtTINNo").value != "") || (document.getElementById("txtTINType").value!= "")) && document.all("txtFirstName").value != "") {

		                if (confirm("Do you want to clear the Fatca Details of Account Holder\n Changes will be lost?")) {
		                    document.getElementById("tblFirstHldrfatcainfo").style.display = "none";
		                    document.getElementById("txtFatcaCountryofBirth").value = "";
		                    document.getElementById("txtFatcaPlaceofBirth").value = "";
		                    document.getElementById("txtTINCountry").value = "";
		                    document.getElementById("txtTINNo").value = "";
		                    document.getElementById("txtTINType").value = "";

		                }
		                else {

		                    document.getElementById("chkFATCAIncome").checked = true;
		                    return;
		                }
		            }
		            else {

		                document.getElementById("tblFirstHldrfatcainfo").style.display = "none";
		            }
		        }
		    }
		    function SecHldrFatcaDetailsShowHide() {
		        if (document.getElementById("chkSecHldrFATCAIncome").checked == true && document.all("txtSecondHolderName").value != "") {

		            document.getElementById("tblSecHldrfatcaDetail").style.display = "inline";
		            if (document.getElementById("txtSecHlderTINType").value == "") {
		                document.getElementById("txtSecHlderTINType").value = "TIN";
		            }

		        }
		        else {

		          
		            if (((document.all("txtSecHldeFatcaCountryofBirth").value != "") || (document.all("txtSecHlderFatcaPlaceofBirth").value != "") ||
                    (document.all("txtSechlderTINCountry").value != "") ||
                    (document.all("txtSecHldrTINNo").value != "") || (document.getElementById("txtSecHlderTINType").value !="")) && document.all("txtSecondHolderName").value != "") {

		                if (confirm("Do you want to clear the Fatca Details of Second Holder\n Changes will be lost?")) {
		                    document.getElementById("txtSecHldeFatcaCountryofBirth").value = "";
		                    document.getElementById("txtSecHlderFatcaPlaceofBirth").value = "";
		                    document.getElementById("txtSechlderTINCountry").value = "";
		                    document.getElementById("txtSecHldrTINNo").value = "";
		                    document.getElementById("txtSecHlderTINType").value = "";
		                    document.getElementById("tblSecHldrfatcaDetail").style.display = "none";

		                }
		                else {

		                    document.getElementById("chkSecHldrFATCAIncome").checked = true;
		                    return;
		                }
		            }
		            else {
		                document.getElementById("tblSecHldrfatcaDetail").style.display = "none";
		            }
		        }
		    }
		    function ThirdHldrFatcaDetailsShowHide() {
		        if (document.getElementById("chkTrdHldrFATCAIncome").checked == true && document.all("txtThirdHolderName").value != "") {

		            document.getElementById("tblThirdHldrfatcaDetail").style.display = "inline";
		            if (document.getElementById("txtTrdHldrTINType").value == "") {
		                document.getElementById("txtTrdHldrTINType").value = "TIN";
		            }

		        }
		        else {
		          
		            if (((document.all("txtTrdHldrFatcaCountryofBirth").value != "") || (document.all("txtTrdHlderFatcaPlaceofBirth").value != "") ||
                           (document.all("txtTrdHldrTINCountry").value != "") ||
                           (document.all("txtTrdHldrTINNo").value != "") || (document.getElementById("txtTrdHldrTINType").value !="")) && document.all("txtThirdHolderName").value != "") {

		                if (confirm("Do you want to clear the Fatca Details of Third Holder\n Changes will be lost?")) {
		                    document.getElementById("txtTrdHldrFatcaCountryofBirth").value = "";
		                    document.getElementById("txtTrdHlderFatcaPlaceofBirth").value = "";
		                    document.getElementById("txtTrdHldrTINCountry").value = "";
		                    document.getElementById("txtTrdHldrTINNo").value = "";
		                    document.getElementById("txtTrdHldrTINType").value = "";
		                    document.getElementById("tblThirdHldrfatcaDetail").style.display = "none";
		                }
		                else {

		                    document.getElementById("chkTrdHldrFATCAIncome").checked = true;
		                    return;
		                }
		            }
		            else {
		                document.getElementById("tblThirdHldrfatcaDetail").style.display = "none";
		            }
		        }
		    }
		    function cmdBranchSearch_onClick() {
		        document.all("txtBranchCode").value = "";
		        var oArg = null;

		        var retVal = window.showModalDialog("../core/frameBankSearch.htm", oArg);
		        if (retVal != null) {
		            //if(trim(retVal.BankName) != "")
		            document.getElementById("txtBranchName").value = retVal.BankName;
		            document.getElementById("txtBranchName").title = retVal.BranchCode;
		            document.getElementById("txtBranchCode").value = retVal.BranchCode;
		        }

		    }
		    function confirmCheckUpdate() {
		        if (UPDATE_FLAG == "1") {
		            if (confirm("Save changes made"))
		                document.all("chkSaveRecord").checked = true;
		            else
		                document.all("chkSaveRecord").checked = false;
		        }
		        else {
		            document.all("chkSaveRecord").checked = false;
		        }
		        return true;
		    }
		    function cmdClear_onClick() {
		        document.all("txtClientName").value = "";
		        document.all("txtShortName").value = "";
		        document.all("txtClientId").value = "";
		        document.all("txtFromDate").value = "dd/mm/yyyy";
		        document.all("txtToDate").value = "dd/mm/yyyy";
		        document.all("txtAcctId").value = "";
		        document.all("lstStatus").selectedIndex = 0;
		    }
		    function btnClear_onClick() {
		        document.all("txtFatcaCountryofBirth").value = "";
		        document.all("txtFatcaPlaceofBirth").value = "";
		        document.all("txtTINCountry").value = "";
		        document.all("txtTINNo").value = "";
		        document.all("txtTINType").value = "";
		        document.all("txtSecHldeFatcaCountryofBirth").value = "";
		        document.all("txtSecHlderFatcaPlaceofBirth").value = "";
		        document.all("txtSechlderTINCountry").value = "";
		        document.all("txtSecHldrTINNo").value = "";
		        document.all("txtSecHlderTINType").value = "";
		        document.all("txtTrdHldrFatcaCountryofBirth").value = "";
		        document.all("txtTrdHlderFatcaPlaceofBirth").value = "";
		        document.all("txtTrdHldrTINCountry").value = "";
		        document.all("txtTrdHldrTINNo").value = "";
		        document.all("txtTrdHldrTINType").value = "";
		        document.all("chkFATCAIncome").checked = false;
		        document.all("chkSecHldrFATCAIncome").checked = false;
		        document.all("chkTrdHldrFATCAIncome").checked = false;
		
		    }
		    function GetHolderInfo()
		    {
		     
		        var selectedText = document.all("txtClientID").value;
		            if (selectedText.indexOf('*') >= 0) {
		             
		                return false;
		            }
		            else {
		               
		                GET_DECRIPTION_FOR_CODE('', 'HOLDER', document.all("txtClientID").value, 'txtFirstName,txtSecondHolderName,txtThirdHolderName');
		                return true;
		            }
		    }
		    
		    function setUpdateFlag() {
		        UPDATE_FLAG = "1";
		    }

		</SCRIPT>
	</HEAD>
	<body onload="InitializeMenuArea();attachDateMaskEvent();body_onload();" MS_POSITIONING="GridLayout">
		<DIV id="Title" style="Z-INDEX: 101; LEFT: 46px; VISIBILITY: visible; WIDTH: 93.63%; POSITION: absolute; TOP: 8px; HEIGHT: 1px">
			<form id="ClientChargesBankMngr" method="post" runat="server">
				<table>
					<tr>
						<td>
							<input type="button" value="+" onclick="toggleFilterPanel()" class="inputbutton" id="cmdToggle"
								name="cmdToggle"></input>
							<asp:label id="lblTitle" runat="server" Width="301px" CssClass="pagetitle" Font-Size="X-Small"
								Font-Bold="True">Fatca Details</asp:label>
						</td>
					</tr>
				</table>
				<TABLE id="Table1">
					<TR>
						<TD>
							<TABLE id="TABLE_1" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; BORDER-BOTTOM: 1px solid">
								<TR>
									<TD><!--- filter Table -->
										<TABLE id="pnlClientAccountSearch" cellSpacing="0" cellPadding="0" width="684" border="0">
											<TR>
												<TD>Client Name</TD>
												<TD><asp:textbox id="txtClientName" runat="server" MaxLength="140" Width="186px" Height="20px" CssClass="inputText"></asp:textbox></TD>
												<TD width="15%">Client ID</TD>
												<TD>
													<asp:TextBox id="txtClientId" runat="server" MaxLength="8" Width="142px" Height="20px" CssClass="inputText"
														onchange="return GetHolderInfo();"></asp:TextBox>
												</TD>
												<TD></TD>
											</TR>
											<TR>
												<TD>Short Name</TD>
												<TD><asp:textbox id="txtShortName" runat="server" MaxLength="16" Width="184px" Height="20px" CssClass="inputText"
														Columns="16"></asp:textbox></TD>
												<TD>Account Id</TD>
												<TD><asp:textbox id="txtAcctId" runat="server" MaxLength="14" Width="142px" Height="20px" CssClass="inputText"></asp:textbox></TD>
												<TD></TD>
											</TR>
											<TR>
												<TD colSpan="2">Entry 
													Form&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &nbsp;<asp:textbox id="txtFromDate" runat="server" MaxLength="10" Width="75px" Height="20px" CssClass="inputText"
														Columns="10">dd/mm/yyyy</asp:textbox>&nbsp;To
													<asp:textbox id="txtToDate" runat="server" MaxLength="10" Width="75px" Height="20px" CssClass="inputText"
														Columns="10">dd/mm/yyyy</asp:textbox></TD>
												<TD><asp:label id="lblStatus" runat="server" Width="45px">Status</asp:label></TD>
												<TD style="WIDTH: 173px"><asp:dropdownlist id=lstStatus runat="server" Width="149px" Height="20px" DataValueField="STATUS_CODE" DataTextField="DESCRIPTION" DataSource="<%# oDVTransactionStatus %>">
													</asp:dropdownlist></TD>
												<TD></TD>
											</TR>
											<TR>
												<TD colSpan="2"><asp:checkboxlist id="chkLstAcctType" runat="server" Width="100%" Height="21px" RepeatDirection="Horizontal"
														RepeatColumns="3"></asp:checkboxlist></TD>
												<TD><INPUT id="hdnAcctType" style="WIDTH: 32px; HEIGHT: 19px" type="hidden" size="1" name="hdnAcctType"
																	runat="server"></TD>
												<TD style="WIDTH: 173px"></TD>
												<TD></TD>
											</TR>
											<TR>
												<TD colSpan="2"><INPUT id="hdnOpenforModify" style="WIDTH: 18px; HEIGHT: 19px" type="hidden" size="1" value="NO"
														name="hdnOpenforModify" runat="server">&nbsp; <INPUT id="hdnFilterPanel" style="WIDTH: 70px; HEIGHT: 19px" type="hidden" size="6" name="hdnFilterPanel"
														runat="server"></TD>
												<TD colSpan="2" align="right">
													<INPUT class="inputButton" id="cmdSearchClientAcct" style="WIDTH: 90px; HEIGHT: 20px" accessKey="e"
														type="submit" value="Search" name="Submit1" runat="server"> <INPUT class="inputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" onclick="    return cmdClear_onClick()"
														type="button" value="Clear" name="cmdClear" accessKey="c"></TD>
												<TD></TD>
											</TR>
											<tr>
												<asp:TextBox ID="txtFirstName" runat="server" style="DISPLAY:none"></asp:TextBox>
												<asp:TextBox ID="txtSecondHolderName" runat="server" style="DISPLAY:none"></asp:TextBox>
												<asp:TextBox ID="txtThirdHolderName" runat="server" style="DISPLAY:none"></asp:TextBox>
											</tr>
										</TABLE>
										<asp:label id="lblMsg" runat="server" Width="452px" ForeColor="Red" Visible="False"></asp:label>
									</TD>
								</TR>
							</TABLE>
							<TABLE id="Table4" cellSpacing="0" cellPadding="0" width="100%" border="0">
								<TR id="pnlSearchButton" runat="server">
									<TD>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</TD>
								</TR>
								<TR>
									<TD>
										<TABLE id="pnlRslt" width="100%" border="0">
											<TR>
												<TD colSpan="2">
													<TABLE id="pnlSrchRslt" cellSpacing="0" cellPadding="0" width="100%" border="0" runat="server">
														<tr>
															<td>
																<asp:button id="cmdFirst" accessKey="[" runat="server" CssClass="inputButton" Height="20px"
																	Width="20px" Visible="False" Text="<<"></asp:button>
																<asp:button id="cmdPrev" accessKey="," runat="server" CssClass="inputButton" Height="20px" Width="20px"
																	Visible="False" Text="<"></asp:button>
																<INPUT id="hdnCurrentPage" style="WIDTH: 32px; HEIGHT: 19px" type="hidden" size="1" name="hdnCurrentPage"
																	runat="server">
																<asp:label id="lblPageDetails" runat="server" Width="120px"></asp:label>
																<asp:button id="cmdNext" accessKey="." runat="server" CssClass="inputButton" Height="20px" Width="20px"
																	Visible="False" Text=">"></asp:button>
																<asp:button id="cmdLast" accessKey="]" runat="server" CssClass="inputButton" Height="20px" Width="20px"
																	Visible="False" Text=">>"></asp:button>
																<asp:label id="lblTotalRecords" runat="server" Width="144px"></asp:label>
																<INPUT id="hdnLastPage" style="WIDTH: 32px; HEIGHT: 19px" type="hidden" size="1" name="hdnLastPage"
																	runat="server">
															</td>
														</tr>
														<TR>
															<TD><asp:xml id="XmlChrgsBnkClientAcct" runat="server" TransformSource="css/XmlFatcaDetails.xslt"></asp:xml></TD>
														</TR>
													</TABLE>
												</TD>
											</TR>
                                            <%--Added by kajal for kyc reference no details--%>
                                            <tr>
                                                <td>
                                                    <table id="tblKYCRefnoDetails" runat="server" style="display:none;">
                                                        <tr>
                                                            <td><strong>Holders KYC Ref No. Details</strong></td>
                                                        </tr>
                                                        <tr><td colspan="2">
                                                        <table id="tbl1stholdKYCRefnoDetails" runat="server" style="display:none;">
                                                        <tr>
                                                            <td>1st Holder KYC Ref No.</td>
                                                            <td><input type="text" id="txtKYCRefNo1" class="InputText" runat="server" maxlength="16" /></td>
                                                        </tr>
                                                            </table>
                                                            </td></tr>
                                                        <tr><td colspan="2">
                                                        <table id="tbl2ndholdKYCRefnoDetails" runat="server" style="display:none;">
                                                        <tr>
                                                            <td>2nd Holder KYC Ref No.</td>
                                                            <td><input type="text" id="txtKYCRefNo2" class="InputText" runat="server" maxlength="16" /></td>
                                                        </tr>
                                                            </table>
                                                            </td></tr>
                                                        <tr><td colspan="2">
                                                        <table id="tbl3rdholdKYCRefnoDetails" runat="server" style="display:none;">
                                                        <tr>
                                                            <td>3rd Holder KYC Ref No.</td> 
                                                            <td><input type="text" id="txtKYCRefNo3" class="InputText" runat="server" maxlength="16" /></td>
                                                        </tr>
                                                            </table>
                                                            </td></tr>
                                                    </table>
                                                </td>
                                            </tr>
                                            <%--End--%>
											<!-- Added By CHandni For First Holder -->
											<%--<TABLE id="pnlChgDetails" style="BORDER-RIGHT: gray thin solid; BORDER-TOP: gray thin solid; display:none;  BORDER-LEFT: gray thin solid; BORDER-BOTTOM: gray thin solid"
														width="100%" runat="server">--%>
											<tr>
												<td>
													<table   id="tblfatcainfo" runat="Server" style=display:none;  >
                    	            <tr>
										<td colSpan="8"><strong>First Holder FATCA Details</strong></td>
									</tr>
									<tr>
                                      
                                         <td colspan="2" ><input id="chkFATCAIncome" tabIndex="21"  type="checkbox" name="chkFATCAIncome" runat="server" onclick="FatcaDetailsShowHide(this.checked)" >
                                             <label for="lblFATCAIncome">Tax Resident of any country other than India?</label>
										</td> 
									</tr>
                               </table>
												</td>
											</tr>
											<tr>
												<td>
													<table   id="tblFirstHldrfatcainfo" runat="Server" style=display:none; >
                                    <tr>
                                        <td>
                                       <label id="lblFatcaCountryofBirth" runat="server">Country of Birth</label>
                                        </td>
                                         <td>
                                            <asp:textbox id="txtFatcaCountryofBirth" tabIndex="22" runat="server" Width="128px" CssClass="InputText" runat="server"
												                MaxLength="50" Height="20px" ></asp:textbox>
                                        </td>
                                         <td>
                                          <label id="lblFatcaPlaceofBirth" runat="server">Place of Birth</label>
                                        </td>
                                         <td>
                                            <asp:textbox id="txtFatcaPlaceofBirth" tabIndex="23" runat="server" Width="128px" CssClass="InputText"
												                MaxLength="50" Height="20px" ></asp:textbox><INPUT id="htxtLastModifiedOn" type="hidden" size="1" name="htxtLastModifiedOn" runat="server">
                                        </td>
                                    </tr>
                                    <tr>
                                        <td>
                                          <label id="lblTINCountry">Country of TIN</label>
                                        </td>
                                         <td>
                                            <asp:textbox id="txtTINCountry" tabIndex="24" runat="server" Width="128px" CssClass="InputText" 
												                MaxLength="50" Height="20px" ></asp:textbox><font color="red">*</font>
                                        </td>
                                         <td>
                                       <label id="lblTINNo">TIN No.</label>
                                        </td>
                                         <td>
                                            <asp:textbox id="txtTINNo" tabIndex="25" runat="server" Width="128px" CssClass="InputText"
												                MaxLength="30" Height="20px" ></asp:textbox><font color="red">*</font>
                                        </td>
                                        </tr>
                                        <tr>
                                         <td >
                                      <label id="lblTINType">TIN Type</label>
                                        </td>
                                         <td>
                                            <asp:textbox id="txtTINType" tabIndex="26" runat="server" Width="128px" CssClass="InputText" 
												                MaxLength="30" Height="20px" >
                                            </asp:textbox><font color="red">*</font>
                                             <INPUT id="txtAcctNumber" type="hidden" size="1" name="txtAcctNumber" runat="server">
                                        </td>
                                    </tr>
                          </table>
												</td>
											</tr>
											<!-- End First Holder-->
											<!-- Start Second Holder-->
											<tr>
												<td>
													 <table  id="tblSecHldrfatcainfo" runat="Server" style=display:none;>

                    	            <tr>
										<td colSpan="4"><strong>Second Holder FATCA Details</strong></td>
									</tr>
									<tr>
                                      
                                         <td colspan="4" ><input id="chkSecHldrFATCAIncome" tabIndex="21"  type="checkbox" name="chkSecHldrFATCAIncome" runat="server" onclick="SecHldrFatcaDetailsShowHide(this.checked)">
                                             <label for="lblSecHldrFATCAIncome" >Tax Resident of any country other than India?</label>
										</td> 
									</tr>
                            </table>
												</td>
											</tr>
											<tr>
												<td>
													 <table  id="tblSecHldrfatcaDetail" runat="Server" style=display:none;>
                                    <tr>
                                        <td>
                                       <label id="lblSecHldeFatcaCountryofBirth">Country of Birth</label>
                                        </td>
                                         <td >
                                            <asp:textbox id="txtSecHldeFatcaCountryofBirth" tabIndex="22" runat="server" Width="128px" CssClass="InputText" runat="server"
												                MaxLength="50" Height="20px" ></asp:textbox>
                                        </td>
                                         <td>
                                          <label id="lblSecHlderFatcaPlaceofBirth">Place of Birth</label>
                                        </td>
                                         <td >
                                            <asp:textbox id="txtSecHlderFatcaPlaceofBirth" tabIndex="23" runat="server" Width="128px" CssClass="InputText" runat="server"
												                MaxLength="50" Height="20px" ></asp:textbox>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td>
                                          <label id="lblSechlderTINCountry">Country of TIN</label>
                                        </td>
                                         <td >
                                            <asp:textbox id="txtSechlderTINCountry" tabIndex="24" runat="server" Width="128px" CssClass="InputText" runat="server"
												                MaxLength="50" Height="20px" ></asp:textbox><font color="red">*</font>
                                        </td>
                                         <td>
                                       <label id="lblSecHldrTINNo">TIN No.</label>
                                        </td>
                                         <td >
                                            <asp:textbox id="txtSecHldrTINNo" tabIndex="25" runat="server" Width="128px" CssClass="InputText" runat="server"
												                MaxLength="30" Height="20px" ></asp:textbox><font color="red">*</font>
                                        </td>
                                        
                                    </tr>
                                <tr>
                                     <td >
                                      <label id="lblSecHlderTINType">TIN Type</label>
                                        </td>
                                         <td>
                                            <asp:textbox id="txtSecHlderTINType" tabIndex="26" runat="server" Width="128px" CssClass="InputText" runat="server"
												                MaxLength="30" Height="20px" ></asp:textbox><font color="red">*</font>
                                        </td>
                                </tr>
                            </table>
												</td>
											</tr>
											<!-- End Second Holder-->
											<!-- Start Third Holder-->
											<tr>
												<td>
													<table id="tblThirdHldrfatcainfo" runat="Server" style=display:none;>
                    	                                        <tr>
										                            <td colSpan="4"><strong>Third Holder FATCA Details</strong></td>
									                            </tr>
									                            <tr>
                                      
                                                                     <td colspan="4" ><input id="chkTrdHldrFATCAIncome" tabIndex="21"  type="checkbox" name="chkTrdHldrFATCAIncome" runat="server" onclick="ThirdHldrFatcaDetailsShowHide(this.checked)">
                                                                         <label for="lblTrdHldrFATCAIncome" >Tax Resident of any country other than India?</label>
										                            </td> 
									                            </tr>
                                                        </table>
												</td>
											</tr>
											<tr>
												<td>
													<table id="tblThirdHldrfatcaDetail" runat="Server" style=display:none;>
                                    <tr>
                                        <td>
                                       <label id="lblTrdHldrFatcaCountryofBirth">Country of Birth</label>
                                        </td>
                                         <td >
                                            <asp:textbox id="txtTrdHldrFatcaCountryofBirth" tabIndex="22" runat="server" Width="128px" CssClass="InputText" runat="server"
												                MaxLength="50" Height="20px" ></asp:textbox>
                                        </td>
                                         <td>
                                          <label id="lblTrdHlderFatcaPlaceofBirth">Place of Birth</label>
                                        </td>
                                         <td >
                                            <asp:textbox id="txtTrdHlderFatcaPlaceofBirth" tabIndex="23" runat="server" Width="128px" CssClass="InputText" runat="server"
												                MaxLength="50" Height="20px" ></asp:textbox>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td>
                                          <label id="lblTrdHldrTINCountry">Country of TIN</label>
                                        </td>
                                         <td >
                                            <asp:textbox id="txtTrdHldrTINCountry" tabIndex="24" runat="server" Width="128px" CssClass="InputText" runat="server"
												                MaxLength="50" Height="20px" ></asp:textbox><font color="red">*</font>
                                        </td>
                                         <td>
                                       <label id="lblTrdHldrTINNo">TIN No.</label>
                                        </td>
                                         <td >
                                            <asp:textbox id="txtTrdHldrTINNo" tabIndex="25" runat="server" Width="128px" CssClass="InputText" runat="server"
												                MaxLength="30" Height="20px" ></asp:textbox><font color="red">*</font>
                                        </td>
                                        
                                    </tr>
                                <tr>
                                     <td >
                                      <label id="lblTrdHldrTINType">TIN Type</label>
                                        </td>
                                         <td>
                                            <asp:textbox id="txtTrdHldrTINType" tabIndex="26" runat="server" Width="128px" CssClass="InputText" runat="server"
												                MaxLength="30" Height="20px" ></asp:textbox><font color="red">*</font>
                                        </td>
                                </tr>
                                     
                              </table>
												</td>
											</tr>
											<!-- End Third Holder-->
											<tr>
												<td>
													<table id="tblClearSave" runat="Server" style="DISPLAY:none">
														<tr>
															<td></td>
															<td></td>
															<td></td>
															<td></td>
															<td></td>
															<td></td>
															<TD align="right"><INPUT class="inputButton" id="btnClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="c"
																	onclick="return btnClear_onClick()" type="button" value="Clear" name="btnClear">&nbsp;
																<INPUT class="inputButton" id="cmdSave" style="WIDTH: 90px; HEIGHT: 20px" type="submit"
																	value="Save" runat="server" accessKey="s" onclick="return searchvalidate();">&nbsp; <INPUT class="InputButton" id="btnBack" style="WIDTH: 80px; HEIGHT: 20px" accessKey="B"
																	onclick="return true" type="submit" value="Back" name="btnBack" runat="server">
                                                                <input type="hidden" id="HdnDpId" runat="server" />
															</TD>
														</tr>
													</table>
												</td>
											</tr>
										</TABLE>
									</TD>
								</TR>
							</TABLE>
						</TD>
					</TR>
				</TABLE>
			</form>
		</DIV>
	</body>
</HTML>
