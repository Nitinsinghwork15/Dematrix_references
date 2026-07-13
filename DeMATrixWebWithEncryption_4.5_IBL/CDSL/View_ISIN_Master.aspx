<%@ Page language="c#" Codebehind="View_ISIN_Master.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.View_ISIN_Master" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
  <HEAD>
		<title>View_ISIN_Master</title>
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
		
		function ViewCompanyHistory()
		{
		
		  var oArg = new Object();
		  var Retval;
		  oArg.ISIN = document.all("txtIsin").value ;
		
		   oArg.Name = document.all("hdnCurrCompanyName").value;
		  Retval = window.showModalDialog("frameviewOldCompanyNames.htm",oArg);		  		  
		}
		function cmdClear_onclick()
		{	
			document.all("txtSearchIsinNo").value = "";
			document.all("txtSearchCompanyCode").value = "";
			document.all("txtSearchIsinShortName").value = "";
			document.all("txtOldCompanyName").value = "";			
			document.all("lstISINStatus").selectedIndex  =  0;
			document.all("txtSearchCompanyName").value =  "";
			document.all("lstISINStatus").selectedIndex =  0;
		}
		
		function cmdBack_onclick()
		{
		document.all("RowIsinDetails").style.display = "none";
		document.all("RowHelpList").style.display = "block";;
		}
		
		function chkBookCloser_onclick()
		{
			if(document.all("chkBookCloser").checked == true)
			{
			document.all("txtStartDate").readOnly = false;
			document.all("txtEndDate").readOnly = false;
			if(document.all("txtStartDate").value == "")
			{
			document.all("txtStartDate").value = "dd/mm/yyyyy" ;
			document.all("txtEndDate").value = "dd/mm/yyyyy" ;
			}
			}
			else
			{
			document.all("txtStartDate").readOnly = true;
			document.all("txtEndDate").readOnly = true;
			document.all("txtStartDate").value = "dd/mm/yyyyy" ;
			document.all("txtEndDate").value = "dd/mm/yyyyy" ;
			}
		}
		
	function addhandlers(f)
{
      for(var i = 0; i < f.length; i++){
         var e = f[i];      
         
        // Dates        
        if (e.name == "txtStartDate" ||
            e.name == "txtEndDate" )
			{        
				//old event e.onkeypress = new Function ("eventHandler('DATE')") ;		
				e.onkeydown = new Function("date_onkeydown();");								
			}        
			else if (e.name == "txtRegCode" )
			{        
				e.onkeypress = new Function ("eventHandler('STRING1')") ;	
			}    
			
			else if (e.name == "txtSearchIsinNo")
			{        
				e.onkeypress = new Function ("eventHandler('ISIN_FILTER')") ;	
			}    
			else if (e.name == "txtSearchIsinShortName"||
					e.name == "txtSearchCompanyName" ||
					e.name == "txtSearchCompanyCode" )
			{        
				//e.onkeypress = new Function ("eventHandler('STRING')") ;	
			}       
			else if (e.name == "txtAreaPrevNames" ||
					e.name == "txtSearchIsinShortName" ||
					e.name == "txtSearchCompanyName"  ||
					e.name == "txtSearchCompanyCode" )
			{        
				//e.onkeypress = new Function ("eventHandler('STRING')") ;	
			}    
		
			
		}  
		 return true ;
	}
	
	function fnTabClick(TabNo)
	{	
	document.all("tblIsinDetails").style.display="none";
	document.all("tblContactDtls").style.display="none";
	document.all("tblRtaDtls").style.display="none";
	document.all("tblIssuer").style.display="none";
	document.all("Td1").className="clsTab";
	document.all("Td2").className="clsTab";
	document.all("Td3").className="clsTab";
	document.all("Td4").className="clsTab";
	if(TabNo==0)
	{
		document.all("tblIsinDetails").style.display="block";
		document.all("Td1").className="clsTabSelected";
	}
	if(TabNo==1)
	{
		document.all("tblContactDtls").style.display="block";		
		document.all("Td2").className="clsTabSelected";
	}
	if(TabNo==2)
	{
		document.all("tblRtaDtls").style.display="block";		
		document.all("Td3").className="clsTabSelected";
	}
	if(TabNo==3)
	{
		document.all("tblIssuer").style.display="block";
		document.all("Td4").className="clsTabSelected";
	}
	}
		</script>
