<%@ Page language="c#" Codebehind="IssueSlipBooks.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.IssueSlipBooks" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>IssueSlipBooks</title>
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
		</script>
	</HEAD>
	<body language="javascript" onload="InitializeMenuArea();addhandlers(document.all);SelectMatchRecord()">
		<div style="Z-INDEX: 1; LEFT: 50px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 10px">
			<form id="IssueSlipBooks" method="post" runat="server">
				<asp:label id="lblTitle" runat="server" Font-Size="X-Small" Font-Bold="True" Width="413px"
					CssClass="pagetitle">Issue Slip Books To locations</asp:label><asp:label id="lblMessage" runat="server" Width="310px" ForeColor="Red"></asp:label>
				<INPUT id="hdnNoOfBooks" style="WIDTH: 17px; HEIGHT: 21px" type="hidden" size="1" name="hdnInventoryId"
					runat="server"> <INPUT id="hdnToSlipNo" style="WIDTH: 17px; HEIGHT: 20px" type="hidden" size="1" name="hdnInventoryId"
					runat="server"> <INPUT id="hdnFromSlipNo" style="WIDTH: 17px; HEIGHT: 20px" type="hidden" size="1" name="hdnInventoryId"
					runat="server"> <INPUT id="hdnInventoryId" style="WIDTH: 13px; HEIGHT: 20px" type="hidden" size="1" name="hdnInventoryId"
					runat="server"> <INPUT id="hdnInstType" style="WIDTH: 14px; HEIGHT: 20px" type="hidden" size="1" name="Hidden1"
					runat="server"> <INPUT id="hdnSessionUserId" style="WIDTH: 16px; HEIGHT: 20px" type="hidden" size="1" name="Hidden1"
					runat="server"> <INPUT id="hdnInstCode" style="WIDTH: 14px; HEIGHT: 20px" type="hidden" size="1" name="Hidden1"
					runat="server"> <INPUT id="hdnLocationId" style="WIDTH: 14px; HEIGHT: 20px" type="hidden" size="1" name="Hidden1"
					runat="server"> <INPUT id="hdnLastModifiedOn" style="WIDTH: 14px; HEIGHT: 20px" type="hidden" size="1"
					name="Hidden1" runat="server"> <INPUT id="hdnGetDetails" style="WIDTH: 14px; HEIGHT: 20px" type="hidden" size="1" name="Hidden1"
					runat="server">
				<TABLE id="Table4" style="WIDTH: 100%" cellSpacing="1" cellPadding="1" border="0">
					<TR id="pnlSlipBookSearch">
						<TD vAlign="top" colSpan="2">
							<TABLE id="tblSlipBookSearch" style="BORDER-RIGHT: lightsteelblue 1px solid; BORDER-TOP: lightsteelblue 1px solid; BORDER-LEFT: lightsteelblue 1px solid; WIDTH: 709px; BORDER-BOTTOM: lightsteelblue 1px solid; HEIGHT: 94px"
								cellSpacing="1" cellPadding="1" width="709" border="0" runat="server">
								<TR>
									<TD>
										<TABLE id="Table1" style="BORDER-RIGHT: lightsteelblue 1px solid; BORDER-TOP: lightsteelblue 1px solid; BORDER-LEFT: lightsteelblue 1px solid; BORDER-BOTTOM: lightsteelblue 1px solid"
											width="100%">
											<TR>
												<TD>Instruction</TD>
												<TD><SELECT id="lstSearchInstType" style="WIDTH: 143px" name="lstSearchInstType" runat="server"></SELECT></TD>
												<TD>Slip Series&nbsp;</TD>
												<TD>
													<INPUT class="InputText" id="txtSearchSeries" style="WIDTH: 86px; HEIGHT: 20px" maxLength="8"
														size="12" name="txtSubBrokerCode" runat="server"></TD>
												<TD>Slip No. From</TD>
												<TD>
													<INPUT class="InputText" id="txtsearchFromSlip" style="WIDTH: 86px; HEIGHT: 20px" maxLength="16"
														size="12" name="txtSubBrokerCode" runat="server" onchange="CopyTo(this.value,'txtSearchToSlip');"></TD>
												<TD>To:</TD>
												<TD>
													<INPUT class="InputText" id="txtSearchToSlip" style="WIDTH: 86px; HEIGHT: 20px" maxLength="16"
														size="12" name="txtSubBrokerCode" runat="server"></TD>
											</TR>
											<TR>
												<TD>Date&nbsp;from</TD>
												<TD>
													<INPUT class="InputText" id="txtSearchFromDate" style="WIDTH: 86px; HEIGHT: 20px" maxLength="10"
														size="12" value="dd/mm/yyyy" name="txtSubBrokerCode" runat="server"></TD>
												<TD>To</TD>
												<TD>
													<INPUT class="InputText" id="txtSearchToDate" style="WIDTH: 86px; HEIGHT: 20px" maxLength="10"
														size="12" value="dd/mm/yyyy" name="txtSubBrokerCode" runat="server"></TD>
												<TD></TD>
												<TD align="right" colspan="3">
													<INPUT class="inputbutton" id="cmdSearchBookInvDetails" style="WIDTH: 80px; HEIGHT: 20px"
														onclick="return ValidateInputs();" type="submit" value="Search" name="cmdSearchBookInvDetails"
														runat="server" accesskey="e"> <INPUT class="inputbutton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="c"
														onclick="ClearFilter()" type="button" value="Clear" name="cmdClear"></TD>
											</TR>
										</TABLE>
									</TD>
								</TR>
								<TR>
									<TD><asp:button id="cmdFirst" accessKey="[" runat="server" CssClass="InputButton" Width="24px" Height="20px"
											Text="<<"></asp:button>
										<asp:button id="CmdPrev" runat="server" Width="22" CausesValidation="False" Text="<" Height="20"
											CssClass="Inputbutton" AccessKey=","></asp:button>
										&nbsp;Page&nbsp;&nbsp;&nbsp;
										<asp:label id="currentpg" runat="server" Width="30px">1</asp:label>&nbsp;&nbsp;&nbsp;of 
										&nbsp;
										<asp:label id="TotalPg" runat="server" Width="23px">1</asp:label>&nbsp;&nbsp;
										<asp:button id="cmdNext" runat="server" Width="22" CssClass="Inputbutton" Height="20" Text=">"
											CausesValidation="False" accessKey="."></asp:button>&nbsp;<asp:button id="cmdLast" accessKey="]" runat="server" CssClass="InputButton" Width="23px" Height="20px"
											Text=">>"></asp:button>&nbsp;&nbsp;&nbsp;&nbsp;</TD>
								</TR>
								<TR>
									<TD><asp:xml id="XmlBookInvDetails" runat="server" TransformSource="css/IssueSlipBook.xslt"></asp:xml></TD>
								</TR>
								<TR>
									<TD align="right"><INPUT class="InputButton" id="cmdSlipBookInvDetails" style="WIDTH: 80px; HEIGHT: 20px"
											disabled onclick="displaypnlIssueSlipBook()" type="submit" value="Get Details" name="cmdSlipBookInvDetails"
											runat="server" accesskey="g"></TD>
								</TR>
							</TABLE>
						</TD>
					<!--</TABLE>-->
					<!--</TD>-->
					<TR> <!-- style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; DISPLAY: none; VISIBILITY: hidden; BORDER-LEFT: 1px solid; WIDTH: 523px; BORDER-BOTTOM: 1px solid; HEIGHT: 95px" height="95" border="0" cellPadding="1" cellSpacing="1">--></TR>
				</TABLE>
				<table id="pnlIssueSlipBook" style="WIDTH: 100%" runat="server">
					<TR>
						<TD style="WIDTH: 209px" vAlign="top" align="left">
							<INPUT class="InputButton" id="cmdBackToResult" style="WIDTH: 145px; HEIGHT: 20px" type="button"
								value="Back To Search Result" name="cmdBackToResult" runat="server"></TD>
						<TD vAlign="top" align="right" width="25%"></TD>
					</TR>
					<tr align="left">
						<TD style="WIDTH: 209px" vAlign="top" align="left">
							<TABLE id="pnlInvLocations" cellSpacing="1" cellPadding="1" width="400" border="1" runat="server"
								style="BORDER-RIGHT: lightsteelblue 1px solid; BORDER-TOP: lightsteelblue 1px solid; BORDER-LEFT: lightsteelblue 1px solid; BORDER-BOTTOM: lightsteelblue 1px solid">
								<TR>
									<TD><asp:button id="cmdFirstClientpg" accessKey="[" runat="server" CssClass="InputButton" Width="20px"
											Height="20px" Text="<<"></asp:button>&nbsp;<asp:button id="cmdPrevClientpg" runat="server" Width="20px" Text="<" CssClass="InputButton"
											Height="20px" AccessKey=","></asp:button>Page
										<asp:label id="currentpg2" runat="server" Width="16px">1</asp:label>of
										<asp:label id="Totalpg2" runat="server" Width="19px"></asp:label>&nbsp;<asp:button id="cmdNextClientpg" runat="server" Width="20px" Text=">" CssClass="InputButton"
											Height="20px" accessKey="."></asp:button>
										<asp:button id="cmdLastClientpg" accessKey="]" runat="server" CssClass="InputButton" Width="20px"
											Height="20px" Text=">>"></asp:button>&nbsp;Slip No <INPUT class="InputText" id="txtSlipNo" style="WIDTH: 76px; HEIGHT: 20px" maxLength="16"
											size="7" name="txtSlipNo" runat="server"> <INPUT class="InputButton" id="cmdSearchSlipNo" style="WIDTH: 80px; HEIGHT: 20px" type="submit"
											value="Search" name="cmdSearch" runat="server" accessKey="e">&nbsp;&nbsp;</TD>
								</TR>
								<TR>
									<TD><asp:xml id="xmlInventoryLocations" runat="server" TransformSource="css/InventoryLocations.xslt"></asp:xml></TD>
								</TR>
							</TABLE>
						</TD>
						<TD vAlign="top" align="right" width="25%">
							<TABLE id="pnlSlipBookLocations" style="BORDER-RIGHT: lightsteelblue 1px solid; BORDER-TOP: lightsteelblue 1px solid; BORDER-LEFT: lightsteelblue 1px solid; WIDTH: 320px; BORDER-BOTTOM: lightsteelblue 1px solid; HEIGHT: 228px"
								cellSpacing="1" cellPadding="1" width="320" border="0" runat="server">
								<TR>
									<TD>Inv Id</TD>
									<TD><asp:textbox id="txtInventoryId" runat="server" Width="60px" Height="20px" CssClass="InputText"
											BorderColor="#404040" ReadOnly="True" BorderWidth="1px" BorderStyle="Solid"></asp:textbox></TD>
								</TR>
								<TR>
									<TD>Instruction</TD>
									<TD><asp:textbox id="txtInstType" runat="server" Width="200px" Height="20px" CssClass="InputText"
											BorderColor="#404040" ReadOnly="True" BorderWidth="1px" BorderStyle="Solid"></asp:textbox></TD>
								</TR>
								<TR>
									<TD>Book Size</TD>
									<TD><INPUT class="InputText" id="txtBookSize" style="WIDTH: 61px; HEIGHT: 20px" readOnly maxLength="10"
											size="4" name="txtBookSize" runat="server">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
										<INPUT id="hdnNumberLen" style="WIDTH: 20px; HEIGHT: 20px" type="hidden" size="1" runat="server">&nbsp;
										<INPUT id="hdnSeriesLen" style="WIDTH: 17px; HEIGHT: 20px" type="hidden" size="1" runat="server"></TD>
								</TR>
								<TR>
									<TD>No. Of Books</TD>
									<TD>
										<INPUT class="InputText" id="txtNoOfBooks" onblur="calculateToSlipNo()" style="WIDTH: 61px; HEIGHT: 20px"
											maxLength="10" size="4" name="txtNoOfBooks" runat="server"></TD>
								</TR>
								<TR>
									<TD align="left">Slip No. From</TD>
									<TD vAlign="top" align="left"><asp:textbox id="txtSeries1" runat="server" Width="60px" Height="20px" CssClass="InputText" BorderColor="Black"
											ReadOnly="True"></asp:textbox><INPUT class="InputText" id="txtFromSlipNo" onblur="calculateToSlipNo()" style="WIDTH: 138px; HEIGHT: 20px"
											maxLength="16" size="12" name="txtFromSlipNo" runat="server"></TD>
								</TR>
								<TR>
									<TD align="left">To</TD>
									<TD align="left"><asp:textbox id="txtSeries2" runat="server" Width="60px" Height="20px" CssClass="InputText" BorderColor="Black"
											ReadOnly="True"></asp:textbox><INPUT class="InputText" id="txtToSlipNo" style="WIDTH: 138px; HEIGHT: 20px" maxLength="16"
											size="12" name="txtToSlipNo" runat="server" readOnly></TD>
								</TR>
								<TR>
									<TD align="left">Location Id</TD>
									<TD align="left"><INPUT class="InputText" id="txtLocationId" style="WIDTH: 117px; HEIGHT: 20px" maxLength="15"
											size="14" name="txtLocationId" runat="server">&nbsp;<BUTTON class="InputButton" id="cmdSearchLocations" style="WIDTH: 21px; HEIGHT: 20px" accessKey="S"
											onclick="cmdSearchLocations_onclick();" name="cmdSaveBtn" type="button" runat="server">...</BUTTON></TD>
								</TR>
								<TR>
									<TD align="left">Location Name&nbsp;</TD>
									<TD align="left"><INPUT class="InputText" id="txtLocationName" style="WIDTH: 197px; HEIGHT: 20px" readOnly
											maxLength="20" size="27" name="txtLocationName" runat="server"></TD>
								</TR>
								<TR>
									<TD align="left" colSpan="2"><div id="DivOprInfo"></div>
									</TD>
								</TR>
								<TR>
									<TD align="left"><INPUT id="hdnSaveMode" style="WIDTH: 16px; HEIGHT: 20px" type="hidden" size="1" value="Create"
											name="hdnSaveMode" runat="server"></TD>
									<TD align="right">&nbsp; <INPUT class="InputButton" id="cmdIssueBooks" style="WIDTH: 80px; HEIGHT: 20px" onclick="return validateEntry();"
											type="submit" value="Save" name="cmdIssueBooks" runat="server" accesskey="s">
										<INPUT class="InputButton" id="cmdDelete" style="WIDTH: 80px; HEIGHT: 20px" disabled type="submit"
											value="Delete" runat="server" accesskey="d"></TD>
								</TR>
							</TABLE>
						</TD>
					</tr>
				</table>
				</TR></TABLE></form>
			<INPUT id="hdnHelpFileName" type="hidden" value="..\nsdl\help\1033\Help_Slip_inventory.htm"
				name="hdnHelpFileName">
		</div>
		<div id="DivToggleErros" style="DISPLAY: none; Z-INDEX: 102; LEFT: 550px; COLOR: #ff0033; POSITION: absolute; TOP: 5px; BACKGROUND-COLOR: gainsboro"
			runat="server"><span id="s1" style="CURSOR: hand" onclick="HideErrors();" runat="server"><u>Hide 
					Errors</u></span>
		</div>
		<div id="divErrors" style="DISPLAY: none; Z-INDEX: 102; LEFT: 550px; COLOR: #ff0033; POSITION: absolute; TOP: 18px; BACKGROUND-COLOR: gainsboro"
			runat="server"></SPAN></div>
		<script>
 var err;
 
 function ClearFilter()
	{
	document.all("txtSearchFromDate").value="dd/mm/yyyy";
	document.all("txtSearchToDate").value="dd/mm/yyyy";
	document.all("txtSearchSeries").value="";
	document.all("txtsearchFromSlip").value="";
	document.all("txtSearchToSlip").value="";
	}
 
 function SelectMatchRecord()
	{
	try{SelectRecord();} 
	catch(e){}
	}
 
 
 function displaypnlSlipBookSearch()
 {
 }
 
 function ValidateGoToPgNo()
	{
	var TotPg = document.all("TotalPg").innerText;
	var GoToPg = document.all("txtGoToPgNo").value;
	if(GoToPg * 1 == 0)
	{
	alert("Invalid value in Go To Page #");
	return false;
	}
	
		if(TotPg * 1 < GoToPg * 1)
		{
		alert("Go to page no. must be less than total pages i.e. "+TotPg);
		return false;
		}
		else
		{
		return true;
		}
	}
	
	function ValidateGoToPgNo2()
	{
	var TotPg = document.all("TotalPg").innerText;
	var GoToPg = document.all("txtGoToPgNo2").value;
	if(GoToPg * 1 == 0)
	{
	alert("Invalid value in Go To Page #");
	return false;
	}
	
		if(TotPg * 1 < GoToPg * 1)
		{
		alert("Go to page no. must be less than total pages i.e. "+TotPg);
		return false;
		}
		else
		{
		return true;
		}
	}
 /////////////
