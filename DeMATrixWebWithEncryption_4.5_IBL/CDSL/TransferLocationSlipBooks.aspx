<%@ Page language="c#" Codebehind="TransferLocationSlipBooks.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.TransferLocationSlipBooks" %>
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
	
	function ClearFilter()
	{
	document.all("txtSearchFromDate").value="dd/mm/yyyy";
	document.all("txtSearchToDate").value="dd/mm/yyyy";
	document.all("txtSearchSeries").value= "*";
	document.all("txtsearchFromSlip").value="";
	document.all("txtSearchToSlip").value="";
	document.all("txtUserId").value="";
	document.all("lstSearchInstType").selectedIndex=0;
	}
 
	function ShowRowClientSlipBooks()
	{ 
	document.all("rowLocationInfo").style.display="none";
	document.all("rowClientSlipBooks").style.display="block";
	}
	
	function cmdViewTransfers_Click()
		{
		var sLocationId ="";	
	
			sLocationId =  document.all("txtLocationId").value;
			var sUserId = document.all("hdnSessionUserId").value ;
			
			
			var retVal;
			var oArg = new Object();
			oArg.LocationId=sLocationId;
			oArg.UserId=sUserId;
			retVal = window.showModalDialog("../CDSL/FrameSlipBookTransfers.htm",oArg); 
		
		}
	

function cmdSearchLocations_onclick() 
{
 var sUserId; 
 sUserId = document.all("hdnSessionUserId").value;
 var retVal;
 retVal = 
 window.showModalDialog("../Core/frameLocationHelpList.htm"); 
 if(retVal != null)
 { document.all("txtToLocationId").value=retVal.LocationId; 
   document.all("txtToLocationName").value=retVal.LocationName; 
 }
}

