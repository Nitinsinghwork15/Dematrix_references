<%@ Page language="c#" Codebehind="ClientChargesBankMngr.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.ClientChargesBankMngr" Trace="false" %>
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
		<SCRIPT language="Javascript" src="../Core/Scripts/maskcontrols.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/tabsheet.js"></SCRIPT>
		<SCRIPT>
		
	var UPDATE_FLAG = "0";					
	
	function cmdClear_onClick()
	{
		document.all("txtClientName").value = "";
		document.all("txtShortName").value = "";
		document.all("txtClientId").value = "";
		document.all("txtFromDate").value = "dd/mm/yyyy";
		document.all("txtToDate").value = "dd/mm/yyyy";
		document.all("txtAcctId").value = "";
		document.all("lstStatus").selectedIndex = 0;
	}
	function btnClear_onClick()
	{
		document.all("txtAcctNumber").value = "";
		document.all("txtBank").value = "";
		document.all("txtSaveBranch").value = "";
		document.all("txtSaveMICR").value = "";
		document.all("txtSaveAdd1").value = "";
		document.all("txtSaveAdd2").value = "";
		document.all("txtSaveAdd3").value = "";
		document.all("txtSavePIN").value = "";
		document.all("lstChrBankAccntType").selectedIndex = 0;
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
			
		//if(trim(retVal.BankName) != "")
		//	document.getElementById("txtChrBankName").value = retVal.BankName; 				
		//if(trim(retVal.BankName) != "")		
		//document.getElementById("txtChrBankName").title = retVal.BankName 
		//	+ "(" +retVal.BranchName  + ")";		
		//document.getElementById("txtChrBankCode").value =retVal.BranchCode										
		document.getElementById("txtBank").value= retVal.BranchCode			
		setUpdateFlag();
		//document.getElementById("txtChrBankMICR").value = retVal.MICR;										
		}
	
	}
	function gridDoubleClick()
	{
	 document.all("pnlSrchRslt").style.display="none";
	 document.all("pnlChgDetails").style.display="inline";	
	 document.all("pnlSearchButton").style.display = "none";
	}
	function ValidateDetails()
	{
		if((document.all("txtAcctNumber").value!="")&&((document.all("txtBank").value=="")||(document.all("lstChrBankAccntType").selectedIndex == -1)))
		{
			alert("Select bank branch and account type, if account number is available");
			return false;
		}
		else
		{
			return true;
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
		addhandlers(document.all);			
		UPDATE_FLAG = "0" ;		
		//Decide fiter panel stat 
		document.all("TABLE_1").style.display = document.all("hdnFilterPanel").value ;
		document.all("pnlSearchButton").style.display = document.all("hdnFilterPanel").value ;
	}
	function toggleFilterPanel()
	{	
	if ( document.all("TABLE_1").style.display == "none" )
		{
			document.all("TABLE_1").style.display = "inline" ; 	
			///document.all("pnlSearchButton").style.display = "inline" ; 	
			document.all("hdnFilterPanel").value = "inline";		
		}
	else 
		{
			document.all("TABLE_1").style.display = "none" ;
			///document.all("pnlSearchButton").style.display = "none" ;
			document.all("hdnFilterPanel").value = "none";
		}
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
								Font-Bold="True">Client Charge Bank</asp:label>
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
												<TD><asp:textbox id="txtClientId" runat="server" MaxLength="8" Width="142px" Height="20px" CssClass="inputText"></asp:textbox>&nbsp;</TD>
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
												<TD></TD>
												<TD style="WIDTH: 173px"></TD>
												<TD></TD>
											</TR>
											<TR>
												<TD colSpan="2"><INPUT id="hdnOpenforModify" style="WIDTH: 18px; HEIGHT: 19px" type="hidden" size="1" value="NO"
														name="hdnOpenforModify" runat="server">&nbsp; <INPUT id="hdnFilterPanel" style="WIDTH: 70px; HEIGHT: 19px" type="hidden" size="6" name="hdnFilterPanel"
														runat="server"></TD>
												<TD colSpan="2" align="right">
													<INPUT class="inputButton" id="cmdSearchClientAcct" style="WIDTH: 90px; HEIGHT: 20px" accessKey="e"
														type="submit" value="Search" name="Submit1" runat="server"> <INPUT class="inputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" onclick="return cmdClear_onClick()"
														type="button" value="Clear" name="cmdClear" accessKey="c"></TD>
												<TD></TD>
											</TR>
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
															<TD><asp:xml id="XmlChrgsBnkClientAcct" runat="server" TransformSource="css/XmlChrgsBnkClientAcct.xslt"></asp:xml></TD>
														</TR>
													</TABLE>
												</TD>
											</TR>
											<TR>
												<TD colSpan="2">
													<TABLE id="pnlChgDetails" style="BORDER-RIGHT: gray thin solid; BORDER-TOP: gray thin solid; DISPLAY: none; BORDER-LEFT: gray thin solid; BORDER-BOTTOM: gray thin solid"
														width="100%" runat="server">
														<TR>
															<TD width="25%">Client ID</TD>
															<TD width="20%"><INPUT class="inputText" id="txtSaveClientId" style="HEIGHT: 20px" readOnly type="text"
																	maxLength="8" runat="server"></TD>
															<TD width="20%">Client Name</TD>
															<TD><INPUT class="InputText" id="txtfirstHolderName" style="WIDTH: 310px; HEIGHT: 20px" readOnly
																	type="text" size="46" name="txtfirstHolderName" runat="server"></TD>
														</TR>
														<TR>
															<TD>Status</TD>
															<TD><INPUT class="inputText" id="txtStatus" style="HEIGHT: 20px" readOnly type="text" maxLength="8"
																	name="txtStatus" runat="server"></TD>
															<TD></TD>
															<TD><INPUT class="InputText" id="txtSecondHolderName" style="WIDTH: 310px; HEIGHT: 20px" readOnly
																	type="text" size="46" runat="server"></TD>
														</TR>
														<TR>
															<TD>A/c opening date</TD>
															<TD colSpan="2"><INPUT class="inputText" id="txtAcctOpeningDate" style="WIDTH: 70px; HEIGHT: 20px" readOnly
																	type="text" maxLength="8" name="txtAcctOpeningDate" runat="server" size="6">&nbsp;</TD>
															<TD>
																<INPUT class="InputText" id="txtThirdHolderName" style="WIDTH: 310px; HEIGHT: 20px" readOnly
																	type="text" size="46" runat="server"></TD>
														</TR>
														<TR>
															<TD>A/c closing date</TD>
															<TD>
																<INPUT class="inputText" id="txtAcctClosingDate" style="WIDTH: 70px; HEIGHT: 20px" readOnly
																	type="text" maxLength="8" size="8" name="txtAcctClosingDate" runat="server"></TD>
															<TD></TD>
															<TD></TD>
														</TR>
														<TR>
															<TD>Account Number</TD>
															<TD><asp:textbox id="txtAcctNumber" runat="server" MaxLength="16" Height="20px" CssClass="inputText"></asp:textbox><INPUT id="htxtLastModifiedOn" type="hidden" size="1" name="htxtLastModifiedOn" runat="server"></TD>
															<TD>&nbsp;A/c Type</TD>
															<TD><SELECT id="lstChrBankAccntType" onchange="setUpdateFlag()" style="WIDTH: 122px" tabIndex="11"
																	name="Select15" runat="server"></SELECT>
																<INPUT id="hdnSelectedItem" style="HEIGHT: 20px" type="hidden" size="1" name="hdnSelectedItem"
																	runat="server"></TD>
														</TR>
														<TR>
															<TD>Branch/Bank Code</TD>
															<TD><asp:textbox id="txtBank" runat="server" Height="20px" CssClass="INPUTtEXT" ></asp:textbox>&nbsp;
																<INPUT class="inputButton" id="cmdSearchCBank" style="HEIGHT: 20px" onclick="cmdChrgsBnkSearch_onclick()"
																	type="button" value="..."></TD>
															<TD>Branch Name</TD>
															<TD><INPUT class="inputText" id="txtSaveBranch" style="WIDTH: 310px; HEIGHT: 20px"
																	type="text" size="46" runat="server"></TD>
														</TR>
														<TR>
															<TD>
															MICR
															<TD><INPUT class="inputText" id="txtSaveMICR" style="HEIGHT: 20px" type="text" maxLength="9"
																	runat="server"></TD>
															<TD></TD>
															<TD></TD>
														</TR>
														<TR>
															<TD>Address</TD>
															<TD colSpan="3"><INPUT class="inputText" id="txtSaveAdd1" style="WIDTH: 350px; HEIGHT: 20px" readOnly type="text"
																	size="52" runat="server"></TD>
														</TR>
														<TR>
															<TD></TD>
															<TD colSpan="3"><INPUT class="inputText" id="txtSaveAdd2" style="WIDTH: 350px; HEIGHT: 20px" readOnly type="text"
																	size="42" runat="server"></TD>
														</TR>
														<TR>
															<TD></TD>
															<TD colSpan="3"><INPUT class="inputText" id="txtSaveAdd3" style="WIDTH: 350px; HEIGHT: 20px" readOnly type="text"
																	size="42" runat="server"><INPUT id="chkSaveRecord" type="checkbox" CHECKED name="chkSaveRecord" runat="server" style="DISPLAY: none">&nbsp;</TD>
														</TR>
														<TR>
															<TD>PIN</TD>
															<TD><INPUT class="inputText" id="txtSavePIN" style="HEIGHT: 20px" readOnly type="text" maxLength="6"
																	runat="server"></TD>
															<TD></TD>
															<TD align="right"><INPUT class="inputButton" id="btnClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="c"
																	onclick="return btnClear_onClick()" type="button" value="Clear" name="btnClear">&nbsp;
																<INPUT class="inputButton" id="cmdPrvClient" style="WIDTH: 90px; HEIGHT: 20px" onclick="confirmCheckUpdate();"
																	type="button" value="< Previous" name="cmdPrvClient" runat="server" accessKey="p">&nbsp;
																<INPUT class="inputButton" id="cmdSave" style="WIDTH: 90px; HEIGHT: 20px" type="submit"
																	value="Save" runat="server" accessKey="s" onclick="return ValidateDetails();">&nbsp;
																<INPUT class="inputButton" id="cmdNxt" style="WIDTH: 90px; HEIGHT: 20px" onclick="confirmCheckUpdate();"
																	type="button" value="Next >" name="cmdNxt" runat="server" accessKey="n"></TD>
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
