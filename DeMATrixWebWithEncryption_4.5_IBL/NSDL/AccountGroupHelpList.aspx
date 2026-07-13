<%@ Page language="c#" Codebehind="AccountGroupHelpList.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.AccountGroupHelpList" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>Account Group Help List</title>
		<meta name="GENERATOR" Content="Microsoft Visual Studio 7.0">
		<meta name="CODE_LANGUAGE" Content="C#">
		<meta name="vs_defaultClientScript" content="JavaScript">
		<meta name="vs_targetSchema" content="http://schemas.microsoft.com/intellisense/ie5">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<script language="javascript">
		
		function body_onload()
		{
			//document.all("txtGroupDesc").value="*"	;
			addhandlers(document.all);
		}		

		function addhandlers(f)
		{
      for(var i = 0; i < f.length; i++)
			{
         var e = f[i];      
         if (e.name == "txtGroupCode" || e.name == "txtParentCode") 
					{        
						e.onkeypress = new Function ("eventHandler('STRING')") ;	
					}
					
		else if(e.name == "txtGroupDesc")
					{
						e.onkeypress = new Function ("eventHandler('FILTER')") ;	
					}
			}      
			return true ;
		}
		</script>
	</HEAD>
	<body onload="body_onload();">
		<form id="AccountGroupHelpList" method="post" runat="server">
			<TABLE id="Table1" cellSpacing="1" cellPadding="1" width="464" border="1" style="BORDER-RIGHT: lightsteelblue 1px solid; BORDER-TOP: lightsteelblue 1px solid; BORDER-LEFT: lightsteelblue 1px solid; WIDTH: 464px; BORDER-BOTTOM: lightsteelblue 1px solid; HEIGHT: 189px">
				<TR>
					<TD colSpan="4" style="HEIGHT: 37px">
						<asp:Label id="lblTitle" runat="server" Width="302px" CssClass="pageTitle">Account Group Help List</asp:Label></TD>
				</TR>
				<TR>
					<TD style="WIDTH: 107px">Group Code</TD>
					<TD style="WIDTH: 147px">
						<INPUT class="InputText" id="txtGroupCode" style="WIDTH: 80px; HEIGHT: 20px" tabIndex="1"
							type="text" maxLength="10" size="8" name="txtGroupCode" runat="server">
					</TD>
				</TR>
				<tr>
					<TD style="WIDTH: 107px">Description</TD>
					<TD>
						<INPUT class="InputText" id="txtGroupDesc" style="WIDTH: 287px; HEIGHT: 20px" tabIndex="2"
							type="text" maxLength="50" size="42" name="txtGroupDesc" runat="server">
					</TD>
				</tr>
				<TR>
					<TD style="WIDTH: 107px">
						Parent Group</TD>
					<TD><INPUT class="InputText" id="txtParentCode" style="WIDTH: 80px; HEIGHT: 20px" type="text"
							maxLength="10" size="8" name="txtParentCode" runat="server" Height="20px" Width="138px">
					</TD>
				</TR>
				<TR>
					<TD style="WIDTH: 107px">
						Default Side</TD>
					<TD style="WIDTH: 147px">
						<SELECT id="lstDefaultSide" style="WIDTH: 135px; HEIGHT: 20px" name="lstDefaultSide" runat="server">
						</SELECT></TD>
				</TR>
				<tr>
					<TD style="WIDTH: 107px">
						Group Type</TD>
					<TD style="WIDTH: 223px">
						<SELECT id="lstGroupType" style="WIDTH: 135px; HEIGHT: 20px" name="lstGroupType" runat="server">
						</SELECT></TD>
				</tr>
				<TR>
					<TD align="right" colspan="4">
						<INPUT class="inputbutton" accesskey="S" id="cmdSearch" style="WIDTH: 80px; HEIGHT: 20px"
							type="submit" value="Search" name="cmdSearch" runat="server"></TD>
				</TR>
			</TABLE>
			<TABLE id="Table2" cellSpacing="1" cellPadding="1" width="464" border="1" style="BORDER-RIGHT: lightsteelblue 1px solid; BORDER-TOP: lightsteelblue 1px solid; BORDER-LEFT: lightsteelblue 1px solid; WIDTH: 464px; BORDER-BOTTOM: lightsteelblue 1px solid; HEIGHT: 87px">
				<TR>
					<TD>
						<asp:button id="cmdFirst" runat="server" CssClass="InputButton" Text="<<" Width="20px" Height="20px"></asp:button>
						<asp:button id="CmdPrev" runat="server" CssClass="Inputbutton" Text="<" Width="20px" Height="20px"
							CausesValidation="False"></asp:button>&nbsp;Page
						<asp:label id="currentpg" runat="server" Width="21px">1</asp:label>of&nbsp;
						<asp:label id="TotalPg" runat="server" Width="23px">1</asp:label>&nbsp;
						<asp:button id="cmdNext" runat="server" CssClass="Inputbutton" Text=">" Width="20px" Height="20px"
							CausesValidation="False"></asp:button>
						<asp:button id="cmdLast" runat="server" CssClass="InputButton" Text=">>" Width="20px" Height="20px"></asp:button></TD>
				</TR>
				<TR>
					<TD>
						<asp:Xml id="XmlAccGroupDetails" runat="server" TransformSource="css/AccountGroupHelpList.xslt"></asp:Xml></TD>
				</TR>
			</TABLE>
		</form>
	</body>
</HTML>