function validateNoOfBooks()
 {
  var  BookNoLen = document.all("txtNoOfBooks").value;
  var ActualBookNo = document.all("hdnNoOfBooks").value * 1;
   var ReqBookNo= document.all("txtNoOfBooks").value * 1; 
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
function isSlipNoInRange(SlipNo)
{
	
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


function validateLevels() 
{
var NoOfBooks = document.all("txtNoOfBooks").value;
var BooksAvailable = document.all("txtBooksAvlbl").value;
var Reorderlvl = document.all("txtReorderlvl").value;
var Safetylvl = document.all("txtSafetylvl").value;

if((BooksAvailable - NoOfBooks)< Reorderlvl)
{
alert("Book Stock Below reorder level");
}
if((BooksAvailable - NoOfBooks)< Safetylvl)
{
return false;
}
return true;
}

function validateEntry() 
{ 
var sErrors = ""

 if(!validateNoOfBooks()) 
 {
sErrors = sErrors + "<LI>" + "Invalid value in No. of books"; 
 }

		if(!isSlipNoInRange(document.all("txtFromSlipNo").value * 1))
			sErrors = sErrors + "<LI>" +"From Slip No not In range";
		else
			{
				if(!isSlipNoMod(document.all("txtFromSlipNo").value * 1))
				{
				sErrors = sErrors + "<LI>" +"From Slip No. should be integral multiple of range start no";
				}
			}

		if(!isSlipNoInRange(document.all("txtToSlipNo").value * 1))
			sErrors = sErrors + "<LI>" +"To Slip No not In range";
			else
			{
				if(!isSlipNoMod(document.all("txtToSlipNo").value *1 + 1 ))
				{
				sErrors = sErrors + "<LI>" +"To Slip No. should be integral multiple of range start no";
				}
			}

	var FromLocationId = document.all("txtLocationId").value;
	var ToLocationId = document.all("txtToLocationId").value;

	if(ToLocationId.length==0) 
	{
		sErrors = sErrors + "<LI>" +"Invalid entry To Location Id."; 
	}
	if(trim(FromLocationId)  == trim(ToLocationId) )
	{
		sErrors = sErrors + "<LI>" +"Error From and To Location Id Can't be same."; 
	}

	if(!validateLevels())
	{
		sErrors = sErrors + "<LI>" +"Can not issue books as stock is below safety level."; 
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
		if(!validateNoOfBooks())
		{
		alert("Invalid No. of Books ");
		return;
		}
		
		if(!isSlipNoInRange(document.all("txtFromSlipNo").value * 1))
			alert("From Slip No not In range");
		else
			{
				if(!isSlipNoMod(document.all("txtFromSlipNo").value * 1))
				{
				alert("From Slip No. should be integral multiple of range start no");
				}
			}
		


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
var InvId=document.all("hdnInvId").value ; 
  if(InvId == '') 
	return (false); 
 else
    return (true); 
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
       		
        if (e.name == "txtSearchFromDate" ||
			e.name == "txtSearchToDate" 
			)
		 {        
				e.onkeypress = new Function ("eventHandler('DATE')") ;	
				e.onkeydown = new Function("date_onkeydown();");			
		 }        
        else if (e.name == "txtFromSlipNo" ||
				 e.name == "txtToSlipNo" ||
				 e.name == "txtNoOfBooks" ||
				 e.name == "txtNoOfPages" ||
				 e.name == "txtSlipNoFormatId" ||
				 e.name == "txtsearchFromSlip" ||
				 e.name == "txtSearchToSlip" 
        		)
        {        
			e.onkeypress = new Function ("eventHandler('NUMBER')") ;	
        }
         else if (e.name == "txtSeries")
		 {        
				e.onkeypress = new Function ("eventHandler('SLIP')") ;	
		 }        
		 else if ( e.name == "txtSearchSeries" ||
				  e.name == "txtUserId" 
				 )
		 {        
				e.onkeypress = new Function ("eventHandler('FILTER')") ;	
		 }        
			
		}      
		 return true ;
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



		</script>
	</HEAD>
	<BODY language="javascript" onload="InitializeMenuArea();addhandlers(document.all)">
		<div style="Z-INDEX: 1; LEFT: 50px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 5px">
			<form id="IssueSlipBookToClients" method="post" runat="server">
				<TABLE id="Table4" width="100%" border="0">
					<TR>
						<TD><asp:label id="lblTitle" runat="server" Width="248px" Font-Bold="True" Font-Size="X-Small"
								CssClass="pagetitle">Transfer Location SlipBooks</asp:label>&nbsp;
							<asp:TextBox id="txtRangeSeries" runat="server" Width="34px" Height="18px"></asp:TextBox>
							<asp:textbox id="txtRangeFromNo" runat="server" Height="18px" Width="32px"></asp:textbox><asp:textbox id="txtRangeToNo" runat="server" Height="18px" Width="35px"></asp:textbox></TD>
					</TR>
					<TR>
						<TD><asp:label id="lblMessage" runat="server" Width="365px" ForeColor="Red"></asp:label><INPUT id="hdnSelectedPanel" style="WIDTH: 13px; HEIGHT: 15px" type="hidden" size="1" runat="server"
								NAME="hdnSelectedPanel"> <INPUT id="hdnInvId" style="WIDTH: 13px; HEIGHT: 15px" type="hidden" size="1" runat="server"
								NAME="hdnInvId"> <INPUT id="hdnInstType" style="WIDTH: 13px; HEIGHT: 15px" type="hidden" size="1" runat="server"
								NAME="hdnInstType"> <INPUT id="hdnLocationId" style="WIDTH: 13px; HEIGHT: 15px" type="hidden" size="1" runat="server"
								NAME="hdnLocationId"> <INPUT id="hdnFromSlipNo" style="WIDTH: 13px; HEIGHT: 15px" type="hidden" size="1" name="Hidden1"
								runat="server"> <INPUT id="hdnToSlipNo" style="WIDTH: 13px; HEIGHT: 15px" type="hidden" size="1" name="Hidden2"
								runat="server"> <INPUT id="hdnNoOfBooks" style="WIDTH: 13px; HEIGHT: 15px" type="hidden" size="1" name="Hidden3"
								runat="server"> <INPUT id="hdnSeriesLen" style="WIDTH: 12px; HEIGHT: 15px" type="hidden" size="1" runat="server"
								NAME="hdnSeriesLen"> <INPUT id="hdnNumberLen" style="WIDTH: 13px; HEIGHT: 15px" type="hidden" size="1" runat="server"
								NAME="hdnNumberLen"> <INPUT id="hdnClientId" style="WIDTH: 14px; HEIGHT: 15px" type="hidden" size="1" name="Hidden1"
								runat="server"> <INPUT id="hdnInstCode" style="WIDTH: 14px; HEIGHT: 15px" type="hidden" size="1" name="Hidden1"
								runat="server"> <INPUT id="hdnLastModifiedOn" style="WIDTH: 14px; HEIGHT: 15px" type="hidden" size="1"
								name="Hidden1" runat="server"> <INPUT id="hdnSessionUserId" style="WIDTH: 16px; HEIGHT: 15px" type="hidden" size="1" name="Hidden1"
								runat="server"> <INPUT id="hdnGetDetails" style="WIDTH: 14px; HEIGHT: 16px" type="hidden" size="1" name="Hidden1"
								runat="server">
						</TD>
					</TR>
				</TABLE>
				<TABLE id="Table1" cellSpacing="1" cellPadding="1" width="100%" border="0">
					<TR id="rowLocationInfo" runat="server">
						<TD vAlign="top" width="60%" colSpan="2">
							<TABLE id="pnlLocationInfo" style="HEIGHT: 1px" cellSpacing="1" cellPadding="1" width="100%"
								border="0" runat="server">
								<TR>
									<TD colSpan="4">
										<TABLE id="Table3" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; BORDER-BOTTOM: 1px solid"
											cellSpacing="1" cellPadding="1" width="100%" runat="server">
											<TR>
												<TD align="left">Instruction</TD>
												<TD align="left"><SELECT id="lstSearchInstType" style="WIDTH: 168px" name="lstSearchInstType" runat="server"></SELECT></TD>
												<TD align="left">Slip Series</TD>
												<TD align="left" colspan="3"><INPUT class="InputText" id="txtSearchSeries" style="WIDTH: 80px; HEIGHT: 20px" maxLength="8"
														size="12" name="txtSearchSeries" runat="server">&nbsp;From <INPUT class="InputText" id="txtsearchFromSlip" style="WIDTH: 110px; HEIGHT: 20px" maxLength="20"
														size="22" name="txtsearchFromSlip" runat="server">&nbsp;To <INPUT class="InputText" id="txtSearchToSlip" style="WIDTH: 110px; HEIGHT: 20px" maxLength="20"
														size="21" name="txtSearchToSlip" runat="server"></TD>
											</TR>
											<TR>
												<TD align="left">
													Issued By</TD>
												<TD align="left">
													<INPUT class="InputText" id="txtUserId" style="WIDTH: 143px; HEIGHT: 20px" maxLength="8"
														size="18" name="txtSubBrokerCode" runat="server">&nbsp;<BUTTON class="InputButton" id="txtSearchUser" style="WIDTH: 20px; HEIGHT: 20px" name="cmdSaveBtn"
														type="button" runat="server" onclick="cmdSearchUsers_onclick();">...</BUTTON></TD>
												<TD align="left">Date&nbsp;From</TD>
												<TD align="left" width="10%">
													<INPUT class="InputText" id="txtSearchFromDate" style="HEIGHT: 20px" maxLength="10" size="11"
														value="dd/mm/yyyy" name="txtSearchFromDate" runat="server"></TD>
												<TD>To&nbsp;&nbsp; <INPUT class="InputText" id="txtSearchToDate" style="HEIGHT: 20px" maxLength="10" size="11"
														value="dd/mm/yyyy" name="txtSearchToDate" runat="server"></TD>
											</TR>
											<TR>
												<TD align="left" colSpan="2"></TD>
												<TD align="left">
													<INPUT id="hdnUserId" style="WIDTH: 12px; HEIGHT: 19px" type="hidden" size="1" name="hdnUserId"
														runat="server"></TD>
												<TD align="right" colspan="3"><INPUT class="InputButton" id="cmdSearch" style="WIDTH: 80px; HEIGHT: 20px" type="submit"
														value="Search" runat="server" onclick="return (ValidateInputs());" accessKey="e" NAME="cmdSearch">
													<INPUT class="inputbutton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="c"
														onclick="ClearFilter()" type="button" value="Clear" name="cmdClear"></TD>
											</TR>
										</TABLE>
									</TD>
								</TR>
								<TR>
									<TD colSpan="4"><asp:button id="cmdFirst" accessKey="[" runat="server" CssClass="InputButton" Width="20px" Height="20px"
											Text="<<"></asp:button>
										<asp:button id="CmdPrev" runat="server" Width="20px" Height="20px" Text="<" CssClass="Inputbutton"
											CausesValidation="False" accessKey=","></asp:button>&nbsp;Page
										<asp:label id="currentpg" runat="server" Width="21px">1</asp:label>of&nbsp;
										<asp:label id="TotalPg" runat="server" Width="23px">1</asp:label>&nbsp;
										<asp:button id="cmdNext" runat="server" Width="20px" Height="20px" Text=">" CssClass="Inputbutton"
											CausesValidation="False" accessKey="."></asp:button>&nbsp;<asp:button id="cmdLast" accessKey="]" runat="server" CssClass="InputButton" Width="20px" Height="20px"
											Text=">>"></asp:button></TD>
								</TR>
								<TR>
									<TD colSpan="4"><asp:xml id="xmlLocationSlipBooks" runat="server" TransformSource="css/LocationSlipBooksClients.xslt"></asp:xml></TD>
								</TR>
								<TR>
									<TD align="right" colSpan="4"><BUTTON class="InputButton" id="cmdClientIssueDtls" style="WIDTH: 90px; HEIGHT: 20px" disabled
											type="button" runat="server" value="Save" accessKey="g">Get Details</BUTTON></TD>
								</TR>
							</TABLE>
						</TD>
					</TR>
					<TR id="rowClientSlipBooks" runat="server">
						<TD style="WIDTH: 290px" vAlign="top" width="290">
							<TABLE id="Table2" style="WIDTH: 275px; HEIGHT: 50px" cellSpacing="1" cellPadding="1" width="275"
								border="1">
								<TR>
									<TD style="HEIGHT: 17px">
										<INPUT class="InputButton" id="cmdBackToResult" style="WIDTH: 145px; HEIGHT: 20px" type="button"
											value="Back To Search Result" name="cmdBackToResult" runat="server" accessKey="b">&nbsp;
										<INPUT class="inputbutton" id="cmdViewTransfer" style="WIDTH: 131px; HEIGHT: 21px" onclick="cmdViewTransfers_Click();"
											type="button" value="View Transfer Details" name="cmdSave" runat="server" accessKey="v"></TD>
								</TR>
								<TR>
									<TD style="HEIGHT: 17px">
										<TABLE id="Table5" borderColor="silver">
											<TR bgColor="silver">
												<TD colSpan="3"><STRONG>BOOKS</STRONG></TD>
												<TD colSpan="2"><STRONG>LEVELS</STRONG></TD>
											</TR>
											<TR bgColor="silver">
												<TD>Total</TD>
												<TD>Issued</TD>
												<TD>Available</TD>
												<TD>Reorder</TD>
												<TD>Safety</TD>
											</TR>
											<TR bgColor="#aabbcc">
												<TD><INPUT class="InputText" id="txtTotalBooks" style="WIDTH: 59px; BORDER-TOP-STYLE: none; BORDER-RIGHT-STYLE: none; BORDER-LEFT-STYLE: none; HEIGHT: 20px; BACKGROUND-COLOR: transparent; BORDER-BOTTOM-STYLE: none"
														readOnly type="text" size="4" name="Text1" runat="server" Width="49px" BorderColor="#404040"
														BorderStyle="none" BorderWidth="0px" Height="18px"></TD>
												<TD><INPUT class="InputText" id="txtBooksIssued" style="WIDTH: 59px; BORDER-TOP-STYLE: none; BORDER-RIGHT-STYLE: none; BORDER-LEFT-STYLE: none; HEIGHT: 20px; BACKGROUND-COLOR: transparent; BORDER-BOTTOM-STYLE: none"
														readOnly type="text" size="4" name="Text1" runat="server" Width="49px" BorderColor="#404040"
														BorderStyle="none" BorderWidth="0px" Height="18px"></TD>
												<TD><INPUT class="InputText" id="txtBooksAvlbl" style="WIDTH: 59px; BORDER-TOP-STYLE: none; BORDER-RIGHT-STYLE: none; BORDER-LEFT-STYLE: none; HEIGHT: 20px; BACKGROUND-COLOR: transparent; BORDER-BOTTOM-STYLE: none"
														readOnly type="text" size="4" name="Text1" runat="server" Width="49px" BorderColor="#404040"
														BorderStyle="none" BorderWidth="0px" Height="18px"></TD>
												<TD><INPUT class="InputText" id="txtReorderlvl" style="WIDTH: 59px; BORDER-TOP-STYLE: none; BORDER-RIGHT-STYLE: none; BORDER-LEFT-STYLE: none; HEIGHT: 20px; BACKGROUND-COLOR: transparent; BORDER-BOTTOM-STYLE: none"
														readOnly type="text" size="4" name="Text1" runat="server" Width="49px" BorderColor="#404040"
														BorderStyle="none" BorderWidth="0px" Height="18px"></TD>
												<TD><INPUT class="InputText" id="txtSafetylvl" style="WIDTH: 59px; BORDER-TOP-STYLE: none; BORDER-RIGHT-STYLE: none; BORDER-LEFT-STYLE: none; HEIGHT: 20px; BACKGROUND-COLOR: transparent; BORDER-BOTTOM-STYLE: none"
														readOnly type="text" size="4" name="Text1" runat="server" Width="49px" BorderColor="#404040"
														BorderStyle="none" BorderWidth="0px" Height="18px"></TD>
											</TR>
										</TABLE>
									</TD>
								</TR>
								<TR>
									<TD><asp:button id="cmdFirstClientpg" accessKey="[" runat="server" CssClass="InputButton" Width="20px"
											Height="20px" Text="<<"></asp:button>&nbsp;<asp:button id="cmdPrevClientpg" runat="server" CssClass="InputButton" Width="20px" Text="<"
											Height="20px" accessKey=","></asp:button>&nbsp; page &nbsp;
										<asp:label id="currentpg2" runat="server" Width="16px">1</asp:label>&nbsp;of&nbsp;&nbsp;
										<asp:label id="Totalpg2" runat="server" Width="19px"></asp:label>&nbsp;
										<asp:button id="cmdNextClientpg" runat="server" CssClass="InputButton" Width="20px" Text=">"
											Height="20px" accessKey="."></asp:button>&nbsp;<asp:button id="cmdLastClientpg" accessKey="]" runat="server" CssClass="InputButton" Width="20px"
											Height="20px" Text=">>"></asp:button></TD>
								</TR>
								<TR>
									<TD><asp:xml id="xmlClientSlipBooks" runat="server" TransformSource="css/TransferLocationSlipbooks.xslt"></asp:xml></TD>
								</TR>
							</TABLE>
						</TD>
						<TD vAlign="top" width="40%">
							<TABLE id="pnlClientSlipBooks" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; WIDTH: 279px; BORDER-BOTTOM: 1px solid; HEIGHT: 219px"
								cellSpacing="1" cellPadding="1" width="279" border="0" runat="server">
								<TR>
									<TD>Inv Id</TD>
									<TD style="HEIGHT: 22px"><INPUT class="InputText" id="txtInventoryId" style="WIDTH: 59px; HEIGHT: 20px" readOnly
											type="text" size="4" runat="server" Width="49px" BorderColor="#404040" BorderStyle="Solid" BorderWidth="1px"
											Height="18px" NAME="txtInventoryId"></TD>
								</TR>
								<TR>
									<TD>Instruction</TD>
									<TD style="HEIGHT: 22px"><INPUT class="InputText" id="txtInstruction" style="WIDTH: 184px; HEIGHT: 20px" readOnly
											type="text" size="25" name="txtInstruction" runat="server" BorderColor="#404040" BorderStyle="Solid" BorderWidth="1px"
											Height="18px"></TD>
								</TR>
								<TR>
									<TD>From Location
									</TD>
									<TD style="HEIGHT: 22px"><INPUT class="InputText" id="txtLocationId" style="WIDTH: 184px; HEIGHT: 20px" readOnly
											type="text" size="25" runat="server" BorderColor="#404040" BorderStyle="Solid" BorderWidth="1px" Height="18px"
											NAME="txtLocationId" maxLength="6"></TD>
								</TR>
								<TR>
									<TD>Book Size</TD>
									<TD style="HEIGHT: 22px"><INPUT class="InputText" id="txtBookSize" style="WIDTH: 63px; HEIGHT: 20px" readOnly type="text"
											size="5" runat="server" Width="59px" Height="19px" NAME="txtBookSize">&nbsp;&nbsp;</TD>
								</TR>
								<TR>
									<TD>From Slip
									</TD>
									<TD style="HEIGHT: 22px"><INPUT class="InputText" id="txtSeries1" style="WIDTH: 63px; HEIGHT: 20px; TEXT-ALIGN: right"
											readOnly type="text" size="5" runat="server" Width="60px" BorderColor="Black" Height="18px" NAME="txtSeries1"><INPUT class="InputText" id="txtFromSlipNo" onblur="calculateToSlipNo()" style="WIDTH: 121px; HEIGHT: 20px"
											type="text" size="14" runat="server" Width="108px" Height="18px" NAME="txtFromSlipNo"></TD>
								</TR>
								<TR>
									<TD>To Slip</TD>
									<TD style="HEIGHT: 22px"><INPUT class="InputText" id="txtSeries2" style="WIDTH: 64px; HEIGHT: 20px; TEXT-ALIGN: right"
											readOnly type="text" size="5" runat="server" Width="60px" BorderColor="Black" Height="18px" NAME="txtSeries2"><INPUT class="InputText" id="txtToSlipNo" style="WIDTH: 119px; HEIGHT: 20px" type="text"
											size="14" runat="server" Width="110px" Height="17px" NAME="txtToSlipNo"></TD>
								</TR>
								<TR>
									<TD style="WIDTH: 78px">No. Of&nbsp;&nbsp; Books</TD>
									<TD><INPUT class="InputText" id="txtNoOfBooks" onblur="calculateToSlipNo()" style="WIDTH: 64px; HEIGHT: 20px"
											type="text" size="5" runat="server" Width="59px" Height="19px" NAME="txtNoOfBooks"></TD>
								</TR>
								<TR>
									<TD style="WIDTH: 78px">To Location</TD>
									<TD><INPUT class="InputText" id="txtToLocationId" style="WIDTH: 119px; HEIGHT: 20px" type="text"
											size="14" runat="server" Width="113px" Height="18px" maxLength="6" NAME="txtToLocationId">&nbsp;<BUTTON class="InputButton" id="cmdSearchLocations" style="WIDTH: 21px; HEIGHT: 20px" onclick="cmdSearchLocations_onclick();"
											type="button" runat="server">...</BUTTON></TD>
								</TR>
								<TR>
									<TD style="WIDTH: 78px">Location&nbsp;Name</TD>
									<TD><INPUT class="InputText" id="txtToLocationName" style="WIDTH: 187px; HEIGHT: 20px" type="text"
											size="25" runat="server" NAME="txtToLocationName"></TD>
								</TR>
								<TR>
									<TD align="right" colSpan="4"><INPUT id="hdnSaveMode" style="WIDTH: 16px; HEIGHT: 20px" type="hidden" size="1" value="Save"
											name="hdnSaveMode" runat="server"> <INPUT class="inputbutton" id="cmdTrasnfer" style="WIDTH: 80px; HEIGHT: 21px" onclick="return validateEntry();"
											type="submit" value="Transfer" name="cmdSave" runat="server" accessKey="t"></TD>
								</TR>
							</TABLE>
						</TD>
					</TR>
				</TABLE>
			</form>
			<INPUT id="hdnHelpFileName" type="hidden" value="..\nsdl\help\1033\Help_Slip_inventory.htm"
				name="hdnHelpFileName">
		</div>
		<div id="DivToggleErros" style="DISPLAY: none; Z-INDEX: 102; LEFT: 550px; COLOR: #ff0033; POSITION: absolute; TOP: 5px; BACKGROUND-COLOR: gainsboro"
			runat="server"><span id="s1" style="CURSOR: hand" onclick="HideErrors();" runat="server"><u>Hide 
					Errors</u></span>
		</div>
		<div id="divErrors" style="DISPLAY: none; Z-INDEX: 102; LEFT: 550px; COLOR: #ff0033; POSITION: absolute; TOP: 18px; BACKGROUND-COLOR: gainsboro"
			runat="server"></SPAN></div>
	</BODY>
</HTML>
