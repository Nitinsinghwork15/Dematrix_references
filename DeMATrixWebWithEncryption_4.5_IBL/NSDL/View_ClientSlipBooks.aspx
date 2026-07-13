<%@ Page language="c#" Codebehind="View_ClientSlipBooks.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.View_ClientSlipBooks" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
  <HEAD>
		<title>Authorize Slip Books Issued To Clients</title>
<meta name=GENERATOR content="Microsoft Visual Studio 7.0">
<meta name=CODE_LANGUAGE content=C#>
<meta name=vs_defaultClientScript content=JavaScript>
<meta name=vs_targetSchema content=http://schemas.microsoft.com/intellisense/ie5><LINK rel=stylesheet type=text/css href="css/eDPBOSS.css" ><LINK rel=stylesheet type=text/css href="css/menu.css" ><LINK rel=stylesheet type=text/css href="css/tabsheet.css" >
<SCRIPT language=Javascript src="scripts/util.js"></SCRIPT>

<SCRIPT language=Javascript src="../core/scripts/menu.js"></SCRIPT>

<SCRIPT language=Javascript src="../core/scripts/util.js"></SCRIPT>

<SCRIPT language=Javascript src="../core/scripts/maskcontrols.js"></SCRIPT>

<script>
		function cmdSearchClients_OnClick()
		{ 
		var oArg = new Object();
		oArg.AcctType = "All" ;
		var retVal; 
		retVal = window.showModalDialog("FrameBOClientHelpList.htm",oArg); 
			if(retVal != null)
			{
			document.all("txtClientId").value=retVal.ClientId;
			}
		} 
		
		// added by jigar on 13-dec-2005
		function getSignatureClientId()
		{
			return document.all("txtViewClientId").value;
		}
		//end	
		function ClearFilter()
		{
			document.all("txtSearchSeries").value="*";
			document.all("txtsearchFromSlip").value="";
			document.all("txtSearchToSlip").value="";
			document.all("txtLocationId").value="";
			document.all("txtUserId").value="";
			document.all("txtClientId").value="";
			document.all("txtFromDate").value="dd/mm/yyyy";
			document.all("txtToDate").value="dd/mm/yyyy";
			document.all("txtBranch").value="";
			document.all("ddlInstType").selectedIndex=0;
			document.all("divErrors").style.display="none";
			document.all("s1").innerText="";
			document.all("ddlStatus").value = "0";
		}

function cmdSearchLocations_onclick()
{
	var sUserId;
	var retVal;
	retVal = window.showModalDialog("../Core/frameLocationHelpList.htm"); 
	
	if(retVal == null)
		return;
	
	document.all("txtLocationId").value=retVal.LocationId;
}

function cmdSearchBranch_onclick()
	{
		var oArg = null;
		var retVal = window.showModalDialog("FrameBranchHelpList.htm",oArg);			
		if (retVal != null)
		{				
			document.all("txtBranch").value =retVal.BranchCode;
		}
	}

function cmdSearchUsers_onclick()
{
	var sUserId;
	var retVal;
	retVal = window.showModalDialog("../Core/frameUserList.htm"); 
	
	if(retVal == null)
		return;
	
	document.all("txtUserId").value=retVal.UserId;
}


function ValidateInputs()
{
var Errors ="";
var FromDate = document.all("txtFromDate").value; 
var ToDate = document.all("txtToDate").value;
var ClientID=document.all("txtClientId").value;
 			
	var FromSlip = trim(document.all("txtsearchFromSlip").value);
	var ToSlip = trim(document.all("txtSearchToSlip").value);

	if(((FromSlip.length == 0) && (ToSlip.length == 0)) &&
	((FromDate == 'dd/mm/yyyy') && (ToDate == 'dd/mm/yyyy')) &&
	(ClientID.length==0))
	Errors = Errors + "<LI> Missing Search Filter Enter Either ClientId, Date or Slip No";

	if((FromSlip.length != 0) && (ToSlip.length == 0))
	Errors = Errors + "<LI> Missing Search Filter To Slip No";

	if((FromSlip.length == 0) && (ToSlip.length != 0))
	Errors = Errors + "<LI> Missing Search Filter From Slip No";

	
	if((FromDate != 'dd/mm/yyyy') && (ToDate == 'dd/mm/yyyy'))
	Errors = Errors + "<LI> Missing Search Filter To Date";

	if((FromDate == 'dd/mm/yyyy') && (ToDate != 'dd/mm/yyyy'))
	Errors = Errors + "<LI> Missing Search Filter From Date ";
	
	if(!ValidateDate(FromDate))
		Errors = Errors + "<LI> Invalid Serach Filter From Date";
			
	if(!ValidateDate(ToDate))
		Errors = Errors + "<LI> Invalid Serach Filter To Date";	
	
	if(FromDate != 'dd/mm/yyyy' && ToDate != 'dd/mm/yyyy')	
	{
		if(!compareDates(FromDate,ToDate))
		Errors = Errors + "<LI> To Date Must be Greater than From Date";
	}	
	
	if(Errors != "")
	{
		ShowErros(Errors);
		return false;
	}
	else
	{
	HideErrors();
	return true;
	}
}

