<%@ Page language="c#" Codebehind="FrmViewOutstandings.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.FrmViewOutstandings" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
  <HEAD>
		<TITLE>FrmViewOutstandings</TITLE>
		<meta content="Microsoft Visual Studio .NET 7.1" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<!--<SCRIPT language=Javascript src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language=Javascript src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language=Javascript src="scripts/util.js"></SCRIPT>
		<SCRIPT language=Javascript src="scripts/tabsheet.js"></SCRIPT>
		<SCRIPT language=Javascript src="scripts/IndividualAccnt.js"></SCRIPT>
		<SCRIPT language=Javascript src="../core/scripts/maskcontrols.js"></SCRIPT>-->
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
					if(document.all("rdbChargebranchwise").checked==true)
						retVal = window.showModalDialog("../Core/frameBankSearch.htm");			
					else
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
				function cmdSearchClientId_Onclick()
				{
					var retVal; 
					var oArg = new Object();
					oArg.AcctType="All";
					retVal = window.showModalDialog("FrameBOClientHelpList.htm",oArg); 
					if(retVal == null)
					{
						return;
					}	
					document.all("txtClientId").value=retVal.ClientId;
				}
				function rdbAllAmount_OnClick()
				{
					document.all("txtAmountLessGreater").value="";
					document.all("txtAmountRangeFrom").value="";
					document.all("txtAmountRangeTO").value="";
					document.all("txtAmountLessGreater").disabled=true;
					document.all("txtAmountRangeFrom").disabled=true;
					document.all("txtAmountRangeTO").disabled=true;
				}
				function rdbDaysAll_OnClick()
				{
					document.all("txtDaysLessGreater").value="";
					document.all("txtDaysFrom").value="";
					document.all("txtDaysTo").value="";
					document.all("txtDaysLessGreater").disabled=true;
					document.all("txtDaysFrom").disabled=true;
					document.all("txtDaysTo").disabled=true;
				}
				
				function rdbAmountGreater_OnClick()
				{
					document.all("txtAmountRangeFrom").value="";
					document.all("txtAmountRangeTO").value="";
					document.all("txtAmountLessGreater").value="";
					document.all("txtAmountLessGreater").disabled=false;
					document.all("txtAmountLessGreater").focus();
					document.all("txtAmountRangeFrom").disabled=true;
					document.all("txtAmountRangeTO").disabled=true;
					
				}
				function rdbAmountLess_OnClick()
				{
					document.all("txtAmountLessGreater").value="";
					document.all("txtAmountRangeFrom").value="";
					document.all("txtAmountRangeTO").value="";
					document.all("txtAmountLessGreater").disabled=false;
					document.all("txtAmountLessGreater").focus();
					document.all("txtAmountRangeFrom").disabled=true;
					document.all("txtAmountRangeTO").disabled=true;
				}
				function rdbAmountRange_OnClick()
				{	
					document.all("txtAmountLessGreater").value="";
					document.all("txtAmountRangeFrom").value="";
					document.all("txtAmountRangeTO").value="";
					document.all("txtAmountLessGreater").disabled=true;
					document.all("txtAmountRangeFrom").disabled=false;
					document.all("txtAmountRangeFrom").focus();
					document.all("txtAmountRangeTO").disabled=false;
				}
				
				function rdbDaysGreater_OnClick()
				{
					document.all("txtDaysLessGreater").value="";
					document.all("txtDaysFrom").value="";
					document.all("txtDaysTo").value="";
					document.all("txtDaysLessGreater").disabled=false;
					document.all("txtDaysLessGreater").focus();
					document.all("txtDaysFrom").disabled=true;
					document.all("txtDaysTo").disabled=true;
				}
				function rdbDaysLess_OnClick()
				{	
					document.all("txtDaysLessGreater").value="";
					document.all("txtDaysFrom").value="";
					document.all("txtDaysTo").value="";
					document.all("txtDaysLessGreater").disabled=false;
					document.all("txtDaysLessGreater").focus();
					document.all("txtDaysFrom").disabled=true;
					document.all("txtDaysTo").disabled=true;
				}
				
				function rdbDaysRange_OnClick()
				{
					document.all("txtDaysFrom").value="";
					document.all("txtDaysTo").value="";
					document.all("txtDaysLessGreater").disabled=true;
					document.all("txtDaysLessGreater").value="";
					document.all("txtDaysFrom").disabled=false;
					document.all("txtDaysFrom").focus();
					document.all("txtDaysTo").disabled=false;
				}
				function rdbSpecificClients_OnClick()
				{
					document.all("txtFromClientId").value="";
					document.all("txtToClientId").value="";
					document.all("txtClientId").value="";
					document.all("txtClientId").disabled=false;
					document.all("cmdSearchClientId").disabled=false;
					document.all("cmdAdd").disabled=false;
					document.all("cmdClear").disabled=false;
					document.all("txtFromClientId").disabled=true;
					document.all("txtToClientId").disabled=true;
					document.all("cmdClientIDFrom").disabled=true;
					document.all("cmdClientIDTo").disabled=true;
					
				}
				function rdbClientRange_OnClick()
				{
					document.all("txtFromClientId").value="";
					document.all("txtToClientId").value="";
					document.all("txtClientId").disabled=true;
					document.all("cmdSearchClientId").disabled=true;
					document.all("cmdAdd").disabled=true;
					document.all("cmdClear").disabled=true;
					document.all("txtFromClientId").disabled=false;
					document.all("txtToClientId").disabled=false;
					document.all("cmdClientIDFrom").disabled=false;
					document.all("cmdClientIDTo").disabled=false;
					document.getElementById("lstClientsList").innerText="";
					document.all("txtClientId").value="";
				}
				function rdbAllClients_OnClick()
				{
					document.all("txtFromClientId").value="";
					document.all("txtToClientId").value="";
					document.all("txtClientId").disabled=true;
					document.all("cmdSearchClientId").disabled=true;
					document.all("cmdAdd").disabled=true;
					document.all("cmdClear").disabled=true;
					document.all("txtFromClientId").disabled=true;
					document.all("txtToClientId").disabled=true;
					document.all("cmdClientIDFrom").disabled=true;
					document.all("cmdClientIDTo").disabled=true;
					document.getElementById("lstClientsList").innerText="";
					document.all("txtClientId").value="";
					
				}
				
				function body_onload()
				{
					if(document.all("rdbAllClients").checked)
					{
					 rdbAllClients_OnClick();
					}
					else if(document.all("rdbClientRange").checked)
					{
						document.all("txtClientId").disabled=true;
						document.all("cmdSearchClientId").disabled=true;
						document.all("cmdAdd").disabled=true;
						document.all("cmdClear").disabled=true;
						document.all("txtFromClientId").disabled=false;
						document.all("txtToClientId").disabled=false;
						document.all("cmdClientIDFrom").disabled=false;
						document.all("cmdClientIDTo").disabled=false;
						document.getElementById("lstClientsList").innerText="";
						document.all("txtClientId").value="";
					}
					else if(document.all("rdbSpecificClients").checked)
					{
					document.all("txtFromClientId").value="";
					document.all("txtToClientId").value="";
					document.all("txtClientId").disabled=false;
					document.all("cmdSearchClientId").disabled=false;
					document.all("cmdAdd").disabled=false;
					document.all("cmdClear").disabled=false;
					document.all("txtFromClientId").disabled=true;
					document.all("txtToClientId").disabled=true;
					document.all("cmdClientIDFrom").disabled=true;
					document.all("cmdClientIDTo").disabled=true;
					}
				
					if(document.all("rdbAllAmount").checked)	
					{
						rdbAllAmount_OnClick()
					}
					else if(document.all("rdbAmountGreater").checked || document.all("rdbAmountLess").checked)	
					{
						document.all("txtAmountRangeFrom").value="";
						document.all("txtAmountRangeTO").value="";
						document.all("txtAmountLessGreater").disabled=false;
						document.all("txtAmountLessGreater").focus();
						document.all("txtAmountRangeFrom").disabled=true;
						document.all("txtAmountRangeTO").disabled=true;
					}
					else if(document.all("rdbAmountRange").checked)
					{	
						document.all("txtAmountLessGreater").value="";
						document.all("txtAmountLessGreater").disabled=true;
						document.all("txtAmountRangeFrom").disabled=false;
						document.all("txtAmountRangeFrom").focus();
						document.all("txtAmountRangeTO").disabled=false;
					}

					if(document.all("rdbDaysAll").checked)	
					{
						rdbDaysAll_OnClick()
					}
					else if(document.all("rdbDaysGreater").checked || document.all("rdbDaysLess").checked)
					{
						document.all("txtDaysFrom").value="";
						document.all("txtDaysTo").value="";
						document.all("txtDaysLessGreater").disabled=false;
						document.all("txtDaysLessGreater").focus();
						document.all("txtDaysFrom").disabled=true;
						document.all("txtDaysTo").disabled=true;
					}
					else if(document.all("rdbDaysRange").checked)	
					{
						document.all("txtDaysLessGreater").disabled=true;
						document.all("txtDaysLessGreater").value="";
						document.all("txtDaysFrom").disabled=false;
						document.all("txtDaysFrom").focus();
						document.all("txtDaysTo").disabled=false;
					}
				}
				
				function cmdView_OnClick()
				{
					document.all("txtAmountRangeFrom").disabled=false;
					document.all("txtAmountRangeTO").disabled=false;
				
				   var sError = "";
				   if(document.all("rdbAmountGreater").checked==true ||document.all("rdbAmountLess").checked==true)
					{
					  if(document.all("txtAmountLessGreater").value.length==0)
						{
							sError = sError + "Please Enter Amount.\n";
						}
					}
					if(document.all("rdbDaysGreater").checked==true ||document.all("rdbDaysLess").checked==true)
					{
					  if(document.all("txtDaysLessGreater").value.length==0)
						{
							sError = sError + "Please Enter Days.\n";
						}
					}
					
					if(document.all("rdbAmountRange").checked==true)
					{
					  if(document.all("txtAmountRangeFrom").value.length==0 || document.all("txtAmountRangeTO").value.length==0)
						{
							sError = sError + "Please Enter Range of Amount.\n";
						}
					}
					
					if(document.all("rdbDaysRange").checked==true)
					{
					  if(document.all("txtDaysFrom").value.length==0 || document.all("txtDaysTo").value.length==0)
						{
							sError = sError + "Please Enter Range of Amount.\n";
						}
					}
					
					if(document.all("rdbClientRange").checked==true)
					{
					  if(document.all("txtFromClientId").value.length==0 || document.all("txtToClientId").value.length==0)
						{
							sError = sError + "Please Enter Range of Clients.\n";
						}
					  else if(document.getElementById("txtFromClientId").value.trim().length < 8 ||document.getElementById("txtToClientId").value.trim().length<8)
					   {	
							sError = sError + "Enter 8 digits Client ID.\n";
							document.getElementById("txtFromClientId").value="";
							document.getElementById("txtToClientId").value="";
							document.getElementById("txtFromClientId").focus();
					   }
					   else if(document.getElementById("txtFromClientId").value > document.getElementById("txtToClientId").value)
					   {
							sError = sError + "From Client Id can not be greater than To Client Id.\n";
							document.getElementById("txtFromClientId").value="";
							document.getElementById("txtToClientId").value="";
							document.getElementById("txtFromClientId").focus();
					   }
						
					}
					if(document.all("rdbSpecificClients").checked==true)
					{
					 if(document.getElementById("lstClientsList").innerText==0)
						{
							sError = sError + "Please Enter Clients in Listbox.\n";
						}
						else
						{
							var count  = document.all("lstClientsList").length*1;				 
							for (var i=0 ; i<count ; i++ )
							{					
								document.all("lstClientsList")[i].selected = true ;
							}
						}
					}
					if(sError != "")
					{
						alert(sError);
						document.all("tblSearch").style["display"]="none";
						return false;
					}
					
					return true;
				}
				function cmdAdd_OnClick()
				{
					if(document.all("rdbSpecificClients").checked==true)
					{
						if(document.all("txtClientId").value.trim() == "")
						{
							alert("Enter Client Id To Add It In ListBox." );
							document.all("tblSearch").style["display"]="none";	
							return;
						}
						if(document.getElementById("txtClientId").value.trim().length < 8)
						{
							alert("Enter 8 digits Client ID");
							document.getElementById("txtClientId").value="";
							document.getElementById("txtClientId").focus();
							document.all("tblSearch").style["display"]="none";
							return;
						}
						var txtClientId = document.getElementById("txtClientId");
						var lstClient = document.all("lstClientsList");
						var newoption; 
						if(lstClient.length >= 15)
						{
							alert("Can not add more clients to list, maximum 15 clients are allowed");
							return;
						}
						if(txtClientId.value != "" )
						{
							var bClientExists;
							for(var i = lstClient.length-1; i >= 0 ;--i)
							{
								if(lstClient[i].text == txtClientId.value)
								{
									bClientExists = true;						
								}				
							}
							if(!bClientExists)
							{
								newoption = document.createElement("OPTION");			
								newoption.text = txtClientId.value;
								newoption.selected = true;
								lstClient.add(newoption);
								txtClientId.value = "";
							}
							else
							{
								alert("This Id already exist in list");
								txtClientId.value = "";
							}
						}
								
					}						
				}
				
				function cmdClear_OnClick()
				{
					document.getElementById("lstClientsList").innerText="";
					
				}
				function cmdClearAll_OnClick()
				{
					document.all("txtClientId").value="";
					document.all("txtBranchCode").value="";
					document.all("txtFromClientId").value="";
					document.all("txtToClientId").value="";
					document.all("txtBankAcct").value="";
					document.all("txtAmountLessGreater").value="";
					document.all("txtAmountRangeFrom").value="";
					document.all("txtAmountRangeTO").value="";
					document.all("txtDaysLessGreater").value="";
					document.all("txtDaysFrom").value="";
					document.all("txtDaysTo").value="";
					document.all("rdbChargebranchwise").checked=true;
					document.all("rdbClientRange").checked=true;
					document.all("rdbAllAmount").checked=true;
					document.all("rdbDaysAll").checked=true;
					document.getElementById("tblSearch").style.display="none";
					document.getElementById("lstClientsList").innerText="";
				
				}
				function Disable()
				{
					document.all("txtAmountLessGreater").disabled=true;
					document.all("txtAmountRangeFrom").disabled=true;
					document.all("txtAmountRangeTO").disabled=true;
					document.all("txtDaysLessGreater").disabled=true;
					document.all("txtDaysFrom").disabled=true;
					document.all("txtDaysTo").disabled=true;
		
				}
				
				
				
		</script>
