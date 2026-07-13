<%@ Page language="c#" Codebehind="IFSCHelpList.aspx.cs" AutoEventWireup="false" Inherits="xmltestbsb.IFSCHelpList" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>IFSC Help List</title>
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
	</HEAD>
	<body>
		<form id="Form1" method="post" runat="server">
			<TABLE id="Table1" style="Z-INDEX: 101; LEFT: 8px; WIDTH: 463px; POSITION: absolute; TOP: 32px; HEIGHT: 166px"
				cellSpacing="0" cellPadding="0" width="463" border="0">
				<TR>
					<TD align="center" rowSpan="1" style="HEIGHT: 120px">
						<TABLE class="" id="Table2" style="BORDER-RIGHT: black 1px solid; BORDER-TOP: black 1px solid; DISPLAY: block; MARGIN-BOTTOM: 12px; BORDER-LEFT: black 1px solid; WIDTH: 100%; BORDER-BOTTOM: black 1px solid; HEIGHT: 137px"
							cellSpacing="0" cellPadding="0" width="100%" align="left" border="0">
							<TBODY class="">
								<TR>
									<TD style="HEIGHT: 14px" vAlign="top" align="center" colSpan="2">
										<asp:Label id="lblMessage" runat="server" ForeColor="Red" Width="411px"></asp:Label></TD>
								</TR>
								<TR>
									<TD vAlign="top" align="right" style="HEIGHT: 19px"><FONT face="Verdana" size="2">Search:</FONT></TD>
									<TD style="HEIGHT: 19px">&nbsp; <INPUT class="inputText" id="txtSearchText" style="WIDTH: 242px; HEIGHT: 20px" size="35"
											name="txtSearchText" runat="server" maxLength="36">
									</TD>
								</TR>
								<TR>
									<TD style="HEIGHT: 19px" vAlign="top" align="right"></TD>
									<TD style="HEIGHT: 19px"></TD>
								</TR>
								<TR>
									<TD vAlign="top" align="right" style="HEIGHT: 15px"><FONT size="2">By:</FONT></TD>
									<TD style="HEIGHT: 15px"><INPUT id="optIFSCCode" type="radio" value="IFSC_CODE" name="optSearchBy" runat="server"
											CHECKED>&nbsp;IFSC </OPTION><INPUT id="optBankCode" type="radio" value="BANK_CODE" name="optSearchBy" runat="server">&nbsp;Bank 
										Code </OPTION><INPUT id="optBankName" type="radio" value="BANK_NAME" name="optSearchBy" runat="server">&nbsp;Bank 
										Name&nbsp;</OPTION><INPUT id="optBranchName" type="radio" value="BRANCH" name="optSearchBy" runat="server">&nbsp;Branch 
										Name</OPTION> <INPUT id="optmicr" type="radio" value="AREA" name="optSearchBy" runat="server">MICR
									</TD>
					</TD>
				</TR>
				<TR>
					<TD style="HEIGHT: 18px" vAlign="top" align="right"></TD>
					<TD style="HEIGHT: 18px"></TD>
				</TR>
				<TR>
					<TD vAlign="top" align="right" colSpan="2">
						<INPUT class="inputText" id="SearchParam" type="hidden" name="SearchParam" runat="server">
						<INPUT class="inputText" id="SearchTxt" type="hidden" runat="server"> <INPUT language="javascript" class="InputButton" id="cmdSearchBtn" style="WIDTH: 90px; HEIGHT: 20px"
							type="button" value="Search" name="cmdSearchBtn" runat="server" accessKey="e">&nbsp;
						<INPUT language="javascript" class="InputButton" id="cmdCloseBtn" style="WIDTH: 90px; HEIGHT: 20px"
							onclick="window.close();" type="button" value="Close" name="cmdCloseBtn" accessKey="c">&nbsp;</TD>
				</TR>
			</TABLE>
			</TD></TR>
			<TR>
				<TD>&nbsp;
					<asp:button id="cmdFirst" accessKey="[" runat="server" Width="20px" Height="20px" CssClass="inputButton"
						Text="<<" Visible="False"></asp:button>&nbsp;
					<asp:button id="cmdprev" runat="server" CssClass="inputButton" Width="20px" Text="<" Visible="False"
						Height="20px" accessKey=","></asp:button>&nbsp;
					<asp:Label id="lblPageStatus" runat="server" Width="152px"></asp:Label>&nbsp;
					<asp:button id="cmdnext" runat="server" CssClass="inputButton" Width="20px" Text=">" Visible="False"
						Height="20px" accessKey="."></asp:button>&nbsp;
					<asp:button id="cmdLast" accessKey="]" runat="server" Width="20px" Height="20px" CssClass="inputButton"
						Text=">>" Visible="False"></asp:button>&nbsp;
					<asp:Label id="lblNumberOfRecs" runat="server" Width="168px"></asp:Label>&nbsp;<INPUT class="inputText" id="currentpg" style="WIDTH: 24px; HEIGHT: 17px" type="hidden"
						size="1" runat="server">&nbsp; <INPUT class="inputText" id="hdnLastPage" style="WIDTH: 16px; HEIGHT: 17px" type="hidden"
						size="1" value="-1" name="hdnLastPage" runat="server"></TD>
			</TR>
			<TR>
				<TD><asp:xml id="Xml1" runat="server" TransformSource="css/IFSCHelpList.xslt"></asp:xml></TD>
			</TR>
			</TBODY></TABLE>
			<asp:label id="lbltitle" style="Z-INDEX: 103; LEFT: 8px; POSITION: absolute; TOP: 8px" runat="server"
				Width="360px" CssClass="pagetitle">IFSC Bank Help List</asp:label></form>
	</body>
</HTML>
