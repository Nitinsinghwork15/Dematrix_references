<%@ Page language="c#" Codebehind="frmDigistatementRegistration.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.frmDigistatementRegistration" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
  <HEAD>
		<title>frmDigistatementRegistration</title>
		<meta name="GENERATOR" content="Microsoft Visual Studio .NET 7.1">
		<meta name="CODE_LANGUAGE" content="C#">
		<meta name="vs_defaultClientScript" content="JavaScript">
		<meta name="vs_targetSchema" content="http://schemas.microsoft.com/intellisense/ie5">
		<LINK rel="stylesheet" type="text/css" href="css/eDPBOSS.css">
		<LINK rel="stylesheet" type="text/css" href="css/menu.css">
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
				else if(e.name == "txtEmailId1" || e.name == "txtEmailId2" || e.name == "txtEmailId3" )
				{ 
					e.onkeypress = new Function ("eventHandler('EMAIL','"+genericMask +"');") ;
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
				GET_DECRIPTION_FOR_CODE('','HOLDER_DETAILS', document.all("txtDPId").value+document.all("txtClientId").value,'txtClientName,txtSecondHolder,txtThirdHolder,txtmobileNo,txtEmailId1,txtEmailId2,txtEmailId3')
				if(document.getElementById("txtSecondHolder").value=="")
					document.all("txtEmailId2").readOnly=true;
				if(document.getElementById("txtThirdHolder").value=="")	
					document.all("txtEmailId3").readOnly=true
			}		
		}
		function cmdSearchClientID_Onclick()
		{
			var retVal; 
			var oArg = new Object();
			//oArg.AcctType="ALL";
			retVal = window.showModalDialog("FrameBOClientHelpList.htm",oArg); 
			if (retVal != null)
			{
				document.all("txtClientId").value=retVal.ClientId.substring(8,16);
				document.all("txtClientName").value=retVal.FirstHolderName;
				document.all("cmdUpdate").style.display="none";	
				document.all("cmdCloseService").style.display="none";	
				document.all("cmdSave").style.display = "inline";	
				document.all("cmdAuthorise").style.display = "none";
				document.all("cmdDelete").style.display = "none";
				Get_Holder_Details();
			}
		}
		
		function cmdCancel_onclick()
			{
				cmdNew_onClick();
			}
		
		function cmdSearchClients_onclick() 
			{
				var retVal;
				var oArg = new Object();
				retVal = window.showModalDialog("FrameBOClientHelpList.htm",oArg); 
				if(retVal != null)
				{	
				document.all("txtSearchClientId").value=retVal.ClientId.substring(8,16);
				
			
				Get_Holder_Details(); 
				}
			}
							
	
		function cmdNew_onClick()
		{
			document.getElementById("lblMessage").innerText="";
			document.all("txtClientId").value="";
			document.all("hdnBeneficiaryType").value="";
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
		else if(document.all("txtClientId").value.length==0)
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
		document.all("cmdUpdate").style.display="none";
		document.all("cmdDelete").style.display="none";
		document.all("cmdAuthorise").style.display="none";
		document.all("cmdCloseService").style.display="none";
		document.all("cmdSave").style.display="inline";
		document.all("cmdCancel").style.display="inline";
		document.all("cmdNew").style.display="none";
		document.getElementById("lblMessage").innerText="";
		document.all("txtClientId").value="";
		document.all("hdnBeneficiaryType").value="";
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
		
			  
			function txtClientId_onChange()
			{
				document.all("txtClientName").value="";
				GET_DECRIPTION_FOR_CODE('','HOLDER',document.all("txtDPId").value+document.all("txtClientId").value,'txtClientName,null,null');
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
		<DIV style="Z-INDEX: 1; LEFT: 40px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 5px">
			<form id="View_Courier_master" method="post" runat="server">
				<TABLE id="MainPanel" border="0" cellSpacing="0" cellPadding="0">
					<TR>
						<TD style="HEIGHT: 19px" colSpan="2"><asp:label id="lblTitle" runat="server" Font-Bold="True" Font-Size="X-Small" CssClass="pagetitle"
								Width="408px" Height="20px">Client Registration for Digital statement Email service</asp:label></TD>
					</TR>
					<TR>
						<TD style="HEIGHT: 10px" colSpan="2"><asp:label id="lblMessage" runat="server" WIDTH="526px" ForeColor="Red"></asp:label></TD>
					</TR>
					<TR>
						<TD vAlign="top">
							<TABLE style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; BORDER-BOTTOM: 1px solid; HEIGHT: 176px"
								id="Table2" border="0" cellSpacing="0" cellPadding="0" width="100%">
								<TR>
									<TD style="WIDTH: 78px; HEIGHT: 25px">Client Id <input id="hdnBeneficiaryType" type="hidden" name="hdnBeneficiaryType" runat="server">
									<input id="hdnModificationId" type="hidden" name="hdnModificationId" runat="server">
									</TD>
									<TD style="HEIGHT: 23px"><INPUT style="WIDTH: 66px; HEIGHT: 20px" id="txtDPId" class="inputText" tabIndex="1" readOnly maxLength="8" size="5" name="txtDPId" runat="server">&nbsp;<INPUT style="WIDTH: 70px; HEIGHT: 20px" id="txtClientId" class="InputText" tabIndex="2"
											onchange="addZerosToLeft(this);txtClientId_onChange();" onblur="Get_Holder_Details();" maxLength="8" width="138" size="8" height="20" name="txtClientId" runat="server">&nbsp;<BUTTON accessKey="S" style="WIDTH: 20px; HEIGHT: 20px" id="cmdSearchClients" class="InputButton"
											tabIndex="3" onclick="cmdSearchClientID_Onclick();" value="Save" type=button>...</BUTTON>&nbsp;
										<INPUT style="WIDTH: 220px; HEIGHT: 20px" id="txtClientName" class="InputText" disabled tabIndex="4" readOnly maxLength="135" width="138" size="31" height="20" name="txtClientName"
											runat="server">
										<input type=hidden id=txtSecondHolder >
										<input type=hidden id=txtThirdHolder >
									</TD>
								</TR>
								<TR>
									<TD style="WIDTH: 78px; HEIGHT: 23px">Start Date</TD>
									<TD style="HEIGHT: 22px"><INPUT style="WIDTH: 80px; HEIGHT: 20px" onkeydown="date_onkeydown();" id="txtStartDate"
											class="InputText" tabIndex="5" value="dd/mm/yyyy" maxLength="10" width="138" size="8" height="20" name="txtStartDate"
											runat="server">&nbsp; End Date <INPUT style="WIDTH: 80px; HEIGHT: 20px" onkeydown="date_onkeydown();" id="txtEndDate"
											class="InputText" tabIndex="6" value="dd/mm/yyyy" maxLength="10" width="138" size="8" height="20" name="txtEndDate" runat="server">
									</TD> 
								</TR>
								<TR>
									<TD style="WIDTH: 78px; HEIGHT: 19px">Email ID 1</TD>
									<TD style="HEIGHT: 23px"><INPUT style="WIDTH: 243px; HEIGHT: 20px" id="txtEmailId1" class="InputText" tabIndex="7"
											maxLength="50" width="138" size="34" height="20" name="txtEmailId1" runat="server" onblur="ValidateEmailId(this,this.value)"><FONT color="red">*</FONT></TD>
								</TR>
								<TR>
									<TD style="WIDTH: 78px; HEIGHT: 19px">Email ID 2</TD>
									<TD style="HEIGHT: 23px"><INPUT style="WIDTH: 243px; HEIGHT: 20px" id="txtEmailId2" class="InputText" tabIndex="8"
											maxLength="50" width="138" size="34" height="20" name="txtEmailId2" runat="server" onblur="ValidateEmailId(this,this.value)"></TD>
								</TR>
								<TR>
									<TD style="WIDTH: 78px; HEIGHT: 19px">Email ID 3</TD>
									<TD style="HEIGHT: 23px"><INPUT style="WIDTH: 243px; HEIGHT: 20px" id="txtEmailId3" class="InputText" tabIndex="8"
											maxLength="50" width="138" size="34" height="20" name="txtEmailId3" runat="server" onblur="ValidateEmailId(this,this.value)"></TD>
								</TR>
								<TR>
									<TD style="WIDTH: 78px; HEIGHT: 19px">Remarks</TD>
									<TD style="HEIGHT: 23px"><INPUT style="WIDTH: 355px; HEIGHT: 20px" id="txtRemarks" class="InputText" tabIndex="9"
											maxLength="100" width="138" size="52" height="20" name="txtRemarks" runat="server"></TD>
								</TR>
								<TR>
									<TD style="HEIGHT: 23px" colSpan="2" align="right"><INPUT accessKey="X" style="WIDTH: 80px; HEIGHT: 20px" id="cmdAuthorise" class="inputButton"
											tabIndex="10" onclick="return cmdAuthoriseOnClick();" value="Authorise" type="submit" name="cmdAuthorise" runat="server">&nbsp;<INPUT accessKey="d" style="WIDTH: 80px; HEIGHT: 20px" id="cmdDelete" class="inputbutton"
											tabIndex="11" onclick="return cmdDeleteOnClick();" value="Delete" type="submit" name="cmdDelete" runat="server">&nbsp;<INPUT accessKey="U" style="WIDTH: 80px; HEIGHT: 20px" id="cmdUpdate" class="inputbutton"
											tabIndex="12" onclick="return cmdUpdateOnClick();" value="Update" type="submit" name="cmdUpdate" runat="server">&nbsp;<INPUT accessKey="X" style="WIDTH: 88px; HEIGHT: 20px" id="cmdCloseService" class="inputButton"
											tabIndex="13" onclick="return cmdCloseServiceOnClick();" value="Close Service" type="submit" name="cmdCloseService" runat="server">&nbsp;<INPUT accessKey="S" style="WIDTH: 80px; HEIGHT: 20px" id="cmdSave" class="inputButton"
											tabIndex="14" onclick="return cmdSaveOnClick();" value="Save" type="submit" name="cmdSave" runat="server">&nbsp;<INPUT accessKey="n" style="WIDTH: 80px; HEIGHT: 20px" id="cmdNew" class="inputButton"
											tabIndex="15" onclick="return cmdNew_onClick();" value="New" type="button" name="cmdNew" runat="server">&nbsp;<INPUT accessKey="X" style="WIDTH: 80px; HEIGHT: 20px" id="cmdCancel" class="inputButton"
											tabIndex="16" onclick="return cmdCancel_onclick();" value="Clear" type="button" name="Button3" runat="server"></TD>
								</TR>
								<TR id="trPaging" runat="server">
									<TD style="HEIGHT: 23px" colSpan="2"><asp:button id="cmdFirst" tabIndex="23" runat="server" CssClass="InputButton" Width="20px" Height="20px"
											Text="<<"></asp:button>&nbsp;<asp:button id="cmdPrev" tabIndex="24" runat="server" CssClass="InputButton" Width="20px" Height="20px"
											Text="<"></asp:button>&nbsp;Page
										<asp:label id="currentpg" runat="server" Width="16px">1</asp:label>Of
										<asp:label id="TotalPg" runat="server" Width="23px">1</asp:label><asp:button id="cmdNext" tabIndex="25" runat="server" CssClass="InputButton" Width="20px" Height="20px"
											Text=">"></asp:button>&nbsp;<asp:button id="cmdLast" tabIndex="26" runat="server" CssClass="InputButton" Width="20px" Height="20px"
											Text=">>"></asp:button><INPUT style="WIDTH: 48px; HEIGHT: 19px" id="hdnLastPage" size="2" type="hidden" name="hdnLastPage"
											runat="server">&nbsp;
										<asp:label id="lblTotalRecords" runat="server" Width="176px"></asp:label><INPUT style="WIDTH: 8px; HEIGHT: 19px" id="hdnUserId" size="1" type="hidden" name="hdnUserId"
											runat="server"><INPUT style="WIDTH: 8px; HEIGHT: 19px" id="hdnUser" size="1" type="hidden" name="hdnUser"
											runat="server"><INPUT style="WIDTH: 48px; HEIGHT: 19px" id="hdnRegistrationNo" size="2" type="hidden"
											name="hdnRegistrationNo" runat="server"></TD>
								</TR>
							</TABLE>
						</TD>
						<TD vAlign="top">
							<TABLE style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; BORDER-BOTTOM: 1px solid; HEIGHT: 123px"
								id="Table1" border="1" cellSpacing="1" cellPadding="1" width="100%">
								<TBODY>
									<TR>
										<TD style="WIDTH: 73px">Client&nbsp;Id&nbsp;&nbsp;</TD>
										<TD colSpan="4"><INPUT style="WIDTH: 62px; HEIGHT: 20px" id="txtSearchDpId" class="inputText" tabIndex="17"
												readOnly maxLength="8" size="5" name="txtSearchDpId" runat="server">&nbsp;<INPUT style="WIDTH: 80px; HEIGHT: 20px" id="txtSearchClientId" class="InputText" tabIndex="18"
												maxLength="8" width="138" size="11" height="20" name="txtSearchClientId" runat="server">&nbsp;<BUTTON accessKey="S" style="WIDTH: 20px; HEIGHT: 20px" id="cmdSearchClient" class="InputButton"
												tabIndex="19" onclick="cmdSearchClients_onclick();" value="Save" type=button>...</BUTTON></TD>
									</TR>
									<TR>
										<TD style="WIDTH: 73px; HEIGHT: 24px">Start Date</TD>
										<td style="HEIGHT: 24px" colSpan="4"><INPUT style="WIDTH: 80px; HEIGHT: 20px" onkeydown="date_onkeydown();" id="txtSearchstartDate"
												class="InputText" tabIndex="20" value="dd/mm/yyyy" maxLength="10" width="138" size="8" height="20" name="txtSearchstartDate"
												runat="server">&nbsp;</td>
									</TR>
									<TR>
										<TD style="WIDTH: 73px; HEIGHT: 32px">End Date</TD>
										<TD style="HEIGHT: 32px" colSpan="4"><INPUT style="WIDTH: 80px; HEIGHT: 20px" onkeydown="date_onkeydown();" id="txtSearchToDate"
												class="InputText" tabIndex="21" value="dd/mm/yyyy" maxLength="10" width="138" size="8" height="20" name="txtSearchToDate"
												runat="server"></TD>
									</TR>
									<TR>
										<TD style="WIDTH: 73px; HEIGHT: 29px">Status</TD>
										<TD style="HEIGHT: 29px" colSpan="4"><SELECT style="WIDTH: 126px" id="cboStatus" tabIndex="22" name="cboStatus" runat="server">
												<OPTION selected value="1000">--ALL--</OPTION>
												<OPTION value="1001">Captured At BO</OPTION>
												<OPTION value="1002">Released At BO</OPTION>
												<OPTION value="1003">Closed At BO</OPTION>
											</SELECT></TD>
									</TR>
									<tr>
										<td style="WIDTH: 73px"></td>
										<td colSpan="4"><INPUT accessKey="S" style="WIDTH: 80px; HEIGHT: 20px" id="cmdSearch" class="InputButton"
												tabIndex="23" onclick="return cmdSearchOnClick();" value="Search" type="submit" name="cmdSearch"
												runat="server">&nbsp;<INPUT accessKey="C" style="WIDTH: 80px; HEIGHT: 20px" id="cmdClear" class="InputButton"
												tabIndex="24" onclick="return cmdClear_OnClick();" value="Clear" type="button" name="cmdClear" runat="server"></td>
						</TD>
					</TR>
				</TABLE>
				&nbsp;<INPUT style="WIDTH: 8px; HEIGHT: 19px" id="hdnSearchFlag" value="NONE" size="1" type="hidden"
					name="hdnSearchFlag" runat="server"></TD></TR>
				<TR id="trXslt" runat="server">
					<TD vAlign="top" colSpan="2">
						<DIV style="POSITION: relative"><asp:xml id="XmlDigiStatementRegistration" runat="server" TransformSource="css/DigitalStamentEmailService.xslt"></asp:xml></DIV>
					</TD>
					<TD vAlign="top"></TD>
				</TR></TBODY></TABLE>
				<div id="DivToggleErros" style="DISPLAY: none; Z-INDEX: 102; LEFT: 550px; COLOR: #ff0033; POSITION: absolute; TOP: 5px; BACKGROUND-COLOR: gainsboro"
					runat="server"><span id="s1" style="CURSOR: hand" onclick="HideErrors();" runat="server"><u>Hide 
							Messages</u></span>
				</div>
				<div id="divErrors" style="DISPLAY: none; Z-INDEX: 102; LEFT: 550px; COLOR: #ff0033; POSITION: absolute; TOP: 18px; BACKGROUND-COLOR: gainsboro"
					runat="server"></SPAN></div>
			</form>
		</DIV>
	</body>
</HTML>
