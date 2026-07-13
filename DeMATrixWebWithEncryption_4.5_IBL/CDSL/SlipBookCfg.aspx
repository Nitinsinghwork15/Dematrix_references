<%@ Page language="c#" Codebehind="SlipBookCfg.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.SlipBookCfg" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>SlipBookCfg</title>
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
			document.all("pnlLevelcfg").style.display="inline";
			document.all("pnlIssueMode").style.display="none";
			document.all("Td1").className="clsTabSelected";
			}
			if(TabNo == 2)
			{
			document.all("pnlLevelcfg").style.display="none";
			document.all("pnlIssueMode").style.display="inline";
			document.all("Td2").className="clsTabSelected";
			}
		}
	function cmdSaveIssueModes_onclick()
	{
	var eleConfig = document.getElementsByName("chkConfig");
	var chkcount=0;
	for(var i =0 ;i < eleConfig.length; i++)
	{
	
		if(eleConfig[i].checked == true)
		{
		chkcount = chkcount + 1;
		eleConfig[i].value = eleConfig[i].id + eleConfig[i].value + eleConfig[i].title;
		}
	}
	
	if(chkcount	> 0)
		{
		return true;
		}
		else
		{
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
	document.all("txtLocName").value=retVal.LocationName; 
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
		
		function ValidateEditSlipFormatEntry()
		{
		var sErrors="";
		var SeriesLen = document.all("txtSeriesLen").value;
		var NumebrLen = document.all("txtNumberLen").value;
		var TotalLen = SeriesLen + NumebrLen;
		
		if(SeriesLen < 0 ||SeriesLen > 8 )
			sErrors = sErrors + "<LI>" + "Invalid Series Part Length (Valid Range is 1 to 8 )";
		
		if(NumebrLen <= 0 ||NumebrLen >= 20 )
			sErrors = sErrors + "<LI>" + "Invalid Number Part Length";
			
		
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
	function ValidateLevelEntry()
	{
		var sErrors="";
		var ReorderLvl = document.all("txtReorderLevel").value;
		var Sefety = document.all("txtSafetyLevel").value;
		
		if((ReorderLvl == '')||( Sefety == ''))
			sErrors = sErrors + "<LI>" + "Invalid Entry, Reorder level & sefety level";
		
		if( (ReorderLvl * 1) < (Sefety * 1))
			sErrors = sErrors + "<LI>" + "Invalid Entry Reorder level must be greater or equal to than sefety level";
		
			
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
        
		       if (e.id == "SeriesLength" ||
				 e.id == "NumberLength" ||
				 e.name == "txtSeriesLen" ||
				 e.name == "txtNumberLen" ||
				 e.name == "txtLvlInstCode" ||
				 e.name == "txtLvlInstruction" ||
				 e.name == "txtReorderLevel" ||
				 e.name == "txtSafetyLevel" 
				 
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
			<form id="SlipBookCfg" method="post" runat="server">
				<asp:label id="lblTitle" runat="server" Font-Size="X-Small" Font-Bold="True" Height="20px"
					Width="413px" CssClass="pageTitle">Slip Book Configurations</asp:label><asp:label id="lblMessage" runat="server" Width="464px" ForeColor="Red"></asp:label>
				<INPUT id="hdnTabNo" style="DISPLAY: none; WIDTH: 13px; HEIGHT: 19px" type="text" maxLength="2"
					size="1" runat="server" NAME="hdnTabNo" value="1">
				<TABLE width="100%" runat="server" border="1" ID="Table1">
					<TR width="100%">
						<td width="100%" colspan="2">
							<table width="100%">
								<tr class="clsTab" height="2">
									<td colspan="2"></td>
								</tr>
								<tr>
									<td id="Td1" width="50%" onclick="fnTabClick(1)" style="CURSOR: hand" class="clsTab">
										<b>Slip Book Level Cfg.</b>
									</td>
									<td id="Td2" width="50%" onclick="fnTabClick(2)" style="CURSOR: hand" class="clsTab">
										<b>Issue Mode &amp; Instruction Remark Cfg.</b>
									</td>
								</tr>
							</table>
						</td>
					</TR>
					<tr height="10">
						<td colspan="2"></td>
					</tr>
					<TR id="pnlLevelcfg" height="280">
						<TD vAlign="top" align="left" width="70%">
							<TABLE id="Table5" cellSpacing="1" cellPadding="1" width="100%" border="1">
								<TR>
									<TD>Location Id : <INPUT class="InputText" id="txtLocationId" style="WIDTH: 114px; HEIGHT: 20px" maxLength="20"
											size="13" name="txtLocationId" runat="server" onchange="ClearDescription('txtLocName')">&nbsp;<BUTTON class="InputButton" id="cmdSearchLocations" style="WIDTH: 21px; HEIGHT: 20px" accessKey="S"
											onclick="cmdSearchLocations_onclick();" name="cmdSaveBtn" type="button" runat="server">...</BUTTON>&nbsp;
										<INPUT class="InputText" id="txtLocName" style="WIDTH: 177px; HEIGHT: 20px" maxLength="20"
											size="24" name="txtLocationId" runat="server">&nbsp;
										<asp:button id="cmdViewLevels" AccessKey="E" runat="server" Width="59px" Height="20px" CausesValidation="False"
											Text="Search" CssClass="Inputbutton"></asp:button></TD>
								</TR>
								<TR>
									<TD><asp:xml id="XmlReorderSafetyLevels" runat="server" TransformSource="css/ReorderLvlCfg.xslt"></asp:xml></TD>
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
									<TD>
										<INPUT class="InputText" id="txtLocationName1" style="WIDTH: 135px; HEIGHT: 20px" readOnly
											maxLength="40" size="17" name="txtLocationName1" runat="server"></TD>
								</TR>
								<TR>
									<TD>Instruction</TD>
									<TD><INPUT class="inputtext" id="txtLvlInstruction" style="WIDTH: 135px; HEIGHT: 20px" readOnly
											type="text" maxLength="20" size="17" name="Text2" runat="server"></TD>
								</TR>
								<TR>
									<TD>Reorder Level</TD>
									<TD><INPUT class="inputtext" id="txtReorderLevel" style="WIDTH: 86px; HEIGHT: 20px" type="text"
											maxLength="8" size="9" name="Text3" runat="server"></TD>
								</TR>
								<TR>
									<TD>Safety Level</TD>
									<TD><INPUT class="inputtext" id="txtSafetyLevel" style="WIDTH: 86px; HEIGHT: 20px" type="text"
											maxLength="8" size="9" name="Text4" runat="server"></TD>
								</TR>
								<TR>
									<TD height="115">
										<INPUT id="hdnSessionUserId" style="WIDTH: 18px; HEIGHT: 19px" type="hidden" size="1" name="Hidden1"
											runat="server"> <INPUT id="hdnLastLevelModifiedOn" style="WIDTH: 18px; HEIGHT: 19px" type="hidden" size="1"
											name="Hidden1" runat="server"></TD>
									<TD height="115"></TD>
								</TR>
								<TR>
									<TD align="right" colSpan="2">&nbsp; <INPUT class="inputbutton" id="cmdSaveLevel" accesskey="U" style="WIDTH: 80px; HEIGHT: 20px"
											disabled onclick="return ValidateLevelEntry();" type="submit" value="Update" name="Submit1" runat="server">
										<INPUT class="inputbutton" id="cmdSavelvls" accesskey="S" style="WIDTH: 80px; HEIGHT: 20px" disabled
											onclick="return ValidateLevelEntry();" type="submit" value="Save" name="Submit1" runat="server"></TD>
								</TR>
							</TABLE>
						</TD>
					</TR>
					<TR id="pnlIssueMode" height="280" style="DISPLAY:none">
						<TD vAlign="top" align="left" width="100%" colspan="2">
							<TABLE cellSpacing="1" cellPadding="1" width="100%" border="1" runat="server" ID="Table2">
								<TBODY>
									<TR>
										<TD><div style="OVERFLOW: auto; WIDTH: 100%; HEIGHT: 245px">
												<asp:xml id="xmlIssueMode" runat="server" TransformSource="css/SlipIssueModeCfg.xslt"></asp:xml>
											</div>
										</TD>
									</TR>
									<TR>
										<TD align="right"><INPUT class="inputbutton" id="cmdSaveIssueModes" accesskey="S" style="WIDTH: 80px; HEIGHT: 20px" onclick="return cmdSaveIssueModes_onclick();"
												type="submit" value="Save" runat="server" NAME="cmdSaveIssueModes"></TD>
									</TR>
								</TBODY>
							</TABLE>
						</TD>
					</TR>
					<TR class="clsTab" width="100%" height="20">
						<td colspan="2"></td>
					</TR>
				</TABLE>
			</form>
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
