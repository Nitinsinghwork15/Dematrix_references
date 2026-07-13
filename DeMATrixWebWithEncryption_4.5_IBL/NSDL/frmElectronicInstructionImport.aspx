<%@ Page language="c#" Codebehind="frmElectronicInstructionImport.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.frmElectronicInstructionImport" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>frmElectronicInstructionImport</title>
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
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
		<!--SCRIPT language="Javascript" src="scripts/tabsheet.js"></SCRIPT-->
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/tabsheet.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/IndividualAccnt.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<script lang="javascript">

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
			var retVal;
			//var retVal = window.showModalDialog("../NSDL/frameFileUpload.htm"); 
			 retVal = window.showModalDialog("../NSDL/frameFileUpload.htm","File Upload","dialogHeight:150px;status:no;dialogWidth:500px"); 
			
			if(retVal.FilePathName != "")
			{
				document.all("cmdProcess").disabled = false;
			}
				document.all("txtInstFileName").value = retVal.FilePathName;
				document.all("hdnFileName").value = retVal.FileName;
		}
		function body_onload()
		{
			InitializeMenuArea();
			if(document.all("txtInstFileName").value != "")
			{
				document.all("cmdProcess").disabled = false;
			}
		}
		
		function ShowErrors()
		{
		//Error.innerText innerHTML
			document.all("Error").innerHTML=document.all("ErrorTable").innerHTML;
		}
		
		function cmdReject_onlick()
		{
			var rejReason;
			if(document.all("hdnRejectionCode").value.trim() == "")
			{ 
				rejReason = window.prompt("Please Enter Rejection Reason.","");
				//alert(rejReason);
				if(rejReason.trim() == null || rejReason.trim() == "")
				{
					//alert(1);
					document.all("hdnRejectionCode").value =""; 
					alert("Please Enter Valid Rejeaction Reason.");
					return false;
				}
				else
				{
					//alert(2);
					document.all("hdnRejectionCode").value = rejReason;
					return true;
				}
			}
			//alert("hdnRejReason:  "+document.all("hdnRejectionCode").value);
		}
		
		function cmdImport_onlick()
		{
			
			if(document.all("TdWarning")!=null)
			{
				if(document.all("TdWarning").innerText!="")
				{
					var RetVal = confirm(document.all("TdWarning").innerText+ "\n Do you want to continue ?");
					if(RetVal==false)
						return false;
				}
			}
			return true;

			
		}
		</script>
	</HEAD>
	<BODY onload="body_onload();">
		<DIV style="Z-INDEX: 1; LEFT: 50px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 8px"><input id="hdnHelpFileName" type="hidden" value="..\nsdl\help\1033\help_AccountTransfer.htm"
				name="hdnHelpFileName">
			<TABLE id="Table2" width="100%" align="center" border="0">
				<TR>
					<TD><asp:label id="lblTitle" CssClass="pageTitle" runat="server" Font-Size="X-Small" Width="413px"
							Font-Bold="True">Instruction Upload</asp:label></TD>
				</TR>
				<TR>
					<TD>
						<form id="frmElectronicInstructionImport" method="post" runat="server">
							<TABLE id="Table3" style="BORDER-TOP-STYLE: none; BORDER-RIGHT-STYLE: none; BORDER-LEFT-STYLE: none; BORDER-BOTTOM-STYLE: none"
								cellSpacing="0" cellPadding="0" width="100%">
								<TR>
									<TD><asp:label id="lblMessage" CssClass="cslmsg" runat="server" ForeColor="#C00000" WIDTH="526px"
											EnableViewState="False"></asp:label></TD>
								</TR>
							</TABLE>
							<TABLE style="BORDER-RIGHT: white 1px solid; BORDER-TOP: white 1px solid; BORDER-LEFT: white 1px solid; BORDER-BOTTOM: white 1px solid">
								<tr>
									<td>File Name:</td>
									<td><input class="inputtext" id="txtInstFileName" style="WIDTH: 400px; HEIGHT: 20px" readOnly
											type="text" maxLength="250" size="50" name="txtInstFileName" runat="server">
									</td>
									<td><BUTTON class="InputButton" id="cmdFileUpload" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdFileUpload_onclick();"
											type="button" runat="server" value="Save">...</BUTTON>&nbsp;
									</td>
									<TD><INPUT class="InputButton" id="cmdProcess" style="WIDTH: 90px; HEIGHT: 20px" disabled accessKey="e"
											type="submit" value="Process" name="cmdProcess" runat="server">&nbsp;<INPUT class="InputButton" id="cmdClear" style="WIDTH: 90px; HEIGHT: 20px" accessKey="e"
											type="submit" value="Clear" name="cmdClear" runat="server"></TD>
								</tr>
							</TABLE>
							<TABLE width="100%">
								<TR>
									<TD colSpan="4"><asp:label id="Label1" CssClass="pageTitle" runat="server" Font-Size="X-Small" Width="413px"
											Font-Bold="True">File Details</asp:label><INPUT id="hdnRejectionCode" style="WIDTH: 8px; HEIGHT: 19px" type="hidden" size="1" name="hdnRejectionCode"
											runat="server">&nbsp;<INPUT id="hdnRefNo" style="WIDTH: 8px; HEIGHT: 19px" type="hidden" size="1" name="hdnRefNo"
											runat="server"><INPUT id="hdnFileName" style="WIDTH: 8px; HEIGHT: 19px" type="hidden" size="1" name="hdnFileName"
											runat="server"></TD>
								</TR>
							</TABLE>
							<TABLE style="BORDER-RIGHT: white 1px solid; BORDER-TOP: white 1px solid; BORDER-LEFT: white 1px solid; BORDER-BOTTOM: white 1px solid"
								width="100%">
								<TR>
									<td>Transaction Type</td>
									<TD><input class="inputtext" id="txtTransType" style="WIDTH: 140px; HEIGHT: 20px" readOnly
											type="text" size="17" runat="server">
									</TD>
									<td>Application Identifier</td>
									<TD><input class="inputtext" id="txtAppIdentifier" style="WIDTH: 140px; HEIGHT: 20px" readOnly
											type="text" size="13" runat="server">
									</TD>
									<td>Buss./Exec. Date</td>
									<td><input class="inputtext" id="txtExecDate" style="WIDTH: 80px; HEIGHT: 20px" readOnly type="text"
											size="8" value="dd/mm/yyyy" runat="server"></td>
								</TR>
								<TR>
									<td>File Name</td>
									<TD><input class="inputtext" id="txtFileName" style="WIDTH: 140px; HEIGHT: 20px" readOnly type="text"
											size="17" runat="server">
									</TD>
									<td>DPId / Account</td>
									<TD><input class="inputtext" id="txtDPId" style="WIDTH: 140px; HEIGHT: 20px" readOnly type="text"
											size="17" runat="server"></TD>
									<td>Mkt Type / Slt. No</td>
									<td><input class="inputtext" id="txtMarketType" style="WIDTH: 120px; HEIGHT: 20px" readOnly
											type="text" size="17" runat="server"></td>
								</TR>
								<TR>
									<td>Slip No</td>
									<TD><INPUT class="inputtext" id="txtSlipSeries" style="WIDTH: 54px; HEIGHT: 20px" readOnly
											type="text" size="3" name="txtSlipSeries" runat="server">&nbsp;<input class="inputtext" id="txtSlipNo" style="WIDTH: 80px; HEIGHT: 20px" readOnly type="text"
											size="8" name="txtSlipNo" runat="server"></TD>
									<td>Broker Id</td>
									<TD><input class="inputtext" id="txtBrokerId" style="WIDTH: 140px; HEIGHT: 20px" readOnly type="text"
											size="17" runat="server"></TD>
									<td>Total Qty</td>
									<td><input class="inputtext" id="txtTotalQty" style="WIDTH: 120px; HEIGHT: 20px" readOnly type="text"
											size="17" name="txtTotalQty" runat="server"></td>
								</TR>
								<TR>
									<td>Batch No</td>
									<TD><input class="inputtext" id="txtBatchNo" style="WIDTH: 140px; HEIGHT: 20px" readOnly type="text"
											size="18" runat="server"></TD>
									<td>Total Inst</td>
									<TD><input class="inputtext" id="txtTotalInst" style="WIDTH: 140px; HEIGHT: 20px" readOnly
											type="text" size="17" runat="server"></TD>
									<td>Valid/Invalid Inst</td>
									<td><input class="inputtext" id="txtValidInst" style="WIDTH: 120px; HEIGHT: 20px" readOnly
											type="text" size="17" runat="server"></td>
								</TR>
							</TABLE>
							<TABLE width ="100%" style="BORDER-RIGHT: white 1px solid; BORDER-TOP: white 1px solid; BORDER-LEFT: white 1px solid; BORDER-BOTTOM: white 1px solid">
								<TR>
									<TD colSpan="6">
										<table width="100%" id="tblToggler" style="DISPLAY:none">
											<tr class="clsTabSelected1">
												<td width="50%" id="tdValidRecords" style="CURSOR: hand" class="clsTab" onclick="fnToggleRecords('Valid')"><b>Valid 
														Records</b></td>
												<td id="tdErrors" style="CURSOR: hand" class="clsTab" onclick="fnToggleRecords('Errors')"><b>Errors</b></td>
											</tr>
										</table>
									</TD>
								</TR>
								<tr>
									<td colSpan="6">
										<div style="OVERFLOW: auto; WIDTH: 700px; HEIGHT: 160px" align="left"><asp:xml id="xmlElectonicInstructions" runat="server" TransformSource="css/ElectronicInstructions.xslt"></asp:xml></div>
										&nbsp;
									</td>
								</tr>
								<TR>
									<TD align="right" colSpan="6">
										<INPUT class="InputButton" id="cmdImport" style="WIDTH: 90px; HEIGHT: 20px" accessKey="e"
											type="submit" value="Import" name="cmdImport" runat="server" onclick="return cmdImport_onlick();">&nbsp;
										<INPUT class="InputButton" id="cmdReject" style="WIDTH: 90px; HEIGHT: 20px" accessKey="e"
											onclick="return cmdReject_onlick();" type="submit" value="Reject" name="cmdReject"
											runat="server">
									</TD>
								</TR>
								<tr>
									<td>
										<div id="Error" style="OVERFLOW: auto; WIDTH: 700px; HEIGHT: 160px" align="left">
										</div>
									</td>
								</tr>
							</TABLE>
						</form>
					</TD>
				</TR>
			</TABLE>
		</DIV>
	</BODY>
</HTML>
