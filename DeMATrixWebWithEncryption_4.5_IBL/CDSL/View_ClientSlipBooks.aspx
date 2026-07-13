<%@ Page language="c#" Codebehind="View_ClientSlipBooks.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.View_ClientSlipBooks" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>Authorize Slip Books Issued To Clients</title>
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<script>
		
	function optPOA_Click()
	{
	
		if(document.all("optPOA").checked==true)
		{	
			document.all("POAID").style.display="inline";
			document.all("CLIENTID").style.display="NONE";
			document.all("txtClientId").value="";
			document.all("txtClientId").maxLength=16;
			document.all("cmdSearchClients").disabled=false; 
			document.all("txtClientId").onkeypress = new Function ("eventHandler('SLIP')") ;	
		}
		
	}
	function optClient_Click()
	{
		if(document.all("optClient").checked==true)
		 {	
			document.all("CLIENTID").style.display="inline";
			document.all("POAID").style.display="NONE";
			document.all("txtPOAId").value="";
			document.all("txtClientId").maxLength=8;
			document.all("cmdSearchClients").disabled=false;
			document.all("txtClientId").onkeypress = new Function ("eventHandler('NUMBER')") ;	
		 } 
	}
	
function ShowPOAList()
{ 
	/*var URL="../cdsl/POAHelpList.aspx?MODE=Show";
	var retVal =window.showModalDialog(URL);
	if (retVal != null)
	{				
		document.getElementById("txtPOAId").value =retVal.SchemeCode;
	}*/
	
	var retVal; 
	retVal = window.showModalDialog("FramePOAHelpList.htm"); 
	if(retVal == null)
		{
			return;
		}	 
	document.all("txtPOAId").value=retVal.SchemeCode;
}
	
		function ClearFilter()
		{ 
			document.all("txtSearchSeries").value="*";
			document.all("txtsearchFromSlip").value="";
			document.all("txtSearchToSlip").value="";
			document.all("txtLocationId").value="";
			document.all("txtUserId").value="";
			document.all("txtClientId").value="";
			document.all("txtPOAId").value="";
			document.all("txtFromDate").value="dd/mm/yyyy";
			document.all("txtToDate").value="dd/mm/yyyy";
			document.all("txtBranch").value = "";
			document.all("ddlInstType").value = "";
            document.all("ddlStatus").value = "0";
            document.getElementById("ddlInstType").selectedIndex = 0;
            
		}
		
		function cmdSearchClients_OnClick()
		{ 
			var oArg = new Object();
			oArg.AcctType = "All" ;
			var retVal; 
			retVal = window.showModalDialog("FrameBOClientHelpList.htm",oArg); 
			if(retVal != null)
			{
			//document.all("txtClientId").value=retVal.ClientId;
			document.all("txtClientId").value=retVal.ClientId.substring(8,16);
			document.all("txtClientDPID").value=retVal.ClientId.substring(0,8);

			}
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
			
	var FromSlip = trim(document.all("txtsearchFromSlip").value);
	var ToSlip = trim(document.all("txtSearchToSlip").value);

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
function getSignatureClientId()
{
	
	return document.all("txtViewClientId").value; 
	//return document.all("txtClientDpId").value + document.all("txtClientId").value;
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

		function Addzero()
		{
			addZerosToLeft(document.all("txtClientId"));
		}

function addhandlers(f)
{
document.all("ddlInstType").focus();
      for(var i = 0; i < f.length; i++){
         var e = f[i];      
         
       // numbers  
        if (e.name == "txtsearchFromSlip" ||
			e.name == "txtSearchToSlip" ||
			e.name == "txtPOAId"
			)
        {        
			e.onkeypress = new Function ("eventHandler('NUMBER')") ;	
        }

        else if (e.name == "txtSearchSeries" ||
				 e.name == "txtLocationId" ||
				 e.name == "txtBranch" ||
				 e.name == "txtUserId" 
			)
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

function body_onLoad()
{
 optPOA_Click();
 optClient_Click();
}
		</script>
	</HEAD>
	<body language="javascript" onload="InitializeMenuArea();body_onLoad();addhandlers(document.all)">
		<DIV style="Z-INDEX: 1; POSITION: absolute; WIDTH: 95%; VISIBILITY: visible; TOP: 10px; LEFT: 50px">
			<form id="View_ClientSlipBooks" method="post" runat="server">
				<TABLE id="Table4" cellSpacing="1" cellPadding="1" width="100%" border="0">
					<TR>
						<TD><asp:label id="lblTitle" runat="server" CssClass="pagetitle" Font-Bold="True" Font-Size="X-Small"
								Width="413px"> Client Slip Books</asp:label></TD>
					</TR>
					<TR>
						<TD><asp:label id="lblMessage" runat="server" CssClass="clsMsg" Width="365px" ForeColor="Red"></asp:label></TD>
					</TR>
				</TABLE>
				<TABLE id="pnlLocationInfo" style="BORDER-BOTTOM: lightsteelblue 1px solid; BORDER-LEFT: lightsteelblue 1px solid; HEIGHT: 1px; BORDER-TOP: lightsteelblue 1px solid; BORDER-RIGHT: lightsteelblue 1px solid"
					cellSpacing="1" cellPadding="1" width="100%" runat="server">
					<TR>
						<TD style="WIDTH: 112px">Inst Code</TD>
						<TD><SELECT id="ddlInstType" style="WIDTH: 145px" name="ddlInstType" runat="server"></SELECT></TD>
						<TD style="WIDTH: 58px" align="left">Slip&nbsp;Series</TD>
						<TD align="left" colSpan="3"><INPUT class="InputText" id="txtSearchSeries" style="WIDTH: 71px; HEIGHT: 20px" maxLength="8"
								size="6" name="txtSearchSeries" runat="server">&nbsp;From <INPUT class="InputText" id="txtsearchFromSlip" style="WIDTH: 110px; HEIGHT: 20px" maxLength="16"
								size="12" name="txtsearchFromSlip" runat="server"> To <INPUT class="InputText" id="txtSearchToSlip" style="WIDTH: 110px; HEIGHT: 20px" maxLength="16"
								size="12" name="txtSearchToSlip" runat="server">
						</TD>
					</TR>
					<TR>
						<TD style="WIDTH: 112px" align="left">Location
						</TD>
						<TD style="WIDTH: 175px" align="left"><asp:textbox id="txtLocationId" runat="server" CssClass="inputtext" Width="124px" Height="20px"
								MaxLength="20"></asp:textbox><BUTTON class="InputButton" id="cmdSearchLocations" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchLocations_onclick();"
								name="cmdSaveBtn" runat="server">...</BUTTON></TD>
						<TD style="WIDTH: 58px">
							Branch</TD>
						<TD><INPUT class="InputText" id="txtBranch" style="WIDTH: 123px; HEIGHT: 20px" maxLength="6"
								size="15" name="txtLocationId" runat="server">&nbsp;<BUTTON class="InputButton" id="cmdSearchBranches" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchBranch_onclick();"
								name="cmdSaveBtn" runat="server">...</BUTTON></TD>
						<TD>Issued By</TD>
						<TD><INPUT class="InputText" id="txtUserId" style="WIDTH: 110px; HEIGHT: 20px" maxLength="20"
								size="12" name="txtSubBrokerCode" runat="server">&nbsp;<BUTTON class="InputButton" id="txtSearchUser" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchUsers_onclick();"
								name="cmdSaveBtn" runat="server">...</BUTTON></TD>
					</TR>
					<TR>
						<TD style="WIDTH: 112px" align="left">Date From</TD>
						<TD style="WIDTH: 175px" align="left">
							<P><INPUT class="InputText" id="txtFromDate" style="HEIGHT: 20px" maxLength="10" size="12"
									value="dd/mm/yyyy" name="txtSearchFromDate" runat="server"></P>
						</TD>
						<TD style="WIDTH: 58px">To
						</TD>
						<TD><INPUT class="InputText" id="txtToDate" style="HEIGHT: 20px" maxLength="10" size="12" value="dd/mm/yyyy"
								name="txtToDate" runat="server"></TD>
						<TD></TD>
						<TD></TD>
					</TR>
					<TR>
						<TD style="WIDTH: 112px" align="left">Client ID
						</TD>
						<TD style="WIDTH: 175px" align="left"><INPUT id="optClient" onclick="optClient_Click();" type="radio" CHECKED name="optIssueType"
								runat="server">&nbsp;POA<INPUT id="optPOA" onclick="optPOA_Click();" type="radio" name="optIssueType" runat="server"></TD>
						<TD style="WIDTH: 58px"></TD>
						<TD></TD>
						<TD></TD>
						<TD></TD>
					</TR>
					<TR id="CLIENTID">
						<TD style="WIDTH: 112px" align="left"></TD>
						<TD style="WIDTH: 175px" align="left"><INPUT class="InputText" id="txtClientDPID" style="WIDTH: 62px; HEIGHT: 20px" tabIndex="-1"
								readOnly maxLength="8" size="5" name="txtClientDPID" runat="server" Width="137" Height="20">
							<asp:textbox id="txtClientId" runat="server" CssClass="inputtext" Width="75px" Height="20px"
								MaxLength="8"></asp:textbox><BUTTON class="InputButton" id="cmdSearchClients" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchClients_OnClick();">...</BUTTON></TD>
						<TD style="WIDTH: 58px"></TD>
						<TD></TD>
						<TD></TD>
						<TD></TD>
					</TR>
					<TR id="POAID">
						<TD style="WIDTH: 112px; HEIGHT: 22px">&nbsp;</TD>
						<TD style="HEIGHT: 22px">
							<P><INPUT class="InputText" id="txtPOAId" onblur="addZerosToLeft(this)" style="WIDTH: 128px; HEIGHT: 20px"
									maxLength="16" size="16" name="txtPOAId" runat="server" Width="113" Height="18"><BUTTON class="InputButton" id="cmdPOAHelpList" style="WIDTH: 20px; HEIGHT: 20px" onclick="ShowPOAList();"
									name="cmdPOAHelpList">...</BUTTON></P>
						</TD>
						<TD style="WIDTH: 58px; HEIGHT: 22px">
							<P>&nbsp;</P>
						</TD>
						<TD style="HEIGHT: 22px">&nbsp;</TD>
						<TD style="HEIGHT: 22px">&nbsp;
						</TD>
						<TD style="HEIGHT: 22px">
							<P align="right">&nbsp;&nbsp;
							</P>
						</TD>
					</TR>
					<TR>
						<TD style="WIDTH: 112px">&nbsp;DPM Export Status</TD>
						<TD><SELECT style="Z-INDEX: 0; WIDTH: 145px" id="ddlStatus" name="ddlStatus" runat="server">
								<OPTION selected value="0">All</OPTION>
								<OPTION value="1002">Not Exported to DPM</OPTION>
								<OPTION value="1004">Exported to DPM</OPTION>
								<OPTION value="1007">Captured at DPM</OPTION>
								<OPTION value="1006">Rejected at DPM</OPTION>
							</SELECT></TD>
						<TD style="WIDTH: 58px"></TD>
						<TD></TD>
						<TD><asp:checkbox id="chkMode" runat="server" Font-Size="XX-Small" Width="54px" Height="20px" Font-Names="Times New Roman"
								Text="Pending"></asp:checkbox></TD>
						<TD align="right"><INPUT class="InputButton" id="cmdSearch" style="WIDTH: 80px; HEIGHT: 20px" accessKey="e"
								onclick="return ValidateInputs();" type="submit" value="Search" name="cmdSearch" runat="server">&nbsp;<INPUT class="inputbutton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="c"
								onclick="ClearFilter()" type="button" value="Clear" name="cmdClear"></TD>
					</TR>
				</TABLE>
				<table width="100%">
					<tr>
						<td vAlign="top" width="60%">
							<TABLE id="pnlAuthoClientSlipBooks" style="BORDER-BOTTOM: lightsteelblue 1px solid; BORDER-LEFT: lightsteelblue 1px solid; BORDER-TOP: lightsteelblue 1px solid; BORDER-RIGHT: lightsteelblue 1px solid"
								cellSpacing="1" cellPadding="1" width="100%" runat="server">
								<TR>
									<TD><asp:button accessKey="{" id="cmdFirst" runat="server" CssClass="InputButton" Height="20px"
											Text="<<"></asp:button><asp:button id="cmdPrev" accessKey="<" runat="server" CssClass="InputButton" Width="21px" Height="20px"
											Text="<"></asp:button>&nbsp; page &nbsp;
										<asp:label id="currentpg" runat="server" Width="16px">1</asp:label>&nbsp;of&nbsp;&nbsp;
										<asp:label id="TotalPg" runat="server" Width="19px">1</asp:label>&nbsp;
										<asp:button id="cmdNext" accessKey=">" runat="server" CssClass="InputButton" Width="21px" Height="20px"
											Text=">"></asp:button><asp:button accessKey="}" id="cmdLast" runat="server" CssClass="InputButton" Height="20px" Text=">>"></asp:button><INPUT id="hdnUserId" style="WIDTH: 12px; HEIGHT: 19px" type="hidden" size="1" name="Hidden1"
											runat="server"></TD>
								</TR>
								<TR>
									<TD><asp:xml id="xmlAuthoClientSlipBooks" runat="server" TransformSource="css/InventoryClientDetails.xslt"></asp:xml></TD>
								</TR>
							</TABLE>
						</td>
						<td vAlign="top" width="40%">
							<TABLE id="Table1" style="BORDER-BOTTOM: lightsteelblue 1px solid; BORDER-LEFT: lightsteelblue 1px solid; BORDER-TOP: lightsteelblue 1px solid; BORDER-RIGHT: lightsteelblue 1px solid"
								border="1">
								<TR>
									<TD style="HEIGHT: 16px">Instruction</TD>
									<TD style="HEIGHT: 16px"><asp:textbox id="txtViewInstDesc" runat="server" CssClass="inputtext" Width="197px" Height="20px"
											MaxLength="8" ReadOnly="True"></asp:textbox></TD>
								</TR>
								<TR>
									<TD>Client Id</TD>
									<TD><asp:textbox id="txtViewClientId" runat="server" CssClass="inputtext" Width="122px" Height="20px"
											MaxLength="8" ReadOnly="True"></asp:textbox></TD>
								</TR>
								<TR>
									<TD>Client Name</TD>
									<TD><asp:textbox id="txtViewClientName" runat="server" CssClass="inputtext" Width="196px" Height="20px"
											MaxLength="8" ReadOnly="True"></asp:textbox></TD>
								</TR>
								<TR>
									<TD>From Slip</TD>
									<TD><asp:textbox id="txtViewFromSlip" runat="server" CssClass="inputtext" Width="151px" Height="20px"
											MaxLength="8" ReadOnly="True"></asp:textbox></TD>
								</TR>
								<TR>
									<TD>To Slip</TD>
									<TD>
										<asp:textbox id="txtViewToSlip" runat="server" CssClass="inputtext" Width="151px" Height="20px"
											MaxLength="8" ReadOnly="True"></asp:textbox></TD>
								</TR>
								<TR>
									<TD>No Of Books</TD>
									<TD>
										<asp:textbox id="txtViewNoOfBooks" runat="server" CssClass="inputtext" Width="61px" Height="20px"
											MaxLength="8" ReadOnly="True"></asp:textbox>&nbsp;Status
										<asp:textbox id="txtViewStatus" runat="server" CssClass="inputtext" Width="91px" Height="20px"
											MaxLength="8" ReadOnly="True"></asp:textbox></TD>
								</TR>
								<tr>
									<td>DPM Export Status</td>
									<td><asp:textbox id="txtDpmExportStatus" runat="server" CssClass="inputtext" Width="152px" Height="20px"
											MaxLength="8" ReadOnly="True"></asp:textbox></td>
								</tr>
								<tr>
								<TR>
									<TD>Issued By On</TD>
									<TD><asp:textbox id="txtViewIssuedByOn" runat="server" CssClass="inputtext" Width="152px" Height="20px"
											MaxLength="8" ReadOnly="True"></asp:textbox></TD>
								</TR>
								<TR>
									<TD>Released By On</TD>
									<TD><asp:textbox id="txtReleasedByOn" runat="server" CssClass="inputtext" Width="152px" Height="20px"
											MaxLength="8" ReadOnly="True"></asp:textbox></TD>
								</TR>
								<TR>
									<TD>Lost Slips</TD>
									<TD><asp:textbox id="txtLostSlipDetails" runat="server" CssClass="inputtext" Width="197px" Height="20px"
											MaxLength="8" ReadOnly="True"></asp:textbox></TD>
								</TR>
							</TABLE>
						</td>
					</tr>
				</table>
			</form>
			<INPUT id="hdnHelpFileName" type="hidden" value="..\nsdl\help\1033\Help_Slip_inventory.htm"
				name="hdnHelpFileName">
		</DIV>
		<div id="DivToggleErros" style="Z-INDEX: 102; POSITION: absolute; BACKGROUND-COLOR: gainsboro; DISPLAY: none; COLOR: #ff0033; TOP: 5px; LEFT: 550px"
			runat="server"><span id="s1" style="CURSOR: hand" onclick="HideErrors();" runat="server"><u>Hide 
					Errors</u></span>
		</div>
		<div id="divErrors" style="Z-INDEX: 102; POSITION: absolute; BACKGROUND-COLOR: gainsboro; DISPLAY: none; COLOR: #ff0033; TOP: 18px; LEFT: 550px"
			runat="server"></SPAN></div>
	</body>
</HTML>
