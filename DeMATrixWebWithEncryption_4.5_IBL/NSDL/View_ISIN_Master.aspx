<%@ Page language="c#" Codebehind="View_ISIN_Master.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.View_ISIN_Master" %>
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
		
		function cmdClear_onclick()
		{	
			document.all("txtSearchIsinNo").value = "";
			document.all("txtSearchCompanyCode").value = "";
			document.all("txtSearchIsinShortName").value = "";
			document.all("lstISINStatus").selectedIndex  =  0;
			document.all("txtSearchCompanyName").value =  "";
			document.all("txtOldCompanyName").value =  "";
			document.all("lstISINStatus").selectedIndex =  0;
		}

		function ViewOldComapanyNames()
		{
			var retVal; 
			var oArg = new Object();
		   oArg.ISIN = document.all("txtisin").value;
		   oArg.Name = document.all("txtIssuerName").value;
		   retVal = window.showModalDialog("frameviewOldCompanyNames.htm",oArg);		
		}
	/*	
	function ViewOldComapanyNames()
	{
	 var retVal ;
	 var oArg = new Object();
	 oArg.ISIN = document.all("txtisin").value;
	 retVal = window.showModalDialog() 
	
	}
	*/
	
		function validate()
		{		
			var FromDate = document.all("txtStartDate").value;
			var ToDate = document.all("txtEndDate").value;		
		
			if(!ValidateDate(FromDate)&& FromDate!="dd/mm/yyyy")
			{
				alert("Invalid Serach Filter From Date");				
				return false ; 				
			}
			
			if(!ValidateDate(ToDate) && ToDate != "dd/mm/yyyy" )
			{
				alert ("Invalid Serach Filter To Date");			
				return false ;
			}		
			
			if((isDate(FromDate,'dd/mm/yyyy')) && isDate(ToDate,'dd/mm/yyyy'))		
			{
				if(!compareDates(FromDate,ToDate))
				{
				alert( "To Date Must be Greater than From Date");			
				return false 
				}
			}
			return true ;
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
			document.all("txtStartDate").value = "dd/mm/yyyy" ;
			document.all("txtEndDate").value = "dd/mm/yyyy" ;
			}
			}
			else
			{
			document.all("txtStartDate").readOnly = true;
			document.all("txtEndDate").readOnly = true;
			document.all("txtStartDate").value = "dd/mm/yyyy" ;
			document.all("txtEndDate").value = "dd/mm/yyyy" ;
			}
		}
		
	function addhandlers(f)
	{
      for(var i = 0; i < f.length; i++){
       var e = f[i];             
		//txtSearchCompanyCode		
		//txtSearchCompanyName                     
		
        // Dates        
        if (e.name == "txtStartDate" ||
            e.name == "txtEndDate" || e.name == "txtCommensementDate" )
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
			else if (e.name == "txtAreaPrevNames" )
			{        
				e.onkeypress = new Function ("eventHandler('STRING')") ;	
			}    			
		}  
		 return true ;
	}
	function bodyOnload()
	{
	InitializeMenuArea();
	addhandlers(document.all)
	if (document.all("chkBookCloser").checked  )
			{
				document.all("txtEndDate").readOnly  = false ;								
				document.all("txtStartDate").readOnly = false ;											
			}
	
	}
		</script>
