<%@ Page language="c#" Codebehind="ISINWarningErrorDetails.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.ISINWarningErrorDetails" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
  <HEAD>
		<title>View_ISINWarningErrorDetails</title>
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
         if (e.name == "txtReference" ||e.name == "txtSummary" ||e.name == "txtDescription" )
			{        
				e.onkeypress = new Function ("eventHandler('STRING')") ;	
			}
			
		 else if (e.name == "txtToDate" || e.name == "txtFromDate" )
				{        
					e.onkeydown = new Function("date_onkeydown();");								
				}
		else  if (e.name == "txtISINNo" || e.name == "txtSearchISIN" )
				{        
					e.onkeypress = new Function ("eventHandler('ISIN')") ;									
				}
			
		}      
		 return true ;
	}
	
		function imposeMaxLength(Object, MaxLen)
		{
			Object.value=Object.value.substring(0,MaxLen)
		}
		
		
	function ClearDetails()
	{	
		document.all("txtISINNo").value="";
		document.all("txtISINNo").readOnly=false;
		document.all("txtSummary").value="";
		document.all("txtDescription").value="";
		document.all("txtReference").value="";
		document.all("txtEntryBy").value="";
		document.all("txtFromDate").value="dd/mm/yyyy";
		document.all("txtToDate").value="dd/mm/yyyy";
		document.all("txtEntryOn").value="";
		document.all("txtAuthBy").value="";
		document.all("txtAuthOn").value="";
		document.all("txtCanceledBy").value="";
		document.all("txtCancelledOn").value="";
		document.all("cmdSave").disabled=false;
		document.all("cmdUpdate").disabled=true;
		document.all("cmdCancel").disabled=true;
		document.all("cmdRelease").disabled=true;
		document.all("OptWarning").checked=true;
		document.all("chkDemat").checked=true;
		document.all("chkRemat").checked=true;
		document.all("chkPledge").checked=true;
		document.all("chkInstPunching").checked=true;
		document.all("txtISINNo").focus();
		
								 
	}
	
	function ValidateEntry()
	{
		var sErrors="";
		
		//chkPrintHolder
		
		/*var chkList ;
		var checkSum;
		checkSum = 0;
		chkList = document.all("chkPrintHolder");
		alert();
		alert(chkList.length);
		for(var i=0;i<chkList.length;i++)
		{
			if(chkList[i].checked)
			{
				checkSum = (checkSum * 1) + (chkList[i].value * 1);
			}
		}
		alert(checkSum);
		
		var count ;
		var SelCnt;
		SelCnt = 0;
		chkCollection = document.getElementsByName("chkPrintHolder");
		count  = chkCollection.length;	
		alert(count);	
		for (i=0 ; i < count ; i ++)	
		{
			if (chkCollection.item(i).checked) 
			SelCnt ++;	
		}
		alert(document.all("chkDemat").value);
		*/
		var businessdate=window.parent.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;
		if(document.all("txtISINNo").value=="")
			{
				sErrors=sErrors + "Missing ISIN\n";
			}
		if(document.all("txtFromDate").value=="dd/mm/yyyy")
			{
				sErrors=sErrors + "From Date is mandetory\n";
			}
		if(document.all("txtSummary").value=="")
			{
				sErrors=sErrors + "Missing Summary\n";
			}
		/*if(document.all("txtFromDate").value!="dd/mm/yyyy")
			{
				var retValCompFBDate= compareDates(businessdate,document.all("txtFromDate").value);
				if(!retValCompFBDate)
				{
					sErrors=sErrors + "From Effective Date should be greater than Business Date.\n";
				}
			}*/
		if(document.all("txtToDate").value != "dd/mm/yyyy")
			{
				var retValCompTBDate= compareDates(businessdate,document.all("txtToDate").value);
				if(!retValCompTBDate)
				{
					sErrors=sErrors + "Effective Date should be greater than Business Date.\n";
				}
			}
		if(document.all("txtFromDate").value!="dd/mm/yyyy" && document.all("txtToDate").value !="dd/mm/yyyy")
			{
				var retValCompare = compareDates(document.all("txtFromDate").value,document.all("txtToDate").value);
				if(!retValCompare)
				{
					sErrors=sErrors + "From Effective Date is greater than To Date.\n";
				}
			}
		if((document.all("chkDemat").checked ==false) && (document.all("chkRemat").checked ==false)
					&& (document.all("chkPledge").checked ==false) && (document.all("chkInstPunching").checked ==false))
					{
						sErrors=sErrors + "Select atleast one Applicable for checkbox.\n";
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
			//if(document.all("HdnLastModifyBy").value =="")
			//{
				if(document.all("txtEntryBy").value == document.all("HdnUserId").value)
				{
					alert("Maker and Checker can not be same.");
					return false;
				}
			//}
			//else
			//{
				//if(document.all("HdnLastModifyBy").value == document.all("HdnUserId").value)
				//{
					//alert("Maker and Checker can not be same.");
					//return false;
				//}
			//}
		}
		
    
    }
    function ClearSearchDetails()
    {
		document.all("txtSearchISIN").value="";
		document.all("txtSearchSummary").value="";
		document.all("lstStatus").selectedIndex=0;
    }
    
  
	
	function cmdSearchISIN_Onclick()
	{
		var retVal; 
		retVal = window.showModalDialog("FrameISINHelpList.htm"); 
		if(retVal != null)
		{
		document.all("txtISINNo").value=retVal.Isin;
		//document.all("txtISINShortName").value = retVal.CompanyName +"[" + retVal.IsinShortName +"]";
		}
		return;
	}
		</script>
