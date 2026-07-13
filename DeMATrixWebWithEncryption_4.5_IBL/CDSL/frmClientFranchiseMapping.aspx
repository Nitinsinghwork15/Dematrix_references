<%@ Page language="c#" Codebehind="frmClientFranchiseMapping.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.frmClientFranchiseMapping" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>INST_BlockCfg</title>
		<META content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<META content="C#" name="CODE_LANGUAGE">
		<META content="JavaScript" name="vs_defaultClientScript">
		<META content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<!--	<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/tabsheet.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/IndividualAccnt.js"></SCRIPT>-->
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../CDSL/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/tabsheet.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/IndividualAccnt.js"></SCRIPT>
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
		function cmdSearchFranchise_onclick() 
		{
		var oArg = new Object();
		var retVal; 
		retVal = window.showModalDialog("FrameFranchiseHelpList.htm",oArg); 
			if(retVal != null)
			{
			document.all("txtFranchiseCode").value=retVal.FranchiseCode;
			//document.all("txtSrchFranchiseCode").value=retVal.FirstHolderName;
			}
		}
		
		function cmdSearchFranchise1_onclick() 
		{
		var oArg = new Object();
		var retVal; 
		retVal = window.showModalDialog("FrameFranchiseHelpList.htm",oArg); 
			if(retVal != null)
			{
			document.all("txtSrchFranchiseCode").value=retVal.FranchiseCode;
			//document.all("txtSrchFranchiseCode").value=retVal.FirstHolderName;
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
			var businessdate = window.parent.frames("Header").document.all('lblCDSLBusinessDate').innerText;
			try{
			if(document.all("lblMessage").innerText == document.all("currentpg").innerText)
				{
					document.all("lblMessage").innerText="";
				}
			}
			catch(e){}
			//if(document.all("txtFDate").value == "dd/mm/yyyy")
			//	document.all("txtFDate").value = businessdate;
		}
	
		
		function clearSearch()
		{
			document.all("txtSrchCliID").value=""; 
			//document.all("lstSrchService").selectedIndex=0;
			document.all("lstBlockStatus").selectedIndex=0;
			document.all("txtSearchFromDate").value="dd/mm/yyyy";
			document.all("txtSearchToDate").value="dd/mm/yyyy";
			document.all("txtSrchFranchiseCode").value="";
		}
		
		function cmdNew()
		{
			document.all("txtClientId").value=""; 
			document.all("txtClientName").value=""; 
			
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
				else if (e.name == "txtClientId" ||	e.name == "txtSrchCliID" || e.name == "txtFranchiseCode" ||
							e.name == "txtSrchFranchiseCode" )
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
			Clear();
			var businessdate = window.parent.frames("Header").document.all('lblCDSLBusinessDate').innerText;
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
		// document.all("lstService").selectedIndex=0;
		// document.all("txtRegNo").value=""; 
		// document.all("txtRemarks").value=""; 
		 //document.all("txtUserId").value=""; 
		 document.all("txtFranchiseCode").value=""; 
		 document.all("cmdCancelService").disabled=true;
		 document.all("txtFDate").value="dd/mm/yyyy";
		 document.all("txtTodate").value="dd/mm/yyyy";
		}
		function Modify()
		{
		
		    var businessdate = window.parent.frames("Header").document.all('lblCDSLBusinessDate').innerText;
			var sErrors="";
			var FDate=trim((document.all("txtFDate").value));
			var ToDate = trim((document.all("txtTodate").value));
			var businessdate = window.parent.frames("Header").document.all('lblCDSLBusinessDate').innerText;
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
			
			if(document.all("txtFranchiseCode").value=="")
				sErrors = sErrors + "<LI> Please Enter Franchise Code";
				
			if(FDate=="dd/mm/yyyy")
				sErrors = sErrors + "<LI> Please Enter Start Date";
			
			if(FDate != "dd/mm/yyyy" && businessdate != "dd/mm/yyyy")
			{
				if((isDate(FDate,'dd/mm/yyyy')) && isDate(businessdate,'dd/mm/yyyy'))
				{
					retValCompare1 = compareDates(businessdate,FDate);
				}
							
			}	
			if(!retValCompare1)
			{
				sErrors = sErrors + "<LI> Start Date cannot be less than business Date..";
			}
		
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
		
		    var businessdate = window.parent.frames("Header").document.all('lblCDSLBusinessDate').innerText;
			var sErrors="";
			var retValCompare=true;
			var retValCompare1=true;
			var FDate=trim((document.all("txtFDate").value));
			var TDate=trim((document.all("txtToDate").value));
			var businessdate = window.parent.frames("Header").document.all('lblCDSLBusinessDate').innerText;
			
			if(!ValidateDate(FDate))
				sErrors = sErrors + "<LI> Invalid From Date";
				
			
		
			if(document.all("txtClientId").value=="")
				sErrors = sErrors + "<LI> Please Enter Client ID";
				
			if(document.all("txtFranchiseCode").value=="")
			sErrors = sErrors + "<LI> Please Enter Franchise Code";
			
			if(FDate=="dd/mm/yyyy")
				sErrors = sErrors + "<LI> Please Enter Start Date";
		
			var sFromDate = document.all("txtFDate").value;
			var sToDate = document.all("txtToDate").value;
			
			if(sFromDate != "dd/mm/yyyy" && sToDate != "dd/mm/yyyy")
			{
				if((isDate(sFromDate,'dd/mm/yyyy')) && isDate(sToDate,'dd/mm/yyyy'))		
				{
					retValCompare = compareDates(sFromDate,sToDate);
				}
				else
				{
					return false;
				}
			}	
			if(!retValCompare)
			{
				sErrors = sErrors + "<LI> Start Date cannot be greater than End Date.";
			}
			
			if(sFromDate != "dd/mm/yyyy" && businessdate != "dd/mm/yyyy")
			{
				if((isDate(sFromDate,'dd/mm/yyyy')) && isDate(businessdate,'dd/mm/yyyy'))
				{
					retValCompare1 = compareDates(businessdate,sFromDate);
				}
							
			}	
			if(!retValCompare1)
			{
				sErrors = sErrors + "<LI> Start Date cannot be less than business Date..";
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
				return RetVal;
			}
			
			
			
			function cmdCacel_OnClick()
			{
				
				if (RlsCount == 0 )
				{
					alert("Please select atleast one record for Cancel.");	
					return false;
				}
				return true;
			}
			
			function txtClientId_onChange()
			{
				document.all("txtClientName").value="";
				GET_DECRIPTION_FOR_CODE('DEMAT','HOLDER',document.all("txtClientId").value,'txtClientName,null,null');
			}
		
		</SCRIPT>
	</HEAD>
	<BODY language="javascript" onload="InitializeMenuArea();addHandler(document.all);body_onload();">
		<DIV style="Z-INDEX: 1; LEFT: 45px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 5px">
			<FORM id="INST_BlockCfg" method="post" runat="server">
				<asp:label id="lblTitle" runat="server" Width="413px" Height="20px" CssClass="pageTitle">Client Franchise Mapping</asp:label><asp:label id="lblMessage" runat="server" Width="464px" ForeColor="Red"></asp:label><INPUT id="hdnTabNo" style="DISPLAY: none; WIDTH: 13px; HEIGHT: 19px" type="text" maxLength="2"
					size="1" value="1" name="hdnTabNo" runat="server">
				<TABLE style="WIDTH: 934px; HEIGHT: 120px" width="934">
					<TR>
						<TD style="WIDTH: 355px" vAlign="top" width="355"></TD>
						<TD vAlign="top" width="50%"><STRONG>Search Filter</STRONG></TD>
					</TR>
					<TR>
						<TD id="fillDtls" style="WIDTH: 356px" vAlign="top" width="356">
							<TABLE id="tblFillDtls" style="BORDER-RIGHT: white 1px solid; BORDER-TOP: white 1px solid; BORDER-LEFT: white 1px solid; WIDTH: 552px; BORDER-BOTTOM: white 1px solid; HEIGHT: 64px"
								width="552">
								<TR>
									<TD style="WIDTH: 96px; HEIGHT: 27px">Client ID&nbsp;
									</TD>
									<TD style="HEIGHT: 27px"><INPUT class="InputText" id="txtDPId" style="WIDTH: 75px; HEIGHT: 20px" tabIndex="1" readOnly
											type="text" maxLength="8" size="9" name="txtDPId" runat="server">&nbsp;<INPUT class="InputText" id="txtClientId" style="WIDTH: 75px; HEIGHT: 20px" tabIndex="2"
											type="text" maxLength="8" onblur="addZerosToLeft(this);" onchange="txtClientId_onChange();" size="8" name="txtClientId" runat="server" Height="20px" WIDTH="134px">&nbsp;<BUTTON class="InputButton" id="cmdSearchClients" style="WIDTH: 21px; HEIGHT: 20px" onclick="cmdSearchLocations_onclick();"
											tabIndex="3" name="cmdSearchClients" type="button">...</BUTTON>&nbsp;<FONT color="red">*</FONT><INPUT class="InputText" id="txtClientName" style="WIDTH: 270px; HEIGHT: 20px" tabIndex="-1"
											readOnly type="text" size="29" name="txtClientName" runat="server" Height="20px" WIDTH="273px">
									</TD>
								</TR>
								<TR>
									<TD style="WIDTH: 96px; HEIGHT: 28px">Franchise&nbsp;Code</TD>
									<TD style="HEIGHT: 28px"><INPUT class="InputText" id="txtFranchiseCode" style="WIDTH: 88px; HEIGHT: 20px" tabIndex="4"
											type="text" maxLength="15" size="9" name="txtFranchiseCode" runat="server">&nbsp;<INPUT class="InputButton" id="cmdSearchFranchise" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchFranchise_onclick();"
											tabIndex="5" type="button" value="..." name="cmdSearchFranchise" runat="server">
										<FONT color="red">*</FONT>
									</TD>
								</TR>
								<TR>
									<TD style="WIDTH: 96px; HEIGHT: 23px">Start Date</TD>
									<TD><INPUT class="inputText" id="txtFDate" onkeydown="date_onkeydown();" style="WIDTH: 80px; HEIGHT: 20px"
											tabIndex="6" type="text" maxLength="10" size="11" value="dd/mm/yyyy" name="txtFDate"
											runat="server"><FONT color="red">*</FONT>&nbsp;End Date <INPUT class="inputText" id="txtToDate" onkeydown="date_onkeydown();" style="WIDTH: 80px; HEIGHT: 20px"
											tabIndex="7" type="text" maxLength="10" size="11" value="dd/mm/yyyy" name="txtToDate" runat="server"></TD>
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
											runat="server"><INPUT id="hdnOldClientId" style="WIDTH: 24px; HEIGHT: 16px" type="hidden" size="1" name="hdnOldClientId"
											runat="server"></TD>
								</TR>
								<TR>
									<TD align="right" colSpan="2"><INPUT class="inputButton" id="cmdCleara" style="WIDTH: 80px; HEIGHT: 20px" accessKey="N"
											onclick="Clear();" tabIndex="8" type="button" value="New" name="cmdCleara" runat="server">
										<INPUT class="inputButton" id="cmdSave" style="WIDTH: 80px; HEIGHT: 20px"  accessKey="S"
											onclick="return validateForm();" tabIndex="9" type="submit" value="Save" name="cmdSave"
											runat="server">&nbsp;<INPUT class="inputButton" id="CmdUpdate" style="WIDTH: 80px; HEIGHT: 20px" disabled accessKey="U"
											onclick="return Modify();" tabIndex="10" type="submit" value="Update" name="CmdUpdate" runat="server">&nbsp;
										<INPUT class="inputButton" id="cmdAutorized" style="WIDTH: 80px; HEIGHT: 20px" disabled
											onclick="return Authorize();" tabIndex="11" type="submit" value="Authorise" name="cmdAutorized"
											runat="server">&nbsp;<INPUT class="inputButton" id="cmdDelete" style="WIDTH: 80px; HEIGHT: 20px" disabled accessKey="D"
											onclick="return cmdDelete_OnClick();" tabIndex="12" type="submit" value="Delete" name="cmdDelete" runat="server">&nbsp;<INPUT class="inputButton" id="cmdCancelService" style="WIDTH: 96px; HEIGHT: 20px" disabled
											tabIndex="13" type="submit" value="Cancel" onclick="return cmdCacel_OnClick();" name="CmdClose" runat="server"></TD>
								</TR>
							</TABLE>
						</TD>
						<TD id="searchDtls" vAlign="top" width="50%">
							<TABLE id="tblSearchDtls" style="BORDER-RIGHT: white 1px solid; BORDER-TOP: white 1px solid; BORDER-LEFT: white 1px solid; WIDTH: 376px; BORDER-BOTTOM: white 1px solid; HEIGHT: 88px"
								width="376">
								<TR>
									<TD style="WIDTH: 92px">Client ID</TD>
									<TD><INPUT class="InputText" id="txtSrchDP" style="WIDTH: 88px; HEIGHT: 20px" tabIndex="14"
											readOnly type="text" maxLength="8" size="9" name="txtSrchDP" runat="server">&nbsp;<INPUT class="InputText" id="txtSrchCliID" style="WIDTH: 80px; HEIGHT: 20px" tabIndex="15"
											type="text" maxLength="8" onblur="addZerosToLeft(this);" size="8" name="txtSrchCliID" runat="server" Height="20px" WIDTH="134px">&nbsp;<BUTTON class="InputButton" id="cmdSrchCliID" style="WIDTH: 21px; HEIGHT: 20px" onclick="cmdSearchLocations1_onclick();"
											tabIndex="16" name="cmdSrchCliID" type="button">...</BUTTON></TD>
								</TR>
								<TR>
									<TD style="WIDTH: 92px">Franchise Code</TD>
									<TD><INPUT class="InputText" id="txtSrchFranchiseCode" style="WIDTH: 88px; HEIGHT: 20px" tabIndex="17"
											type="text" maxLength="15" size="9" name="txtSrchFranchiseCode" runat="server">&nbsp;<INPUT class="InputButton" id="Button1" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchFranchise1_onclick();"
											tabIndex="18" type="button" value="..." name="cmdSearchFranchise" runat="server">
									</TD>
								</TR>
								<TR>
									<TD style="WIDTH: 92px; HEIGHT: 24px">Start Date</TD>
									<TD style="HEIGHT: 24px"><INPUT class="InputText" id="txtSearchFromDate" style="WIDTH: 82px; HEIGHT: 20px" tabIndex="19"
											type="text" maxLength="10" size="7" value="dd/mm/yyyy" name="txtSearchFromDate" runat="server">&nbsp;To
										<INPUT class="InputText" id="txtSearchToDate" style="WIDTH: 82px; HEIGHT: 20px" type="text"
											maxLength="10" size="7" value="dd/mm/yyyy" name="txtSearchToDate" runat="server"></TD>
								</TR>
								<tr>
									<td style="WIDTH: 92px">Status</td>
									<td><SELECT id="lstBlockStatus" style="WIDTH: 156px" tabIndex="21" name="lstBlockStatus" runat="server">
											<OPTION value="0" selected>All</OPTION>
											<OPTION value="1001">Captured</OPTION>
											<OPTION value="1002">Released</OPTION>
										</SELECT></td>
								</tr>
								<tr>
									<td style="WIDTH: 92px; HEIGHT: 2px"></td>
									<td style="HEIGHT: 2px">&nbsp;
									</td>
								</tr>
								<TR>
									<TD align="right" colSpan="2">&nbsp;<INPUT class="inputButton" id="cmdSearch" style="WIDTH: 80px; HEIGHT: 20px" accessKey="e"
											onclick="return validateSearchFilter();" tabIndex="22" type="submit" value="Search" name="cmdSearch" runat="server">&nbsp;<INPUT class="inputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="C"
											onclick="clearSearch();" tabIndex="23" type="button" value="Clear" name="cmdClear" runat="server">
									</TD>
								</TR>
							</TABLE>
						</TD>
					</TR>
				</TABLE>
				<table style="WIDTH: 936px; HEIGHT: 94px">
					<tr>
						<td></td>
					</tr>
					<tr>
						<td><asp:button id="cmdFirst" accessKey="[" runat="server" Width="20px" Height="20px" CssClass="InputButton"
								Text="<<"></asp:button><asp:button id="cmdPrev" accessKey="," runat="server" Width="20px" Height="20px" CssClass="InputButton"
								Text="<"></asp:button>&nbsp;Page&nbsp;
							<asp:label id="currentpg" runat="server" Width="16px">0</asp:label>&nbsp;&nbsp; 
							of&nbsp;
							<asp:label id="TotalPg" runat="server" Width="19px">0</asp:label>&nbsp;&nbsp;
							<asp:button id="cmdNext" accessKey="." runat="server" Width="20px" Height="20px" CssClass="InputButton"
								Text=">"></asp:button><asp:button id="cmdLast" accessKey="]" runat="server" Width="20px" Height="20px" CssClass="InputButton"
								Text=">>"></asp:button><asp:xml id="XmlMappingDetails" runat="server" TransformSource="css/ViewFranchiseClientDetails.xslt"></asp:xml>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</td>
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
