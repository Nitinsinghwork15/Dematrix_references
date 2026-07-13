<%@ Page language="c#" Codebehind="FRM_KYCComplianceDetails.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.FRM_KYCComplianceDetails" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>KYC Compliance Report</title> 
		<!-- <meta content=False name=vs_snapToGrid>
<meta content=True name=vs_showGrid> -->
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/tabsheet.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/IndividualAccnt.js"></SCRIPT>
		<script language="javascript">
		function body_onload()
		{
			oArgrequest = window.dialogArguments;	
			document.all("txtClientId").value = oArgrequest.ClientId;
			document.all("txtAcctId").value = oArgrequest.AcctId;
			document.all("txtFirstHolderName").value = oArgrequest.FirstHolderName;
			document.all("txtSecondHolderName").value = oArgrequest.SecondHolderName;
			document.all("txtThirdHolderName").value = oArgrequest.ThirdHolderName;	
			
			if(document.all("txtSecondHolderName").value == "")
			{
				document.all("tdSecondHldrAddress1").style.display = "none";
				document.all("tdSecondHldrAddress2").style.display = "none";
				document.all("tdSecondHldrId1").style.display = "none";
				document.all("tdSecondHldrId2").style.display = "none";
			}
			
			if(document.all("txtThirdHolderName").value == "")
			{
				document.all("tdThirdHldrAddress1").style.display = "none";
				document.all("tdThirdHldrAddress2").style.display = "none";
				document.all("tdThirdHldrId1").style.display = "none";
				document.all("tdThirdHldrId2").style.display = "none";
			}
			
			
			if(document.all("optCompliantYes").checked == true)
				EnableDisableFilters(document.all("optCompliantYes"));
				
			if(document.all("optCompliantNo").checked == true)
				EnableDisableFilters(document.all("optCompliantNo"));
				
			if(document.all("hdnClientIdFlag").value == "")
			{
				document.all("hdnClientIdFlag").value="N";  			
				document.Form1.submit();
			}
			
		}
		function EnableDisableFilters(evt)
		{
			if(evt.id == "optCompliantYes")
			{
				document.all("txtReason").value = "";
				document.all("txtReason").readOnly = true;
			}
		
			if(evt.id == "optCompliantNo")
				document.all("txtReason").readOnly = false;
			
				
				
		}
		function cmdClose_Onclick()
		{
			window.close(); 
		}
		
		</script>
	</HEAD>
	<body onload="body_onload();">
		<form id="Form1" method="post" runat="server">
			<table>
				<TBODY>
					<tr>
						<td><asp:label id="lblTitle" runat="server" BackColor="Transparent" CssClass="pagetitle" Width="264px">KYC Compliance Details</asp:label><INPUT id="hdnSessionUserId" style="WIDTH: 16px; HEIGHT: 20px" type="hidden" size="1" name="Hidden1"
								runat="server">
						</td>
					</tr>
					<tr>
						<td></td>
					</tr>
				</TBODY>
			</table>
			<TABLE id="Table1" style="BORDER-RIGHT: black 1px solid; BORDER-TOP: black 1px solid; BORDER-LEFT: black 1px solid;  BORDER-BOTTOM: black 1px solid; "
				cellSpacing="0" cellPadding="0" border="0">
				<TR>
					<td>Client Id
					</td>
					<td style="WIDTH: 310px"><INPUT class="inputtext" id="txtClientId" style="WIDTH: 80px; HEIGHT: 20px" readOnly type="text"
							maxLength="8" size="9" name="txtClientId" runat="server"> Account Id <INPUT class="inputtext" id="txtAcctId" style="WIDTH: 80px; HEIGHT: 20px" readOnly type="text"
							maxLength="8" size="9" name="txtAcctId" runat="server">
					</td>
				</TR>
				<tr>
					<td>First Holder Name
					</td>
					<td><INPUT class="inputtext" id="txtFirstHolderName" style="WIDTH: 280px; HEIGHT: 20px" readOnly
							type="text" maxLengt="50" size="41" name="txtFirstHolderName" runat="server">
					</td>
				</tr>
				<tr>
					<td>Second Holder Name
					</td>
					<td><INPUT class="inputtext" id="txtSecondHolderName" style="WIDTH: 280px; HEIGHT: 20px" readOnly
							type="text" maxLength="50" size="41" name="txtSecondHolderName" runat="server">
					</td>
				</tr>
				<tr>
					<td>Third Holder Name
					</td>
					<td><INPUT class="inputtext" id="txtThirdHolderName" style="WIDTH: 280px; HEIGHT: 20px" readOnly
							type="text" maxLength="50" size="41" name="txtThirdHolderName" runat="server">
					</td>
				</tr>
				<tr>
					<td>KYC Compliant&nbsp;
					</td>
					<td><INPUT id="optCompliantYes" onclick="EnableDisableFilters(this)" type="radio" CHECKED value=""
							name="optKYCCompliant" runat="server"> Yes&nbsp; <INPUT id="optCompliantNo" onclick="EnableDisableFilters(this)" type="radio" value="" name="optKYCCompliant"
							runat="server"> No
					</td>
				</tr>
				<tr>
					<td>Non Compliance Reason
					</td>
					<td><INPUT class="inputtext" id="txtReason" style="WIDTH: 280px; HEIGHT: 20px" type="text"
							maxLength="255" size="41" name="txtReason" runat="server">
					</td>
				</tr>
				<tr>
					<td><STRONG>First Holder Proof Of&nbsp;Identity&nbsp;</STRONG><STRONG> </STRONG>
					</td>
					<td>1<SELECT id="lstProofId1" style="WIDTH: 129px" tabIndex="7" name="lstProofId1" runat="server"></SELECT>
						&nbsp;&nbsp;&nbsp;2<SELECT id="lstProofId2" style="WIDTH: 129px" tabIndex="7" name="lstProofId2" runat="server"></SELECT>
					</td>
				</tr>
				<tr>
					<td align="left">(Other)&nbsp;
					</td>
					<td><INPUT class="inputtext" id="txtProofIDOther" style="WIDTH: 280px; HEIGHT: 20px" type="text"
							maxLength="255" size="41" name="txtProofIDOther" runat="server">
					</td>
				</tr>
				<tr>
					<td><STRONG>First Holder Proof Of Address</STRONG>
						<BR>
					</td>
					<td style="HEIGHT: 23px">1<SELECT id="lstProofAddrs1" style="WIDTH: 129px" tabIndex="7" name="lstProofAddrs1" runat="server"></SELECT>
						&nbsp; &nbsp;2
						<SELECT id="lstProofAddrs2" style="WIDTH: 129px" tabIndex="7" name="lstProofAddrs2" runat="server">
						</SELECT>
					</td>
				</tr>
				<tr>
					<td align="left">(Other)&nbsp;
					</td>
					<td><INPUT class="inputtext" id="txtProofAddrsOther" style="WIDTH: 280px; HEIGHT: 20px" type="text"
							maxLength="255" size="41" name="txtProofAddrsOther" runat="server">
					</td>
				</tr>
				<TR id="tdSecondHldrId1">
					<TD align="left" style="WIDTH: 310px"><STRONG>Second Holder Proof Of&nbsp;Identity </STRONG>
					</TD>
					<TD style="HEIGHT: 14px">1<SELECT id="lstSHdrProofId1" style="WIDTH: 129px" tabIndex="7" name="lstSHdrProofId1" runat="server"></SELECT>
						&nbsp; &nbsp;2
						<SELECT id="lstSHdrProofId2" style="WIDTH: 129px" tabIndex="7" name="lstSHdrProofId2" runat="server">
						</SELECT></TD>
				</TR>
				<TR id="tdSecondHldrId2">
					<TD align="left">(Other)</TD>
					<TD><INPUT class="inputtext" id="txtSHdrProofIDOther" style="WIDTH: 280px; HEIGHT: 20px" type="text"
							maxLength="255" size="41" name="txtSHdrProofIDOther" runat="server"></TD>
				</TR>
				<TR id="tdSecondHldrAddress1">
					<TD align="left"><STRONG>Second Holder Proof Of Address </STRONG>
						<BR>
					</TD>
					<TD style="HEIGHT: 19px">1&nbsp;<SELECT id="lstSHldrProofAddrs1" style="WIDTH: 129px" tabIndex="7" name="lstSHldrProofAddrs1"
							runat="server"></SELECT>
						&nbsp; 2&nbsp;
						<SELECT id="lstSHldrProofAddrs2" style="WIDTH: 129px" tabIndex="7" name="lstSHldrProofAddrs2"
							runat="server">
						</SELECT></TD>
				</TR>
				<TR id="tdSecondHldrAddress2">
					<TD align="left">(Other)</TD>
					<TD><INPUT class="inputtext" id="txtSHldrProofAddrsOther" style="WIDTH: 280px; HEIGHT: 20px"
							type="text" maxLength="255" size="41" name="txtSHldrProofAddrsOther" runat="server"></TD>
				</TR>
				<TR id="tdThirdHldrId1" style="WIDTH: 310px">
					<TD align="left"><STRONG>Third Holder Proof Of&nbsp;Identity</STRONG></TD>
					<TD>1<SELECT id="lstTHdrProofId1" style="WIDTH: 129px" tabIndex="7" name="lstTHdrProofId1" runat="server"></SELECT>
						&nbsp;2&nbsp;&nbsp;
						<SELECT id="lstTHdrProofId2" style="WIDTH: 129px" tabIndex="7" name="lstTHdrProofId2" runat="server">
						</SELECT></TD>
				</TR>
				<TR id="tdThirdHldrId2">
					<TD align="left">(Other)</TD>
					<TD><INPUT class="inputtext" id="txtTHdrProofIDOther" style="WIDTH: 280px; HEIGHT: 20px" type="text"
							maxLength="255" size="41" name="txtSHdrProofIDOther" runat="server"></TD>
				</TR>
				<TR id="tdThirdHldrAddress1">
					<TD align="left"><STRONG>Third Holder Proof Of Address</STRONG></TD>
					<TD>1<SELECT id="lstTHldrProofAddrs1" style="WIDTH: 129px" tabIndex="7" name="lstTHldrProofAddrs1"
							runat="server"></SELECT>
						&nbsp; 2&nbsp;
						<SELECT id="lstTHldrProofAddrs2" style="WIDTH: 129px" tabIndex="7" name="lstTHldrProofAddrs1"
							runat="server">
						</SELECT></TD>
				</TR>
				<TR id="tdThirdHldrAddress2">
					<TD align="left">(Other)</TD>
					<TD><INPUT class="inputtext" id="txtTHldrProofAddrsOther" style="WIDTH: 280px; HEIGHT: 20px"
							type="text" maxLength="255" size="41" name="txtSHldrProofAddrsOther" runat="server"></TD>
				</TR>
				<tr>
					<td>Entry By
					</td>
					<td style="WIDTH: 310px"><INPUT class="inputtext" id="txtEntryBy" style="WIDTH: 88px; HEIGHT: 20px" readOnly type="text"
							maxLength="8" size="9" name="txtEntryBy" runat="server"> Entry On <INPUT class="inputtext" id="txtEntryOn" style="WIDTH: 80px; HEIGHT: 20px" readOnly type="text"
							maxLength="10" size="8" name="txtEntryOn" runat="server">
					</td>
				</tr>
				<TR>
					<TD style="WIDTH: 163px"></TD>
					<TD style="WIDTH: 310px" align="right"><INPUT id="hdnClientIdFlag" style="WIDTH: 16px; HEIGHT: 20px" type="hidden" size="1" name="hdnClientIdFlag"
							runat="server"> <INPUT id="hdnIsClientIdPresent" style="WIDTH: 16px; HEIGHT: 20px" type="hidden" size="1"
							name="hdnIsClientIdPresent" runat="server"> <INPUT class="InputButton" id="cmdSave" style="WIDTH: 80px; HEIGHT: 20px" type="button"
							value="Save" name="cmdSave" runat="server"> <INPUT class="InputButton" id="cmdClose" style="WIDTH: 80px; HEIGHT: 20px" onclick="cmdClose_Onclick();"
							type="button" value="Close" name="cmdClose"></TD>
				</TR>
				<tr>
					<td align="right" colSpan="4">&nbsp;&nbsp;&nbsp;&nbsp;
					</td>
				</tr>
			</TABLE>
		</form>
		</TR></TBODY></TABLE></FORM>
	</body>
</HTML>
