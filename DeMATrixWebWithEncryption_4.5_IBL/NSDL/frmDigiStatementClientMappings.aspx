<%@ Page language="c#" Codebehind="frmDigiStatementClientMappings.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.frmDigiStatementClientMappings" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<TITLE>frmDigiStatementClientMappings</TITLE>
		<meta content="Microsoft Visual Studio .NET 7.1" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/tabsheet.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/IndividualAccnt.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<script>
		
		function addhandlers(f)
				{
					var count  = document.all("lstClientsList").length*1;				 
					for (var i=0 ; i<count ; i++ )
					{					
								document.all("lstClientsList")[i].selected = true ;
					}
							
					for(var i = 0; i < f.length; i++)
					{
						var e = f[i]; 
						// numbers  
						if (e.name == "txtBranchCode" || e.name == "txtFromClientId" || e.name == "txtToClientId"
						||e.name == "txtClientId" ||e.name =="txtAmountLessGreater" ||e.name =="txtDaysLessGreater"
						||e.name == "txtAmountRangeFrom" ||e.name == "txtAmountRangeTO" ||e.name == "txtAmountRangeTO"
						||e.name == "txtDaysFrom" ||e.name == "txtDaysTo")
						{   
							e.onkeypress = new Function ("eventHandler('NUMBER')") ;	
						}
						//else if (e.name == "txtBankAcct")
						//{      
							//e.onkeydown = new Function("eventHandler('STRING')");	
						//}
					}      
					return true ;
				}
				
				function cmdSearchBranchCode_Onclick()
				{
					var retVal; 
					retVal = window.showModalDialog("../NSDL/FrameBranchHelpList.htm"); 
					if (retVal 	!= null) 
					{ 
						document.all("txtBranchCode").value=retVal.BranchCode; 
						
					} 
					return;
				}
				
				function cmdClientIDFrom_Onclick()
				{
					var retVal; 
					var oArg = new Object();
					oArg.AcctType="All";
					retVal = window.showModalDialog("FrameBOClientHelpList.htm",oArg); 
					if(retVal == null)
					{
						return;
					}	
					document.all("txtFromClientId").value=retVal.ClientId;
				}
				function cmdClientIDTo_Onclick()
				{
					var retVal; 
					var oArg = new Object();
					oArg.AcctType="All";
					retVal = window.showModalDialog("FrameBOClientHelpList.htm",oArg); 
					if(retVal == null)
					{
						return;
					}	
					document.all("txtToClientId").value=retVal.ClientId;
				}
				function getBillSchemesSource()
				{
					var retVal; 
					retVal = window.showModalDialog("FrameBillSchemeHelpList.htm"); 
					if(retVal == null)
						{
							return;
						}	 
					document.all("txtBillSchemeCode").value=retVal.SchemeCode;
					document.all("txtBillScheme").value=retVal.SchemeDesc;
				}
				
				
		</script>
	</HEAD>
	<body onload="InitializeMenuArea();addhandlers(document.all);">
		<DIV style="Z-INDEX: 1; LEFT: 50px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 10px; HEIGHT: 4.15%"
			DESIGNTIMEDRAGDROP="484">
			<form id="frmDigiStatementClientMappings" method="post" runat="server">
				<TABLE id="Table1" cellSpacing="0" cellPadding="1" width="100%" border="0">
					<TR>
						<TD style="HEIGHT: 18px" colSpan="2"><STRONG><FONT color="#0000ff" size="3">&nbsp; <FONT size="2">
										Map Clients to digital statement service</FONT> </FONT></STRONG>
						</TD>
					</TR>
					<TR>
						<TD style="HEIGHT: 20px" colSpan="2" rowSpan="1">&nbsp;
							<asp:label id="lblMessage" runat="server" ForeColor="Red" Width="464px">lblMessage</asp:label></TD>
						</TD></TR>
					<TR>
						<TD vAlign="top">
							<TABLE id="Table4" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; BORDER-BOTTOM: 1px solid"
								cellSpacing="1" cellPadding="1" width="100%" border="0">
								<TR>
									<TD vAlign="top"><INPUT id="rdbSpecificCriteria" tabIndex="3" type="radio" value="rdbSpecificCriteria" name="Clients"
											runat="server">&nbsp;Specific Criteria
										<FIELDSET><LEGEND>Map Client to digital statement service with</LEGEND>
											<TABLE id="Table5" style="WIDTH: 669px; HEIGHT: 360px" cellSpacing="0" cellPadding="1"
												width="669" border="0">
												<TR>
													<TD style="WIDTH: 147px"><INPUT id="chkBranchCode" type="checkbox" name="chkBranchCode">&nbsp;Branch&nbsp;Code
													</TD>
													<TD style="WIDTH: 297px"><INPUT class="InputText" id="txtBranchCode" style="WIDTH: 72px; HEIGHT: 20px" tabIndex="6"
															type="text" maxLength="6" size="6" name="txtBranchCode" runat="server" WIDTH="137">&nbsp;<INPUT class="InputText" id="txtBranchName" style="WIDTH: 152px; HEIGHT: 20px" tabIndex="6"
															type="text" maxLength="6" size="20" name="txtBranchName" runat="server" WIDTH="137">&nbsp;<INPUT class="inputbutton" id="cmdSearchBranchCode" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchBranchCode_Onclick();"
															tabIndex="7" type="button" value="..." name="cmdSearchBranchCode" runat="server"></TD>
													<TD align="center"><INPUT id="chkSelectiveClients" type="checkbox" name="chkSelectiveClients">&nbsp;Selective 
														Clients</TD>
												</TR>
												<TR>
													<TD style="WIDTH: 147px; HEIGHT: 17px"><INPUT id="chkShortName" type="checkbox" name="chkShortName">&nbsp;Short 
														Name</TD>
													<TD style="WIDTH: 297px; HEIGHT: 17px"><INPUT class="InputText" id="txtShortName" style="WIDTH: 88px; HEIGHT: 20px" tabIndex="6"
															type="text" maxLength="10" size="9" name="txtShortName" runat="server" WIDTH="137"></TD>
													<TD style="HEIGHT: 110px" align="center" rowSpan="4"><SELECT id="lstClientsList" style="WIDTH: 120px; HEIGHT: 144px" multiple size="9" name="lstClientsList"
															runat="server"></SELECT></TD>
												</TR>
												<TR>
													<TD style="WIDTH: 147px; HEIGHT: 14px"><INPUT id="chkBillScheme" type="checkbox" name="chkBillScheme">&nbsp;Bill 
														Scheme</TD>
													<TD style="WIDTH: 297px; HEIGHT: 14px"><INPUT class="InputText" id="txtBillSchemeCode" style="WIDTH: 72px; HEIGHT: 20px" tabIndex="6"
															type="text" maxLength="6" size="6" name="txtBillSchemeCode" runat="server" WIDTH="137">&nbsp;<INPUT class="InputButton" id="cmdSchemeSearch" style="HEIGHT: 20px" onclick="getBillSchemesSource()"
															type="button" value="..." name="cmdSchemeSearch">&nbsp;<INPUT class="InputText" id="txtBillScheme" style="WIDTH: 176px; HEIGHT: 20px" tabIndex="6"
															type="text" maxLength="6" size="24" name="txtBillScheme" runat="server" WIDTH="137"></TD>
												</TR>
												<TR>
													<TD style="WIDTH: 147px; HEIGHT: 15px"><INPUT id="chkUnassignedClients" type="checkbox" name="chkUnassignedClients">&nbsp;Unassigned 
														Clients</TD>
													<TD style="WIDTH: 297px; HEIGHT: 15px"></TD>
												</TR>
												<TR>
													<TD style="WIDTH: 147px; HEIGHT: 13px"><INPUT id="chkClientId" type="checkbox" name="chkClientId">&nbsp;Client 
														Id range&nbsp;&nbsp; From</TD>
													<TD style="WIDTH: 297px; HEIGHT: 13px"><INPUT class="InputText" id="txtFromClientId" style="WIDTH: 104px; HEIGHT: 20px" tabIndex="8"
															type="text" maxLength="8" onchange="CopyTo(this.value,'txtToClientId');" size="12" name="txtFromClientId" runat="server">&nbsp;<BUTTON class="InputButton" id="cmdClientIDFrom" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdClientIDFrom_Onclick();"
															tabIndex="9" name="cmdClientIDFrom" type="button" runat="server" value="...">...</BUTTON>&nbsp;&nbsp;To
														<INPUT class="InputText" id="txtToClientId" style="WIDTH: 96px; HEIGHT: 20px" tabIndex="10"
															type="text" maxLength="8" size="10" name="txtToClientId" runat="server">&nbsp;<BUTTON class="InputButton" id="cmdClientIDTo" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdClientIDTo_Onclick();"
															tabIndex="11" name="cmdClientIDTo" type="button" runat="server" value="...">...</BUTTON></TD>
												</TR>
												<TR>
													<TD style="WIDTH: 147px"><INPUT id="chkActivationDate" type="checkbox" name="chkActivationDate">&nbsp;Activation 
														Date From</TD>
													<TD style="WIDTH: 297px"><INPUT class="inputText" id="txtActivationDateFrom" onkeydown="date_onkeydown()" style="WIDTH: 80px; HEIGHT: 20px"
															tabIndex="9" type="text" maxLength="10" size="11" value="dd/mm/yyyy" name="txtActivationDateFrom" runat="server">&nbsp;To
														<INPUT class="inputText" id="txtActivationDateTo" onkeydown="date_onkeydown()" style="WIDTH: 80px; HEIGHT: 20px"
															tabIndex="9" type="text" maxLength="10" size="11" value="dd/mm/yyyy" name="txtActivationDateTo"
															runat="server"></TD>
													<TD>&nbsp;</TD>
												</TR>
												<TR>
													<TD style="WIDTH: 147px">Select Client Types</TD>
													<TD style="WIDTH: 297px"></TD>
													<TD vAlign="top" rowSpan="4">
														<FIELDSET><LEGEND style="WIDTH: 226px; HEIGHT: 13px">Action to be taken on existing 
																records</LEGEND>
															<TABLE id="Table7" cellSpacing="0" cellPadding="1" width="100%" border="0">
																<TR>
																	<TD><INPUT id="rdbNewRec" tabIndex="3" type="radio" value="rdbNewRec" name="Clients" runat="server">&nbsp;Only 
																		Insert New Records</TD>
																</TR>
																<TR>
																	<TD><INPUT id="rdbUpdate" tabIndex="3" type="radio" value="rdbUpdate" name="Clients" runat="server">&nbsp;Only 
																		Update Email address for existing Records</TD>
																</TR>
																<TR>
																	<TD><INPUT id="rdbNewUpdate" tabIndex="3" type="radio" CHECKED value="rdbNewUpdate" name="Clients"
																			runat="server">&nbsp;Insert new records and update Email address for 
																		existing records</TD>
																</TR>
																<TR>
																	<TD><INPUT id="rdbDelete" tabIndex="3" type="radio" value="rdbDelete" name="Clients" runat="server">&nbsp;Delete 
																		all existing records and insert records with latest data</TD>
																</TR>
															</TABLE>
														</FIELDSET>
													</TD>
												</TR>
												<TR>
													<TD style="WIDTH: 147px">Individual</TD>
													<TD style="WIDTH: 297px"><INPUT id="chkResident" type="checkbox" name="chkResident">&nbsp;Resident
														<INPUT id="chkNRI" type="checkbox" name="chkNRI">&nbsp;NRI <INPUT id="chkForeignNational" type="checkbox" name="chkForeignNational">&nbsp;Foreign 
														National</TD>
												</TR>
												<TR>
													<TD style="WIDTH: 147px; HEIGHT: 13px">Corporate</TD>
													<TD style="WIDTH: 297px; HEIGHT: 13px" vAlign="middle" align="left">
														<P><INPUT id="chkFI" type="checkbox" name="chkFI">&nbsp;FI <INPUT id="chkFII" type="checkbox" name="chkFII">FII
															<INPUT id="chkCorporateBody" type="checkbox" name="chkCorporateBody">&nbsp;Corporate 
															Body&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; <INPUT id="chkMutualFund" type="checkbox" name="chkMutualFund">Mutual 
															Fund <INPUT id="chkTrust" type="checkbox" name="chkTrust">&nbsp;Trust <INPUT id="chkBank" type="checkbox" name="chkBank">&nbsp;Bank
														</P>
													</TD>
												</TR>
												<TR>
													<TD style="WIDTH: 147px">Clearing Member</TD>
													<TD style="WIDTH: 297px"><INPUT id="chkCM" type="checkbox" name="chkCM">&nbsp;Clearing 
														Member</TD>
												</TR>
											</TABLE>
										</FIELDSET>
									</TD>
								</TR>
								<tr>
									<TD><INPUT id="rdbAllClientsWithEmail" tabIndex="3" type="radio" value="" name="Clients" runat="server">&nbsp;All 
										Clients With Email Ids</TD>
								</tr>
								<tr>
									<TD>
										<FIELDSET style="WIDTH: 424px; HEIGHT: 74px"><LEGEND>Service to be Assigned for Period</LEGEND>
											<TABLE id="Table6" style="WIDTH: 424px; HEIGHT: 46px" cellSpacing="0" cellPadding="1" width="424"
												border="0">
												<TR>
													<TD><INPUT id="chkStartDate" type="checkbox" name="chkStartDate">&nbsp;Start 
														Date&nbsp;&nbsp;&nbsp;<INPUT class="inputText" id="txtStartDateFrom" onkeydown="date_onkeydown()" style="WIDTH: 80px; HEIGHT: 20px"
															tabIndex="9" type="text" maxLength="10" size="11" value="dd/mm/yyyy" name="txtStartDateFrom" runat="server">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 
														End Date&nbsp; <INPUT class="inputText" id="txtStartDateTo" onkeydown="date_onkeydown();" style="WIDTH: 80px; HEIGHT: 20px"
															tabIndex="9" type="text" maxLength="10" size="11" value="dd/mm/yyyy" name="txtStartDateTo" runat="server">
													</TD>
												</TR>
												<TR>
													<TD><INPUT id="chkFromAcctActivationDate" type="checkbox" name="chkFromAcctActivationDate">
														&nbsp;From Account Activation Date&nbsp;
													</TD>
												</TR>
											</TABLE>
										</FIELDSET>
										<INPUT class="inputbutton" id="cmdMap" style="WIDTH: 74px; HEIGHT: 20px" accessKey="S"
											tabIndex="16" type="submit" value="Map" name="cmdMap" runat="server">&nbsp;<INPUT class="inputbutton" id="cmdClear" style="WIDTH: 74px; HEIGHT: 20px" accessKey="S"
											tabIndex="16" type="submit" value="Clear" name="cmdClear" runat="server">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
									</TD>
								</tr>
							</TABLE>
						</TD>
					</TR>
				</TABLE>
			</form>
		</DIV>
	</body>
</HTML>
