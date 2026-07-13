<%@ Page language="c#" Codebehind="frmKYCClientMapping.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.frmKYCClientMapping" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>frmKYCClientMapping</title>
		<meta name="vs_snapToGrid" content="False">
		<meta name="vs_showGrid" content="True">
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/tabsheet.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/IndividualAccnt.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<script> 
		
	
	function body_onload()
	{
		//EnableDisable();
		if(document.all("optAvailable").checked == true )
		{
			document.all("trAcctID").style.display="inline";
			document.all("trPAN").style.display="inline";
			//document.all("cmdMap").style.display="inline";
			//document.all("trPaging").style.display="none";
			//document.all("Table4").style.display="none";
			document.all("cmdClear").disabled=false;
			
		}
		else
		{
			document.all("trAcctID").style.display="none";
			document.all("trPAN").style.display="none";
			//document.all("trSearch").style.display="none";
			document.all("cmdMap").style.display="none";
			document.all("cmdClear").disabled=true;
		}
		
		if(document.all("hdnKRAType").value == "NDML")
		{
			loadjscssfile("../NSDL/css/eDPBOSS.css", "css") ;
			loadjscssfile("../NSDL/css/tabsheet.css", "css") ;
			loadjscssfile("../NSDL/css/menu.css", "css") ;
		}
		else
		{
			loadjscssfile("../CDSL/css/eDPBOSS.css", "css");
			loadjscssfile("../CDSL/css/tabsheet.css", "css") ;
			loadjscssfile("../CDSL/css/menu.css", "css") ;
		}
	}
	
	function loadjscssfile(filename, filetype)
	{
	if (filetype=="js")
	{ //if filename is a external JavaScript file
		var fileref=document.createElement('script');
		fileref.setAttribute("type","text/javascript");
		fileref.setAttribute("src", filename);
	}
	else if (filetype=="css")
	{ //if filename is an external CSS file
		var fileref=document.createElement("link");
		fileref.setAttribute("rel", "stylesheet");
		fileref.setAttribute("type", "text/css");
		fileref.setAttribute("href", filename);
	}
	if (typeof fileref!="undefined")
		document.getElementsByTagName("head")[0].appendChild(fileref);
	}
		
	
	function cmdClear_onClick()
	{	
	document.all("txtClientId").value = "" ;
	document.all("txtPAN").value = "" ;
	document.all("txtAcctId").value = "" ;
	document.all("txtKRAHolder").value = "" ;
	}
	
	function MapOnClick()
	{
		var chkFlag = 0;
		for(var i = 0; i < document.getElementsByName("chkMap").length; i++)
		{
			if(document.getElementsByName("chkMap").item(i).checked)
			{
				chkFlag = 1;
				break;
			}
		}		
		if(chkFlag == 0)
		{
			alert("Select record(s) to Map.");
			return false;	
		}
		else
		{				
			return true; 
		}
	}
		
	

	function addhandlers(f)
	{
		for(var i = 0; i < f.length; i++){
			var e = f[i];      
	         
			// Dates        
			if (e.name == "txtFromEntryDate" || e.name == "txtToEntryDate")
				{        
					//old event e.onkeypress = new Function ("eventHandler('DATE')") ;		
					e.onkeydown = new Function("date_onkeydown();");						
				}
			else if (e.name == "txtClientId")
					{   
						e.onkeypress = new Function ("eventHandler('NUMBER')");		
					}  
			else if (e.name == "txtPAN")
					{   
						e.onkeypress = new Function ("eventHandler('PAN')");		
					}  
			else
			{
			e.onkeypress = new Function ("eventHandler('STRING')") ;
			}
		

		}
	InitializeMenuArea();    
	return true ;					
}

