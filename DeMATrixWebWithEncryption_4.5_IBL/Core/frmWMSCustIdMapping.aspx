<%@ Page language="c#" Codebehind="frmWMSCustIdMapping.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.Core.frmWMSCustIdMapping" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>frmWMSCustIdMapping</title>
		<meta name="GENERATOR" content="Microsoft Visual Studio .NET 7.1">
		<meta name="CODE_LANGUAGE" content="C#">
		<meta name="vs_defaultClientScript" content="JavaScript">
		<meta name="vs_targetSchema" content="http://schemas.microsoft.com/intellisense/ie5">
		<LINK rel="stylesheet" type="text/css" href="css/eDPBOSS.css">
		<LINK rel="stylesheet" type="text/css" href="css/menu.css">
		<SCRIPT language="Javascript" src="scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/maskcontrols.js"></SCRIPT>
		<script language="javascript">
	
		function bodyOnload()
		{
	
			InitializeMenuArea();
	
			document.getElementById("txtDpId").readOnly=true;
	
			GetDpId();
	
		}
		function GetDpId()
		{	
			if(document.getElementById("optDpCDSL").checked)
			{
				document.getElementById("txtDpId").value=window.parent.frames("Header").document.all('lblCDSLDpId').innerText;
			}
			else
			{
				document.getElementById("txtDpId").value=window.parent.frames("Header").document.all('lblNSDLDpId').innerText;
			}
		}
		function ClearForm()
		{
			document.getElementById("txtClientId").value='';
		
			document.getElementById("txtFinacleFrst").value='';
			document.getElementById("txtEnterpriseFrst").value='';
			
			document.getElementById("txtFinacleScnd").value='';
			document.getElementById("txtEnterpriseScnd").value='';
			
			document.getElementById("txtFinacleThrd").value='';
			document.getElementById("txtEnterpriseThrd").value='';
			
			document.getElementById("txtFinacleFrst").readOnly="true";
			document.getElementById("txtEnterpriseFrst").readOnly="true";
			
			document.getElementById("txtFinacleScnd").readOnly="true";
			document.getElementById("txtEnterpriseScnd").readOnly="true";
			
			document.getElementById("txtFinacleThrd").readOnly="true";
			document.getElementById("txtEnterpriseThrd").readOnly="true";
			
			document.getElementById("DPOnNet").innerText='';
			document.getElementById("lblWMSEnabledOn").innerText='';
			document.getElementById("lblDegreeView").innerText='';
			
			document.getElementById("chkDPOnNet").checked=true;
			document.getElementById("chkWMS").checked=false;
			document.getElementById("chk360DegreeView").checked=false;
			
			
		}
		</script>
	</HEAD>
	<body onload="bodyOnload();">
			<div style="Z-INDEX: 1; POSITION: absolute; VISIBILITY: visible; TOP: 10px; LEFT: 40px">
			<form id="WMS_Client_Mapping" method="post" runat="server">
				<H4>Customer ID Mapping and Linked Services</H4>
				<br/>
				<asp:Label ID="lblMessage" Runat="server" style="color:red" ></asp:Label>
				<table style="WIDTH: 70%">
					<thead>
						<TR>
							<TD>DP</TD>
							<TD align="left" colSpan="2"><INPUT id="optDpCDSL" onclick="GetDpId();ClearForm();" type="radio" CHECKED name="optDp" runat="server">
								<LABEL id="lblDpCDSL" for="optDpCDSL">CDSL</LABEL> <INPUT id="optDpNSDL" onclick="GetDpId();ClearForm();" type="radio" value="optDpNSDL" name="optDp"
									runat="server"> <LABEL id="lblDpNSDL" for="optDpNSDL">NSDL</LABEL>
							</TD>
						</TR>
						<TR>
							<TD>Client Id</TD>
							<TD align="left" colSpan="2"><input type="text" style="WIDTH: 66px; HEIGHT: 20px" id="txtDpId" class="InputText" maxLength="8"
									size="8" name="txtDpId" runat="server"> <input style="WIDTH: 65px; HEIGHT: 20px" id="txtClientId" class="InputText" maxLength="8"
									name="txtClientId" runat="server" size="5"><input type="submit" ID="btnGet" class="InputButton" Runat="server" value="Get" style="MARGIN-LEFT:5px;HEIGHT:20px"></TD>
						</TR>
						<tr>
							<th>
							</th>
							<th align="left">
								Finacle CIF</th>
							<th align="left">
								Enterprise CIF</th></tr>
					</thead>
					<tbody>
						<tr>
							<td>First Holder
							</td>
							<td><input id="txtFinacleFrst" class="InputText" maxLength="15" name="txtFinacleFrst" runat="server"
									style="HEIGHT: 20px">
							</td>
							<td><input id="txtEnterpriseFrst" class="InputText" maxLength="15" name="txtEnterpriseFrst"
									runat="server" style="HEIGHT: 20px">
							</td>
						</tr>
						<tr>
							<td>Second holder
							</td>
							<td><input id="txtFinacleScnd" class="InputText" maxLength="15" name="txtFinacleScnd" runat="server"
									style="HEIGHT: 20px">
							</td>
							<td><input id="txtEnterpriseScnd" class="InputText" maxLength="15" name="txtEnterpriseScnd"
									runat="server" style="HEIGHT: 20px">
							</td>
						</tr>
						<tr>
							<td>Third Holder
							</td>
							<td><input id="txtFinacleThrd" class="InputText" maxLength="15" name="txtFinacleThrd" runat="server"
									style="HEIGHT: 20px">
							</td>
							<td><input id="txtEnterpriseThrd" class="InputText" maxLength="15" name="txtEnterpriseThrd"
									runat="server" style="HEIGHT: 20px">
							</td>
						</tr>
						<tr>
							<td></td>
							<td colSpan="2"></td>
						</tr>
						<TR>
							<TD colSpan="3"><STRONG>Services Availed </STRONG>
							</TD>
						</TR>
						<TR>
							<TD colSpan="3">
								<table style="WIDTH: 392px; HEIGHT: 81px">
									<THEAD>
										<TR>
											<TH>
											</TH>
											<TH style="WIDTH: 282px">
												Service
											</TH>
											<TH style="TEXT-ALIGN: left">
												Enabled On
											</TH>
										</TR>
									</THEAD>
									<TR>
										<TD></TD>
										<TD style="WIDTH: 282px"><INPUT id="chkDPOnNet" style="MARGIN-LEFT: 90px" type="checkbox" name="chkDPOnNet" runat="server">
											<LABEL id="lblDpOnNet" for="chkDpOnNet">Dp On Net</LABEL>
										</TD>
										<TD><SPAN id="DPOnNet" runat="server"></SPAN></TD>
									</TR>
									<TR>
										<TD></TD>
										<TD style="WIDTH: 282px"><INPUT id="chk360DegreeView" style="MARGIN-LEFT: 90px" type="checkbox" name="chk360DegreeView"
												runat="server"> <LABEL id="lbl360DegreeView" for="chk360DegreeView">360 Degree 
												View</LABEL>
										</TD>
										<TD><SPAN id="lblDegreeView" runat="server" style="TEXT-ALIGN: left"></SPAN></TD>
									</TR>
									<TR>
										<TD style="HEIGHT: 2px"></TD>
										<TD style="WIDTH: 282px; HEIGHT: 2px"><INPUT id="chkWMS" style="MARGIN-LEFT: 90px" type="checkbox" name="chkWMS" runat="server">
											<LABEL id="lblWMS" for="chkWMS">WMS</LABEL>
										</TD>
										<TD style="HEIGHT: 2px"><SPAN id="lblWMSEnabledOn" runat="server"></SPAN></TD>
									</TR>
								</table>
							</TD>
						</TR>
						<TR>
							<TD align="right" colSpan="3">
								<input type="submit" runat="server" id="btnSave" value="Save" width="50" NAME="btnSave"
									class="InputButton" style="WIDTH: 80px; HEIGHT: 20px"></TD>
						</TR>
						<TR>
							<TD></TD>
							<TD colSpan="2"></TD>
						</TR>
					</tbody>
				</table>
				<br>
				&nbsp;
			</form>
		</div>
	</body>
</HTML>
