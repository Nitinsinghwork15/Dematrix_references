<%@ Page language="c#" Codebehind="BankHelpList.aspx.cs" AutoEventWireup="false" Inherits="xmltestbsb.WebForm1" %>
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
			<TABLE id="Table1" style="Z-INDEX: 101; LEFT: -2px; WIDTH: 632px; POSITION: absolute; TOP: 4px; HEIGHT: 132px" cellSpacing="0" cellPadding="0" width="632" border="0">
				<TR>
					<TD>
						<TABLE class="" id="Table2" style="BORDER-RIGHT: black 1px solid; BORDER-TOP: black 1px solid; DISPLAY: block; MARGIN-BOTTOM: 12px; BORDER-LEFT: black 1px solid; WIDTH: 579px; BORDER-BOTTOM: black 1px solid; HEIGHT: 85px" cellSpacing="0" cellPadding="0" width="579" align="left" border="0">
							<TBODY class="">
								<TR>
									<TD vAlign="top" align="right"><FONT face="Verdana" size="2">Search:</FONT></TD>
									<TD>&nbsp; <INPUT class="inputText" id="txtSearchText" style="WIDTH: 242px; HEIGHT: 17px" size="35" name="txtSearchText" runat="server">&nbsp;&nbsp;</TD>
								</TR>
								<TR>
									<TD vAlign="top" align="right"><FONT size="2">By:</FONT></TD>
									<TD><INPUT id="optBankName" type="radio" CHECKED value="NAME" name="optSearchBy" runat="server">Bank 
										Name&nbsp; </OPTION><INPUT id="optBranchCode" type="radio" value="CODE" name="optSearchBy" runat="server">&nbsp;Branch 
										Code </OPTION><INPUT id="optBranchName" type="radio" value="BRANCH" name="optSearchBy" runat="server">&nbsp;Branch</OPTION> 
										Name <INPUT id="optmicr" type="radio" value="AREA" name="optSearchBy" runat="server">MICR_Number&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<BR>
										&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</TD>
					</TD>
				</TR>
				<TR>
					<TD vAlign="top" align="right"></TD>
					<TD><INPUT language="javascript" class="InputButton" id="cmdSearchBtn" style="WIDTH: 58px; HEIGHT: 21px" type="button" value="Search" name="cmdSearchBtn" runat="server">&nbsp;
						<INPUT language="javascript" class="InputButton" id="cmdCloseBtn" style="WIDTH: 50px; HEIGHT: 21px" onclick="window.close();" type="button" value="Close" name="cmdCloseBtn">
						<INPUT class="inputText" id="SearchTxt" type="hidden" runat="server"> <INPUT class="inputText" id="SearchParam" type="hidden" name="SearchParam" runat="server"><BR>
					</TD>
				</TR>
				<TR>
					<TD vAlign="top" align="right"></TD>
					<TD align="middle">&nbsp;
						<asp:button id="cmdprev" runat="server" CssClass="inputButton" Width="31px" Text="<<"></asp:button>&nbsp;&nbsp;
						<asp:button id="cmdnext" runat="server" CssClass="inputButton" Width="29px" Text=">>"></asp:button><INPUT class="inputText" id="currentpg" style="WIDTH: 87px; HEIGHT: 17px" type="hidden" size="9" runat="server"></TD>
				</TR>
			</TABLE>
			</TD></TR>
			<TR>
				<TD><asp:xml id="Xml1" runat="server" TransformSource="css/BankHelpList.xslt"></asp:xml></TD>
			</TR>
			</TBODY></TABLE></form>
	</body>
</HTML>
