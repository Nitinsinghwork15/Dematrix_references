<%@ Page language="c#" Codebehind="IssueSlipBooksToClients.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.IssueSlipBookToClients" %>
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
		document.all("txtClientId").maxLength=16;
		document.all("cmdSearchClients").disabled=false; 
		document.all("txtClientId").onkeypress = new Function ("eventHandler('SLIP')") ;	
		
	}
	function optClient_Click()
	{
		document.all("txtClientId").maxLength=8;
		document.all("cmdSearchClients").disabled=false;
		document.all("txtClientId").onkeypress = new Function ("eventHandler('NUMBER')") ;	
	}

function optDDPI_Click()
	{
		document.all("txtClientId").maxLength=16;
		document.all("cmdSearchClients").disabled=false; 
		document.all("txtClientId").onkeypress = new Function ("eventHandler('SLIP')") ;	
		
	}


// added by jigar on 13-dec-2005
	function getSignatureClientId()
	{
		return document.all("txtClientId").value;
	}
//end	
	function cmdSearchLocations1_onclick() 
	{
		var sUserId; 
		//sUserId = document.all("hdnSessionUserId").value;
		var retVal;
		retVal = 
		window.showModalDialog("../Core/frameLocationHelpList.htm"); 
		if(retVal != null)
		{ document.all("txtSearchLocationId").value=retVal.LocationId; 
		}
	}
	
	function SelectMatchRecord()
	{
	try{SelectRecord();} 
	catch(e){}
	}

	function ShowRowClientSlipBooks()
	{ 
	document.all("rowLocationInfo").style.display="none";
	document.all("rowClientSlipBooks").style.display="block";
	}
	
	function ClearFilter()
	{
	document.all("txtSearchFromDate").value="dd/mm/yyyy";
	document.all("txtSearchToDate").value="dd/mm/yyyy";
	document.all("txtUserId").value="";
	document.all("txtSearchSeries").value="";
	document.all("txtsearchFromSlip").value="";
	document.all("txtSearchToSlip").value="";
	document.all("txtSearchLocationId").value="";
	}

function cmdSearchClients_OnClick()
{ 
if(document.all("optClient").checked==true)
{
var InstCode = document.all("hdnInstCode").value;
var oArg = new Object();
if((InstCode == "C") ||(InstCode == "G") ||(InstCode == "V") ||(InstCode == "R")) 
{
oArg.AcctType = "CM" ;
}
else if((InstCode == "A") ||(InstCode == "B") ||(InstCode == "W")) 
{
oArg.AcctType = "NonCM" ;
}
else
{
oArg.AcctType = "All" ;
}

 var retVal; 
 retVal = window.showModalDialog("FrameBOClientHelpList.htm",oArg); 
	if(retVal != null)
	{
	document.all("txtClientId").value=retVal.ClientId;
	document.all("txtClientShortName").value=retVal.FirstHolderName; 
	}
	
}
else if(document.all("optPOA").checked==true)
{
	var retVal; 
	retVal = window.showModalDialog("FramePOAHelpList.htm"); 
	if(retVal == null)
		{
			return;
		}	 
	document.all("txtClientId").value=retVal.SchemeCode;
	document.all("txtClientShortName").value=retVal.SchemeDesc;
}
//byp start


else if(document.all("optDDPI").checked==true)
{
	var retVal; 
	retVal = window.showModalDialog("FrameDDPIHelpList.htm"); 
	if(retVal == null)
		{
			return;
		}	 
	document.all("txtClientId").value=retVal.SchemeCode;
	document.all("txtClientShortName").value=retVal.SchemeDesc;
}

//end


} 


function validateNoOfBooks()
 {
  var  BookNoLen = document.all("txtNoOfBooks").value;
	 var ActualBookNo = document.all("hdnNoOfBooks").value * 1;
	 var ReqBookNo= document.all("txtNoOfBooks").value * 1; 
	 var FromSipNo= document.all("txtFromSlipNo").value * 1; 
	 var ToSipNo= document.all("txtToSlipNo").value * 1; 
     var BookSize= document.all("txtBookSize").value * 1; 
     var diff = ToSipNo - FromSipNo
 
  if((ReqBookNo == 0) || (BookNoLen=='')) 
	{ 
	return false;
	}
  if(ReqBookNo <= ActualBookNo)
	{
		if((diff / BookSize) > BookNoLen)
		{
		return false;
		}
	return true;
	} 
	else
	{ 
		return false;
	} 
 }
