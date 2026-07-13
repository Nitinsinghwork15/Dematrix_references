<%@ Page language="c#" Codebehind="FRM_INV_IssueLocationSlipBooks.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.FRM_INV_IssueLocationSlipBooks" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>FRM_INV_IssueLocationSlipBooks</title>
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<script>
		function cmdCancel_OnClick()
		{
			document.all("pnlInvDetails").sytle.display="none";
			document.all("pnlSearchFilter").sytle.display="inline";
			document.all("cmdDelete").style.display= "none";
			document.all("cmdSave").style.display= "none";
			document.all("cmdSearch").style.display= "inline";
			document.all("cmdClear").style.display= "inline";
		}
		</script>
	</HEAD>
	<body language="javascript" onload="InitializeMenuArea();addhandlers(document.all);SelectMatchRecord()">
		<div style="Z-INDEX: 1; LEFT: 50px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 10px">
			<form id="FRM_INV_IssueLocationSlipBooks" method="post" runat="server">
				<table id="pnlTitle" width="100%" style="BORDER-TOP-STYLE: none; BORDER-RIGHT-STYLE: none; BORDER-LEFT-STYLE: none; BORDER-BOTTOM-STYLE: none">
					<tr>
						<td>
							<asp:label id="lblTitle" runat="server" Font-Size="X-Small" Font-Bold="True" Width="413px"
								CssClass="pagetitle">Issue Slip Books To locations</asp:label></td>
					</tr>
					<tr>
						<td>
							<asp:label id="lblMessage" runat="server" Width="310px" ForeColor="Red"></asp:label></td>
					</tr>
				</table>
				<table id="pnlMain" width="100%" style="BORDER-TOP-STYLE: none; BORDER-RIGHT-STYLE: none; BORDER-LEFT-STYLE: none; BORDER-BOTTOM-STYLE: none">
					<tr>
						<td valign="top" width="60%">
							<table id="pnlSearchResult" width="100%" style="BORDER-TOP-STYLE: none; BORDER-RIGHT-STYLE: none; BORDER-LEFT-STYLE: none; BORDER-BOTTOM-STYLE: none">
								<tr>
									<td><INPUT class="inputbutton" id="cmdFirst" style="WIDTH: 20px; HEIGHT: 20px" type="button"
											value="<<" name="cmdFirst" runat="server"><INPUT class="inputbutton" id="cmdPrev" style="WIDTH: 20px; HEIGHT: 20px" accessKey=","
											type="button" value="<" name="cmdPrev" runat="server">&nbsp;Page&nbsp;<INPUT class="inputtext" id="txtCurrentPgNo" style="WIDTH: 30px; BORDER-TOP-STYLE: none; BORDER-RIGHT-STYLE: none; BORDER-LEFT-STYLE: none; HEIGHT: 20px; BACKGROUND-COLOR: transparent; BORDER-BOTTOM-STYLE: none"
											readOnly type="text" maxLength="3" name="txtCurrentPgNo"> Of&nbsp; <INPUT class="inputtext" id="txtTotalPgNo" style="WIDTH: 30px; BORDER-TOP-STYLE: none; BORDER-RIGHT-STYLE: none; BORDER-LEFT-STYLE: none; HEIGHT: 20px; BACKGROUND-COLOR: transparent; BORDER-BOTTOM-STYLE: none"
											readOnly type="text" maxLength="3" name="txtTotalPgNo"> <INPUT class="inputbutton" id="cmdNext" style="WIDTH: 20px; HEIGHT: 20px" accessKey="."
											type="button" value=">" name="cmdNext" runat="server"><INPUT class="inputbutton" id="cmdLast" style="WIDTH: 20px; HEIGHT: 20px" type="button"
											value=">>" name="cmdLast" runat="server">&nbsp;Total Records <INPUT class="inputtext" id="txtTotalRecordNo" style="WIDTH: 50px; BORDER-TOP-STYLE: none; BORDER-RIGHT-STYLE: none; BORDER-LEFT-STYLE: none; HEIGHT: 20px; BACKGROUND-COLOR: transparent; BORDER-BOTTOM-STYLE: none"
											readOnly type="text" maxLength="3" name="txtTotalRecordNo"></td>
								</tr>
								<tr>
									<td>
										<asp:Xml id="xmlSearchResult" runat="server"></asp:Xml></td>
								</tr>
								<tr>
									<td>Release</td>
								</tr>
							</table>
						</td>
						<td width="1%"></td>
						<td width="40%" valign="top">
							<table id="pnlSearchFilter" width="100%" style="BORDER-TOP-STYLE: none; BORDER-RIGHT-STYLE: none; BORDER-LEFT-STYLE: none; BORDER-BOTTOM-STYLE: none">
								<tr>
									<td>Instruction</td>
									<td><SELECT id="lstSearchInstType" style="WIDTH: 143px" name="lstSearchInstType" runat="server"></SELECT></td>
								</tr>
								<tr>
									<td>Slip Series&nbsp;</td>
									<td><INPUT class="InputText" id="txtSearchSeries" style="WIDTH: 86px; HEIGHT: 20px" maxLength="8"
											size="12" name="txtSearchSeries" runat="server"></td>
								</tr>
								<tr>
									<td>Slip no. From</td>
									<td><INPUT class="InputText" id="txtsearchFromSlip" style="WIDTH: 86px; HEIGHT: 20px" maxLength="16"
											onchange="CopyTo(this.value,'txtSearchToSlip');" size="12" name="txtsearchFromSlip"
											runat="server">&nbsp;To <INPUT class="InputText" id="txtSearchToSlip" style="WIDTH: 86px; HEIGHT: 20px" maxLength="16"
											size="12" name="txtSearchToSlip" runat="server"></td>
								</tr>
								<TR>
									<TD>Location Id</TD>
									<TD><INPUT class="InputText" id="txtSearchLocationId" style="WIDTH: 86px; HEIGHT: 20px" maxLength="20"
											onchange="CopyTo(this.value,'txtSearchToSlip');" size="12" name="txtSearchLocationId"
											runat="server">&nbsp;<BUTTON class="InputButton" id="Button1" style="WIDTH: 21px; HEIGHT: 20px" accessKey="S"
											onclick="cmdSearchLocations_onclick();" name="cmdSaveBtn" type="button" runat="server">...</BUTTON></TD>
								</TR>
								<TR>
									<TD style="HEIGHT: 24px">Issued By</TD>
									<TD style="HEIGHT: 24px"><INPUT class="InputText" id="txtSearchIssuedBy" style="WIDTH: 86px; HEIGHT: 20px" maxLength="8"
											onchange="CopyTo(this.value,'txtSearchToSlip');" size="12" name="txtSearchIssuedBy" runat="server">&nbsp;<BUTTON class="InputButton" id="txtSearchUser" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchUsers_onclick();"
											name="cmdSaveBtn" type="button" runat="server">...</BUTTON></TD>
								</TR>
								<tr>
									<td>Issue Date&nbsp;from</td>
									<td><INPUT class="InputText" id="txtSearchFromDate" style="WIDTH: 86px; HEIGHT: 20px" maxLength="10"
											size="12" value="dd/mm/yyyy" name="txtSubBrokerCode" runat="server">&nbsp;To
										<INPUT class="InputText" id="txtSearchToDate" style="WIDTH: 86px; HEIGHT: 20px" maxLength="10"
											size="12" value="dd/mm/yyyy" name="txtSubBrokerCode" runat="server"></td>
								</tr>
								<tr>
									<td></td>
									<td></td>
								</tr>
								<tr>
									<td></td>
									<td></td>
								</tr>
							</table>
							<table id="pnlInvDetails" width="100%" style="BORDER-TOP-STYLE: none; BORDER-RIGHT-STYLE: none; BORDER-LEFT-STYLE: none; BORDER-BOTTOM-STYLE: none">
								<TR>
									<TD>Inv Id</TD>
									<TD><asp:textbox id="txtInventoryId" runat="server" Width="60px" Height="20px" CssClass="InputText"
											BorderColor="#404040" ReadOnly="True" BorderWidth="1px" BorderStyle="Solid"></asp:textbox></TD>
								</TR>
								<TR>
									<TD>Instruction</TD>
									<TD><asp:textbox id="txtInstType" runat="server" Width="200px" Height="20px" CssClass="InputText"
											BorderColor="#404040" ReadOnly="True" BorderWidth="1px" BorderStyle="Solid"></asp:textbox></TD>
								</TR>
								<TR>
									<TD>Book Size</TD>
									<TD><INPUT class="InputText" id="txtBookSize" style="WIDTH: 61px; HEIGHT: 20px" readOnly maxLength="10"
											size="4" name="txtBookSize" runat="server">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</TD>
								</TR>
								<TR>
									<TD>No. Of Books</TD>
									<TD>
										<INPUT class="InputText" id="txtNoOfBooks" onblur="calculateToSlipNo()" style="WIDTH: 61px; HEIGHT: 20px"
											maxLength="10" size="4" name="txtNoOfBooks" runat="server"></TD>
								</TR>
								<TR>
									<TD align="left">Slip No. From</TD>
									<TD vAlign="top" align="left"><asp:textbox id="txtSeries1" runat="server" Width="60px" Height="20px" CssClass="InputText" BorderColor="Black"
											ReadOnly="True"></asp:textbox><INPUT class="InputText" id="txtFromSlipNo" onblur="calculateToSlipNo()" style="WIDTH: 138px; HEIGHT: 20px"
											maxLength="16" size="12" name="txtFromSlipNo" runat="server"></TD>
								</TR>
								<TR>
									<TD align="left">To</TD>
									<TD align="left"><asp:textbox id="txtSeries2" runat="server" Width="60px" Height="20px" CssClass="InputText" BorderColor="Black"
											ReadOnly="True"></asp:textbox><INPUT class="InputText" id="txtToSlipNo" style="WIDTH: 138px; HEIGHT: 20px" maxLength="16"
											size="12" name="txtToSlipNo" runat="server" readOnly></TD>
								</TR>
								<TR>
									<TD align="left">Location Id</TD>
									<TD align="left"><INPUT class="InputText" id="txtLocationId" style="WIDTH: 117px; HEIGHT: 20px" maxLength="15"
											size="14" name="txtLocationId" runat="server">&nbsp;<BUTTON class="InputButton" id="cmdSearchLocations" style="WIDTH: 21px; HEIGHT: 20px" accessKey="S"
											onclick="cmdSearchLocations_onclick();" name="cmdSaveBtn" type="button" runat="server">...</BUTTON></TD>
								</TR>
								<TR>
									<TD align="left">Location Name&nbsp;</TD>
									<TD align="left"><INPUT class="InputText" id="txtLocationName" style="WIDTH: 197px; HEIGHT: 20px" readOnly
											maxLength="20" size="27" name="txtLocationName" runat="server"></TD>
								</TR>
								<TR>
									<TD align="left" colSpan="2"><div id="DivOprInfo"></div>
									</TD>
								</TR>
								<TR>
									<TD align="left"></TD>
									<TD align="right">&nbsp;&nbsp;</TD>
								</TR>
							</table>
							<table id="pnlOperations" width="100%" style="BORDER-TOP-STYLE: none; BORDER-RIGHT-STYLE: none; BORDER-LEFT-STYLE: none; BORDER-BOTTOM-STYLE: none">
								<tr>
									<td>
										<INPUT class="InputButton" id="cmdSearch" style="WIDTH: 80px; HEIGHT: 20px" accessKey="e"
											onclick="return ValidateInputs();" type="submit" value="Search" name="cmdSearchBookInvDetails"
											runat="server"><INPUT class="inputbutton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="c"
											onclick="ClearFilter()" type="button" value="Clear" name="cmdClear"> <INPUT class="Inputbutton" id="cmdSave" style="WIDTH: 80px; HEIGHT: 20px" accessKey="S"
											onclick="return validateEntry();" type="submit" value="Save" name="cmdCreateSlipBooks" runat="server">
										<INPUT class="InputButton" id="cmdDelete" style="WIDTH: 80px; HEIGHT: 20px" disabled type="submit"
											value="Delete" runat="server" accesskey="d" NAME="cmdDelete"><INPUT class="Inputbutton" id="cmdCancel" style="WIDTH: 80px; HEIGHT: 20px" accessKey="c"
											onclick="cmdCancel_OnClick();" type="button" value="Cancel" name="cmdCancel"></td>
								</tr>
							</table>
						</td>
					</tr>
				</table>
			</form>
		</div>
	</body>
</HTML>