</HEAD>
	<body onload="InitializeMenuArea();addhandlers(document.all)">
		<DIV style="Z-INDEX: 1; LEFT: 50px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 1px">
			<form id="View_ISIN_Master" method="post" runat="server">
				<TABLE id="MainPanel" cellSpacing="1" cellPadding="1" width="100%" border="0">
					<TR>
						<TD vAlign="top"><asp:label id="lblTitle" runat="server" Font-Bold="True" CssClass="pagetitle" Width="328px"
								BackColor="Transparent">ISIN Master</asp:label></TD>
					</TR>
					<TR>
						<TD vAlign="top"><asp:label id="lblMessage" runat="server" Width="464px" ForeColor="Red" CssClass="clsMsg"></asp:label></TD>
					</TR>
					<TR id="RowHelpList" runat="server">
						<TD vAlign="top" width="30%">
							<TABLE id="Table1" cellSpacing="0" cellPadding="0" width="100%" border="0" style="BORDER-RIGHT: black 1px solid; BORDER-TOP: black 1px solid; BORDER-LEFT: black 1px solid; BORDER-BOTTOM: black 1px solid">
								<TR>
									<TD>ISIN No.</TD>
									<TD><input class="InputText" id="txtSearchIsinNo" style="HEIGHT: 20px" type="text" maxLength="12"
											name="txtSearchIsinNo" runat="server" Height="20px" Width="138px">
									</TD>
									<TD style="WIDTH: 131px">ISIN Short Name</TD>
									<TD><INPUT class="InputText" id="txtSearchIsinShortName" style="HEIGHT: 20px" type="text" maxLength="30"
											name="txtSearchIsinShortName" runat="server" Height="20px" Width="147px"></TD>
									<TD></TD>
								</TR>
								<TR>
									<TD style="HEIGHT: 4px">Company Code</TD>
									<TD style="HEIGHT: 4px"><INPUT class="InputText" id="txtSearchCompanyCode" style="HEIGHT: 20px" type="text" maxLength="8"
											name="txtSearchCompanyCode" runat="server" Height="20px" Width="141px"></TD>
									<TD style="WIDTH: 131px; HEIGHT: 4px">Company Name</TD>
									<TD style="HEIGHT: 4px"><INPUT class="InputText" id="txtSearchCompanyName" style="HEIGHT: 20px" type="text" maxLength="50"
											name="txtSearchCompanyName" runat="server" Height="20px" Width="151px"></TD>
									<TD style="HEIGHT: 4px"></TD>
								</TR>
								<TR>
									<TD style="HEIGHT: 7px">ISIN Status</TD>
									<TD style="HEIGHT: 7px">
										<asp:DropDownList id="lstIsinStatus" runat="server" Width="148px"></asp:DropDownList></TD>
									<TD align="left" style="HEIGHT: 7px">
										Old Company Name</TD>
									<TD><INPUT class="InputText" id="txtOldCompanyName" style="HEIGHT: 20px" type="text" maxLength="100"
											name="txtOldCompanyName" runat="server" Width="151px" Height="20px"></TD>
								</TR>
								<TR>
									<TD></TD>
									<TD></TD>
									<TD align="right" colSpan="2">
										<INPUT class="InputButton" id="cmdSearchIsin" style="WIDTH: 80px; HEIGHT: 20px" onclick="return true;"
											type="submit" value="Search" name="cmdSearchIsin" runat="server" accessKey="e">
										<INPUT class="inputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" onclick="cmdClear_onclick()"
											type="button" value="Clear" name="cmdClear" Width="90px" CssClass="inputButton" Height="20px"
											Text="Clear" accessKey="c">&nbsp;</TD>
									<TD></TD>
								</TR>
							</TABLE>
							<TABLE id="Table2" cellSpacing="0" cellPadding="0" width="681" border="0" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; WIDTH: 681px; BORDER-BOTTOM: 1px solid; HEIGHT: 63px">
								<TR>
									<TD style="HEIGHT: 17px">
