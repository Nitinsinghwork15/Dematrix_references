<%@ Page language="c#" Codebehind="ClientChargesBankMngr.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.ClientChargesBankMngr"  %>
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
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../Core/Scripts/maskcontrols.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/tabsheet.js"></SCRIPT>
		<SCRIPT>
	var UPDATE_FLAG = "0";					
	
	function cmdToggleFilter_Onclick(flag)
	{
		document.all("hdnFilterFlag").value =flag;
		if(flag == "-")
		{
			document.all("TABLE_1").style.display="none"
			document.all("cmdToggleFilter").value = "+";
		}
		else
		{
			document.all("TABLE_1").style.display="inline"
			document.all("cmdToggleFilter").value = "-";
		}
	}
	
	function cmdClear_Onclick()
	{
	document.all("txtClientName").value  = "";
	document.all("txtShortName").value  = "";
	document.all("txtClientId").value  = "";
	document.all("txtFromDate").value  = "dd/mm/yyyy";
	document.all("txtToDate").value  = "dd/mm/yyyy";
	document.all("txtAcctId").value  = "";
	document.all("lstStatus").selectedIndex  = 0;
	}
	function setUpdateFlag()
	{
	 UPDATE_FLAG = "1" ;
	}		
	function confirmCheckUpdate()
	{
	if (UPDATE_FLAG == "1")
		{
		if (confirm ("Save changes made"))		
			document.all("chkSaveRecord").checked = true ;  		
		else 	
			document.all("chkSaveRecord").checked = false ;  	
		}
	else 
		{
			document.all("chkSaveRecord").checked = false ;  			
		}	
		return true;
	}	
	function gridDoubleClick()
	{
		document.all("pnlSrchRslt").style.display="none";
	    document.all("pnlChgDetails").style.display="inline";	
	}
	function ValidateDetails()
	{ 
		if((document.all("txtAcctNumber").value!="")&&((document.all("txtBank").value=="")||((document.all("lstChrBankAccntType").selectedIndex == 0)||(document.all("lstChrBankAccntType").selectedIndex == -1))))
		{
			alert("Select bank branch and account type, if account number is available");
			return false;
		}
		return true;
	}
	function cmdChrgsBnkSearch_onclick()
	{
		var oArg = null;
		var retVal = window.showModalDialog("../core/frameBankSearch.htm",oArg);					
		if (retVal != null)
		{	
		
		document.getElementById("txtSaveMICR").value = retVal.MICR;
		document.getElementById("txtSaveAdd1").value = retVal.Add1;
		document.getElementById("txtSaveAdd2").value = retVal.Add2; 
		document.getElementById("txtSaveAdd3").value = retVal.Add3;
		document.getElementById("txtSavePIN").value  = retVal.Pin;						
		document.getElementById("txtSaveBranch").value =  retVal.BranchName;
		document.getElementById("txtBank").value= retVal.BranchCode					
		setUpdateFlag();
		}
	
	}	
	function  cmdBranchSearch_onClick()
	{
	document.all("txtBranchCode").value= "";
	var oArg = null;
		
		var retVal = window.showModalDialog("../core/frameBankSearch.htm",oArg);					
		if (retVal != null)
		{				
			//if(trim(retVal.BankName) != "")
			document.getElementById("txtBranchName").value = retVal.BankName; 										
			document.getElementById("txtBranchName").title =  retVal.BranchCode;				
			document.getElementById("txtBranchCode").value= retVal.BranchCode;	
		}	
	
	}
		
	function cmdChrgsBnkSearch_onclickOl()
	{
		var oArg = null;
		var retVal = window.showModalDialog("../core/frameBankSearch.htm",oArg);					
		if (retVal != null)
		{	
			
			//if(trim(retVal.BankName) != "")
			//	document.getElementById("txtChrBankName").value = retVal.BankName; 				
			//if(trim(retVal.BankName) != "")		
			//document.getElementById("txtChrBankName").title = retVal.BankName 
			//	+ "(" +retVal.BranchName  + ")";		
			//document.getElementById("txtChrBankCode").value =retVal.BranchCode										
			document.getElementById("txtBank").value= retVal.BranchCode			
			//document.getElementById("txtChrBankMICR").value = retVal.MICR;										
		}
	
	}
	
	function attachDateMaskEvent() 
	{
		document.all("txtFromDate").onkeydown = new Function("date_onkeydown()");
		document.all("txtToDate").onkeydown = new Function("date_onkeydown()");	
	
	}
	function addhandlers (f)
	{
		for(var i = 0; i < f.length; i++)
			{
				var e = f[i];      				
			
				if (e.name == "txtClientName" ||e.name == "txtShortName")
				{
					var maskChars  = "!@#$%^&*_\\'{}\\\\<>?+=|\"";											
					e.onkeypress = new Function ("eventHandler('STRING2','"+maskChars+"')");	
				}	
				if (e.name == "txtClientId" ||e.name == "txtAcctId"  )
				{
					e.onkeypress = new Function ("eventHandler('NUMBER_FILTER')");	
				}	
							
			}
		return true;	
	
	
	}
	function body_onload()
	{
		cmdToggleFilter_Onclick(document.all("hdnFilterFlag").value);
		addhandlers(document.all);			
		UPDATE_FLAG = "0" ;		
		if(document.all("pnlChgDetails").style.display!="inline")
		{
			cmdToggleFilter_Onclick("+");
		}
		//Decide fiter panel stat 
		//document.all("TABLE_1").style.display = document.all("hdnFilterPanel").value ;
		//document.all("pnlSearchButton").style.display = document.all("hdnFilterPanel").value ;
	} 

		</SCRIPT>
	</HEAD>
	<body onload="InitializeMenuArea();;attachDateMaskEvent();body_onload();">
		<DIV style="Z-INDEX: 101; POSITION: absolute; WIDTH: 95%; HEIGHT: 10px; VISIBILITY: visible; TOP: 10px; LEFT: 40px">
			<form id="ClientChargesBankMngr" method="post" runat="server">
				<table>
					<tr>
						<td><INPUT class="InputButton" id="cmdToggleFilter" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdToggleFilter_Onclick(this.value)"
								type="button" value="-" name="cmdSchemeSearch" runat="server"> <INPUT class="InputText" id="hdnFilterFlag" style="WIDTH: 18px; DISPLAY: none; HEIGHT: 19px"
								maxLength="2" size="1" name="txtSchemeCode" runat="server"><asp:label id="lblTitle" runat="server" CssClass="pagetitle" Width="301px" Font-Size="X-Small"
								Font-Bold="True">Client Charge Bank</asp:label></td>
					</tr>
					<tr>
						<td><asp:label id="lblMsg" runat="server" Width="476px" ForeColor="Red"></asp:label></td>
					</tr>
				</table>
				<TABLE id="Table1" width="100%" border="0">
					<TR>
						<TD>
							<TABLE id="TABLE_1" style="BORDER-BOTTOM: #000000 1px solid; BORDER-LEFT: #000000 1px solid; BORDER-TOP: #000000 1px solid; BORDER-RIGHT: #000000 1px solid"
								cellSpacing="0" cellPadding="0" width="100%" border="0">
								<TR>
									<TD><!--- filter Table -->
										<TABLE id="pnlClientAccountSearch" cellSpacing="0" cellPadding="0" width="100%" border="0">
											<TR>
												<TD>Client Name</TD>
												<TD><asp:textbox id="txtClientName" runat="server" MaxLength="80" CssClass="inputText" Height="20px"
														Width="186px"></asp:textbox></TD>
												<TD>Client ID</TD>
												<TD style="WIDTH: 173px"><INPUT class="InputText" id="txtDpId2" style="WIDTH: 61px; HEIGHT: 20px" readOnly maxLength="8"
														onchange="CopyTo(this.value,'txtSearchToClientId')" size="4" name="Text8" runat="server"><asp:textbox id="txtClientId" runat="server" MaxLength="8" CssClass="inputText" Height="20px"
														Width="65px" Columns="16"></asp:textbox>&nbsp;</TD>
											</TR>
											<TR>
												<TD>Search/Last Name</TD>
												<TD><asp:textbox id="txtShortName" runat="server" MaxLength="20" CssClass="inputText" Height="20px"
														Width="184px"></asp:textbox></TD>
												<TD>Account Id</TD>
												<TD style="WIDTH: 173px"><asp:textbox id="txtAcctId" runat="server" MaxLength="14" CssClass="inputText" Height="20px"
														Width="126px"></asp:textbox></TD>
											</TR>
											<TR>
												<TD>Entry From</TD>
												<TD><asp:textbox id="txtFromDate" runat="server" MaxLength="10" CssClass="inputText" Height="20px"
														Width="77px" Columns="10">dd/mm/yyyy</asp:textbox>&nbsp;To
													<asp:textbox id="txtToDate" runat="server" MaxLength="10" CssClass="inputText" Height="20px"
														Width="77px" Columns="10">dd/mm/yyyy</asp:textbox></TD>
												<TD><asp:label id="lblStatus" runat="server" Width="45px">Status</asp:label></TD>
												<TD style="WIDTH: 173px"><asp:dropdownlist id=lstStatus runat="server" Height="20px" Width="168px" DataSource="<%# oDVTransactionStatus %>" DataTextField="DESCRIPTION" DataValueField="STATUS_CODE">
													</asp:dropdownlist></TD>
											</TR>
											<TR>
												<TD colSpan="2">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</TD>
												<TD></TD>
												<TD style="WIDTH: 173px"></TD>
											</TR>
											<TR>
												<TD colSpan="2"><asp:checkboxlist id="chkLstAcctType" runat="server" Height="21px" Width="100%" RepeatColumns="3"
														RepeatDirection="Horizontal"></asp:checkboxlist></TD>
												<TD align="right" colSpan="2"><INPUT class="inputButton" id="cmdSearchClientAcct" style="WIDTH: 80px; HEIGHT: 20px" accessKey="e"
														type="submit" value="Search" name="cmdSearchClientAcct" runat="server">&nbsp;
													<INPUT class="inputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="c"
														onclick="cmdClear_Onclick()" type="button" value="Clear" name="cmdClear"></TD>
											</TR>
										</TABLE>
									</TD>
								</TR>
							</TABLE>
							<TABLE id="Table4" cellSpacing="0" cellPadding="0" width="100%" border="0">
								<TR id="pnlSearchButton" runat="server">
									<TD></TD>
								</TR>
								<TR>
									<TD>
										<TABLE id="pnlSrchRslt" cellSpacing="1" cellPadding="1" width="100%" border="0" runat="server">
											<tr>
												<td><INPUT class="inputButton" id="cmdFirst" style="WIDTH: 20px; DISPLAY: none; HEIGHT: 20px"
														accessKey="[" type="button" value="<<" name="cmdFirst" runat="server">
													<asp:button id="cmdPrev" runat="server" DESIGNTIMEDRAGDROP="84" CssClass="inputButton" Height="20px"
														Width="20px" Text="<" Visible="False"></asp:button><asp:label id="lblPageDetails" runat="server" Width="310px"></asp:label>&nbsp;<asp:button id="cmdNext" runat="server" CssClass="inputButton" Height="20px" Width="20px" Text=">"
														Visible="False"></asp:button>&nbsp; <INPUT class="inputButton" id="cmdLast" style="WIDTH: 20px; DISPLAY: none; HEIGHT: 20px"
														accessKey="]" type="button" value=">>" name="cmdLast" runat="server">&nbsp;<INPUT id="hdnCurrentPage" style="WIDTH: 50px; HEIGHT: 19px" type="hidden" size="3" name="hdnCurrentPage"
														runat="server"> <INPUT id="hdnLastPage" style="WIDTH: 59px; HEIGHT: 19px" type="hidden" size="4" name="hdnLastPage"
														runat="server">
												</td>
											</tr>
											<TR>
												<TD colSpan="2"><asp:xml id="XmlChrgsBnkClientAcct" runat="server" TransformSource="css/XmlChrgsBnkClientAcct.xslt"></asp:xml></TD>
											</TR>
										</TABLE>
										<TABLE id="chgDetails" width="100%" border="0">
											<TR>
												<TD colSpan="2">
													<TABLE id="pnlChgDetails" style="BORDER-BOTTOM: black thin solid; BORDER-LEFT: black thin solid; DISPLAY: none; HEIGHT: 301px; BORDER-TOP: black thin solid; BORDER-RIGHT: black thin solid"
														width="100%" runat="server">
														<TR>
															<TD width="25%">Client ID</TD>
															<TD width="20%"><INPUT class="InputText" id="txtDpId1" style="WIDTH: 61px; HEIGHT: 20px" readOnly maxLength="8"
																	onchange="CopyTo(this.value,'txtSearchToClientId')" size="4" name="Text8" runat="server">&nbsp;<INPUT class="inputText" id="txtSaveClientId" style="WIDTH: 60px; HEIGHT: 20px" readOnly
																	maxLength="8" size="4" name="txtSaveClientId" runat="server"></TD>
															<TD style="WIDTH: 81px" width="81"></TD>
															<TD><INPUT class="InputText" id="txtfirstHolderName" style="WIDTH: 317px; HEIGHT: 20px" readOnly
																	size="47" name="txtfirstHolderName" runat="server"></TD>
														</TR>
														<TR>
															<TD>Status</TD>
															<TD><INPUT class="inputText" id="txtStatus" style="HEIGHT: 20px" readOnly maxLength="0" name="txtStatus"
																	runat="server">
															</TD>
															<TD style="WIDTH: 81px"><INPUT id="htxtLastModifiedOn" style="WIDTH: 27px; HEIGHT: 19px" type="hidden" size="1"
																	name="htxtLastModifiedOn" runat="server"></TD>
															<TD><INPUT class="InputText" id="txtSecondHolderName" style="WIDTH: 318px; HEIGHT: 20px" readOnly
																	size="47" name="txtSecondHolderName" runat="server"></TD>
														</TR>
														<TR>
															<TD>Acct Opening Date</TD>
															<TD><INPUT class="inputText" id="txtAcctOpeningDate" style="HEIGHT: 20px; readonly: true" readOnly
																	size="10" name="txtAcctOpeningDate" runat="server"> <INPUT id="hdnSelectedItem" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" size="1" name="hdnSelectedItem"
																	runat="server"></TD>
															<TD style="WIDTH: 81px">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</TD>
															<TD><INPUT class="InputText" id="txtThirdHolderName" style="WIDTH: 318px; HEIGHT: 20px" readOnly
																	size="47" name="txtThirdHolderName" runat="server"></TD>
														</TR>
														<TR>
															<TD>Acct Closing Date</TD>
															<TD><INPUT class="inputText" id="txtAcctClosingDate" style="HEIGHT: 20px" readOnly size="10"
																	name="txtAcctClosingDate" runat="server"></TD>
															<TD style="WIDTH: 81px"></TD>
															<TD></TD>
														</TR>
														<TR>
															<TD>Account Number</TD>
															<TD><asp:textbox id="txtAcctNumber" runat="server" MaxLength="20" CssClass="inputText" Height="20px"></asp:textbox></TD>
															<TD style="WIDTH: 80px"></TD>
															<TD></TD>
														</TR>
														<TR>
															<TD>Account Type</TD>
															<TD><SELECT id="lstChrBankAccntType" style="WIDTH: 123px" tabIndex="11" onchange="setUpdateFlag()"
																	name=" " runat="server"></SELECT>
															</TD>
															<TD style="WIDTH: 80px"></TD>
															<TD></TD>
														</TR>
														<TR>
															<TD>Branch/Bank Code</TD>
															<TD><asp:textbox id="txtBank" runat="server" CssClass="INPUTtEXT" Height="20px"></asp:textbox>&nbsp;<INPUT class="inputButton" id="cmdSearchCBank" style="HEIGHT: 20px" onclick="cmdChrgsBnkSearch_onclick()"
																	type="button" value="..."></TD>
															<TD style="WIDTH: 80px"></TD>
															<TD><INPUT class="inputText" id="txtSaveBranch" style="WIDTH: 317px; HEIGHT: 20px" readOnly
																	size="47" name="txtSaveBranch" runat="server"></TD>
														</TR>
														<TR>
															<TD>
															MICR
															<TD><INPUT class="inputText" id="txtSaveMICR" style="HEIGHT: 20px" readOnly name="txtSaveMICR"
																	runat="server"></TD>
															<TD style="WIDTH: 80px"></TD>
															<TD></TD>
														</TR>
														<TR>
															<TD>Address</TD>
															<TD colSpan="3"><INPUT class="inputText" id="txtSaveAdd1" style="WIDTH: 350px; HEIGHT: 20px" readOnly size="42"
																	name="txtSaveAdd1" runat="server"></TD>
														</TR>
														<TR>
															<TD></TD>
															<TD colSpan="3"><INPUT class="inputText" id="txtSaveAdd2" style="WIDTH: 350px; HEIGHT: 20px" readOnly size="42"
																	name="txtSaveAdd2" runat="server"></TD>
														</TR>
														<TR>
															<TD></TD>
															<TD colSpan="3"><INPUT class="inputText" id="txtSaveAdd3" style="WIDTH: 350px; HEIGHT: 20px" readOnly size="42"
																	name="txtSaveAdd3" runat="server"><INPUT id="chkSaveRecord" style="DISPLAY: none" type="checkbox" CHECKED name="chkSaveRecord"
																	runat="server">&nbsp;</TD>
														</TR>
														<TR>
															<TD>PIN</TD>
															<TD><INPUT class="inputText" id="txtSavePIN" style="HEIGHT: 20px" readOnly name="txtSavePIN"
																	runat="server"></TD>
															<TD style="WIDTH: 80px"></TD>
															<TD align="right"><INPUT class="inputButton" id="cmdPrvClient" style="WIDTH: 90px; HEIGHT: 20px" accessKey="p"
																	onclick="confirmCheckUpdate();" type="button" value="< Previous" name="cmdPrvClient" runat="server">&nbsp;
																<INPUT class="inputButton" id="cmdSave" style="WIDTH: 90px; HEIGHT: 20px" accessKey="s"
																	onclick="return ValidateDetails();" type="submit" value="Save" runat="server">&nbsp;
																<INPUT class="inputButton" id="cmdNxt" style="WIDTH: 90px; HEIGHT: 20px" accessKey="n"
																	onclick="confirmCheckUpdate();" type="button" value="Next >" name="cmdNxt" runat="server"></TD>
														</TR>
													</TABLE>
												</TD>
											</TR>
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
