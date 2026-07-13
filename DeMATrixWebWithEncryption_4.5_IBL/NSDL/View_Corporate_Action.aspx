<%@ Page language="c#" Codebehind="View_Corporate_Action.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.Scripts.View_Corporate_Action" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>View_Receipt_In</title>
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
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
		function cmdClear_onclick()
		{		
			document.all("txtSearchDebitISINNo").value = "";
			document.all("txtISINShortName").value = "";
			document.all("txtSearchCreditISINNo").value = "";
			document.all("txtSearchCreditISINShortName").value = "";
			document.all("lstACAStatus").selectedIndex  =  0 ;
			document.all("txtSearchExecutionDate").value = "dd/mm/yyyy";
		}
		

		
		function ValidateFilterInputs()
		{
			/*if(document.all("txtCMId").value.length == 0)
			{
			alert("Please Enter CM Id ");
			return false;
			}
			*/
		}

	function addhandlers(f)
	{
      for(var i = 0; i < f.length; i++)
      {
         var e = f[i];      
           
         if (e.name == "txtCMId" ||
				 e.name == "txtSettlementNo"
				 )
			{        
				e.onkeypress = new Function ("eventHandler('STRING1')") ;	
			}    
			else if (
						e.name == "txtSearchDebitISINNo" ||
						e.name == "txtSearchCreditISINNo" 
					)
			{        
				e.onkeypress = new Function ("eventHandler('ISIN')") ;	
			}        
			 
			else if (e.name == "txtSearchExecutionDate")
			{        
				e.onkeydown = new Function("date_onkeydown();");
			}        
	   }  
		 return true ;
	}
	function ccmdSearchCrdISIN_Onclick()
	{
		var retVal; 
		retVal = window.showModalDialog("FrameISINHelpList.htm"); 
		if(retVal != null)
		{
		document.all("txtSearchCreditISINNo").value=retVal.Isin;
		document.all("txtSearchCreditISINShortName").value = retVal.CompanyName +"[" + retVal.IsinShortName +"]";
		}
		return;
	
	}
	function cmdSearchISIN_Onclick()
	{
		var retVal; 
		retVal = window.showModalDialog("FrameISINHelpList.htm"); 
		if(retVal != null)
		{
		document.all("txtSearchDebitISINNo").value=retVal.Isin;
		document.all("txtISINShortName").value = retVal.CompanyName +"[" + retVal.IsinShortName +"]";
		}
		return;
	}

		</script>
	</HEAD>
	<body onload="InitializeMenuArea();addhandlers(document.all);">
		<DIV style="Z-INDEX: 1; LEFT: 50px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 3px">
			<form id="View_Corporate_Action" method="post" runat="server">
				<TABLE id="Table3" cellSpacing="0" cellPadding="1" width="100%" border="0">
					<TR>
						<TD colSpan="2"><asp:label id="lblTitle" runat="server" CssClass="pageTitle" Font-Size="X-Small" Font-Bold="True"
								Width="328px" Height="20px">Corporate Action</asp:label></TD>
					</TR>
					<TR>
						<TD colSpan="2"><asp:label id="lblMessage" runat="server" CssClass="clsMsg" WIDTH="526px" ForeColor="Red"></asp:label></TD>
					</TR>
					<TR>
						<TD vAlign="top" width="70%">
							<TABLE id="Table4" style="BORDER-RIGHT: lightsteelblue 1px solid; BORDER-TOP: lightsteelblue 1px solid; BORDER-LEFT: lightsteelblue 1px solid; BORDER-BOTTOM: lightsteelblue 1px solid"
								cellSpacing="0" cellPadding="0" width="100%" border="0">
								<TR>
									<TD>Debit ISIN</TD>
									<TD><INPUT class="InputText" id="txtSearchDebitISINNo" style="WIDTH: 94px; HEIGHT: 20px" type="text"
											maxLength="12" onchange="ClearDescription('txtISINShortName');GET_DECRIPTION_FOR_CODE('','ISIN',this.value,'txtISINShortName,');" 
											size="10" name="txtSearchDebitISINNo" runat="server" Height="20px" WIDTH="134px"
											tabIndex="1">&nbsp; <INPUT class="InputText" id="txtISINShortName" style="WIDTH: 240px; HEIGHT: 20px" tabIndex="-1"
											readOnly type="text" size="40" name="txtISINShortName" runat="server" Height="20px" WIDTH="273px">&nbsp;<BUTTON class="InputButton" id="cmdSearchISIN" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchISIN_Onclick();"
											name="cmd" type="button" runat="server" value="..." tabIndex="2">...</BUTTON></TD>
								</TR>
								<TR>
									<TD>Credit ISIN</TD>
									<TD><INPUT class="InputText" id="txtSearchCreditISINNo" style="WIDTH: 94px; HEIGHT: 20px" type="text"
											maxLength="12" onchange="ClearDescription('txtSearchCreditISINShortName');GET_DECRIPTION_FOR_CODE('','ISIN',this.value,'txtSearchCreditISINShortName,');" 
											size="10" name="txtSearchCreditISINNo" runat="server" Height="20px"
											WIDTH="134px" tabIndex="3">&nbsp; <INPUT class="InputText" id="txtSearchCreditISINShortName" style="WIDTH: 240px; HEIGHT: 20px"
											tabIndex="-1" readOnly type="text" size="40" name="txtSearchCreditISINShortName" runat="server" Height="20px" WIDTH="273px">&nbsp;<BUTTON class="InputButton" id="cmdSearchCrdISIN" style="WIDTH: 20px; HEIGHT: 20px" onclick="ccmdSearchCrdISIN_Onclick();"
											name="cmd" type="button" runat="server" value="..." tabIndex="4">...</BUTTON>
									</TD>
								</TR>
								<TR>
									<TD>ACA Status</TD>
									<TD align="left"><SELECT id="lstACAStatus" style="WIDTH: 150px" tabIndex="5" name="lstACAStatus" runat="server">
											<OPTION value="" selected></OPTION>
										</SELECT>
										&nbsp;Execution Date <INPUT class="InputText" id="txtSearchExecutionDate" style="WIDTH: 80px; HEIGHT: 20px"
											type="text" maxLength="10" size="8" value="dd/mm/yyyy" name="txtSearchExecutionDate" runat="server" Height="20px"
											WIDTH="133px" tabIndex="6">
									</TD>
								</TR>
								<TR>
									<TD>&nbsp;</TD>
									<TD align="right"><INPUT class="inputbutton" id="cmdView" style="WIDTH: 90px; HEIGHT: 20px" accessKey="e"
											type="submit" value="Search" name="cmdView" runat="server" tabIndex="7"> <INPUT class="inputButton" id="cmdClear" style="WIDTH: 85px; HEIGHT: 20px" accessKey="c"
											onclick="cmdClear_onclick()" type="button" value="Clear" name="cmdClear" CssClass="inputButton" Width="90px" Height="20px" Text="Clear" tabIndex="8">&nbsp;&nbsp;</TD>
								</TR>
							</TABLE>
						</TD>
						<TD vAlign="top" width="30%" rowSpan="2">
							<TABLE id="Table2" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; WIDTH: 100%; BORDER-BOTTOM: 1px solid"
								cellSpacing="0" cellPadding="0" border="0">
								<TR>
									<TD><asp:button id="cmdFirst" accessKey="[" runat="server" CssClass="InputButton" Width="20px" Height="20px"
											Text="<<"></asp:button>&nbsp;<asp:button id="cmdPrev" accessKey="," runat="server" CssClass="InputButton" Width="20px" Height="20px"
											Text="<"></asp:button>Page
										<asp:label id="currentpg" runat="server" Width="16px">1</asp:label>&nbsp;of&nbsp;&nbsp;
										<asp:label id="TotalPg" runat="server" Width="19px">1</asp:label>&nbsp;&nbsp;
										<asp:button id="cmdNext" accessKey="." runat="server" CssClass="InputButton" Width="20px" Height="20px"
											Text=">"></asp:button>&nbsp;<asp:button id="cmdLast" accessKey="]" runat="server" CssClass="InputButton" Width="20px" Height="20px"
											Text=">>"></asp:button></TD>
								</TR>
								<TR>
									<TD><asp:xml id="xmlCorpAction" runat="server" TransformSource="css/View_Corporate_action.xslt"></asp:xml></TD>
								</TR>
							</TABLE>
						</TD>
					</TR>
					<tr>
						<TD vAlign="top">
							<TABLE id="Table1" style="BORDER-RIGHT: lightsteelblue 1px solid; BORDER-TOP: lightsteelblue 1px solid; BORDER-LEFT: lightsteelblue 1px solid; BORDER-BOTTOM: lightsteelblue 1px solid"
								cellSpacing="0" cellPadding="0" width="100%" border="0">
								<TR>
									<TD>Debit ISIN</TD>
									<TD><INPUT class="InputText" id="txtDebitISIN" style="WIDTH: 110px; HEIGHT: 20px" readOnly
											type="text" maxLength="12" size="13" name="txtISINNo" runat="server" Height="20px"
											WIDTH="134px">&nbsp; <INPUT class="InputText" id="txtDebitCompanyName" style="WIDTH: 238px; HEIGHT: 20px" tabIndex="-1"
											readOnly type="text" size="34" name="txtDebitCompanyName" runat="server" Height="20px" WIDTH="273px"></TD>
									<TD></TD>
								</TR>
								<TR>
									<TD>Credit ISIN</TD>
									<TD><INPUT class="InputText" id="txtCreditISIN" style="WIDTH: 110px; HEIGHT: 20px" readOnly
											type="text" maxLength="12" size="13" name="txtISINNo" runat="server" Height="20px"
											WIDTH="134px">&nbsp; <INPUT class="InputText" id="txtCreditCompanyName" style="WIDTH: 238px; HEIGHT: 20px" tabIndex="-1"
											readOnly type="text" size="34" name="txtCreditCompanyName" runat="server" Height="20px" WIDTH="273px"></TD>
									<TD></TD>
								</TR>
								<TR>
									<TD style="HEIGHT: 11px">SHR Order No</TD>
									<TD style="HEIGHT: 11px"><INPUT class="InputText" id="txtShrNo" style="WIDTH: 238px; HEIGHT: 20px" tabIndex="-1"
											readOnly type="text" size="34" name="txtISINShortName" runat="server" Height="20px" WIDTH="273px"></TD>
									<TD style="HEIGHT: 11px"></TD>
								</TR>
								<TR>
									<TD style="HEIGHT: 11px">DM Order NO
									</TD>
									<TD style="HEIGHT: 11px"><INPUT class="InputText" id="txtDMOrderNo" style="WIDTH: 110px; HEIGHT: 20px" readOnly
											type="text" maxLength="12" size="13" name="txtISINNo" runat="server" Height="20px" WIDTH="134px">&nbsp;</TD>
									<TD style="HEIGHT: 11px"></TD>
								</TR>
								<TR>
									<TD>Market Type</TD>
									<TD><INPUT class="InputText" id="txtMarketType" style="WIDTH: 110px; HEIGHT: 20px" readOnly
											type="text" maxLength="12" size="13" name="txtISINNo" runat="server" Height="20px"
											WIDTH="134px">&nbsp;Credit&nbsp;Multi. Factor <INPUT class="InputText" id="txtCreditFactor" style="WIDTH: 100px; HEIGHT: 20px" readOnly
											type="text" maxLength="12" size="11" name="txtISINNo" runat="server" Height="20px" WIDTH="134px"></TD>
									<TD></TD>
								</TR>
								<TR>
									<TD>Settlement No</TD>
									<TD><INPUT class="InputText" id="txtSettlementNo" style="WIDTH: 110px; HEIGHT: 20px" readOnly
											type="text" maxLength="7" size="13" name="txtSettlementNo" runat="server" Height="20px"
											WIDTH="133px"></TD>
									<TD></TD>
								</TR>
								<TR>
									<TD>ACA Type Code</TD>
									<TD><INPUT class="InputText" id="txtAcaType" style="WIDTH: 110px; HEIGHT: 20px" readOnly type="text"
											maxLength="12" size="13" name="txtISINNo" runat="server" Height="20px" WIDTH="134px">&nbsp;Debit&nbsp;Multi. 
										Factor &nbsp;<INPUT class="InputText" id="txtDebitFactor" style="WIDTH: 101px; HEIGHT: 20px" readOnly
											type="text" maxLength="12" size="11" name="txtISINNo" runat="server" Height="20px" WIDTH="134px"></TD>
									<TD></TD>
								</TR>
								<TR>
									<TD>ACA Type Desc</TD>
									<TD><INPUT class="InputText" id="txtAcaDesc" style="WIDTH: 238px; HEIGHT: 20px" tabIndex="-1"
											readOnly type="text" size="34" name="txtISINShortName" runat="server" Height="20px"
											WIDTH="273px"></TD>
									<TD></TD>
								</TR>
								<TR>
									<TD>ACA Status</TD>
									<TD><INPUT class="InputText" id="txtAcaStatus" style="WIDTH: 238px; HEIGHT: 20px" tabIndex="-1"
											readOnly type="text" size="34" name="txtAcaStatus" runat="server" Height="20px" WIDTH="273px"></TD>
									<TD></TD>
								</TR>
							</TABLE>
						</TD>
					</tr>
				</TABLE>
			</form>
		</DIV>
	</body>
</HTML>
