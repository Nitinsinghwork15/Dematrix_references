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
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<script>
		function body_onload()
		{
			var oArgrequest = window.dialogArguments;		
			if (oArgrequest != null && typeof(oArgrequest) != "undefined" && typeof(oArgrequest) != "unknown")	
			{
				if(oArgrequest.IsFranchisee == "Y")
				{
					document.all("chkFranchisee").checked=true;
					document.all("chkFranchisee").disabled=true;
					document.all("txtFranchisee").value="Y";
				}
			}
			//else
			//	document.all("txtFranchisee").value="N";
			
		}
		function setFranchiseeValue()
		{
			if(document.all("chkFranchisee").checked==true)
				document.all("txtFranchisee").value="Y";
			else
				document.all("txtFranchisee").value="N";
		}
		</script>
</HEAD>
	<body onload="body_onload();">
		<form id="Form1" method="post" runat="server">
			<TABLE id="Table1" style="Z-INDEX: 101; LEFT: 8px; WIDTH: 512px; POSITION: absolute; TOP: 32px; HEIGHT: 234px"
				cellSpacing="0" cellPadding="0" width="512" border="0">
				<TR>
					<TD align="center" rowSpan="1">
						<TABLE class="" id="Table2" style="BORDER-RIGHT: black 1px solid; BORDER-TOP: black 1px solid; DISPLAY: block; MARGIN-BOTTOM: 12px; BORDER-LEFT: black 1px solid; WIDTH: 512px; BORDER-BOTTOM: black 1px solid; HEIGHT: 112px"
							cellSpacing="0" cellPadding="0" width="512" align="left" border="0">
							<TBODY class="">
								<TR>
									<TD style="HEIGHT: 14px" vAlign="top" align="center" colSpan="2">
										<asp:Label id="lblMessage" runat="server" ForeColor="Red" Width="411px"></asp:Label></TD>
								</TR>
								<TR>
									<TD vAlign="top" align="right" style="HEIGHT: 29px"><FONT face="Verdana" size="2">Search:</FONT></TD>
									<TD style="HEIGHT: 29px">&nbsp; <INPUT class="inputText" id="txtSearchText" style="WIDTH: 242px; HEIGHT: 20px" size="35"
											name="txtSearchText" runat="server" maxLength="36">&nbsp;&nbsp; <INPUT id="chkFranchisee" type="checkbox" name="chkFranchisee" runat="server" onclick="setFranchiseeValue();"
											accessKey="f">
										<DIV style="DISPLAY: inline; WIDTH: 105px; HEIGHT: 16px" ms_positioning="FlowLayout">Only 
											Franchise</DIV>
									</TD>
								</TR>
								<TR>
									<TD vAlign="top" align="right" style="HEIGHT: 30px"><FONT size="2">By:</FONT></TD>
									<TD style="HEIGHT: 30px"><INPUT id="optBankName" type="radio" CHECKED value="NAME" name="optSearchBy" runat="server">Bank Name&nbsp; </OPTION><INPUT id="optBranchCode" type="radio" value="CODE" name="optSearchBy" runat="server">&nbsp;Branch Code </OPTION><INPUT id="optBranchName" type="radio" value="BRANCH" name="optSearchBy" runat="server">&nbsp;Branch</OPTION> 
										Name <INPUT id="optmicr" type="radio" value="AREA" name="optSearchBy" runat="server"> MICR&nbsp;<INPUT id=optIFSC type=radio value=IFSC 
            name=optSearchBy runat="server">
										&nbsp;IFSC <INPUT id="txtFranchisee" style="DISPLAY: none; WIDTH: 12px; HEIGHT: 19px" type="text"
											size="1" name="txtFranchisee" runat="server" value="N">
										<BR>
										&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</TD>
					</TD>
				</TR>
				<TR>
					<TD vAlign="top" align="right" colSpan="2">
						<INPUT class="inputText" id="SearchParam" type="hidden" name="SearchParam" runat="server">
						<INPUT class="inputText" id="SearchTxt" type="hidden" runat="server"> <INPUT language="javascript" class="InputButton" id="cmdSearchBtn" style="WIDTH: 90px; HEIGHT: 20px"
							type="button" value="Search" name="cmdSearchBtn" runat="server" accessKey="e">&nbsp;
						<INPUT language="javascript" class="InputButton" id="cmdCloseBtn" style="WIDTH: 90px; HEIGHT: 20px"
							onclick="window.close();" type="button" value="Close" name="cmdCloseBtn" accessKey="c">&nbsp;</TD>
				</TR>
			</TABLE></TD></TR>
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
				<TD><asp:xml id="Xml1" runat="server" TransformSource="css/BankHelpList.xslt"></asp:xml></TD>
			</TR></TBODY></TABLE>
			<asp:label id="lbltitle" style="Z-INDEX: 103; LEFT: 8px; POSITION: absolute; TOP: 8px" runat="server"
				Width="360px" CssClass="pagetitle">Bank Branch Help List</asp:label></form>
	</body>
</HTML>
