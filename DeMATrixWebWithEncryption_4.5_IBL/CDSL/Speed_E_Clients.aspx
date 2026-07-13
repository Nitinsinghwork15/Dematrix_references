<%@ Page language="c#" Codebehind="Speed_E_Clients.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.Speed_E_Clients" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>INST_BlockCfg</title>
		<META content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<META content="C#" name="CODE_LANGUAGE">
		<META content="JavaScript" name="vs_defaultClientScript">
		<META content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<SCRIPT>

		function cmdSearchLocations_onclick() 
		{
		var oArg = new Object();
		var retVal; 
		retVal = window.showModalDialog("FrameBOClientHelpList.htm",oArg); 
			if(retVal != null)
			{
			document.all("txtClientId").value=retVal.ClientId.substring(8,16);
			document.all("txtClientName").value=retVal.FirstHolderName;
			}
		}
		
		function cmdSearchLocations1_onclick() 
		{
			var oArg = new Object();
			var retVal; 
			retVal = window.showModalDialog("FrameBOClientHelpList.htm",oArg); 
			if(retVal != null)
			{
			document.all("txtSrchCliID").value=retVal.ClientId.substring(8,16);
			}
		}
		
		function body_onload()
		{
			var businessdate = window.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;
			
			//if(document.all("txtFDate").value == "dd/mm/yyyy")
			//	document.all("txtFDate").value = businessdate;
		}
	
		
		function clearSearch()
		{
			document.all("txtSrchCliID").value=""; 
			document.all("lstSrchService").selectedIndex=0;
			document.all("lstBlockStatus").selectedIndex=0;
			document.all("txtSearchFromDate").value="dd/mm/yyyy";
			document.all("txtSearchToDate").value="dd/mm/yyyy";
		}
		
		function cmdNew()
		{
			document.all("txtClientId").value=""; 
			document.all("txtClientName").value=""; 
			document.all("lstService").selectedIndex=0;
			document.all("txtFDate").value="dd/mm/yyyy";
			document.all("txtToDate").value="dd/mm/yyyy";

		}
		
		function addHandler(f)
		{
			for(var i = 0; i < f.length; i++)
			{
				var e = f[i];      
				// numbers  
				
		       if (e.name == "txtFDate" || e.name == "txtSearchFromDate" ||
				 e.name == "txtSearchToDate")
				{   
						e.onkeydown = new Function("date_onkeydown();");			
				}     
				else if (e.name == "txtClientId" ||	e.name == "txtSrchCliID" ||	e.name == "txtRegNo")
				{        
						e.onkeypress = new Function ("eventHandler('NUMBER')") ;	
				}
			}
			return true ;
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
		
		function lstService_onChange()
		{
		  document.all("hdnService").value=document.all("lstService").value;
		}
		
		function lstSrchService_OnChange()
		{
		  document.all("hdnSrchSrve").value=document.all("lstSrchService").value;
		}
	
		function validateSearchFilter()
		{
			var businessdate = window.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;
			var sErrors="";
			
			var FromDate = document.all("txtSearchFromDate").value;
			var ToDate = document.all("txtSearchToDate").value;
			
		
			if(!ValidateDate(FromDate))
			{
				sErrors = sErrors +"Invalid Serach Filter From Date";
			}
			
			if(!ValidateDate(ToDate))
			{
				sErrors = sErrors +" Invalid Serach Filter To Date";
			}
			
			
			if((FromDate=="dd/mm/yyyy" && ToDate!= "dd/mm/yyyy") || (ToDate=="dd/mm/yyyy" && FromDate!= "dd/mm/yyyy"))
			{
				sErrors = sErrors +"Enter Valid Date Range";
			}
	
			if((isDate(FromDate,'dd/mm/yyyy')) && isDate(ToDate,'dd/mm/yyyy'))		
			{
				if(!compareDates(FromDate,ToDate))
				{
				sErrors = sErrors +"To Date Must be Greater than From Date";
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
			
		function Clear()
		{
		 document.all("CmdUpdate").disabled=true;
		 document.all("cmdDelete").disabled=true;
		 document.all("cmdAutorized").disabled=true;
		 document.all("cmdSave").disabled=false;
		 document.all("txtClientId").value=""; 
		 document.all("txtClientName").value=""; 
		 document.all("lstService").selectedIndex=0;
		 document.all("txtRegNo").value=""; 
		 document.all("txtRemarks").value=""; 
		 //document.all("txtUserId").value=""; 
		 document.all("cmdCancelService").disabled=true;
		 document.all("txtFDate").value="dd/mm/yyyy";
		 document.all("txtTodate").value="dd/mm/yyyy";
		}
		function Modify()
		{
		
		    var businessdate = window.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;
			var sErrors="";
			var FDate=trim((document.all("txtFDate").value));
			var ToDate = trim((document.all("txtTodate").value));
			var businessdate = window.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;
		
			if (RlsCount > 1 )
			{
				alert("Please select only one record for modification.");	
				return false;
			}
			if (RlsCount == 0 )
			{
				alert("Please select atleast one record for Modification.");	
				return false;
			}
			if(!ValidateDate(FDate))
				sErrors = sErrors + "<LI> Invalid From Date";
			
			if(!ValidateDate(ToDate))
			{
				sErrors = sErrors +"<LI> Invalid Search Filter To Date";
			}
				
			if((isDate(FDate,'dd/mm/yyyy')) && isDate(ToDate,'dd/mm/yyyy'))		
			{
				if(!compareDates(FDate,ToDate))
				{
				   sErrors = sErrors +"<LI>To Date Must be Greater than From Date";
				}
			}
			
			if(document.all("txtClientId").value=="")
				sErrors = sErrors + "<LI> Please Enter Client ID";
			
			if(FDate=="dd/mm/yyyy")
				sErrors = sErrors + "<LI> Please Enter Start Date";
			
			if(document.all("hdnService").value=="")
				sErrors = sErrors + "<LI> Please Select Service Type";
		
			if(sErrors=="")
			{
				document.all("divErrors").innerHTML =  sErrors;
				document.all("divErrors").style.display="none";
				document.all("divErrors").style.visibility="hidden";
				
				//document.all("DivToggleErros").style.display="none";
				//document.all("DivToggleErros").style.visibility="hidden";
				return true;
			}
			else
			{
				document.all("divErrors").innerHTML =  sErrors;
				document.all("divErrors").style.display="block";
				document.all("divErrors").style.visibility="visible";
				
				//document.all("DivToggleErros").style.display="block";
				//document.all("DivToggleErros").style.visibility="visible";
				return false;			
			}
		}
		function validateForm()
		{
		
		    var businessdate = window.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;
			var sErrors="";
			var FDate=trim((document.all("txtFDate").value));
			var businessdate = window.parent.frames("Header").document.all('lblCDSLBusinessDate').innerText;
			
			//if (RlsCount > 1 )
			//{
			//	alert("Please select only one record for modification.");	
			//	return false;
			//}
			
			
			
			if(!ValidateDate(FDate))
				sErrors = sErrors + "<LI> Invalid From Date";
		
			if(document.all("txtClientId").value=="")
				sErrors = sErrors + "<LI> Please Enter Client ID";
			
			if(FDate=="dd/mm/yyyy")
				sErrors = sErrors + "<LI> Please Enter Start Date";
			
			if(document.all("hdnService").value=="")
				sErrors = sErrors + "<LI> Please Select Service Type";
				
			var sFromDate = document.all("txtFDate").value;
			var sToDate = document.all("txtToDate").value;
			if(sFromDate != "dd/mm/yyyy" && sToDate != "dd/mm/yyyy")
			{
				var retValCompare = compareDates(sFromDate,sToDate);
							
			}	
			if(!retValCompare)
			{
				alert("Start Date cannot be greater than End Date.");
				return false;	
			}
			
			if(sFromDate != "dd/mm/yyyy" && businessdate != "dd/mm/yyyy")
			{
				var retValCompare = compareDates(businessdate,sFromDate);
							
			}	
			if(!retValCompare)
			{
				alert("Start Date cannot be less than business Date.");
				return false;	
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
	
			function cmdDelete_OnClick()
			{
				var RetVal = confirm("Are you sure, you want to delete an entry");
				if (RlsCount == 0 )
				{
					alert("Please select atleast one record for Deletion.");	
					return false;
				}
				return RetVal;
			}
			
			function Authorize()
			{
				if (RlsCount == 0 )
				{
					alert("Please select atleast one record for Authorization.");	
					return false;
				}
				return true;
			}
			function cmdClose()
			{
				if (RlsCount == 0 )
				{
					alert("Please select atleast one record for Close.");	
					return false;
				}
				return true;
			}
		</SCRIPT>
	</HEAD>
	<BODY language="javascript" onload="InitializeMenuArea();addHandler(document.all);body_onload();">
		<DIV style="Z-INDEX: 1; LEFT: 45px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 5px">
			<FORM id="INST_BlockCfg" method="post" runat="server">
				<asp:label id="lblTitle" runat="server" Width="413px" Height="20px" CssClass="pageTitle">Mark Clients Services</asp:label><asp:label id="lblMessage" runat="server" Width="464px" ForeColor="Red"></asp:label><INPUT id="hdnTabNo" style="DISPLAY: none; WIDTH: 13px; HEIGHT: 19px" type="text" maxLength="2"
					size="1" value="1" name="hdnTabNo" runat="server">
				<TABLE width="100%">
					<TR>
						<TD style="WIDTH: 355px" vAlign="top" width="355"></TD>
						<TD vAlign="top" width="50%"><STRONG>Search Filter</STRONG></TD>
					</TR>
					<TR>
						<TD id="fillDtls" style="WIDTH: 356px" vAlign="top" width="356">
							<TABLE id="tblFillDtls" style="BORDER-RIGHT: white 1px solid; BORDER-TOP: white 1px solid; BORDER-LEFT: white 1px solid; WIDTH: 552px; BORDER-BOTTOM: white 1px solid; HEIGHT: 188px"
								width="552">
								<TR>
									<TD style="WIDTH: 70px">Client ID&nbsp;
									</TD>
									<TD><INPUT class="InputText" id="txtDPId" style="WIDTH: 88px; HEIGHT: 20px" readOnly type="text"
											maxLength="8" size="9" name="txtDPId" runat="server">&nbsp;<INPUT class="InputText" id="txtClientId" style="WIDTH: 80px; HEIGHT: 20px" type="text"
											maxLength="8" onchange="ClearDescription('txtClientName');addZerosToLeft(this);" size="8" name="txtISINNo" runat="server" Height="20px" WIDTH="134px">&nbsp;<BUTTON class="InputButton" id="cmdSearchClients" style="WIDTH: 21px; HEIGHT: 20px" onclick="cmdSearchLocations_onclick();"
											name="cmdSearchClients" type="button">...</BUTTON>&nbsp;<INPUT class="InputText" id="txtClientName" style="WIDTH: 208px; HEIGHT: 20px" tabIndex="-1"
											readOnly type="text" size="29" name="txtISINShortName" runat="server" Height="20px" WIDTH="273px">
									</TD>
								</TR>
								<TR>
									<TD style="WIDTH: 70px; HEIGHT: 14px">Service</TD>
									<TD style="HEIGHT: 14px"><SELECT id="lstService" style="WIDTH: 267px" onchange="lstService_onChange();" name="lstService"
											runat="server">
											<OPTION selected></OPTION>
										</SELECT>
									</TD>
								</TR>
								<TR>
									<TD style="WIDTH: 70px; HEIGHT: 23px">Start Date</TD>
									<TD><INPUT class="inputText" id="txtFDate" onkeydown="date_onkeydown();" style="WIDTH: 80px; HEIGHT: 20px"
											type="text" maxLength="10" size="11" value="dd/mm/yyyy" name="txtFDate" runat="server">&nbsp;End 
										Date <INPUT class="inputText" id="txtToDate" onkeydown="date_onkeydown();" style="WIDTH: 80px; HEIGHT: 20px"
											type="text" maxLength="10" size="11" value="dd/mm/yyyy" name="txtToDate" runat="server"></TD>
								</TR>
								<TR>
									<TD style="WIDTH: 70px; HEIGHT: 23px">Registration No</TD>
									<TD><INPUT class="InputText" id="txtRegNo" style="WIDTH: 80px; HEIGHT: 20px" type="text" maxLength="10"
											onchange="ClearDescription('txtClientName')" size="8" name="txtRegNo" runat="server"
											Height="20px" WIDTH="134px"></TD>
								</TR>
								<TR>
									<TD style="WIDTH: 70px; HEIGHT: 23px">Remarks</TD>
									<TD><INPUT class="InputText" id="txtRemarks" style="WIDTH: 409px; HEIGHT: 20px" type="text"
											maxLength="100" onchange="ClearDescription('txtClientName')" size="62" name="txtRemarks"
											runat="server" Height="20px" WIDTH="134px"></TD>
								</TR>
								<TR>
									<TD style="HEIGHT: 23px" colSpan="2"><INPUT id="hdnSessionUserId" style="WIDTH: 18px; HEIGHT: 19px" type="hidden" size="1" name="Hidden1"
											runat="server"><INPUT id="hdnBlockId" style="WIDTH: 18px; HEIGHT: 19px" type="hidden" size="1" value="0"
											name="hdnBlockId" runat="server"><INPUT id="hdnBlockStatus" style="WIDTH: 18px; HEIGHT: 19px" type="hidden" size="1" name="hdnBlockStatus"
											runat="server"><INPUT id="hdnOPID" style="DISPLAY: none; WIDTH: 13px; HEIGHT: 19px" type="text" maxLength="2"
											size="1" value="N" name="hdnOPID" runat="server"><INPUT id="hdnBlkStatus" style="DISPLAY: none; WIDTH: 13px; HEIGHT: 19px" type="text" maxLength="2"
											size="1" name="hdnBlkStatus" runat="server"><INPUT id="hdnService" style="DISPLAY: none; WIDTH: 13px; HEIGHT: 19px" type="text" maxLength="2"
											size="1" name="hdnService" runat="server"><INPUT id="hdnSrchSrve" style="DISPLAY: none; WIDTH: 13px; HEIGHT: 19px" type="text" maxLength="2"
											size="1" name="hdnSrchSrve" runat="server"><INPUT id="hdnRecordID" style="DISPLAY: none; WIDTH: 13px; HEIGHT: 19px" type="text" maxLength="2"
											size="1" name="hdnRecordID" runat="server"><INPUT id="hdnCurrentUserId" style="WIDTH: 24px; HEIGHT: 16px" type="hidden" size="1" name="hdnCurrentUserId"
											runat="server"></TD>
								</TR>
								<TR>
									<TD align="right" colSpan="2">&nbsp;<INPUT class="inputButton" id="cmdClose" onclick="return cmdClose();" style="WIDTH: 80px; HEIGHT: 20px"
											disabled type="submit" value="Close" name="cmdClose" runat="server">&nbsp; <INPUT class="inputButton" id="cmdAutorized" onclick="return Authorize();" style="WIDTH: 80px; HEIGHT: 20px"
											type="submit" value="Authorise" name="cmdAutorized" runat="server" disabled>&nbsp;<INPUT class="inputButton" id="cmdDelete" style="WIDTH: 80px; HEIGHT: 20px" accessKey="D"
											type="submit" value="Delete" name="cmdDelete" onclick="return cmdDelete_OnClick();" runat="server" disabled>&nbsp;<INPUT class="inputButton" id="CmdUpdate" style="WIDTH: 80px; HEIGHT: 20px" accessKey="U"
											onclick="return Modify();" type="submit" value="Update" name="CmdUpdate" runat="server" disabled>&nbsp;<INPUT class="inputButton" id="cmdCancelService" style="WIDTH: 96px; HEIGHT: 20px" disabled
											type="submit" value="Cancel Service" name="CmdClose" runat="server">&nbsp;<INPUT class="inputButton" id="cmdSave" style="WIDTH: 80px; HEIGHT: 20px" accessKey="S"
											onclick="return validateForm();" type="submit" value="Save" name="cmdSave" runat="server" disabled>&nbsp;
										<INPUT class="inputButton" id="cmdCleara" style="WIDTH: 80px; HEIGHT: 20px" accessKey="N"
											onclick="Clear();" type="button" value="New" name="cmdCleara">&nbsp;</TD>
								</TR>
							</TABLE>
						</TD>
						<TD id="searchDtls" vAlign="top" width="50%">
							<TABLE id="tblSearchDtls" style="BORDER-RIGHT: white 1px solid; BORDER-TOP: white 1px solid; BORDER-LEFT: white 1px solid; WIDTH: 263px; BORDER-BOTTOM: white 1px solid; HEIGHT: 133px"
								width="263">
								<TR>
									<TD style="WIDTH: 65px">Client ID</TD>
									<TD><INPUT class="InputText" id="txtSrchDP" style="WIDTH: 88px; HEIGHT: 20px" readOnly type="text"
											maxLength="8" size="9" name="txtSrchDP" runat="server">&nbsp;<INPUT class="InputText" id="txtSrchCliID" style="WIDTH: 80px; HEIGHT: 20px" type="text"
											maxLength="8" onchange="ClearDescription('txtClientName')" size="8" name="txtSrchCliID" runat="server" Height="20px" WIDTH="134px">&nbsp;<BUTTON class="InputButton" id="cmdSrchCliID" style="WIDTH: 21px; HEIGHT: 20px" onclick="cmdSearchLocations1_onclick();"
											name="cmdSrchCliID" type="button">...</BUTTON></TD>
								</TR>
								<TR>
									<TD style="WIDTH: 65px">Service</TD>
									<TD><SELECT id="lstSrchService" style="WIDTH: 157px" onchange="lstSrchService_OnChange();" name="lstSrchService"
											runat="server">
											<OPTION selected></OPTION>
										</SELECT>
									</TD>
								</TR>
								<TR>
									<TD style="WIDTH: 65px; HEIGHT: 24px">Start Date</TD>
									<TD style="HEIGHT: 24px"><INPUT class="InputText" id="txtSearchFromDate" style="WIDTH: 82px; HEIGHT: 20px" maxLength="10"
											size="7" value="dd/mm/yyyy" name="txtSearchFromDate" runat="server" type="text">&nbsp;To
										<INPUT class="InputText" id="txtSearchToDate" style="WIDTH: 82px; HEIGHT: 20px" maxLength="10"
											size="7" type="text" value="dd/mm/yyyy" name="txtSearchToDate" runat="server"></TD>
								</TR>
								<tr>
									<td style="WIDTH: 65px">Status</td>
									<td><SELECT id="lstBlockStatus" style="WIDTH: 156px" name="lstBlockStatus" runat="server">
											<OPTION value="0" selected>All</OPTION>
											<OPTION value="1001">Captured</OPTION>
											<OPTION value="1002">Released</OPTION>
										</SELECT></td>
								</tr>
								<tr>
									<td style="WIDTH: 65px; HEIGHT: 2px"></td>
									<td style="HEIGHT: 2px">&nbsp;
									</td>
								</tr>
								<TR>
									<TD align="left" colSpan="2"><INPUT class="inputButton" id="cmdSearch" style="WIDTH: 80px; HEIGHT: 20px" accessKey="e"
											onclick="return validateSearchFilter();" type="submit" value="Search" name="cmdSearch" runat="server">&nbsp;<INPUT class="inputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="C"
											onclick="clearSearch();" type="submit" value="Clear" name="cmdClear" runat="server">
                                        <INPUT class="inputButton" id="cmdView" style="WIDTH: 80px; HEIGHT: 20px" type="submit" value="View Report" name="cmdView" runat="server">
									</TD>
								</TR>
							</TABLE>
						</TD>
					</TR>
				</TABLE>
				<table style="WIDTH: 726px; HEIGHT: 94px">
					<tr>
						<td></td>
					</tr>
					<tr>
						<td>
							<asp:button id="cmdFirst" accessKey="[" runat="server" Width="20px" Height="20px" CssClass="InputButton"
								Text="<<"></asp:button>
							<asp:button id="cmdPrev" accessKey="," runat="server" Width="20px" Height="20px" CssClass="InputButton"
								Text="<"></asp:button>&nbsp;Page&nbsp;
							<asp:label id="currentpg" runat="server" Width="16px">0</asp:label>&nbsp;&nbsp; 
							of&nbsp;
							<asp:label id="TotalPg" runat="server" Width="19px">0</asp:label>&nbsp;&nbsp;
							<asp:button id="cmdNext" accessKey="." runat="server" Width="20px" Height="20px" CssClass="InputButton"
								Text=">"></asp:button>
							<asp:button id="cmdLast" accessKey="]" runat="server" Width="20px" Height="20px" CssClass="InputButton"
								Text=">>"></asp:button>
							<asp:xml id="XmlInstBlockDtls" runat="server" TransformSource="css/Speed_E_Clients.xslt"></asp:xml>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</td>
					</tr>
				</table>
			</FORM>
		</DIV>
		<DIV id="DivToggleErros" style="DISPLAY: none; Z-INDEX: 102; LEFT: 550px; COLOR: #ff0033; POSITION: absolute; TOP: 5px; BACKGROUND-COLOR: gainsboro"
			runat="server"><SPAN id="s1" style="CURSOR: hand" onclick="HideErrors();" runat="server"><U>Hide 
					Errors</U></SPAN>
		</DIV>
		<DIV id="divErrors" style="DISPLAY: none; Z-INDEX: 102; LEFT: 550px; COLOR: #ff0033; POSITION: absolute; TOP: 18px; BACKGROUND-COLOR: gainsboro"
			runat="server"></SPAN></DIV>
	</BODY>
</HTML>