function fToggleFilterTbl() 
{
 /*var ele = 
document.all('tblFilter'); if (ele.style.display == 'none') { ele.style.display 
= 'block'; ele.style.visibility = 'visible'; } else { ele.style.display = 
'none'; ele.style.visibility = 'hidden'; } var ele1 = 
document.all('pnlIssueSlipBook'); ele1.style.display = 'none'; 
ele1.style.visibility = 'hidden'; 
*/
} 

function displaypnlIssueSlipBook() 
{ 

var ele = document.all('pnlIssueSlipBook'); 
ele.style.display = 'block'; 
ele.style.visibility = 'visible';
var ele1 = document.all('pnlSlipBookSearch'); 
ele1.style.display = 'none'; 
ele1.style.visibility = 'hidden';
}
//////////////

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
	

 	
 function validateNoOfBooks()
 {
  var  BookNoLen;
  var ActualBookNo ;
  var ReqBookNo;
  BookNoLen = document.all("txtNoOfBooks").value;
  ActualBookNo = document.all("hdnNoOfBooks").value * 1;
  ReqBookNo= document.all("txtNoOfBooks").value * 1; 
   if((ReqBookNo == 0) || (BookNoLen=='')) 
	{ 
	return false;
  }
 if(ReqBookNo <= ActualBookNo)
  {
   return true;
  } 
  else
  { 
	return false;
  } 
 }
