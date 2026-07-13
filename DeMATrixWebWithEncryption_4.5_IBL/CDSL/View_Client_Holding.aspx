<%@ Page language="c#" Codebehind="View_Client_Holding.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.View_Client_Holding" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
  <HEAD>
		<title>View_Client_Holding</title>
		<meta content="False" name="vs_showGrid">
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
	var bShowMenu = true;
	
	function cmdClear_onclick()
	{
		document.all("txtClientId").value = "" ;
		document.all("txtClientName").value = "" ;
		document.all("txtISINNo").value = "" ;
		document.all("txtISINShortName").value = "" ;		
		document.all("pnlDateRange").style.display="NONE";
		document.all("pnlClientIsinInfo").style.display="NONE";
	}
	function cmdClear_onclick2()
	{
	}
	
	function cmdStatmentTransaction_onclick()		
	{
	var FromDate = document.all("txtFromDate").value;
	var ToDate = document.all("txtToDate").value;
	var Errors ="";
	
	if((FromDate == 'dd/mm/yyyy') && (ToDate == 'dd/mm/yyyy'))
	Errors = Errors + "Missing From and To Date"+"\n";

	if((FromDate != 'dd/mm/yyyy') && (ToDate == 'dd/mm/yyyy'))
	Errors = Errors + "\n Missing To Date"+"\n";

	if((FromDate == 'dd/mm/yyyy') && (ToDate != 'dd/mm/yyyy'))
	Errors = Errors + "\n Missing From Date "+"\n";
	
	if(!ValidateDate(FromDate))
		Errors = Errors + "Invalid From Date"+"\n";
			
	if(!ValidateDate(ToDate))
		Errors = Errors + "Invalid To Date"+"\n";			
	
	if((isDate(FromDate,'dd/mm/yyyy')) && isDate(ToDate,'dd/mm/yyyy'))		
	{
		if(!compareDates(FromDate,ToDate))
		{
		Errors = Errors +"To Date Must be Greater than From Date";
		
		}
	}
		
	if(Errors != "")
	{
		alert(Errors);
		return false;
	}
	else
	{
	return true;
	}
	}
		
	function cmdSearchISIN_Onclick()
	{
	var retVal; 
	retVal = window.showModalDialog("FrameISINHelpList.htm"); 
	if(retVal != null)
	{
	document.all("txtISINNo").value=retVal.Isin;
	document.all("txtISINShortName").value =  retVal.IsinShortName;
	}
	return;
	}
	
	function cmdSearchISIN1_Onclick()
	{
	var retVal; 
	retVal = window.showModalDialog("FrameISINHelpList.htm"); 
	if(retVal != null)
	{
	document.all("txtISINNo1").value=retVal.Isin;
	document.all("txtISINShortName1").value = retVal.IsinShortName;
	}
	return;
	}
	
	
		function cmdSearchClient_Onclick()
		{
			var retVal; 
			var oArg = new Object();
			oArg.AcctType="All";
			retVal = window.showModalDialog("FrameBOClientHelpList.htm",oArg); 
			if(retVal == null)
			{
				return;
			}	
			document.all("txtClientId").value=retVal.ClientId.substring(8,16);;
			document.all("txtClientName").value=retVal.FirstHolderName;
		}
		function cmdHolding_click()
		{
		document.all("pnlHolding").style.display="block";
		document.all("cmdStatmentTransaction").style.display="inline"
		document.all("cmdHolding").style.display="none";
		document.all("cmdPledge").style.display="inline";
		document.all("pnlPledge").style.display="none";
		}
		function cmdPledge_onclick()
		{
		document.all("pnlPledge").style.display="inline";
		document.all("pnlClientPledge").style.display="none";
		document.all("pnlHolding").style.display="none";
		document.all("pnlDateRange").style.display="none";
		document.all("cmdStatmentTransaction").style.display="none"
		document.all("cmdHolding").style.display="inline";
		document.all("cmdPledge").style.display="none";
		}
		function ValidateClientId()
		{
			if(document.all("txtClientId").value.length!= 8)
			{
			alert("Please Enter client Id");
			return false;
			}
			else
			{
			return true;
			}
		}
		function cmdClientHolding_onclick()
		{
			if (document.all("txtHoldingDate").value == "dd/mm/yyyy" )
			{
				alert("Please enter Holding date");
				return false;
			}
			if(!ValidateClientId())
			{
			return false;
			}
			return true;
		}
		function body_Onload()
		{			
			var windowName = window.name;
				if(windowName != "HoldingWindow") 
				InitializeMenuArea();	
				addhandlers(document.all);	
				
				
		}
		
	function addhandlers(f)
	{
      for(var i = 0; i < f.length; i++){
         var e = f[i];      
         
       // numbers  
        if (e.name == "txtClientId" ||
			e.name == "txtClientId1" 
			)
        {        
			e.onkeypress = new Function ("eventHandler('NUMBER')") ;	
        }

        else if ( e.name == "txtClientName" ||
				 e.name == "txtISINNo" )
        {        
			e.onkeypress = new Function ("eventHandler('SLIP')") ;	
        }
        else if (e.name == "txtHoldingDate" ||	
				 e.name == "txtFromDate" ||
				 e.name == "txtToDate")
		{        
			e.onkeydown = new Function("date_onkeydown();");			
		}         
			
		}      
		 return true ;
	}

	function FillName(NameFor)
	{
		
		if(NameFor == "HOLDER")
			GET_DECRIPTION_FOR_CODE('DEMAT','HOLDER',document.all("txtClientId").value,'txtClientName,null,null');
		else
			GET_DECRIPTION_FOR_CODE('DEMAT','ISIN',document.all("txtISINNo").value,'txtISINShortName');
			
		
		
	}
		
		</script>