function isSlipNoInRange(SlipNo)
{
	var SeriesLen = document.all("hdnSeriesLen").value * 1;
	var NoLen = document.all("hdnNumberLen").value * 1;
	var FromSlip = document.all("hdnFromSlipNo").value * 1;
	var ToSlip = document.all("hdnToSlipNo").value * 1;
	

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


function validateFromSlipNo()
{
if(document.all("txtFromSlipNo").value.length != document.all("hdnNumberLen").value) 
{ 
 return false;
} 
return true; 
} 

function validateToSlipNo() 
{ 
 if(document.all("txtToSlipNo").value.length != 
document.all("hdnNumberLen").value) 
{ 
return false;
 } 
return true; 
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

function validateSlipSearchInputs()
{
	var sErrors = "";
	var SlipNo = trim(document.all("txtSlipNo").value);
	if(SlipNo.length !=0)
	{
		var SlotStart = document.all("txtRangeFromNo").value * 1;
		var SlotEnd = document.all("txtRangeToNo").value * 1;
	if((SlipNo * 1< SlotStart * 1) || (SlipNo * 1 > SlotEnd * 1))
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
	var sErrors = "";
	if(document.all("optClient").checked==true)
	{
		if(!GET_DECRIPTION_FOR_CODE('OUTSTANDING','OUTSTANDING',document.all('txtClientId').value,''))
		{	
			return false;
		}
		
	}

if(document.all("optClient").checked==true)
{
	if(!ValidateClientId())
	{	 
		sErrors = sErrors + "<LI>" +"Invalid Client Id"; 
	}
	else
	{	 
		var BookSize = document.all("txtBookSize").value;
		var NoOfBooks =document.all("txtNoOfBooks").value;
		var FromSlipNo =document.all("txtFromSlipNo").value;
		var ToSlipNo = document.all("txtToSlipNo").value;
		var Allow_get="";
		Allow_get=getKeyValueSetting('CHECKSLIPUSAGE','NSDL') ;
		
		if(Allow_get != "FALSE")
		{		
		    GET_DECRIPTION_FOR_CODE('ISSUESLIP', 'HOLDER', document.all("txtClientId").value, 'txtClientName,txtSecondHolderName,txtThirdHolderName,hdnAcctType');
				
				if(document.all("hdnAcctType").value=="00")
				{
					if((BookSize * 1)*(NoOfBooks * 1) > (20 * 1) )
						{
							sErrors = sErrors + "<LI>" +"Could not Issue More than 20 Slips for Individual Account";
						}
					else
					{
						if(((ToSlipNo * 1)+1)-(FromSlipNo * 1) > (20 * 1) )
						{
							sErrors = sErrors + "<LI>" +"Could not Issue More than 20 Slips for Individual Account";
						}
					}
				}

				if(document.all("hdnAcctType").value=="01")
				{
					if((BookSize * 1)*(NoOfBooks * 1) > ( 100 * 1) )
						{
							sErrors = sErrors + "<LI>" +"Could not Issue More than 100 Slips for Corporate Account";
						}
					else
					{	
						if(((ToSlipNo * 1)+1)-(FromSlipNo * 1) > ( 100 * 1) )
						{
							sErrors = sErrors + "<LI>" +"Could not Issue More than 100 Slips for Corporate Account";
						}
					}
				}				
                    
		}
	}
}

if (document.getElementById("hdnAddConfirmation").value != ""
 && document.getElementById("trAddressconfirmation").style.display != "none"
 && document.getElementById("chkAddressConfirmation").checked == false) {
    sErrors = sErrors + "<LI>" + "Please select Address Confirmation, Last Modification is on " + document.getElementById("hdnAddConfirmation").value;

}

if(document.all("cmdSave").value != "Save")
{
	if(document.all("hdnNoOfBooks").value < document.all("txtNoOfBooks").value)
	{
		//sErrors = sErrors + "<LI>" +"If You want to increase No Of books then Delete the entry and ReEnter ";
		alert("If You want to increase No Of books then Delete the entry and ReEnter") ;
		return false;
	}
}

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
				sErrors = sErrors + "<LI>" +"From Slip No. should be a book start page no";
				}
			}
	
		if(!isSlipNoInRange(document.all("txtToSlipNo").value * 1))
			sErrors = sErrors + "<LI>" +"To Slip No not In range";
			else
			{
				if(!isSlipNoMod(document.all("txtToSlipNo").value *1 + 1 ))
				{
				sErrors = sErrors + "<LI>" +"To Slip No. should be a book end page no";
				}
			}
	

 
 if(!validateLevels())
 {
      //sErrors = sErrors + "<LI>" +"Can not issue books as stock is below safety level."; 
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
	//alert(document.all("hdnNoOfBooks").value); 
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
var InvId=document.all("hdnInvId").value ; 
  if(InvId == '') 
	return (false); 
 else
    return (true); 
}

function ValidateClientId()
{
if(document.all("txtClientId").value.length == 0)
	return false;
else
	return true;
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

if((FromDate != '"dd/mm/yyyy"') && (ToDate == '"dd/mm/yyyy"'))
	Errors = Errors + "<LI> Missing Search Filter To Date";

if((FromDate == '"dd/mm/yyyy"') && (ToDate != '"dd/mm/yyyy"'))
	Errors = Errors + "<LI> Missing Search Filter From Date ";


	if(!ValidateDate(FromDate))
		Errors = Errors + "<LI> Invalid Serach Filter From Date";
			
	if(!ValidateDate(ToDate))
		Errors = Errors + "<LI> Invalid Serach Filter To Date";			
		
	if((isDate(FromDate,'"dd/mm/yyyy"')) && isDate(ToDate,'"dd/mm/yyyy"'))		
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

function ValidateAdvSearchInputs()
{
var Errors ="";
var SlipSeries = trim(document.all("txtSearchSeries").value);
var FromSlip = trim(document.all("txtsearchFromSlip").value);
var InstCode = document.all("lstSearchInstType").value; 

if(InstCode.length == 0)
	Errors = Errors + "<LI> Invalid Instruction Code";
	
//if(SlipSeries


if(FromSlip.length == 0) 
	Errors = Errors + "<LI> Missing Slip No";

	if(Errors != "")
	{
		ShowErros(Errors);
		Errors="";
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


function addhandlers(f)
{
	try{document.all("lstSearchInstType").focus();} 
	catch(e){document.all("txtClientId").focus();}
	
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
				 e.name == "txtClientId" ||
				 e.name == "txtRequisitionId" ||
				 e.name == "txtSlipNo"
        		)
        {        
			e.onkeypress = new Function ("eventHandler('NUMBER')") ;	
        }
           else if (e.name == "txtSeries")
		 {        
				e.onkeypress = new Function ("eventHandler('SLIP')") ;	
		 } 
		 else if (e.name == "txtSearchSeries" || e.name == "txtUserId" )
		 {        
				e.onkeypress = new Function ("eventHandler('FILTER')") ;	
		 } 
		else if (e.name == "txtSearchFromDate" ||
					e.name == "txtSearchToDate" ||
					e.name == "txtIssueOn")
		{        
			e.onkeydown = new Function("date_onkeydown();");			
		} 
			
		}      
		 return true ;
	}
	function body_onload()
	{
		document.all("DivLostRange").style.display="none";
		document.all("DivLostRange").style.visibility="hidden";
		document.all("spnLostRange").innerText= "";
	}
	
	/*function CmdSave_OnClick()
	{
		alert();
		if(document.all("optClient").checked ==true)
		{
				if(!GET_DECRIPTION_FOR_CODE('OUTSTANDING','OUTSTANDING',document.all('txtClientId').value,''))
				{
					return false;
				}
		}
	
	}*/
	
function Validate_USBI()
	{
		var sErrors = "";
		if(document.all("txtIssueID").value == "")
			sErrors += "Please enter Issue ID<br/>";
		if(document.all("txtFromSlipNo").value == "")
			sErrors += "Please enter From Slip Number<br/>";
		if(document.all("txtToSlipNo").value == "")
			sErrors += "Please enter To Slip Number<br/>";
		if(sErrors != "")
		{
			document.all("divErrors").innerHTML = sErrors;
			document.all("divErrors").style.display="block";
			document.all("divErrors").style.visibility="visible";
			return false;
		}
	}
	
	function ClientId_OnChange()
{
	   
		document.all("txtClientShortName").value="";
		
		if(document.all("optClient").checked ==true)
		{
		    document.getElementById("hdnAddConfirmation").value = "";
		    if (!GET_DECRIPTION_FOR_CODE('ISSUESLIP', 'HOLDER', document.all("txtClientId").value, 'txtClientShortName,txtSecondHolderName,txtThirdHolderName,hdnAcctType,,hdnAddConfirmation'))
		    {		        
		        if (document.getElementById("hdnAddConfirmation").value != "") {
		            document.getElementById("trAddressConfirmation").style.display="block";
		            alert("Client Address Last modified on " + document.getElementById("hdnAddConfirmation").value + ", Please Confirm");
		        } else {
		            document.getElementById("trAddressConfirmation").style.display = "none";
		            document.getElementById("chkAddressConfirmation").checked = false;
		        }
					return false;
			}
				
		}
	
	}
		</script>
	</HEAD>
	<BODY language="javascript" onload="InitializeMenuArea();addhandlers(document.all);SelectMatchRecord();body_onload();">
		<div id="DivToggleErros" style="DISPLAY: none; Z-INDEX: 102; LEFT: 550px; COLOR: #ff0033; POSITION: absolute; TOP: 5px; BACKGROUND-COLOR: gainsboro"
			runat="server"><span id="s1" style="CURSOR: hand" onclick="HideErrors();" runat="server"><u>Hide 
					Errors</u></span>
		</div>
		<div id="divErrors" style="DISPLAY: none; Z-INDEX: 103; LEFT: 550px; COLOR: #ff0033; POSITION: absolute; TOP: 18px; BACKGROUND-COLOR: gainsboro"
			runat="server"></SPAN></div>
		<div style="Z-INDEX: 1; LEFT: 35px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 10px">
			<FORM id="IssueSlipBookToClients" method="post" runat="server">
                <input type="hidden" id="hdnAddConfirmation" />   
				<TABLE id="Table4" cellSpacing="1" cellPadding="1" width="100%" border="0">
					<TR>
						<TD><asp:label id="lblTitle" runat="server" CssClass="pagetitle" Font-Size="X-Small" Font-Bold="True"
								Width="235px">Issue SlipBooks</asp:label>&nbsp;
							<asp:textbox id="txtRangeSeries" runat="server" Width="34px" Height="18px"></asp:textbox><asp:textbox id="txtRangeFromNo" runat="server" Width="36px" Height="18px"></asp:textbox>&nbsp;
							<asp:textbox id="txtRangeToNo" runat="server" Width="34px" Height="18px"></asp:textbox></TD>
					</TR>
					<TR>
						<TD><asp:label id="lblMessage" runat="server" Width="365px" ForeColor="Red"></asp:label><INPUT id="hdnSelectedPanel" style="WIDTH: 13px; HEIGHT: 16px" type="hidden" size="1" runat="server">
							<INPUT id="hdnInvId" style="WIDTH: 13px; HEIGHT: 15px" type="hidden" size="1" runat="server">
							<INPUT id="hdnInstType" style="WIDTH: 13px; HEIGHT: 15px" type="hidden" size="1" runat="server">
							<INPUT id="hdnLocationId" style="WIDTH: 13px; HEIGHT: 15px" type="hidden" size="1" runat="server">
							<INPUT id="hdnFromSlipNo" style="WIDTH: 13px; HEIGHT: 15px" type="hidden" size="1" name="Hidden1"
								runat="server"> <INPUT id="hdnToSlipNo" style="WIDTH: 13px; HEIGHT: 15px" type="hidden" size="1" name="Hidden2"
								runat="server"> <INPUT id="hdnNoOfBooks" style="WIDTH: 13px; HEIGHT: 15px" type="hidden" size="1" name="Hidden3"
								runat="server"> <INPUT id="hdnSeriesLen" style="WIDTH: 12px; HEIGHT: 15px" type="hidden" size="1" runat="server">
							<INPUT id="hdnNumberLen" style="WIDTH: 13px; HEIGHT: 15px" type="hidden" size="1" runat="server">
							<INPUT id="hdnClientId" style="WIDTH: 14px; HEIGHT: 15px" type="hidden" size="1" name="Hidden1"
								runat="server"> <INPUT id="hdnGetDetails" style="WIDTH: 14px; HEIGHT: 19px" type="hidden" size="1" name="Hidden1"
								runat="server"> <INPUT id="hdnInstCode" style="WIDTH: 14px; HEIGHT: 15px" type="hidden" size="1" name="Hidden1"
								runat="server"> <INPUT id="hdnLastModifiedOn" style="WIDTH: 14px; HEIGHT: 15px" type="hidden" size="1"
								name="Hidden1" runat="server"></TD>
					</TR>
				</TABLE>
				<TABLE width="100%">
					<TR>
						<TD vAlign="top">
							<TABLE id="pnlSearch" style="BORDER-RIGHT: lightsteelblue 1px solid; BORDER-TOP: lightsteelblue 1px solid; BORDER-LEFT: lightsteelblue 1px solid; BORDER-BOTTOM: lightsteelblue 1px solid"
								cellSpacing="1" cellPadding="1" width="100%" runat="server">
								<TR>
									<TD align="left">Instruction</TD>
									<TD align="left" colSpan="4"><SELECT id="lstSearchInstType" style="WIDTH: 220px" name="lstSearchInstType" runat="server"></SELECT>&nbsp;Slip&nbsp;Series
										<INPUT class="InputText" id="txtSearchSeries" style="WIDTH: 63px; HEIGHT: 20px" maxLength="8"
											size="5" name="txtSearchSeries" runat="server"> From <INPUT class="InputText" id="txtsearchFromSlip" style="WIDTH: 90px; HEIGHT: 20px" maxLength="16"
											onchange="CopyTo(this.value,'txtSearchToSlip');" size="8" name="txtsearchFromSlip" runat="server">
										To <INPUT class="InputText" id="txtSearchToSlip" style="WIDTH: 90px; HEIGHT: 20px" maxLength="16"
											size="22" name="txtSearchToSlip" runat="server"></TD>
									<td></td>
								</TR>
								<TR>
									<TD align="left"></TD>
									<TD align="left"></TD>
									<TD align="left"></TD>
									<TD align="right" colSpan="3"><INPUT id="hdnUserId" style="WIDTH: 12px; HEIGHT: 19px" type="hidden" size="1" name="Hidden1"
											runat="server"><INPUT class="InputButton" id="cmdAdvSearch" style="WIDTH: 80px; HEIGHT: 21px" accessKey="i"
											onclick="return ValidateAdvSearchInputs();" type="submit" value="Issue" name="cmdSearch" runat="server">&nbsp;<INPUT class="inputbutton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 21px" accessKey="c"
											onclick="ClearFilter()" type="button" value="Clear" name="cmdClear"></TD>
								</TR>
								<TR style="DISPLAY: none">
									<TD align="left">Issued By</TD>
									<TD align="left"><INPUT class="InputText" id="txtUserId" style="WIDTH: 143px; HEIGHT: 20px" maxLength="8"
											size="18" name="txtUserId" runat="server">&nbsp;<BUTTON class="InputButton" id="txtSearchUser" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchUsers_onclick();"
											name="cmdSaveBtn" type="button" runat="server">...</BUTTON>
									</TD>
									<TD>Date&nbsp;From</TD>
									<TD width="10%"><INPUT class="InputText" id="txtSearchFromDate" style="HEIGHT: 20px" maxLength="10" size="12"
											value="dd/mm/yyyy" name="txtSearchFromDate" runat="server"></TD>
									<TD width="4%">To</TD>
									<TD><INPUT class="InputText" id="txtSearchToDate" style="WIDTH: 86px; HEIGHT: 20px" maxLength="10"
											size="12" value="dd/mm/yyyy" name="txtSearchToDate" runat="server"></TD>
								</TR>
								<TR style="DISPLAY: none">
									<TD align="left">Location Id</TD>
									<TD id="txtSearchLocation" align="left"><INPUT class="InputText" id="txtSearchLocationId" style="WIDTH: 143px; HEIGHT: 20px" readOnly
											maxLength="20" size="18" name="txtSearchLocationId" runat="server">&nbsp;<BUTTON class="InputButton" id="Button1" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchLocations1_onclick();"
											name="cmdSaveBtn" type="button" runat="server">...</BUTTON></TD>
									<TD align="left"></TD>
									<TD align="left"></TD>
									<TD style="WIDTH: 18px" align="left"></TD>
									<TD align="right">&nbsp;</TD>
								</TR>
							</TABLE>
						</TD>
					</TR>
					<TR>
						<TD vAlign="top">
							<TABLE width="100%" style="BORDER-RIGHT: lightsteelblue 1px solid; BORDER-TOP: lightsteelblue 1px solid; BORDER-LEFT: lightsteelblue 1px solid; BORDER-BOTTOM: lightsteelblue 1px solid"
								id="pnlInvDetails" runat="server">
								<TR>
									<TD vAlign="top">
										<TABLE id="Table2" style="BORDER-RIGHT: lightsteelblue 1px solid; BORDER-TOP: lightsteelblue 1px solid; BORDER-LEFT: lightsteelblue 1px solid; WIDTH: 464px; BORDER-BOTTOM: lightsteelblue 1px solid; HEIGHT: 198px"
											cellSpacing="1" cellPadding="1" width="464" border="1">
											<TR>
												<TD></TD>
											</TR>
											<TR>
												<TD vAlign="top">
													<TABLE id="Table5" style="WIDTH: 100%" borderColor="silver">
														<TR bgColor="silver">
															<TD colSpan="4"><STRONG>BOOKS</STRONG></TD>
															<TD colSpan="2"><STRONG>LEVELS</STRONG></TD>
														</TR>
														<TR bgColor="silver">
															<TD style="HEIGHT: 15px">Book Size</TD>
															<TD style="HEIGHT: 15px">Total</TD>
															<TD style="HEIGHT: 15px">Issued</TD>
															<TD style="HEIGHT: 15px">Available</TD>
															<TD style="HEIGHT: 15px">Reorder</TD>
															<TD style="HEIGHT: 15px">Safety</TD>
														</TR>
														<TR bgColor="#aabbcc">
															<td><INPUT class="InputText" id="txtSize" style="WIDTH: 59px; BORDER-TOP-STYLE: none; BORDER-RIGHT-STYLE: none; BORDER-LEFT-STYLE: none; HEIGHT: 20px; BACKGROUND-COLOR: transparent; BORDER-BOTTOM-STYLE: none"
																	readOnly type="text" size="4" name="Text1" runat="server" Width="49px" Height="18px"
																	BorderWidth="0px" BorderStyle="none" BorderColor="#404040"></td>
															<TD><INPUT class="InputText" id="txtTotalBooks" style="WIDTH: 59px; BORDER-TOP-STYLE: none; BORDER-RIGHT-STYLE: none; BORDER-LEFT-STYLE: none; HEIGHT: 20px; BACKGROUND-COLOR: transparent; BORDER-BOTTOM-STYLE: none"
																	readOnly type="text" size="4" name="Text1" runat="server" Width="49px" Height="18px"
																	BorderColor="#404040" BorderStyle="none" BorderWidth="0px"></TD>
															<TD><INPUT class="InputText" id="txtBooksIssued" style="WIDTH: 59px; BORDER-TOP-STYLE: none; BORDER-RIGHT-STYLE: none; BORDER-LEFT-STYLE: none; HEIGHT: 20px; BACKGROUND-COLOR: transparent; BORDER-BOTTOM-STYLE: none"
																	readOnly type="text" size="4" name="Text1" runat="server" Width="49px" Height="18px"
																	BorderColor="#404040" BorderStyle="none" BorderWidth="0px"></TD>
															<TD><INPUT class="InputText" id="txtBooksAvlbl" style="WIDTH: 59px; BORDER-TOP-STYLE: none; BORDER-RIGHT-STYLE: none; BORDER-LEFT-STYLE: none; HEIGHT: 20px; BACKGROUND-COLOR: transparent; BORDER-BOTTOM-STYLE: none"
																	readOnly type="text" size="4" name="Text1" runat="server" Width="49px" Height="18px"
																	BorderColor="#404040" BorderStyle="none" BorderWidth="0px"></TD>
															<TD><INPUT class="InputText" id="txtReorderlvl" style="WIDTH: 59px; BORDER-TOP-STYLE: none; BORDER-RIGHT-STYLE: none; BORDER-LEFT-STYLE: none; HEIGHT: 20px; BACKGROUND-COLOR: transparent; BORDER-BOTTOM-STYLE: none"
																	readOnly type="text" size="4" name="Text1" runat="server" Width="49px" Height="18px"
																	BorderColor="#404040" BorderStyle="none" BorderWidth="0px"></TD>
															<TD><INPUT class="InputText" id="txtSafetylvl" style="WIDTH: 59px; BORDER-TOP-STYLE: none; BORDER-RIGHT-STYLE: none; BORDER-LEFT-STYLE: none; HEIGHT: 20px; BACKGROUND-COLOR: transparent; BORDER-BOTTOM-STYLE: none"
																	readOnly type="text" size="4" name="Text1" runat="server" Width="49px" Height="18px"
																	BorderColor="#404040" BorderStyle="none" BorderWidth="0px"></TD>
														</TR>
													</TABLE>
												</TD>
											</TR>
											<TR>
												<TD><asp:button id="cmdFirstClientpg" accessKey="[" runat="server" CssClass="InputButton" Width="20px"
														Height="20px" Text="<<"></asp:button><asp:button id="cmdPrevClientpg" accessKey="," runat="server" CssClass="InputButton" Width="20px"
														Height="20px" Text="<"></asp:button>Page
													<asp:textbox id="currentpg2" runat="server" Width="28px" Height="16px" BorderWidth="0px" BackColor="Transparent">1</asp:textbox>of&nbsp;
													<asp:label id="Totalpg2" runat="server" Width="19px"></asp:label>&nbsp;
													<asp:button id="cmdNextClientpg" accessKey="." runat="server" CssClass="InputButton" Width="20px"
														Height="20px" Text=">"></asp:button><asp:button id="cmdLastClientpg" accessKey="]" runat="server" CssClass="InputButton" Width="20px"
														Height="20px" Text=">>"></asp:button>&nbsp;Slip No&nbsp; <INPUT class="InputText" id="txtSlipNo" style="WIDTH: 76px; HEIGHT: 20px" maxLength="16"
														size="7" name="txtSlipNo" runat="server">&nbsp; <INPUT class="InputButton" id="cmdSearchSlipNo" style="WIDTH: 49px; HEIGHT: 21px" accessKey="e"
														onclick="return validateSlipSearchInputs();" type="submit" value="Search" name="cmdSearch" runat="server"></TD>
											</TR>
											<TR>
												<TD><asp:xml id="xmlClientSlipBooks" runat="server" TransformSource="css/InventoryClients.xslt"></asp:xml></TD>
											</TR>
										</TABLE>
										&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
									</TD>
									<TD valign="top" align="right">
										<TABLE id="pnlClientSlipBooks" style="BORDER-RIGHT: lightsteelblue 1px solid; BORDER-TOP: lightsteelblue 1px solid; BORDER-LEFT: lightsteelblue 1px solid; WIDTH: 279px; BORDER-BOTTOM: lightsteelblue 1px solid; HEIGHT: 219px"
											cellSpacing="1" cellPadding="1" width="279" border="0" runat="server">
											<TR style="DISPLAY: none">
												<TD style="WIDTH: 78px; HEIGHT: 22px">Inv Id</TD>
												<TD style="HEIGHT: 22px"><INPUT class="InputText" id="txtInventoryId" style="WIDTH: 59px; HEIGHT: 20px" readOnly
														type="text" size="4" name="txtInventoryId" runat="server" Width="49px" Height="18px" BorderColor="#404040"
														BorderStyle="Solid" BorderWidth="1px">&nbsp;</TD>
											</TR>
											<TR>
												<TD style="WIDTH: 78px; HEIGHT: 22px">Instruction</TD>
												<TD style="HEIGHT: 22px"><INPUT class="InputText" id="txtInstruction" style="WIDTH: 184px; HEIGHT: 20px" readOnly
														type="text" size="25" name="txtInstruction" runat="server" Height="18px" BorderColor="#404040" BorderStyle="Solid"
														BorderWidth="1px"></TD>
											</TR>
											<TR>
												<TD style="WIDTH: 78px; HEIGHT: 22px">Book Size</TD>
												<TD style="HEIGHT: 22px"><INPUT class="InputText" id="txtBookSize" style="WIDTH: 63px; HEIGHT: 20px" readOnly type="text"
														size="5" name="txtBookSize" runat="server" Width="59px" Height="19px">&nbsp;&nbsp;</TD>
											</TR>
											<TR>
												<TD style="WIDTH: 78px; HEIGHT: 22px">No. Of&nbsp;&nbsp; Books</TD>
												<TD style="HEIGHT: 22px"><INPUT class="InputText" id="txtNoOfBooks" onblur="calculateToSlipNo()" style="WIDTH: 64px; HEIGHT: 20px"
														type="text" maxLength="8" size="5" name="txtNoOfBooks" runat="server" Width="59px" Height="19px"></TD>
											</TR>
											<TR>
												<TD style="WIDTH: 78px; HEIGHT: 22px">From Slip
												</TD>
												<TD style="HEIGHT: 22px"><INPUT class="InputText" id="txtSeries1" style="WIDTH: 63px; HEIGHT: 20px; TEXT-ALIGN: right"
														readOnly type="text" size="5" name="txtSeries1" runat="server" Width="60px" Height="18px" BorderColor="Black">
													<INPUT class="InputText" id="txtFromSlipNo" onblur="calculateToSlipNo()" style="WIDTH: 121px; HEIGHT: 20px"
														type="text" maxLength="16" size="14" name="txtFromSlipNo" runat="server" Width="108px"
														Height="18px"></TD>
											</TR>
											<TR>
												<TD style="WIDTH: 78px; HEIGHT: 22px">To Slip</TD>
												<TD style="HEIGHT: 22px"><INPUT class="InputText" id="txtSeries2" style="WIDTH: 64px; HEIGHT: 20px; TEXT-ALIGN: right"
														readOnly type="text" size="5" name="txtSeries2" runat="server" Width="60px" Height="18px" BorderColor="Black">
													<INPUT class="InputText" id="txtToSlipNo" style="WIDTH: 120px; HEIGHT: 20px" readOnly type="text"
														maxLength="16" size="14" name="txtToSlipNo" runat="server" Width="110px" Height="17px"></TD>
											</TR>
											<TR>
												<TD style="WIDTH: 78px; HEIGHT: 22px">Issue Type</TD>
												<TD style="HEIGHT: 22px"><INPUT id="optClient" type="radio" CHECKED name="optIssueType" runat="server" onclick="optClient_Click()">&nbsp;Client&nbsp;
													<INPUT id="optPOA" type="radio" name="optIssueType" runat="server" onclick="optPOA_Click()">&nbsp;POA     <%--</TD>--%>



                                                 <%--  //byp--%>

                                                    <INPUT id="optDDPI"  type="radio" value="optDDPI" name="optIssueType"
														runat="server"  onclick="optDDPI_Click()">DDPI&nbsp;&nbsp;</TD>


											</TR>
											<TR>
												<TD style="WIDTH: 78px">Client/POA Id/DDPI</TD>
												<TD><INPUT class="InputText" id="txtClientId" style="WIDTH: 100px; HEIGHT: 20px" type="text"
														maxLength="8" size="9" name="txtClientId" onblur="ClientId_OnChange();" runat="server"
														Width="113px" Height="18px">&nbsp;<BUTTON class="InputButton" id="cmdSearchClients" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchClients_OnClick();"
														type="button">...</BUTTON></TD>
											</TR>
											<TR>
												<TD style="WIDTH: 78px">Name</TD>
												<TD><INPUT class="InputText" id="txtClientShortName" style="WIDTH: 187px; HEIGHT: 20px" readOnly
														type="text" size="25" name="txtClientShortName" runat="server"></TD>
											</TR>
											<TR>
												<TD style="WIDTH: 78px">Requisition ID</TD>
												<TD><INPUT class="InputText" id="txtRequisitionId" style="WIDTH: 100px; HEIGHT: 20px" type="text"
														maxLength="8" size="9" name="txtRequisitionId" runat="server" Width="113px" Height="18px"></TD>
											</TR>
											<TR>
												<TD style="WIDTH: 78px">Issue ID</TD>
												<TD><INPUT class="InputText" id="txtIssueID" style="WIDTH: 100px; HEIGHT: 20px" readOnly type="text"
														maxLength="8" size="9" name="txtIssueID" runat="server" Width="113px" Height="18px"></TD>
											</TR>
											<TR>
												<TD style="WIDTH: 78px">Issue On</TD>
												<TD><INPUT class="InputText" id="txtIssueOn" style="HEIGHT: 20px" maxLength="10" size="12"
														value="dd/mm/yyyy" name="txtIssueOn" runat="server"></TD>
											</TR>
                                            <TR id="trAddressConfirmation" style="display:none;">
                                                <td>Address Confirmation</td>
                                                <td><input type="checkbox" id="chkAddressConfirmation" name="chkAddressConfirmation" checked runat="server"/></td>
                                            </TR>
											<TR>
													<TD colSpan="2">
														<div id="DivOprInfo">&nbsp;</div>
													</TD>
												</TR>
											<TR>
												<TD colSpan="2">
													<INPUT class="InputText" id="txtLocationId" style="DISPLAY: none; WIDTH: 184px; HEIGHT: 20px"
																readOnly type="text" size="25" name="txtLocationId" runat="server" Height="18px" BorderColor="#404040"
																BorderStyle="Solid" BorderWidth="1px">
													
												</TD>
											</TR>
											<TR>
												<TD align="right" colSpan="4"><INPUT id="hdnAcctType" style="WIDTH: 16px; HEIGHT: 20px" type="hidden" size="1" name="hdnAcctType"
														runat="server"><INPUT id="hdnSaveMode" style="WIDTH: 16px; HEIGHT: 20px" type="hidden" size="1" value="Save"
														name="hdnSaveMode" runat="server"> <INPUT class="inputbutton" id="cmdSave" style="WIDTH: 80px; HEIGHT: 20px" accessKey="s"
														onclick="return validateEntry();" type="submit" value="Save" name="cmdSave" runat="server">
													<asp:button id="cmdDelete" accessKey="d" runat="server" CssClass="InputButton" Width="80px"
														Height="20" Text="Delete" Enabled="False"></asp:button></TD>
											</TR>
											<TR>
												<td align="right" colSpan="2"><INPUT class="inputbutton" id="cmdUnathorizedBookIssuance" style="WIDTH: 191px; HEIGHT: 18px"
														onclick="return Validate_USBI();" type="submit" value="Unathorized Slip Book Issuance" name="cmdUnathorizedBookIssuance"
														runat="server">
												</td>
											</TR>
										</TABLE>
										<div id="DivLostRange" style="DISPLAY: none; COLOR: #ff0033; BOTTOM: 5px; BACKGROUND-COLOR: gainsboro"
											runat="server">
											<span id="spnLostRange" runat="server">LostRange</span>
										</div>
										&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
									</TD>
								</TR>
							</TABLE>
						</TD>
					</TR>
				</TABLE>
			</FORM>
			<INPUT id="hdnHelpFileName" type="hidden" value="..\nsdl\help\1033\Help_Slip_inventory.htm"
				name="hdnHelpFileName">
		</div>
	</BODY>
</HTML>
