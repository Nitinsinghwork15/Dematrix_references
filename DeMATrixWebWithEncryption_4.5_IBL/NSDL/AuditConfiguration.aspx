<%@ Page language="c#" Codebehind="AuditConfiguration.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.AuditConfiguration" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>AuditConfiguration</title>
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<SCRIPT language="Javascript" src="scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<script>
		function SelectAllOn()
		{
			
			var chkmain = document.getElementById("chkSelectOn");
			var chkStatusVals = document.getElementsByName("chkStatus");
			for (var i=0;i<chkStatusVals.length;i++)
			{
				var e=chkStatusVals(i);
				if (e.name == 'chkStatus')
				{
					if(chkmain.checked)
					{
						if (!e.checked)
							SetAuditFlag(true,e.value)
						e.checked=true;
					}
					else
					{
						if (e.checked)
							SetAuditFlag(false,e.value)
						e.checked=false;
					}
				}
			}
		}				
		function Body_onload()
		{
			document.all("hdntxtOnValues").value = ""; 
			document.all("hdntxtOffValues").value = ""; 
		}
		function ValidateCheckBox()
		{
			var chkbox = document.all("hdntxtOnValues").value; 
			var chkoff = document.all("hdntxtOffValues").value; 
			if((chkbox.length==0) && (chkoff.length==0))
			{
				alert("No values changed or selected");
				return false;
			}
			return true;
		}
		</script>
	</HEAD>
	<body onload="InitializeMenuArea();Body_onload()">
		<DIV style="Z-INDEX: 1; LEFT: 50px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 0px">
			<form id="AuditConfiguration" method="post" runat="server">
				<table>
					<TR>
						<TD style="WIDTH: 405px"><asp:label id="lblTitle" runat="server" CssClass="pagetitle">Audit Configuration </asp:label></TD>
					</TR>
					<tr>
						<td style="WIDTH: 405px"><asp:label id="lblMessage" runat="server" Width="58px" Font-Bold="True" DESIGNTIMEDRAGDROP="260">Label</asp:label></td>
					</tr>
				</table>
				<TABLE id="Table1" style="BORDER-RIGHT: white 1px solid; BORDER-TOP: white 1px solid; BORDER-LEFT: white 1px solid; BORDER-BOTTOM: white 1px solid"
					width="100%" border="0">
					<TR>
						<TD align="left" colSpan="3">
							<TABLE id="Table2" cellSpacing="1" cellPadding="1" width="100%" border="0">
								<TR>
									<TD style="WIDTH: 104px; HEIGHT: 24px">Select Table
									</TD>
									<TD style="WIDTH: 167px; HEIGHT: 24px" colSpan="2"><asp:dropdownlist id="lstTables" runat="server" Width="284px"></asp:dropdownlist></TD>
									<TD style="WIDTH: 161px; HEIGHT: 24px" align="right"><INPUT class="inputbutton" id="cmdSearch" style="WIDTH: 80px; HEIGHT: 20px" accessKey="v"
											type="button" value="View" name="cmdSearch" runat="server"></TD>
								</TR>
							</TABLE>
						</TD>
					</TR>
					<TR>
						<TD align="left" colSpan="3">
							<table style="BORDER-RIGHT: white 1px solid; BORDER-TOP: white 1px solid; BORDER-LEFT: white 1px solid; BORDER-BOTTOM: white 1px solid"
								width="100%">
								<TR>
									<TD align="left" colSpan="3">Table Name&nbsp;&nbsp;&nbsp; &nbsp;&nbsp; &nbsp;&nbsp; <INPUT class="inputText" id="txtTableName" style="WIDTH: 279px; HEIGHT: 20px" readOnly
											type="text" size="41" name="txtTableName" runat="server"></TD>
								</TR>
								<TR>
									<TD align="left" colSpan="3">Audit 
										For&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &nbsp; &nbsp;
										<asp:checkbox id="optInsert" runat="server" Text="Insert" Font-Bold="True" Checked="True"></asp:checkbox><asp:checkbox id="optDelete" runat="server" Text="Delete" Font-Bold="True" Checked="True"></asp:checkbox><asp:checkbox id="optUpdate" runat="server" Text="Update" Font-Bold="True" Checked="True"></asp:checkbox></TD>
								</TR>
								<TR>
								<tr>
									<td>
										<div id="xmldiv" style="OVERFLOW: auto; WIDTH: 100%; HEIGHT: 227px" align="left"><asp:xml id="xmlResults" runat="server" TransformSource="css/AuditConfiguration.xslt"></asp:xml></div>
									</td>
								</tr>
								<TR>
									<TD align="right" colSpan="3"><INPUT id="hdntxtOnValues" style="DISPLAY: none; WIDTH: 26px; HEIGHT: 19px" type="text"
											size="1" name="hdntxtOnValues" runat="server"><INPUT id="hdntxtOffValues" style="DISPLAY: none; WIDTH: 24px; HEIGHT: 19px" type="text"
											size="1" name="hdntxtOffValues" runat="server"> <INPUT class="inputbutton" id="cmdUpdate" type="submit" value="Process" name="cmdUpdate"
											runat="server" onclick=" return ValidateCheckBox();" style="WIDTH: 80px; HEIGHT: 20px" accessKey="p"></TD>
								</TR>
							</table>
						</TD>
					</TR>
				</TABLE>
			</form>
		</DIV>
		<DIV></DIV>
	</body>
</HTML>
