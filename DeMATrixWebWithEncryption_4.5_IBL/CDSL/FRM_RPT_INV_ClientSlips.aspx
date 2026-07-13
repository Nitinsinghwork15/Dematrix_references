<%@ Page language="c#" Codebehind="FRM_RPT_INV_ClientSlips.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.FRM_RPT_INV_ClientSlips" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>FRM_RPT_INV_ClientSlips</title>
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../../nsdl/scripts/util.js"></SCRIPT>
		<script language="javascript">
		
		function cmdSearchLocations_onclick()
		{
			var retVal;
			retVal = window.showModalDialog("../Core/frameLocationHelpList.htm"); 
			if(retVal == null)
				return;
			document.all("txtLocationId").value=retVal.LocationId;
			//document.all("txtLocationName").value=retVal.LocationName;
		}
		function cmdSearchBranch_onclick()
		{
			var oArg = null;
			var retVal = window.showModalDialog("FrameBranchHelpList.htm",oArg);			
			if (retVal != null)
			{				
				document.all("txtBranch").value =retVal.BranchCode;
			}
		}	
		function configOnclick()
		{
			var oArg = new Object();		 				
				oArg.topMargin = document.all("hdnTopMargin").value 
				oArg.leftMargin = document.all("hdnLeftMargin").value  
				oArg.colPerLine = document.all("hdnCharsPerRow").value 
				oArg.linesPerPage  = document.all("hdnLinesPerPage").value  
				oArg.bottomMargin = document.all("hdnBottomMargin").value ;				
				oArg.RightMargin = document.all("hdnRightMargin").value ;
				oArg.formFeed = document.all("hdnFormFeed").value  ;	
				oArg.DisplayType= document.all("DisplayType").value;							
				if (document.all("hdnPrintedStny").checked)
					oArg.printedStationary   =  "Y";
				else 
					oArg.printedStationary   =  "N";
				///oArg.printedStationaryMax = 'N' ;
				oArg.topMarginMax  = 10;
				oArg.leftMarginMax = 10;			
				
				oArg.colPerLineMin = 85; 
				oArg.linesPerPageMin = 70 ;				
				///oArg.printedStationaryMax = 'N' ;
				oArg.topMarginMin  = 0;
				oArg.leftMarginMin = 0;							
				var oRetValue = window.showModalDialog("../core/POP_RPT_Config.aspx",oArg,"dialogWidth:400px;dialogHeight:300px");
				SetReportConfig(oRetValue); 
				document.all("DisplayType").value=oRetValue.DisplayType;
							  								
		}
		
		function ClearFilter()
		{
			document.all("txtLocationId").value ="";
			document.all("txtBranch").value ="";
			document.all("txtClientId").value=""; 
			document.all("txtsearchFromSlip").value=""; 
			document.all("txtSearchSeries").value=""; 
			document.all("txtSearchToSlip").value=""; 
			document.all("txtUserId").value=""; 
			document.all("txtAuthoBy").value=""; 
			document.all("txtFromDate").value="dd/mm/yyyy"; 
			document.all("txtToDate").value="dd/mm/yyyy";
			document.all("ddlInstType").selectedIndex= 0; 
			document.all("chkText").checked=true;
			EnableDisable();
		}

		function Body_Onload()
		{		
				var businessdate = window.parent.parent.frames("Header").document.all('lblCDSLBusinessDate').innerText;
				
				var CdslDpId = window.parent.parent.frames("Header").document.all('lblCDSLDpId').innerText;
				
				document.all("txtFromClientDPID").value = CdslDpId;
				document.all("hdnDPID").value = CdslDpId;
				
				if(document.all("txtFromDate").value == "dd/mm/yyyy")
				document.all("txtFromDate").value = businessdate ;
				if(document.all("txtToDate").value == "dd/mm/yyyy")
				document.all("txtToDate").value =businessdate ;
				EnableDisable();
		}
		
		function EnableDisable()
		{
		
			if(document.all("chkText").checked)
			{
			
				//document.all("chkTextFile").disabled =false;
				document.all("cmdConfig").disabled =false;
				document.all("chkCSVOutput").checked=false;
				document.all("chkText").checked=true;
			}
			else
			{
			
				document.all("chkText").checked=false;
				document.all("chkCSVOutput").checked=true;
				document.all("cmdConfig").disabled=true;
			}
		}
		
		function EnableTextFile()
		{
		
			//document.all("chkCSVOutput").checked=false;
			//document.all("cmdConfig").disabled=false;
			if(document.all("chkText").checked)
			{
			document.all("chkCSVOutput").checked=false;
			document.all("cmdConfig").disabled=false;
			}
			else
			{
			document.all("chkCSVOutput").checked=true;
			document.all("cmdConfig").disabled=true;
			}
		}
		
		function EnableCSVFile()
		{
			//alert(12);
			//document.all("chkTextFile").checked=false;
			//document.all("cmdConfig").disabled=true;
			if(document.all("chkCSVOutput").checked)
			{
			document.all("chkText").checked=false;
			document.all("cmdConfig").disabled=true;
			}
			else
			{
			document.all("chkText").checked=true;
			document.all("cmdConfig").disabled=false;
			}
		}
		
		function Addzero()
		{
			addZerosToLeft(document.all("txtClientId"));
		}
		
		function addhandlers(f)
		{  
			for(var i = 0; i < f.length; i++)
			{
				var e = f[i];      
				if (e.name == "txtFromDate"
						|| e.name == "txtToDate" 
						) 
				{   
					e.onkeydown = new Function("date_onkeydown();");
				}
				if(e.name == "txtSearchSeries"
					|| e.name == "txtUserId"
					|| e.name == "txtAuthoBy")
				{
				e.onkeypress = new Function ("eventHandler('FILTER')") ;	
				} 
				if(e.name == "txtClientId" 
					|| e.name == "txtsearchFromSlip"
					|| e.name == "txtSearchToSlip"
					|| e.name == "txtLocationId"
					|| e.name == "txtBranch"
					)
				{
				e.onkeypress = new Function ("eventHandler('NUMBER')") ;	
				}
			}
			return true;
		}

 		function submitMe()
			{
			
				var retVal = false;
				var sFromDate = document.all("txtFromDate").value;
				var sToDate = document.all("txtToDate").value;
				
				var sClientId= document.all("txtClientId").value;
				
				if(sFromDate == "dd/mm/yyyy" || sFromDate == "dd/mm/yyyy") 
				{
					retVal=false;
					alert("Invalid Date Filters");
					return(retVal);
				}
				else
				{				
				retVal = isDate(sFromDate,"dd/MM/yyyy") 
					&& isDate(sToDate,"dd/MM/yyyy");
				}	
					
				if(!retVal) 
				{
					alert("Enter valid date range")
					return false;
				}
				if(retVal) 
				{
				    var retValCompare = compareDates(sFromDate,sToDate);
					if(!retValCompare)
					{
					alert("Error, From Date is greater than To Date.");
					return(retValCompare);
					}
					//var DateDiff;
					//DateDiff=getDateDiff(sFromDate,sToDate);  
					//if((sClientId=="")&&(DateDiff > 7)) 
					//{
					//alert("Date difference can not be greater than 7 days, when Client Id is not Entered.");
					//return(false);
					//}
					return(true);
					
				}
				
				return(retVal);
			}
			
			function cmdSearchSourceClient_Onclick()
		{
			var retVal; 
			retVal = window.showModalDialog("FrameBOClientHelpList.htm"); 
			if(retVal == null)
			{
				return;
			}	
			document.all("txtClientId").value=retVal.ClientId.substring(8,16);
		}
			
			function cmdSearchUsers_onclick(sFieldName)
			{
				var retVal;
				retVal = window.showModalDialog("../Core/frameUserList.htm"); 
				
				if(retVal == null)
					return;
				
				document.all(sFieldName).value=retVal.UserId;
			}


		</script>
	</HEAD>
	<body language="javascript" onload="InitializeMenuArea();addhandlers(document.all);Body_Onload()">
		<DIV style="POSITION: absolute; WIDTH: 95%; VISIBILITY: visible; TOP: 5px; LEFT: 50px">
			<form id="FRM_RPT_INV_ClientSlips" method="post" target="rptFrm" runat="server">
				<table>
					<TR>
						<TD><asp:label id="lblTitle" runat="server" CssClass="pagetitle" Width="264px" BackColor="Transparent">Client Slip Books</asp:label></TD>
					</TR>
					<TR>
						<TD><asp:label id="lblMessage" runat="server" CssClass="LabelError" Width="131px"></asp:label></TD>
					</TR>
				</table>
				<TABLE id="pnlLocationInfo" style="BORDER-BOTTOM: lightsteelblue 1px solid; BORDER-LEFT: lightsteelblue 1px solid; HEIGHT: 1px; BORDER-TOP: lightsteelblue 1px solid; BORDER-RIGHT: lightsteelblue 1px solid"
					cellSpacing="1" cellPadding="1" width="100%" runat="server">
					<TR>
						<TD align="left">Inst Code</TD>
						<TD align="left" colSpan="3"><SELECT id="ddlInstType" style="WIDTH: 145px" name="ddlInstType" runat="server"></SELECT><INPUT id="hdnUserId" style="WIDTH: 12px; HEIGHT: 19px" type="hidden" size="1" name="Hidden1"
								runat="server"></TD>
					</TR>
					<TR>
						<TD align="left">Slip&nbsp;Series</TD>
						<TD align="left" colSpan="3"><INPUT class="InputText" id="txtSearchSeries" style="WIDTH: 71px; HEIGHT: 20px" maxLength="8"
								size="6" name="txtSearchSeries" runat="server">&nbsp;Slip No. From&nbsp;<INPUT class="InputText" id="txtsearchFromSlip" style="WIDTH: 110px; HEIGHT: 20px" maxLength="16"
								onchange="CopyTo(this.value,'txtSearchToSlip');" size="12" name="txtsearchFromSlip" runat="server">&nbsp;To
							<INPUT class="InputText" id="txtSearchToSlip" style="WIDTH: 110px; HEIGHT: 20px" maxLength="16"
								size="12" name="txtSearchToSlip" runat="server"></TD>
					</TR>
					<TR>
						<TD>Client ID&nbsp;&nbsp;</TD>
						<TD colSpan="2"><INPUT class="inputtext" id="txtFromClientDPID" style="WIDTH: 63px; HEIGHT: 20px" readOnly
								maxLength="16" size="5" name="txtFromDPID" runat="server" disabled>&nbsp;
							<asp:textbox id="txtClientId" runat="server" Width="124px" CssClass="inputtext" MaxLength="8"
								Height="20px"></asp:textbox>&nbsp;<BUTTON class="InputButton" id="cmdSearchClients" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchSourceClient_Onclick();"
								name="cmdSearchClients">...</BUTTON>&nbsp;&nbsp;&nbsp;&nbsp;
							<asp:checkbox id="chkMode" runat="server" Width="140px" Height="20px" Font-Size="XX-Small" Font-Names="Times New Roman"
								Text="Unreleased Books Only"></asp:checkbox></TD>
                        <td align="left">
                             <asp:checkbox id="chkAddressConfirmation" runat="server" Height="20px" Text="Show Records With Warning Message Only"
								Font-Names="Times New Roman" Font-Size="XX-Small"></asp:checkbox>
                        </td>
					</TR>
					<TR>
						<TD>Location</TD>
						<TD colSpan="3"><INPUT class="InputText" id="txtLocationId" style="WIDTH: 123px; HEIGHT: 20px" maxLength="6"
								size="15" name="txtLocationId" runat="server">&nbsp;<BUTTON class="InputButton" id="cmdSearchLocations" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchLocations_onclick();"
								name="cmdSaveBtn" runat="server">...</BUTTON><INPUT id="hdnDPID" style="WIDTH: 12px; HEIGHT: 19px" type="hidden" size="1" name="hdnDPID"
								runat="server">&nbsp;&nbsp;&nbsp;&nbsp; Branch&nbsp;&nbsp;&nbsp;&nbsp; <INPUT class="InputText" id="txtBranch" style="WIDTH: 123px; HEIGHT: 20px" maxLength="6"
								size="15" name="txtLocationId" runat="server">&nbsp;<BUTTON class="InputButton" id="cmdSearchBranches" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchBranch_onclick();"
								name="cmdSaveBtn" runat="server">...</BUTTON></TD>
					</TR>
					<TR>
						<TD>Issued By</TD>
						<TD colSpan="3">
							<INPUT class="InputText" id="txtUserId" style="WIDTH: 123px; HEIGHT: 20px" maxLength="8"
								size="15" name="txtUserId" runat="server">&nbsp;<BUTTON class="InputButton" id="txtSearchUser" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchUsers_onclick('txtUserId');"
								name="cmdSaveBtn" runat="server">...</BUTTON>&nbsp;&nbsp;&nbsp;&nbsp; Auth 
							By&nbsp;&nbsp;&nbsp; <INPUT class="InputText" id="txtAuthoBy" style="WIDTH: 123px; HEIGHT: 20px" maxLength="8"
								size="15" name="txtAuthoBy" runat="server">&nbsp;<BUTTON class="InputButton" id="cmdSearchAuthoBy" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchUsers_onclick('txtAuthoBy');"
								name="cmdSearchAuthoBy" runat="server">...</BUTTON></TD>
					</TR>
					<TR>
						<TD>Date From
						</TD>
						<TD colSpan="3"><INPUT class="InputText" id="txtFromDate" style="WIDTH: 80px; HEIGHT: 20px" maxLength="10"
								size="8" value="dd/mm/yyyy" name="txtFromDate" runat="server"><font color="red">*</font>
							To <INPUT class="InputText" id="txtToDate" style="WIDTH: 81px; HEIGHT: 20px" maxLength="10"
								size="8" value="dd/mm/yyyy" name="txtToDate" runat="server"><font color="red">*</font></TD>
					</TR>
					<TR>
						<TD align="left">DPM Export Status</TD>
						<TD align="left" colSpan="3">
							<SELECT style="Z-INDEX: 0; WIDTH: 145px" id="ddlStatus" name="ddlStatus" runat="server">
								<OPTION selected value="0">All</OPTION>
								<OPTION value="1002">Not Exported to DPM</OPTION>
								<OPTION value="1004">Exported to DPM</OPTION>
								<OPTION value="1007">Captured at DPM</OPTION>
								<OPTION value="1006">Rejected at DPM</OPTION>
							</SELECT></TD>
					</TR>
					<TR>
						<TD colSpan="4" align="right"><INPUT id="ExportType" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="PDF" name="ExportType" runat="server"><INPUT id="hdnLeftMargin" style="WIDTH: 14px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnLeftMargin" runat="server"> <INPUT id="hdnLinesPerPage" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="75" name="hdnLinesPerPage" runat="server"> <INPUT id="hdnPrintedStny" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="N" name="hdnPrintedStny" runat="server"> <INPUT id="hdnCharsPerRow" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="114" name="hdnCharsPerRow" runat="server"> <INPUT id="hdnTopMargin" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="2" name="hdnTopMargin" runat="server"> <INPUT id="hdnBottomMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnBottomMargin" runat="server"> <INPUT id="hdnRightMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnRightMargin" runat="server"> <INPUT id="hdnFormFeed" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="Y" name="hdnFormFeed" runat="server"><INPUT id="DisplayType" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								name="DisplayType" runat="server" value="VIEW">&nbsp;&nbsp;&nbsp; <INPUT id="chkText" onclick="EnableTextFile();" type="checkbox" CHECKED name="chkText"
								runat="server">Text File <INPUT id="chkCSVOutput" onclick="EnableCSVFile();" type="checkbox" name="chkCSVOutput"
								runat="server">CSV File
							<asp:button id="cmdView" accessKey="V" runat="server" CssClass="inputbutton" Width="80px" Text="View Report"
								Height="20px"></asp:button>&nbsp;<INPUT class="inputButton" id="cmdConfig" style="WIDTH: 80px; HEIGHT: 20px" accessKey="F"
								onclick="configOnclick()" type="button" value="Configure" name="cmdConfig">&nbsp;<INPUT class="inputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="C"
								onclick="ClearFilter()" type="button" value="Clear" name="cmdClear"><INPUT id="hdnSessionUserId" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="hdnSessionUserId"
								runat="server"></TD>
					</TR>
				</TABLE>
			</form>
		</DIV>
		&nbsp;&nbsp; <IFRAME style="WIDTH: 300px; DISPLAY: none; HEIGHT: 10px" name="rptFrm">
		</IFRAME>
	</body>
</HTML>
