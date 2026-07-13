<%@ Page language="c#" Codebehind="LostSlips.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.LostSlips" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>LostSlips</title>
		<meta content="Microsoft Visual Studio 7.1" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/tabsheet.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<script>
		
	function ShowPOAList()
	{
		/*var URL="../cdsl/POAHelpList.aspx?MODE=Show";
		var retVal =window.showModalDialog(URL);
		if (retVal != null)
		{				
			document.getElementById("txtPOAId").value =retVal.SchemeCode;
		}
		*/
		var retVal; 
				retVal = window.showModalDialog("FramePOAHelpList.htm"); 
				if(retVal == null)
					{
						return;
					}	 
				document.all("txtPOAId").value=retVal.SchemeCode;
	}
		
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
	
	
			
	function getSignatureClientId()
	{
		if(document.all("txtClientId").value=="")
		{
			return "";	
		}
		return document.all("txtClientDPID").value + document.all("txtClientId").value;
	}
	
	function ClearDetails()
	{
		
		document.all("txtClientId").value="";
		document.all("txtSeries").value="";
		document.all("txtFromSlipNo").value="";
		document.all("txtToSlipNo").value="";
		document.all("txtRemarks").value="";
		document.all("cmdSave").disabled=false;
		document.all("cmdUpdate").disabled=true;
		document.all("cmdDelete").disabled=true;
		document.all("ddlInstType").disabled=false;
		document.all("ddlInstType").selectedIndex=0
		document.all("chkMark75PercSlips").disabled=false;
		document.all("chkMark75PercSlips").checked=false;
		document.getElementById("ddlDISCacellation").selectedIndex=0;
	}
	
	function chkPunchedAtCDAS_onClick()
	{
		if(document.all("chkPunchedAtCDAS").checked ==  true )
		{	
			//alert("Checked");
			document.all("txtRemarks").value = "Instruction Punched At CDAS.";
			document.all("txtRemarks").readOnly	= true;//.style.display = "block";
			
		}
		else
		{
			//alert("Unchecked");
			document.all("txtRemarks").value = "";
			document.all("txtRemarks").style.display = "inline";
			document.all("txtRemarks").readOnly	= false;
			
		}
	
	}	
	function ClearFilter()
	{
	document.all("txtSearchClientId").value="";
	document.all("txtSearchSlipSeries").value="";
	document.all("txtSearchFromSlip").value="";
	document.all("txtSearchToSlip").value="";
	document.all("txtSearchRemarks").value="";
	document.all("txtSearchMarkedBy").value="";
	document.all("txtFromDate").value="dd/mm/yyyy";
	document.all("txtToDate").value="dd/mm/yyyy";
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
	
	function addhandlers(f)
	{
      try{document.all("ddlInstType").focus();} 
	  catch(e){}
	  cmdToggleFilter_Onclick(document.all("hdnFilterFlag").value);
       
      for(var i = 0; i < f.length; i++){
         var e = f[i];      
	       if (e.name == "txtRemarks" ||
				e.name == "txtSeries" )
			{        
				e.onkeypress = new Function ("eventHandler('STRING')") ;	
			}    
			else if (e.name == "txtToSlipNo" ||
					 e.name == "txtFromSlipNo" ||
					 e.name == "txtSearchFromSlip" ||
					 e.name == "txtSearchToSlip"
					 )
			{        
				e.onkeypress = new Function ("eventHandler('NUMBER')");
			}
			else if (e.name == "txtClientId" )
			{        
				e.onkeypress = new Function ("eventHandler('NUMBER_FILTER')") ;	
			}
			else if (e.name == "txtSearchSlipSeries" )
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
	
	function cmdToggleFilter_Onclick(flag)
	{
		document.all("hdnFilterFlag").value =flag;
		if(flag == "-")
		{
			document.all("tblFilter").style.display="none"
			document.all("cmdToggleFilter").value = "+";
		}
		else
		{
			document.all("tblFilter").style.display="inline"
			document.all("cmdToggleFilter").value = "-";
		}
	}
	
	
	function ValidateEntry()
	{
	 var sErrors="";
	if(document.all("txtRemarks").value == "")
	{
		sErrors =  sErrors + "\nMissing Remarks";
	}
	
	if(document.all("chkMark75PercSlips").checked==false)
	    {
			if(trim(document.all("txtFromSlipNo").value)=="")
	 			sErrors =  sErrors + "\nMissing From Slip No";
			
			if(trim(document.all("txtToSlipNo").value)=="")
	 			sErrors =  sErrors + "\nMissing To Slip No";
		 	
			var FromSlip =  document.all("txtFromSlipNo").value;
			var ToSlip =  document.all("txtToSlipNo").value;		
				

			
			if(FromSlip * 1 > ToSlip * 1)
			{	
			sErrors =  sErrors + "\nFrom slip no can't be greater than To slip no";
			}
		}
		
		if(document.all("chkMark75PercSlips").checked==true)
	    {
	    if(trim(document.all("txtClientId").value)=="")
	 			sErrors =  sErrors + "\nMissing Client ID";
	    }
	    
		if(sErrors == "")
		{
			if(document.all("chkMark75PercSlips").checked==true)
			{
				var RetVal = confirm("Slips will be Marked as Lost in BULK,to statisfy 75% Criteria"+ "\n Do you want to continue ?");
					if(RetVal==false)
						return false;
					else
						return true;		
			}
			
			return true;
		}
		else
		{
			alert(sErrors);
			return false;
		}
	}
	function Body_OnLoad()
	{
		optClient_Click();
		optPOA_Click();
	}
	
		function SelectAll(Id)
		{					
					if(Id == "chkSelectAll")
					{						
						for (var i=0;i<document.all.length;i++)
						{	
							var e=document.all(i);				
							if (e.name == 'chkRelease')
							{
								e.checked=document.all("chkSelectAll").checked;								
								document.all("cmdLostSlipAutho").disabled=false;															
								document.all("cmdLostSlipUnAutho").disabled="disabled";															
							}
						}
					}
					if(Id == "chkSelectAllUnRelease")
					{
						for (var i=0;i<document.all.length;i++)
						{	
							var e=document.all(i);				
							if (e.name == 'chkUnRelease')
							{
								e.checked=document.all("chkSelectAllUnRelease").checked;								
								document.all("cmdLostSlipUnAutho").disabled=false;															
								document.all("cmdLostSlipAutho").disabled="disabled";
							}
						}
					}	
		}
		
		function IsSelected(ID)
		{
			var chkAuthFlag = 0;
			for(var i = 0; i < document.getElementsByName(ID).length; i++)
			{
				if(document.getElementsByName(ID).item(i).checked )
				{
					chkAuthFlag = 1;
					break;
				}	
			}
			if(chkAuthFlag == 0 )
			{
				alert("Please select Records.");
				return false;	
			}
				return true;
		}
		
		
			function submitMe()
			{
				var retVal = false;
				
				var sFromDate = document.all("txtFromDate").value;
				var sToDate = document.all("txtToDate").value;
				
				if(document.all("txtFromDate").value== "dd/mm/yyyy" && document.all("txtToDate").value!= "dd/mm/yyyy")
				{
					alert("Error, Enter valid data range.");
					return(false);
				}				
				if(document.all("txtFromDate").value!= "dd/mm/yyyy" && document.all("txtToDate").value=="dd/mm/yyyy")
				{
					alert("Error, Enter valid data range.");
					return(false);
				} 
				retVal = isDate(sFromDate,"dd/MM/yyyy") 
					&& isDate(sToDate,"dd/MM/yyyy");
				if(retVal) 
				{
				var retValCompare = compareDates(sFromDate,sToDate);
					if(!retValCompare)
					{
					alert("Error, From Date is greater than To Date.");
					return(retValCompare);
					}
				}
				else
				{
				alert("Please Enter From Date and To Date.");
				return(false);
				}				
				return(true);				
			}

		function onChaneSERIES(From,To)
		{
		
			document.getElementById(To).value=document.getElementById(From).value;
		}
		</script>
	</HEAD>
	<body language="javascript" onload="Body_OnLoad();InitializeMenuArea();addhandlers(document.all)">
		<DIV style="Z-INDEX: 1; LEFT: 50px; VISIBILITY: visible; WIDTH: 100%; POSITION: absolute; TOP: 10px">
			<form id="LostSlips" method="post" runat="server">
				<table style="WIDTH: 100%; HEIGHT: 27px">
					<TR>
						<TD align="left"><STRONG><asp:label id="lblTitle" runat="server" Width="413px" Font-Size="X-Small" CssClass="pagetitle"
									Font-Bold="True">Mark Block Slips</asp:label><INPUT id="hdnOprMode" style="WIDTH: 21px; HEIGHT: 19px" type="hidden" size="1" name="hdnOprMode"
									runat="server"><INPUT id="hdnUserId" style="WIDTH: 8px; HEIGHT: 19px" type="hidden" size="1" name="hdnUserId"
									runat="server"></STRONG></TD>
					</TR>
					<TR>
						<TD align="left"><asp:label id="lblMessage" runat="server" Width="100%" ForeColor="Red"></asp:label></TD>
					</TR>
					<TR id="rowLostSlipEntry" runat="server">
						<TD align="left">
							<TABLE id="Table1" style="BORDER-RIGHT: lightsteelblue 1px solid; BORDER-TOP: lightsteelblue 1px solid; BORDER-LEFT: lightsteelblue 1px solid; WIDTH: 95%; BORDER-BOTTOM: lightsteelblue 1px solid"
								cellSpacing="0" cellPadding="0" align="left" border="0">
								<TR>
									<TD>Instruction</TD>
									<TD><SELECT id="ddlInstType" name="ddlInstType" runat="server"></SELECT></TD>
									<TD>Slip Series&nbsp;</TD>
									<TD><INPUT class="inputtext" id="txtSeries" style="WIDTH: 60px; HEIGHT: 20px" type="text" maxLength="8"
											size="8" runat="server" >&nbsp;From&nbsp; <INPUT class="inputtext" id="txtFromSlipNo" style="WIDTH: 100px; HEIGHT: 20px" type="text"
											maxLength="16" size="14" name="txtFromSlipNo" runat="server" onchange="onChaneSERIES('txtFromSlipNo','txtToSlipNo');">&nbsp;To&nbsp; <INPUT class="inputtext" id="txtToSlipNo" style="WIDTH: 100px; HEIGHT: 20px" type="text"
											maxLength="16" size="14" name="txtToSlipNo" runat="server"></TD>
								</TR>
								<TR>
									<TD>Issue Type</TD>
									<TD><INPUT id="optClient" onclick="optClient_Click()" type="radio" CHECKED value="optClient"
											name="optIssueType" runat="server">&nbsp;Client&nbsp; <INPUT id="optPOA" onclick="optPOA_Click()" type="radio" value="optPOA" name="optIssueType"
											runat="server">&nbsp;POA</TD>
								</TR>
								<TR id="CLIENTID">
									<td>Client ID</td>
									<td><INPUT class="InputText" id="txtClientDPID" style="WIDTH: 62px; HEIGHT: 20px" maxLength="8"
											size="5" name="txtClientDPID" runat="server" Width="137" Height="20px"><INPUT class="inputtext" id="txtClientId" onblur="addZerosToLeft(this)" style="WIDTH: 81px; HEIGHT: 20px"
											type="text" maxLength="8" size="8" name="Text1" runat="server">&nbsp;<BUTTON class="InputButton" id="cmdSearchClients" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchClients_OnClick();"
											type="button">...</BUTTON>&nbsp;</td>
								</TR>
								<TR id="POAID">
									<TD style="WIDTH: 78px">POA ID</TD>
									<TD><INPUT class="InputText" id="txtPOAId" onblur="addZerosToLeft(this)" style="WIDTH: 90px; HEIGHT: 20px"
											type="text" maxLength="6" onchange="txtClientId_onChange()" size="9" name="txtPOAId"
											runat="server" Width="113px" Height="18px"><BUTTON class="InputButton" id="cmdPOAHelpList" style="WIDTH: 20px; HEIGHT: 20px" onclick="ShowPOAList();"
											name="cmdPOAHelpList" type="button">...</BUTTON></TD>
								</TR>
								<tr>
									<TD>Remarks</TD>
									<TD colSpan="2"><INPUT class="inputtext" id="txtRemarks" style="WIDTH: 325px; HEIGHT: 20px" type="text"
											maxLength="50" size="39" name="txtRemarks" runat="server"><INPUT class="InputText" id="hdnSlipSeries" style="DISPLAY: none; WIDTH: 18px; HEIGHT: 19px"
											type="text" maxLength="2" size="1" name="hdnSlipSeries" runat="server"><INPUT class="InputText" id="hdnFromSlipNo" style="DISPLAY: none; WIDTH: 18px; HEIGHT: 19px"
											type="text" maxLength="2" size="1" name="hdnFromSlipNo" runat="server"><INPUT class="InputText" id="hdnOldINst" style="DISPLAY: none; WIDTH: 18px; HEIGHT: 19px"
											type="text" maxLength="2" size="1" name="hdnOldINst" runat="server">&nbsp;</TD>
								</tr>
								<tr>
									<td>DIS Cancellation Reason</td>
									<td colspan="3"><asp:DropDownList ID="ddlDISCacellation" CssClass="InputSelect" Runat="server"></asp:DropDownList></td>
								</tr>
								<TR>
									<TD></TD>
									<TD colSpan="2">
										<span style="DISPLAY: none"><INPUT id="chkMark75PercSlips" tabIndex="0" type="checkbox" name="chkMark75PercSlips" runat="server"
												Width="68px">Mark 75% Slips</span> <INPUT id="chkPunchedAtCDAS" onclick="chkPunchedAtCDAS_onClick();" tabIndex="0" type="checkbox"
											name="chkPunchedAtCDAS" runat="server" Width="68px">&nbsp;Punched At CDAS</TD>
									<TD align="right">&nbsp;<INPUT class="InputButton" id="cmdDelete" style="WIDTH: 80px; HEIGHT: 20px" disabled accessKey="s"
											onclick="return ValidateEntry();" type="submit" value="Delete" name="cmdDelete" runat="server" DESIGNTIMEDRAGDROP="46">&nbsp;<INPUT class="InputButton" id="cmdUpdate" style="WIDTH: 80px; HEIGHT: 20px" disabled accessKey="s"
											onclick="return ValidateEntry();" type="submit" value="Update" name="cmdUpdate" runat="server" DESIGNTIMEDRAGDROP="46">&nbsp;<INPUT class="InputButton" id="cmdSave" style="WIDTH: 80px; HEIGHT: 20px" accessKey="s"
											onclick="return ValidateEntry();" type="submit" value="Save" name="cmdSave" runat="server" DESIGNTIMEDRAGDROP="46">&nbsp;<INPUT class="InputButton" id="cmdNew" style="WIDTH: 80px; HEIGHT: 20px" accessKey="n"
											onclick="return ClearDetails();" type="button" value="Clear" name="cmdNew"></TD>
								</TR>
							</TABLE>
						</TD>
					</TR>
					<TR>
						<TD align="left"><INPUT class="InputButton" id="cmdToggleFilter" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdToggleFilter_Onclick(this.value)"
								type="button" value="-" name="cmdSchemeSearch"> <INPUT class="InputText" id="hdnFilterFlag" style="DISPLAY: none; WIDTH: 18px; HEIGHT: 19px"
								type="text" maxLength="2" size="1" name="txtSchemeCode" runat="server"><asp:label id="lblSubTitle" runat="server" Width="413px" Font-Size="X-Small" CssClass="pagetitle"
								Font-Bold="True">View Block Slip Details</asp:label></TD>
					</TR>
					<tr id="tblFilter">
						<td>
							<table style="BORDER-RIGHT: lightsteelblue 1px solid; BORDER-TOP: lightsteelblue 1px solid; BORDER-LEFT: lightsteelblue 1px solid; WIDTH: 95%; BORDER-BOTTOM: lightsteelblue 1px solid"
								width="95%" border="0">
								<TR>
									<TD style="HEIGHT: 22px">Instruction</TD>
									<TD style="HEIGHT: 22px"><SELECT id="lstSearchInstType" name="lstSearchInstType" runat="server"></SELECT></TD>
									<TD style="HEIGHT: 22px">Slip Series</TD>
									<TD style="HEIGHT: 22px"><INPUT class="inputtext" id="txtSearchSlipSeries" style="WIDTH: 60px; HEIGHT: 20px" type="text"
											maxLength="8" size="7" name="txtFromSlipNo" runat="server">&nbsp;From <INPUT class="inputtext" id="txtSearchFromSlip" style="WIDTH: 100px; HEIGHT: 20px" type="text"
											maxLength="16" size="14" name="Text1" runat="server" onchange="onChaneSERIES('txtSearchFromSlip','txtSearchToSlip');">&nbsp;To <INPUT class="inputtext" id="txtSearchToSlip" style="WIDTH: 100px; HEIGHT: 20px" type="text"
											maxLength="16" size="14" name="Text1" runat="server"></TD>
								</TR>
								<TR>
									<TD>Remarks</TD>
									<TD colSpan="3"><INPUT class="inputtext" id="txtSearchRemarks" style="WIDTH: 326px; HEIGHT: 20px" type="text"
											maxLength="20" size="49" name="Text1" runat="server"></TD>
								</TR>
								<TR>
									<TD>Marked By</TD>
									<TD><INPUT class="inputtext" id="txtSearchMarkedBy" style="WIDTH: 100px; HEIGHT: 20px" type="text"
											maxLength="20" size="14" name="Text1" runat="server"></TD>
									<TD>From Date</TD>
									<TD align="left"><INPUT class="inputText" id="txtFromDate" style="HEIGHT: 20px" type="text" maxLength="10"
											value="dd/mm/yyyy" name="txtFromDate" runat="server" size="11">&nbsp;To <INPUT class="inputText" id="txtToDate" style="HEIGHT: 20px" type="text" maxLength="10"
											value="dd/mm/yyyy" name="Text1" runat="server" size="11">&nbsp;<INPUT class="inputtext" id="txtSearchClientId" style="DISPLAY: none; WIDTH: 56px; HEIGHT: 20px"
											type="text" maxLength="20" size="4" name="Text1" runat="server"></TD>
								</TR>
								<TR>
									<TD>Status</TD>
									<TD><SELECT id="lstStatus" style="WIDTH: 104px" name="lstStatus" runat="server">
											<OPTION value="All" selected>All</OPTION>
											<OPTION value="1">Captured</OPTION>
											<OPTION value="2">Released</OPTION>
										</SELECT></TD>
									<TD></TD>
									<TD align="right"><asp:button id="cmdSearchLostSlips" accessKey="e" runat="server" Width="80px" Font-Size="X-Small"
											CssClass="InputButton" Height="20px" Text="Search"></asp:button>
										<INPUT class="inputbutton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="c"
											onclick="ClearFilter()" type="button" value="Clear" name="cmdClear"></TD>
								</TR>
							</table>
						</td>
					</tr>
					<TR id="rowViewLostSlipDetails" runat="server">
						<TD align="left">
							<TABLE id="Table2" style="BORDER-RIGHT: lightsteelblue 1px solid; BORDER-TOP: lightsteelblue 1px solid; BORDER-LEFT: lightsteelblue 1px solid; WIDTH: 95%; BORDER-BOTTOM: lightsteelblue 1px solid"
								cellSpacing="0" cellPadding="0" border="0">
								<TR>
									<TD colSpan="6"><asp:button id="cmdFirst" accessKey="[" runat="server" Width="20px" CssClass="InputButton" Height="20px"
											Text="<<"></asp:button>&nbsp;<asp:button id="cmdPrev" accessKey="," runat="server" Width="20px" CssClass="InputButton" Height="20px"
											Text="<"></asp:button>&nbsp; Page &nbsp;
										<asp:label id="currentpg" runat="server" Width="16px">1</asp:label>&nbsp;of&nbsp;&nbsp;
										<asp:label id="TotalPg" runat="server" Width="19px">1</asp:label>&nbsp;
										<asp:button id="cmdNext" accessKey="." runat="server" Width="20px" CssClass="InputButton" Height="20px"
											Text=">"></asp:button>&nbsp;<asp:button id="cmdLast" accessKey="]" runat="server" Width="20px" CssClass="InputButton" Height="20px"
											Text=">>"></asp:button></TD>
									<TD></TD>
								</TR>
								<TR>
									<TD colSpan="6"><asp:xml id="xmlLostSlips" runat="server" TransformSource="css/LostSlipsSearch.xslt"></asp:xml></TD>
									<TD></TD>
								</TR>
								<TR>
									<TD colSpan="6"><asp:xml id="xmlLostSlipsAutho" runat="server" TransformSource="css/LostSlips.xslt"></asp:xml></TD>
									<TD></TD>
								</TR>
								<TR id="rowAutho" style="DISPLAY: none" runat="server">
									<TD align="right" colSpan="6"><INPUT class="InputButton" id="cmdLostSlipAutho" style="WIDTH: 80px; HEIGHT: 20px" disabled
											type="submit" value="Authorize" onclick="return IsSelected('chkRelease')" name="cmdSave" runat="server">
										<INPUT class="InputButton" id="cmdLostSlipUnAutho" style="WIDTH: 80px; HEIGHT: 20px" disabled
											type="submit" value="UnAuthorize" onclick="return IsSelected('chkUnRelease')"  name="cmdSave" runat="server"></TD>
									<TD></TD>
								</TR>
							</TABLE>
						</TD>
					</TR>
				</table>
			</form>
		</DIV>
	</body>
</HTML>
