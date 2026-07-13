<%@ Page language="c#" Codebehind="EBrok_Hold_Block.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.EBrok_Hold_Block" %>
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
			
			if(document.all("chkStartTime").checked == false && document.all("chkEndTime").checked == false)
			{
				sErrors = sErrors + "<li>Either Start Time or End Time must be checked";
				//return false;
			}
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
			
			
			document.all("pnlIssueMode").style.display="inline";
			//document.all("Td2").className="clsTabSelected1";
			
		}
		
	function cmdSaveLeadTimeDtls_onclick()
	{
	
	var sErrors ="";
	var StartHrs;
	var StartMins;
	var EndHrs;
	var EndMins;
	
	StartHrs = document.all("txtStartHrs").value;
	StartMins = document.all("txtStartMins").value;
	EndHrs= document.all("txtEndHrs").value;
	EndMins = document.all("txtEndMins").value;
	
		if(StartHrs=="" && StartMins=="" )
			sErrors = sErrors + "<li>Invalid Input,Block Start Time Is Mandatory";
		
		if(EndHrs=="" && EndMins=="" )
			sErrors = sErrors + "<li>Invalid Input,Block End Time Is Mandatory";

		StartHrs = StartHrs * 1;
		EndHrs = EndHrs * 1;
		StartMins = StartMins * 1;
		EndMins = EndMins * 1;
		
		
		if((StartMins * 1) > 59)  
			sErrors = sErrors + "<li>Invalid Input, Start Minutes must between 0 and 59";
	
		if((EndMins * 1) > 59)  
			sErrors = sErrors + "<li>Invalid Input, End Minutes must between 0 and 59";
	
			
		if((StartHrs * 1) > 23)  
			sErrors = sErrors + "<li>Invalid Input, Start Hours must between 0 and 23";
	
		if((EndHrs * 1) > 23)  
			sErrors = sErrors + "<li>Invalid Input, End Hours must between 0 and 23";
		
		if(StartHrs > EndHrs)
			sErrors = sErrors + "<li>Start Time cannot be greater than End Time";
			
		if(StartHrs == EndHrs)
		{
			if(StartMins > EndMins)
				sErrors = sErrors + "<li>Start Time cannot be greater than End Time";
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
		
		
	function addhandlers(f)
	{
      for(var i = 0; i < f.length; i++){
         var e = f[i];      
        // numbers  
        
		       if (
				 e.name == "txtStartHrs" ||
				 e.name == "txtEndHrs"  ||
				 e.name == "txtStartMins" ||
				 e.name == "txtEndMins"				 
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
				<asp:label id="lblTitle" runat="server" Width="413px" Height="20px" Font-Bold="True" Font-Size="X-Small"
					CssClass="pageTitle">Holding Block Configuration</asp:label><asp:label id="lblMessage" runat="server" Width="464px" ForeColor="Red"></asp:label><INPUT id="hdnTabNo" style="DISPLAY: none; WIDTH: 13px; HEIGHT: 19px" type="text" maxLength="2"
					size="1" value="1" runat="server">
				<TABLE width="100%" border="1" runat="server">
					<TR id="pnlIssueMode" style="DISPLAY: none" height="280">
						<td width="100%" colSpan="2">
							<table width="100%">
								<TBODY>
									<tr>
										<td width="65%">
											<div style="OVERFLOW: auto; WIDTH: 100%; HEIGHT: 299px"><asp:xml id="xmlIssueMode" runat="server" TransformSource="css/EBrok_POABlockDetails.xslt"></asp:xml></div>
											<INPUT id="Hidden1" style="WIDTH: 18px; HEIGHT: 19px" type="hidden" size="1" name="Hidden1"
												runat="server"> <INPUT id="Hidden2" style="WIDTH: 18px; HEIGHT: 19px" type="hidden" size="1" name="Hidden1"
												runat="server">
										</td>
										<td vAlign="top" width="35%">
											<TABLE id="Table1" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; WIDTH: 100%; BORDER-BOTTOM: 1px solid"
												cellSpacing="1" cellPadding="1" runat="server">
												<TR>
													<TD style="WIDTH: 75px">POA Id</TD>
													<TD><INPUT class="inputtext" id="txtPOAId" style="WIDTH: 120px; HEIGHT: 20px" readOnly type="text"
															maxLength="16" size="14" name="txtPOAId" runat="server"></TD>
												</TR>
												<TR>
													<TD style="WIDTH: 75px">POA&nbsp;Name&nbsp;&nbsp;&nbsp;</TD>
													<TD><INPUT class="inputtext" id="txtPOAName" style="WIDTH: 169px; HEIGHT: 20px" readOnly type="text"
															maxLength="20" size="22" name="txtPOAName" runat="server"></TD>
												</TR>
												<TR>
													<TD colSpan="3"><INPUT id="chkAllowHoldings" type="checkbox" name="chkAllowHoldings" runat="server">Allow 
														Blockings</TD>
												</TR>
												<TR>
													<TD style="WIDTH: 75px">Start Time</TD>
													<TD style="COLOR: black"><INPUT class="inputtext" id="txtStartHrs" style="WIDTH: 32px; HEIGHT: 20px" type="text"
															maxLength="2" size="1" name="txtStartHrs" runat="server">&nbsp;<asp:label id="Label6" runat="server" Width="8px" ForeColor="OrangeRed">*</asp:label>Hrs.
														<INPUT class="inputtext" id="txtStartMins" style="WIDTH: 32px; HEIGHT: 20px" type="text"
															maxLength="2" size="1" name="txtStartMins" runat="server">&nbsp;Min</TD>
												</TR>
												<TR>
													<TD style="WIDTH: 75px">End Time</TD>
													<TD style="COLOR: black"><INPUT class="inputtext" id="txtEndHrs" style="WIDTH: 32px; HEIGHT: 20px" type="text" maxLength="2"
															size="1" name="txtEndHrs" runat="server">&nbsp;<asp:label id="Label7" runat="server" Width="8px" ForeColor="OrangeRed">*</asp:label>Hrs.
														<INPUT class="inputtext" id="txtEndMins" style="WIDTH: 32px; HEIGHT: 20px" type="text"
															maxLength="2" size="1" name="txtEndMins" runat="server">&nbsp;Min</TD>
												</TR>
												<tr>
													<td colspan="2">
														<font color="#ff0000"><i>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 
																(24 Hrs Clock)</i></font></td>
												</tr>
												<TR>
													<TD align="right" colSpan="2"><INPUT class="inputbutton" id="cmdSaveLeadTimeDtls" style="WIDTH: 80px; HEIGHT: 20px" accessKey="S"
															onclick="return cmdSaveLeadTimeDtls_onclick();" type="submit" value="Save" name="cmdSaveIssueModes" runat="server">
													</TD>
												</TR>
											</TABLE>
											<table style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; WIDTH: 99.06%; BORDER-BOTTOM: 1px solid; HEIGHT: 82px">
												<tr>
													<td style="HEIGHT: 14px" colSpan="3"><STRONG>Change Time Settings For All</STRONG>&nbsp;
													</td>
												</tr>
												<TR>
													<TD style="WIDTH: 8px; HEIGHT: 7px" colSpan="3"><INPUT id="chkStartTime" type="checkbox" name="chkStartTime" runat="server">Start&nbsp;Time</TD>
												</TR>
												<TR>
													<TD style="WIDTH: 8px; HEIGHT: 21px" colSpan="3"><INPUT id="chkEndTime" type="checkbox" name="chkEndTime" runat="server">End&nbsp;Time</TD>
												</TR>
												<TR>
													<TD style="HEIGHT: 16px" colSpan="3"><INPUT id="optIncrease" type="radio" CHECKED value="optIncrease" name="optInCr" runat="server">&nbsp;Increase&nbsp;&nbsp;<INPUT id="optDecrease" type="radio" value="Radio1" name="optInCr" runat="server">
														Decrease&nbsp;&nbsp;</TD>
												</TR>
												<TR>
													<TD style="HEIGHT: 2px" colSpan="3">Minutes <INPUT class="inputtext" id="txtInCrMinutes" style="WIDTH: 72px; HEIGHT: 20px" type="text"
															maxLength="2" size="6" name="txtInCrMinutes" runat="server"></TD>
												</TR>
												<TR>
													<TD align="right" colSpan="3"><INPUT class="inputbutton" id="cmdChange" style="WIDTH: 80px; HEIGHT: 20px" onclick="return cmdChange_Click();"
															type="submit" value="Change" name="cmdChange" runat="server"></TD>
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
