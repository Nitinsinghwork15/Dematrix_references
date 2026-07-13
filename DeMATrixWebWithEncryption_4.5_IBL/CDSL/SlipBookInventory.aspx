<%@ Page language="c#" Codebehind="SlipBookInventory.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.SlipBookInventory" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
  <HEAD>
		<title>SlipBookInventory</title>
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tab&#9;&#9;sheet.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<script>
			var countForGeneral=0;
			function cmdDelete_OnClick()
			{
			var RetVal = confirm("Are you sure, you want to delete an entry");
			return RetVal;
			}
			
			function fToggleFilterTbl()
			{
				var ele = document.all('tblFilter');			
				if (ele.style.display == 'none')
				{
					ele.style.display = 'block';
					document.all("cmdFilterToggle").value = "-";
				}
				else 
				{
					ele.style.display = 'none';
					document.all("cmdFilterToggle").value = "+";
				}		
			}
			function fHideFilterTbl()
			{
					var ele = document.all('tblFilter');			
					ele.style.display = 'none';
					ele.style.visibility = 'hidden';
			}
		function SelectAll()
		{
			var objRetVal= new Object();
			
			objRetVal.retVal="";
			//alert("retVal 1 : "+retVal);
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
		function chkDefLocation_onclick(bLocFlag)
		{
			if(bLocFlag)
			{
				document.all("txtLocationId").disabled=false; 
				document.all("cmdSearchLocations").disabled=false;
			}
			else
			{
				document.all("txtLocationId").value = "";
				document.all("txtLocationId").disabled=true; 
				document.all("cmdSearchLocations").disabled=true;
			}
			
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
			
	function body_onload()
	{
		var InstType = document.all("ddlInstType").value;
		if(InstType == 'GN')
		{
		document.all("rowAllowedInst").style.display="inline";
		}
		else
		{
		document.all("rowAllowedInst").style.display="none";
		}
		var mPresonlizedInvSupport = getKeyValueSetting('AllPersonnalizeSlipInv','CDSL') ;
		if(mPresonlizedInvSupport == 'Y')
		{
			document.all("trInventoryMode").style.display= "inline";
		}
		
		//cmdNew_OnClick();
	}		
			
	function cmdNew_OnClick()
	{
		
		document.all("divErrors").style.display="none";
		document.all("divErrors").style.visibility="hidden";
		document.all("DivToggleErros").style.display="none";
		
		document.all("DivOprInfo").innerHTML="";
		document.all("ddlInstType").style.display="block";
		document.all("ddlInstType").style.visibility="visible";
		document.all("txtInstruction").style.display="none";
		document.all("txtInstruction").style.visibility="hidden";
		document.all("txtSeries").value='';
		document.all("txtLocationId").value='000000';
		document.all("txtFromSlipNo").value='';
		document.all("txtToSlipNo").value='';
		document.all("txtNoOfBooks").value='1';
		document.all("txtNoOfPages").value='1';
		document.all("cmdCreateSlipBooks").value="Create";
		document.all("hdnSaveMode").value="Create";
		document.all("ddlInstType").style.display="inline";
		document.all("txtSeries").disabled=false;
		document.all("txtFromSlipNo").disabled=false;
		document.all("txtToSlipNo").disabled=false;
		document.all("txtNoOfBooks").disabled=false;
		document.all("txtNoOfPages").disabled=false;
		document.all("cmdCreateSlipBooks").disabled=false;
		document.all("cmdDelete").disabled=true;
		document.all("cmdCreateSlipBooks").disabled=false;
		
		var InstType = document.all("ddlInstType").value;
		if(InstType == 'GN')
		{
		document.all("rowAllowedInst").style.display="inline";
		}
		else
		{
		document.all("rowAllowedInst").style.display="none";
		}
		
		var chkBoxes = document.getElementById("chkLstInst").getElementsByTagName("INPUT");
			var length =  chkBoxes.length;
			
			countForGeneral = length;
			// alert("countForGeneral: "+countForGeneral);
			for (var i=0 ;i<length; i++)    
			{			 	
				chkBoxes[i].checked = false;
			}
			//jigarjjj
			document.all("divErrors").style.display="none";
			document.all("divErrors").style.visibility="hidden";
			document.all("DivToggleErros").style.display="none";
			//document.all("s1").innerText="";
			document.getElementById("optNewFormat").checked = true;
			document.getElementById("optNormalInventoryBook").checked=true;
			
					
	}
	
	function validateNoOfBooks()
{		
		if(document.all("txtNoOfBooks").value == '')
		{
		
		return false;
		}
		return true;
}	

function SetInstTypes(InstAllowed)
	{
		var nodes;
		var objTypesXMLDOM = new ActiveXObject("Microsoft.XMLDOM");		
		if(!objTypesXMLDOM.loadXML(XMLINSTVALUE.xml))
			{		
			var Err = "XML string incorrect " ;
			alert(Err);		
			}
			else
			{
				nodes = objTypesXMLDOM.getElementsByTagName("INSTRUNCTIONS");						
			}	
	
	var chkBoxes = document.getElementById("ChkLstInst").getElementsByTagName("INPUT");
	var length =  chkBoxes.length;
	for (var i=0 ;i<length; i++)    
	{		
		chkBoxes[i].checked=false;
	}
	
	var num =1;
	var ele = "ChkLstInst_"+"0";
		if((InstAllowed & num)>0)
		{
		document.all(ele).checked=true;
		}
		var e1 = objTypesXMLDOM.selectNodes("INSTRUNCTIONS/INST");
		var InstCnt = e1.length;
		
		for(var i = 0 ; i<InstCnt; i++)
		{
		ele = "chkLstInst_"+i;
		var e = objTypesXMLDOM.selectSingleNode("INSTRUNCTIONS/INST[@DESC = '"+ ele +"']");
		
		num = e.getAttribute("InstValue");
		
			if((InstAllowed & num)>0)
			{
			document.all(ele).checked=true;
			}
		}
	}
	
function validateNoOfPages()
{
		if((document.all("txtNoOfPages").value == '')||(document.all("txtNoOfPages").value * 1== 0))
		{
		return false;
		}
		return true;
}		


function validateSeries()
{	
	var SeriesLen;
	var Series = document.all("txtSeries").value;
	SeriesLen = document.all("txtSeriesPartLen").value ;
		if((Series.length != SeriesLen))
		{
			return  false;
		}
		return true;
}
	
	function calculateToSlip()
	{
			if(validate())
			{
				calculateToSlipNo();
			}
	
	}
	
	function CreateSlipBook()
	{
		
		if(validate())
		{
		document.all("hdnvalid").value="true";
		return true ;
		}
		else
		{
		document.all("hdnvalid").value="false";
		return false ;
		}
	}
	

	function calculateToSlipNo()
	{
		NoOfBooks= document.all("txtNoOfBooks").value;
		FromSlipNo= document.all("txtFromSlipNo").value; 
		if(NoOfBooks.length != 0 && FromSlipNo.length != 0 )
		{
		NoOfBooks= document.all("txtNoOfBooks").value;
		NoOfPages= document.all("txtNoOfPages").value;
		FromSlipNo=document.all("txtFromSlipNo").value;
		TotalSlips = NoOfBooks * NoOfPages;
		ToSlipNo = FromSlipNo/1 + TotalSlips/1 - 1;
		document.all("txtToSlipNo").value = ToSlipNo
	   }
	}
	
function HideErrors()
	{
		if(document.all("divErrors").style.display=="block")
		{
		document.all("divErrors").style.display="none";
		document.all("divErrors").style.visibility="hidden";
		document.all("s1").innerText="Show Errors";
		document.all("ddlInstType").style.display = "inline";
		}
		else
		{
		document.all("divErrors").style.display="block";
		document.all("divErrors").style.visibility="visible";
		document.all("s1").innerText="Hide Errors";
		document.all("ddlInstType").style.display = "none";
		
		}
	}
		
function validateEntry()
{
	
	var count =0;	
	var sErrors =""
	
	if(!validateNoOfBooks()) 
	{
		count = count + 1;
		sErrors = sErrors + "<LI>" +"No. of Books can't be blank";
	}
	if(!validateNoOfPages()) 
	{ 
		count = count + 1;
		sErrors = sErrors + "<LI>" +"No. of pages can't be blank ";
	}
	var FromSlip = trim(document.all("txtFromSlipNo").value);
	var ToSlip = trim(document.all("txtToSlipNo").value);
	if(FromSlip.length == 0)
	{
		count = count + 1;
		sErrors = sErrors + "<LI>" +"Invalid / Missing From Slip No.";
	}
	
	if(FromSlip * 1 > ToSlip * 1) 
	{ 
		count = count + 1;
		sErrors = sErrors + "<LI>" +"To Slip No must be greater than from slip no.";
	}
	
	var InstTypeType = document.all("ddlInstType").value;
	
	//if((InstTypeType == 'GN')&&(document.all("txtInstruction").value == "General"))
	if((InstTypeType == 'GN'))
	{
		
		var chkBoxes = document.getElementById("ChkLstInst").getElementsByTagName("INPUT");
		var length =  chkBoxes.length;
		var checked=0;
		
		for (var i=0 ;i<length; i++)    
		{		
			if(chkBoxes[i].checked ==true)
			{
				checked = checked+1;

			}
		}
	
		if(checked == 0) 
		{ 
			count = count + 1;
			sErrors = sErrors + "<LI>" +"No Instrunctions selected for General category";
		}
	}
	var LocationId = trim(document.all("txtLocationId").value);
	if(LocationId.length == 0)
	{
		count = count + 1;
		sErrors = sErrors + "<LI>" +"Invalid / Missing Location Id.";
	}

	if(document.all("optNewFormat").checked==true)
		{
			var Series = document.all("txtSeries").value;
			if(Series.length>4)
			{
				document.all("txtSeries").value="";
				alert("As per new DIS format Slip series can be of maximum 2 character long.");
				return false;
			}
		}
	if(sErrors=="")
	{
		document.all("divErrors").innerHTML =  sErrors;
		document.all("divErrors").style.display="none";
		document.all("divErrors").style.visibility="hidden";
		
		document.all("DivToggleErros").style.display="none";
		document.all("DivToggleErros").style.visibility="hidden";
		document.all("ddlInstType").style.display = "inline";
		return true;
	}
	else
	{
	
		document.all("divErrors").innerHTML =  sErrors;
		document.all("divErrors").style.display="block";
		document.all("divErrors").style.visibility="visible";
		
		document.all("DivToggleErros").style.display="block";
		document.all("DivToggleErros").style.visibility="visible";
		document.all("ddlInstType").style.display = "none";
		
		
		if(count > 1)
		{
			document.all("ddlInstType").style.display = "none";
		}
		else
		{
			document.all("ddlInstType").style.display = "inline";
		}
		return false;			
	}
}
function ValidateInputs()
{
	document.all("divErrors").innerHTML =  "";
	document.all("divErrors").style.display="none";
	document.all("divErrors").style.visibility="hidden";
	
	document.all("DivToggleErros").style.display="none";
	document.all("DivToggleErros").style.visibility="hidden";
	
	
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
		document.all("ddlInstType").style.display = "none";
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
				 e.name == "txtsearchFromSlip" ||
				e.name == "txtSearchToSlip" ||
				e.name == "txtGoToPgNo" 
        	)
        {        
			e.onkeypress = new Function ("eventHandler('NUMBER')") ;	
        }
         else if (e.name == "txtSearchSeries")
		 {        
				e.onkeypress = new Function ("eventHandler('FILTER')") ;	
		 }    
		 else if (e.name == "txtSeries")
		 {        
				e.onkeypress = new Function ("eventHandler('SLIP')") ;	
		 }    
		       
		 else if (e.name == "txtSearchFromDate" ||
				   e.name == "txtSearchToDate")
			{        
				e.onkeydown = new Function("date_onkeydown();");								
			}          
		
		}      
		 return true ;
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

	function ClearFilter()
	{
	document.all("txtsearchFromSlip").value="";
	document.all("txtSearchToSlip").value="";
	document.all("txtSearchSeries").value="*";
	document.all("txtSearchFromDate").value="dd/mm/yyyy";
    document.all("txtSearchToDate").value = "dd/mm/yyyy";            
    document.getElementById("lstSearchInstType").selectedIndex = 0;
	}
	function optOldFormat_click()
	{
		document.getElementById("txtFromSlipNo").value="";
		document.getElementById("txtToSlipNo").value="";
		document.getElementById("txtFromSlipNo").maxLength="8";
	}
	function optNewFormat_click()
	{
	var Series = document.all("txtSeries").value;
		if(Series.length>4)
		{
			document.all("txtSeries").value="";
			alert("As per new DIS format Slip series can be of maximum 2 character long.");
		}
		document.getElementById("txtFromSlipNo").maxLength="12";
		document.getElementById("txtFromSlipNo").value="";
		document.getElementById("txtToSlipNo").value="";
	}

		</script>
</HEAD>
	<body language="javascript" onload="InitializeMenuArea();addhandlers(document.all);body_onload()">
		<DIV style="Z-INDEX: 1; POSITION: absolute; WIDTH: 98%; VISIBILITY: visible; TOP: 10px; LEFT: 30px">
			<form id="SlipBookInventory" method="post" runat="server">
				<TABLE id="Table2" cellSpacing="1" cellPadding="1" width="100%" border="0">
					<TR>
						<TD width="100%"><asp:label id="lblTitle" runat="server" CssClass="pagetitle" Font-Bold="True" Font-Size="X-Small"
								Height="20px" Width="348px">Create Slip Books</asp:label><asp:label id="lblMessage" runat="server" CssClass="lblerror" Height="8px" Width="233px" ForeColor="Red"></asp:label></TD>
					</TR>
					<TR>
						<TD width="100%"></TD>
					</TR>
					<TR>
						<TD width="100%">
							<TABLE id="Table5" cellSpacing="0" cellPadding="0" width="100%" border="0">
								<TR>
									<TD vAlign="top" width="470">
										<TABLE id="tblFilter" style="BORDER-BOTTOM: lightsteelblue 1px solid; BORDER-LEFT: lightsteelblue 1px solid; DISPLAY: block; VISIBILITY: visible; BORDER-TOP: lightsteelblue 1px solid; BORDER-RIGHT: lightsteelblue 1px solid"
											cellSpacing="1" cellPadding="1" width="100%" border="0" runat="server">
											<TR>
												<TD>Instruction</TD>
												<TD><SELECT id="lstSearchInstType" style="WIDTH: 168px" name="lstSearchInstType" runat="server"></SELECT></TD>
												<TD>Slip&nbsp;Series&nbsp;like</TD>
												<TD><INPUT class="InputText" id="txtSearchSeries" style="WIDTH: 86px; HEIGHT: 20px" maxLength="8"
														size="12" name="txtSearchSeries" runat="server"></TD>
											</TR>
											<TR>
												<TD>Slip No. From</TD>
												<TD><INPUT class="InputText" id="txtsearchFromSlip" style="WIDTH: 86px; HEIGHT: 20px" maxLength="16"
														size="12" name="txtsearchFromSlip" runat="server"></TD>
												<TD>To</TD>
												<TD><INPUT class="InputText" id="txtSearchToSlip" style="WIDTH: 86px; HEIGHT: 20px" maxLength="16"
														size="12" name="txtSearchToSlip" runat="server"></TD>
											</TR>
											<TR>
												<TD>Date&nbsp;From</TD>
												<TD><INPUT class="InputText" id="txtSearchFromDate" style="HEIGHT: 20px" maxLength="10" size="11"
														value="dd/mm/yyyy" name="txtSearchFromDate" runat="server"></TD>
												<TD>To</TD>
												<TD><INPUT class="InputText" id="txtSearchToDate" style="HEIGHT: 20px" maxLength="10" size="11"
														value="dd/mm/yyyy" name="txtSearchToDate" runat="server"></TD>
											</TR>
											<TR>
												<TD align="right"><INPUT id="hdnReleaseStatus" style="WIDTH: 23px; HEIGHT: 20px" type="hidden" size="1" name="hdnReleaseStatus"
														runat="server"> <INPUT id="hdnSlipNoFormatId" style="WIDTH: 15px; HEIGHT: 20px" type="hidden" size="1"
														name="hdnSlipNoFormatId" runat="server"> <INPUT id="hdnInventoryId" style="WIDTH: 12px; HEIGHT: 20px" type="hidden" size="1" name="hdnInventoryId"
														runat="server"><INPUT id="hdnUserId" style="WIDTH: 12px; HEIGHT: 19px" type="hidden" size="1" name="Hidden1"
														runat="server">
												</TD>
												<td><asp:checkbox id="chkMode" runat="server" Width="176px" Text="View Pending Requests"></asp:checkbox></td>
												<TD align="right" colSpan="2">&nbsp; <INPUT class="InputButton" id="cmdSearchBookInvDetails" title="Release Accounts" style="WIDTH: 80px; HEIGHT: 20px"
														accessKey="e" onclick="return ValidateInputs();" type="submit" value="Search" name="cmdSearchBookInvDetails" runat="server">
													<INPUT class="inputbutton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="c"
														onclick="ClearFilter()" type="button" value="Clear" name="cmdClear"></TD>
											</TR>
										</TABLE>
										<TABLE id="pnlSlipBookSearch" style="BORDER-BOTTOM: lightsteelblue 1px solid; BORDER-LEFT: lightsteelblue 1px solid; WIDTH: 100%; HEIGHT: 84px; BORDER-TOP: lightsteelblue 1px solid; BORDER-RIGHT: lightsteelblue 1px solid"
											cellSpacing="0" cellPadding="0" border="1" runat="server">
											<TR>
												<TD><asp:button accessKey=[ id=cmdFirst runat="server" Width="20px" Height="20px" CssClass="InputButton" Text="<<"></asp:button>&nbsp;<asp:button id="CmdPrev" accessKey="," runat="server" CssClass="Inputbutton" Height="20px" Width="20px"
														Text="<" CausesValidation="False"></asp:button>&nbsp;&nbsp; Page:
													<asp:label id="currentpg" runat="server" Width="21px">1</asp:label>&nbsp;&nbsp;of&nbsp;
													<asp:label id="TotalPg" runat="server" Width="23px">1</asp:label>&nbsp;&nbsp;
													<asp:button id="cmdNext" accessKey="." runat="server" CssClass="Inputbutton" Height="20px" Width="20px"
														Text=">" CausesValidation="False"></asp:button><asp:button accessKey=] id=cmdLast runat="server" Width="20px" Height="20px" CssClass="InputButton" Text=">>"></asp:button>&nbsp;&nbsp;&nbsp;&nbsp; <INPUT class="InputText" id="txtGoToPgNo" style="WIDTH: 51px; DISPLAY: none; HEIGHT: 20px"
														maxLength="5" size="3" name="txtsearchFromSlip" runat="server">&nbsp; <INPUT class="InputButton" id="cmdGoToPg" style="WIDTH: 31px; DISPLAY: none; HEIGHT: 20px"
														onclick="return ValidateGoToPgNo();" type="submit" value="Go" name="Submit1" runat="server">&nbsp;</TD>
											</TR>
											<TR>
												<TD><asp:xml id="XmlBookInvDetails" runat="server" TransformSource="css/BookInvDetails.xslt"></asp:xml></TD>
											</TR>
											<TR id="rowAutho" style="DISPLAY: none" align="right" runat="server">
												<TD>Release All Checked Books
													<asp:button id="cmdReleaseBooks" runat="server" CssClass="Inputbutton" Height="23px" Width="83px"
														Text="Release" CausesValidation="False" Enabled="False" accessKey="L"></asp:button></TD>
											</TR>
										</TABLE>
										<asp:label id="lblSearchResult" runat="server" Height="15px" Width="243px" ForeColor="Red"></asp:label></TD>
									<TD vAlign="top">
										<TABLE id="pnlSlipBookInvDetails" style="BORDER-BOTTOM: lightsteelblue 1px solid; BORDER-LEFT: lightsteelblue 1px solid; BORDER-TOP: lightsteelblue 1px solid; BORDER-RIGHT: lightsteelblue 1px solid"
											cellSpacing="0" cellPadding="0" width="85%" runat="server">
											<TR>
												<TD>Inst Code</TD>
												<TD><SELECT id="ddlInstType" style="WIDTH: 168px" onchange="cmdNew_OnClick();" name="ddlInstType"
														runat="server"></SELECT>
													<INPUT class="inputtext" id="txtInstruction" style="WIDTH: 165px; DISPLAY: none; HEIGHT: 20px; VISIBILITY: hidden"
														readOnly size="22" name="Text1" runat="server"></TD>
											</TR>
											<TR id="rowAllowedInst">
												<TD colSpan="2">
													<TABLE id="Table4" style="BORDER-BOTTOM: 1px solid; BORDER-LEFT: 1px solid; BORDER-TOP: 1px solid; BORDER-RIGHT: 1px solid"
														cellSpacing="0" cellPadding="0" width="100%" border="0">
														<TR>
															<TD></TD>
														</TR>
														<TR>
															<TD><asp:checkboxlist id="chkLstInst" runat="server" RepeatColumns="2" RepeatDirection="Horizontal"></asp:checkboxlist></TD>
														</TR>
													</TABLE>
												</TD>
											</TR>
											<TR>
												<TD>No. of Books</TD>
												<TD><INPUT class="inputtext" id="txtNoOfBooks" onblur="calculateToSlipNo()" style="WIDTH: 67px; HEIGHT: 20px"
														maxLength="8" size="5" value="1" name="txtNoOfBooks" runat="server">&nbsp;No. 
													of Pages <INPUT class="inputtext" id="txtNoOfPages" onblur="calculateToSlipNo()" style="WIDTH: 68px; HEIGHT: 20px"
														maxLength="8" size="6" value="1" name="txtNoOfPages" runat="server"></TD>
											</TR>
											<TR>
												<TD>Series Part</TD>
												<TD><INPUT class="InputText" id="txtSeries" style="WIDTH: 68px; HEIGHT: 20px" maxLength="8"
														size="6" name="txtSeries" runat="server" Height="20" Width="77"></TD>
											</TR>
											<TR>
												<TD>Number From
												</TD>
												<TD><INPUT class="inputtext" id="txtFromSlipNo" onblur="calculateToSlipNo()" style="WIDTH: 130px; HEIGHT: 20px"
														maxLength="8" size="16" name="txtNoOfBooks" runat="server"></TD>
											</TR>
											<TR>
												<TD>Number To</TD>
												<TD><INPUT class="InputText" id="txtToSlipNo" style="Z-INDEX: 0; WIDTH: 130px; HEIGHT: 20px" readOnly size="16" name="txtToSlipNo" runat="server"></TD>
											</TR>
											<TR>
												<TD>Location</TD>
												<TD><INPUT class="InputText" id="txtLocationId" style="WIDTH: 143px; HEIGHT: 20px" maxLength="6"
														size="18" value="000000" name="txtLocationId" runat="server">&nbsp;<BUTTON class="InputButton" id="cmdSearchLocations" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchLocations_onclick();"
														name="cmdSaveBtn" runat="server">...</BUTTON></TD>
											</TR>
											<TR id="trInventoryMode" style="DISPLAY:none">
												<TD style="HEIGHT: 14px">Inventory Mode</TD>
												<TD style="HEIGHT: 14px">
													<SELECT id="lstInventoryMode" style="WIDTH: 144px" name="lstInventoryMode" runat="server">
														<OPTION value="S" selected>Stamped</OPTION>
														<OPTION value="P">Preprinted</OPTION>
													</SELECT></TD>
											</TR>
											<TR>
												<TD>Inventory Format</TD>
												<TD><INPUT id="optOldFormat" type="radio"  name="optOldFormat" runat="server" value="Old" onclick="return optOldFormat_click();">Old &nbsp; 
												<INPUT id="optNewFormat" type="radio" onclick="return optNewFormat_click();" name="optOldFormat" checked runat="server" VALUE="New">New</TD></TR>
											<TR>
												<TD>Booklet Type</TD>
												<TD><INPUT type="radio" checked name="optNormalInventoryBook" runat="server" ID="optNormalInventoryBook" VALUE="Normal Inventory Book">Normal Inventory Book &nbsp;
												<INPUT type="radio" name="optNormalInventoryBook" runat="server" ID="optLooseSlip" VALUE="Loose Slip">Loose Slip</TD></TR>
											<TR>
												<TD colSpan="2">
													<div id="DivOprInfo"></div>
												</TD>
											</TR>
											<TR>
												<TD align="right" colSpan="2"><INPUT id="hdnMode" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" size="1" name="hdnMode"
														runat="server"> <INPUT id="hdnSlipSeries" style="WIDTH: 16px; HEIGHT: 20px" type="hidden" size="1" name="hdnSlipSeries"
														runat="server"> <INPUT id="hdnFromSlipNo" style="WIDTH: 16px; HEIGHT: 20px" type="hidden" size="1" name="Hidden1"
														runat="server"> <INPUT id="hdnLastModifiedOn" style="WIDTH: 16px; HEIGHT: 20px" type="hidden" size="1"
														name="Hidden1" runat="server"> <INPUT id="hdnvalid" style="WIDTH: 16px; HEIGHT: 20px" type="hidden" size="1" value="true"
														name="hdnvalid" runat="server"> <INPUT id="hdnSaveMode" style="WIDTH: 16px; HEIGHT: 20px" type="hidden" size="1" value="Create"
														name="hdnSaveMode" runat="server"> <INPUT class="Inputbutton" id="cmdNew" style="WIDTH: 80px; HEIGHT: 20px" accessKey="N"
														onclick="cmdNew_OnClick();" type="button" value=" New " name="cmdNew"> <INPUT class="Inputbutton" id="cmdCreateSlipBooks" style="WIDTH: 80px; HEIGHT: 20px" accessKey="S"
														onclick="return validateEntry();" type="submit" value="Create" name="cmdCreateSlipBooks" runat="server">
													<INPUT class="Inputbutton" id="cmdDelete" style="WIDTH: 80px; HEIGHT: 20px" disabled accessKey="d"
														onclick="return cmdDelete_OnClick();" type="submit" value="Delete" name="cmdDelete"
														runat="server"></TD>
											</TR>
										</TABLE>
									</TD>
								</TR>
							</TABLE>
						</TD>
					</TR>
				</TABLE>
				<TABLE id="Table1" cellSpacing="0" cellPadding="0" width="100%" border="0">
					<TR>
						<TD></TD>
					</TR>
				</TABLE>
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