function validateFromSlipNo()
{
//alert('validateFromSlipNo');
var retval = true; 
if(document.all("txtToSlipNo").value.length != 
document.all("hdnNumberLen").value) 
 { 
 retval=false;
 } 
 
return retval; 
} 

function validateToSlipNo() { 
//alert('validateTOSlipNo');
var retval = true;
 if(document.all("txtToSlipNo").value.length != 
document.all("hdnNumberLen").value) 
{ 
retval=false;
 } 
return retval; 
} 



function isSlipNoInRange(SlipNo)
{
	var SeriesLen = document.all("hdnSeriesLen").value * 1;
	var NoLen = document.all("hdnNumberLen").value * 1;
	var FromSlip = document.all("hdnFromSlipNo").value;
	var ToSlip = document.all("hdnToSlipNo").value;
	if((SlipNo/1 >= FromSlip/1) && (SlipNo/1 <= ToSlip/1))
	{
	return true;
	}
	else
	{
	return false;
	}
}

function isSlipNoMod(SlipNo)
{

	var NoOfPages = document.all("txtBookSize").value;	
	var FromSlip = document.all("hdnFromSlipNo").value;
	var diff = SlipNo - FromSlip;
	if((diff % NoOfPages) == 0)
		return true;
	else
		return false;
}

