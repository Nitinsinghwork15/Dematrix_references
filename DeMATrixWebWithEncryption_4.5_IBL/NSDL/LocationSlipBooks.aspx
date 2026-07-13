<%@ Page language="c#" Codebehind="LocationSlipBooks.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.LocationSlipBooks" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>LocationSlipBooks</title>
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
	</HEAD>
	<body language="javascript" onload="InitializeMenuArea();addhandlers(document.all)">
		<DIV style="Z-INDEX: 1; LEFT: 50px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 5px">
			<form id="LocationSlipBooks" method="post" runat="server">
				<TABLE id="Table1" cellSpacing="1" cellPadding="1" width="100%" border="0">
					<TR>
						<TD><asp:label id="lblTitle" runat="server" CssClass="pagetitle" Font-Bold="True" Font-Size="X-Small">Authorize Location Slip Books</asp:label></TD>
					</TR>
					<TR>
						<TD><asp:label id="lblMessage" runat="server" CssClass="clsErrMsg" ForeColor="Red" Width="188px"></asp:label></TD>
					</TR>
				</TABLE>
				<TABLE id="Table2" style="BORDER-RIGHT: lightsteelblue 1px solid; BORDER-TOP: lightsteelblue 1px solid; BORDER-LEFT: lightsteelblue 1px solid; BORDER-BOTTOM: lightsteelblue 1px solid"
					width="100%" runat="server">
					<TR>
						<TD align="left">Instruction</TD>
						<TD align="left"><SELECT id="ddlInstType" style="WIDTH: 160px" name="lstSearchInstType" runat="server"></SELECT></TD>
						<TD align="left">Slip Series</TD>
						<TD align="left" colSpan="3"><INPUT class="InputText" id="txtSearchSeries" style="WIDTH: 70px; HEIGHT: 20px" maxLength="8"
								size="6" name="txtSearchSeries" runat="server"> From <INPUT class="InputText" id="txtsearchFromSlip" style="WIDTH: 110px; HEIGHT: 20px" maxLength="16"
								size="13" name="txtsearchFromSlip" runat="server" onchange="CopyTo(this.value,'txtSearchToSlip');">
							To <INPUT class="InputText" id="txtSearchToSlip" style="WIDTH: 110px; HEIGHT: 20px" maxLength="16"
								size="13" name="txtSearchToSlip" runat="server">
						</TD>
					</TR>
					<TR>
						<TD align="left">Location Id</TD>
						<TD><INPUT class="InputText" id="txtLocationId" style="WIDTH: 143px; HEIGHT: 20px" maxLength="20"
								size="18" name="txtLocationId" runat="server">&nbsp;<BUTTON class="InputButton" id="cmdSearchLocations" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchLocations_onclick();"
								name="cmdSaveBtn" type="button" runat="server">...</BUTTON></TD>
						<TD align="left">Issued By</TD>
						<TD align="left"><INPUT class="InputText" id="txtUserId" style="WIDTH: 119px; HEIGHT: 20px" maxLength="8"
								size="14" name="txtUserId" runat="server">&nbsp;<BUTTON class="InputButton" id="txtSearchUser" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchUsers_onclick();"
								name="cmdSaveBtn" type="button" runat="server">...</BUTTON></TD>
						<TD align="left"><asp:checkbox id="chkMode" runat="server" Font-Size="XX-Small" Width="56px" Text="Pending" Font-Names="Times New Roman"></asp:checkbox></TD>
						<TD align="right"></TD>
					</TR>
					<TR>
						<TD align="left">Date&nbsp;From</TD>
						<TD><INPUT class="InputText" id="txtSearchFromDate" style="HEIGHT: 20px" maxLength="10" size="12"
								value="dd/mm/yyyy" name="txtSearchFromDate" runat="server"></TD>
						<TD align="left">To</TD>
						<TD align="left"><INPUT class="InputText" id="txtSearchToDate" style="WIDTH: 86px; HEIGHT: 20px" maxLength="10"
								size="12" value="dd/mm/yyyy" name="txtSearchToDate" runat="server">&nbsp; <INPUT id="hdnUserId" style="WIDTH: 12px; HEIGHT: 19px" type="hidden" size="1" name="Hidden1"
								runat="server"></TD>
						<TD align="right" colspan="2"><INPUT class="InputButton" id="cmdSearch" style="WIDTH: 80px; HEIGHT: 20px" accessKey="e"
								onclick="return (ValidateInputs());" type="submit" value="Search" name="Submit1" runat="server">
							<INPUT class="inputbutton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="c"
								onclick="ClearFilter()" type="button" value="Clear" name="cmdClear"></TD>
					</TR>
					<TR>
						<TD style="HEIGHT: 17px" align="left" colSpan="6"><asp:button id="cmdFirst" accessKey="[" runat="server" CssClass="InputButton" Width="20px" Text="<<"
								Height="20px"></asp:button>&nbsp;<asp:button id="cmdPrev" accessKey="," runat="server" CssClass="InputButton" Width="20px" Text="<"
								Height="20px"></asp:button>&nbsp; Page &nbsp;
							<asp:label id="currentpg" runat="server" Width="16px">1</asp:label>&nbsp;of&nbsp;&nbsp;
							<asp:label id="TotalPg" runat="server" Width="19px">1</asp:label>&nbsp;
							<asp:button id="cmdNext" accessKey="." runat="server" CssClass="InputButton" Width="20px" Text=">"
								Height="20px" DESIGNTIMEDRAGDROP="61"></asp:button>&nbsp;<asp:button id="cmdLast" accessKey="]" runat="server" CssClass="InputButton" Width="20px" Text=">>"
								Height="20px"></asp:button></TD>
					</TR>
					<TR>
						<TD align="left" colSpan="6"><asp:xml id="xmlLocationSlipBooks" runat="server" TransformSource="css/LocationSlipBooks.xslt"></asp:xml></TD>
					</TR>
					<TR>
						<TD align="right" colSpan="6"><BUTTON class="InputButton" id="cmdRelease" style="WIDTH: 80px; HEIGHT: 20px" disabled name="cmdSaveBtn"
								type="button" runat="server" value="Save">Release</BUTTON></TD>
					</TR>
				</TABLE>
			</form>
			<INPUT id="hdnHelpFileName" type="hidden" value="..\nsdl\help\1033\Help_Slip_inventory.htm"
				name="hdnHelpFileName">
			<SCRIPT>
	
	function SelectAll()
			{
				for (var i=0;i<document.all.length;i++)
				{
					var e=document.all(i);
					if (e.name == 'chkRelease')
					{
					e.checked=document.all("chkSelectAll").checked;
					chkrls(e,e.checked,e.tag);
					}
				}
			} 
	function ClearFilter()
	{
	document.all("txtSearchSeries").value="";
	document.all("txtsearchFromSlip").value="";
	document.all("txtSearchToSlip").value="";
	document.all("txtUserId").value="";
	document.all("txtLocationId").value="";
	document.all("txtSearchFromDate").value="dd/mm/yyyy";
	document.all("txtSearchToDate").value="dd/mm/yyyy";
	}
	
