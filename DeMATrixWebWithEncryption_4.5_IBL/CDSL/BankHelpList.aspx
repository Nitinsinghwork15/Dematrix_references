<%@ Page language="c#" Codebehind="BankHelpList.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.BankHelpList" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
  <HEAD>
		<title>WebForm1</title>
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
  </HEAD>
	<body MS_POSITIONING="GridLayout">
		<form id="Form1" method="post" runat="server">
			<TABLE id="Table1" style="Z-INDEX: 101; POSITION: absolute; WIDTH: 529px; HEIGHT: 186px; TOP: 1px; LEFT: 7px" cellSpacing="0" cellPadding="0" width="529" border="0">
				<TR>
					<TD align="center" >
						<TABLE id="Table2" style="BORDER-BOTTOM: black 1px solid; BORDER-LEFT: black 1px solid; WIDTH: 459px; DISPLAY: block; MARGIN-BOTTOM: 12px; HEIGHT: 103px; BORDER-TOP: black 1px solid; BORDER-RIGHT: black 1px solid" cellSpacing="0" cellPadding="0" width="459" align="left" border="0">
							<TBODY >
								<TR>
									<TD style="HEIGHT: 14px" vAlign="top" align="center" colSpan="2">
										<asp:Label id="lblMessage" runat="server" ForeColor="Red" Width="411px"></asp:Label></TD>
								</TR>
								<TR>
									<TD vAlign="top" align="right"><FONT face="Verdana" size="2">Search:</FONT></TD>
									<TD>&nbsp; <INPUT class="inputText" id="txtSearchText" style="WIDTH: 242px; HEIGHT: 17px" size="35" name="txtSearchText" runat="server">&nbsp;&nbsp;</TD>
								</TR>
								<TR>
									<TD vAlign="top" align="right"><FONT size="2">By:</FONT></TD>
									<TD><INPUT id="optBankName" type="radio" CHECKED value="BANK_NAME" name="optSearchBy" runat="server">&nbsp;Name&nbsp; 
										<INPUT id="optBranchCode" type="radio" value="BANK_CODE" name="optSearchBy" runat="server">&nbsp;Bank Code&nbsp;
										<INPUT id="optIFSCCode" type="radio" value="IFSC" name="optSearchBy" runat="server">&nbsp;IFSC&nbsp;
										<!-- Remove comment when MICR Need to Search <INPUT id="optMICR" type="radio" value="MICR" name="optSearchBy" runat="server" >&nbsp;MICR&nbsp;</TD>-->
								<TR>
									<TD vAlign="top" align="right"></TD>
									<TD><INPUT language="javascript" class="InputButton" id="cmdSearchBtn" style="WIDTH: 90px; HEIGHT: 20px" type="button" value="Search" name="cmdSearchBtn" runat="server" accessKey="E">&nbsp;
										<INPUT language="javascript" class="InputButton" id="cmdCloseBtn" style="WIDTH: 90px; HEIGHT: 20px" onclick="window.close();" type="button" value="Close" name="cmdCloseBtn">
										<INPUT class="inputText" id="SearchTxt" type="hidden" runat="server"> <INPUT class="inputText" id="SearchParam" type="hidden" name="SearchParam" runat="server">&nbsp;<BR>
									</TD>
								</TR>
							</TBODY>
						</TABLE>
					</TD>
				</TR>
				<TR>
					<TD>&nbsp;
						<asp:button id="cmdFirst" runat="server" Width="20px" Visible="False" Text="<<" CssClass="inputButton" Height="20px" accessKey="["></asp:button>&nbsp;
						<asp:button id="cmdprev" runat="server" CssClass="inputButton" Width="20px" Text="<" Visible="False" Height="20px" accessKey=","></asp:button>
						<asp:label id="lblPageDetails" runat="server" Width="144px"></asp:label>&nbsp;
						<asp:button id="cmdnext" runat="server" CssClass="inputButton" Width="20px" Text=">" Visible="False" Height="20px" accessKey="."></asp:button>&nbsp;
						<asp:button id="cmdLast" runat="server" Width="20px" Visible="False" Text=">>" CssClass="inputButton" Height="20px" accessKey="]"></asp:button>&nbsp;
						<asp:label id="lblTotRecs" runat="server" Width="136px"></asp:label><INPUT class="inputText" id="currentpg" style="WIDTH: 87px; HEIGHT: 17px" type="hidden" size="9" runat="server">&nbsp;
						<INPUT id="hdnLastPage" style="WIDTH: 24px; HEIGHT: 16px" type="hidden" size="1" name="Hidden1" runat="server"></TD>
				</TR>
				<TR>
					<TD><asp:xml id="Xml1" runat="server" TransformSource="css/BankHelpList.xslt"></asp:xml></TD>
				</TR>
		</TABLE>
	</form>
	</body>
</HTML>
