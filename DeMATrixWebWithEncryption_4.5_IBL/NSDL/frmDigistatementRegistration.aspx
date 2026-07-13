<%@ Page language="c#" Codebehind="frmDigistatementRegistration.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.frmDigistatementRegistration" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>frmDigistatementRegistration</title>
		<meta content="Microsoft Visual Studio .NET 7.1" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/DefaultValues.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../Core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/tabsheet.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/IndividualAccnt.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/validations.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<script>
				
		function addhandlers(f)
		{
            for(var i = 0; i < f.length; i++)
			{
				var e = f[i];  
				var genericMask  = "!#$%^&*\\'{}<>[]\\\\`~,;:()?+=|/\"";        
				if (e.name == "txtClientId" ||e.name == "txtSearchClientId")					 
				{   
					e.onkeypress = new Function ("eventHandler('NUMBER')") ;
				} 
				else if (e.name == "txtRemarks")
				{        
					e.onkeypress = new Function ("eventHandler('STRING')") ;	
				}
				else if(e.name == "txtEmailId1")
				{ 
					e.onkeypress = new Function ("eventHandler('EMAIL','"+genericMask +"');") ;
					e.onblur = new Function ("ValidateEmailId(document.all('txtEmailId1'),document.all('txtEmailId1').value)");
				}
				else if(e.name == "txtEmailId2")
				{ 
					e.onkeypress = new Function ("eventHandler('EMAIL','"+genericMask +"');") ;
					e.onblur = new Function ("ValidateEmailId(document.all('txtEmailId2'),document.all('txtEmailId2').value)");
				} 
				else if(e.name == "txtEmailId3")
				{ 
					e.onkeypress = new Function ("eventHandler('EMAIL','"+genericMask +"');") ;
					e.onblur = new Function ("ValidateEmailId(document.all('txtEmailId3'),document.all('txtEmailId3').value)");
				} 
				}
			return true ;
		}		
		function Get_Holder_Details()
		{
			document.all("txtClientName").value="";
			document.all("txtEmailId1").value="";
			document.all("txtEmailId2").value="";
			document.all("txtEmailId3").value="";
			if(document.all("txtClientId").value == "")
			{
				document.all("txtEmailId2").readOnly=false;
				document.all("txtEmailId3").readOnly=false;
			}
			else
			{
				GET_DECRIPTION_FOR_CODE('','HOLDER_DETAILS', document.all("txtClientId").value,'txtClientName,txtSecondHolder,txtThirdHolder,txtmobileNo,txtEmailId1,txtEmailId2,txtEmailId3')
				if(document.getElementById("txtSecondHolder").value=="")
					document.all("txtEmailId2").readOnly=true;
				if(document.getElementById("txtThirdHolder").value=="")	
					document.all("txtEmailId3").readOnly=true
			}		
		}
		function cmdSearchClientID_Onclick()
		{
			var retVal;
				retVal = window.showModalDialog("../NSDL/FrameBOClientHelpList.htm"); 
				if(retVal != null)
				{	
					document.all("txtSearchClientId").value=retVal.ClientId; 
					document.all("cmdUpdate").style.display="inline";	
					document.all("cmdCloseService").style.display="inline";	
					document.all("cmdSave").style.display = "inline";	
					document.all("cmdAuthorise").style.display = "inline";
					document.all("cmdDelete").style.display = "inline";
				}
			
		}
		
		function cmdCancel_onclick()
			{
				cmdNew_onClick();
			/*	if(document.all("txtClientId").value.length==0)
				{									
					document.all("cmdUpdate").style.display="inline";	
					document.all("cmdCancel").style.display="inline";	
					document.all("cmdSave").style.display = "inline";	
					document.all("cmdNew").style.display = "inline";
					document.all("cmdDelete").style.display = "inline";						
					document.all("txtClientId").disabled   = false ;			
					document.all("cmdSearchClients").disabled   = false ;					
				}
				else
				{
					if(document.all("cmdUpdate").style.display == "inline")
					{
						document.all("cmdDelete").style.display = "inline";						
					}
					else
					{}					
					document.all("cmdUpdate").style.display="none";	
					document.all("cmdCancel").style.display="none";	
					document.all("cmdSave").style.display = "none";		
					document.all("cmdNew").style.display = "inline";
					document.all("txtClientId").disabled   = true ;			
					document.all("cmdSearchClients").disabled   = true ;
					return true;
				}
			*/			
			}
				
		
		function cmdSearchClients_onclick() 
			{
				var retVal;
				retVal = window.showModalDialog("../NSDL/FrameBOClientHelpList.htm"); 
				if(retVal != null)
				{	
					document.all("txtClientId").value=retVal.ClientId; 
					document.all("txtClientName").value=retVal.ShortName;
					Get_Holder_Details();
				}
			}
							
	
	function cmdNew_onClick()
		{
			document.getElementById("lblMessage").innerText="";
			document.all("txtClientId").value="";
			document.all("txtClientName").value="";
			document.all("txtEmailId1").value="";
			document.all("txtEmailId2").value="";
			document.all("txtEmailId3").value="";
			document.all("txtStartDate").value="dd/mm/yyyy";
			document.all("txtEndDate").value="dd/mm/yyyy";
			document.all("txtRemarks").value="";
								
			document.all("cmdSave").style.display="inline";
			document.all("cmdSave").disabled = false;
			document.all("cmdNew").style.display="none";
			document.all("cmdCancel").style.display="inline";
			document.all("cmdUpdate").style.display="none";
			document.all("cmdDelete").style.display="none";
			document.all("cmdAuthorise").style.display="none";
			document.all("cmdCloseService").style.display="none";			
			document.all("txtClientId").disabled   = false ;
			document.all("txtClientName").disabled   = false ;								
			document.all("cmdSearchClients").disabled = false ;
			//document.all("trXslt").style.display="none";
			//document.all("trPaging").style.display="none";
			// Clear Search Criteria.
			cmdClear_OnClick();
			// Set focus.
			document.all("txtClientId").focus();
			
			return false;
		}
	
	function cmdUpdateOnClick()
		{	
			
				var sError="";
				var retValCompare ="";
				if(document.all("txtClientId").value.length==0)
				{
					sError = sError + "Enter Client Code. \n";
					
				}
				if( document.all("txtStartDate").value.trim()=="dd/mm/yyyy")
				{
					sError = sError + "Start Date is mandatory \n";
				}		
				if(document.all("txtEmailId1").value.trim()=="")
				{
					sError = sError + "Email ID is mandatory for digital statement service.\n";
				}		
				var retValCompare = false; 
				if(document.all("txtStartDate").value.trim()!="dd/mm/yyyy" && document.all("txtEndDate").value.trim()!="dd/mm/yyyy")
				{
					retValCompare = compareDates( document.all("txtStartDate").value.trim(),document.all("txtEndDate").value.trim());
					
					if(!retValCompare)
					{				
						sError = sError + "End Date cannot be less than Start Date \n";
						
					}
				}	
				if(sError != "")
				{
					alert(sError);
					return false;
				}
				else
				{
					return true;
				}				
			document.all("cmdDelete").style.display = "inline";
			document.all("cmdSave").style.display = "none";		
			document.all("cmdUpdate").style.display="inline";		
			document.all("cmdCancel").style.display="inline";		
			document.all("txtClientId").disabled   = false ;
			document.all("txtClientName").disabled   = false ;												
			document.all("cmdSearchClients").disabled = false ;
			document.all("cmdNew").style.display = "none";
			document.all("txtClientId").focus();
				
			
		}
	
					
	//Save on click.		
	function cmdSaveOnClick()
	{					
				var sError="";
				var retValCompare = false; 
				if(document.all("txtClientId").value.length==0)
				{
					sError = sError + "Enter Client Id. \n";					
				}
				if( document.all("txtStartDate").value.trim()=="dd/mm/yyyy")
				{
					sError = sError + "Start Date is mandatory \n";
				}		
				if(document.all("txtEmailId1").value.trim()=="")
				{
					sError = sError + "Email ID is mandatory for digital statement email service registration.\n";
				}				
				if(document.all("txtStartDate").value.trim()!="dd/mm/yyyy" && document.all("txtEndDate").value.trim()!="dd/mm/yyyy")
				{
					retValCompare = compareDates( document.all("txtStartDate").value.trim(),document.all("txtEndDate").value.trim());
					
					if(!retValCompare)
					{				
						sError = sError + "End Date cannot be less than Start Date \n";						
					}
				}	
				if(sError != "")
				{
					alert(sError);
					return false;
				}
				else
				{					
					return true;
				}				
	}
	
	function cmdAuthoriseOnClick()
	{		
	
		if(document.all("hdnUserId").value == document.all("hdnUser").value)				
		{
			alert("Maker and Checker are same. \nUser can't authorize the entry made by himself.");				
			return false;
		}
		else if(document.getElementById("hdnRegistrationNo").value == '')
		{
			alert("Select Client to Authorise.");				
			return false;			
		}
		
	}	
	function cmdCloseServiceOnClick()
	{
		if(document.all("txtClientId").value.length==0)
		{
			alert("Select Client Id");				
			return false;			
		}
		else
		{	
			if (window.confirm("Do you want to close service for this client."))
			  return true;
			else
			  return false; 
		}	
	}
	function cmdDeleteOnClick()
	{			
	
		if(document.all("txtClientId").value.length==0)
		{
			alert("Select Client Id");				
			return false;			
		}
		else
		{	
			if (window.confirm("Do you want to delete this client's details."))
			  return true;
			else
			  return false; 
		}		
	}
	// Clear on click.
	function cmdClear_OnClick()
	{
		document.all("txtSearchClientId").value="";
		document.all("txtSearchstartDate").value="dd/mm/yyyy";
		document.all("txtSearchToDate").value="dd/mm/yyyy";	
		document.all("cboStatus").selectedIndex = 0;
		
		//document.all("trXslt").style.display="none";
		//document.all("trPaging").style.display="none";
		
		document.all("cmdUpdate").style.display="none";
		document.all("cmdDelete").style.display="none";
		document.all("cmdAuthorise").style.display="none";
		document.all("cmdCloseService").style.display="none";
		document.all("cmdSave").style.display="inline";
		document.all("cmdCancel").style.display="inline";
		document.all("cmdNew").style.display="none";
		document.getElementById("lblMessage").innerText="";
		document.all("txtClientId").value="";
		document.all("txtClientName").value="";
		document.all("txtEmailId1").value="";
		document.all("txtEmailId2").value="";
		document.all("txtEmailId3").value="";
		document.all("txtStartDate").value="dd/mm/yyyy";
		document.all("txtEndDate").value="dd/mm/yyyy";
		document.all("txtRemarks").value="";		
		document.all("cmdSave").disabled = false;		
		document.getElementById("txtSearchClientId").focus();
		
	}
	function cmdSearchOnClick()
	{
		if(document.all("txtSearchstartDate").value.trim()!="dd/mm/yyyy" && document.all("txtSearchToDate").value.trim()!="dd/mm/yyyy")
		{
			var retValCompare = false;
			retValCompare = compareDates( document.all("txtSearchstartDate").value.trim(),document.all("txtSearchToDate").value.trim());
			
			if(!retValCompare)
			{				
				alert("End Date cannot be less than Start Date");
				return false;
				
			}			
			return true;
		}			
	}
	
	function bodyOnload()
	{
	
			if(document.all("hdnSearchFlag").value.trim()=="INLINE")
			{
				document.all("cmdUpdate").style.display="none";	
				document.all("cmdCloseService").style.display="none";				
				document.all("cmdAuthorise").style.display = "none";
				document.all("cmdDelete").style.display = "none";	
				document.all("cmdNew").style.display = "none";			
				document.all("cmdCancel").style.display = "inline";
				document.all("cmdSave").style.display = "inline";				
									
			}
			else
			{
				document.all("cmdUpdate").style.display="none";	
				document.all("cmdCloseService").style.display="none";				
				document.all("cmdAuthorise").style.display = "none";
				document.all("cmdDelete").style.display = "none";
				document.all("cmdNew").style.display = "none";
				
			}
			if(document.getElementById('divErrors').innerText == "")
				document.getElementById('DivToggleErros').style["display"] = "none";
			else
				document.getElementById('DivToggleErros').style["display"] = "block";
	}
		
			 function HideErrors()
		{
			if(document.all("divErrors").style.display=="block")
			{
				document.all("divErrors").style.display="none";
				document.all("divErrors").style.visibility="hidden";
				document.all("s1").innerText="Show Messages";
			}
			else
			{
				document.all("divErrors").style.display="block";
				document.all("divErrors").style.visibility="visible";
				document.all("s1").innerText="Hide Messages";
			}
		} 
		</script>
	</HEAD>
	<body onload="InitializeMenuArea();addhandlers(document.all);bodyOnload();">
		<DIV style="Z-INDEX: 1; POSITION: absolute; WIDTH: 95%; VISIBILITY: visible; TOP: 5px; LEFT: 40px">
			<form id="View_Courier_master" method="post" runat="server">
				<TABLE id="MainPanel" cellSpacing="0" cellPadding="0" border="0">
					<TR>
						<TD style="HEIGHT: 19px" colSpan="2"><asp:label id="lblTitle" runat="server" Height="20px" Width="408px" CssClass="pagetitle" Font-Size="X-Small"
								Font-Bold="True">Client Registration for Digital statement Email service</asp:label></TD>
					</TR>
					<TR>
						<TD style="HEIGHT: 10px" colSpan="2"><asp:label id="lblMessage" runat="server" ForeColor="Red" WIDTH="526px"></asp:label></TD>
					</TR>
					<TR>
						<TD vAlign="top">
							<TABLE id="Table2" style="BORDER-BOTTOM: 1px solid; BORDER-LEFT: 1px solid; HEIGHT: 176px; BORDER-TOP: 1px solid; BORDER-RIGHT: 1px solid"
								cellSpacing="0" cellPadding="0" width="100%" border="0">
								<TR>
									<TD style="WIDTH: 78px; HEIGHT: 25px">Client Id <input type="hidden" id="hdnModificationId" name="hdnModificationId" runat="server">
									</TD>
									<TD style="HEIGHT: 23px"><INPUT class="InputText" id="txtClientId" style="WIDTH: 80px; HEIGHT: 20px" tabIndex="1"
											maxLength="8" size="8" name="txtClientId" runat="server" Height="20" Width="138" onblur="Get_Holder_Details();">
										<INPUT class="inputbutton" id="cmdSearchClients" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchClients_onclick();"
											tabIndex="2" type="button" value="..." name="cmdSearchClients">&nbsp; <INPUT class="InputText" id="txtClientName" style="WIDTH: 243px; HEIGHT: 20px" disabled
											tabIndex="3" readOnly maxLength="135" size="35" name="txtClientName" runat="server" Height="20" Width="138">
										<input type=hidden id=txtSecondHolder />
										<input type=hidden id=txtThirdHolder />
									</TD>
								</TR>
								<TR>
									<TD style="WIDTH: 78px; HEIGHT: 23px">Start Date</TD>
									<TD style="HEIGHT: 22px"><INPUT class="InputText" id="txtStartDate" onkeydown="date_onkeydown();" style="WIDTH: 80px; HEIGHT: 20px"
											tabIndex="4" maxLength="10" size="8" value="dd/mm/yyyy" name="txtStartDate" runat="server" Height="20" Width="138">&nbsp; 
										End Date <INPUT class="InputText" id="txtEndDate" onkeydown="date_onkeydown();" style="WIDTH: 80px; HEIGHT: 20px"
											tabIndex="5" maxLength="10" size="8" value="dd/mm/yyyy" name="txtEndDate" runat="server" Height="20"
											Width="138">
									</TD>
								</TR>
								<TR>
									<TD style="WIDTH: 78px; HEIGHT: 19px">Email ID 1</TD>
									<TD style="HEIGHT: 23px"><INPUT class="InputText" id="txtEmailId1" style="WIDTH: 243px; HEIGHT: 20px" tabIndex="6"
											maxLength="50" size="34" name="txtEmailId1" runat="server" Height="20" Width="138"><FONT color="red">*</FONT></TD>
								</TR>
								<TR>
									<TD style="WIDTH: 78px; HEIGHT: 19px">Email ID 2</TD>
									<TD style="HEIGHT: 23px"><INPUT class="InputText" id="txtEmailId2" style="WIDTH: 243px; HEIGHT: 20px" tabIndex="7"
											maxLength="50" size="34" name="txtEmailId2" runat="server" Height="20" Width="138"></TD>
								</TR>
								<TR>
									<TD style="WIDTH: 78px; HEIGHT: 19px">Email ID 3</TD>
									<TD style="HEIGHT: 23px"><INPUT class="InputText" id="txtEmailId3" style="WIDTH: 243px; HEIGHT: 20px" tabIndex="7"
											maxLength="50" size="34" name="txtEmailId3" runat="server" Height="20" Width="138"></TD>
								</TR>
								<TR>
									<TD style="WIDTH: 78px; HEIGHT: 19px">Remarks</TD>
									<TD style="HEIGHT: 23px"><INPUT class="InputText" id="txtRemarks" style="WIDTH: 355px; HEIGHT: 20px" tabIndex="8"
											maxLength="100" size="52" name="txtRemarks" runat="server" Height="20" Width="138"></TD>
								</TR>
								<TR>
									<TD style="HEIGHT: 23px" align="right" colSpan="2"><INPUT class="inputButton" id="cmdAuthorise" style="WIDTH: 80px; HEIGHT: 20px" accessKey="X"
											onclick="return cmdAuthoriseOnClick();" tabIndex="9" type="submit" value="Authorise" name="cmdAuthorise" runat="server">&nbsp;<INPUT class="inputbutton" id="cmdDelete" style="WIDTH: 80px; HEIGHT: 20px" accessKey="d"
											onclick="return cmdDeleteOnClick();" tabIndex="10" type="submit" value="Delete" name="cmdDelete" runat="server">&nbsp;<INPUT class="inputbutton" id="cmdUpdate" style="WIDTH: 80px; HEIGHT: 20px" accessKey="U"
											onclick="return cmdUpdateOnClick();" tabIndex="11" type="submit" value="Update" name="cmdUpdate" runat="server">&nbsp;<INPUT class="inputButton" id="cmdCloseService" style="WIDTH: 88px; HEIGHT: 20px" accessKey="X"
											onclick="return cmdCloseServiceOnClick();" tabIndex="12" type="submit" value="Close Service" name="cmdCloseService" runat="server">&nbsp;<INPUT class="inputButton" id="cmdSave" style="WIDTH: 80px; HEIGHT: 20px" accessKey="S"
											onclick="return cmdSaveOnClick();" tabIndex="13" type="submit" value="Save" name="cmdSave" runat="server">&nbsp;<INPUT class="inputButton" id="cmdNew" style="WIDTH: 80px; HEIGHT: 20px" accessKey="n"
											onclick="return cmdNew_onClick();" tabIndex="14" type="button" value="New" name="cmdNew" runat="server">&nbsp;<INPUT class="inputButton" id="cmdCancel" style="WIDTH: 80px; HEIGHT: 20px" accessKey="X"
											onclick="return cmdCancel_onclick();" tabIndex="15" type="button" value="Clear" name="Button3" runat="server"></TD>
								</TR>
								<TR id="trPaging" runat="server">
									<TD style="HEIGHT: 23px" colSpan="2"><asp:button id="cmdFirst" tabIndex="23" runat="server" Height="20px" Width="20px" CssClass="InputButton"
											Text="<<"></asp:button>&nbsp;<asp:button id="cmdPrev" tabIndex="24" runat="server" Height="20px" Width="20px" CssClass="InputButton"
											Text="<"></asp:button>&nbsp;Page
										<asp:label id="currentpg" runat="server" Width="16px">1</asp:label>Of
										<asp:label id="TotalPg" runat="server" Width="23px">1</asp:label><asp:button id="cmdNext" tabIndex="25" runat="server" Height="20px" Width="20px" CssClass="InputButton"
											Text=">"></asp:button>&nbsp;<asp:button id="cmdLast" tabIndex="26" runat="server" Height="20px" Width="20px" CssClass="InputButton"
											Text=">>"></asp:button><INPUT id="hdnLastPage" style="WIDTH: 48px; HEIGHT: 19px" type="hidden" size="2" name="hdnLastPage"
											runat="server">&nbsp;
										<asp:label id="lblTotalRecords" runat="server" Width="176px"></asp:label><INPUT id="hdnUserId" style="WIDTH: 8px; HEIGHT: 19px" type="hidden" size="1" name="hdnUserId"
											runat="server"><INPUT id="hdnUser" style="WIDTH: 8px; HEIGHT: 19px" type="hidden" size="1" name="hdnUser"
											runat="server"><INPUT id="hdnRegistrationNo" style="WIDTH: 48px; HEIGHT: 19px" type="hidden" size="2"
											name="hdnRegistrationNo" runat="server"></TD>
								</TR>
							</TABLE>
						</TD>
						<TD vAlign="top">
							<TABLE id="Table1" style="BORDER-BOTTOM: 1px solid; BORDER-LEFT: 1px solid; HEIGHT: 123px; BORDER-TOP: 1px solid; BORDER-RIGHT: 1px solid"
								cellSpacing="1" cellPadding="1" width="100%" border="1">
								<TBODY>
									<TR>
										<TD style="WIDTH: 73px">Client&nbsp;Id&nbsp;&nbsp;</TD>
										<TD colSpan="4"><INPUT class="InputText" id="txtSearchClientId" style="WIDTH: 98px; HEIGHT: 20px" tabIndex="16"
												maxLength="8" size="11" name="txtSearchClientId" runat="server" Height="20" Width="138">&nbsp;<INPUT class="InputButton" id="cmdSearchClient" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchClientID_Onclick();"
												tabIndex="17" type="button" value="..." name="cmdSearchClient"></TD>
									</TR>
									<TR>
										<TD style="WIDTH: 73px; HEIGHT: 24px">Start Date</TD>
										<td style="HEIGHT: 24px" colSpan="4"><INPUT class="InputText" id="txtSearchstartDate" onkeydown="date_onkeydown();" style="WIDTH: 80px; HEIGHT: 20px"
												tabIndex="18" maxLength="10" size="8" value="dd/mm/yyyy" name="txtSearchstartDate" runat="server" Height="20" Width="138">&nbsp;</td>
									</TR>
									<TR>
										<TD style="WIDTH: 73px; HEIGHT: 32px">End Date</TD>
										<TD style="HEIGHT: 32px" colSpan="4"><INPUT class="InputText" id="txtSearchToDate" onkeydown="date_onkeydown();" style="WIDTH: 80px; HEIGHT: 20px"
												tabIndex="19" maxLength="10" size="8" value="dd/mm/yyyy" name="txtSearchToDate" runat="server" Height="20" Width="138"></TD>
									</TR>
									<TR>
										<TD style="WIDTH: 73px; HEIGHT: 29px">Status</TD>
										<TD style="HEIGHT: 29px" colSpan="4"><SELECT id="cboStatus" style="WIDTH: 126px" tabIndex="20" name="cboStatus" runat="server">
												<OPTION value="1000" selected>--ALL--</OPTION>
												<OPTION value="1001">Captured At BO</OPTION>
												<OPTION value="1002">Released At BO</OPTION>
												<OPTION value="1003">Closed At BO</OPTION>
											</SELECT></TD>
									</TR>
									<tr>
										<td style="WIDTH: 73px"></td>
										<td colSpan="4"><INPUT class="InputButton" id="cmdSearch" style="WIDTH: 80px; HEIGHT: 20px" accessKey="S"
												onclick="return cmdSearchOnClick();" tabIndex="21" type="submit" value="Search" name="cmdSearch"
												runat="server">&nbsp;<INPUT class="InputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="C"
												onclick="return cmdClear_OnClick();" tabIndex="22" type="button" value="Clear" name="cmdClear" runat="server"></td>
						</TD>
					</TR>
				</TABLE>
				&nbsp;<INPUT id="hdnSearchFlag" style="WIDTH: 8px; HEIGHT: 19px" type="hidden" size="1" value="NONE"
					name="hdnSearchFlag" runat="server"></TD></TR>
				<TR id="trXslt" runat="server">
					<TD vAlign="top" colSpan="2">
						<DIV style="POSITION: relative"><asp:xml id="XmlDigiStatementRegistration" runat="server" TransformSource="css/DigitalStamentEmailService.xslt"></asp:xml></DIV>
					</TD>
					<TD vAlign="top"></TD>
				</TR>
				</TBODY></TABLE>
				<div id="DivToggleErros" style="Z-INDEX: 102; POSITION: absolute; BACKGROUND-COLOR: gainsboro; DISPLAY: none; COLOR: #ff0033; TOP: 5px; LEFT: 550px"
					runat="server"><span id="s1" style="CURSOR: hand" onclick="HideErrors();" runat="server"><u>Hide 
							Messages</u></span>
				</div>
				<div id="divErrors" style="Z-INDEX: 102; POSITION: absolute; BACKGROUND-COLOR: gainsboro; DISPLAY: none; COLOR: #ff0033; TOP: 18px; LEFT: 550px"
					runat="server"></SPAN></div>
			</form>
		</DIV>
	</body>
</HTML>