</HEAD>
	<body onload="InitializeMenuArea();addhandlers(document.all); ">
		<DIV style="Z-INDEX: 1; LEFT: 40px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 5px">
			<form id="View_Courier_master" method="post" runat="server">
				<TABLE id="MainPanel" cellSpacing="0" cellPadding="0" width="100%" border="0">
					<TR>
						<TD colSpan="2"><asp:label id="lblTitle" runat="server" Height="20px" Width="328px" CssClass="pagetitle" Font-Size="X-Small"
								Font-Bold="True">ISIN Warnings and Details</asp:label></TD>
					</TR>
					<TR>
						<TD colSpan="2"><asp:label id="lblMessage" runat="server" ForeColor="Red" WIDTH="526px"></asp:label></TD>
					</TR>
					<TR>
						<TD style="WIDTH: 353px" vAlign="top" width="353">
							<TABLE id="Table2" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; BORDER-BOTTOM: 1px solid"
								cellSpacing="0" cellPadding="0" border="0">
								<TR>
									<TD style="WIDTH: 88px">ISIN</TD>
									<TD><INPUT class="InputText" id="txtISINNo" style="WIDTH: 96px; HEIGHT: 20px" tabIndex="1"
											type="text" maxLength="12" size="10" name="txtISINNo" runat="server" Height="20px"
											WIDTH="134px">
										<asp:label id="Label2" runat="server" ForeColor="Red">*</asp:label>&nbsp;</TD>
								</TR>
								<TR>
									<TD style="WIDTH: 88px">Reference</TD>
									<TD><INPUT class="InputText" id="txtReference" style="WIDTH: 376px; HEIGHT: 20px" tabIndex="2"
											type="text" maxLength="255" size="57" name="txtReference" runat="server" Height="20px"
											Width="138px"></TD>
								</TR>
								<TR>
									<TD style="WIDTH: 88px">Check Type</TD>
									<TD><INPUT id="OptWarning" tabIndex="3" type="radio" CHECKED value="OptWarning" name="OptDisplay"
											runat="server">&nbsp;Warning&nbsp; <INPUT id="OptError" tabIndex="4" type="radio" value="OptError" name="OptDisplay" runat="server">&nbsp;&nbsp;Error
									</TD>
								</TR>
								<TR>
									<TD style="WIDTH: 88px">Applicable for</TD>
									<TD><INPUT id="chkDemat" tabIndex="5" type="checkbox" CHECKED value="1" name="chkPrintHolder"
											runat="server">Demat <INPUT id="chkRemat" tabIndex="6" type="checkbox" CHECKED value="2" name="chkPrintHolder"
											runat="server">Remat <INPUT id="chkPledge" tabIndex="7" type="checkbox" CHECKED value="4" name="chkPrintHolder"
											runat="server">Pledge <INPUT id="chkInstPunching" tabIndex="8" type="checkbox" CHECKED value="8" name="chkPrintHolder"
											runat="server">Instruction Punching</TD>
								</TR>
								<TR>
									<TD style="WIDTH: 88px; HEIGHT: 23px">Effective&nbsp;From&nbsp;</TD>
									<TD style="HEIGHT: 23px"><INPUT class="InputText" id="txtFromDate" style="WIDTH: 80px; HEIGHT: 20px" tabIndex="9"
											type="text" maxLength="10" size="8" value="dd/mm/yyyy" name="txtFromDate" runat="server" Height="20px" Width="138px">
										<asp:label id="Label1" runat="server" ForeColor="Red">*</asp:label>&nbsp;To&nbsp;&nbsp;
										<INPUT class="InputText" id="txtToDate" style="WIDTH: 80px; HEIGHT: 20px" tabIndex="10"
											type="text" maxLength="10" size="8" value="dd/mm/yyyy" name="txtToDate" runat="server"
											Height="20px" Width="138px"></TD>
								</TR>
								<TR>
									<TD style="WIDTH: 88px; HEIGHT: 23px">Summary</TD>
									<TD style="HEIGHT: 23px"><INPUT class="InputText" id="txtSummary" style="WIDTH: 360px; HEIGHT: 20px" tabIndex="11"
											type="text" maxLength="200" size="54" name="txtSummary" runat="server" Height="20px" Width="138px">
										<asp:label id="Label3" runat="server" ForeColor="Red">*</asp:label></TD>
								</TR>
								<TR>
									<TD style="WIDTH: 88px; HEIGHT: 23px">Description</TD>
									<TD style="HEIGHT: 23px">
										<TEXTAREA id="txtDescription" style="WIDTH: 376px; HEIGHT: 128px" tabIndex="12" name="txtDescription"
											rows="8" onkeydown="return imposeMaxLength(this,1999);" onpaste="return imposeMaxLength(this,1999);"
											cols="44" runat="server"></TEXTAREA>
									</TD>
								</TR>
								<TR>
									<TD style="WIDTH: 88px; HEIGHT: 21px">Entry On</TD>
									<TD style="HEIGHT: 21px"><INPUT class="InputText" id="txtEntryOn" style="WIDTH: 128px; HEIGHT: 20px" disabled tabIndex="13"
											type="text" maxLength="50" size="16" name="txtEntryOn" runat="server" Height="20px" Width="138px">
										&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;By <INPUT class="InputText" id="txtEntryBy" style="WIDTH: 85px; HEIGHT: 20px" disabled tabIndex="14"
											type="text" maxLength="50" size="9" name="txtEntryBy" runat="server" Height="20px" Width="138px">
									</TD>
								</TR>
								<TR>
									<TD style="WIDTH: 88px; HEIGHT: 21px">Auth&nbsp; On</TD>
									<TD style="HEIGHT: 21px"><INPUT class="InputText" id="txtAuthOn" style="WIDTH: 128px; HEIGHT: 20px" disabled tabIndex="15"
											type="text" maxLength="50" size="16" name="txtAuthOn" runat="server" Height="20px" Width="138px">
										&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;By <INPUT class="InputText" id="txtAuthBy" style="WIDTH: 85px; HEIGHT: 20px" disabled tabIndex="16"
											type="text" maxLength="50" size="9" name="txtAuthBy" runat="server" Height="20px" Width="138px"></TD>
								</TR>
								<TR>
									<TD style="WIDTH: 88px; HEIGHT: 21px">Cancelled&nbsp;On</TD>
									<TD style="HEIGHT: 21px"><INPUT class="InputText" id="txtCancelledOn" style="WIDTH: 129px; HEIGHT: 20px" disabled tabIndex="17" type="text" maxLength="50" size="16" name="txtCancelledOn" runat="server" Height="20px" Width="138px">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 
										By <INPUT class="InputText" id="txtCanceledBy" style="WIDTH: 85px; HEIGHT: 20px" disabled tabIndex="18" type="text" maxLength="50" size="9" name="txtCancelledBy" runat="server"
											Height="20px" Width="138px"></TD>
								</TR>
								<TR>
									<TD align="right" width="90%" colSpan="2"><INPUT class="inputbutton" id="cmdNew" style="WIDTH: 64px; HEIGHT: 20px" accessKey="N"
											onclick="ClearDetails()" tabIndex="19" type="button" value="New" name="Submit1">
										<INPUT class="inputbutton" id="cmdSave" style="WIDTH: 64px; HEIGHT: 20px"  accessKey="S"
											onclick="return ValidateEntry();" tabIndex="20" type="submit" value="Save" runat="server">
										<INPUT class="inputbutton" id="cmdRelease" style="WIDTH: 64px; HEIGHT: 20px" accessKey="R"
											onclick="return ValidateRelease();" tabIndex="21" type="submit" value="Release" name="Submit1"
											runat="server" disabled> <INPUT class="inputbutton" id="cmdUpdate" style="WIDTH: 64px; HEIGHT: 20px" accessKey="U"
											onclick="return ValidateEntry();" tabIndex="22" type="submit" value="Update" name="Submit1" runat="server" disabled>
										<INPUT class="inputbutton" id="cmdCancel" style="WIDTH: 64px; HEIGHT: 20px" accessKey="A"
											onclick="return ValidateEntry();" tabIndex="23" type="submit" value="Cancel" name="Submit1"
											runat="server" disabled></TD>
								</TR>
							</TABLE>
							<INPUT id="HdnUserId" style="WIDTH: 24px; HEIGHT: 19px" type="hidden" size="1" runat="server">
							<INPUT id="HdnID" style="WIDTH: 24px; HEIGHT: 19px" type="hidden" size="1" name="HdnID"
								runat="server"></TD>
						<TD vAlign="top">
							<TABLE id="Table1" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; WIDTH: 448px; BORDER-BOTTOM: 1px solid; HEIGHT: 143px"
								cellSpacing="0" cellPadding="0" width="448" border="0">
								<TR>
									<TD style="WIDTH: 50px; HEIGHT: 13px">ISIN</TD>
									<TD style="WIDTH: 312px; HEIGHT: 13px" colSpan="2"><INPUT class="InputText" id="txtSearchISIN" style="WIDTH: 112px; HEIGHT: 20px" tabIndex="24"
											type="text" maxLength="12" size="13" name="txtSearchISIN" runat="server" Height="20px" WIDTH="134px">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 
										Status
										<SELECT id="lstStatus" style="WIDTH: 112px" tabIndex="25" name="lstStatus" runat="server">
											<OPTION value="0" selected>ALL</OPTION>
											<OPTION value="1001">Captured</OPTION>
											<OPTION value="1002">Released</OPTION>
											<OPTION value="1003">Cancelled</OPTION>
										</SELECT></TD>
									<TD style="WIDTH: 66px; HEIGHT: 13px"></TD>
									<TD style="WIDTH: 66px; HEIGHT: 13px"></TD>
								</TR>
								<TR>
									<TD style="WIDTH: 50px; HEIGHT: 7px">Summary</TD>
									<TD style="WIDTH: 311px; HEIGHT: 7px"><INPUT class="InputText" id="txtSearchSummary" style="WIDTH: 290px; HEIGHT: 20px" tabIndex="26"
											type="text" maxLength="225" size="42" name="txtSearchSummary" runat="server" Height="20px" WIDTH="134px"></TD>
									<TD style="WIDTH: 66px; HEIGHT: 7px" colSpan="2">&nbsp;</TD>
									<TD style="WIDTH: 66px; HEIGHT: 7px"></TD>
								</TR>
								<TR>
									<TD style="HEIGHT: 7px" align="right" width="100%" colSpan="4">&nbsp; <input class="InputButton" id="cmdSearch" style="WIDTH: 64px; HEIGHT: 20px" tabIndex="27"
											type="button" value="Search" name="cmdSearch" runat="server" accessKey="E"> <INPUT class="inputbutton" id="cmdClear" style="WIDTH: 64px; HEIGHT: 20px" accessKey="C"
											onclick="ClearSearchDetails()" tabIndex="28" type="button" value="Clear" name="Submit1"></TD>
									<TD style="HEIGHT: 7px" align="right" width="100%"></TD>
								</TR>
								<TR>
									<TD style="WIDTH: 472px; HEIGHT: 3px" align="left" colSpan="4">
										<asp:button id="cmdFirst" accessKey="{" runat="server" Height="20px" Width="20px" CssClass="InputButton"
											Text="<<" tabIndex=29></asp:button>
										<asp:button id="cmdPrev" accessKey="<" tabIndex="30" runat="server" Height="20px" Width="20px"
											CssClass="InputButton" Text="<"></asp:button>&nbsp;Page&nbsp;
										<asp:label id="currentpg" runat="server" Width="16px">1</asp:label>&nbsp;&nbsp; 
										of&nbsp;
										<asp:label id="TotalPg" runat="server" Width="19px">1</asp:label>&nbsp;&nbsp;
										<asp:button id="cmdNext" accessKey=">" tabIndex="31" runat="server" Height="20px" Width="20px"
											CssClass="InputButton" Text=">"></asp:button>
										<asp:button id="cmdLast" accessKey="}" runat="server" Height="20px" Width="20px" CssClass="InputButton"
											Text=">>" tabIndex=32></asp:button></TD>
									<TD style="WIDTH: 472px; HEIGHT: 3px" align="left"></TD>
								</TR>
								<TR>
									<TD colSpan="4"><asp:xml id="XmlISINErrorWarningDetails" runat="server" TransformSource="css/ISINErrorWarning_Details.xslt"></asp:xml></TD>
									<TD></TD>
								</TR>
							</TABLE>
						</TD>
					</TR>
				</TABLE>
			</form>
		</DIV>
	</body>
</HTML>
