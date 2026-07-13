<%@ Page language="c#" Codebehind="FRM_INV_CreateSlipBooks.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.FRM_INV_CreateSlipBooks" %>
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
			function cmdDelete_OnClick()
			{
			var RetVal = confirm("Are you sure, you want to delete an entry");
			return RetVal;
			}
			function fToggleFilterTbl()
			{
				var ele = document.all('pnlSearchFilter');			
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
					var ele = document.all('pnlSearchFilter');			
					ele.style.display = 'none';
					ele.style.visibility = 'hidden';
			}	
			
	function body_onload()
	{
		InitializeMenuArea();
		addhandlers(document.all);
		var InstType = document.all("ddlInstType").value;
		if(InstType == 'GN')
		{
		document.all("rowAllowedInst").style.display="inline";
		}
		else
		{
		document.all("rowAllowedInst").style.display="none";
		}
		cmdCancel_OnClick();
	}		
			
	function cmdNew_OnClick()
	{
		document.all("DivOprInfo").innerHTML="";
		document.all("ddlInstType").style.display="block";
		document.all("ddlInstType").style.visibility="visible";
		document.all("txtInstruction").style.display="none";
		document.all("txtInstruction").style.visibility="hidden";
		document.all("txtSeries").value='';
		document.all("txtFromSlipNo").value='';
		document.all("txtToSlipNo").value='';
		document.all("txtNoOfBooks").value='1';
		document.all("txtNoOfPages").value='1';
		document.all("cmdCreateSlipBooks").value="Create";
		document.all("hdnSaveMode").value="Create";
		
		document.all("txtSeries").disabled=false;
		document.all("txtFromSlipNo").disabled=false;
		document.all("txtToSlipNo").disabled=false;
		document.all("txtNoOfBooks").disabled=false;
		document.all("txtNoOfPages").disabled=false;
		
		document.all("pnlSearchFilter").style.display = "none";
		document.all("pnlSlipBookInvDetails").style.display = "inline";
			
		document.all("cmdCreateSlipBooks").style.display = "inline";
		document.all("cmdDelete").style.display = "none";
		document.all("cmdSearchBookInvDetails").style.display = "none";
		document.all("cmdClear").style.display = "none";
		document.all("cmdNew").style.display = "none";
		document.all("cmdCancel").style.display = "inline";
		
		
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
			for (var i=0 ;i<length; i++)    
			{			 	
				chkBoxes[i].checked = false;
			}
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
	for (var i=1 ;i<length; i++)    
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
		
		}
		else
		{
		document.all("divErrors").style.display="block";
		document.all("divErrors").style.visibility="visible";
		document.all("s1").innerText="Hide Errors";
		}
	}
	
		function cmdCancel_OnClick()
		{
		//	document.all("DivOprInfo").innerHTML="";
			document.all("ddlInstType").style.display="block";
			document.all("ddlInstType").style.visibility="visible";
			document.all("txtInstruction").style.display="none";
			document.all("txtInstruction").style.visibility="hidden";
			document.all("txtSeries").value='';
			document.all("txtFromSlipNo").value='';
			document.all("txtToSlipNo").value='';
			document.all("txtNoOfBooks").value='1';
			document.all("txtNoOfPages").value='1';

			document.all("txtSeries").disabled=false;
			document.all("txtFromSlipNo").disabled=false;
			document.all("txtToSlipNo").disabled=false;
			document.all("txtNoOfBooks").disabled=false;
			document.all("txtNoOfPages").disabled=false;
			
			document.all("pnlSearchFilter").style.display = "inline";
			document.all("pnlSlipBookInvDetails").style.display = "none";
			
			document.all("cmdCreateSlipBooks").style.display = "none";
			document.all("cmdDelete").style.display = "none";
			document.all("cmdSearchBookInvDetails").style.display = "inline";
			document.all("cmdClear").style.display = "inline";
			document.all("cmdNew").style.display = "inline";
			document.all("cmdCancel").style.display = "none";
			
			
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
				for (var i=0 ;i<length; i++)    
				{			 	
					chkBoxes[i].checked = false;
				}
		}
		
