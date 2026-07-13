<%@ Page language="c#" Codebehind="DebarredPanOrNameDetails.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.DebarredPanOrNameDetails" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>View_DebarredPanOrNameDetails</title>
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/maskcontrols.js"></SCRIPT>
		<script>
		 
		function addhandlers(f)
		{
		
		for(var i = 0; i < f.length; i++){
         var e = f[i];      
		 // numbers  
         if (e.name == "txtName" ||e.name == "txtRemarks")
			{        
				e.onkeypress = new Function ("eventHandler('STRING')") ;	
			}
			
		 else if(e.name == "txtPAN" || e.name == "txtSearchPAN")
			{        
				e.onkeypress = new Function ("eventHandler('PAN','')") ;	
			}
			
		}      
		 return true ;
	}
	
	function ClearDetails()
	{	
		document.all("OptDebarrtedPAN").checked=true;	
		document.all("OptNAME").checked=false;
		OptDebarrtedPAN_OnClick();
		document.all("txtPAN").value="";
		document.all("txtName").value="";
		document.all("txtRemarks").value="";
		document.all("txtEntryBy").value="";
		document.all("txtEntryOn").value="";
		document.all("txtAuthBy").value="";
		document.all("txtAuthOn").value="";
		document.all("txtCanceledBy").value="";
		document.all("txtCancelledOn").value="";
		document.all("cmdSave").disabled=false;
		document.all("cmdUpdate").disabled=true;
		document.all("cmdCancel").disabled=true;
		document.all("cmdRelease").disabled=true;
		if(document.all("OptDebarrtedPAN").checked==true)
		{
			if(document.all("trPAN").style.display=="inline")
			document.all("txtPAN").focus();
		}
		
	}
	
	function ValidateEntry()
	{
		var sErrors="";
		if(document.all("OptDebarrtedPAN").checked == true)
		{
			if(document.all("txtPAN").value.length==0)
			{
				sErrors=sErrors + "Missing PAN\n";
			}
			if(document.all("txtPAN").value.length < 10)
			{
				sErrors=sErrors + "Invalid PAN\n";
			}
		}
		if(document.all("OptNAME").checked == true)
		{
			if(document.all("txtName").value.length==0)
			{
				sErrors=sErrors + "Missing NAME\n";
			}
		}
	
	if(sErrors.length!=0)
	{
		alert(sErrors);
		return false;
	}
	else
	{
		return true;
	}
		return true;
	}

    function ValidateRelease()
    {
		
		var count ;
		var SelCnt;
		SelCnt = 0;
		chkCollection = document.getElementsByName("chkStatus");
		count  = chkCollection.length;		
		for (i=0 ; i < count ; i ++)	
		{
			if (chkCollection.item(i).checked) 
			SelCnt ++;	
		}
		if(SelCnt == 0)
		{
		alert ("Please select record(s) to release ");		 
		return false ;
		}
		
		if(document.all("txtEntryBy").value != "")
		{
			if(document.all("txtEntryBy").value == document.all("HdnUserId").value)
			{
				alert("Maker and Checker can not be same.");
				return false;
			}
		}
		
    
    }
    function ClearSearchDetails()
    {
		document.all("txtSearchPAN").value="";
		document.all("txtSearchName").value="";
		document.all("lstType").value="P";
    }
    
   function OptDebarrtedPAN_OnClick()
	{
		
		document.all("OptDebarrtedPAN").checked=true;
		document.all("OptName").checked=false;
		
		if(document.all("OptDebarrtedPAN").checked)
		{
			document.all("trPAN").style.display="inline";
			document.all("trNAME").style.display="none";
		}
		else
		{
			document.all("trPAN").style.display="none";
			document.all("trNAME").style.display="inline";
		}
		document.all("txtRemarks").value="";
		document.all("txtEntryBy").value="";
		document.all("txtEntryOn").value="";
		document.all("txtAuthBy").value="";
		document.all("txtAuthOn").value="";
		document.all("txtCanceledBy").value="";
		document.all("txtCancelledOn").value="";
		document.all("txtPAN").value="";
		document.all("txtName").value="";
	}
	
	function OptName_OnClick()
	{
		if(document.all("OptName").checked)
		{				
			document.all("trPAN").style.display="none";
			document.all("trNAME").style.display="inline";
		}
		else
		{
			document.all("trPAN").style.display="inline";
			document.all("trNAME").style.display="none";
		}
		document.all("txtRemarks").value="";
		document.all("txtEntryBy").value="";
		document.all("txtEntryOn").value="";
		document.all("txtAuthBy").value="";
		document.all("txtAuthOn").value="";
		document.all("txtCanceledBy").value="";
		document.all("txtCancelledOn").value="";
		document.all("txtPAN").value="";
		document.all("txtName").value="";
	}
	
	function lstType_OnChange()
	{
		if(document.all("lstType").value == "P")
		{
			document.all("txtSearchName").disabled=true;
			document.all("txtSearchPAN").disabled=false;
		}
		else
		{
			document.all("txtSearchName").disabled=false;
			document.all("txtSearchPAN").disabled=true;
		}
	}

		</script>
	</HEAD>
	<body onload="InitializeMenuArea();addhandlers(document.all); OptDebarrtedPAN_OnClick(); lstType_OnChange();">
		<DIV style="Z-INDEX: 1; LEFT: 40px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 5px">
			<form id="View_Courier_master" method="post" runat="server">
				<TABLE id="MainPanel" cellSpacing="0" cellPadding="0" width="100%" border="0">
					<TR>
						<TD colSpan="2"><asp:label id="lblTitle" runat="server" Height="20px" Width="328px" CssClass="pagetitle" Font-Size="X-Small"
								Font-Bold="True">Debarred PAN/NAME Details</asp:label></TD>
					</TR>
					<TR>
						<TD colSpan="2"><asp:label id="lblMessage" runat="server" ForeColor="Red" WIDTH="526px"></asp:label></TD>
					</TR>
					<TR>
						<TD style="WIDTH: 353px" vAlign="top" width="353">
							<TABLE id="Table2" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; BORDER-BOTTOM: 1px solid"
								cellSpacing="0" cellPadding="0" border="0">
								<TR>
									<TD style="WIDTH: 77px">Type</TD>
									<TD><INPUT id="OptDebarrtedPAN" onclick="OptDebarrtedPAN_OnClick();" tabIndex="1" type="radio"
											CHECKED value="OptDebarrtedPAN" name="OptDisplay" runat="server">Debarred 
										PAN&nbsp; <INPUT id="OptNAME" onclick="OptName_OnClick();" tabIndex="2" type="radio" value="OptNAME"
											name="OptDisplay" runat="server">Suspicious Name</TD>
								</TR>
								<TR id="trPAN">
									<TD style="WIDTH: 77px">PAN</TD>
									<TD><INPUT class="InputText" id="txtPAN" style="WIDTH: 112px; HEIGHT: 20px" tabIndex="3" type="text"
											maxLength="10" size="13" name="txtPAN" runat="server">
										<asp:label id="Label2" runat="server" ForeColor="Red">*</asp:label></TD>
								</TR>
								<TR id="trNAME">
									<TD style="WIDTH: 77px; HEIGHT: 21px">NAME</TD>
									<TD style="HEIGHT: 21px"><INPUT class="InputText" id="txtName" style="WIDTH: 256px; HEIGHT: 20px" tabIndex="4" type="text"
											maxLength="135" size="37" name="txtName" runat="server" Height="20px" Width="138px">
										<asp:label id="Label3" runat="server" ForeColor="Red">*</asp:label></TD>
								</TR>
								<TR>
									<TD style="WIDTH: 77px">Remarks</TD>
									<TD><INPUT class="InputText" id="txtRemarks" style="WIDTH: 256px; HEIGHT: 20px" tabIndex="5"
											type="text" maxLength="50" size="38" name="Text1" runat="server" Height="20px" Width="138px"></TD>
								</TR>
								<TR>
									<TD style="WIDTH: 77px; HEIGHT: 21px">Entry On</TD>
									<TD style="HEIGHT: 21px"><INPUT class="InputText" id="txtEntryOn" style="WIDTH: 128px; HEIGHT: 20px" tabIndex="6"
											type="text" maxLength="50" size="16" name="txtEntryOn" runat="server" Height="20px" Width="138px" disabled>
										&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;By <INPUT class="InputText" id="txtEntryBy" style="WIDTH: 85px; HEIGHT: 20px" tabIndex="7"
											type="text" maxLength="50" size="9" name="txtEntryBy" runat="server" Height="20px" Width="138px" disabled>
									</TD>
								</TR>
								<TR>
									<TD style="WIDTH: 77px; HEIGHT: 21px">Auth&nbsp; On</TD>
									<TD style="HEIGHT: 21px"><INPUT class="InputText" id="txtAuthOn" style="WIDTH: 128px; HEIGHT: 20px" tabIndex="8"
											type="text" maxLength="50" size="16" name="txtAuthOn" runat="server" Height="20px" Width="138px" disabled>
										&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;By <INPUT class="InputText" id="txtAuthBy" style="WIDTH: 85px; HEIGHT: 20px" tabIndex="9"
											type="text" maxLength="50" size="9" name="txtAuthBy" runat="server" Height="20px" Width="138px" disabled></TD>
								</TR>
								<TR>
									<TD style="WIDTH: 77px; HEIGHT: 21px">Cancelled&nbsp;On</TD>
									<TD style="HEIGHT: 21px"><INPUT class="InputText" id="txtCancelledOn" style="WIDTH: 129px; HEIGHT: 20px" tabIndex="10"
											type="text" maxLength="50" size="16" name="txtCancelledOn" runat="server" Height="20px" Width="138px" disabled>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 
										By <INPUT class="InputText" id="txtCanceledBy" style="WIDTH: 85px; HEIGHT: 20px" tabIndex="11"
											type="text" maxLength="50" size="9" name="txtCancelledBy" runat="server" Height="20px"
											Width="138px" disabled></TD>
								</TR>
								<TR>
									<TD align="right" width="90%" colSpan="2"><INPUT class="inputbutton" id="cmdNew" style="WIDTH: 64px; HEIGHT: 20px" accessKey="n"
											onclick="ClearDetails()" tabIndex="12" type="button" value="New" name="Submit1">
										<INPUT class="inputbutton" id="cmdSave" style="WIDTH: 64px; HEIGHT: 20px" accessKey="s"
											onclick="return ValidateEntry();" tabIndex="13" type="submit" value="Save" runat="server">&nbsp;<INPUT class="inputbutton" id="cmdRelease" style="WIDTH: 64px; HEIGHT: 20px" accessKey="r"
											onclick="return ValidateRelease();" tabIndex="14" type="submit" value="Release" name="Submit1" runat="server">&nbsp;<INPUT class="inputbutton" id="cmdUpdate" style="WIDTH: 64px; HEIGHT: 20px" accessKey="s"
											onclick="return ValidateEntry();" tabIndex="15" type="submit" value="Update" name="Submit1" runat="server">&nbsp;<INPUT class="inputbutton" id="cmdCancel" style="WIDTH: 64px; HEIGHT: 20px" accessKey="c"
											onclick="return ValidateEntry();" tabIndex="16" type="submit" value="Cancel" name="Submit1" runat="server"></TD>
								</TR>
							</TABLE>
							<INPUT id="HdnUserId" style="WIDTH: 24px; HEIGHT: 19px" type="hidden" size="1" runat="server">
						</TD>
						<TD vAlign="top">
							<TABLE id="Table1" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; BORDER-BOTTOM: 1px solid"
								cellSpacing="0" cellPadding="0" width="80%" border="0">
								<TR>
									<TD style="WIDTH: 50px; HEIGHT: 7px">Type</TD>
									<TD style="WIDTH: 137px; HEIGHT: 7px" colSpan="1"><SELECT id="lstType" style="WIDTH: 112px" tabIndex="17" name="lstType" onchange="lstType_OnChange()"
											runat="server">
											<OPTION value="P" selected>PAN</OPTION>
											<OPTION value="N">NAME</OPTION>
										</SELECT></TD>
									<TD style="WIDTH: 66px; HEIGHT: 7px"></TD>
									<TD style="WIDTH: 133px; HEIGHT: 7px"></TD>
								</TR>
								<TR>
									<TD style="WIDTH: 50px; HEIGHT: 7px">PAN</TD>
									<TD style="WIDTH: 137px; HEIGHT: 7px"><INPUT class="InputText" id="txtSearchPAN" style="WIDTH: 112px; HEIGHT: 20px" tabIndex="18"
											type="text" maxLength="10" size="13" name="txtSearchPAN" runat="server"></TD>
									<TD style="WIDTH: 66px; HEIGHT: 7px">&nbsp;Name</TD>
									<TD style="WIDTH: 133px; HEIGHT: 7px"><INPUT class="InputText" id="txtSearchName" style="WIDTH: 194px; HEIGHT: 20px" tabIndex="19"
											type="text" maxLength="135" size="27" name="txtSearchName" runat="server" Height="20px" Width="138px"></TD>
								</TR>
								<TR>
									<TD style="HEIGHT: 7px" align="right" width="100%" colSpan="4">&nbsp; <input class="InputButton" id="cmdSearch" style="WIDTH: 64px; HEIGHT: 20px" tabIndex="20"
											type="button" value="Search" name="cmdSearch" runat="server"> <INPUT class="inputbutton" id="cmdClear" style="WIDTH: 64px; HEIGHT: 20px" accessKey="n"
											onclick="ClearSearchDetails()" tabIndex="21" type="button" value="Clear" name="Submit1"></TD>
								</TR>
								<TR>
									<TD style="WIDTH: 472px; HEIGHT: 3px" align="left" colSpan="4"><asp:button id="cmdFirst" tabIndex="22" runat="server" Height="20px" Width="20px" CssClass="InputButton"
											Text="<<"></asp:button>&nbsp;<asp:button id="cmdPrev" tabIndex="23" runat="server" Height="20px" Width="20px" CssClass="InputButton"
											Text="<"></asp:button>&nbsp;Page&nbsp;
										<asp:label id="currentpg" runat="server" Width="16px">1</asp:label>&nbsp;&nbsp; 
										of&nbsp;
										<asp:label id="TotalPg" runat="server" Width="19px">1</asp:label>&nbsp;&nbsp;
										<asp:button id="cmdNext" accessKey="." tabIndex="24" runat="server" Height="20px" Width="20px"
											CssClass="InputButton" Text=">"></asp:button>&nbsp;<asp:button id="cmdLast" accessKey="]" tabIndex="25" runat="server" Height="20px" Width="20px"
											CssClass="InputButton" Text=">>"></asp:button></TD>
								</TR>
								<TR>
									<TD colSpan="4"><asp:xml id="XmlPanNameDetails" runat="server" TransformSource="css/Debarred_Details.xslt"></asp:xml></TD>
								</TR>
							</TABLE>
						</TD>
					</TR>
				</TABLE>
			</form>
		</DIV>
	</body>
</HTML>