function EnableDisable()
	{
		if(document.all("optAvailable").checked == true )
		{
			document.all("trAcctID").style.display="inline";
			document.all("trPAN").style.display="inline";
			//document.all("trSearch").style.display="inline";
			//document.all("cmdMap").style.display="inline";
			document.all("trPaging").style.display="none";
			document.all("Table4").style.display="none";
			document.all("cmdClear").disabled=false;
			
			
		}
		else
		{
			document.all("trAcctID").style.display="none";
			document.all("trPAN").style.display="none";
			//document.all("trSearch").style.display="none";
			document.all("cmdMap").style.display="none";
			document.all("trPaging").style.display="none";
			document.all("Table4").style.display="none";
			document.all("cmdClear").disabled=true;
			
		}
		
	}

		</script>
	</HEAD>
	<body onload="addhandlers(document.all);body_onload();">
		<DIV style="Z-INDEX: 1; LEFT: 50px; VISIBILITY: visible; WIDTH: 50.29%; POSITION: absolute; TOP: 10px; HEIGHT: 258px">
			<FORM id="frmKYCClientMapping" method="post" runat="server">
				<TABLE id="pnlClientAcounts" cellSpacing="0" cellPadding="0" width="904" align="left" border="0">
					<TR>
						<TD vAlign="top" align="left">&nbsp;
							<asp:label id="lblTitle" runat="server" CssClass="PageTitle" Width="193px" Font-Size="X-Small"
								Font-Bold="True">KYC Client Mapping</asp:label>&nbsp;&nbsp;&nbsp;&nbsp;<INPUT id="hdnHelpFileName" style="WIDTH: 105px; HEIGHT: 19px" type="hidden" size="12"
								value="../NSDL/Help/1033/help_AccountSearch.htm" name="hdnHelpFileName"></TD>
					</TR>
					<TR>
						<TD style="HEIGHT: 11px" vAlign="top" align="left"></TD>
					</TR>
					<TR>
						<TD vAlign="top">
							<TABLE cellSpacing="1" cellPadding="1" width="880" border="0">
								<TBODY>
									<TR>
										<TD vAlign="top">
											<TABLE id="TABLE_1" style="BORDER-RIGHT: lightsteelblue 1px solid; BORDER-TOP: lightsteelblue 1px solid; BORDER-LEFT: lightsteelblue 1px solid; WIDTH: 668px; BORDER-BOTTOM: lightsteelblue 1px solid;"
												cellSpacing="0" cellPadding="0" border="1">
												<TR>
													<TD>
														<TABLE id="pnlClientAccountSearch" cellSpacing="0" cellPadding="0" border="0" runat="server"
															DESIGNTIMEDRAGDROP="270" style="WIDTH: 874px; HEIGHT: 86px">
															<TBODY>
																<TR vAlign="top">
																	<TD>&nbsp;Search Type</TD>
																	<TD colSpan="3"><INPUT id="optAvailable" onclick="EnableDisable();" type="radio" CHECKED value="optAvailable"
																			name="SearchType" runat="server">&nbsp;Records Available for 
																		Mapping&nbsp;&nbsp;&nbsp; <INPUT id="optMapped" onclick="EnableDisable();" type="radio" value="optMapped" name="SearchType"
																			runat="server">Already Mapped records&nbsp;
																	</TD>
																</TR>
																<TR id="trPAN">
																	<TD>&nbsp;PAN</TD>
																	<TD width="33%"><INPUT class="inputtext" id="txtPAN" style="WIDTH: 88px; HEIGHT: 20px" tabIndex="0" type="text"
																			maxLength="10" size="9" name="txtPAN" runat="server">
																	</TD>
																	<TD width="20%">&nbsp;KYC Holder&nbsp;Name</TD>
																	<TD><INPUT class="inputtext" id="txtKRAHolder" style="WIDTH: 232px; HEIGHT: 20px" tabIndex="0"
																			type="text" maxLength="105" size="33" name="txtKRAHolder" runat="server">
																	</TD>
																</TR>
																<TR id="trAcctID">
																	<TD style="HEIGHT: 23px">&nbsp;Acct Id</TD>
																	<TD style="HEIGHT: 23px"><INPUT class="inputtext" id="txtAcctId" style="WIDTH: 88px; HEIGHT: 20px" tabIndex="0"
																			type="text" maxLength="14" size="9" name="txtAcctId" runat="server"></TD>
																	<TD style="HEIGHT: 23px">&nbsp;Client Id</TD>
																	<TD style="HEIGHT: 23px"><INPUT class="inputtext" id="txtClientId" style="WIDTH: 152px; HEIGHT: 20px" tabIndex="0"
																			type="text" maxLength="16" size="20" name="txtClientId" runat="server">
																	</TD>
																</TR>
																<TR id="trSearch">
																	<TD colSpan="2">
																		<INPUT id="hdnNumberOfRecords" style="WIDTH: 10px; HEIGHT: 19px" type="hidden" size="1"
																			name="hdnNumberOfRecords" runat="server"> <INPUT id="hdnCurrentPage" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="hdnCurrentPage"
																			runat="server"> <INPUT id="hdnBDOPId" style="WIDTH: 6px; HEIGHT: 19px" type="hidden" size="1" name="hdnBDOPId"
																			runat="server"> <INPUT id="hdnLastPage" style="WIDTH: 8px; HEIGHT: 16px" type="hidden" size="1" name="hdnLastPage"
																			runat="server"> <INPUT id="hdnCurrentUserId" style="WIDTH: 8px; HEIGHT: 16px" type="hidden" size="1" name="hdnCurrentUserId"
																			runat="server"> <INPUT id="hdnPanelDisplay" style="WIDTH: 8px; HEIGHT: 19px" type="hidden" size="1" name="Hidden1"
																			runat="server">
																	</TD>
																	<TD align="right" colSpan="3">
																		<INPUT id="HdnBoRefNo" style="WIDTH: 11px; HEIGHT: 19px" type="hidden" size="1" name="HdnBoRefNo"
																			runat="server"> <INPUT id="hdnKRAType" style="WIDTH: 11px; HEIGHT: 19px" type="hidden" size="1" name="hdnKRAType"
																			runat="server"> <INPUT id="htxtSelectedItem" style="WIDTH: 11px; HEIGHT: 19px" type="hidden" size="1" name="htxtSelectedItem"
																			runat="server"> <INPUT id="hdnSelectedClient" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1"
																			name="hdnSelectedClient" runat="server"> <INPUT class="inputButton" id="cmdSearch" style="WIDTH: 90px; HEIGHT: 20px" accessKey="e"
																			tabIndex="0" type="submit" value="Search" name="Submit1" runat="server"> <INPUT class="inputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="c"
																			onclick="return cmdClear_onClick()" tabIndex="0" type="button" value="Clear" name="cmdClear"></TD>
																</TR>
															</TBODY>
														</TABLE>
														<asp:label id="lblMsg" runat="server" CssClass="clsmsg" Width="688px" Height="8px" ForeColor="Red"></asp:label></TD>
												</TR>
											</TABLE>
											<TABLE id="Table4" cellSpacing="0" cellPadding="0" border="0">
												<TR id="trPaging" vAlign="top" runat="server">
													<TD><asp:button id="cmdFirst" accessKey="[" runat="server" CssClass="InputButton" Width="20px" Height="20px"
															Visible="False" Text="<<"></asp:button>&nbsp;<asp:button id="cmdPrev" accessKey="," runat="server" CssClass="inputButton" Width="20px" Height="20px"
															Visible="False" Text="<"></asp:button>&nbsp;
														<asp:label id="currentpg" runat="server" Width="16px" Visible="False">0</asp:label>&nbsp;<asp:label id="TotalPg" runat="server" Width="19px" Visible="False">0</asp:label>&nbsp;
														<asp:label id="lblPageDetails" runat="server" Width="144px"></asp:label><asp:button id="cmdNext" accessKey="." runat="server" CssClass="inputButton" Width="20px" Height="20px"
															Visible="False" Text=">"></asp:button>&nbsp;<asp:button id="cmdLast" accessKey="]" runat="server" CssClass="InputButton" Width="20px" Height="20px"
															Visible="False" Text=">>"></asp:button>&nbsp;
														<asp:label id="lblTotRecs" runat="server" Width="360px"></asp:label>
													</TD>
												</TR>
												<TR id="trXML" runat="server">
													<TD vAlign="top"><asp:xml id="XmlKYCMapping" runat="server" TransformSource="css/KYCMapping.xslt"></asp:xml>
													</TD>
												</TR>
												<TR>
													<TD vAlign="top" align="right"><INPUT class="inputButton" id="cmdMap" style="DISPLAY: none; WIDTH: 90px; HEIGHT: 20px"
															accessKey="m" onclick="return MapOnClick()" tabIndex="0" type="submit" value="Map" name="cmdMap" runat="server"></TD>
												</TR>
											</TABLE>
										</TD>
									</TR>
								</TBODY>
							</TABLE>
						</TD>
					</TR>
				</TABLE>
			</FORM>
		</DIV>
	</body>
</HTML>