function ShowErros(sErrors)
	{
		document.all("divErrors").innerHTML =  sErrors;
		document.all("divErrors").style.display="block";
		document.all("divErrors").style.visibility="visible";
		
		document.all("DivToggleErros").style.display="block";
		document.all("DivToggleErros").style.visibility="visible";
	}

function HideErrors()
{

		if(document.all("divErrors").style.display=="block")
		{
		document.all("divErrors").style.display="none";
		document.all("divErrors").style.visibility="hidden";
		document.all("s1").innerText="Show Errors";
		
		}
		else
		{
		document.all("divErrors").style.display="block";
		document.all("divErrors").style.visibility="visible";
		document.all("s1").innerText="Hide Errors";
		}
	}


function addhandlers(f)
{
document.all("ddlInstType").focus();
      for(var i = 0; i < f.length; i++){
         var e = f[i];      
         
       // numbers  
        if (e.name == "txtsearchFromSlip" ||
			e.name == "txtSearchToSlip" 
			)
        {        
			e.onkeypress = new Function ("eventHandler('NUMBER')") ;	
        }

        else if (e.name == "txtSearchSeries" ||
				 e.name == "txtLocationId" ||
				 e.name == "txtBranch" ||
				 e.name == "txtUserId" 	)
        {        
			e.onkeypress = new Function ("eventHandler('FILTER')") ;	
        }
		else if (e.name == "txtClientId" )
        {        
			e.onkeypress = new Function ("eventHandler('NUMBER_FILTER')") ;	
        }
        else if (e.name == "txtFromDate" ||
					e.name == "txtToDate")
		{        
			e.onkeydown = new Function("date_onkeydown();");			
		}         
			
		}      
		 return true ;
}

		</script>
</HEAD>
<body language=javascript onload=InitializeMenuArea();addhandlers(document.all)>
<DIV 
style="Z-INDEX: 1; POSITION: absolute; WIDTH: 95%; VISIBILITY: visible; TOP: 10px; LEFT: 50px">
<form id=View_ClientSlipBooks method=post runat="server">
<TABLE id=Table4 border=0 cellSpacing=1 cellPadding=1 width="100%">
  <TR>
    <TD><asp:label id=lblTitle runat="server" CssClass="pagetitle" Font-Bold="True" Font-Size="X-Small" Width="413px"> Client Slip Books</asp:label></TD></TR>
  <TR>
    <TD><asp:label id=lblMessage runat="server" CssClass="clsMsg" Width="365px" ForeColor="Red"></asp:label></TD></TR></TABLE>