</HEAD>
	<body onload="body_Onload()">
		<DIV style="Z-INDEX: 1; LEFT: 50px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 5px">
			<form id="View_Client_Holding" method="post" runat="server">
				<TABLE id="MainPanel" cellSpacing="0" cellPadding="0" width="100%" border="0">
					<TR>
						<TD colSpan="2"><asp:label id="lblTitle" runat="server" CssClass="pageTitle" Height="20px" Width="328px" Font-Size="X-Small"
								Font-Bold="True">Client Holding</asp:label></TD>
					</TR>
					<TR>
						<TD colSpan="2"><asp:label id="lblMessage" runat="server" CssClass="clsMsg" ForeColor="Red" WIDTH="526px"></asp:label></TD>
					</TR>
					<TR>
						<TD colSpan="2" height="5">
							<TABLE id="Table1" style="BORDER-RIGHT: lightsteelblue 1px solid; BORDER-TOP: lightsteelblue 1px solid; BORDER-LEFT: lightsteelblue 1px solid; BORDER-BOTTOM: lightsteelblue 1px solid"
								borderColor="black" cellSpacing="0" cellPadding="0" width="100%" border="0">
								<TR>
									<TD width="80">Client</TD>
									<TD style="WIDTH: 146px"><INPUT class="InputText" id="txtDpId" style="WIDTH: 67px; HEIGHT: 20px" type="text" maxLength="8"
											 size="5" name="txtDpId" runat="server" Height="20px" WIDTH="134px"><INPUT class="InputText" id="txtClientId" onblur="addZerosToLeft(this);ClearDescription('txtClientName'); FillName('HOLDER')" style="WIDTH: 67px; HEIGHT: 20px"
											type="text" maxLength="8"  size="5" name="txtClientId" runat="server" Height="20px" WIDTH="134px"><FONT color="red">*</FONT>&nbsp;
									</TD>
									<TD width="25"><BUTTON class="InputButton" id="Button1" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchClient_Onclick();"
											name="cmd" type="button" runat="server" value="...">...</BUTTON>&nbsp;</TD>
									<TD><INPUT class="InputText" id="txtClientName" style="WIDTH: 252px; HEIGHT: 20px" tabIndex="-1"
											readOnly type="text" size="34" name="txtISINShortName" runat="server" Height="20px"
											WIDTH="273px">&nbsp; <INPUT id="hdnCommand" style="WIDTH: 21px; HEIGHT: 19px" type="hidden" size="1" name="hdnCommand"
											runat="server">
									</TD>
									<TD align="right">&nbsp;&nbsp;</TD>
									<TD></TD>
									<TD></TD>
								</TR>
								<TR>
									<TD>ISIN</TD>
									<TD style="WIDTH: 146px"><INPUT class="InputText" id="txtISINNo" style="WIDTH: 137px; HEIGHT: 20px" type="text"
											maxLength="12" onchange="ClearDescription('txtISINShortName'); FillName('ISIN');" name="txtISINNo" runat="server" Height="20px"
											WIDTH="134px">&nbsp;
									</TD>
									<TD><BUTTON class="InputButton" id="cmdSearchISIN" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchISIN_Onclick();"
											name="cmd" type="button" runat="server" value="...">...</BUTTON></TD>
									<TD><INPUT class="InputText" id="txtISINShortName" style="WIDTH: 252px; HEIGHT: 20px" tabIndex="-1"
											readOnly type="text" size="34" name="txtISINShortName" runat="server" Height="20px"
											WIDTH="273px">&nbsp;
									</TD>
									<TD align="right"></TD>
									<TD></TD>
									<TD></TD>
								</TR>
								<TR>
									<TD>Holding Date</TD>
									<TD style="WIDTH: 146px"><INPUT class="InputText" id="txtHoldingDate" style="WIDTH: 81px; HEIGHT: 20px" type="text"
											maxLength="10" size="8" value="dd/mm/yyyy" name="txtHoldingDate" runat="server"></TD>
									<TD></TD>
									<TD align="right" colSpan="2"><INPUT class="Inputbutton" id="cmdHolding" style="WIDTH: 80px; HEIGHT: 20px" accessKey="H"
											onclick="return cmdClientHolding_onclick();" type="submit" value="View Holding" name="cmdHolding" runat="server">
										<INPUT class="Inputbutton" id="cmdPledge" style="WIDTH: 80px; HEIGHT: 20px" accessKey="p"
											onclick="return cmdClientHolding_onclick();" type="submit" value="View Pledge" name="cmdPledge"
											runat="server">&nbsp; <INPUT class="inputButton" id="cmdClear" style="WIDTH: 85px; HEIGHT: 20px" accessKey="c"
											onclick="cmdClear_onclick()" type="button" value="Clear" name="cmdClear" CssClass="inputButton" Height="20px"
											Width="90px" Text="Clear">&nbsp;</TD>
									<TD></TD>
									<TD></TD>
								</TR>
							</TABLE>
						</TD>
					</TR>
					<tr height="10">
						<td></td>
					</tr>
					<TR>
						<td align="left">
							<TABLE id="pnlClientIsinInfo" style="BORDER-RIGHT: lightsteelblue 1px solid; BORDER-TOP: lightsteelblue 1px solid; BORDER-LEFT: lightsteelblue 1px solid; BORDER-BOTTOM: lightsteelblue 1px solid"
								borderColor="black" cellSpacing="0" cellPadding="0" width="100%" border="0" runat="server">
								<TR>
									<TD width="80">Client</TD>
									<TD width="140"><INPUT class="InputText" id="txtDpId1" style="WIDTH: 67px; HEIGHT: 20px" type="text" maxLength="8"
											 size="7" name="txtDpId1" runat="server"><INPUT class="InputText" id="txtClientId1" style="WIDTH: 67px; HEIGHT: 20px" readOnly type="text"
											maxLength="8" size="6" name="txtClientId1" runat="server" Height="20px" WIDTH="134px">
									</TD>
									<TD width="25"></TD>
									<TD><INPUT class="InputText" id="txtClientName1" style="WIDTH: 252px; HEIGHT: 20px" tabIndex="-1"
											readOnly type="text" size="48" name="txtClientName1" runat="server" Height="20px" WIDTH="273px"></TD>
									<TD></TD>
									<TD></TD>
									<TD></TD>
								</TR>
								<TR>
									<TD>ISIN</TD>
									<TD><INPUT class="InputText" id="txtISINNo1" style="WIDTH: 137px; HEIGHT: 20px" type="text"
											maxLength="12" onchange="ClearDescription('txtISINShortName1')" name="txtISINNo1" runat="server"
											Height="20px" WIDTH="134px">
									</TD>
									<TD><BUTTON class="InputButton" id="cmdSearchISIN1" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchISIN1_Onclick();"
											name="cmd" type="button" runat="server" value="...">...</BUTTON></TD>
									<TD><INPUT class="InputText" id="txtISINShortName1" style="WIDTH: 252px; HEIGHT: 20px" tabIndex="-1"
											readOnly type="text" size="48" name="txtISINShortName" runat="server" Height="20px"
											WIDTH="273px"></TD>
									<TD>&nbsp;
									</TD>
									<TD></TD>
									<TD></TD>
								</TR>
								<TR id="pnlDateRange" style="DISPLAY: none" runat="server">
									<TD>Date From</TD>
									<TD><INPUT class="InputText" id="txtFromDate" style="WIDTH: 80px; HEIGHT: 20px" type="text"
											maxLength="10" size="8" value="dd/mm/yyyy" name="txtFromDate" runat="server" Height="20px"
											WIDTH="134px"><FONT color="red">*</FONT></TD>
									<TD>To</TD>
									<TD><INPUT class="InputText" id="txtToDate" style="WIDTH: 83px; HEIGHT: 20px" type="text" maxLength="10"
											size="8" value="dd/mm/yyyy" name="txtISINNo" runat="server" Height="20px" WIDTH="134px"><FONT color="red">*</FONT>&nbsp;&nbsp;<INPUT class="InputButton" id="cmdStatmentTransaction" style="WIDTH: 80px; HEIGHT: 20px"
											accessKey="t" onclick="return cmdStatmentTransaction_onclick();" type="submit" value="Transactions" name="cmdSearch" runat="server">&nbsp;&nbsp;
									</TD>
									<TD align="right">&nbsp;</TD>
									<TD></TD>
									<TD></TD>
								</TR>
							</TABLE>
						</td>
					</TR>
					<TR>
						<TD align="left" height="5"></TD>
					</TR>
					<TR id="pnlHolding">
						<TD>
							<TABLE id="Table2" cellSpacing="0" cellPadding="0" width="100%" border="0">
								<TR id="rowHolding">
									<TD><asp:xml id="XmlHolding" runat="server" TransformSource="css/View_client_Holding1.xslt"></asp:xml></TD>
								</TR>
								<TR>
									<TD align="right"></TD>
								</TR>
								<TR id="rowST">
									<TD><asp:xml id="XmlST" runat="server" TransformSource="css/View_client_Holding2.xslt"></asp:xml></TD>
								</TR>
								<TR>
									<TD></TD>
								</TR>
							</TABLE>
						</TD>
					</TR>
					<TR id="pnlPledge">
						<td>
							<TABLE id="Table3" cellSpacing="0" cellPadding="0" width="100%" border="0">
								<TR>
									<TD></TD>
								</TR>
								<TR>
									<TD><asp:xml id="XmlPledgeAcceptance" runat="server" TransformSource="css/View_Client_holding_Pldge_acceptance.xslt"></asp:xml></TD>
								</TR>
							</TABLE>
						</td>
					</TR>
					<TR id="pnlClientPledge">
						<TD align="left"><asp:xml id="XmlClientPledge" runat="server" TransformSource="css/View_Client_holding_Pldge.xslt"></asp:xml></TD>
					</TR>
				</TABLE>
			</form>
		</DIV>
	</body>
</HTML>
