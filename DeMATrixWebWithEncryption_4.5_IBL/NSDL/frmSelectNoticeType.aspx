<%@ Page language="c#" Codebehind="frmSelectNoticeType.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.frmSelectNoticeType" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>frmSelectNoticeType</title>
		<meta content="Microsoft Visual Studio .NET 7.1" name="GENERATOR">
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
		
		
		function body_onload()
		{			
			
			/*var oArgrequest = window.dialogArguments;
			
			if (oArgrequest != null && typeof(oArgrequest) != "undefined" && typeof(oArgrequest) != "unknown")	
			{
			    
			document.all("hdnProcessType").value = oArgrequest.ProcessType;
			alert(oArgrequest.ProcessType);
			document.all("hdnBranchType").value = oArgrequest.BranchType;
			document.all("hdnBranch").value = oArgrequest.Branch;
			
			
			document.all("hdnClientCriteria").value = oArgrequest.ClientCriteria;
			document.all("hdnFromClientId").value = oArgrequest.FromClientID;
			document.all("hdnToClientId").value = oArgrequest.ToClientID;
			document.all("hdnCSVClient").value = oArgrequest.CSVClient;
			   
			document.all("hdnAmountCriteria").value = oArgrequest.AmountCriteria;
			document.all("hdnAmtLesserGreater").value = oArgrequest.AmountLesserGreater;
			document.all("hdnFromAmount").value = oArgrequest.FromAmount;
			document.all("hdnToAmount").value = oArgrequest.ToAmount;
			   
			document.all("hdnOutstandingDaysCriteria").value = oArgrequest.OutstandingDaysCriteria;
			document.all("hdnODaysLesserGreater").value = oArgrequest.OutstandingDaysLessGreater;
			document.all("hdnFromODays").value = oArgrequest.FromOutstandingDays;
			document.all("hdnToODays").value = oArgrequest.ToOutstandingDays;
			    
			document.all("hdnBankAcctNo").value = oArgrequest.BankAcctNo;
			document.all("hdnNoticeFlag").value = oArgrequest.NoticeType;
			document.all("hdnNoticeCriteriaDate").value = oArgrequest.NoticeCriteriaDate;
			document.all("hdnRemarks").value = oArgrequest.Remarks;
			document.all("hdnDueDate").value = oArgrequest.DueDate;
			
			}
			if(document.all("hdnCount").value == "")
			{
				
			}*/
		}
	
	
		</script>
	</HEAD>
	<body onload="body_onload()">
		<form id="form1" style="POSITION: relative" method="post" runat="server" MS_POSITIONING="GridLayout">
			<table width="480" align="center" border="1">
				<tr>
					<td align="center"><asp:label id="Label1" runat="server" CssClass="pageTitle" Font-Size="X-Small" Font-Bold="True"
							Width="344px">Notice Type Selection For Clients</asp:label></td>
				</tr>
				<tr>
					<td><asp:xml id="XmlSetNoticeType" runat="server" TransformSource="css/SetNoticeTypeToClient.xslt"
							DocumentSource=""></asp:xml></td>
				</tr>
				<TR>
					<td>
						<TABLE id="pnlSearch" style="BORDER-RIGHT: lightsteelblue 1px solid; BORDER-TOP: lightsteelblue 1px solid; BORDER-LEFT: lightsteelblue 1px solid; BORDER-BOTTOM: lightsteelblue 1px solid"
							cellSpacing="0" cellPadding="0" width="100%" border="1" runat="server">
							<TR>
								<TD style="HEIGHT: 21px"><asp:button id="cmdFirst" tabIndex="9" runat="server" CssClass="InputButton" Width="20px" Height="20px"
										Text="<<"></asp:button><asp:button id="CmdPrev" accessKey="," tabIndex="10" runat="server" CssClass="Inputbutton" Width="20px"
										Height="20px" Text="<" CausesValidation="False"></asp:button>&nbsp;Page
									<asp:label id="currentpg" runat="server" Width="21px">1</asp:label>of&nbsp;
									<asp:label id="TotalPg" runat="server" Width="23px">1</asp:label>&nbsp;
									<asp:button id="cmdNext" accessKey="." tabIndex="11" runat="server" CssClass="Inputbutton" Width="20px"
										Height="20px" Text=">" CausesValidation="False"></asp:button><asp:button id="cmdLast" accessKey="]" tabIndex="12" runat="server" CssClass="InputButton" Width="20px"
										Height="20px" Text=">>"></asp:button>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<INPUT class="inputbutton" id="cmdSubmit" style="WIDTH: 80px; HEIGHT: 20px" accessKey="U"
										tabIndex="4" type="submit" value="Submit" name="cmdSubmit" runat="server">&nbsp;
								</TD>
							</TR>
							<TR>
								<TD style="HEIGHT: 21px"><asp:label id="lblMessage" runat="server" Width="378px"></asp:label></TD>
							</TR>
						</TABLE>
						<INPUT id="hdnProcessType" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" runat="server"
							NAME="hdnProcessType"><INPUT id="hdnBranchType" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="Hidden1"
							runat="server"><INPUT id="hdnBranch" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="Hidden1"
							runat="server"><INPUT id="hdnClientCriteria" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1"
							name="Hidden1" runat="server"><INPUT id="hdnFromClientId" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="Hidden1"
							runat="server"><INPUT id="hdnToClientId" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="Hidden1"
							runat="server"><INPUT id="hdnCSVClient" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="Hidden1"
							runat="server"><INPUT id="hdnAmountCriteria" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1"
							name="Hidden1" runat="server"><INPUT id="hdnAmtLesserGreater" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1"
							name="Hidden1" runat="server"><INPUT id="hdnFromAmount" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="Hidden1"
							runat="server"><INPUT id="hdnToAmount" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="Hidden1"
							runat="server"><INPUT id="hdnOutstandingDaysCriteria" style="WIDTH: 16px; HEIGHT: 19px" type="hidden"
							size="1" name="Hidden1" runat="server"><INPUT id="hdnODaysLesserGreater" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1"
							name="Hidden1" runat="server"><INPUT id="hdnFromODays" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="Hidden1"
							runat="server"><INPUT id="hdnToODays" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="Hidden1"
							runat="server"><INPUT id="hdnBankAcctNo" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="Hidden1"
							runat="server"><INPUT id="hdnNoticeFlag" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="Hidden1"
							runat="server"><INPUT id="hdnNoticeCriteriaDate" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1"
							name="Hidden1" runat="server"><INPUT id="hdnRemarks" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="Hidden1"
							runat="server"><INPUT id="hdnDueDate" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="Hidden1"
							runat="server"><INPUT id="hdnCount" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="Hidden1"
							runat="server">&nbsp;&nbsp; <INPUT id="hdnClientCSV" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="Hidden1"
							runat="server"></td>
				</TR>
			</table>
			<br>
			<br>
		</form>
	</body>
</HTML>