function validateSlipSearchInputs()
{
	var sErrors = "";
	var SlipNo = trim(document.all("txtSlipNo").value);
	if(SlipNo.length ==0)
		sErrors = sErrors + "\n" + "Please enter slip No";
	else
	{
		var SlotStart = document.all("txtRangeFromNo").value;
		var SlotEnd = document.all("txtRangeToNo").value;
	if((SlipNo < SlotStart) || (SlipNo < SlotEnd))
		sErrors = sErrors + "\n" + "Slip No. not in range";
	}
	
	if(sErrors != "")
	{
	alert(sErrors);
	return false;
	}
	else
	return true;
}




function validateEntry() 
{ 

 var sErrors="";
 if(!validateNoOfBooks())
 {
 sErrors = sErrors + "<LI>" +"Invalid value in No. of books"; 
 }
	
	
	
		if(!isSlipNoInRange(document.all("txtFromSlipNo").value * 1))
			sErrors = sErrors + "<LI>" +"From Slip No not In range";
		else
			{
				if(!isSlipNoMod(document.all("txtFromSlipNo").value * 1))
				{
				sErrors = sErrors + "<LI>" +"From Slip No. should be a book start page no.";
				}
			}
	
	
	
	
		if(!isSlipNoInRange(document.all("txtToSlipNo").value * 1))
			sErrors = sErrors + "<LI>" +"To Slip No not In range";
			else
			{
				if(!isSlipNoMod(document.all("txtToSlipNo").value  * 1 + 1 ))
				{
				sErrors = sErrors + "<LI>" +"To Slip No. should be should be a book end page no";
				}
			}
	
 
  if(!ValidateLocationId())
 {
 sErrors = sErrors + "<LI>" +"Invalid To location Id"; 
 }
 if(sErrors=="")
	{
		document.all("divErrors").innerHTML =  sErrors;
		document.all("divErrors").style.display="none";
		document.all("divErrors").style.visibility="hidden";
		
		document.all("DivToggleErros").style.display="none";
		document.all("DivToggleErros").style.visibility="hidden";
		return true;
	}
	else
	{
		document.all("divErrors").innerHTML =  sErrors;
		document.all("divErrors").style.display="block";
		document.all("divErrors").style.visibility="visible";
		
		document.all("DivToggleErros").style.display="block";
		document.all("DivToggleErros").style.visibility="visible";
		return false;			
	}
 
 
}


