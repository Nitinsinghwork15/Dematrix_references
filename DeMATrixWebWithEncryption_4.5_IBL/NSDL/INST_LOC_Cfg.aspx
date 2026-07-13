<%@ Page language="c#" Codebehind="INST_LOC_Cfg.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.INST_LOC_Cfg" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>INST_LOC_Cfg</title>
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<script>
		
		function cmdChange_Click()
		{
			var sErrors ="";
			
			if(document.all("txtInCrMinutes").value=="")
			{
				sErrors = sErrors + "<li>Invalid Input,Changed Time in Minutes is Mandatory";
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
		function body_onload()
		{
		 
		var TabNo = document.all("hdnTabNo").value;
		fnTabClick(TabNo);
		}
		function fnTabClick(TabNo)
		{
			document.all("Td1").className="clsTab";
			document.all("Td2").className="clsTab";
			document.all("hdnTabNo").value = TabNo;
			if(TabNo == 1)
			{
			document.all("pnlDeadlineDays").style.display="inline";
			document.all("pnlIssueMode").style.display="none";
			document.all("Td1").className="clsTabSelected1";
			}
			if(TabNo == 2)
			{
			document.all("pnlDeadlineDays").style.display="none";
			document.all("pnlIssueMode").style.display="inline";
			document.all("Td2").className="clsTabSelected1";
			}
		}
	function cmdSaveLeadTimeDtls_onclick()
	{
	
	var MaxDays;
	var LeadHrs;
	var LeadMins;
	var LateHrs;
	var LateMins;
	var NormMin;
	var SplMin;
	var sErrors ="";
	
	LeadHrs = document.all("txtLeadHrs").value;
	LeadMins = document.all("txtLeadMins").value;
	NormMin= document.all("txtNormMin").value;
	SplMin = document.all("txtSplMin").value;

	LateHrs = document.all("txtLateHrs").value;
	LateMins = document.all("txtLateMin").value;
	
	if(LateHrs=="" && LateMins=="" )
		sErrors = sErrors + "<li>Invalid Input,Late Instruction Time Is Mandatory";
		
	if(LeadHrs=="" && NormMin=="" )
		sErrors = sErrors + "<li>Invalid Input,Normal Time Is Mandatory";
	
	if(LeadMins=="" && SplMin=="" )
		sErrors = sErrors + "<li>Invalid Input,Special Time Is Mandatory";
		
	if(LateHrs!="" && LateMins=="" )
		sErrors = sErrors + "<li>Invalid Input,Enter Late Instruction Min";
		
	if(LeadHrs!="" && NormMin=="" )
		sErrors = sErrors + "<li>Invalid Input,Enter Normal Time Is Min";
		
	if(LeadMins!="" && SplMin=="" )
		sErrors = sErrors + "<li>Invalid Input,Enter Special Time Min";
	
	if((LateMins * 1) > 59)  
		sErrors = sErrors + "<li>Invalid Input, Late Minutes must between 0 and 59";
	
	if((NormMin * 1) > 59)  
		sErrors = sErrors + "<li>Invalid Input, Normal Minutes must between 0 and 59";
	
	if((SplMin * 1) > 59)  
		sErrors = sErrors + "<li>Invalid Input, Special Minutes must between 0 and 59";
			
			
	if((LeadMins * 1) > 23)  
		sErrors = sErrors + "<li>Invalid Input, Special Hours must between 0 and 23";
	
	if((LeadHrs * 1) > 23)  
		sErrors = sErrors + "<li>Invalid Input, Normal Hours must between 0 and 23";
		
    if((LateHrs * 1) > 23)  
		sErrors = sErrors + "<li>Invalid Input, Late Hours must between 0 and 23";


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
		
	function cmdSearchLocations_onclick() 
	{
	var sUserId; 
	sUserId = document.all("hdnSessionUserId").value; 
	var retVal;
	retVal = 
	window.showModalDialog("../Core/frameLocationHelpList.htm"); 
	if(retVal != null)
	{
	 document.all("txtLocationId").value=retVal.LocationId; 
	 document.all("txtLocationName").value=retVal.LocationName; 
	} 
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
		
	
	function ValidateLevelEntry()
	{
		var sErrors="";
		var DeadlineDays = trim(document.all("txtDeadlineDays").value);
		var MaxDays = trim(document.all("txtMaxDays").value);
		var LeadTimeHrs = trim(document.all("txtLeadTimeHrs").value);
		var LeadTimeMins = trim(document.all("txtLeadTimeMins").value);
		
		if(DeadlineDays > MaxDays)
		{
			sErrors = sErrors + "<LI>" + "Deadline Days can not be greater than Max Days.";
		}
		if(DeadlineDays.length == 0)
			sErrors = sErrors + "<LI>" + "Invalid Entry, Deadline Days";
			
		if(MaxDays.length == 0)
			sErrors = sErrors + "<LI>" + "Invalid Entry, Max. Exec. Days ";
			
		if(LeadTimeHrs.length == 0)
			sErrors = sErrors + "<LI>" + "Invalid Entry, Lead Time Hrs.";
		
		if(LeadTimeMins.length == 0)
			sErrors = sErrors + "<LI>" + "Invalid Autho, Lead Time Mins";
		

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
		
	function addhandlers(f)
	{
      for(var i = 0; i < f.length; i++){
         var e = f[i];      
        // numbers  
        
		       if (e.name == "txtLvlInstCode" ||
				 e.name == "txtLvlInstruction" ||
				 e.name == "txtDeadlineDays" ||
				 e.name == "txtLeadHrs" ||
				 e.name == "txtLeadMins"  ||
				 e.name == "txtNormMin" ||
				 e.name == "txtSplMin" ||
				 e.name == "txtLateHrs" ||
				 e.name == "txtLateMin"|| 
				 e.name == "txtLeadTimeHrs" ||
				 e.name == "txtLeadTimeMins"||
				 e.name == "txtMaxDays" ||
				 e.name == "txtInCrMinutes" 
				 
				 
        		)
        {        
			e.onkeypress = new Function ("eventHandler('NUMBER')") ;	
        }
        
        
	}
	 return true ;
}

		
		</script>
	</HEAD>
	<body onload="InitializeMenuArea();addhandlers(document.all);body_onload()">
		<DIV style="Z-INDEX: 1; LEFT: 50px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 5px">
			<form id="INST_LOC_Cfg" method="post" runat="server">
				<asp:label id="lblTitle" runat="server" CssClass="pageTitle" Font-Size="X-Small" Font-Bold="True"
					Height="20px" Width="413px">Location Instruction Configurations</asp:label><asp:label id="lblMessage" runat="server" Width="464px" ForeColor="Red"></asp:label><INPUT id="hdnTabNo" style="DISPLAY: none; WIDTH: 13px; HEIGHT: 19px" type="text" maxLength="2"
					size="1" value="1" runat="server">
				<TABLE width="100%" border="1" runat="server">
					<TR width="100%">
						<td width="100%" colSpan="2">
							<table width="100%">
								<tr class="clsTab" height="2">
									<td colSpan="2"></td>
								</tr>
								<tr>
									<!--<td id="Td1" class="clsTab">
										<b>Location Deadline&nbsp;Days &amp; <B>Lead Time</B> Configuration</b>
									</td>
									<td class="clsTab" id="Td2" style="CURSOR: hand" onclick="fnTabClick(2)" width="50%">basavraj</td>
									-->
									<!--<td id="Td2" class="clsTab"></td>-->
									<td class="clsTab" id="Td1" style="CURSOR: hand" onclick="fnTabClick(1)" width="50%"><b>Location 
											Deadline&nbsp;Days Cfg.</b>
									</td>
									<td class="clsTab" id="Td2" style="CURSOR: hand" onclick="fnTabClick(2)" width="50%"><b>Lead 
											Time&nbsp;Cfg.</b>
									</td>
								</tr>
							</table>
						</td>
					</TR>
					<tr height="10">
						<td colSpan="2"></td>
					</tr>
					<TR id="pnlDeadlineDays" height="280">
						<TD vAlign="top" align="left" width="70%">
							<TABLE id="Table5" cellSpacing="1" cellPadding="1" width="100%" border="1">
								<TR>
									<TD>Location Id : <INPUT class="InputText" id="txtLocationId" style="WIDTH: 114px; HEIGHT: 20px" maxLength="20"
											onchange="ClearDescription('txtLocationName')" size="13" name="txtLocationId" runat="server">&nbsp;<BUTTON class="InputButton" id="cmdSearchLocations" style="WIDTH: 21px; HEIGHT: 20px" accessKey="S"
											onclick="cmdSearchLocations_onclick();" name="cmdSaveBtn" type="button" runat="server">...</BUTTON>&nbsp;&nbsp;
										<INPUT class="InputText" id="txtLocationName" style="WIDTH: 177px; HEIGHT: 20px" maxLength="20"
											size="24" name="txtLocationId" runat="server">&nbsp;
										<asp:button id="cmdViewLevels" runat="server" CssClass="Inputbutton" Height="20px" Width="80px"
											Text="Search" CausesValidation="False" accessKey="E"></asp:button></TD>
								</TR>
								<TR>
									<TD><asp:xml id="XmlLocInstDeadLineDetails" runat="server" TransformSource="css/LocInstCfg.xslt"></asp:xml></TD>
								</TR>
							</TABLE>
						</TD>
						<TD vAlign="top" align="right">
							<TABLE id="Table3" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; WIDTH: 50%; BORDER-BOTTOM: 1px solid"
								cellSpacing="1" cellPadding="1" runat="server">
								<TR>
									<TD>Inst Code</TD>
									<TD><INPUT class="inputtext" id="txtLvlInstCode" style="WIDTH: 32px; HEIGHT: 20px" readOnly
											type="text" maxLength="6" size="1" name="Text1" runat="server"></TD>
								</TR>
								<TR>
									<TD>Location Id</TD>
									<TD><INPUT class="InputText" id="txtLocationId1" style="WIDTH: 135px; HEIGHT: 20px" readOnly
											maxLength="40" size="17" name="txtLocationId" runat="server"></TD>
								</TR>
								<TR>
									<TD>Location
									</TD>
									<TD><INPUT class="InputText" id="txtLocationName1" style="WIDTH: 135px; HEIGHT: 20px" readOnly
											maxLength="40" size="17" name="txtLocationName1" runat="server"></TD>
								</TR>
								<TR>
									<TD>Instruction</TD>
									<TD><INPUT class="inputtext" id="txtLvlInstruction" style="WIDTH: 135px; HEIGHT: 20px" readOnly
											type="text" maxLength="20" size="17" name="Text2" runat="server"></TD>
								</TR>
								<TR>
									<TD>Deadline Days</TD>
									<TD style="COLOR: red"><INPUT class="inputtext" id="txtDeadlineDays" style="WIDTH: 86px; HEIGHT: 20px" type="text"
											maxLength="8" size="9" name="Text3" runat="server">&nbsp;
										<asp:Label id="Label4" runat="server" Width="8px" ForeColor="OrangeRed">*</asp:Label></TD>
								</TR>
								<TR>
									<TD colSpan="2"><STRONG>Max. Execution Days Limit</STRONG></TD>
								</TR>
								<TR>
									<TD>Max. Days</TD>
									<TD><INPUT class="inputtext" id="txtMaxDays" style="WIDTH: 86px; HEIGHT: 20px" type="text"
											maxLength="4" size="9" name="txtMaxDays" runat="server">&nbsp;
										<asp:Label id="Label3" runat="server" Width="8px" ForeColor="OrangeRed">*</asp:Label></TD>
								</TR>
								<TR>
									<TD colSpan="2"><STRONG>Lead Time (In Minutes)</STRONG></TD>
								</TR>
								<TR>
									<TD>Entry</TD>
									<TD><INPUT class="inputtext" id="txtLeadTimeHrs" style="WIDTH: 86px; HEIGHT: 20px" type="text"
											maxLength="5" size="9" name="txtLeadTimeHrs" runat="server">&nbsp;
										<asp:Label id="Label2" runat="server" Width="8px" ForeColor="OrangeRed">*</asp:Label></TD>
								</TR>
								<TR>
									<TD>Autho</TD>
									<TD><INPUT class="inputtext" id="txtLeadTimeMins" style="WIDTH: 86px; HEIGHT: 20px" type="text"
											maxLength="5" size="9" name="txtLeadTimeMins" runat="server">&nbsp;
										<asp:Label id="Label1" runat="server" Width="8px" ForeColor="OrangeRed">*</asp:Label></TD>
								</TR>
								<TR>
									<TD>
										<INPUT id="hdnLastLevelModifiedOn" style="WIDTH: 18px; HEIGHT: 19px" type="hidden" size="1"
											name="Hidden1" runat="server"><INPUT id="hdnSessionUserId" style="WIDTH: 18px; HEIGHT: 19px" type="hidden" size="1" name="Hidden1"
											runat="server"></TD>
									<TD></TD>
								</TR>
								<TR>
									<TD align="right" colSpan="2">&nbsp; <INPUT class="inputbutton" id="cmdSaveLevel" style="WIDTH: 80px; HEIGHT: 20px" disabled
											onclick="return ValidateLevelEntry();" type="submit" value="Update" name="Submit1" runat="server" accessKey="U">
										<INPUT class="inputbutton" id="cmdSavelvls" style="WIDTH: 80px; HEIGHT: 20px" disabled
											onclick="return ValidateLevelEntry();" type="submit" value="Save" name="cmdSavelvls"
											runat="server" accessKey="S"></TD>
								</TR>
							</TABLE>
						</TD>
					</TR>
					<TR id="pnlIssueMode" style="DISPLAY: none" height="280">
						<td width="100%" colSpan="2">
							<table width="100%">
								<TBODY>
									<tr>
										<td width="65%">
											<div style="OVERFLOW: auto; WIDTH: 100%; HEIGHT: 299px"><asp:xml id="xmlIssueMode" runat="server" TransformSource="css/LeadTimeCfg.xslt"></asp:xml></div>
											<INPUT id="Hidden1" style="WIDTH: 18px; HEIGHT: 19px" type="hidden" size="1" name="Hidden1"
												runat="server"> <INPUT id="Hidden2" style="WIDTH: 18px; HEIGHT: 19px" type="hidden" size="1" name="Hidden1"
												runat="server">
										</td>
										<td vAlign="top" width="35%">
											<TABLE id="Table1" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; WIDTH: 50%; BORDER-BOTTOM: 1px solid"
												cellSpacing="1" cellPadding="1" runat="server">
												<TR>
													<TD>Inst Code</TD>
													<TD><INPUT class="inputtext" id="txtLeadInstCode" style="WIDTH: 32px; HEIGHT: 20px" readOnly
															type="text" maxLength="6" size="1" name="txtLeadInstCode" runat="server"></TD>
												</TR>
												<TR>
													<TD>Instruction</TD>
													<TD><INPUT class="inputtext" id="txtLeadInstDesc" style="WIDTH: 169px; HEIGHT: 20px" readOnly
															type="text" maxLength="20" size="22" name="txtLeadInstDesc" runat="server"></TD>
												</TR>
												<TR>
													<TD>Late Instruction Time</TD>
													<TD style="COLOR: black"><INPUT class="inputtext" id="txtLateHrs" style="WIDTH: 32px; HEIGHT: 20px" type="text"
															maxLength="2" size="1" name="txtLateHrs" runat="server">&nbsp;
														<asp:Label id="Label5" runat="server" Width="8px" ForeColor="OrangeRed">*</asp:Label>
														Hrs. <INPUT class="inputtext" id="txtLateMin" style="WIDTH: 32px; HEIGHT: 20px" type="text"
															maxLength="2" size="1" name="txtLateMin" runat="server">&nbsp;Min</TD>
												</TR>
												<TR>
													<TD>Deadline Time</TD>
													<TD style="COLOR: black"><INPUT class="inputtext" id="txtLeadHrs" style="WIDTH: 32px; HEIGHT: 20px" type="text"
															maxLength="2" size="1" name="txtLeadHrs" runat="server">&nbsp;
														<asp:Label id="Label6" runat="server" Width="8px" ForeColor="OrangeRed">*</asp:Label>
														Hrs. <INPUT class="inputtext" id="txtNormMin" style="WIDTH: 32px; HEIGHT: 20px" type="text"
															maxLength="2" size="1" name="txtNormMin" runat="server">&nbsp;Min</TD>
												</TR>
												<TR>
													<TD>Special Deadline Time</TD>
													<TD style="COLOR: black"><INPUT class="inputtext" id="txtLeadMins" style="WIDTH: 32px; HEIGHT: 20px" type="text"
															maxLength="2" size="1" name="txtLeadMins" runat="server">&nbsp;
														<asp:Label id="Label7" runat="server" Width="8px" ForeColor="OrangeRed">*</asp:Label>
														Hrs. <INPUT class="inputtext" id="txtSplMin" style="WIDTH: 32px; HEIGHT: 20px" type="text" maxLength="2"
															size="1" name="txtSplMin" runat="server">&nbsp;Min</TD>
												</TR>
												<TR>
													<TD align="right" colSpan="2"><INPUT class="inputbutton" id="cmdSaveLeadTimeDtls" style="WIDTH: 80px; HEIGHT: 20px" onclick="return cmdSaveLeadTimeDtls_onclick();"
															type="submit" value="Save" name="cmdSaveIssueModes" runat="server" accessKey="S">
													</TD>
												</TR>
											</TABLE>
											<table style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; WIDTH: 99.06%; BORDER-BOTTOM: 1px solid; HEIGHT: 82px">
												<tr>
													<td colSpan="3"><STRONG>Change Time Settings</STRONG>&nbsp;
													</td>
												</tr>
												<tr>
													<td style="HEIGHT: 8px"><INPUT id="chkLateTime" type="checkbox" name="chkLateTime" runat="server">
													</td>
													<td style="HEIGHT: 8px" colSpan="2">
														Late Inst Time
													</td>
												</tr>
												<TR>
													<TD style="HEIGHT: 10px"><INPUT id="chkDeadTime" type="checkbox" name="chkDeadTime" runat="server"></TD>
													<TD style="HEIGHT: 10px" colSpan="2">DeadLine Time</TD>
												</TR>
												<TR>
													<TD style="HEIGHT: 1px"><INPUT id="chkSplTime" type="checkbox" name="chkSplTime" runat="server"></TD>
													<TD style="HEIGHT: 1px" colSpan="2">Special Time</TD>
												</TR>
												<TR>
													<TD style="HEIGHT: 1px"><INPUT id="chkExcludeInterDP" type="checkbox" name="chkExcludeInterDP" runat="server"></TD>
													<TD style="HEIGHT: 1px" colSpan="2">Exclude Inter Depository</TD>
												</TR>
												<TR>
													<TD colSpan="3" style="HEIGHT: 16px"><INPUT id="optIncrease" type="radio" CHECKED value="optIncrease" name="optInCr" runat="server">&nbsp;Increase&nbsp;&nbsp;<INPUT id="optDecrease" type="radio" value="Radio1" name="optInCr" runat="server">
														Decrease&nbsp;&nbsp;</TD>
												</TR>
												<TR>
													<TD colSpan="3" style="HEIGHT: 2px">Minutes <INPUT class="inputtext" id="txtInCrMinutes" style="WIDTH: 72px; HEIGHT: 20px" type="text"
															maxLength="2" size="6" name="txtInCrMinutes" runat="server"></TD>
												</TR>
												<TR>
													<TD align="right" colSpan="3"><INPUT class="inputbutton" id="cmdChange" style="WIDTH: 80px; HEIGHT: 20px" type="submit"
															value="Change" onclick="return cmdChange_Click();" name="cmdChange" runat="server"></TD>
												</TR>
											</table>
										</td>
									</tr>
					</TR>
				</TABLE>
				</TD></TR>
				<TR class="clsTab" height="20" width="100%">
					<td colSpan="2"></td>
				</TR>
				</TBODY></TABLE></form>
			<INPUT id="hdnHelpFileName" type="hidden" value="..\nsdl\help\1033\Help_Slip_inventory.htm"
				name="hdnHelpFileName">
		</DIV>
		<div id="DivToggleErros" style="DISPLAY: none; Z-INDEX: 102; LEFT: 550px; COLOR: #ff0033; POSITION: absolute; TOP: 5px; BACKGROUND-COLOR: gainsboro"
			runat="server"><span id="s1" style="CURSOR: hand" onclick="HideErrors();" runat="server"><u>Hide 
					Errors</u></span>
		</div>
		<div id="divErrors" style="DISPLAY: none; Z-INDEX: 102; LEFT: 550px; COLOR: #ff0033; POSITION: absolute; TOP: 18px; BACKGROUND-COLOR: gainsboro"
			runat="server"></SPAN></div>
	</body>
</HTML>
