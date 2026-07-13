<%@ Page language="c#" Codebehind="LostSlips.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.LostSlips" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>LostSlips</title>
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/tabsheet.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<script>

	function getSignatureClientId()
	{	
		return document.all("txtClientId").value;
	}
		
	function cmdFromClient_Click()
	{ 
		var retVal; 
		retVal = window.showModalDialog("FrameBOClientHelpList.htm"); 
		if (retVal != null)
		{
			document.all("txtClientId").value=retVal.ClientId;
		}
		
	}
	
	function cmdToClient_Click()
	{ 
		var retVal; 
		retVal = window.showModalDialog("FrameBOClientHelpList.htm"); 
		if (retVal != null)
		{
			document.all("txtSearchClientId").value=retVal.ClientId;
		}
		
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
		
	}
	function chkPunchedAtDpm_onClick()
	{
		
		
		if(document.all("chkPunchedAtDpm").checked ==  true )
		{	
			//alert("Checked");
			document.all("txtRemarks").value = "Instruction Punched At DPM.";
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
	document.all("lstStatus").selectedIndex = 0;
    document.getElementById("ddlDISCacellation").selectedIndex = 0;
    document.getElementById("lstSearchInstType").selectedIndex = 0;         
	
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
					 e.name == "txtSearchToSlip" ||
					 e.name == "txtClientId"||
					 e.name == "txtSearchClientId"
					 )
			{        
				e.onkeypress = new Function ("eventHandler('NUMBER')");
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
	
		function SelectAll()
		{
				
			for (var i=0;i<document.all.length;i++)
			{	
				var e=document.all(i);
				if (e.name =='chkRelease')
				{	//alert(document.all.length);
					e.checked=document.all("chkSelectAll").checked;
					document.all("cmdLostSlipAutho").disabled=false;
					
				}
			}
		}
		
		function IsSelected()
		{
			var chkAuthFlag = 0;
			
			for(var i = 0; i < document.getElementsByName("chkRelease").length; i++)
			{
				if(document.getElementsByName("chkRelease").item(i).checked )
				{
					chkAuthFlag = 1;
					break;
				}	
				
			}
			
			
			if(chkAuthFlag == 0 )
			{
				alert("Please select Records to authorise.");
				return false;	
			}
			
			
				return true;
		}
		function onchFromSlipNo()
		{
				document.getElementById("txtToSlipNo").value=document.getElementById("txtFromSlipNo").value;
		}
		
		</script>
	</HEAD>
	<body language="javascript" onload="InitializeMenuArea();addhandlers(document.all)">
		<DIV style="Z-INDEX: 1; POSITION: absolute; WIDTH: 100%; VISIBILITY: visible; TOP: 10px; LEFT: 50px">
			<form id="LostSlips" method="post" runat="server">
				<table style="WIDTH: 100%; HEIGHT: 27px">
					<TR>
						<TD align="left"><STRONG><asp:label id="lblTitle" runat="server" Font-Bold="True" CssClass="pagetitle" Font-Size="X-Small"
									Width="413px">Blocked Instruction Slips</asp:label><INPUT id="hdnOprMode" style="WIDTH: 21px; HEIGHT: 19px" type="hidden" size="1" runat="server"><INPUT id="hdnUserId" style="WIDTH: 8px; HEIGHT: 19px" type="hidden" size="1" name="hdnUserId"
									runat="server"></STRONG></TD>
					</TR>
					<TR>
						<TD align="left"><asp:label id="lblMessage" runat="server" Width="100%" ForeColor="Red"></asp:label></TD>
					</TR>
					<TR id="rowLostSlipEntry" runat="server">
						<TD align="left">
							<TABLE id="Table1" style="BORDER-BOTTOM: lightsteelblue 1px solid; BORDER-LEFT: lightsteelblue 1px solid; WIDTH: 95%; BORDER-TOP: lightsteelblue 1px solid; BORDER-RIGHT: lightsteelblue 1px solid"
								cellSpacing="0" cellPadding="0" align="left" border="0">
								<TR>
									<TD>Instruction</TD>
									<TD><SELECT id="ddlInstType" name="ddlInstType" runat="server"></SELECT></TD>
									<TD>Slip Series&nbsp;</TD>
									<TD><INPUT class="inputtext" id="txtSeries" style="WIDTH: 60px; HEIGHT: 20px" maxLength="8"
											size="8" name="txtFromSlipNo" runat="server">&nbsp;From&nbsp; <INPUT class="inputtext" id="txtFromSlipNo" style="WIDTH: 100px; HEIGHT: 20px" maxLength="16"
											size="14" name="txtFromSlipNo" runat="server" onchange="onchFromSlipNo()">&nbsp;To&nbsp; <INPUT class="inputtext" id="txtToSlipNo" style="WIDTH: 100px; HEIGHT: 20px" maxLength="16"
											size="14" name="txtToSlipNo" runat="server"></TD>
								</TR>
								<TR>
									<TD>Client Id</TD>
									<TD><INPUT class="inputtext" id="txtClientId" style="WIDTH: 100px; HEIGHT: 20px" maxLength="8"
											size="14" name="Text1" runat="server">&nbsp;<BUTTON class="InputButton" id="cmdFromClient" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdFromClient_Click();"
											tabIndex="5" name="cmdFromClient" value="Save">...</BUTTON></TD>
									<TD>Remarks</TD>
									<TD><INPUT class="inputtext" id="txtRemarks" style="WIDTH: 328px; HEIGHT: 20px" maxLength="50"
											size="49" name="txtRemarks" runat="server"></TD>
								</TR>
								<TR>
									<td>DIS Cancellation Reason</td>
									<td colspan="3"><asp:DropDownList ID="ddlDISCacellation" CssClass="InputSelect" Runat="server"></asp:DropDownList></td>
								</TR>
								<TR>
									<TD></TD>
									<TD align="right" colSpan="3">&nbsp; <span style="DISPLAY: none"><INPUT id="chkMark75PercSlips" onclick="chkPunchedAtDpm_onClick();" tabIndex="0" type="checkbox"
												name="chkMark75PercSlips" runat="server" Width="68">&nbsp;Mark 75% Slips</span>
										<INPUT id="chkPunchedAtDpm" onclick="chkPunchedAtDpm_onClick();" tabIndex="0" type="checkbox"
											name="chkPunchedAtDpm" runat="server" Width="68">&nbsp;Punched At DPM</TD>
								</TR>
								<TR>
									<TD></TD>
									<TD><INPUT class="InputText" id="hdnSlipSeries" style="WIDTH: 18px; DISPLAY: none; HEIGHT: 19px"
											maxLength="2" size="1" name="hdnSlipSeries" runat="server"><INPUT class="InputText" id="hdnFromSlipNo" style="WIDTH: 18px; DISPLAY: none; HEIGHT: 19px"
											maxLength="2" size="1" name="hdnFromSlipNo" runat="server"><INPUT class="InputText" id="hdnOldINst" style="WIDTH: 18px; DISPLAY: none; HEIGHT: 19px"
											maxLength="2" size="1" name="hdnOldINst" runat="server"></TD>
									<TD></TD>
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
								type="button" value="-" name="cmdSchemeSearch"> <INPUT class="InputText" id="hdnFilterFlag" style="WIDTH: 18px; DISPLAY: none; HEIGHT: 19px"
								maxLength="2" size="1" name="txtSchemeCode" runat="server"><asp:label id="lblSubTitle" runat="server" Font-Bold="True" CssClass="pagetitle" Font-Size="X-Small"
								Width="413px"> View Blocked Slips</asp:label></TD>
					</TR>
					<tr id="tblFilter">
						<td>
							<table style="BORDER-BOTTOM: lightsteelblue 1px solid; BORDER-LEFT: lightsteelblue 1px solid; WIDTH: 95%; BORDER-TOP: lightsteelblue 1px solid; BORDER-RIGHT: lightsteelblue 1px solid"
								width="95%" border="0">
								<TR>
									<TD style="HEIGHT: 22px">Instruction</TD>
									<TD style="HEIGHT: 22px"><SELECT id="lstSearchInstType" name="lstSearchInstType" runat="server"></SELECT></TD>
									<TD style="HEIGHT: 22px">Slip Series</TD>
									<TD style="HEIGHT: 22px"><INPUT class="inputtext" id="txtSearchSlipSeries" style="WIDTH: 60px; HEIGHT: 20px" maxLength="8"
											size="7" name="txtFromSlipNo" runat="server">&nbsp;From <INPUT class="inputtext" id="txtSearchFromSlip" style="WIDTH: 100px; HEIGHT: 20px" maxLength="16"
											size="14" name="Text1" runat="server">&nbsp;To <INPUT class="inputtext" id="txtSearchToSlip" style="WIDTH: 100px; HEIGHT: 20px" maxLength="16"
											size="14" name="Text1" runat="server"></TD>
								</TR>
								<TR>
									<TD style="HEIGHT: 24px">Client Id</TD>
									<TD style="HEIGHT: 24px"><INPUT class="inputtext" id="txtSearchClientId" style="WIDTH: 100px; HEIGHT: 20px" maxLength="8"
											size="14" name="Text1" runat="server">&nbsp;<BUTTON class="InputButton" id="cmdToClient" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdToClient_Click();"
											tabIndex="5" name="cmdToClient" value="Save">...</BUTTON></TD>
									<TD style="HEIGHT: 24px">Remarks</TD>
									<TD style="HEIGHT: 24px" align="left"><INPUT class="inputtext" id="txtSearchRemarks" style="WIDTH: 319px; HEIGHT: 20px" maxLength="20"
											size="47" name="Text1" runat="server"></TD>
								</TR>
								<TR>
									<TD>Marked By</TD>
									<TD><INPUT class="inputtext" id="txtSearchMarkedBy" style="WIDTH: 100px; HEIGHT: 20px" maxLength="20"
											size="14" name="Text1" runat="server"></TD>
									<TD>Date From</TD>
									<TD align="left"><INPUT class="inputText" id="txtFromDate" style="WIDTH: 86px; HEIGHT: 20px" maxLength="10"
											value="dd/mm/yyyy" name="txtFromDate" runat="server">&nbsp;To <INPUT class="inputText" id="txtToDate" style="WIDTH: 86px; HEIGHT: 20px" maxLength="10"
											value="dd/mm/yyyy" name="Text1" runat="server"></TD>
								</TR>
								<TR>
									<TD>Status</TD>
									<TD><SELECT id="lstStatus" style="WIDTH: 110px" name="lstStatus" runat="server">
											<OPTION value="0" selected>All</OPTION>
											<OPTION value="1">Captured</OPTION>
											<OPTION value="2">Authorized</OPTION>
										</SELECT></TD>
									<TD></TD>
									<TD align="left"></TD>
								</TR>
								<TR>
									<TD style="HEIGHT: 1px"></TD>
									<TD style="HEIGHT: 1px" colSpan="3"></TD>
								</TR>
								<TR>
									<TD></TD>
									<TD><INPUT id="hdnCurrentPage" style="WIDTH: 16px; HEIGHT: 20px" type="hidden" size="1" name="hdnCurrentPage"
											runat="server"><INPUT id="hdnTotalPage" style="WIDTH: 16px; HEIGHT: 20px" type="hidden" size="1" name="hdnTotalPage"
											runat="server"></TD>
									<TD></TD>
									<TD align="right"><asp:button id="cmdSearchLostSlips" accessKey="e" runat="server" CssClass="InputButton" Font-Size="X-Small"
											Width="80px" Text="Search" Height="20px"></asp:button>
										<INPUT class="inputbutton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="c"
											onclick="ClearFilter()" type="button" value="Clear" name="cmdClear"></TD>
								</TR>
							</table>
						</td>
					</tr>
					<TR id="rowViewLostSlipDetails" runat="server">
						<TD align="left">
							<TABLE id="Table2" style="BORDER-BOTTOM: lightsteelblue 1px solid; BORDER-LEFT: lightsteelblue 1px solid; WIDTH: 95%; BORDER-TOP: lightsteelblue 1px solid; BORDER-RIGHT: lightsteelblue 1px solid"
								cellSpacing="0" cellPadding="0" border="0">
								<TR>
									<TD colSpan="6"><asp:button id="cmdFirst" accessKey="[" runat="server" CssClass="InputButton" Width="20px" Text="<<"
											Height="20px" Enabled="False"></asp:button>&nbsp;<asp:button id="cmdPrev" accessKey="," runat="server" CssClass="InputButton" Width="20px" Text="<"
											Height="20px" Enabled="False"></asp:button>&nbsp; Page &nbsp;
										<asp:label id="currentpg" runat="server" Width="16px"></asp:label>&nbsp;of&nbsp;&nbsp;
										<asp:label id="TotalPg" runat="server" Width="19px"></asp:label>&nbsp;
										<asp:button id="cmdNext" accessKey="." runat="server" CssClass="InputButton" Width="20px" Text=">"
											Height="20px" Enabled="False"></asp:button>&nbsp;<asp:button id="cmdLast" accessKey="]" runat="server" CssClass="InputButton" Width="20px" Text=">>"
											Height="20px" Enabled="False"></asp:button></TD>
									<TD></TD>
								</TR>
								<TR>
									<TD colSpan="6"><asp:xml id="xmlLostSlips" runat="server" TransformSource="css/ViewLostSlips.xslt"></asp:xml></TD>
									<TD></TD>
								</TR>
								<TR id="rowAutho" style="DISPLAY: none" runat="server">
									<TD align="right" colSpan="6"><INPUT class="InputButton" id="cmdLostSlipAutho" style="WIDTH: 80px; HEIGHT: 20px" disabled
											onclick="return IsSelected()" type="submit" value="Authorize" name="cmdSave" runat="server"></TD>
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