function calculateToSlipNo() 
{
	NoOfBooks= document.all("txtNoOfBooks").value;
	FromSlipNo= document.all("txtFromSlipNo").value; 
	if(NoOfBooks.length != 0 && FromSlipNo.length != 0 )
	{
		NoOfBooks= document.all("txtNoOfBooks").value;
		NoOfPages= document.all("txtBookSize").value;
		FromSlipNo= document.all("txtFromSlipNo").value; 
		TotalSlips = NoOfBooks * NoOfPages; 
		ToSlipNo = (FromSlipNo)/1 + TotalSlips/1 - 1; 
		document.all("txtToSlipNo").value = ToSlipNo ;
	}
}

		
function cmdSlipBookInvDetails_OnClick() 
{
alert('cmdSlipBookInvDetails_OnClick');
var InvId=document.all("hdnInventoryId").value ; 
  if(InvId == '') 
  {
  alert('false');
	return (false); 
  }	
 else
 {
  alert('true');
    return (true); 
 }
}

function ValidateLocationId()
{
if(document.all("txtLocationId").value.length == 0)
	return false;
else
	return true;
}
function cmdSearchLocations_onclick() 
{
 var sUserId; 
 sUserId = document.all("hdnSessionUserId").value; 
 var retVal;
 retVal = 
window.showModalDialog("../Core/frameLocationHelpList.htm"); 
if(retVal != null)
 { document.all("txtLocationId").value=retVal.LocationId; 
 document.all("txtLocationName").value=retVal.LocationName; 
 }
}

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