function validateEntry()
{
//return false;
var sErrors =""
	if(!validateNoOfBooks()) 
	{
		sErrors = sErrors + "<LI>" +"No. of Books can't be blank";
	}
	if(!validateNoOfPages()) 
	{ 
		sErrors = sErrors + "<LI>" +"No. of pages can't be blank ";
	}
var FromSlip = trim(document.all("txtFromSlipNo").value);
var ToSlip = trim(document.all("txtToSlipNo").value);
	if(FromSlip.length == 0)
	{
		sErrors = sErrors + "<LI>" +"Invalid / Missing From Slip No.";
	}
	
	
	if(FromSlip * 1 > ToSlip * 1) 
	{ 
		sErrors = sErrors + "<LI>" +"To Slip No must be greater than from slip no.";
	}
	
	var InstTypeType = document.all("ddlInstType").value;
		
	if((InstTypeType == 'GN')&&(document.all("txtInstruction").value == "General"))
	{
		var chkBoxes = document.getElementById("ChkLstInst").getElementsByTagName("INPUT");
		var length =  chkBoxes.length;
		var checked=0;
		for (var i=1 ;i<length; i++)    
		{		
			if(chkBoxes[i].checked ==true)
			{
				checked = checked+1;
			}
		}
		if(checked == 0) 
		{ 
		sErrors = sErrors + "<LI>" +"No Instrunctions selected for General category";
		}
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
	var TotPg = document.all("lblTotalPg").innerText;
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
	document.all("txtSearchSeries").value="";
	document.all("txtSearchFromDate").value="dd/mm/yyyy";
	document.all("txtSearchToDate").value="dd/mm/yyyy";
	}

		</script>
	</HEAD>
	<body language="javascript" onload="body_onload()">
		<DIV style="Z-INDEX: 1; LEFT: 30px; VISIBILITY: visible; WIDTH: 98%; POSITION: absolute; TOP: 10px">
			<form id="FRM_INV_CreateSlipBooks" method="post" runat="server">
				<TABLE id="Table2" cellSpacing="1" cellPadding="1" width="100%" border="0">
					<TR>
						<TD width="100%"><asp:label id="lblTitle" runat="server" Width="348px" Height="20px" Font-Size="X-Small" Font-Bold="True"
								CssClass="pagetitle">Slip Book Inventory</asp:label><asp:label id="lblMessage" runat="server" Width="233px" Height="8px" CssClass="lblerror" ForeColor="Red"></asp:label></TD>
					</TR>
					<TR>
						<TD width="100%"></TD>
					</TR>
					<TR>
						<TD width="100%"><STRONG></STRONG></TD>
					</TR>
					<TR>
						<TD width="100%">
							<TABLE id="Table5" cellSpacing="0" cellPadding="0" width="100%" border="0">
								<TR>
									<TD vAlign="top" width="60%" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; BORDER-BOTTOM: 1px solid">
										<TABLE style="BORDER-RIGHT: lightsteelblue 1px; BORDER-TOP: lightsteelblue 1px; BORDER-LEFT: lightsteelblue 1px; WIDTH: 100%; BORDER-BOTTOM: lightsteelblue 1px; HEIGHT: 100%"
											cellSpacing="0" cellPadding="0" runat="server" id="pnlSearchResult">
											<TR>
												<TD><asp:button id="cmdFirst" runat="server" Width="20px" Height="20px" CssClass="InputButton" Text="<<"></asp:button><asp:button id="CmdPrev" accessKey="," runat="server" Width="20px" Height="20px" CssClass="Inputbutton"
														Text="<" CausesValidation="False"></asp:button>&nbsp;&nbsp; Page:
													<asp:label id="lblcurrentpg" runat="server" Width="21px">1</asp:label>&nbsp;&nbsp;of&nbsp;
													<asp:label id="lblTotalPg" runat="server" Width="23px">1</asp:label>&nbsp;&nbsp;
													<asp:button id="cmdNext" accessKey="." runat="server" Width="20px" Height="20px" CssClass="Inputbutton"
														Text=">" CausesValidation="False"></asp:button><asp:button id="cmdLast" runat="server" Width="20px" Height="20px" CssClass="InputButton" Text=">>"></asp:button>&nbsp;&nbsp;&nbsp;&nbsp;
													<INPUT class="InputText" id="txtGoToPgNo" style="DISPLAY: none; WIDTH: 51px; HEIGHT: 20px"
														maxLength="5" size="3" name="txtsearchFromSlip" runat="server">&nbsp; <INPUT class="InputButton" id="cmdGoToPg" style="DISPLAY: none; WIDTH: 31px; HEIGHT: 20px"
														accessKey="g" onclick="return ValidateGoToPgNo();" type="submit" value="Go" name="Submit1" runat="server">&nbsp;</TD>
											</TR>
											<TR>
												<TD>
													<div style="HEIGHT: 280px">
														<asp:xml id="XmlBookInvDetails" runat="server" TransformSource="css/BookInvDetails.xslt"></asp:xml>
													</div>
												</TD>
											</TR>
											<TR id="rowAutho" style="DISPLAY: none" align="right" runat="server">
												<TD>Release All Checked Books
													<asp:button id="cmdReleaseBooks" runat="server" Width="80px" Height="20px" CssClass="Inputbutton"
														Text="Release" CausesValidation="False" Enabled="False"></asp:button></TD>
											</TR>
										</TABLE>
										<asp:label id="lblSearchResult" runat="server" Width="243px" Height="15px" ForeColor="Red"></asp:label></TD>
									<td width="1%"></td>
									<TD vAlign="top" width="40%" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; BORDER-BOTTOM: 1px solid">
										<div style="WIDTH: 100%; HEIGHT: 305px">
											<TABLE id="pnlSlipBookInvDetails" style="BORDER-RIGHT: lightsteelblue 1px; BORDER-TOP: lightsteelblue 1px; DISPLAY: block; VISIBILITY: visible; BORDER-LEFT: lightsteelblue 1px; BORDER-BOTTOM: lightsteelblue 1px"
												cellSpacing="1" cellPadding="1" width="100%" border="0" runat="server">
												<TR>
													<TD height="20" colSpan="2"><STRONG>Create/Modify Inv. Details</STRONG></TD>
												</TR>
												<TR>
													<TD>Instruction</TD>
													<TD><SELECT id="ddlInstType" style="WIDTH: 158px" onchange="cmdNew_OnClick();" name="ddlInstType"
															runat="server"></SELECT>
														<INPUT class="inputtext" id="txtInstruction" style="DISPLAY: none; VISIBILITY: hidden; WIDTH: 158px; HEIGHT: 20px"
															readOnly type="text" size="21" name="Text1" runat="server"></TD>
												</TR>
												<TR id="rowAllowedInst">
													<TD colSpan="2">
														<TABLE id="Table4" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; BORDER-BOTTOM: 1px solid"
															cellSpacing="0" cellPadding="0" width="100%" border="0">
															<TR>
																<TD><asp:checkboxlist id="chkLstInst" runat="server" RepeatDirection="Horizontal" RepeatColumns="2" Width="285px"></asp:checkboxlist></TD>
															</TR>
														</TABLE>
													</TD>
												</TR>
												<TR>
													<TD>No of Books</TD>
													<TD><INPUT class="inputtext" id="txtNoOfBooks" onblur="calculateToSlipNo()" style="WIDTH: 67px; HEIGHT: 20px"
															type="text" maxLength="8" size="5" value="1" name="txtNoOfBooks" runat="server">&nbsp;</TD>
												</TR>
												<TR>
													<TD>No Of Pages</TD>
													<TD>
														<INPUT class="inputtext" id="txtNoOfPages" onblur="calculateToSlipNo()" style="WIDTH: 68px; HEIGHT: 20px"
															type="text" maxLength="8" size="6" value="1" name="txtNoOfPages" runat="server"></TD>
												</TR>
												<TR>
													<TD>Series Part</TD>
													<TD><INPUT class="InputText" id="txtSeries" style="WIDTH: 68px; HEIGHT: 20px" type="text" maxLength="8"
															size="6" name="txtSeries" runat="server" Width="77px" Height="20px"></TD>
												</TR>
												<TR>
													<TD>Number From
													</TD>
													<TD><INPUT class="inputtext" id="txtFromSlipNo" onblur="calculateToSlipNo()" style="WIDTH: 130px; HEIGHT: 20px"
															type="text" maxLength="8" size="16" name="txtNoOfBooks" runat="server"></TD>
												</TR>
												<TR>
													<TD>Number To</TD>
													<TD><INPUT class="InputText" id="txtToSlipNo" style="WIDTH: 130px; HEIGHT: 20px" readOnly type="text"
															size="16" name="txtToSlipNo" runat="server"></TD>
												</TR>
												<TR>
													<TD colSpan="2">
														<div id="DivOprInfo"></div>
													</TD>
												</TR>
											</TABLE>
											<TABLE id="pnlSearchFilter" style="BORDER-RIGHT: lightsteelblue 1px; BORDER-TOP: lightsteelblue 1px; DISPLAY: block; VISIBILITY: visible; BORDER-LEFT: lightsteelblue 1px; BORDER-BOTTOM: lightsteelblue 1px"
												cellSpacing="1" cellPadding="1" width="100%" border="0" runat="server">
												<TR>
													<TD colSpan="4"><STRONG>Search for Existing Books</STRONG></TD>
												</TR>
												<TR>
													<TD>Instruction</TD>
													<TD><SELECT id="lstSearchInstType" style="WIDTH: 168px" name="lstSearchInstType" runat="server"></SELECT></TD>
												</TR>
												<TR>
													<TD>Slip&nbsp;Series&nbsp;</TD>
													<TD><INPUT class="InputText" id="txtSearchSeries" style="WIDTH: 68px; HEIGHT: 20px" maxLength="8"
															size="6" name="txtSearchSeries" runat="server"></TD>
												</TR>
												<TR>
													<TD>Slip no. From</TD>
													<TD><INPUT class="InputText" id="txtsearchFromSlip" style="WIDTH: 81px; HEIGHT: 20px" maxLength="16"
															onchange="CopyTo(this.value,'txtSearchToSlip');" size="8" name="txtsearchFromSlip"
															runat="server">&nbsp;To <INPUT class="InputText" id="txtSearchToSlip" style="WIDTH: 80px; HEIGHT: 20px" maxLength="16"
															size="8" name="txtSearchToSlip" runat="server"></TD>
												</TR>
												<TR>
													<TD>Date&nbsp;from</TD>
													<TD><INPUT class="InputText" id="txtSearchFromDate" style="WIDTH: 81px; HEIGHT: 20px" maxLength="10"
															size="8" value="dd/mm/yyyy" name="txtSearchFromDate" runat="server">&nbsp;To
														<INPUT class="InputText" id="txtSearchToDate" style="WIDTH: 81px; HEIGHT: 20px" maxLength="10"
															size="8" value="dd/mm/yyyy" name="txtSearchToDate" runat="server"></TD>
												</TR>
												<TR>
													<TD><INPUT id="hdnInventoryId" style="WIDTH: 24px; HEIGHT: 20px" type="hidden" size="1" name="hdnInventoryId"
															runat="server"></TD>
													<TD><asp:checkbox id="chkMode" runat="server" Width="176px" Text="View Pending Requests"></asp:checkbox></TD>
												</TR>
											</TABLE>
										</div>
										<TABLE align="right">
											<TR align="right">
												<TD align="right">
													<INPUT id="hdnMode" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" size="1" name="hdnMode"
														runat="server"> <INPUT id="hdnSlipSeries" style="WIDTH: 16px; HEIGHT: 20px" type="hidden" size="1" name="hdnSlipSeries"
														runat="server"> <INPUT id="hdnFromSlipNo" style="WIDTH: 16px; HEIGHT: 20px" type="hidden" size="1" name="Hidden1"
														runat="server"> <INPUT id="hdnLastModifiedOn" style="WIDTH: 16px; HEIGHT: 20px" type="hidden" size="1"
														name="Hidden1" runat="server"> <INPUT id="hdnvalid" style="WIDTH: 16px; HEIGHT: 20px" type="hidden" size="1" value="true"
														name="hdnvalid" runat="server"> <INPUT id="hdnSaveMode" style="WIDTH: 16px; HEIGHT: 20px" type="hidden" size="1" value="Create"
														name="hdnSaveMode" runat="server"> <INPUT class="InputButton" id="cmdSearchBookInvDetails" title="Release Accounts" style="WIDTH: 80px; HEIGHT: 20px"
														accessKey="e" onclick="return ValidateInputs();" type="submit" value="Search" name="cmdSearchBookInvDetails" runat="server"><INPUT class="inputbutton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="c"
														onclick="ClearFilter()" type="button" value="Clear" name="cmdClear"><INPUT class="Inputbutton" id="cmdNew" style="WIDTH: 80px; HEIGHT: 20px" accessKey="n"
														onclick="cmdNew_OnClick();" type="button" value=" New Entry" name="cmdNew"> <INPUT class="Inputbutton" id="cmdCreateSlipBooks" style="WIDTH: 80px; HEIGHT: 20px" accessKey="S"
														onclick="return validateEntry();" type="submit" value="Save" name="cmdCreateSlipBooks" runat="server"><INPUT class="Inputbutton" id="cmdDelete" style="WIDTH: 80px; HEIGHT: 20px" accessKey="d"
														onclick="return cmdDelete_OnClick();" type="submit" value="Delete" name="cmdDelete" runat="server"><INPUT class="Inputbutton" id="cmdCancel" style="WIDTH: 80px; HEIGHT: 20px" accessKey="c"
														onclick="cmdCancel_OnClick();" type="button" value="Cancel" name="cmdCancel"></TD>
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
		<div id="DivToggleErros" style="DISPLAY: none; Z-INDEX: 102; LEFT: 550px; COLOR: #ff0033; POSITION: absolute; TOP: 5px; BACKGROUND-COLOR: gainsboro"
			runat="server"><span id="s1" style="CURSOR: hand" onclick="HideErrors();" runat="server"><u>Hide 
					Errors</u></span>
		</div>
		<div id="divErrors" style="DISPLAY: none; Z-INDEX: 102; LEFT: 550px; COLOR: #ff0033; POSITION: absolute; TOP: 18px; BACKGROUND-COLOR: gainsboro"
			runat="server"></SPAN></div>
	</body>
</HTML>