</HEAD>
	<body onload="InitializeMenuArea();addhandlers(document.all);body_onload()">
		<DIV style="Z-INDEX: 1; LEFT: 50px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 10px; HEIGHT: 100%"
			DESIGNTIMEDRAGDROP="484">
			<form id="FrmViewOutstandings" method="post" runat="server">
				<table id="Maintable" cellSpacing="0" cellPadding="0" border="1">
				</table>
				<TABLE id="Table1" cellSpacing="0" cellPadding="0" width="100%" border="0">
					<TR>
						<TD colSpan="2"><STRONG><FONT color="#0000ff" size="3">&nbsp; <FONT size="2"><span id="lblTitle">View 
											Finacle Outstanding </span></FONT></FONT></STRONG>
						</TD>
					</TR>
					<TR>
						<TD colSpan="2" rowSpan="1">&nbsp;
							<asp:label id="lblMessage" runat="server" ForeColor="Red" Width="100%">lblMessage</asp:label></TD></TD></TR>
					<TR>
						<TD vAlign="top" width="100%">
							<P>
								<TABLE id="Table4" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; BORDER-BOTTOM: 1px solid"
									cellSpacing="0" cellPadding="0" width="100%" border="0">
									<TR>
										<TD width="80%">
											<FIELDSET style="WIDTH: 94%"><LEGEND>Clients</LEGEND>&nbsp;&nbsp; <INPUT id="rdbAllClients" onclick="rdbAllClients_OnClick();" tabIndex="1" type="radio"
													name="Clients" runat="server">&nbsp;All Clients&nbsp;&nbsp;&nbsp;&nbsp;<INPUT id="rdbClientRange" onclick="rdbClientRange_OnClick();" tabIndex="2" type="radio"
													CHECKED name="Clients" runat="server">&nbsp;Range Of Clients&nbsp; <INPUT id="rdbSpecificClients" onclick="rdbSpecificClients_OnClick();" tabIndex="3" type="radio"
													name="Clients" runat="server">&nbsp;Specific Clients</FIELDSET>
											<TABLE id="Table5" height="100%" cellSpacing="0" cellPadding="0" width="100%" border="0">
												<TR>
													<TD style="WIDTH: 86px; HEIGHT: 22px">Branch&nbsp;Type
													</TD>
													<TD style="HEIGHT: 22px"><INPUT id="rdbDPbranchwise" tabIndex="4" type="radio" CHECKED name="BranchWise" runat="server">&nbsp;Financial 
														Detail-wise&nbsp; <INPUT id="rdbChargebranchwise" tabIndex="5" type="radio" name="BranchWise" runat="server">&nbsp;Billing 
														Detail-wise&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Branch <INPUT class="InputText" id="txtBranchCode" style="WIDTH: 89px; HEIGHT: 20px" tabIndex="6"
															type="text" maxLength="6" size="9" name="txtBranchCode" runat="server" WIDTH="137">&nbsp;<INPUT class="inputbutton" id="cmdSearchBranchCode" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchBranchCode_Onclick();"
															tabIndex="7" type="button" value="..." name="cmdSearchBranchCode" runat="server"></TD>
												</TR>
												<TR>
													<TD style="WIDTH: 86px">Client Id From</TD>
													<TD><INPUT class="InputText" id="txtFromClientId" style="WIDTH: 111px; HEIGHT: 20px" tabIndex="8"
															type="text" maxLength="8" onchange="CopyTo(this.value,'txtToClientId');" size="13"
															name="txtFromClientId" runat="server">&nbsp;<BUTTON class="InputButton" id="cmdClientIDFrom" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdClientIDFrom_Onclick();"
															tabIndex="9" name="cmdClientIDFrom" type="button" runat="server" value="...">...</BUTTON>&nbsp;&nbsp;&nbsp;&nbsp; 
														&nbsp;Client ID To <INPUT class="InputText" id="txtToClientId" style="WIDTH: 96px; HEIGHT: 20px" tabIndex="10"
															type="text" maxLength="8" size="10" name="txtToClientId" runat="server">&nbsp;<BUTTON class="InputButton" id="cmdClientIDTo" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdClientIDTo_Onclick();"
															tabIndex="11" name="cmd" type="button" runat="server" value="...">...</BUTTON></TD>
												</TR>
												<TR>
													<TD style="WIDTH: 86px">Bank Account</TD>
													<TD><INPUT class="inputText" id="txtBankAcct" style="WIDTH: 152px; HEIGHT: 20px" tabIndex="12"
															type="text" maxLength="16" size="20" name="txtBankAcct" runat="server"></TD>
												</TR>
											</TABLE>
											Outstanding Criteria
										</TD>
										<TD style="HEIGHT: 100%" vAlign="top" align="left" rowSpan="2">
											<TABLE id="tblSpecific" cellSpacing="0" cellPadding="0" width="100%" border="0" runat="server">
												<TR>
													<TD><SELECT id="lstClientsList" style="WIDTH: 144px; HEIGHT: 128px" multiple size="8" name="lstClientsList"
															runat="server"></SELECT></TD>
												</TR>
												<TR>
													<TD>Client Id <INPUT class="InputText" id="txtClientId" style="WIDTH: 96px; HEIGHT: 20px" tabIndex="32"
															type="text" maxLength="8" size="10" name="txtClientId" runat="server">&nbsp;<INPUT class="inputbutton" id="cmdSearchClientId" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchClientId_Onclick()"
															tabIndex="33" type="button" value="..." name="cmdSearchClientId" runat="server"></TD>
												</TR>
												<TR>
													<TD><INPUT class="InputButton" id="cmdAdd" style="WIDTH: 72px; HEIGHT: 20px" onclick="cmdAdd_OnClick();"
															tabIndex="34" type="button" value="Add" name="cmdAdd" runat="server">&nbsp;<INPUT class="InputButton" id="cmdClear" style="WIDTH: 72px; HEIGHT: 20px" onclick="cmdClear_OnClick();"
															tabIndex="35" type="button" value="Clear List" name="cmdClear" runat="server"></TD>
												</TR>
												<TR>
													<TD style="HEIGHT: 100%" vAlign="bottom" align="left">Outstanding Details As 
														On&nbsp;
														<asp:label id="lblOSDate" runat="server" Width="88px" Height="12px"></asp:label></TD>
												</TR>
												<TR>
													<TD style="HEIGHT: 100%" vAlign="bottom" align="right">
														<p>&nbsp;</p>
														<p>&nbsp;</p>
														<p>&nbsp;</p>
													</TD>
												</TR>
												<TR>
													<TD style="HEIGHT: 100%" vAlign="bottom" align="right"><INPUT class="InputButton" id="cmdView" style="WIDTH: 72px; HEIGHT: 20px" onclick="return cmdView_OnClick();"
															tabIndex="36" type="submit" value="View" name="cmdView" runat="server">&nbsp;<INPUT class="InputButton" id="cmdClearAll" style="WIDTH: 72px; HEIGHT: 20px" onclick="cmdClearAll_OnClick();"
															tabIndex="37" type="button" value="Clear" name="cmdClearAll" runat="server"></TD>
												</TR>
												<TR>
													<TD style="HEIGHT: 100%" vAlign="bottom"></TD>
												</TR>
												<TR>
													<TD style="HEIGHT: 86.66%" vAlign="bottom"></TD>
												</TR>
												<TR>
													<TD style="HEIGHT: 100%" vAlign="bottom"></TD>
												</TR>
											</TABLE>
										</TD>
									</TR>
									<TR>
										<TD vAlign="top">
											<FIELDSET style="WIDTH: 21.12%; HEIGHT: 185px"><LEGEND>Sort Order</LEGEND>
												<TABLE id="Table8" cellSpacing="0" cellPadding="0" width="152" border="0">
													<TR>
														<TD><INPUT id="rdbSortAsc" tabIndex="13" type="radio" value="rdbSortAsc" name="Sort" runat="server">Amount 
															in Ascending</TD>
													</TR>
													<TR>
														<TD><INPUT id="rdbSortDes" tabIndex="14" type="radio" value="rdbSortDes" name="Sort" runat="server">Amount 
															in Descending</TD>
													</TR>
													<TR>
														<TD><INPUT id="rdbDaysAscending" tabIndex="15" type="radio" value="rdbDaysAscending" name="Sort"
																runat="server">Days in Ascending</TD>
													</TR>
													<TR>
														<TD><INPUT id="rdbDaysDescending" tabIndex="16" type="radio" value="rdbDaysDescending" name="Sort"
																runat="server">Days in Descending</TD>
													</TR>
													<TR>
														<TD><INPUT id="rdbSortClientwise" tabIndex="17" type="radio" CHECKED value="rdbSortClientwise"
																name="Sort" runat="server">Client Wise</TD>
													</TR>
												</TABLE>
											</FIELDSET>
											<FIELDSET style="WIDTH: 32%; HEIGHT: 185px"><LEGEND>Amount</LEGEND>
												<TABLE id="Table6" cellSpacing="0" cellPadding="0" width="100%" border="0">
													<TR>
														<TD><INPUT id="rdbAllAmount" onclick="rdbAllAmount_OnClick();" tabIndex="18" type="radio" CHECKED name="Amount" runat="server">All</TD>
													</TR>
													<TR>
														<TD><INPUT id="rdbAmountGreater" onclick="rdbAmountGreater_OnClick();" tabIndex="19" type="radio"
																name="Amount" runat="server">Greater than and equal to
														</TD>
													</TR>
													<TR>
														<TD><INPUT id="rdbAmountLess" onclick="rdbAmountLess_OnClick();" tabIndex="20" type="radio"
																name="Amount" runat="server">Less than and equal to</TD>
													</TR>
													<TR>
														<TD align="right"><INPUT class="InputText" id="txtAmountLessGreater" style="WIDTH: 112px; HEIGHT: 20px" tabIndex="21"
																type="text" maxLength="9" size="13" name="txtAmountLessGreater" runat="server"></TD>
													</TR>
													<TR>
														<TD><INPUT id="rdbAmountRange" onclick="rdbAmountRange_OnClick();" tabIndex="22" type="radio"
																name="Amount" runat="server">Within Range</TD>
													</TR>
													<TR>
														<TD align="right">From <INPUT class="InputText" id="txtAmountRangeFrom" style="WIDTH: 112px; HEIGHT: 20px" tabIndex="23"
																type="text" maxLength="9" size="13" name="txtAmountRangeFrom" runat="server"></TD>
													</TR>
													<TR>
														<TD align="right">To&nbsp;&nbsp;&nbsp;&nbsp; <INPUT class="InputText" id="txtAmountRangeTO" style="WIDTH: 112px; HEIGHT: 20px" tabIndex="24"
																type="text" maxLength="9" size="13" name="txtAmountRangeTO" runat="server"></TD>
													</TR>
												</TABLE>
											</FIELDSET>
											<FIELDSET style="WIDTH: 32.5%; HEIGHT: 185px"><LEGEND>Days</LEGEND>
												<TABLE id="Table7" cellSpacing="0" cellPadding="0" width="100%" border="0">
													<tr>
													<td>
													<asp:CheckBox  ID ="chkIncludeDormantBillAmt" Runat="server" Checked="True" Text="Including Dormant Bill Amount"></asp:CheckBox>
													
													</td>
													</tr>
													<TR>
														<TD><INPUT id="rdbDaysAll" onclick="rdbDaysAll_OnClick();" tabIndex="25" type="radio" CHECKED name="Days" runat="server">All</TD>
													</TR>
													<TR>
														<TD><INPUT id="rdbDaysGreater" onclick="rdbDaysGreater_OnClick();" tabIndex="26" type="radio"
																name="Days" runat="server">Greater than and equal to&nbsp;</TD>
													</TR>
													<TR>
														<TD><INPUT id="rdbDaysLess" onclick="rdbDaysLess_OnClick();" tabIndex="27" type="radio" name="Days"
																runat="server">Less than and equal to</TD>
													</TR>
													<TR>
														<TD align="right"><INPUT class="InputText" id="txtDaysLessGreater" style="WIDTH: 112px; HEIGHT: 20px" tabIndex="28"
																type="text" maxLength="4" size="13" name="txtDaysLessGreater" runat="server"></TD>
													</TR>
													<TR>
														<TD><INPUT id="rdbDaysRange" onclick="rdbDaysRange_OnClick();" tabIndex="29" type="radio" name="Days"
																runat="server">Within Range</TD>
													</TR>
													<TR>
														<TD align="right">From&nbsp; <INPUT class="InputText" id="txtDaysFrom" style="WIDTH: 112px; HEIGHT: 20px" tabIndex="30"
																type="text" maxLength="4" size="13" name="txtDaysFrom" runat="server"></TD>
													</TR>
													<TR>
														<TD align="right">To&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; <INPUT class="InputText" id="txtDaysTo" style="WIDTH: 112px; HEIGHT: 20px" tabIndex="31"
																type="text" maxLength="4" size="13" name="txtDaysTo" runat="server"></TD>
													</TR>
												</TABLE>
											</FIELDSET>
										</TD>
									</TR>
								</TABLE>
							</P>
						</TD>
						<TD vAlign="top"></TD>
					</TR>
					<TR>
						<TD vAlign="top" colSpan="2">
							<TABLE id="tblSearch" cellSpacing="0" cellPadding="0" width="100%" border="1" runat="server">
								<TR>
									<TD><asp:button id="cmdFirst" tabIndex="38" runat="server" Width="20px" Text="<<" CssClass="InputButton"></asp:button><asp:button id="CmdPrev" accessKey="," tabIndex="39" runat="server" Width="20px" Text="<" CssClass="Inputbutton"
											CausesValidation="False"></asp:button>&nbsp;Page
										<asp:label id="currentpg" runat="server" Width="21px">1</asp:label>of
										<asp:label id="TotalPg" runat="server" Width="23px">1</asp:label><asp:button id="cmdNext" accessKey="." tabIndex="40" runat="server" Width="20px" Text=">" CssClass="Inputbutton"
											CausesValidation="False"></asp:button><asp:button id="cmdLast" accessKey="]" tabIndex="41" runat="server" Width="20px" Text=">>" CssClass="InputButton"></asp:button><asp:label id="lblInstructionDetails" runat="server" Width="265px"></asp:label></TD>
								</TR>
								<TR>
									<TD><asp:xml id="XmlViewOutstandings" runat="server" TransformSource="css/ViewOutstanding.xslt"></asp:xml></TD>
								</TR>
							</TABLE>
						</TD>
					</TR>
				</TABLE></TABLE></form>
		</DIV>
	</body>
</HTML>