<TABLE 
style="BORDER-BOTTOM: lightsteelblue 1px solid; BORDER-LEFT: lightsteelblue 1px solid; HEIGHT: 1px; BORDER-TOP: lightsteelblue 1px solid; BORDER-RIGHT: lightsteelblue 1px solid" 
id=pnlLocationInfo cellSpacing=1 cellPadding=1 width="100%" 
runat="server">
  <TR>
    <TD>Inst Code</TD>
    <TD><SELECT style="WIDTH: 145px" id=ddlInstType 
      name=ddlInstType runat="server"></SELECT></TD>
    <TD align=left>Slip&nbsp;Series</TD>
    <TD colSpan=3 align=left><INPUT 
      style="WIDTH: 71px; HEIGHT: 20px" id=txtSearchSeries class=InputText 
      maxLength=8 size=6 name=txtSearchSeries 
      runat="server">&nbsp;From <INPUT style="WIDTH: 110px; HEIGHT: 20px" 
      id=txtsearchFromSlip class=InputText 
      onchange="CopyTo(this.value,'txtSearchToSlip');" maxLength=16 size=12 
      name=txtsearchFromSlip runat="server"> To <INPUT 
      style="WIDTH: 110px; HEIGHT: 20px" id=txtSearchToSlip class=InputText 
      maxLength=16 size=12 name=txtSearchToSlip 
      runat="server"> </TD></TR>
  <TR>
    <TD style="HEIGHT: 21px" align=left>Client 
    Id&nbsp;&nbsp;</TD>
    <TD style="HEIGHT: 21px" align=left><asp:textbox id=txtClientId runat="server" CssClass="inputtext" Width="116px" Height="20px" MaxLength="8"></asp:textbox>&nbsp;<BUTTON 
      style="WIDTH: 20px; HEIGHT: 20px" id=cmdSearchClients class=InputButton 
      onclick=cmdSearchClients_OnClick();>...</BUTTON><font 
      color=red>*</FONT> </TD>
    <TD style="HEIGHT: 21px">Location </TD>
    <TD style="HEIGHT: 21px"><asp:textbox id=txtLocationId runat="server" CssClass="inputtext" Width="124px" Height="20px" MaxLength="20" Enabled="true"></asp:textbox>&nbsp;<BUTTON 
      style="WIDTH: 20px; HEIGHT: 20px" id=cmdSearchLocations class=InputButton 
      onclick=cmdSearchLocations_onclick(); name=cmdSaveBtn 
      runat="server">...</BUTTON></TD>
    <TD style="HEIGHT: 21px">Branch</TD>
    <TD style="HEIGHT: 21px"><INPUT 
      style="WIDTH: 123px; HEIGHT: 20px" id=txtBranch class=InputText 
      maxLength=6 size=15 name=txtLocationId 
      runat="server">&nbsp;<BUTTON style="WIDTH: 20px; HEIGHT: 20px" 
      id=cmdSearchBranches class=InputButton onclick=cmdSearchBranch_onclick(); 
      name=cmdSaveBtn runat="server">...</BUTTON></TD></TR>
  <TR>
    <TD>Date From </TD>
    <TD>
      <P><INPUT style="HEIGHT: 20px" id="txtFromDate"
      class="InputText" value="dd/mm/yyyy" maxLength="10" size="12" 
      name="txtSearchFromDate" runat="server"><font color="red" 
      >*</FONT> </P></TD>
    <TD>To</TD>
    <TD><INPUT style="HEIGHT: 20px" id="txtToDate" 
      class="InputText" value="dd/mm/yyyy" maxLength="10" size="12" name="txtToDate" 
       runat="server"><font color="red" 
      >*</FONT> <INPUT style="WIDTH: 12px; HEIGHT: 19px" 
      id=hdnUserId size=1 type=hidden name=Hidden1 
      runat="server"> </TD>
    <TD>Issued By</TD>
    <TD>
      <P align=left><INPUT 
      style="WIDTH: 110px; HEIGHT: 20px" id=txtUserId class=InputText 
      maxLength=20 size=12 name=txtSubBrokerCode 
      runat="server">&nbsp;<BUTTON style="WIDTH: 20px; HEIGHT: 20px" 
      id=txtSearchUser class=InputButton onclick=cmdSearchUsers_onclick(); 
      name=cmdSaveBtn 
      runat="server">...</BUTTON>&nbsp;&nbsp;</P></TD></TR>
  <TR>
    <TD>DPM Export Status</TD>
    <TD><SELECT style="Z-INDEX: 0; WIDTH: 145px" 
      id=ddlStatus name=ddlStatus runat="server"> <option 
        selected value=0>All</OPTION> <option 
        value=1002>Not Exported to DPM</OPTION> <option 
        value=1004>Exported to DPM</OPTION> <option 
        value=1007>Captured at DPM</OPTION> <option 
        value=1006>Rejected at DPM</OPTION></SELECT></TD>
    <TD></TD>
    <TD><asp:checkbox style="Z-INDEX: 0" id=chkMode runat="server" Font-Size="XX-Small" Width="54px" Height="20px" Text="Pending" Font-Names="Times New Roman"></asp:checkbox></TD>
    <TD></TD>
    <TD align=right><INPUT accessKey=e style="WIDTH: 80px; HEIGHT: 20px" id=cmdSearch class=InputButton onclick="return ValidateInputs();" value=Search type=submit name=cmdSearch runat="server">&nbsp; 