<asp:button id=cmdFirst accessKey={ designtimesp="4653" runat="server" Width="20px" CssClass="InputButton" Height="20px" Text="<<"></asp:button><asp:button id="cmdPrev" runat="server" CssClass="InputButton" Width="20px" Text="<" accessKey="<"
											Height="20px"></asp:button>&nbsp;page
										<asp:label id="currentpg" runat="server" Width="16px">1</asp:label>&nbsp;of&nbsp;
										<asp:label id="TotalPg" runat="server" Width="19px">1</asp:label><asp:button id="cmdNext" runat="server" CssClass="InputButton" Width="20px" Text=">" accessKey=">"
											Height="20px" DESIGNTIMEDRAGDROP="449"></asp:button>
<asp:button id=cmdLast accessKey=} designtimesp="4658" runat="server" Width="20px" CssClass="InputButton" Height="20px" Text=">>"></asp:button></TD>
								</TR>
								<TR>
									<TD><asp:xml id="XmlISINLookup" runat="server" TransformSource="css/View_ISINMaster.xslt"></asp:xml></TD>
								</TR>
							</TABLE>
						</TD>
					</TR>
					<TR id="RowIsinDetails" style="DISPLAY: none">
						<TD vAlign="top">
							<TABLE cellSpacing="0" cellPadding="0" width="100%" border="0" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; BORDER-BOTTOM: 1px solid"
								bordercolor="black">
								<tr>
									<td>ISIN</td>
									<td style="WIDTH: 223px"><INPUT class="InputText" id="txtIsin" style="WIDTH: 136px; HEIGHT: 20px" readOnly type="text"
											size="17" name="Text1" runat="server" Height="20px" Width="147px"></td>
									<td>Short Name</td>
									<td><INPUT class="InputText" id="txtShortName" style="WIDTH: 174px; HEIGHT: 20px" readOnly type="text" size="23" name="Text3" runat="server" Height="20px" Width="147px"></td>
								</tr>
							</TABLE>
							<TABLE class="clsTabSelected" id="idTabs" style="DISPLAY: inline; COLOR: #ffffff" height="20%"
								cellSpacing="0" cellPadding="0" width="100%" border="0">
								<TR vAlign="middle">
									<TD class="clsTabSelected" id="Td1" onclick="fnTabClick('0');" width="15%">ISIN 
										Details&nbsp;&nbsp;<A class="clsTabLink" onclick="this.blur(); return fnTabClick('0');"><FONT face="Verdana">&nbsp;</FONT></A><FONT face="Verdana">
										</FONT>
									</TD>
									<TD class="clsTab" id="Td2" onclick="fnTabClick('1');" width="15%"><FONT face="Verdana">Contact 
											Details</FONT></TD>
									<TD class="clsTab" id="Td3" onclick="fnTabClick('2');" width="25%">&nbsp;RTA 
										Details<A class="clsTabLink" onclick="this.blur(); return fnTabClick('2');"><FONT face="Verdana">&nbsp;</FONT></A>
										<FONT face="Verdana"></FONT>
									</TD>
									<TD class="clsTab" id="Td4" onclick="fnTabClick('3');" width="15%">Issuer 
										Details&nbsp; <FONT face="Verdana"></FONT>
									</TD>
								</TR>
							</TABLE>
							<TABLE id="tblIsinDetails" cellSpacing="0" cellPadding="0" width="100%" border="0" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px; BORDER-LEFT: 1px solid; BORDER-BOTTOM: 1px solid"
								bordercolor="#003366">
								<TR>
									<TD>Security Status</TD>
									<TD><INPUT class="InputText" id="txtSecStatus" style="WIDTH: 174px; HEIGHT: 20px" readOnly type="text" size="23" name="Text12" runat="server" Height="20px" Width="147px"></TD>
									<TD></TD>
									<TD colspan="2"></TD>
								</TR>
								<TR>
									<TD>Security Type</TD>
									<TD><INPUT class="InputText" id="txtSecType" style="WIDTH: 174px; HEIGHT: 20px" readOnly type="text"
											size="23" name="Text4" runat="server" Height="20px" Width="147px"></TD>
									<TD></TD>
									<TD colspan="2"></TD>
								</TR>
								<TR>
									<TD>Market Type</TD>
									<TD>
										<INPUT class="InputText" id="txtMarketType" style="WIDTH: 174px; HEIGHT: 20px" readOnly type="text" size="23" name="txtMarketType" runat="server" Width="147px" Height="20px"></TD>
									<TD></TD>
									<TD colspan="2"></TD>
								</TR>
								<TR>
									<TD>Expiry Date</TD>
									<TD><INPUT class="InputText" id="txtExpiryDate" style="WIDTH: 174px; HEIGHT: 20px" readOnly type="text" size="23" name="Text9" runat="server" Height="20px" Width="147px"></TD>
									<TD>Decimal Allowed</TD>
									<TD colspan="2"><INPUT id="chkDecimals" disabled type="checkbox" name="chkDecimals"></TD>
								</TR>
								<TR>
									<TD>Market Lot</TD>
									<TD><INPUT class="InputText" id="txtMarketLot" style="WIDTH: 174px; HEIGHT: 20px" readOnly type="text" size="23" name="Text9" runat="server" Height="20px" Width="147px"></TD>
									<TD>Redemption Price</TD>
									<TD style="WIDTH: 164px"><INPUT class="InputText" id="txtRedmAmt" style="WIDTH: 119px; HEIGHT: 20px" readOnly type="text"
											size="14" name="Text8" runat="server" Height="20px" Width="147px"></TD>
									<TD rowspan="6">
										<table bordercolor="black" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; BORDER-BOTTOM: 1px solid">
											<tr>
												<td>
													<INPUT id="chkHoldDemat" disabled type="checkbox" name="chkDecimals">&nbsp;Hold 
													Demat</td>
											</tr>
											<tr>
												<td>
													<INPUT id="chkHoldRemat" disabled type="checkbox" name="chkDecimals">&nbsp;Hold 
													Remat</td>
											</tr>
											<tr>
												<td>
													<INPUT id="chkConversion" disabled type="checkbox" name="chkDecimals">&nbsp;On 
													Going Conversion</td>
											</tr>
											<tr>
												<td>
													<INPUT id="chkRange" disabled type="checkbox" name="chkDecimals">&nbsp;Distinct 
													Range Present</td>
											</tr>
											<tr>
												<td>
													<INPUT id="chkIsinComplete" disabled type="checkbox" name="chkDecimals">&nbsp;Isin 
													Complete</td>
											</tr>
											<TR>
												<TD><INPUT id="chkMostPendingISIN" disabled type="checkbox" name="chkMostPendingISIN">&nbsp;Most 
													Pending ISIN for&nbsp;&nbsp; Demat</TD>
											</TR>
										</table>
									</TD>
								</TR>
								<TR>
									<TD>CFI Code</TD>
									<TD><INPUT class="InputText" id="txtCfiCode" style="WIDTH: 142px; HEIGHT: 20px" readOnly type="text"
											size="18" name="Text8" runat="server" Height="20px" Width="147px"></TD>
									<TD>Redemption Date</TD>
									<TD style="WIDTH: 164px"><INPUT class="InputText" id="txtRedmDate" style="WIDTH: 129px; HEIGHT: 20px" readOnly type="text"
											size="16" name="Text9" runat="server" Height="20px" Width="147px"></TD>
								</TR>
								<TR>
									<TD>Par Value</TD>
									<TD><INPUT class="InputText" id="txtParValue" style="WIDTH: 142px; HEIGHT: 20px" readOnly type="text"
											size="18" name="Text8" runat="server" Height="20px" Width="147px"></TD>
									<TD>Close Price</TD>
									<TD style="WIDTH: 164px"><INPUT class="InputText" id="txtClosePrice" style="WIDTH: 119px; HEIGHT: 20px" readOnly type="text" size="14" name="Text8" runat="server" Height="20px" Width="147px"></TD>
								</TR>
								<TR>
									<TD>Paid Up Value</TD>
									<TD><INPUT class="InputText" id="txtPaidValue" style="WIDTH: 142px; HEIGHT: 20px" readOnly type="text" size="18" name="Text8" runat="server" Height="20px" Width="147px"></TD>
									<TD>Close Date</TD>
									<TD style="WIDTH: 164px"><INPUT class="InputText" id="txtCloseDate" style="WIDTH: 132px; HEIGHT: 20px" readOnly type="text" size="16" name="Text9" runat="server" Height="20px" Width="147px"></TD>
								</TR>
								<TR>
									<TD>Suspended</TD>
									<TD><INPUT class="InputText" id="txtSuspended" style="WIDTH: 174px; HEIGHT: 20px" readOnly type="text" size="23" name="Text9" runat="server" Height="20px" Width="147px"></TD>
									<TD>Conversion Date</TD>
									<TD style="WIDTH: 164px"><INPUT class="InputText" id="txtConversionDate" style="WIDTH: 132px; HEIGHT: 20px" readOnly type="text" size="16" name="Text11" runat="server" Height="20px" Width="147px"></TD>
								</TR>
								<TR>
									<TD>Issue Date</TD>
									<TD><INPUT class="InputText" id="txtIssueDate" style="WIDTH: 174px; HEIGHT: 20px" readOnly type="text" size="23" name="Text10" runat="server" Height="20px" Width="147px"></TD>
									<TD>Money Date</TD>
									<TD style="WIDTH: 164px"><INPUT class="InputText" id="txtMoneyDate" style="WIDTH: 132px; HEIGHT: 20px" readOnly type="text" size="16" name="Text9" runat="server" Height="20px" Width="147px"></TD>
								</TR>
							</TABLE>
							<table id="tblContactDtls" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px; DISPLAY: none; BORDER-LEFT: 1px solid; BORDER-BOTTOM: 1px solid"
								width="100%" bordercolor="#003366">
								<tr>
									<td>Person's Name</td>
									<td colSpan="3"><INPUT class="InputText" id="txtContactPersonName" style="WIDTH: 396px; HEIGHT: 20px" readOnly type="text" size="60" name="Text12" runat="server" Height="20px" Width="147px"></td>
								</tr>
								<tr>
									<td>Designation</td>
									<td><INPUT class="InputText" id="txtContactDesignation" style="WIDTH: 274px; HEIGHT: 20px"
											readOnly type="text" size="40" name="Text12" runat="server" Height="20px" Width="147px"></td>
									<td></td>
									<td></td>
								</tr>
								<tr>
									<td>Address</td>
									<td><INPUT class="InputText" id="txtContactAddress" style="WIDTH: 274px; HEIGHT: 20px" readOnly type="text" size="40" name="Text12" runat="server" Height="20px" Width="147px"></td>
									<td>Phone</td>
									<td><INPUT class="InputText" id="txtContactPhone" style="WIDTH: 142px; HEIGHT: 20px" readOnly type="text" size="18" name="Text8" runat="server" Height="20px" Width="147px"></td>
								</tr>
								<tr>
									<td></td>
									<td><INPUT class="InputText" id="txtContactAddress1" style="WIDTH: 274px; HEIGHT: 20px" readOnly type="text" size="40" name="Text12" runat="server" Height="20px" Width="147px"></td>
									<td></td>
									<td><INPUT class="InputText" id="txtContactPhone1" style="WIDTH: 142px; HEIGHT: 20px" readOnly type="text" size="18" name="Text8" runat="server" Height="20px" Width="147px"></td>
								</tr>
								<tr>
									<td></td>
									<td><INPUT class="InputText" id="txtContactAddress2" style="WIDTH: 274px; HEIGHT: 20px" readOnly type="text" size="40" name="Text12" runat="server" Height="20px" Width="147px"></td>
									<td>Fax</td>
									<td><INPUT class="InputText" id="txtContactFax" style="WIDTH: 142px; HEIGHT: 20px" readOnly type="text" size="18" name="Text8" runat="server" Height="20px" Width="147px"></td>
								</tr>
								<tr>
									<td style="HEIGHT: 24px"></td>
									<td style="HEIGHT: 24px"><INPUT class="InputText" id="txtContactCity" style="WIDTH: 274px; HEIGHT: 20px" readOnly type="text" size="40" name="Text12" runat="server" Height="20px" Width="147px"></td>
									<td style="HEIGHT: 24px"></td>
									<td style="HEIGHT: 24px"></td>
								</tr>
								<tr>
									<td></td>
									<td><INPUT class="InputText" id="txtContactState" style="WIDTH: 274px; HEIGHT: 20px" readOnly type="text" size="40" name="Text12" runat="server" Height="20px" Width="147px"></td>
									<td></td>
									<td></td>
								</tr>
								<tr>
									<td></td>
									<td><INPUT class="InputText" id="txtContactPin" style="WIDTH: 89px; HEIGHT: 20px" readOnly type="text" size="9" name="Text12" runat="server" Height="20px" Width="147px"></td>
									<td></td>
									<td></td>
								</tr>
								<tr>
									<td>Email</td>
									<td><INPUT class="InputText" id="txtContactEmail" style="WIDTH: 274px; HEIGHT: 20px" readOnly type="text" size="40" name="Text12" runat="server" Height="20px" Width="147px"></td>
									<td></td>
									<td></td>
								</tr>
								<tr>
									<td></td>
									<td></td>
									<td></td>
									<td></td>
								</tr>
							</table>
							<table id="tblRtaDtls" width="100%" bordercolor="#003366" runat="server" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px; DISPLAY: none; BORDER-LEFT: 1px solid; BORDER-BOTTOM: 1px solid">
								<TR>
									<TD style="WIDTH: 134px">RTA Id</TD>
									<TD colSpan="3"><INPUT class="InputText" id="txtRtaId" style="WIDTH: 142px; HEIGHT: 20px" readOnly type="text"
											size="18" name="Text8" runat="server" Height="20px" Width="147px"></TD>
								</TR>
								<tr>
									<td style="WIDTH: 134px">First Name</td>
									<td colSpan="3"><INPUT class="InputText" id="txtRta_Fname" style="WIDTH: 396px; HEIGHT: 20px" type="text"
											size="60" name="Text12" runat="server" Height="20px" Width="147px" maxLength="100"></td>
								</tr>
								<TR>
									<TD style="WIDTH: 134px">Registration Date From</TD>
									<TD><INPUT class="InputText" id="txtRta_Sname" style="WIDTH: 144px; HEIGHT: 20px" type="text"
											size="18" name="Text12" runat="server" Height="20px" Width="147px" maxLength="20"></TD>
									<TD style="WIDTH: 25px">Phone</TD>
									<TD><INPUT class="InputText" id="txtRta_Phone" style="WIDTH: 142px; HEIGHT: 20px" type="text"
											size="18" name="Text8" runat="server" Height="20px" Width="147px" maxLength="17"></TD>
								</TR>
								<TR>
									<TD style="WIDTH: 134px">Registration Date To</TD>
									<TD><INPUT class="InputText" id="txtRta_Tname" style="WIDTH: 144px; HEIGHT: 20px" type="text"
											size="18" name="Text12" runat="server" Height="20px" Width="147px" maxLength="20"></TD>
									<TD style="WIDTH: 25px"></TD>
									<TD><INPUT class="InputText" id="txtRta_Phone1" style="WIDTH: 142px; HEIGHT: 20px" type="text"
											size="18" name="Text8" runat="server" Height="20px" Width="147px" maxLength="17"></TD>
								</TR>
								<tr>
									<td style="WIDTH: 134px">Address</td>
									<td><INPUT class="InputText" id="txtRta_Address" style="WIDTH: 274px; HEIGHT: 20px" type="text"
											size="40" name="Text12" runat="server" Height="20px" Width="147px" maxLength="30"></td>
									<td style="WIDTH: 25px">Fax</td>
									<td><INPUT class="InputText" id="txtRta_Fax" style="WIDTH: 142px; HEIGHT: 20px" type="text"
											size="18" name="Text8" runat="server" Height="20px" Width="147px" maxLength="17"></td>
								</tr>
								<tr>
									<td style="WIDTH: 134px"></td>
									<td><INPUT class="InputText" id="txtRta_Address1" style="WIDTH: 274px; HEIGHT: 20px" type="text"
											size="40" name="Text12" runat="server" Height="20px" Width="147px" maxLength="30"></td>
									<td style="WIDTH: 25px">Status</td>
									<td><INPUT class="InputText" id="txtRta_Status" style="WIDTH: 108px; HEIGHT: 20px" readOnly type="text" size="12" name="Text8" runat="server" Height="20px" Width="147px"></td>
								</tr>
								<tr>
									<td style="WIDTH: 134px"></td>
									<td><INPUT class="InputText" id="txtRta_Address2" style="WIDTH: 274px; HEIGHT: 20px" type="text"
											size="40" name="Text12" runat="server" Height="20px" Width="147px" maxLength="30"></td>
									<td style="WIDTH: 25px"></td>
									<td></td>
								</tr>
								<tr>
									<td style="WIDTH: 134px"></td>
									<td><INPUT class="InputText" id="txtRta_City" style="WIDTH: 274px; HEIGHT: 20px" type="text"
											size="40" name="Text12" runat="server" Height="20px" Width="147px" maxLength="25"></td>
									<td style="WIDTH: 25px"></td>
									<td></td>
								</tr>
								<tr>
									<td style="WIDTH: 134px"></td>
									<td><INPUT class="InputText" id="txtRta_State" style="WIDTH: 274px; HEIGHT: 20px" type="text"
											size="40" name="Text12" runat="server" Height="20px" Width="147px" maxLength="25"></td>
									<td style="WIDTH: 25px"></td>
									<td></td>
								</tr>
								<tr>
									<td style="WIDTH: 134px"></td>
									<td><INPUT class="InputText" id="txtRta_Pin" style="WIDTH: 89px; HEIGHT: 20px" type="text"
											size="9" name="Text12" runat="server" Height="20px" Width="147px" maxLength="10"></td>
									<td style="WIDTH: 25px"></td>
									<td></td>
								</tr>
								<tr>
									<td style="WIDTH: 134px">Email</td>
									<td><INPUT class="InputText" id="txtRta_Email" style="WIDTH: 274px; HEIGHT: 20px" type="text"
											size="40" name="Text12" runat="server" Height="20px" Width="147px" maxLength="70"></td>
									<td style="WIDTH: 35px"></td>
									<td align="right"><INPUT class="InputButton" id="cmdUpdateRTA" style="WIDTH: 82px; HEIGHT: 21px" accessKey="b"
											onclick="cmdBack_onclick()" type="submit" value="Update" name="cmdUpdateRTA" runat="server"></td>
								</tr>
								<tr>
									<td style="WIDTH: 134px"></td>
									<td></td>
									<td style="WIDTH: 35px"></td>
									<td></td>
								</tr>
							</table>
							<TABLE id="tblIssuer" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px; DISPLAY: none; BORDER-LEFT: 1px solid; BORDER-BOTTOM: 1px solid"
								cellSpacing="0" cellPadding="0" width="100%" bordercolor="#003366">
								<TR>
									<TD>Isser Id</TD>
									<TD colSpan="3"><INPUT class="InputText" id="txtIssuerCode" style="WIDTH: 109px; HEIGHT: 20px" readOnly type="text" size="12" name="Text8" runat="server" Height="20px" Width="147px"></TD>
								</TR>
								<tr>
									<td>Name</td>
									<td colSpan="3"><INPUT class="InputText" id="txtIssuerName" style="WIDTH: 396px; HEIGHT: 20px" readOnly type="text" size="60" name="Text12" runat="server" Height="20px" Width="147px"></td>
								</tr>
								<tr>
									<td>Address</td>
									<td><INPUT class="InputText" id="txtIssuerAddress" style="WIDTH: 274px; HEIGHT: 20px" readOnly type="text" size="40" name="Text12" runat="server" Height="20px" Width="147px"></td>
									<td>Phone</td>
									<td><INPUT class="InputText" id="txtIssuerPhone" style="WIDTH: 142px; HEIGHT: 20px" readOnly type="text" size="18" name="Text8" runat="server" Height="20px" Width="147px"></td>
								</tr>
								<tr>
									<td></td>
									<td><INPUT class="InputText" id="txtIssuerAddress1" style="WIDTH: 274px; HEIGHT: 20px" readOnly type="text" size="40" name="Text12" runat="server" Height="20px" Width="147px"></td>
									<td></td>
									<td><INPUT class="InputText" id="txtIssuerPhone1" style="WIDTH: 142px; HEIGHT: 20px" readOnly type="text" size="18" name="Text8" runat="server" Height="20px" Width="147px"></td>
								</tr>
								<tr>
									<td></td>
									<td><INPUT class="InputText" id="txtIssuerAddress2" style="WIDTH: 274px; HEIGHT: 20px" readOnly type="text" size="40" name="Text12" runat="server" Height="20px" Width="147px"></td>
									<td>Fax</td>
									<td><INPUT class="InputText" id="txtIssuerFax" style="WIDTH: 142px; HEIGHT: 20px" readOnly type="text" size="18" name="Text8" runat="server" Height="20px" Width="147px"></td>
								</tr>
								<tr>
									<td></td>
									<td><INPUT class="InputText" id="txtIssuerCity" style="WIDTH: 274px; HEIGHT: 20px" readOnly type="text" size="40" name="Text12" runat="server" Height="20px" Width="147px"></td>
									<td></td>
									<td></td>
								</tr>
								<tr>
									<td></td>
									<td><INPUT class="InputText" id="txtIssuerState" style="WIDTH: 274px; HEIGHT: 20px" readOnly type="text" size="40" name="Text12" runat="server" Height="20px" Width="147px"></td>
									<td></td>
									<td></td>
								</tr>
								<tr>
									<td></td>
									<td><INPUT class="InputText" id="txtIssuerPin" style="WIDTH: 89px; HEIGHT: 20px" readOnly type="text"
											size="9" name="Text12" runat="server" Height="20px" Width="147px"></td>
									<td></td>
									<td></td>
								</tr>
								<tr>
									<td>Email</td>
									<td><INPUT class="InputText" id="txtIssuer_Email" style="WIDTH: 274px; HEIGHT: 20px" readOnly type="text" size="40" name="Text12" runat="server" Height="20px" Width="147px"></td>
									<td></td>
									<td></td>
								</tr>
								<tr>
									<td></td>
									<td></td>
									<td></td>
									<td></td>
								</tr>
							</TABLE>
							<TABLE id="Table3" cellSpacing="0" cellPadding="0" width="100%" border="0">
								<TR>
									<TD class="clsTab" align="right"><INPUT class="InputButton" id="cmdBack" style="WIDTH: 82px; HEIGHT: 21px" onclick="cmdBack_onclick()"
											type="button" value="Back" name="cmdBack" accessKey="b"><INPUT class="InputButton" id="cmdViewHistory" style="WIDTH: 82px; HEIGHT: 21px" accessKey="V"
											onclick="ViewCompanyHistory();" type="button" value="View History" name="cmdViewHistory" runat="server"></TD>
								</TR>
							</TABLE>
						</TD>
					</TR>
					<TR style="DISPLAY: none">
						<TD vAlign="top" align="right"><INPUT type="hidden" id="hdnCurrCompanyName" size="1" name="hdnCurrCompanyName"></TD>
					</TR>
					<TR style="DISPLAY: none">
						<TD vAlign="top"></TD>
					</TR>
				</TABLE>
			</form>
		</DIV>
	</body>
</HTML>