</HEAD>
	<body onload="bodyOnload()">
		<DIV style="Z-INDEX: 1; LEFT: 50px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 5px">
			<form id="View_ISIN_Master" method="post" runat="server">
				<TABLE id="MainPanel" cellSpacing="1" cellPadding="1" width="100%" border="0">
					<TR>
						<TD vAlign="top"><asp:label id="lblTitle" runat="server" CssClass="pageTitle" Width="328px">ISIN Master</asp:label></TD>
					</TR>
					<TR>
						<TD><asp:label id="lblMessage" runat="server" CssClass="clsMsg" Width="464px" ForeColor="Red"></asp:label></TD>
					</TR>
					<TR id="RowHelpList" runat="server">
						<TD vAlign="top" width="30%">
							<TABLE id="Table1" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; BORDER-BOTTOM: 1px solid"
								cellSpacing="0" cellPadding="0" width="100%" border="0">
								<TR>
									<TD style="HEIGHT: 21px">ISIN No.</TD>
									<TD style="HEIGHT: 21px"><input class="InputText" id="txtSearchIsinNo" style="HEIGHT: 20px" type="text" maxLength="12"
											name="txtSearchIsinNo" runat="server" Width="138px" Height="20px">
									</TD>
									<TD style="HEIGHT: 21px">ISIN Short Name</TD>
									<TD style="WIDTH: 149px; HEIGHT: 21px"><INPUT class="InputText" id="txtSearchIsinShortName" style="WIDTH: 163px; HEIGHT: 20px"
											type="text" maxLength="30" size="21" name="txtSearchIsinShortName" runat="server" Width="147px" Height="20px"></TD>
									<TD style="HEIGHT: 21px">Status
										<SELECT id="lstISINStatus" style="WIDTH: 118px" tabIndex="12" name="lstISINStatus" runat="server">
											<OPTION value="" selected></OPTION>
										</SELECT></TD>
								</TR>
								<TR>
									<TD style="HEIGHT: 21px">Company Code</TD>
									<TD style="HEIGHT: 21px"><INPUT class="InputText" id="txtSearchCompanyCode" style="HEIGHT: 20px" type="text" maxLength="8"
											name="txtSearchCompanyCode" runat="server" Width="141px" Height="20px"></TD>
									<TD style="HEIGHT: 21px">Company Name</TD>
									<TD style="WIDTH: 149px; HEIGHT: 21px"><INPUT class="InputText" id="txtSearchCompanyName" style="WIDTH: 164px; HEIGHT: 20px" type="text"
											maxLength="50" size="22" name="txtSearchCompanyName" runat="server" Width="151px" Height="20px"></TD>
									<TD style="HEIGHT: 21px" align="left"></TD>
								</TR>
								<TR>
									<TD>Security Type Code</TD>
									<TD><SELECT id="lstSecurityTypeCode" style="WIDTH: 136px" name="lstSecurityTypeCode" runat="server">
											<OPTION selected>ALL</OPTION>
										</SELECT></TD>
									<TD>Old Company Name</TD>
									<TD><input class="InputText" id="txtOldCompanyName" style="WIDTH: 164px; HEIGHT: 20px" type="text"
											size="22" name="txtOldCompanyName" runat="server" maxLength="100"></TD>
									<TD align="right"><INPUT class="InputButton" id="cmdSearchIsin" style="WIDTH: 80px; HEIGHT: 20px" accessKey="e"
											type="submit" value="Search" name="cmdSearchIsin" runat="server">&nbsp;<INPUT class="inputButton" id="cmdClear" style="WIDTH: 85px; HEIGHT: 20px" accessKey="c"
											onclick="cmdClear_onclick()" type="button" value="Clear" name="cmdClear" CssClass="inputButton" Width="90px" Height="20px" Text="Clear"></TD>
								</TR>
							</TABLE>
							<TABLE id="Table2" style="BORDER-RIGHT: lightsteelblue 1px solid; BORDER-TOP: lightsteelblue 1px solid; BORDER-LEFT: lightsteelblue 1px solid; BORDER-BOTTOM: lightsteelblue 1px solid"
								cellSpacing="0" cellPadding="0" width="100%" border="0">
								<TR>
									<TD style="HEIGHT: 17px"><asp:button id="cmdFirst" runat="server" Width="20px" CssClass="InputButton" Height="20px" Text="<<"
											accessKey="["></asp:button>&nbsp;<asp:button id="cmdPrev" runat="server" Width="20px" CssClass="InputButton" Height="20px" Text="<"
											accessKey=","></asp:button>&nbsp;Page
										<asp:label id="currentpg" runat="server" Width="16px">1</asp:label>&nbsp;of&nbsp;
										<asp:label id="TotalPg" runat="server" Width="19px">1</asp:label><asp:button id="cmdNext" runat="server" Width="20px" CssClass="InputButton" Height="20px" Text=">"
											accessKey="."></asp:button>&nbsp;<asp:button id="cmdLast" runat="server" Width="20px" CssClass="InputButton" Height="20px" Text=">>"
											accessKey="]"></asp:button>&nbsp;</TD>
								</TR>
								<TR>
									<TD><asp:xml id="XmlISINLookup" runat="server" TransformSource="css/View_ISINMaster.xslt"></asp:xml></TD>
								</TR>
							</TABLE>
						</TD>
					</TR>
					<TR id="RowIsinDetails" style="DISPLAY: none" runat="server">
						<TD vAlign="top">
							<TABLE id="Table3" style="BORDER-RIGHT: lightsteelblue 1px solid; BORDER-TOP: lightsteelblue 1px solid; BORDER-LEFT: lightsteelblue 1px solid; BORDER-BOTTOM: lightsteelblue 1px solid"
								cellSpacing="0" cellPadding="0" width="100%">
								<TR>
									<TD width="15%" style="HEIGHT: 22px">ISIN</TD>
									<TD width="35%" colSpan="3" style="HEIGHT: 22px"><INPUT class="InputText" id="txtIsin" style="HEIGHT: 20px" readOnly type="text" size="12"
											name="Text1" runat="server" Width="147px" Height="20px">&nbsp;<INPUT class="inputtext" id="txtIssuerName" style="WIDTH: 450px; HEIGHT: 20px" type="text"
											size="69" name="txtIssuerName" runat="server" readOnly></TD>
								</TR>
								<TR>
									<TD width="25%">Short Name</TD>
									<TD width="236" style="WIDTH: 236px"><INPUT class="InputText" id="txtShortName" style="WIDTH: 174px; HEIGHT: 20px" readOnly type="text" size="23" name="Text3" runat="server" Width="147px" Height="20px"></TD>
									<TD width="25%">National Code</TD>
									<TD width="35%"><INPUT class="InputText" id="txtNationalCode" style="HEIGHT: 20px" readOnly type="text"
											size="4" name="Text2" runat="server" Width="147px" Height="20px">&nbsp;</TD>
								</TR>
								<TR>
									<TD>Security Type</TD>
									<TD style="WIDTH: 236px"><INPUT class="InputText" id="txtSecType" style="WIDTH: 174px; HEIGHT: 20px" readOnly type="text"
											size="23" name="Text4" runat="server" Width="147px" Height="20px"></TD>
									<TD>Company Code</TD>
									<TD><INPUT class="InputText" id="txtIssuerCode" style="HEIGHT: 20px" readOnly type="text" size="10"
											name="Text8" runat="server" Width="147px" Height="20px"></TD>
								</TR>
								<TR>
									<TD>Face Value</TD>
									<TD style="WIDTH: 236px"><INPUT class="InputText" id="txtFaceValue" style="WIDTH: 142px; HEIGHT: 20px" readOnly type="text" size="18" name="Text6" runat="server" Width="147px" Height="20px"></TD>
									<TD>Decimals Allowed
									</TD>
									<TD><INPUT id="chkDecimals" disabled type="checkbox"></TD>
								</TR>
								<TR>
									<TD>Redeemed/ Converted Amt</TD>
									<TD style="WIDTH: 236px"><INPUT class="InputText" id="txtRedmAmt" style="WIDTH: 142px; HEIGHT: 20px" readOnly type="text"
											size="18" name="Text8" runat="server" Width="147px" Height="20px"></TD>
									<TD>Booking Basis</TD>
									<TD><INPUT class="InputText" id="txtBookingBasis" style="WIDTH: 118px; HEIGHT: 20px" readOnly type="text" size="14" name="Text7" runat="server" Width="147px" Height="20px"></TD>
								</TR>
								<TR>
									<TD>Issue Date</TD>
									<TD style="WIDTH: 236px"><INPUT class="InputText" id="txtIssueDate" style="WIDTH: 174px; HEIGHT: 20px" readOnly type="text" size="23" name="Text10" runat="server" Width="147px" Height="20px"></TD>
									<TD>Redeemed/Maturity Date</TD>
									<TD><INPUT class="InputText" id="txtRedmDate" style="WIDTH: 174px; HEIGHT: 20px" readOnly type="text"
											size="23" name="Text9" runat="server" Width="147px" Height="20px"></TD>
								</TR>
								<TR>
									<TD>Security Status</TD>
									<TD style="WIDTH: 236px"><INPUT class="InputText" id="txtSecStatus" style="WIDTH: 174px; HEIGHT: 20px" readOnly type="text" size="23" name="Text12" runat="server" Width="147px" Height="20px"></TD>
									<TD>Conversion Date</TD>
									<TD><INPUT class="InputText" id="txtConversionDate" style="WIDTH: 174px; HEIGHT: 20px" readOnly type="text" size="23" name="Text11" runat="server" Width="147px" Height="20px"></TD>
								</TR>
								<TR>
									<TD></TD>
									<TD style="WIDTH: 236px">
										<INPUT id="chkDemat" type="checkbox" CHECKED name="chkDemat" runat="server">Compulsory 
										Demat</TD>
									<TD>Status Change
										<BR>
										Reason</TD>
									<TD><INPUT class="InputText" id="txtStatusChangeReson" style="WIDTH: 174px; HEIGHT: 20px" readOnly type="text" size="23" name="Text14" runat="server" Width="147px" Height="20px"></TD>
								</TR>
								<TR style="BORDER-TOP: 1px solid">
									<TD></TD>
									<TD align="left" style="WIDTH: 236px">
										<P>
											<INPUT id="chkClosed" type="checkbox" name="chkClosed" runat="server">Closed<BR>
											<INPUT id="chkCustody" type="checkbox" name="chkCustody" runat="server">One 
											time custody</P>
									</TD>
									<TD>Previous Names</TD>
									<TD><TEXTAREA id="txtAreaPrevNames" style="WIDTH: 174px; HEIGHT: 32px" name="TEXTAREA2" rows="2"
											cols="19" runat="server" readOnly></TEXTAREA></TD>
								</TR>
								<TR style="BORDER-TOP: 1px solid">
									<TD></TD>
									<TD style="WIDTH: 236px">
										<INPUT id="chkBookCloser" onclick="chkBookCloser_onclick();" type="checkbox" name="chkBookCloser"
											runat="server">Book Closer
									</TD>
									<TD>Book Start Date</TD>
									<TD><INPUT class="InputText" id="txtStartDate" style="WIDTH: 86px; HEIGHT: 20px" readOnly type="text"
											maxLength="10" size="9" value="dd/mm/yyyy" name="Text9" runat="server" Width="147px"
											Height="20px"></TD>
									
									
								</TR>
								<TR>
									<TD></TD>
									<TD style="WIDTH: 236px"><INPUT id="chkMostPendingISIN" onclick="chkBookCloser_onclick();" type="checkbox" name="chkMostPendingISIN"
											runat="server" value="">Most Pending ISIN for Demat</TD>
											
									<TD>Book End Date</TD>
									<TD><INPUT class="InputText" id="txtEndDate" style="WIDTH: 87px; HEIGHT: 20px" readOnly type="text"
											maxLength="10" size="9" value="dd/mm/yyyy" name="Text9" runat="server" Width="147px"
											Height="20px">&nbsp;</TD>
								</TR>
								<TR>
									<TD style="HEIGHT: 20px"></TD>
									<TD style="WIDTH: 236px; HEIGHT: 20px">
									</TD>
									
									
									<TD style="HEIGHT: 20px">IPO Commencement Date</TD>
									<TD style="HEIGHT: 20px"><INPUT class="InputText" id="txtCommensementDate" style="WIDTH: 87px; HEIGHT: 20px" type="text"
											maxLength="10" size="9" value="dd/mm/yyyy" name="txtCommensementDate" runat="server" Width="147px" Height="20px"></TD>		
									
									
									
								</TR>
								<TR>
									<TD>Share Registrar Code</TD>
									<TD style="WIDTH: 236px"><INPUT class="InputText" id="txtRegistrarCode" style="HEIGHT: 20px" readOnly type="text"
											size="10" name="Text8" runat="server" Width="147px" Height="20px"></TD>
									
								<TD>Share Registrar Name</TD>
									<TD><TEXTAREA id="txtRegistrarName" style="WIDTH: 182px; HEIGHT: 32px" name="txtRegistrarName" rows="2"
											readOnly cols="20" runat="server"></TEXTAREA></TD>
									
									
								</TR>
								
								<TR>
									<TD colspan ="2">Address of Business Participant <br>
									(Note : This address is not for Demat correspondence)</TD>
									
									<TD colspan="2" align="right">
									<INPUT id="hdnLastModifiedOn" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1"
											name="hdnLastModifiedOn" runat="server"> <INPUT class="InputButton" id="cmdBack" style="WIDTH: 80px; HEIGHT: 20px" onclick="cmdBack_onclick()"
											type="button" value="Back" accessKey="b"> <INPUT class="InputButton" id="cmdUpdate" onclick="return validate();" style="WIDTH: 80px; HEIGHT: 20px"
											type="submit" value="Update" name="cmdUpdate" runat="server" accessKey="u">&nbsp;<INPUT class="InputButton" id="cmdViewCompanyHistory" style="WIDTH: 80px; HEIGHT: 20px"
											onclick="ViewOldComapanyNames();" accessKey="H" type="button" value="View History" name="cmdViewCompanyHistory">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</TD>			
								
								</TR>
								<TR>
									<TD style="HEIGHT: 18px">Address 1 
									
									
									</TD>
									<TD colspan ="3" style="WIDTH: 236px; HEIGHT: 18px"><INPUT class="InputText" id="txtAddress1" style="WIDTH: 235px; HEIGHT: 20px" readOnly type="text"
											maxLength="8" size="33" name="txtAddress1" runat="server" Width="138px" Height="20px"></TD>
								</TR>	
								
								<TR>
									<TD>Address 2</TD>
									<TD style="WIDTH: 236px"><INPUT class="InputText" id="txtAddress2" style="WIDTH: 235px; HEIGHT: 20px" readOnly type="text"
											maxLength="8" size="30" name="Text1" runat="server" Width="138px" Height="20px"></TD>
									<TD></TD>
									<TD></TD>
								</TR>
								<TR>
									<TD>Address 3</TD>
									<TD style="WIDTH: 236px"><INPUT class="InputText" id="txtAddress3" style="WIDTH: 235px; HEIGHT: 20px" readOnly type="text"
											maxLength="8" size="38" name="Text1" runat="server" Width="138px" Height="20px"></TD>
									<TD></TD>
									<TD></TD>
								</TR>
								<TR>
									<TD style="HEIGHT: 21px">Pin Code</TD>
									<TD style="WIDTH: 236px; HEIGHT: 21px"><INPUT class="InputText" id="txtPin" style="WIDTH: 144px; HEIGHT: 20px" readOnly type="text"
											maxLength="8" size="18" name="Text1" runat="server" Width="138px" Height="20px"></TD>
									<TD style="HEIGHT: 21px"></TD>
									<TD style="HEIGHT: 21px"></TD>
								</TR>
								<TR>
									<TD>Phone No.</TD>
									<TD style="WIDTH: 236px"><INPUT class="InputText" id="txtPhone" style="WIDTH: 235px; HEIGHT: 20px" readOnly type="text"
											maxLength="8" size="32" name="Text1" runat="server" Width="138px" Height="20px"></TD>
									<TD></TD>
									<TD></TD>
								</TR>
								<TR>
									<TD>Fax</TD>
									<TD style="WIDTH: 236px"><INPUT class="InputText" id="txtFax" style="WIDTH: 235px; HEIGHT: 20px" readOnly type="text"
											maxLength="8" size="38" name="Text1" runat="server" Width="138px" Height="20px"></TD>
									<TD></TD>
									<TD></TD>
								</TR>
							</TABLE>
						</TD>
					</TR>
				</TABLE>
			</form>
		</DIV>
	</body>
</HTML>
