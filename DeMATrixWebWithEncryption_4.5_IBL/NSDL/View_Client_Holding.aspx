<%@ Page language="c#" Codebehind="View_Client_Holding.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.View_Client_Holding" %>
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
	var selectedMarket ;
	var selectedCC ;
	var FinYear;
	function cmdClear_onclick()
	{
		document.all("txtClientId").value = "" ;
		document.all("txtClientName").value = "" ;
		document.all("txtISINNo").value = "" ;
		document.all("txtISINShortName").value = "" ;	
		
	}

	function cmdSearchClients_OnClick(id)
		{ 
		var oArg = new Object();
		
		if(document.all("optNormal").checked==true)
		{
			oArg.AcctType = "NonCM" ;
	    }
		else
		{	
			if(document.all("optCM").checked==true)
				oArg.AcctType = "CM" ;
		}
			
		var retVal; 
		retVal = window.showModalDialog("FrameBOClientHelpList.htm",oArg); 
			if(retVal != null)
			{
				if(id == '1') 
				{
					document.all("txtClientId").value=retVal.ClientId;
					document.all("txtClientName").value=retVal.FirstHolderName;
				}
				if(id == '2')
				{
					document.all("txtClientId1").value=retVal.ClientId;
					document.all("txtClientName1").value=retVal.FirstHolderName;
				}
			}
		} 
	function cmdStatmentTransaction_onclick()		
	{
	var FromDate = document.all("txtFromDate").value;
	var ToDate = document.all("txtToDate").value;
	var Errors ="";
	
	if((FromDate == 'dd/mm/yyyy') && (ToDate == 'dd/mm/yyyy'))
	Errors = Errors + "\n Missing From and To Date";

	if((FromDate != 'dd/mm/yyyy') && (ToDate == 'dd/mm/yyyy'))
	Errors = Errors + "\n Missing To Date";

	if((FromDate == 'dd/mm/yyyy') && (ToDate != 'dd/mm/yyyy'))
	Errors = Errors + "\n Missing From Date ";
	
	if(!ValidateDate(FromDate))
		Errors = Errors + "<LI> Invalid From Date";
			
	if(!ValidateDate(ToDate))
		Errors = Errors + "<LI> Invalid To Date";			
	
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
	document.all("txtISINShortName").value = retVal.CompanyName +"[" + retVal.IsinShortName +"]";
	}
	return;
	}
	
	function cmdSearchISIN_Onclick()
		{
			var retVal; 
			var oArg = new Object();	
			oArg.AcctType = 'ACTIVE';
			retVal = window.showModalDialog("FrameISINHelpList.htm",oArg); 
			if (retVal != null)
			{
				document.all("txtISINNo").value=retVal.Isin;
				document.all("txtISINShortName").value=retVal.IsinShortName; 
			}
			return;
		}
	function mask(maskArray)
	{
		var i;
		for(i=0;i<maskArray.length;++i)
		{
			if(maskArray.charCodeAt(i) == event.keyCode)
				{			
				event.keyCode = 0;
				}
		}
	}

	function cmdSearchISIN1_Onclick()
	{
	var retVal; 
	retVal = window.showModalDialog("FrameISINHelpList.htm"); 
	if(retVal != null)
	{
	document.all("txtISINNo").value=retVal.Isin;
	document.all("txtISINShortName").value = retVal.CompanyName +"[" + retVal.IsinShortName +"]";
	}
	return;
	}
	
	function cmdDisSearchClient_Onclick()
		{
			var retVal; 
			var oArg = new Object();
			oArg.AcctType="All";
			retVal = window.showModalDialog("FrameBOClientHelpList.htm",oArg); 
			if(retVal == null)
			{
				return;
			}	
			document.all("txtClientId1").value=retVal.ClientId;
			document.all("txtClientName1").value=retVal.FirstHolderName;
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
			document.all("txtClientId").value=retVal.ClientId;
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
		
			if(!ValidateClientId())
			{
			return false;
			}
			if(document.all("optCM").checked==true)
			{	
				/*if(document.all("lstCcInfo").value==0 && document.all("lstMarketType").value==0)
				{
					alert("CC ID and Market Type are necessary");
					return false;
				}*/
			}
			return true;
		}
		
		function lstCcInfo_onchange(lstCcInfo,lstMarketType)
			{
				selectedCC = document.all("lstCcInfo").value;
				document.all("hdnCCID").value= selectedCC; 
				CcInfo_onchange(lstCcInfo,lstMarketType);
			}
		function lstMarketType_onchange()
			{
				selectedMarket = document.all("lstMarketType").value;
				document.all("hdnMarkType").value= selectedMarket; 
			}

		function body_Onload()
		{			
		
			var windowName = window.name;
				if(windowName != "HoldingWindow") 				
				InitializeMenuArea();	
				addhandlers(document.all);	
				//document.all("optCM").checked==false
				
						
				if(document.all("optCM").checked==false)
				{
				   optNormal_Click();
				   document.all("optNormal").checked=true; 
				}
				
				 selectedCC=document.all("hdnCCID").value;
				 selectedMarket=document.all("hdnMarkType").value;
				 loadCcMarketDetails();
			     document.all("DisMarkType").style.display="none";
			    
			// Code added to hide/Show Notes depending upon database year, It will be displayed only for history databases
			try
			{	
				if(window.parent.parent.frames("Header").document.all('lblFinYear').innerText != ""
				&& window.parent.parent.frames("Header").document.all('lblFinYear').innerText != "undefined") 
				{
					FinYear= window.parent.parent.frames("Header").document.all('lblFinYear').innerText;
					document.all("hdnYear").value = window.parent.parent.frames("Header").document.all('lblFinYear').innerText;
				}
			}
			catch(e)
			{
				try
				{
					var oArg = window.dialogArguments;
					if(oArg.Year != "" && oArg.Year != "undefined") 
					{
						FinYear = oArg.Year;
						document.all("hdnYear").value = oArg.Year;
					}
				}
				catch(e1)
				{
					
				}
			}
			
			if(document.all("hdnYear").value != "")
			{
				if(document.all("hdnYear").value == "Current")
					document.all("trNote").style.display = "none";
				else 
					document.all("trNote").style.display = "inline";
			}
			
			
		}
		
	function optNormal_Click()
	{ 
			document.all("plnMarket").style.display="none";
		    document.all("plnCCID").style.display="none";
	}


	function optCM_Click()
	{
	       document.all("plnMarket").style.display="block";
		    document.all("plnCCID").style.display="block";
	}
		
	function loadCcMarketDetails()
	{
		CacheCmBpCcDetails();
		populateCcInfo('lstCcInfo','lstMarketType');
		
		if (selectedCC  != null)	
		{								
			document.all("lstCcInfo").value=selectedCC;
			CcInfo_onchange('lstCcInfo','lstMarketType');
		}	
		
		if (selectedMarket != null)													
			document.all("lstMarketType").value= selectedMarket ;
	}
	
	function cmdSearchSettlementNo_Onclick()
	{
	var CCId;
	var MarketType;
	var DeadLineDate;
	// mainWindow is initilized in util.js
	var BusinessDate = mainWindow.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;
	//alert(1);	
		CCId = document.all("lstCcInfo").value;
		//alert(CCId);
		MarketType= document.all("lstMarketType").value;
		//alert(MarketType);
		if(MarketType=="")
		{
		alert("Please Select Market Type ");
		}
		else
		{
		var retVal;	
		retVal = window.showModalDialog("SettlementNoHelpList.aspx?ccid="+CCId+"&markettype="+MarketType+"&deadlinedate="+DeadLineDate); 
		if(retVal == null)
			return;
		document.all("txtSettlementNo").value=retVal.SettlementNo;	
		document.all("hdnMarkType").value=document.all("lstMarketType").value;
		document.all("hdnCCID").value=document.all("lstCcInfo").value;
		
		}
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


	function GetCCDetails()
	{
		if(document.all("optCM").checked==true)
		{
			var sCcId = getCmCcId(document.all("txtClientId").value);
			if(sCcId!=null && sCcId!="")
				document.all("lstCcInfo").value=sCcId;
			else	
				document.all("lstCcInfo").value="0";
				
			lstCcInfo_onchange('lstCcInfo','lstMarketType')
		}
	}
		function openHoldingDataPage()
		{ 
			window.showModalDialog("FrameHoldingDataDates.htm","","dialogWidth:325px;dialogHeight:400px"); 
			return;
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
								<TBODY>
									<TR>
										<TD style="WIDTH: 84px" width="84">Client Type</TD>
										<TD colSpan="3"><INPUT id="optNormal" onclick="optNormal_Click();" type="radio" CHECKED name="optNormal1"
												runat="server">&nbsp;Non-CM&nbsp; <INPUT id="optCM" onclick="optCM_Click();" type="radio" name="optNormal1" runat="server">&nbsp;Clearing 
											Member<INPUT id="hdnMarkType" style="WIDTH: 11px; HEIGHT: 19px" type="hidden" size="1" value="0"
												name="hdnMarkType" runat="server"><INPUT id="hdnCCID" style="WIDTH: 11px; HEIGHT: 19px" type="hidden" size="1" value="0"
												name="hdnCCID" runat="server"><INPUT style="WIDTH: 11px; HEIGHT: 19px" type="hidden" size="1" name="hdnMarkType" runat="server"><INPUT id="hdnYear" style="WIDTH: 11px; HEIGHT: 19px" type="hidden" size="1" name="hdnYear"
												runat="server"></TD>
										<TD></TD>
										<TD></TD>
									</TR>
									<TR>
										<TD style="WIDTH: 84px" width="84">Client</TD>
										<TD colSpan="3"><INPUT class="InputText" id="txtClientId" onblur="GetCCDetails();" style="WIDTH: 137px; HEIGHT: 20px"
												type="text" maxLength="8" onchange="ClearDescription('txtClientName'); GET_DECRIPTION_FOR_CODE('','HOLDER',document.all('txtClientId').value,'txtClientName,txtSecondHolderName,txtThirdHolderName');"
												name="txtISINNo" runat="server" Height="20px" WIDTH="134px">&nbsp;<BUTTON class="InputButton" id="cmdSearchClients" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchClients_OnClick('1');"
												name="cmdSearchClients" type="button">...</BUTTON> <INPUT class="InputText" id="txtClientName" style="WIDTH: 252px; HEIGHT: 20px" tabIndex="-1"
												readOnly type="text" size="34" name="txtISINShortName" runat="server" Height="20px" WIDTH="273px">&nbsp;
											<INPUT id="hdnCommand" style="WIDTH: 21px; HEIGHT: 19px" type="hidden" size="1" name="hdnCommand"
												runat="server">
										</TD>
										<TD></TD>
										<TD></TD>
									</TR>
									<TR id="plnCCID">
										<TD style="WIDTH: 84px; HEIGHT: 17px" width="84">CC ID</TD>
										<TD style="HEIGHT: 17px" width="136" colSpan="2"><SELECT id="lstCcInfo" style="WIDTH: 292px" onchange="CcInfo_onchange(this.id,'lstMarketType'); lstCcInfo_onchange(this.id,'lstMarketType');"
												name="lstCcInfo" runat="server">
												<OPTION value="0" selected>- Select CC Details -</OPTION>
											</SELECT></TD>
										<!--<TD></TD>
										<TD align="right"></TD>
										<TD></TD>
										<TD></TD>--></TR>
									<TR id="plnMarket">
										<TD style="WIDTH: 84px" width="84">Market Type</TD>
										<TD style="WIDTH: 168px"><SELECT id="lstMarketType" style="WIDTH: 166px" onchange="lstMarketType_onchange();" name="lstMarketType"
												runat="server">
												<OPTION value="0" selected>--Select Market Type---</OPTION>
											</SELECT>
										</TD>
										<TD>&nbsp;Settlement No <INPUT class="InputText" id="txtSettlementNo" style="WIDTH: 147px; HEIGHT: 20px" type="text"
												maxLength="7" size="19" name="txtSettlementNo" runat="server" Height="20px" WIDTH="133px">&nbsp;<BUTTON class="InputButton" id="cmdSearchSettlementNo" style="WIDTH: 20px; HEIGHT: 20px"
												onclick="cmdSearchSettlementNo_Onclick();" type="button" runat="server">...</BUTTON></TD>
										<!--<TD></TD>
										<TD></TD>--></TR>
									<TR>
										<TD style="WIDTH: 84px">ISIN</TD>
										<TD colSpan="3"><INPUT class="InputText" id="txtISINNo" style="WIDTH: 137px; HEIGHT: 20px" type="text"
												maxLength="12" onchange="ClearDescription('txtISINShortName');GET_DECRIPTION_FOR_CODE('','ISIN',this.value,'txtISINShortName,');"
												name="txtISINNo" runat="server" Height="20px" WIDTH="134px">&nbsp;<BUTTON class="InputButton" id="cmdSearchISIN" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchISIN_Onclick();"
												tabIndex="-1" name="cmdSearchISIN" type="button" value="...">...</BUTTON>&nbsp;<INPUT class="InputText" id="txtISINShortName" style="WIDTH: 252px; HEIGHT: 20px" tabIndex="-1"
												readOnly type="text" size="34" name="txtISINShortName" runat="server" Height="20px" WIDTH="273px">
										</TD>
										<!--<TD align="right"></TD>
										<TD></TD>
										<TD></TD>--></TR>
									<TR>
										<TD style="WIDTH: 84px">Holding Date</TD>
										<TD style="WIDTH: 168px"><INPUT class="InputText" id="txtHoldingDate" style="WIDTH: 81px; HEIGHT: 20px" type="text"
												maxLength="10" size="8" value="dd/mm/yyyy" name="txtHoldingDate" runat="server"></TD>
										<TD align="right">&nbsp;<INPUT class="Inputbutton" id="cmdPseudoHolding" style="WIDTH: 120px; HEIGHT: 20px"
											onclick="return cmdClientHolding_onclick();" type="submit" value="Pseudo Holdings" name="cmdPseudoHolding" runat="server">
                                            <INPUT class="Inputbutton" id="cmdHolding" style="WIDTH: 80px; HEIGHT: 20px" accessKey="h"
												onclick="return cmdClientHolding_onclick();" type="submit" value="View Holding" name="cmdHolding" runat="server">
											<INPUT class="Inputbutton" id="cmdPledge" style="WIDTH: 80px; HEIGHT: 20px" accessKey="p"
												onclick="return cmdClientHolding_onclick();" type="submit" value="View Pledge" name="cmdPledge"
												runat="server">&nbsp;<INPUT class="inputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="c"
												onclick="cmdClear_onclick()" type="button" value="Clear" name="cmdClear" CssClass="inputButton" Height="20px"
												Width="90px" Text="Clear"></TD>
										<!--<TD></TD>
										<TD></TD>--></TR>
									<TR>
										<TD align="right" colSpan="3">&nbsp;</TD>
									</TR>
									<TR>
										<TD id="trNote" align="left" colSpan="3">Note :<br>
											<br>
											Holding data for in between dates will not be available.
											<br>
											The data will be available for.<br>
											a) 14 <SUP>th</SUP> day of month if it’s a working day otherwise its previous 
											working day.<br>
											b) As well for last working day of the month.<br>
											<SPAN id="SpanHoldingData" style="FONT-SIZE: 12px; CURSOR: hand; COLOR: #993333; FONT-FAMILY: Sans-Serif"
												onclick="openHoldingDataPage();" runat="server"><U>Holding Data Dates…</U></SPAN>
										</TD>
									</TR>
								</TBODY>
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
									<TD style="HEIGHT: 22px" width="80">Client</TD>
									<TD style="WIDTH: 184px; HEIGHT: 22px" width="184"><INPUT class="InputText" id="txtClientId1" style="WIDTH: 137px; HEIGHT: 20px" readOnly
											type="text" maxLength="8" name="txtClientId1" runat="server" Height="20px" WIDTH="134px">&nbsp;<BUTTON class="InputButton" id="cmdDisSearchClients" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchClients_OnClick('2');"
											name="cmdDisSearchClients" type="button">...</BUTTON>
									</TD>
									<TD style="WIDTH: 1px; HEIGHT: 22px" width="1"></TD>
									<TD style="HEIGHT: 22px"><INPUT class="InputText" id="txtClientName1" style="WIDTH: 252px; HEIGHT: 20px" tabIndex="-1"
											readOnly type="text" size="48" name="txtClientName1" runat="server" Height="20px" WIDTH="273px"></TD>
									<TD style="HEIGHT: 22px"></TD>
									<TD style="HEIGHT: 22px"></TD>
									<TD style="HEIGHT: 22px"></TD>
								</TR>
								<TR>
									<TD>ISIN</TD>
									<TD style="WIDTH: 184px"><INPUT class="InputText" id="txtISINNo1" style="WIDTH: 137px; HEIGHT: 20px" type="text"
											maxLength="12" onchange="ClearDescription('txtISINShortName1')" name="txtISINNo" runat="server" Height="20px"
											WIDTH="134px">&nbsp;<BUTTON class="InputButton" id="cmdSearchISIN1" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchISIN1_Onclick();"
											name="cmd" type="button" runat="server" value="...">...</BUTTON>
									</TD>
									<TD style="WIDTH: 1px"></TD>
									<TD><INPUT class="InputText" id="txtISINShortName1" style="WIDTH: 252px; HEIGHT: 20px" tabIndex="-1"
											readOnly type="text" size="48" name="txtISINShortName" runat="server" Height="20px"
											WIDTH="273px"></TD>
									<TD>&nbsp;
									</TD>
									<TD></TD>
									<TD></TD>
								</TR>
								<TR id="DisMarkType">
									<TD>Market Type</TD>
									<TD style="WIDTH: 184px"><INPUT class="InputText" id="txtSrchMarkTp" style="WIDTH: 137px; HEIGHT: 20px" disabled
											type="text" maxLength="0" onchange="ClearDescription('txtISINShortName')" name="txtSrchMarkTp" runat="server"
											Height="20px" WIDTH="134px"></TD>
									<td colSpan="3">Settelment No <INPUT class="InputText" id="txtDisSettelmentNo" style="WIDTH: 147px; HEIGHT: 20px" type="text"
											maxLength="7" size="19" name="txtSettlementNo" runat="server" Height="20px" WIDTH="133px">&nbsp;<BUTTON class="InputButton" id="Button1" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchSettlementNo_Onclick();"
											type="button" runat="server">...</BUTTON></td>
								</TR>
								<TR id="pnlDateRange" style="DISPLAY: none" runat="server">
									<TD>Date From</TD>
									<TD style="WIDTH: 184px"><INPUT class="InputText" id="txtFromDate" style="WIDTH: 80px; HEIGHT: 20px" type="text"
											maxLength="10" size="8" value="dd/mm/yyyy" name="txtISINNo" runat="server" Height="20px" WIDTH="134px">To
										<INPUT class="InputText" id="txtToDate" style="WIDTH: 83px; HEIGHT: 20px" type="text" maxLength="10"
											size="8" value="dd/mm/yyyy" name="txtISINNo" runat="server" Height="20px" WIDTH="134px"></TD>
									<TD style="WIDTH: 1px"></TD>
									<TD>&nbsp; <INPUT id="hdnSrchMarkType" style="WIDTH: 11px; HEIGHT: 19px" type="hidden" size="1" name="hdnSrchMarkType"
											runat="server">
									</TD>
									<TD align="right"><INPUT class="InputButton" id="cmdStatmentTransaction" style="WIDTH: 80px; HEIGHT: 20px"
											accessKey="t" onclick="return cmdStatmentTransaction_onclick();" type="submit" value="Transactions"
											name="cmdSearch" runat="server"></TD>
									<TD></TD>
									<TD></TD>
								</TR>
							</TABLE>
						</td>
					</TR>
					<TR>
						  <TD><br />
						<asp:datagrid id=DGPseudoHolding runat="server" Font-Size="X-Small" Width="100%" ForeColor="#000040" BackColor="#AABBCC"  AllowPaging="true"  AutoGenerateColumns="False" CellPadding="0" OnPageIndexChanged="DGPseudoHolding_PageIndexChanged"  PageSize="20" >
							<SelectedItemStyle BackColor="LightGray"></SelectedItemStyle>
							<ItemStyle Font-Size="Smaller" BorderColor="#AABBCC" Width="10%"></ItemStyle>
							<HeaderStyle Font-Bold="True" BackColor="Silver"></HeaderStyle>
							<Columns>
								<asp:BoundColumn DataField="ISIN" HeaderText="ISIN"></asp:BoundColumn>
								<asp:BoundColumn DataField="COMPANY_NAME" HeaderText="COMPANY"></asp:BoundColumn>
								<asp:BoundColumn DataField="DESCRIPTION" HeaderText="ACCT TYPE"></asp:BoundColumn>
								<asp:BoundColumn DataField="ACCOUNT_POSITION" HeaderText="HOLDING"></asp:BoundColumn>
                                <asp:BoundColumn DataField="PSEUDO_BALANCE" HeaderText="PSEUDO BALANCE"></asp:BoundColumn>
							</Columns>
							<PagerStyle NextPageText="Next&amp;gt;" PrevPageText="&amp;lt;Previous "></PagerStyle>
						</asp:datagrid></TD>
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
