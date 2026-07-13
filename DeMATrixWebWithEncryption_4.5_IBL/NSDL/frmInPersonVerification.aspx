<%@ Page language="c#" Codebehind="frmInPersonVerification.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.frmInPersonVerification" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>frmInPersonVerification</title>
		<meta content="Microsoft Visual Studio .NET 7.1" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/tabsheet.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<script language="javascript">
				
		function body_Onload()
		{
			try
			{
			InitializeMenuArea();
			}
			catch(evt)
			{
				alert(evt);
			}
			document.all("trSearchDtls").style.display = "none";
			document.all("cmdUpdate").disabled		= true;
			//document.all("tblSearch").style.display = "none";
		}
		function ShowIPVImage(AcctId,HolderIndicator,PAN)
		{				
			document.all("imgIVP").src = "../NSDL/frmInPersonVerification.aspx?PAN="+ PAN +"&HolderIndicator="+ HolderIndicator + "&ACCT_ID="+ AcctId;					
			var IPVImageDlg = document.getElementById('divImg');
			IPVImageDlg.style.visibility = "visible"; 
		}		
		function cmdClose_OnClick()
		{
			var IPVImageDlg = document.getElementById('divImg');
			IPVImageDlg.style.visibility = "hidden"; 
		}
		
		function EnableControls()
		{
			document.all("txtAcctId").readOnly		= false;
			document.all("txtClientId").readOnly	= false;
			document.all("txtPAN").readOnly			= false;
			document.all("lstHolderType").disabled	= false;
			document.all("txtName").readOnly		= false;
			document.all("txtRemark").readOnly		= false;
			document.all("optActualIPV").disabled   = false;
			document.all("optWebCamIPV").disabled   = false;
			
			document.all("cmdClear").disabled		= false ;
			document.all("cmdNew").disabled			= false;
			document.all("cmdUpdate").disabled		= true;
			document.all("cmdSave").disabled		= false;
		}
		function optEntry_Click()
		{ 
			document.all("trSearchDtls").style.display = "none";
			document.all("trEntryDtls").style.display = "inline";
			document.all("tblSearch").style.display = "none";			
			cmdNew_onClick();			
			document.all("txtAcctId").focus();
		}
		function optSearch_Click()
		{			
			document.all("trSearchDtls").style.display = "inline";
			document.all("trEntryDtls").style.display = "none";			
			document.all("txtAcctIdSearch").value = "";
			document.all("txtClientIdSearch").value = "";
			document.all("txtPANSearch").value = "";
			document.all("txtFromDate").value = "dd/mm/yyyy";
			document.all("txtToDate").value = "dd/mm/yyyy";	
			document.all("optYes").checked = true;
		}	
		function MyFile_onpropertychange()
		{
			var sImgLink;
			document.all("imgIVP").src = document.all("MyFile").value;
			//sImgLink = document.all("imgIVP").src;
			//document.all("imgIVP").src = sImgLink;	
		}
		function cmdClear_OnClick()
		{		
			document.all("txtClientId").value = "";
			document.all("txtAcctId").value = "";
			document.all("txtName").value = "";
			document.all("txtPAN").value = "";
			document.all("txtRemark").value = "";
			document.all("lstHolderType").selectedIndex = 0;
			document.all("MyFile").value = "";		
			document.all("optActualIPV").checked = true;
			document.all("optEntry").checked = true;			
			document.all("txtAcctId").focus();
		}
		function cmdSearchClear_OnClick()
		{		
			document.all("txtAcctIdSearch").value = "";
			document.all("txtClientIdSearch").value = "";
			document.all("txtPANSearch").value = "";
			document.all("lstIPVType").selectedIndex = 0;
			document.all("txtFromDate").value = "dd/mm/yyyy";
			document.all("txtToDate").value = "dd/mm/yyyy";	
			document.all("optYes").checked = true;
						
		}
		function cmdNew_onClick()
		{
			document.all("txtAcctId").value = "";
			document.all("txtClientId").value = "";
			document.all("txtName").value = "";
			document.all("txtPAN").value = "";
			document.all("txtRemark").value = "";	
			document.all("MyFile").value = "";
			document.all("lstHolderType").selectedIndex = 0;							
			document.all("cmdUpdate").disabled = true ;
			document.all("cmdSave").disabled = false;
			document.all("optActualIPV").checked = true;
			document.all("optEntry").checked = true;				
			EnableControls();
			document.all("tblSearch").style.display = "none";
			document.all("txtAcctId").focus();
			
		}
		function cmdSave_onClick()
		{	
			var sError="";
			var sHolder = "";
			if(document.all("lstHolderType").value == "1")
				sHolder = "First"
			else if(document.all("lstHolderType").value == "2")
				sHolder = "Second"
			else if(document.all("lstHolderType").value == "3")
				sHolder = "Third"	
				
			if(document.all("txtAcctId").value == "" && document.all("txtPAN").value == "")
			{				
				sError = sError +"Enter either Account Id or PAN number."+"\n";			
			}			
			if(document.all("txtPAN").value != "")
			{		
				if(document.all("txtPAN").value.length != 10)
				{		
					sError = sError +"Enter valid "+ sHolder + " Holder PAN."+"\n";			
				}
			}	
			if(document.all("txtName").value == "")
			{				
				sError = sError +"Enter "+ sHolder + " Holder Name."+"\n";			
			}		
			if(document.all("MyFile").value == "")
			{
				sError = sError +"Select "+ sHolder + " Holder IPV image file."+"\n";			
			}
			if(sError!="")
			{	
				alert(sError);
				return false;
			}
			else
			{
				return true;
			}			
		}
		function cmdSearch_onClick()
		{			
			var FromDate = document.all("txtFromDate").value;
			var ToDate = document.all("txtToDate").value;
			var sError="";
			if(!ValidateDate(FromDate))
			{
				sError = sError +"Invalid Serach Filter From Date"+"\n";
			}
			
			if(!ValidateDate(ToDate))
			{
				sError = sError +" Invalid Serach Filter To Date"+"\n";
			}
			
			if((isDate(FromDate,'dd/mm/yyyy')) && isDate(ToDate,'dd/mm/yyyy'))		
			{
				if(!compareDates(FromDate,ToDate))
				{
					sError = sError +"To Date Must be Greater than From Date"+"\n";
				}
			}
			
			if(sError!="")
			{	
				alert(sError);
				return false;
			}
			else
			{
				return true;
			}
		}
		function addhandlers(f)
		{
			for(var i = 0; i < f.length; i++)
			{
				var e = f[i];      
			     		 		  
				if (e.name == "txtFromDate" || e.name == "txtToDate" )
				{  				
					e.onkeydown = new Function("date_onkeydown();");			
				}        							        
				else if ( e.name == "txtAcctId" || e.name == "txtClientId" || e.name == "txtAcctIdSearch" || e.name == "txtClientIdSearch")							
				{ 			
					e.onkeypress = new Function ("eventHandler('NUMBER')") ;	
				}
				else if(e.name == "txtName")
				{								 
					e.onkeypress = new Function ("eventHandler('STRING')") ;	
				}
				else if(e.name == "txtPAN" || e.name == "txtPANSearch")
				{									 
					e.onkeypress = new Function ("eventHandler('PAN')") ;	
				}
			}		      
			return true ;
		}
			
		</script>
	</HEAD>
	<body onload="addhandlers(document.all); body_Onload();">
		<DIV style="Z-INDEX: 1; LEFT: 40px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 10px">
			<form id="Form1" method="post" encType="multipart/form-data" runat="server">
				<table id="tblMain" style="WIDTH: 100%; BORDER-TOP-STYLE: none; BORDER-RIGHT-STYLE: none; BORDER-LEFT-STYLE: none; HEIGHT: 100%; BORDER-BOTTOM-STYLE: none">
					<TR>
						<TD align="left"><span class="pageTitle" id="lblTitle">In-Person Verification</span></TD>
					</TR>
					<TR>
						<TD align="left"><asp:label id="lblMessage" runat="server" ForeColor="Red" Width="330px"></asp:label></TD>
					</TR>
					<TR>
						<TD align="left"><INPUT id="optEntry" title="Entry" style="WIDTH: 16px; HEIGHT: 16px" onclick="optEntry_Click()"
								type="radio" CHECKED value="optEntry" name="optBlock" runat="server">&nbsp;Entry 
							&nbsp; <INPUT id="optSearch" style="WIDTH: 20px; HEIGHT: 16px" onclick="optSearch_Click()" type="radio"
								value="optSearch" name="optBlock" runat="server">&nbsp;Search
						</TD>
					</TR>
					<tr>
						<td width="45%">
							<table width="100%">
								<tr id="trEntryDtls" runat="server">
									<td>
										<table id="tblEntryDtls" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; WIDTH: 100%; BORDER-BOTTOM: 1px solid; HEIGHT: 10%"
											width="100%">
											<tr>
												<td width="20%">Acct Id</td>
												<td width="25%"><INPUT class="InputText" id="txtAcctId" style="WIDTH: 100px; HEIGHT: 20px" tabIndex="2"
														type="text" maxLength="14" size="3" name="txtAcctId" runat="server">
												</td>
												<td width="20%">Client Id</td>
												<td vAlign="top" align="left" width="25%"><INPUT class="InputText" id="txtClientId" style="WIDTH: 100px; HEIGHT: 20px" tabIndex="2"
														type="text" maxLength="8" size="6" name="txtClientId" runat="server">&nbsp;
												</td>
											</tr>
											<TR>
												<TD width="20%">PAN</TD>
												<TD width="20%"><INPUT class="InputText" id="txtPAN" style="WIDTH: 100px; HEIGHT: 20px" tabIndex="2" type="text"
														maxLength="10" size="10" name="txtPAN" runat="server"><FONT color="red"></FONT></TD>
												<TD width="20%">Holder Type</TD>
												<TD vAlign="top" align="left" width="25%"><SELECT id="lstHolderType" style="WIDTH: 100px" tabIndex="2" name="lstHolderType" runat="server">
														<OPTION value="1" selected>First Holder</OPTION>
														<OPTION value="2">Second Holder</OPTION>
														<OPTION value="3">Third Holder</OPTION>
													</SELECT></TD>
											</TR>
											<TR>
												<TD width="20%">IPV Type</TD>
												<TD width="25%" colSpan="2"><INPUT id="optActualIPV" title="Entry" style="WIDTH: 16px; HEIGHT: 16px" onclick="" type="radio"
														CHECKED value="optActualIPV" name="optIPV" runat="server">&nbsp;Actual <INPUT id="optWebCamIPV" style="WIDTH: 20px; HEIGHT: 16px" onclick="" type="radio" value="optWebCamIPV"
														name="optIPV" runat="server">Web-cam</TD>
												<TD width="20%"></TD>
											</TR>
											<tr>
												<td style="HEIGHT: 23px">Holder Name</td>
												<td style="WIDTH: 109px; HEIGHT: 23px" colSpan="3"><INPUT class="InputText" id="txtName" style="WIDTH: 265px; HEIGHT: 20px" tabIndex="2" type="text"
														maxLength="135" size="40" name="txtName" runat="server"><FONT color="red">*</FONT>
												</td>
											</tr>
											<TR>
												<TD>Remark</TD>
												<TD colSpan="3"><INPUT class="InputText" id="txtRemark" style="WIDTH: 265px; HEIGHT: 20px" tabIndex="2"
														type="text" maxLength="100" size="40" name="txtRemark" runat="server"></TD>
											</TR>
											<TR>
												<TD>Image File Path</TD>
												<TD colSpan="3"><INPUT class="inputtext" id="MyFile" style="WIDTH: 333px; HEIGHT: 20px" onpropertychange="MyFile_onpropertychange()"
														tabIndex="5" type="file" size="36" name="MyFile" runat="server"><FONT color="red">*</FONT>
												</TD>
											</TR>
											<TR>
												<TD></TD>
												<TD colSpan="3"></TD>
											</TR>
											<TR>
												<TD>
												</TD>
												<TD align="right" colSpan="3"><INPUT class="inputbutton" id="cmdNew" style="WIDTH: 80px; HEIGHT: 20px" onclick="cmdNew_onClick();"
														tabIndex="7" type="button" value="New" name="cmdNew" runat="server">&nbsp;<INPUT class="inputbutton" id="cmdSave" style="WIDTH: 80px; HEIGHT: 20px" onclick="return cmdSave_onClick();"
														tabIndex="8" type="submit" value="Save" name="cmdSave" runat="server"> <INPUT class="inputbutton" id="cmdUpdate" style="WIDTH: 80px; HEIGHT: 20px" onclick="return cmdSave_onClick();"
														tabIndex="9" type="submit" value="Update" name="cmdUpdate" runat="server"> <INPUT class="inputbutton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" onclick="cmdClear_OnClick();"
														tabIndex="11" type="button" value="Clear" name="cmdClear" runat="server"></TD>
											</TR>
											<TR>
												<TD></TD>
												<TD align="right" colSpan="3"></TD>
											</TR>
										</table>
									</td>
								</tr>
								<TR id="trSearchDtls" runat="server">
									<TD colSpan="4">
										<table style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; WIDTH: 100%; BORDER-BOTTOM: 1px solid; HEIGHT: 10%"
											width="100%">
											<tr>
												<td width="20%">Acct Id</td>
												<td width="25%"><INPUT class="InputText" id="txtAcctIdSearch" style="WIDTH: 100px; HEIGHT: 20px" tabIndex="2"
														type="text" maxLength="14" size="3" name="txtAcctIdSearch" runat="server">
												</td>
												<td width="20%">Client Id</td>
												<td vAlign="top" align="left" width="25%"><INPUT class="InputText" id="txtClientIdSearch" style="WIDTH: 100px; HEIGHT: 20px" tabIndex="2"
														type="text" maxLength="8" size="6" name="txtClientIdSearch" runat="server">
												</td>
											</tr>
											<tr>
												<td>PAN</td>
												<td style="WIDTH: 109px"><INPUT class="InputText" id="txtPANSearch" style="WIDTH: 100px; HEIGHT: 20px" tabIndex="2"
														type="text" maxLength="10" size="10" name="txtPANSearch" runat="server">
												</td>
												<td>IPV Type</td>
												<td><SELECT id="lstIPVType" style="WIDTH: 100px" tabIndex="2" name="lstIPVType" runat="server">
														<OPTION value="ALL" selected>ALL</OPTION>
														<OPTION value="A">Actual</OPTION>
														<OPTION value="W">Web-cam</OPTION>
													</SELECT>
												</td>
											</tr>
											<tr>
												<td>IPV Performed</td>
												<td><INPUT id="optYes" title="Entry" style="WIDTH: 16px; HEIGHT: 16px" onclick="" type="radio"
														CHECKED value="optYes" name="optYesNo" runat="server">&nbsp;Yes &nbsp; <INPUT id="optNo" style="WIDTH: 20px; HEIGHT: 16px" onclick="" type="radio" value="optNo"
														name="optYesNo" runat="server">&nbsp;No
												</td>
												<td></td>
												<td></td>
											</tr>
											<tr>
												<td>Entry On Date&nbsp;From</td>
												<td colSpan="3"><INPUT class="InputText" id="txtFromDate" style="WIDTH: 100px; HEIGHT: 20px" tabIndex="2"
														type="text" maxLength="10" size="8" value="dd/mm/yyyy" name="txtFromDate" runat="server">
													&nbsp;To &nbsp;<INPUT class="InputText" id="txtToDate" style="WIDTH: 100px; HEIGHT: 20px" tabIndex="2"
														type="text" maxLength="10" size="8" value="dd/mm/yyyy" name="txtToDate" runat="server">
												</td>
											</tr>
											<TR>
												<TD></TD>
												<TD></TD>
												<TD></TD>
												<TD></TD>
											</TR>
											<TR>
												<TD></TD>
												<TD><INPUT id="hdnIPVImage" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="hdnIPVImage"
														runat="server"><INPUT id="hdnImageFilePath" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="hdnImageFilePath"
														runat="server"></TD>
												<TD align="right" colSpan="2"><INPUT class="inputbutton" id="cmdSearch" style="WIDTH: 80px; HEIGHT: 20px" onclick="cmdSearch_onClick();"
														tabIndex="7" type="button" value="Search" name="cmdSearch" runat="server"> <INPUT class="inputbutton" id="cmdSClear" style="WIDTH: 80px; HEIGHT: 20px" onclick="return cmdSearchClear_OnClick();"
														tabIndex="8" type="button" value="Clear" name="cmdSClear" runat="server"></TD>
											</TR>
										</table>
									</TD>
								</TR>
								<tr>
									<td></td>
								</tr>
							</table>
						</td>
						<td vAlign="top" align="left" width="40%">
							<table id="tblSearch" style="BORDER-RIGHT: white 1px solid; BORDER-TOP: white 1px solid; BORDER-LEFT: white 1px solid; WIDTH: 100%; BORDER-BOTTOM: white 1px solid"
								cellSpacing="0" cellPadding="0" width="100%" border="1" runat="server">
								<tr>
									<td><asp:button id="cmdFirst" tabIndex="26" runat="server" Width="24px" CssClass="InputButton" Height="18px"
											Text="<<"></asp:button><asp:button id="CmdPrev" tabIndex="27" runat="server" Width="24px" CssClass="Inputbutton" Height="18px"
											Text="<" CausesValidation="False"></asp:button>&nbsp;Page
										<asp:label id="currentpg" runat="server" Width="21px">1</asp:label>Of &nbsp;
										<asp:label id="TotalPg" runat="server" Width="23px">1</asp:label><asp:button id="cmdNext" tabIndex="28" runat="server" Width="24px" CssClass="Inputbutton" Height="18px"
											Text=">" CausesValidation="False"></asp:button><asp:button id="cmdLast" tabIndex="29" runat="server" Width="24px" CssClass="InputButton" Height="18px"
											Text=">>"></asp:button></td>
								</tr>
								<tr>
									<td><asp:xml id="xmlIPVDetails" runat="server" TransformSource="css/InPersonVerificationDetails.xslt"></asp:xml></td>
								</tr>
							</table>
						</td>
					</tr>
				</table>
				<DIV id="divImg"><IMG id="imgIVP"></DIV>
				<!--<DIV id="divImg" style=" BORDER-RIGHT: black 1px solid; BORDER-TOP: black 1px solid; Z-INDEX: 102; FILTER: CheckerBoard; LEFT: 40px; VISIBILITY: hidden; OVERFLOW: auto; BORDER-LEFT: black 1px solid; BORDER-BOTTOM: black 1px solid; POSITION: absolute; TOP: 5px; BACKGROUND-COLOR: #ffffcc"
					runat="server">
					<table>
						<tr>
							<td></td>
							<td>
								<INPUT class="inputbutton" id="cmdClose" onclick="cmdClose_OnClick();" style="WIDTH: 15px; COLOR: white; HEIGHT: 15px; BACKGROUND-COLOR: #ff0000"
									tabIndex="7" type="button" value="X" name="cmdClose" runat="server">
							</td>
						</tr>
						<tr>
							<td>
								<DIV style="OVERFLOW: scroll"><IMG id="imgIVP"></DIV>
							</td>
							<TD></TD>
						</tr>
					</table>
				</DIV>--></form>
		</DIV>
	</body>
</HTML>