function addhandlers(f)
{
	try{document.all("lstSearchInstType").focus();} 
	catch(e){}
	
      for(var i = 0; i < f.length; i++){
         var e = f[i];      
         
       // numbers  
        if (e.name == "txtFromSlipNo" ||
				 e.name == "txtToSlipNo" ||
				 e.name == "txtNoOfBooks" ||
				 e.name == "txtNoOfPages" ||
				 e.name == "txtSlipNoFormatId" ||
				 e.name == "txtSeriesPartLen" ||
				 e.name == "txtsearchFromSlip" ||
				 e.name == "txtSearchToSlip" ||
				 e.name == "txtNumberPartLen" 
        		)
        {        
			e.onkeypress = new Function ("eventHandler('NUMBER')") ;	
        }
        else if (e.name == "txtSeries" ||
				  e.name == "txtUserId" 
				)
		 {        
				e.onkeypress = new Function ("eventHandler('SLIP')") ;	
		 } 
		 else if (e.name == "txtSearchSeries")
		 {        
				e.onkeypress = new Function ("eventHandler('FILTER')") ;	
		 } 
	else if (e.name == "txtSearchFromDate" ||
	   e.name == "txtSearchToDate")
	{        
	e.onkeydown = new Function("date_onkeydown();");			
	}          
			
		}      
		 return true ;
}

		
		</script>
	</body>
</HTML>