function cmdSearchLocations_onclick()
{
	var sUserId;
	sUserId = document.all("hdnUserId").value;
	var retVal;
	retVal = window.showModalDialog("../Core/frameLocationHelpList.htm"); 
	if(retVal == null)
		return;
	document.all("txtLocationId").value=retVal.LocationId;
	//document.all("txtLocationName").value=retVal.LocationName;
}
function cmdSearchUsers_onclick()
{
	var sUserId;
	sUserId = document.all("hdnUserId").value;
	var retVal;
	retVal = window.showModalDialog("../Core/frameUserList.htm"); 
	
	if(retVal == null)
		return;
	
	document.all("txtUserId").value=retVal.UserId;
}

////
function ValidateInputs()
{
var Errors ="";
var FromDate = document.all("txtSearchFromDate").value;
var ToDate = document.all("txtSearchToDate").value;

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
	try{document.all("ddlInstType").focus();} 
	catch(e){}
      for(var i = 0; i < f.length; i++){
         var e = f[i];      
         
       // numbers  
        if (	 e.name == "txtLocationId" ||
				 e.name == "txtUserId" ||
				 e.name == "txtSlipNoFormatId" ||
				 e.name == "txtSearchSeries" 			 
        	)
        {        
        
			e.onkeypress = new Function ("eventHandler('FILTER')") ;	
        }
        
		else if (	 e.name == "txtsearchFromSlip" ||
				 e.name == "txtSearchToSlip" ||
				 e.name == "txtSearchFromSlip" 
        	)
        {        
        
			e.onkeypress = new Function ("eventHandler('NUMBER')") ;	
        }	
        
				 
        else if (e.name == "txtSearchFromDate" ||
					e.name == "txtSearchToDate")
		{        
			e.onkeydown = new Function("date_onkeydown();");			
		}         
			
		}      
		 return true ;
}

			</SCRIPT>
		</DIV>
		<div id="DivToggleErros" style="DISPLAY: none; Z-INDEX: 102; LEFT: 550px; COLOR: #ff0033; POSITION: absolute; TOP: 5px; BACKGROUND-COLOR: gainsboro"
			runat="server"><span id="s1" style="CURSOR: hand" onclick="HideErrors();" runat="server"><u>Hide 
					Errors</u></span>
		</div>
		<div id="divErrors" style="DISPLAY: none; Z-INDEX: 102; LEFT: 550px; COLOR: #ff0033; POSITION: absolute; TOP: 18px; BACKGROUND-COLOR: gainsboro"
			runat="server"></SPAN></div>
	</body>
</HTML>
