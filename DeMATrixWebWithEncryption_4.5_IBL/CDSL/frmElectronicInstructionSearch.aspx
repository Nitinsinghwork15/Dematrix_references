<%@ Page language="c#" Codebehind="frmElectronicInstructionSearch.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.frmElectronicInstructionSearch" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>Electronic Instruction Search</title>
		<meta content="Microsoft Visual Studio .NET 7.1" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/tabsheet.js"></SCRIPT>
		<script lang="javascript">
		
		function addhandlers(f)
		{
			for(var i = 0; i < f.length; i++)
			{
				var e = f[i]; 			
				switch(e.name)
				{       		
					case "txtSlipSeries":
						e.onkeypress = new Function ("eventHandler('SLIP')");		
						break;
					
					case "txtSlipNo" :											   
						e.onkeypress = new Function ("eventHandler('NUMBER')");		
						break;
					
					case "txtImportDateFrom" :
					case "txtImportDateTo" :											   
						e.onkeydown = new Function("date_onkeydown();");		
						break;
				}
			}
			return true;
		}
		
		function body_onload()
		{
			InitializeMenuArea();
			addhandlers(document.all);
			document.all("lstInstructionCode").focus();
			document.all("hdnRptXml").value = "";
			document.all("hdnRefNo").value = ""
		}
		
		function ResponseFile_OnClick()
		{
			if(document.all("hdnRefNo").value == "")
			{
				alert("Please search and select a record to generate Response file");
				return false;
			}
			return true;
		}
		
		function AnnexureReport_OnClick()
		{
			if(document.all("hdnRefNo").value == "")
			{
				alert("Please search and select a record to generate Annexure report");
				return false;
			}
			
			var xml1 = "<REQUEST>";
			xml1 += "<REPORT REPORTNAME=\"XYZ\" EXPORTTYPE=\"PDF\" RPTNAME=\"RPT_EI_ImportedInstructionDetails.rpt\">";
			xml1 += "<PARAMETERS>";
			xml1 += "<PARAM NAME=\"@REF_NO\" VALUE=\"" + document.all("hdnRefNo").value + "\" TYPE=\"INT\" SIZE=\"4\" />";
			xml1 += "</PARAMETERS>";
			xml1 += "<DISPLAYSETTING TYPE=\"VIEW\" />";
			xml1 += "</REPORT>";
			xml1 += "</REQUEST>";
			document.all("hdnRptXml").value = escape(xml1);
			return true;
		}
		
		function ValidateInput()
		{
			var fromDate = document.all("txtImportDateFrom").value ;
			var toDate  = document.all("txtImportDateTo").value ;

			if(fromDate == "dd/mm/yyyy" && toDate == "dd/mm/yyyy")
			{
				return true;
			}
			
			if(fromDate == "dd/mm/yyyy" && toDate != "dd/mm/yyyy")
			{
				alert("Please enter from date");
				return false;
			}
			
			if(fromDate != "dd/mm/yyyy" && toDate == "dd/mm/yyyy")
			{
				alert("Please enter to date");
				return false;
			}
			
			if(fromDate != "dd/mm/yyyy" && toDate != "dd/mm/yyyy")
			{
				if(!isDate(fromDate,"dd/MM/yyyy"))
				{
					return false;
				}
				
				if(!isDate(toDate,"dd/MM/yyyy"))
				{
					return false;
				}
				
				if(!compareDates(fromDate,toDate))
				{
					alert("To date must be greater than from date");
					return false;
				}
			}
			return true;
		}
		</script>
	</HEAD>
	<BODY onload="body_onload();" onfocus="try{vNewWindow.focus();}catch(e){}">
		<DIV style="Z-INDEX: 1; LEFT: 50px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 8px"><input id="hdnHelpFileName" type="hidden" value="..\cdsl\help\1033\help_AccountTransfer.htm"
				name="hdnHelpFileName">
			<TABLE id="Table2" width="100%" align="center" border="0">
				<TR>
					<TD><asp:label id="lblTitle" Font-Bold="True" Width="413px" Font-Size="X-Small" runat="server"
							CssClass="pageTitle">Electronic Instruction Search</asp:label></TD>
				</TR>
				<TR>
					<TD>
						<form id="frmElectronicInstructionImport" method="post" runat="server">
							<TABLE id="Table3" style="BORDER-TOP-STYLE: none; BORDER-RIGHT-STYLE: none; BORDER-LEFT-STYLE: none; BORDER-BOTTOM-STYLE: none"
								cellSpacing="0" cellPadding="0" width="100%">
								<TR>
									<TD><asp:label id="lblMessage" runat="server" CssClass="cslmsg" EnableViewState="False" WIDTH="526px"
											ForeColor="#C00000"></asp:label></TD>
								</TR>
							</TABLE>
							<TABLE style="BORDER-RIGHT: white 1px solid; BORDER-TOP: white 1px solid; BORDER-LEFT: white 1px solid; BORDER-BOTTOM: white 1px solid"
								width="100%">
								<TR>
									<TD width="25%">Instruction Type</TD>
									<TD width="25%"><select id="lstInstructionCode" name="lstInstructionCode" runat="server">
											<option value="" selected>-- Select --</option>
											<option value="ONM">On Market Instruction (ONM)</option>
											<option value="OFM">Off Market Instruction (OFM)</option>
											<option value="IDI">Inter Depository (IDI)</option>
											<option value="EPI">Early Payin (EPI)</option>
											<option value="DMT">Demat (DMT)</option>
											<option value="RMT">Remat (RMT)</option>
											<option value="PLI">Pledge Initiation (PLI)</option>
											<option value="PVI">Pledge Invocation (PVI)</option>
											<option value="PLC">Pledge Closure (PLC)</option>
											<option value="PLF">Pledge Confirmation (PLF)</option>
											<option value="PVF">Pledge Invocation Confirmation (PVF)</option>
										</select></TD>
									<TD width="25%">File Format</TD>
									<TD width="25%"><select id="lstFileFormat" name="lstFileFormat" runat="server">
											<option value="" selected>-- Select --</option>
											<option value="DEMATRIX">DeMATrix</option>
											<option value="CDAS">CDAS</option>
											<option value="INTERFACE">DMS Interface</option>
										</select></TD>
								</TR>
								<TR>
									<TD>Operation&nbsp;Mode</TD>
									<TD><select id="lstOperationMode" name="lstOperationMode" runat="server">
											<option value="" selected>-- Select --</option>
											<option value="POA">POA</option>
											<option value="CLIENT">Client</option>
											<option value="INTERFACE">Third Party Interface</option>
										</select></TD>
									<TD>Slip&nbsp;No.</TD>
									<TD><INPUT class="inputtext" id="txtSlipSeries" style="WIDTH: 54px; HEIGHT: 20px" type="text"
											size="3" name="txtSlipSeries" runat="server">&nbsp;<input class="inputtext" id="txtSlipNo" style="WIDTH: 80px; HEIGHT: 20px" type="text" size="8"
											name="txtSlipNo" runat="server">
									</TD>
								</TR>
								<TR>
									<TD>Import Date From</TD>
									<TD><input class="inputtext" id="txtImportDateFrom" style="WIDTH: 80px; HEIGHT: 20px" type="text"
											maxLength="10" size="8" value="dd/mm/yyyy" name="txtImportDateFrom" runat="server"></TD>
									<TD>Import Date To</TD>
									<TD><input class="inputtext" id="txtImportDateTo" style="WIDTH: 80px; HEIGHT: 20px" type="text"
											maxLength="10" size="8" value="dd/mm/yyyy" name="txtImportDateTo" runat="server"></TD>
								</TR>
								<TR>
									<TD align="right" colSpan="6"><INPUT id="hdnRefNo" style="WIDTH: 24px; HEIGHT: 19px" type="hidden" size="1" name="hdnRefNo"
											runat="server"> <INPUT id="hdnRptXml" style="WIDTH: 24px; HEIGHT: 19px" type="hidden" size="1" name="hdnRptXml"
											runat="server"><INPUT id="hdnFileName" style="WIDTH: 24px; HEIGHT: 19px" type="hidden" size="1" name="hdnFileName"
											runat="server"><INPUT class="InputButton" id="cmdSearch" style="WIDTH: 90px; HEIGHT: 20px" accessKey="e"
											type="submit" value="Search" name="cmdSearch" runat="server" onclick="return ValidateInput();"></TD>
								</TR>
							</TABLE>
							<TABLE style="BORDER-RIGHT: white 1px solid; BORDER-TOP: white 1px solid; BORDER-LEFT: white 1px solid; BORDER-BOTTOM: white 1px solid">
								<tr>
									<td>
										<div style="OVERFLOW: auto; WIDTH: 925px; HEIGHT: 160px" align="left"><asp:xml id="xmlElectonicInstructions" runat="server" TransformSource="css\ElectronicInstructionSearch.xslt"></asp:xml></div>
									</td>
								</tr>
								<TR>
									<TD align="right"><INPUT class="InputButton" id="cmdResponse" style="WIDTH: 110px; HEIGHT: 20px" accessKey="r"
											type="submit" value="Response File" name="cmdResponse" runat="server" onclick="return ResponseFile_OnClick();"> <INPUT class="InputButton" id="cmdAnnexure" style="WIDTH: 110px; HEIGHT: 20px" accessKey="a"
											onclick="return AnnexureReport_OnClick();" type="submit" value="Annexure Report" name="cmdAnnexure" runat="server">
									</TD>
								</TR>
							</TABLE>
						</form>
					</TD>
				</TR>
			</TABLE>
		</DIV>
	</BODY>
</HTML>
