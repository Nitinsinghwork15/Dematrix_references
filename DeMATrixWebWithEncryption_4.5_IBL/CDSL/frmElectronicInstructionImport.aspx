<%@ Page language="c#" Codebehind="frmElectronicInstructionImport.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.frmElectronicInstructionImport" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>Electronic Instruction Import</title>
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
				var genericMask  = "";
				switch(e.name)
				{       		
					
					case "txtSlipSeriesInput":
						e.onkeypress = new Function ("eventHandler('SLIP')");		
						break;
					
					case "txtSlipNoInput" :											   
						e.onkeypress = new Function ("eventHandler('NUMBER')");		
						break;
				}
			}
			return true;
		}
		
		function fnToggleRecords(mode)
		{
			if(mode == 'Valid')
			{
				document.all("tblValidRecords").style.display = "inline";
				document.all("tblErrors").style.display = "none";
				document.all("tdValidRecords").className="clsTabSelected1";
				document.all("tdErrors").className="clsTab";
			}
			else
			{
				document.all("tblErrors").style.display = "inline";
				document.all("tblValidRecords").style.display = "none";
				document.all("tdErrors").className="clsTabSelected1";
				document.all("tdValidRecords").className="clsTab";
			}
		}
			
		function cmdFileUpload_onclick() 
		{	
			var retVal = window.showModalDialog("../CDSL/frameFileUpload.htm","File Upload","dialogHeight:150px;status:no;dialogWidth:500px"); 
			if(retVal.FilePathName != "")
				document.all("cmdProcess").disabled = false;
			else
				document.all("cmdProcess").disabled = true;
			document.all("txtInstFileName").value = retVal.FilePathName;
			document.all("hdnFileName").value = retVal.FileName;
		}
		
		function body_onload()
		{
			InitializeMenuArea();
			//if(document.all("txtInstFileName").value != "")
			//	document.all("cmdProcess").disabled = false;
			addhandlers(document.all);
			document.all("tdValidRecords").className="clsTabSelected1";
			document.all("tdErrors").className="clsTab";
			
			if(!document.all("lstInstructionCode").disabled)
				document.all("lstInstructionCode").focus();
		}
		
		function body_onunload()
		{
			document.all("lstInstructionCode").disabled = false;
			document.all("lstFileFormat").disabled = false;
			document.all("lstOperationMode").disabled = false;
			document.all("txtSlipSeriesInput").disabled = false;
			document.all("txtSlipNoInput").disabled = false;
			document.all("cmdFileUpload").disabled = false;
		}
		
		function cmdReject_onlick()
		{
			var rejReason;
			if(document.all("hdnRejectionCode").value == "")
			{ 
				rejReason = window.prompt("Please Enter Rejection Reason.","");
				
				if(rejReason == null || rejReason == "")
				{
					document.all("hdnRejectionCode").value =""; 
					alert("Please Enter Valid Rejeaction Reason.");
					return false;
				}
				else
				{
					document.all("hdnRejectionCode").value = rejReason;
					return true;
				}
			}
		}
		
		function ValidateForm()
		{
			if(document.getElementById("lstFileFormat").value == "CDAS")
			{
				if(document.getElementById("lstOperationMode").value == "INTERFACE")
				if(document.getElementById("lstInstructionCode").value != "DMT" &&
					document.getElementById("lstInstructionCode").value != "RMT")
				{
					alert("Only POA and Client can be selected for file format CDAS.\r\nInterface mode can be selected only in case of Demat and Remat.");
					return false;
				}
			}
			else if(document.getElementById("lstFileFormat").value == "INTERFACE")
			{
				if(document.getElementById("lstOperationMode").value != "INTERFACE")
				{
					alert("Only Third Party Interface can be selected for file format DMS Interface");
					return false;
				}
			}

			if(document.getElementById("lstOperationMode").value != "INTERFACE")
			if(document.getElementById("lstInstructionCode").value == "DMT" ||
				document.getElementById("lstInstructionCode").value == "RMT")
			{
				alert("Only Third Party Interface mode can be selected for Demat and Remat instructions.");
				return false;
			}

			if((document.getElementById("lstOperationMode").value == "POA" ||
				document.getElementById("lstOperationMode").value == "CLIENT") &&
				document.getElementById("txtSlipNoInput").value == "")
			{
				alert("SlipNo is mandatory for Operation Mode - POA and Client");
				return false;
			}
			return true;
		}

		function lstFileFormat_onChange()
		{
			if(document.getElementById("lstFileFormat").value == "INTERFACE")
			{
				document.getElementById("lstOperationMode").value = "INTERFACE";
				document.all("txtSlipSeriesInput").disabled = true;
				document.all("txtSlipNoInput").disabled = true;
			}
			else
			{
				document.getElementById("lstOperationMode").value = "POA";
				document.all("txtSlipSeriesInput").disabled = false;
				document.all("txtSlipNoInput").disabled = false;
			}
		}		
		</script>
	</HEAD>
	<BODY onload="body_onload();" onunload="body_onunload();">
		<DIV style="Z-INDEX: 1; LEFT: 50px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 8px"><input id="hdnHelpFileName" type="hidden" value="..\cdsl\help\1033\help_AccountTransfer.htm"
				name="hdnHelpFileName">
			<TABLE id="Table2" width="100%" align="center" border="0">
				<TR>
					<TD><asp:label id="lblTitle" Font-Bold="True" Width="413px" Font-Size="X-Small" runat="server"
							CssClass="pageTitle">Instruction Upload</asp:label></TD>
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
							<TABLE style="BORDER-RIGHT: white 1px solid; BORDER-TOP: white 1px solid; BORDER-LEFT: white 1px solid; BORDER-BOTTOM: white 1px solid">
								<TR>
									<TD>Instruction Type</TD>
									<TD><select id="lstInstructionCode" name="lstInstructionCode" runat="server" tabIndex="0">
											<option value="ONM" selected>On Market Instruction (ONM)</option>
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
									<TD>File Format</TD>
									<TD><select id="lstFileFormat" name="lstFileFormat" runat="server" onchange="lstFileFormat_onChange();">
											<option value="DEMATRIX" selected>DeMATrix</option>
											<option value="CDAS">CDAS</option>
											<option value="INTERFACE">DMS Interface</option>
										</select></TD>
								</TR>
								<TR>
									<TD>Operation&nbsp;Mode</TD>
									<TD><select id="lstOperationMode" name="lstOperationMode" runat="server">
											<option value="POA" selected>POA</option>
											<option value="CLIENT">Client</option>
											<option value="INTERFACE">Third Party Interface</option>
										</select></TD>
									<TD>Slip&nbsp;No.</TD>
									<TD><INPUT class="inputtext" id="txtSlipSeriesInput" style="WIDTH: 54px; HEIGHT: 20px" type="text"
											size="3" name="txtSlipSeriesInput" runat="server">&nbsp;<input class="inputtext" id="txtSlipNoInput" style="WIDTH: 80px; HEIGHT: 20px" type="text"
											size="8" name="txtSlipNoInput" runat="server"> <span style="FONT-WEIGHT:bold; FONT-SIZE:10px; COLOR:red">
											* Mandatory for operation POA/Client</span>
									</TD>
								</TR>
								<TR>
									<TD>File Name:</TD>
									<TD><input class="inputtext" id="txtInstFileName" style="WIDTH: 400px; HEIGHT: 20px" readOnly
											type="text" maxLength="250" size="50" name="txtInstFileName" runat="server" tabindex="-1">
									</TD>
									<TD><BUTTON class="InputButton" id="cmdFileUpload" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdFileUpload_onclick();"
											type="button" runat="server" value="Save">...</BUTTON>&nbsp;
									</TD>
									<TD><INPUT class="InputButton" id="cmdProcess" style="WIDTH: 90px; HEIGHT: 20px" disabled accessKey="P"
											type="submit" value="Process" name="cmdProcess" runat="server" onclick="return ValidateForm()">&nbsp;<INPUT class="InputButton" id="cmdClear" style="WIDTH: 90px; HEIGHT: 20px" accessKey="C"
											type="submit" value="Clear" name="cmdClear" runat="server">
									</TD>
								</TR>
							</TABLE>
							<TABLE width="100%">
								<TR>
									<TD colSpan="4"><asp:label id="Label1" Font-Bold="True" Width="413px" Font-Size="X-Small" runat="server" CssClass="pageTitle">File Details</asp:label><INPUT id="hdnRejectionCode" style="WIDTH: 8px; HEIGHT: 19px" type="hidden" size="1" name="hdnRejectionCode"
											runat="server">&nbsp;<INPUT id="hdnRefNo" style="WIDTH: 8px; HEIGHT: 19px" type="hidden" size="1" name="hdnRefNo"
											runat="server"><INPUT id="hdnFileName" style="WIDTH: 8px; HEIGHT: 19px" type="hidden" size="1" name="hdnFileName"
											runat="server"><INPUT id="hdnHasErrors" style="WIDTH: 23px; HEIGHT: 19px" type="hidden" maxLength="2"
											size="1" value="0" name="hdnHasErrors" runat="server"></TD>
								</TR>
							</TABLE>
							<TABLE style="BORDER-RIGHT: white 1px solid; BORDER-TOP: white 1px solid; BORDER-LEFT: white 1px solid; BORDER-BOTTOM: white 1px solid"
								width="100%">
								<TR>
									<td>Transaction Type</td>
									<TD><input class="inputtext" id="txtTransType" style="WIDTH: 140px; HEIGHT: 20px" readOnly
											type="text" size="17" name="txtTransType" runat="server" tabindex="-1">
									</TD>
									<td>Application Identifier</td>
									<TD><input class="inputtext" id="txtAppIdentifier" style="WIDTH: 140px; HEIGHT: 20px" readOnly
											type="text" size="13" name="txtAppIdentifier" runat="server" tabindex="-1">
									</TD>
									<td>Buss./Exec. Date</td>
									<td><input class="inputtext" id="txtExecDate" style="WIDTH: 80px; HEIGHT: 20px" readOnly type="text"
											size="8" value="dd/mm/yyyy" name="txtExecDate" runat="server" tabindex="-1"></td>
								</TR>
								<TR>
									<td>File Name</td>
									<TD><input class="inputtext" id="txtFileName" style="WIDTH: 140px; HEIGHT: 20px" readOnly type="text"
											size="17" name="txtFileName" runat="server" tabindex="-1">
									</TD>
									<td>DPId / Account</td>
									<TD><input class="inputtext" id="txtDP_Id" style="WIDTH: 140px; HEIGHT: 20px" readOnly type="text"
											size="17" name="txtDP_Id" runat="server" tabindex="-1"></TD>
									<td></td>
									<td><input class="inputtext" id="txtMarketType" style="DISPLAY: none; WIDTH: 120px; HEIGHT: 20px"
											readOnly type="text" size="17" name="txtMarketType" runat="server" tabindex="-1"></td>
								</TR>
								<TR>
									<td>Slip No</td>
									<TD><INPUT class="inputtext" id="txtSlipSeries" style="WIDTH: 54px; HEIGHT: 20px" readOnly
											type="text" size="3" name="txtSlipSeries" runat="server" tabindex="-1">&nbsp;
										<input class="inputtext" id="txtSlipNo" style="WIDTH: 80px; HEIGHT: 20px" readOnly type="text"
											size="8" name="txtSlipNo" runat="server" tabindex="-1"></TD>
									<td>Broker Id</td>
									<TD><input class="inputtext" id="txtBrokerId" style="WIDTH: 140px; HEIGHT: 20px" readOnly type="text"
											size="17" name="txtBrokerId" runat="server" tabindex="-1"></TD>
									<td>Total Qty</td>
									<td><input class="inputtext" id="txtTotalQty" style="WIDTH: 120px; HEIGHT: 20px" readOnly type="text"
											size="17" name="txtTotalQty" runat="server" tabindex="-1"></td>
								</TR>
								<TR>
									<td>Batch No</td>
									<TD><input class="inputtext" id="txtBatchNo" style="WIDTH: 140px; HEIGHT: 20px" readOnly type="text"
											size="18" name="txtBatchNo" runat="server" tabindex="-1"></TD>
									<td>Total Inst</td>
									<TD><input class="inputtext" id="txtTotalInst" style="WIDTH: 140px; HEIGHT: 20px" readOnly
											type="text" size="17" name="txtTotalInst" runat="server" tabindex="-1"></TD>
									<td>Valid/Invalid Inst</td>
									<td><input class="inputtext" id="txtValidInst" style="WIDTH: 120px; HEIGHT: 20px" readOnly
											type="text" size="17" name="txtValidInst" runat="server" tabindex="-1"></td>
								</TR>
							</TABLE>
							<TABLE style="BORDER-RIGHT: white 1px solid; BORDER-TOP: white 1px solid; BORDER-LEFT: white 1px solid; BORDER-BOTTOM: white 1px solid">
								<TR>
									<TD colSpan="6">
										<table width="100%" id="tblToggler" style="DISPLAY:none">
											<tr class="clsTabSelected1">
												<td width="50%" id="tdValidRecords" style="CURSOR: hand" class="clsTab" onclick="fnToggleRecords('Valid')"><b>Valid 
														Records</b></td>
												<td id="tdErrors" style="CURSOR: hand; COLOR: #ff9933" class="clsTab" onclick="fnToggleRecords('Errors')"><b>Errors</b></td>
											</tr>
										</table>
									</TD>
								</TR>
								<tr>
									<td colSpan="6">
										<div style="OVERFLOW: auto; WIDTH: 925px; HEIGHT: 160px" align="left"><asp:xml id="xmlElectonicInstructions" runat="server" TransformSource="css/ElectronicInstructions.xslt"></asp:xml></div>
										&nbsp;
									</td>
								</tr>
								<TR>
									<TD align="right" colSpan="6"><INPUT class="InputButton" id="cmdImport" style="WIDTH: 90px; HEIGHT: 20px" accessKey="I"
											type="submit" value="Import" name="cmdImport" runat="server" onclick="return ValidateForm()">&nbsp;<INPUT class="InputButton" id="cmdReject" style="WIDTH: 90px; HEIGHT: 20px" accessKey="J"
											onclick="return cmdReject_onlick();" type="submit" value="Reject" name="cmdReject" runat="server">
										<INPUT class="InputButton" id="cmdResponse" style="WIDTH: 90px; HEIGHT: 20px" disabled
											accessKey="S" type="submit" value="Response" name="cmdResponse" runat="server">
										<INPUT class="InputButton" id="cmdReport" style="WIDTH: 90px; HEIGHT: 20px" disabled accessKey="R"
											type="submit" value="Report" name="cmdReport" runat="server">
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
