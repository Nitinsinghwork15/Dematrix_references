<%@ Page language="c#" Codebehind="INST_Activity.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.INST_Activity" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>INST_Activity</title>
		<meta name="GENERATOR" Content="Microsoft Visual Studio 7.0">
		<meta name="CODE_LANGUAGE" Content="C#">
		<meta name="vs_defaultClientScript" content="JavaScript">
		<meta name="vs_targetSchema" content="http://schemas.microsoft.com/intellisense/ie5">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
	</HEAD>
	<body MS_POSITIONING="GridLayout">
		<form id="INST_Activity" method="post" runat="server">
			<INPUT id="cmdShowFltrPanel" style="Z-INDEX: 101; LEFT: 8px; WIDTH: 24px; POSITION: absolute; TOP: 8px; HEIGHT: 24px" type="button" value="+" class="inputbutton">
			<TABLE id="Table1" style="Z-INDEX: 102; LEFT: 8px; WIDTH: 576px; POSITION: absolute; TOP: 32px; HEIGHT: 64px" cellSpacing="1" cellPadding="1" width="576" border="1">
				<TR>
					<TD></TD>
					<TD></TD>
					<TD></TD>
					<TD></TD>
					<TD></TD>
				</TR>
				<TR>
					<TD>Entry By</TD>
					<TD></TD>
					<TD>
						<INPUT type="text"></TD>
					<TD>
						<INPUT class="InputButton" id="cmdSearchUser" style="WIDTH: 26px; HEIGHT: 20px" type="button" value="..."></TD>
					<TD></TD>
				</TR>
				<TR>
					<TD>Entry On&nbsp;&nbsp;&nbsp;
					</TD>
					<TD>From
					</TD>
					<TD>
						<INPUT type="text"></TD>
					<TD>To</TD>
					<TD>
						<INPUT type="text"></TD>
				</TR>
				<TR>
					<TD>Instruction ID</TD>
					<TD>From</TD>
					<TD>
						<INPUT type="text"></TD>
					<TD>To</TD>
					<TD>
						<INPUT type="text"></TD>
				</TR>
				<TR>
					<TD>Slip Number</TD>
					<TD>From</TD>
					<TD>
						<INPUT type="text"></TD>
					<TD>To</TD>
					<TD>
						<INPUT type="text"></TD>
				</TR>
				<TR>
					<TD>Instruction code &nbsp;</TD>
					<TD></TD>
					<TD></TD>
					<TD></TD>
					<TD></TD>
				</TR>
				<TR>
					<TD></TD>
					<TD colSpan="4">
						<asp:CheckBoxList id="lstChkInstructionCode" runat="server"></asp:CheckBoxList></TD>
				</TR>
			</TABLE>
		</form>
	</body>
</HTML>
