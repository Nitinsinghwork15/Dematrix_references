<%@ Page language="c#" Codebehind="AuthorizeClientSlipBooks.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.AuthorizeClientSlipBooks" %>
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
		
		function SelectAll()
			{
			
				document.all("hdnSelectAllChecked").value = "Y";
				//
				for (var i=0;i<document.all.length;i++)
				{
					var e=document.all(i);
					if (e.name == 'chkRelease')
					{
					e.checked=document.all("chkSelectAll").checked;
					chkrls(e,e.checked,e.tag);
					}
				}
			
				if(document.all("chkSelectAll").checked)
				{
				
					if (document.all("hdnMakerCheckerSame").value == "Y" )
					{
					
						ShowMessage("Maker and Checker are same. \nUser can't authorize the entry made by himself.");
					}
				}
			}
		function ClearFilter()
		{
			document.all("txtSearchSeries").value="*";
			document.all("txtsearchFromSlip").value="";
			document.all("txtSearchToSlip").value="";
			document.all("txtLocationId").value="";
			document.all("txtUserId").value="";
			document.all("txtClientId").value="";
			document.all("txtFromDate").value="dd/mm/yyyy";
            document.all("txtToDate").value = "dd/mm/yyyy";            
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
			document.all("txtClientId").value=retVal.ClientId.substring(8,16);
			document.all("txtClientDPID").value=retVal.ClientId.substring(0,8);

			// document.all("txtClientId").value=retVal.ClientId;
			}
		} 
		function getSignatureClientId()
		{	
			return document.all("hdnClientId").value;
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
var FromIssueID = document.all("txtFromIssueID").value; 
var ToIssueID = document.all("txtToIssueID").value;
			
	var FromSlip = trim(document.all("txtsearchFromSlip").value);
	var ToSlip = trim(document.all("txtSearchToSlip").value);

	if(FromIssueID.length !=0 && ToIssueID.length !=0)
	{
		if(FromIssueID>ToIssueID)
			Errors = Errors + "<LI> From Issue ID Can Not Be Greater Than To Issue ID";
	}
	
	if(
		(FromIssueID.length !=0 && ToIssueID.length ==0)
		||	
		(FromIssueID.length ==0 && ToIssueID.length !=0)
	  )
	{
		Errors = Errors + "<LI> Invalid Serach Filter Issue ID";
	}
	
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
	
	if((isDate(FromDate,'dd/mm/yyyy')) && isDate(ToDate,'dd/mm/yyyy'))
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
		document.all("s1").innerText="Show Messages";
		
		}
		else
		{
		document.all("divErrors").style.display="block";
		document.all("divErrors").style.visibility="visible";
		document.all("s1").innerText="Hide Messages";
		}
	}


