<%@ Page language="c#" Codebehind="frmInterestCalculationConfig.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.frmInterestCalculationConfig"  %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>frmInterestCalculationConfig</title>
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
	function body_onload()
	{	
		addhandlers(document.all);
		InitializeMenuArea();					
		document.all("tblViewDtls").style.display = "none";
		document.all("lblHeading").innerText = "Show History Details";
	}	
	function addhandlers(f)
	{
		for(var i = 0; i < f.length; i++)
		{
			var e = f[i]; 			 
			if (e.name == "txtAmount" || e.name == "txtRateOfInterest" ) 
			{				
				e.onkeypress = new Function ("eventHandler('QUANTITY')") ;
			}  
			else if(e.name == "txtNoOfDays")
			{
				e.onkeypress = new Function ("eventHandler('NUMBER')");	
			}
		}
	 	return true ;
	}	
	function cmdShowHistory_OnClick()
	{
		if(document.all("cmdShowHistory").value == "+")
		{
			document.all("cmdShowHistory").value = "-";
			document.all("tblViewDtls").style.display = "inline";
			document.all("lblHeading").innerText = "Hide History Details";			
		}
		else if(document.all("cmdShowHistory").value == "-")
		{
			document.all("cmdShowHistory").value = "+";
			document.all("tblViewDtls").style.display = "none";
			document.all("lblHeading").innerText = "Show History Details";			
		}
	}
	
	function cmdConfigure_OnClick()
	{
		var sError="" ;	
		var iRateOfInt = document.all("txtRateOfInterest").value.trim();
		var iNoOfDays  = document.all("txtNoOfDays").value.trim();	
		var iAmount    = document.all("txtAmount").value.trim();	
		
		if( iRateOfInt == "" || iRateOfInt == "0")
		{
			sError = sError + "Enter valid rate of interest, it should be greater than zero\n";
		}
		else if(iRateOfInt > 100)
		{
			sError = sError + "Enter valid rate of interest, it should not be greater than 100%\n";
		}
		if(iNoOfDays == "" || iNoOfDays == "0")
		{
			sError = sError + "Grace period should be greater than zero\n";
		}
		if( iAmount == "" || iAmount == "0")
		{
			sError = sError + "Interest Amount should be greater than zero\n";
		}
		
		if(sError.length!=0)
		{
			alert(sError);
			return false;
		}
		else
		{
			return true;
		}	
	}	
		
		</script>
		<!-- MS_POSITIONING="GridLayout"-->
	</HEAD>
	<body onload="body_onload();">
		<form id="frmInterestCalculationConfig" method="post" runat="server">
			<TABLE id="pnlMain" style="Z-INDEX: 101; LEFT: 40px; POSITION: absolute; TOP: 8px; HEIGHT: 160px"
				cellSpacing="0" cellPadding="0" width="95%" border="0">
				<tr>
					<td colSpan="2"><asp:label id="lblTitle" runat="server" Font-Bold="True" Font-Size="X-Small" CssClass="pagetitle"
							Height="20px" Width="328px">Interest Calculation Config</asp:label></td>
				</tr>
				<TR>
					<TD style="HEIGHT: 140px" vAlign="top" align="left" width="55%">
						<TABLE id="pnlAddnew" cellSpacing="0" cellPadding="0" width="100%" border="1" runat="server">
							<TR>
								<TD width="60%">Allow Interest Charging</TD>
								<TD><INPUT id="chkAllowIntCharging" type="checkbox" CHECKED name="chkAllowIntCharging" runat="server"></TD>
							</TR>
							<TR>
								<TD style="HEIGHT: 20px">Rate Of Interest</TD>
								<TD style="HEIGHT: 20px"><INPUT class="InputText" id="txtRateOfInterest" style="WIDTH: 48px; HEIGHT: 20px" tabIndex="1"
										type="text" maxLength="6" size="2" name="txtRateOfInterest" runat="server" Height="20px" WIDTH="137">&nbsp;(In 
									%)&nbsp;<SELECT id="cmbFrequency" style="WIDTH: 88px" tabIndex="9" name="cmbFrequency" runat="server">
										<OPTION value="Daily" selected>Daily</OPTION>
										<OPTION value="Mothly">Mothly</OPTION>
										<OPTION value="Yearly">Yearly</OPTION>
									</SELECT>
								</TD>
							</TR>
							<TR>
								<TD>Grace Period after Due Date</TD>
								<TD><INPUT class="InputText" id="txtNoOfDays" style="WIDTH: 48px; HEIGHT: 20px" tabIndex="1"
										type="text" maxLength="6" size="2" name="txtNoOfDays" runat="server" Height="20px"
										WIDTH="137">&nbsp;(In Days)</TD>
							</TR>
							<TR>
								<TD>Do not Charge If Interest&nbsp;&nbsp;Amount&nbsp;below&nbsp;</TD>
								<TD><INPUT class="InputText" id="txtAmount" style="WIDTH: 96px; HEIGHT: 20px" tabIndex="1"
										type="text" maxLength="15" size="10" name="txtAmount" runat="server" Height="20px"
										WIDTH="137"></TD>
							</TR>
							<TR>
								<TD>Exclude Interest Charging on Accumulated Interest&nbsp;</TD>
								<TD><INPUT id="chkExcludeIntCharging" type="checkbox" name="chkExcludeIntCharging" runat="server"></TD>
							</TR>
							<TR>
								<TD style="HEIGHT: 13px" vAlign="middle" align="right" colSpan="2"><INPUT class="inputbutton" id="cmdConfigure" style="WIDTH: 74px; HEIGHT: 20px" accessKey="S"
										onclick="return cmdConfigure_OnClick();" tabIndex="12" type="submit" value="Save" name="cmdConfigure" runat="server">&nbsp;
									<INPUT class="inputbutton" id="cmdUpdate" style="WIDTH: 74px; HEIGHT: 20px" accessKey="U"
										tabIndex="12" type="submit" onclick="return cmdConfigure_OnClick();" value="Update"
										name="cmdUpdate" runat="server">&nbsp;<INPUT class="inputbutton" id="cmdRelease" style="WIDTH: 74px; HEIGHT: 20px" accessKey="R"
										tabIndex="12" type="submit" value="Release" name="cmdRelease" runat="server"></TD>
							</TR>
						</TABLE>
					</TD>
					<TD style="HEIGHT: 140px" vAlign="top" align="left" width="60%"></TD>
				</TR>
				<TR>
					<TD colSpan="1"><b><INPUT class="inputbutton" id="cmdShowHistory" style="WIDTH: 24px; HEIGHT: 20px" accessKey="V"
								onclick="return cmdShowHistory_OnClick();" tabIndex="12" type="button" value="+" name="cmdShowHistory"
								runat="server"></b>
						<DIV id="lblHeading" title="Show History Details" style="DISPLAY: inline; WIDTH: 192px; HEIGHT: 15px"
							ms_positioning="FlowLayout">Show History Details</DIV>
					</TD>
				</TR>
				<TR>
					<TD style="HEIGHT: 191px" vAlign="top" align="left" width="42%" colSpan="2">
						<table id="tblViewDtls" width="100%">
							<TR>
								<TD style="HEIGHT: 45px" vAlign="top" width="100%" colSpan="2"><asp:xml id="XmlInterestCalConfig" runat="server" TransformSource="css/InterestCalcaulationConfig.xslt"></asp:xml></TD>
							</TR>
							<TR>
								<TD style="HEIGHT: 13px" vAlign="middle" align="right" colSpan="2">&nbsp;
								</TD>
							</TR>
						</table>
					</TD>
					<TD style="HEIGHT: 191px" vAlign="top" align="left" width="60%"></TD>
				</TR>
			</TABLE>
			&nbsp;
		</form>
	</body>
</HTML>