<INPUT accessKey=c style="WIDTH: 80px; HEIGHT: 20px" id=cmdClear class=inputbutton onclick=ClearFilter() value=Clear type=button name=cmdClear></TD></TR></TABLE>
<table width="100%">
  <tr>
    <td vAlign=top width="60%" align=left>
      <TABLE 
      style="BORDER-BOTTOM: lightsteelblue 1px solid; BORDER-LEFT: lightsteelblue 1px solid; BORDER-TOP: lightsteelblue 1px solid; BORDER-RIGHT: lightsteelblue 1px solid" 
      id=pnlAuthoClientSlipBooks cellSpacing=1 cellPadding=1 width="100%" 
       runat="server">
        <TR>
          <TD style="HEIGHT: 21px"><asp:button accessKey=[ id=cmdFirst runat="server" CssClass="InputButton" Height="20px" Text="<<"></asp:button><asp:button accessKey=, id=cmdPrev runat="server" CssClass="InputButton" Width="21px" Height="20px" Text="<"></asp:button>&nbsp; 
            page &nbsp; <asp:label id=currentpg runat="server" Width="16px">1</asp:Label>&nbsp;of&nbsp;&nbsp; 
<asp:label id=TotalPg runat="server" Width="19px">1</asp:Label>&nbsp; 
<asp:button accessKey=. id=cmdNext runat="server" CssClass="InputButton" Width="21px" Height="20px" Text=">"></asp:button><asp:button accessKey=] id=cmdLast runat="server" CssClass="InputButton" Height="20px" Text=">>"></asp:button></TD></TR>
        <TR>
          <TD><asp:xml id=xmlAuthoClientSlipBooks runat="server" TransformSource="css/InventoryClientDetails.xslt"></asp:Xml></TD></TR></TABLE></TD>
    <td vAlign=top align=left>
      <table 
      style="BORDER-BOTTOM: lightsteelblue 1px solid; BORDER-LEFT: lightsteelblue 1px solid; BORDER-TOP: lightsteelblue 1px solid; BORDER-RIGHT: lightsteelblue 1px solid" 
      border=1>
        <tr>
          <td style="HEIGHT: 16px">Instruction</TD>
          <td style="HEIGHT: 16px"><asp:textbox id=txtViewInstDesc runat="server" CssClass="inputtext" Width="197px" Height="20px" MaxLength="8" ReadOnly="True"></asp:textbox></TD></TR>
        <tr>
          <td>Client Id</TD>
          <td><asp:textbox id=txtViewClientId runat="server" CssClass="inputtext" Width="87px" Height="20px" MaxLength="8" ReadOnly="True"></asp:textbox></TD></TR>
        <TR>
          <TD>Client Name</TD>
          <TD><asp:textbox id=txtViewClientName runat="server" CssClass="inputtext" Width="196px" Height="20px" MaxLength="8" ReadOnly="True"></asp:textbox></TD></TR>
        <TR>
          <TD>From Slip</TD>
          <TD><asp:textbox id=txtViewFromSlip runat="server" CssClass="inputtext" Width="151px" Height="20px" MaxLength="8" ReadOnly="True"></asp:textbox></TD></TR>
        <tr>
          <td>To Slip</TD>
          <td><asp:textbox id=txtViewToSlip runat="server" CssClass="inputtext" Width="151px" Height="20px" MaxLength="8" ReadOnly="True"></asp:textbox></TD></TR>
        <tr>
          <td>No Of Books</TD>
          <td><asp:textbox id=txtViewNoOfBooks runat="server" CssClass="inputtext" Width="61px" Height="20px" MaxLength="8" ReadOnly="True"></asp:textbox>&nbsp;Status 
<asp:textbox id=txtViewStatus runat="server" CssClass="inputtext" Width="91px" Height="20px" MaxLength="8" ReadOnly="True"></asp:textbox></TD></TR>
		<tr>
          <td>DPM Export Status</TD>
          <td><asp:textbox id="txtDpmExportStatus" runat="server" CssClass="inputtext" Width="152px" Height="20px" MaxLength="8" ReadOnly="True"></asp:textbox></TD></TR>
        <tr>
        <tr>
          <td>Issued By On</TD>
          <td><asp:textbox id=txtViewIssuedByOn runat="server" CssClass="inputtext" Width="152px" Height="20px" MaxLength="8" ReadOnly="True"></asp:textbox></TD></TR>
        <tr>
          <td>Released By On</TD>
          <td><asp:textbox id=txtReleasedByOn runat="server" CssClass="inputtext" Width="152px" Height="20px" MaxLength="8" ReadOnly="True"></asp:textbox></TD></TR>
        <TR>
          <TD>Lost Slips</TD>
          <TD><asp:textbox id=txtLostSlipDetails runat="server" CssClass="inputtext" Width="200px" Height="64px" MaxLength="8" ReadOnly="True" TextMode="MultiLine"></asp:textbox></TD></TR></TABLE></TD></TR></TABLE></FORM><INPUT 
id=hdnHelpFileName value=..\nsdl\help\1033\Help_Slip_inventory.htm type=hidden 
name=hdnHelpFileName> </DIV>
<DIV 
style="Z-INDEX: 102; POSITION: absolute; BACKGROUND-COLOR: gainsboro; DISPLAY: none; COLOR: #ff0033; TOP: 5px; LEFT: 550px" 
id=DivToggleErros runat="server"><SPAN style="CURSOR: hand" 
id=s1 onclick=HideErrors(); runat="server"><U>Hide Errors</U></SPAN> </DIV>
<DIV 
style="Z-INDEX: 102; POSITION: absolute; BACKGROUND-COLOR: gainsboro; DISPLAY: none; COLOR: #ff0033; TOP: 18px; LEFT: 550px" 
id=divErrors runat="server"></SPAN></DIV>
	</body>
</HTML>