function addhandlers(f)
{
document.all("ddlInstType").focus();
      for(var i = 0; i < f.length; i++){
         var e = f[i];      
         
       // numbers  
        if (e.name == "txtClientId" ||
			e.name == "txtsearchFromSlip" ||
			e.name == "txtSearchToSlip" ||
			e.name == "txtFromIssueID" ||
			e.name == "txtToIssueID" 
			)
        {        
			e.onkeypress = new Function ("eventHandler('NUMBER')") ;	
        }

        else if (e.name == "txtSearchSeries" ||
				 e.name == "txtLocationId" ||
				 e.name == "txtUserId" 
			)
        {        
			e.onkeypress = new Function ("eventHandler('FILTER')") ;	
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
	<body language="javascript" onload="InitializeMenuArea();addhandlers(document.all)">
		<DIV style="Z-INDEX: 1; LEFT: 50px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 10px">
			<form id="AuthorizeClientSlipBooks" method="post" runat="server">
				<TABLE id="Table4" cellSpacing="1" cellPadding="1" width="100%" border="0">
					<TR>
						<TD>
							<asp:label id="lblTitle" runat="server" Width="413px" Font-Size="X-Small" Font-Bold="True"
								CssClass="pagetitle">Authorize Client Slip Books</asp:label>
						</TD>
					</TR>
					<TR>
						<TD><asp:label id="lblMessage" runat="server" Width="365px" CssClass="clsMsg" ForeColor="Red"></asp:label></TD>
					</TR>
				</TABLE>
				<TABLE id="pnlLocationInfo" style="BORDER-RIGHT: lightsteelblue 1px solid; BORDER-TOP: lightsteelblue 1px solid; BORDER-LEFT: lightsteelblue 1px solid; BORDER-BOTTOM: lightsteelblue 1px solid; HEIGHT: 1px"
					cellSpacing="1" cellPadding="1" width="100%" runat="server">
					<TR>
						<TD style="WIDTH: 99px">Inst Code</TD>
						<TD style="WIDTH: 155px"><SELECT id="ddlInstType" style="WIDTH: 145px" name="ddlInstType" runat="server"></SELECT></TD>
						<TD align="left" style="WIDTH: 70px">Slip&nbsp;Series</TD>
						<TD align="left" colspan="3">
							<INPUT class="InputText" id="txtSearchSeries" style="WIDTH: 71px; HEIGHT: 20px" maxLength="8"
								size="6" name="txtSearchSeries" runat="server">&nbsp;From <INPUT class="InputText" id="txtsearchFromSlip" style="WIDTH: 110px; HEIGHT: 20px" maxLength="16"
								size="12" name="txtsearchFromSlip" runat="server" onchange="CopyTo(this.value,'txtSearchToSlip');"> To <INPUT class="InputText" id="txtSearchToSlip" style="WIDTH: 110px; HEIGHT: 20px" maxLength="16"
								size="12" name="txtSearchToSlip" runat="server">
						</TD>
					</TR>
					<TR>
						<TD align="left" style="WIDTH: 99px">
							Client ID&nbsp;&nbsp;</TD>
						<TD align="left" style="WIDTH: 175px"><INPUT class="InputText" id="txtClientDPID" style="WIDTH: 62px; HEIGHT: 20px" tabIndex="-1"
								readOnly maxLength="8" size="5" name="txtClientDPID" runat="server" Width="137" Height="20px">
							<INPUT class="inputtext" id="txtClientId" onblur="addZerosToLeft(this)" style="WIDTH: 81px; HEIGHT: 20px"
								type="text" maxLength="8" size="8" name="Text1" runat="server">&nbsp;<BUTTON class="InputButton" id="cmdSearchClients" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchClients_OnClick();"
								type="button">...</BUTTON></TD>
						<TD style="WIDTH: 70px">
							Location
						</TD>
						<TD style="WIDTH: 150px">
							<asp:textbox id="txtLocationId" runat="server" Height="20px" CssClass="inputtext" Width="124px"
								MaxLength="6"></asp:textbox>&nbsp;<BUTTON class="InputButton" id="cmdSearchLocations" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchLocations_onclick();"
								name="cmdSaveBtn" type="button" runat="server">...</BUTTON></TD>
						<TD>Issued By</TD>
						<TD>
							<INPUT class="InputText" id="txtUserId" style="WIDTH: 110px; HEIGHT: 20px" maxLength="20"
								size="12" name="txtSubBrokerCode" runat="server">&nbsp; <BUTTON class="InputButton" id="txtSearchUser" style="WIDTH: 20px; HEIGHT: 20px" name="cmdSaveBtn"
								type="button" runat="server" onclick="cmdSearchUsers_onclick();">...</BUTTON></TD>
					</TR>
					<TR>
						<TD style="WIDTH: 99px">
							Date From
						</TD>
						<TD style="WIDTH: 155px">
							<P>
								<INPUT class="InputText" id="txtFromDate" style="HEIGHT: 20px" maxLength="10" size="12"
									value="dd/mm/yyyy" name="txtSearchFromDate" runat="server"> <INPUT id="hdnClientId" style="WIDTH: 12px; HEIGHT: 19px" type="hidden" size="1" name="hdnClientId"
									runat="server">&nbsp; <INPUT id="hdnSelectAllChecked" style="WIDTH: 12px; HEIGHT: 19px" type="hidden" size="1"
									name="hdnSelectAllChecked" runat="server"> <INPUT id="hdnMakerCheckerSame" style="WIDTH: 12px; HEIGHT: 19px" type="hidden" size="1"
									name="hdnMakerCheckerSame" runat="server">
							</P>
						</TD>
						<TD style="WIDTH: 70px">To <INPUT id="hdnUserId" style="WIDTH: 12px; HEIGHT: 19px" type="hidden" size="1" name="Hidden1"
								runat="server"></TD>
						<TD>
							<INPUT class="InputText" id="txtToDate" style="HEIGHT: 20px" maxLength="10" size="12" value="dd/mm/yyyy"
								name="txtToDate" runat="server">
						</TD>
						<TD>&nbsp;
							<asp:checkbox id="chkMode" runat="server" Width="54px" Height="20px" Text="Pending"></asp:checkbox>
						</TD>
						<TD>
							<P align="right">&nbsp;</P>
						</TD>
					</TR>
					<TR>
						<TD style="WIDTH: 99px">Issue ID From</TD>
						<TD style="WIDTH: 155px"><INPUT class="InputText" id="txtFromIssueID" style="WIDTH: 110px; HEIGHT: 20px" maxLength="16"
								onchange="CopyTo(this.value,'txtToIssueID');" size="12" name="txtFromIssueID" runat="server"></TD>
						<TD style="WIDTH: 70px">To</TD>
						<TD><INPUT class="InputText" id="txtToIssueID" style="WIDTH: 110px; HEIGHT: 20px" maxLength="16"
								size="12" name="txtToIssueID" runat="server"></TD>
						<TD></TD>
						<TD></TD>
					</TR>
					<TR>
						<TD style="WIDTH: 99px"></TD>
						<TD style="WIDTH: 155px"></TD>
						<TD style="WIDTH: 70px"></TD>
						<TD></TD>
						<TD></TD>
						<TD align="right"><INPUT class="InputButton" id="cmdSearch" style="WIDTH: 80px; HEIGHT: 20px" accessKey="e"
								onclick="return ValidateInputs();" type="submit" value="Search" name="cmdSearch" runat="server">
							<INPUT class="inputbutton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="c"
								onclick="ClearFilter()" type="button" value="Clear" name="cmdClear"></TD>
					</TR>
				</TABLE>
				<TABLE id="pnlAuthoClientSlipBooks" style="BORDER-RIGHT: lightsteelblue 1px solid; BORDER-TOP: lightsteelblue 1px solid; BORDER-LEFT: lightsteelblue 1px solid; BORDER-BOTTOM: lightsteelblue 1px solid"
					cellSpacing="1" cellPadding="1" width="100%" runat="server">
					<TR>
						<TD>
							<asp:button id="cmdFirst" accessKey="{" designtimesp="14062" runat="server" CssClass="InputButton"
								Height="20px" Text="<<"></asp:button>
							<asp:button id="cmdPrev" runat="server" CssClass="InputButton" Width="21px" Text="<" accessKey="<"
								Height="20px"></asp:button>&nbsp; page &nbsp;
							<asp:Label id="currentpg" runat="server" Width="16px">1</asp:Label>&nbsp;of&nbsp;&nbsp;
							<asp:Label id="TotalPg" runat="server" Width="19px">1</asp:Label>&nbsp;
							<asp:button id="cmdNext" runat="server" CssClass="InputButton" Width="21px" Text=">" accessKey=">"
								Height="20px"></asp:button>
							<asp:button id="cmdLast" accessKey="}" designtimesp="14067" runat="server" CssClass="InputButton"
								Height="20px" Text=">>"></asp:button></TD>
					</TR>
					<TR>
						<TD>
							<asp:Xml id="xmlAuthoClientSlipBooks" runat="server" TransformSource="css/InventoryClientsAutho.xslt"></asp:Xml></TD>
					</TR>
					<TR>
						<TD align="right"><BUTTON class="InputButton" id="cmdAuthorizeClientSlipBooks" disabled style="WIDTH: 80px; HEIGHT: 20px"
								type="button" runat="server" accessKey="L">Release</BUTTON></TD>
					</TR>
				</TABLE>
			</form>
			<INPUT id="hdnHelpFileName" type="hidden" value="..\nsdl\help\1033\Help_Slip_inventory.htm"
				name="hdnHelpFileName">
		</DIV>
		<div id="DivToggleErros" style="DISPLAY: none; Z-INDEX: 102; LEFT: 550px; COLOR: #ff0033; POSITION: absolute; TOP: 5px; BACKGROUND-COLOR: gainsboro"
			runat="server"><span id="s1" style="CURSOR: hand" onclick="HideErrors();" runat="server"><u>Hide 
					Errors</u></span>
		</div>
		<div id="divErrors" style="DISPLAY: none; Z-INDEX: 102; LEFT: 550px; COLOR: #ff0033; POSITION: absolute; TOP: 18px; BACKGROUND-COLOR: gainsboro"
			runat="server"></SPAN></div>
	</body>
</HTML>
