<%@ Page language="c#" Codebehind="frmRegenerateNotice.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.frmRegenerateNotice" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>FrmReGenerateNotices</title>
		<meta content="Microsoft Visual Studio .NET 7.1" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/tabsheet.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/IndividualAccnt.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<script>
		
		function ClearFields()
		{
			document.all("txtBranchCode").value="";
			document.all("txtNoticeDateFrom").value="dd/mm/yyyy";
			document.all("txtNoticeDateTo").value="dd/mm/yyyy";
			document.all("txtNoticeNoFrom").value="";
			document.all("txtNoticeNoTo").value="";
			document.all("rdbChargeBranchwise").checked=true;
			document.getElementById("txtBranchCode").focus();
					
		}
		
		function cmdPreview_Onclick()
		{
			var sError = "";
			if(document.all("txtNoticeDateFrom").value.trim() == "dd/mm/yyyy" && document.all("txtNoticeNoFrom").value.trim() == "")
			{
				sError = sError + "Please enter either Notice number range or Notice Date range for report generation.\n";
			}
			
			
			if((document.all("txtNoticeNoFrom").value.trim() == "") && (document.all("txtNoticeNoTo").value.trim() != ""))
			{	
				sError = sError + "Invalid Notice Number criteria, Please enter From Notice number\n";
			}
			else if((document.all("txtNoticeNoFrom").value.trim() != "") && (document.all("txtNoticeNoTo").value.trim() == ""))
			{	
				sError = sError + "Invalid Notice Number criteria, Please enter To Notice number\n";
			}
			else if ((document.all("txtNoticeNoFrom").value.trim() != "") && (document.all("txtNoticeNoTo").value.trim() != ""))
			{
				if(document.all("txtNoticeNoFrom").value * 1 > document.all("txtNoticeNoTo").value * 1 )
				{
					sError = sError + "Invalid Notice Number criteria, To Notice Number must be greater than From Notice number\n";	
				}
				
				if((document.all("txtNoticeNoFrom").value * 1 <= 0) || (document.all("txtNoticeNoTo").value * 1 <= 0))
				{
					sError = sError + "Invalid Notice Number criteria, Notice Number must be greater than 0";						
				}
			}
			if((document.all("txtNoticeDateFrom").value.trim() == "dd/mm/yyyy") && (document.all("txtNoticeDateTo").value.trim() != "dd/mm/yyyy"))
			{
				sError = sError + "Invalid Notice Date criteria, Please enter valid From Date\n";
			}
			else if((document.all("txtNoticeDateFrom").value.trim() != "dd/mm/yyyy") && (document.all("txtNoticeDateTo").value.trim() == "dd/mm/yyyy"))
			{
				sError = sError + "Invalid Notice Date criteria, Please enter valid To Date\n";
			}
			else if((document.all("txtNoticeDateFrom").value.trim() != "dd/mm/yyyy") && (document.all("txtNoticeDateTo").value.trim() != "dd/mm/yyyy"))
			{
				var retValCompare = compareDates(document.all("txtNoticeDateFrom").value,document.all("txtNoticeDateTo").value);
				if(!retValCompare)
				{
					sError = sError + "Invalid Notice Date criteria, To Notice Date must be greater than From Notice Date\n";
				}		
			}
			
			if(sError != "")
			{
				alert(sError);
				return false;
			}
			else
			{
				return true;
			}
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
		function addhandlers(f)
		{
			for(var i = 0; i < f.length; i++)
			{
				var e = f[i];  
				if (e.name == "txtBranchCode" || e.name == "txtNoticeNoFrom" || e.name == "txtNoticeNoTo")
				{   
					e.onkeypress = new Function ("eventHandler('NUMBER')") ;	
				}
				else if (e.name == "txtNoticeDateFrom" ||	e.name == "txtNoticeDateTo")
				{        					e.onkeydown = new Function("date_onkeydown();");			
				}													
			}      
			return true ;
		}
		function Body_OnLoad()
		{
			document.all("txtNoticeDateFrom").value == "dd/mm/yyyy";
			document.all("txtNoticeDateTo").value == "dd/mm/yyyy";						
		}
		</script>
	</HEAD>
	<body style="LEFT: 10px" leftMargin="20" onload="InitializeMenuArea();addhandlers(document.all);Body_OnLoad();">
		<DIV style="Z-INDEX: 1; LEFT: 60px; VISIBILITY: visible; WIDTH: 80%; POSITION: absolute; TOP: 13px; HEIGHT: 791px">
			<form id="Form1" style="LEFT: 30px" method="post" runat="server">
				<TABLE id="tblHeading" cellSpacing="1" cellPadding="1" width="100%" border="0">
					<TR>
						<TD colSpan="2" style="HEIGHT: 28px">
							<FONT color="#0000ff" size="3">&nbsp; <FONT size="2"><span id="lblTitle">Regenerate Notice </span>
								</FONT></FONT><FONT color="#0000ff" size="3">
								<asp:label id="lblMessage" runat="server" ForeColor="Red" Width="560px" Font-Size="7pt"></asp:label>
							</FONT>
						</TD>
					</TR>
					<TR>
						<TD colSpan="2" align="left">
							<TABLE id="tblSelectionCriteria" cellSpacing="0" cellPadding="0" border="0" width="100%">
								<TR>
									<TD style="HEIGHT: 173px">
										<FIELDSET><LEGEND tabIndex="2">Selection Criteria</LEGEND>&nbsp;&nbsp;&nbsp;
											<TABLE id="tblFilters" cellSpacing="1" cellPadding="1" width="100%" border="0">
												<TR>
													<TD style="WIDTH: 116px">Type
													</TD>
													<TD>
														<asp:radiobutton id="rdbDPBranchwise" tabIndex="6" runat="server" Width="152px" GroupName="BranchType"
															Text="Financial Detail-wise" Font-Size="8pt"></asp:radiobutton>&nbsp;
														<asp:radiobutton id="rdbChargeBranchwise" tabIndex="7" runat="server" Font-Size="8pt" Text="Billing Detail-wise"
															GroupName="BranchType" Checked="True" Width="128px"></asp:radiobutton></TD>
												</TR>
												<TR>
													<TD style="WIDTH: 116px">Branch</TD>
													<TD><INPUT class="InputText" id="txtBranchCode" style="WIDTH: 112px; HEIGHT: 20px" tabIndex="8"
															type="text" maxLength="6" size="13" name="txtBranchCode" runat="server" Height="20px"
															WIDTH="137">&nbsp;<INPUT class="inputbutton" id="cmdSearchBranchCode" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchBranchCode_Onclick();"
															tabIndex="9" type="button" value="..." name="cmdSearchBranchCode" runat="server"></TD>
												</TR>
												<TR>
													<TD style="WIDTH: 116px">Notice No.&nbsp;From</TD>
													<TD><INPUT class="InputText" id="txtNoticeNoFrom" style="WIDTH: 111px; HEIGHT: 20px" tabIndex="10"
															type="text" maxLength="8" onchange="CopyTo(this.value,'txtNoticeNoTo');" size="13"
															name="txtFromClientId" runat="server" Height="20px" WIDTH="271px">&nbsp;To <INPUT class="InputText" id="txtNoticeNoTo" style="WIDTH: 96px; HEIGHT: 20px" tabIndex="12"
															type="text" maxLength="8" size="10" name="txtToClientId" runat="server" WIDTH="271px" Height="20px"></TD>
												</TR>
												<TR>
													<TD style="WIDTH: 116px">Notice Date From</TD>
													<TD><INPUT class="InputText" id="txtNoticeDateFrom" style="WIDTH: 112px; HEIGHT: 20px" tabIndex="13"
															type="text" maxLength="10" size="13" name="txtBankAcct" runat="server" Height="20px"
															WIDTH="271px">&nbsp;To <INPUT class="InputText" id="txtNoticeDateTo" style="WIDTH: 96px; HEIGHT: 20px" tabIndex="14"
															type="text" maxLength="10" size="10" name="txtToClientId" runat="server" WIDTH="271px" Height="20px"></TD>
												</TR>
											</TABLE>
										</FIELDSET>
									</TD>
								</TR>
								<TR>
									<TD align="right">
										<INPUT class="InputButton" id="cmdView" onclick="return cmdPreview_Onclick();" style="WIDTH: 72px; HEIGHT: 20px"
											type="submit" value="View" name="cmdView" runat="server" tabIndex="15">&nbsp;
										<INPUT class="InputButton" id="cmdClear" style="WIDTH: 72px; HEIGHT: 20px" type="button"
											value="Clear" name="cmdClear" onclick="ClearFields();" runat="server" tabIndex="16">
									</TD>
								</TR>
							</TABLE>
							<INPUT id="hdnTopMargin" style="WIDTH: 25px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="2" name="hdnTopMargin" runat="server"><INPUT id="hdnCharsPerRow" style="WIDTH: 27px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="80" name="hdnCharsPerRow" runat="server"><INPUT id="hdnPrintedStny" style="WIDTH: 24px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="N" name="hdnPrintedStny" runat="server"><INPUT id="hdnLinesPerPage" style="WIDTH: 29px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="70" name="hdnLinesPerPage" runat="server"><INPUT id="hdnLeftMargin" style="WIDTH: 21px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="2" name="hdnLeftMargin" runat="server"><INPUT id="hdnFormFeed" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="Y" name="hdnFormFeed" runat="server"><INPUT id="hdnRightMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="2" name="hdnRightMargin" runat="server"><INPUT id="hdnBottomMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="2" name="hdnBottomMargin" runat="server"><INPUT id="DisplayType" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="VIEW" name="DisplayType" runat="server">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
							<INPUT id="hdnSessionUserId" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="hdnSessionUserId"
								runat="server">
						</TD>
					</TR>
				</TABLE>
			</form>
		</DIV>
	</body>
</HTML>
