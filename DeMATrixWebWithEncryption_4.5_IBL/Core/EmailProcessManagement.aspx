<%@ Page language="c#" Codebehind="EmailProcessManagement.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.Core.EmailProcessManagement" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>Email Process Management</title>
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<SCRIPT language="Javascript" src="scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<SCRIPT language="Javascript">
				
		function ValidateQueryId()
		{				
			if((event.keyCode >= 48 && event.keyCode <= 57))
			{} 
			else
			{
				event.keyCode = 0; 
			}
		}
		// Clear Form	
		function ClearFilters()
		{			
			document.all("txtQueryDatefrom").value = "dd/mm/yyyy";				
			document.all("txtQueryDateTo").value = "dd/mm/yyyy";
			document.all("txtQueryIdFrom").value = "";				
			document.all("txtQueryIdTo").value	 = "";
			document.all("cmbGroups").selectedIndex = 0;
			document.all("cmbPriority").selectedIndex = 0;
			document.all("cmbStatus").selectedIndex = 0;
			document.all("tblGrid").style.display = "none";
			mask();
		}
		function ClearPopControls()
		{
			document.all("txtQueryIdP").value = "";
			document.all("txtGroupName").value = "";
			document.all("txtQueryDate").value = "";
			document.all("txtQueryTime").value = "";
			document.all("txtRescheduleDateFrom").value = "dd/mm/yyyy";
			document.all("txtRescheduleDateTo").value = "dd/mm/yyyy";
			document.all("txtRescheduleTimeFrom").value = "";
			document.all("txtRescheduleTimeTo").value = "";
			document.all("txtRemark").value = "";
			document.all("hdnQueryId").value = "";
		}
		function ValidateDates()
			{
				
				var dt1 = document.all("txtQueryDatefrom").value;				
				var dt2 = document.all("txtQueryDateTo").value;
				
				
				if((dt1 != 'dd/mm/yyyy') && (dt2 == 'dd/mm/yyyy'))
				{
					alert("Invalid To Query Date");
					return false;
				}
				
				if((dt1 == 'dd/mm/yyyy') && (dt2 != 'dd/mm/yyyy'))
				{
					alert("Invalid From Query Date");
					return false;
				}
				
				if(!ValidateDate(dt1))
				{
					alert("Invalid To Query Date");
					return false;
				}
				
				if(!ValidateDate(dt2))
				{
					alert("Invalid From Query Date");
					return false;
				}
				
				if((dt1 != 'dd/mm/yyyy') && (dt2 != 'dd/mm/yyyy'))
				{
					if(!compareDates(dt1,dt2))
					{
						alert("To Query Date must be greater than From Query Date");
						return false;
					}
				}
			}
			function ValidateTime()
			{								
				if((event.keyCode >= 48 && event.keyCode <= 57) || event.keyCode ==58)
				{
				
				} 
				else
				{
					event.keyCode = 0; 
				}
			}
		/// Close Pop Window
			function Cancel_OnClick()
			{
				document.all("divPOPup").style.display = "none";
				ClearPopControls();
			}
		/// Save On Click
			function Save_OnClick()
			{
				if(document.all("hdnOpMode").value == "AR" || document.all("hdnOpMode").value == "R")
				{
					var dtDate1 = document.all("txtRescheduleDateFrom").value;				
					var dtDate2 = document.all("txtRescheduleDateTo").value;
					
					if((dtDate1 != 'dd/mm/yyyy') && (dtDate2 == 'dd/mm/yyyy'))
					{
						alert("Invalid To Reschedule Date");
						return false;
					}
					
					if((dtDate1 == 'dd/mm/yyyy') && (dtDate2 != 'dd/mm/yyyy'))
					{
						alert("Invalid From Reschedule Date");
						return false;
					}
					
					if(!ValidateDate(dtDate1))
					{
						alert("Invalid To Reschedule Date");
						return false;
					}
					
					if(!ValidateDate(dtDate2))
					{
						alert("Invalid From Reschedule Date");
						return false;
					}
					
					if((dtDate1 != 'dd/mm/yyyy') && (dtDate2 != 'dd/mm/yyyy'))
					{
						if(!compareDates(dtDate1,dtDate2))
						{
							alert("To Reschedule Date must be greater than From Reschedule Date");
							return false;
						}
					}						
				}
				
				// Valdiate Time
				if(document.all("txtRescheduleTimeFrom").value != "")
				{
					var RescheduleTimeForm = document.all("txtRescheduleTimeFrom").value;
					var TimeFrom = RescheduleTimeForm.split(":");
					var hours	 = TimeFrom[0];
					var min		 = TimeFrom[1];
					var sec		 = TimeFrom[2];
					
					if(hours > 23 || min > 59 || sec > 59)
					{
						alert("Invalid Schedule from Time");
						return false;
					}
				}
				if(document.all("txtRescheduleTimeTo").value != "")
				{
					var RescheduleTimeTo = document.all("txtRescheduleTimeTo").value;
					var TimeTo	 = RescheduleTimeTo.split(":");
					var hoursTo	 = TimeTo[0];
					var minTo	 = TimeTo[1];
					var secTo	 = TimeTo[2];
				
					if(hoursTo > 23 || minTo > 59 || secTo > 59)
					{
						alert("Invalid Schedule to Time");
						return false;
					}
				}
								
				if(document.all("txtRemark").value == "")
				{
					alert("Enter Remark details.");
					return false;
				}	
				return true;		
			}
			function ValidateForm()
			{				
				if(document.all("hdnQueryId").value == "")
				{
					alert("Select Record to process.");
					return false;
				}
				else
				{
					return true;
				}
			}
			
			function Process_OnClick(strMode)
			{							
				document.all("hdnOpMode").value = strMode;				
				
				if(ValidateForm())
				{								
					document.all("divPopup").style.display = "inline";
					
					if(strMode == "A")
					{
						document.all("trRescheduleDtls").style.display = "none";
						document.all("trRescheduleDtlsTo").style.display = "none";						
						document.all("divHeading").innerHTML = "<b>Abort Emails</b>";
					}
					else if(strMode == "AR")
					{
						document.all("trRescheduleDtls").style.display = "inline";
						document.all("trRescheduleDtlsTo").style.display = "inline";
						document.all("divHeading").innerHTML = "<b>Abort and Reschedule Emails</b>";
					}
					else if(strMode == "R")
					{
						document.all("trRescheduleDtls").style.display = "inline";
						document.all("trRescheduleDtlsTo").style.display = "inline";
						document.all("divHeading").innerHTML = "<b>Reschedule Emails</b>";
					}
				}
				else
				{
					document.all("divPopup").style.display = "none";
					return false;
				}
			}
			
			function BodyOnload()
			{								
				document.all("divPopup").style.display = "none";
			}
			
		</SCRIPT>
	</HEAD>
	<body onload="InitializeMenuArea(); return BodyOnload();">
		<DIV style="Z-INDEX: 1; LEFT: 50px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 0px">
			<form id="EmailProcessManagement" method="post" runat="server">
				<TABLE id="Table2" cellSpacing="0" cellPadding="0" width="100%" border="0">
					<TR>
						<TD style="HEIGHT: 24px">&nbsp;<asp:label id="lblTitle" runat="server" CssClass="pagetitle">Email Process Manager</asp:label></TD>
					</TR>
					<TR>
						<TD><asp:label id="lblMessage" runat="server" Width="80%" ForeColor="Red">Label</asp:label></TD>
					</TR>
					<TR>
						<TD>
							<TABLE id="Table1" style="BORDER-RIGHT: black 1px solid; BORDER-TOP: black 1px solid; BORDER-LEFT: black 1px solid; WIDTH: 70%; BORDER-BOTTOM: black 1px solid; HEIGHT: 62px"
								cellSpacing="1" cellPadding="1" width="597" border="0">
								<TR>
									<TD>Query&nbsp;Id From</TD>
									<TD><INPUT class="inputtext" id="txtQueryIdFrom" onkeypress="return ValidateQueryId();" style="WIDTH: 80px; HEIGHT: 20px" type="text"
											maxLength="8" size="11" name="txtQueryIdFrom" runat="server">&nbsp;To <INPUT class="inputtext" id="txtQueryIdTo"  onkeypress="return ValidateQueryId();" style="WIDTH: 80px; HEIGHT: 20px" type="text"
											maxLength="8" size="11" name="txtQueryIdTo" runat="server"></TD>
									<TD>Group Name</TD>
									<TD><SELECT id="cmbGroups" style="WIDTH: 120px" name="cmbGroups" runat="server"></SELECT></TD>
								</TR>
								<TR>
									<TD>Schedule Priority</TD>
									<TD><SELECT id="cmbPriority" style="WIDTH: 120px" name="cmbPriority" runat="server">
											<OPTION value="All" selected>All</OPTION>
											<OPTION value="1">Normal</OPTION>
											<OPTION value="2">Low</OPTION>
											<OPTION value="3">High</OPTION>
										</SELECT></TD>
									<TD>Status</TD>
									<TD><SELECT id="cmbStatus" style="WIDTH: 120px" name="cmbStatus" runat="server">
											<OPTION value="All" selected>All</OPTION>
											<OPTION value="I">InProgress</OPTION>
											<OPTION value="P">Partialy Completed</OPTION>
											<OPTION value="C">Completed</OPTION>
											<OPTION value="E">Error</OPTION>
										</SELECT></TD>
								</TR>
								<TR>
									<TD>Query&nbsp;Date From
									</TD>
									<TD><INPUT class="inputtext" id="txtQueryDatefrom" onkeydown="date_onkeydown();" style="WIDTH: 80px; HEIGHT: 20px"
											type="text" maxLength="10" size="8" value="dd/mm/yyyy" name="txtQueryDatefrom" runat="server">&nbsp;To<INPUT class="inputtext" id="txtQueryDateTo" onkeydown="date_onkeydown();" style="WIDTH: 78px; HEIGHT: 20px"
											type="text" maxLength="10" size="7" value="dd/mm/yyyy" name="txtQueryDateTo" runat="server"></TD>
									<TD>&nbsp;</TD>
									<TD></TD>
								</TR>
								<TR>
									<TD></TD>
									<TD><INPUT id="hdnQueryId" style="WIDTH: 20px; HEIGHT: 20px" type="hidden" size="1" name="hdnQueryId"
											runat="server"><INPUT id="hdnGenId" style="WIDTH: 20px; HEIGHT: 20px" type="hidden" size="1" name="hdnGenId"
											runat="server"><INPUT id="hdnStatusAsOn" style="WIDTH: 20px; HEIGHT: 20px" type="hidden" size="1" name="hdnStatusAsOn"
											runat="server"><INPUT id="hdnStatus" style="WIDTH: 20px; HEIGHT: 20px" type="hidden" size="1" name="hdnStatus"
											runat="server"><INPUT id="hdnOpMode" style="WIDTH: 20px; HEIGHT: 20px" type="hidden" size="1" name="hdnOpMode"
											runat="server"><INPUT id="hdnLastPage" style="WIDTH: 20px; HEIGHT: 20px" type="hidden" size="1" name="hdnLastPage"
											runat="server"><INPUT class="inputText" id="hdnCurrentpg" style="WIDTH: 16px; HEIGHT: 17px" type="hidden"
											size="1" value="1" name="hdnCurrentpg" runat="server"></TD>
									<TD></TD>
									<TD><INPUT class="inputbutton" id="cmdSearch" style="WIDTH: 80px; HEIGHT: 20px" accessKey="s"
											onclick="return ValidateDates();" type="submit" value="Search" name="cmdView" runat="server">&nbsp;
										<INPUT class="inputbutton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" onclick="ClearFilters();"
											type="button" value="Clear" name="cmdClear" runat="server"></TD>
								</TR>
							</TABLE>
						</TD>
					</TR>
					<tr>
						<td colSpan="4">
							<table id="tblGrid" runat="server">
								<TR>
									<TD style="WIDTH: 707px; HEIGHT: 6px"></TD>
								</TR>
								<TR>
									<TD style="WIDTH: 707px"><asp:button id="cmdFirst" runat="server" CssClass="inputbutton" Width="20px" Height="20px" Text="<<"></asp:button>&nbsp;<asp:button id="cmdPrev" runat="server" CssClass="inputbutton" Width="20px" Height="20px" Text="<"></asp:button>&nbsp;&nbsp;Page
										<asp:label id="currentpg" runat="server" Width="16px">1</asp:label>&nbsp;&nbsp;of&nbsp;
										<asp:label id="TotalPg" runat="server" Width="19px">1</asp:label>&nbsp;
										<asp:button id="cmdNext" runat="server" CssClass="inputbutton" Width="20px" Height="20px" Text=">"></asp:button>&nbsp;<asp:button id="cmdLast" runat="server" CssClass="inputbutton" Width="20px" Height="20px" Text=">>"></asp:button>&nbsp;
										<asp:label id="lblTotalRecords" runat="server" Width="139px"></asp:label></TD>
								</TR>
								<TR>
									<TD vAlign="middle" align="right" width="100%">
										<DIV id="xmldiv" style="OVERFLOW: auto; WIDTH: 100%; HEIGHT: 100%" align="left"><asp:xml id="xmlEmailProcessDtls" runat="server" TransformSource="css/EmailProcessDetails.xslt"></asp:xml></DIV>
									</TD>
								</TR>
								<TR align="right">
									<TD align="right"><INPUT class="inputbutton" id="cmdAbort" style="WIDTH: 80px; HEIGHT: 20px" accessKey="p"
											onclick="return Process_OnClick('A');" type="button" value="Abort" name="cmdAbort" runat="server">&nbsp;
										<INPUT class="inputbutton" id="cmdAbortReschedule" style="WIDTH: 115px; HEIGHT: 20px" accessKey="p"
											onclick="return Process_OnClick('AR');" type="button" value="Abort &amp; Reschedule"
											name="cmdAbortReschedule" runat="server"> <INPUT class="inputbutton" id="cmdReschedule" style="WIDTH: 80px; HEIGHT: 20px" accessKey="p"
											onclick="return Process_OnClick('R');" type="button" value="Reschedule" name="cmdReschedule" runat="server">
									</TD>
								</TR>
							</table>
						</td>
					</tr>
				</TABLE>
				<div id="divPopup" style="BORDER-RIGHT: black 1px solid; BORDER-TOP: black 1px solid; BORDER-LEFT: black 1px solid; WIDTH: 50%; BORDER-BOTTOM: black 1px solid; HEIGHT: 200px; BACKGROUND-COLOR: white"
					align="center" runat="server">
					<table width="100%">
						<tr>
							<td style="BORDER-BOTTOM: black 1px solid" align="center" colSpan="4">
							<div id="divHeading" runat="server" >
								<b>Email Schedule Details</b>
							</div>
							</td>
						</tr>
						<tr>
							<td height="20"></td>
						</tr>
						<tr>
							<td>Query Id</td>
							<td align="left"><INPUT class="inputtext" id="txtQueryIdP" style="WIDTH: 80px; HEIGHT: 20px" readOnly type="text"
									maxLength="8" size="11" onkeypress="return ValidateQueryId();" name="txtQueryIdP" runat="server">
							</td>
							<td>Group Name</td>
							<td align="left"><INPUT class="inputtext" id="txtGroupName" style="WIDTH: 80px; HEIGHT: 20px" readOnly type="text"
									maxLength="8" size="11" name="txtGroupName" runat="server">
							</td>
						</tr>
						<tr>
							<td>Query Date Time</td>
							<td align="left" colSpan="3"><INPUT class="inputtext" id="txtQueryDate" style="WIDTH: 80px; HEIGHT: 20px" readOnly type="text"
									maxLength="8" size="11" name="txtQueryDate" runat="server"> <INPUT class="inputtext" id="txtQueryTime" style="WIDTH: 80px; HEIGHT: 20px" readOnly type="text"
									maxLength="10" size="11" name="txtQueryTime" runat="server">
							</td>
						</tr>
						<tr id="trRescheduleDtls" runat="server">
							<td>Reschedule From Date Time</td>
							<td align="left" colSpan="3"><INPUT class="inputtext" id="txtRescheduleDateFrom" onkeydown="date_onkeydown();" style="WIDTH: 80px; HEIGHT: 20px"
									type="text" maxLength="10" size="11" value="dd/mm/yyyy" name="txtRescheduleDateFrom" runat="server">
								<INPUT class="inputtext" id="txtRescheduleTimeFrom" style="WIDTH: 80px; HEIGHT: 20px" type="text"
									maxLength="8" onkeypress="return  ValidateTime();" size="11" name="txtRescheduleTimeFrom" runat="server"> (hh:mm:ss)
							</td>
						</tr>
						<TR id="trRescheduleDtlsTo" runat="server">
							<TD>Reschedule To Date Time</TD>
							<TD align="left" colSpan="3"><INPUT class="inputtext" id="txtRescheduleDateTo" onkeydown="date_onkeydown();" style="WIDTH: 80px; HEIGHT: 20px"
									type="text" maxLength="10" size="11" value="dd/mm/yyyy" name="txtRescheduleDateTo" runat="server">
								<INPUT class="inputtext" id="txtRescheduleTimeTo" style="WIDTH: 80px; HEIGHT: 20px" type="text"
									maxLength="8" onkeypress="return  ValidateTime();" size="11" name="txtRescheduleTimeTo" runat="server"> (hh:mm:ss)
							</TD>
						</TR>
						<tr>
							<td>Remark</td>
							<td align="left" colSpan="3"><INPUT class="inputtext" id="txtRemark" style="WIDTH: 270px; HEIGHT: 20px" type="text"
									maxLength="255" size="11" name="txtRemark" runat="server">
							</td>
						</tr>
						<tr>
						</tr>
						<tr>
							<td></td>
							<td align="left" colSpan="3" height="30"><INPUT class="inputbutton" id="cmdSave" style="WIDTH: 80px; HEIGHT: 20px" accessKey="s"
									onclick="return Save_OnClick();" type="submit" value="Save" name="cmdSave" runat="server">
								<INPUT class="inputbutton" id="cmdCancel" style="WIDTH: 80px; HEIGHT: 20px" accessKey="c"
									onclick="return Cancel_OnClick();" type="button" value="Cancel" name="cmdCancel" runat="server">
							</td>
						</tr>
					</table>
				</div>
			</form>
			<!--<div id="divPopup" align="center" style="height:100px; width=100%; BORDER-RIGHT: steelblue thin solid; BORDER-TOP: steelblue thin solid; BORDER-LEFT: steelblue thin solid; BORDER-BOTTOM: steelblue thin solid; BACKGROUND-COLOR: aliceblue" >
				<div style="Z-INDEX: 3; LEFT:5px; RIGHT:5px; BORDER-RIGHT:black this solid; BOTTOM:5px; VISIBILITY: visible; WIDTH: 95%; TOP: 5px">
					Query Process Details: 
				</div>
			</div>--></DIV>
	</body>
</HTML>
