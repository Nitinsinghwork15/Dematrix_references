<%@ Page language="c#" Codebehind="SlipBookTransferHelpList.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.Scripts.SlipBookTransferHelpList" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>SLIP BOOK TRASNFER</title>
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<script>
		
function cmdSearchLocations_onclick()
{
	var sUserId;
	
	var retVal;
	retVal = window.showModalDialog("../Core/frameLocationHelpList.htm"); 
	
	if(retVal == null)
		return;
	
	document.all("txtLocationId").value=retVal.LocationId;
}

function cmdSearchUsers_onclick()
{
	var sUserId;
	
	var retVal;
	retVal = window.showModalDialog("../Core/frameUserList.htm"); 
	
	if(retVal == null)
		return;
	
	document.all("txtUserId").value=retVal.UserId;
}

		function addhandlers(f)
		{
			for(var i = 0; i < f.length; i++)
			{
				var e = f[i];      
				if (e.name == "txtLocationId")
				{   
					e.onkeypress = new Function ("eventHandler('FILTER')");		
				}        
		
				else if (e.name == "txtUserId") 
				{
					e.onkeypress = new Function ("eventHandler('FILTER')");	
				}
			}
			return true;
		}
		function validateForm()
		{
			
			var sLocationid = document.all("txtLocationId").value;	
			var sUserId = document.all("txtUserId").value;				
			
			if (sLocationid.length == 0)
			{
				alert("Enter Location ID");
				return false;
			}
			if (sUserId.length == 0)
			{
				alert("Enter User Id");
				return false;
			}
			
			return true;
		}
		function body_onload()
		{	
			addhandlers(document.all)
			if(document.all("hdnFrmSubOnload").value == "true")
			{
				var oArgrequest = window.dialogArguments;	
				//if (oArgrequest != null && typeof(oArgrequest) != "undefined" && typeof(oArgrequest) != "unknown")	
				{			
					document.all("txtLocationId").value=oArgrequest.LocationId;				
					document.all("txtUserId").value=oArgrequest.UserId;				
		
				}
				document.forms[0].submit(); 
			}
		}
		</script>
	</HEAD>
	<body id="viewHolding " onload="body_onload();" MS_POSITIONING="GridLayout">
		<form id="ClientHolding" method="post" runat="server">
			<TABLE id="Table1" cellSpacing="0" cellPadding="0" width="100%" border="1">
				<TR>
					<TD width="20%" colSpan="4">
						<asp:Label id="lblTitle" runat="server" Width="386px" CssClass="pageTitle">Slip Book Transfer Details</asp:Label></TD>
				</TR>
				<TR>
					<TD width="20%">Location Id</TD>
					<TD width="30%"><asp:textbox id="txtLocationId" runat="server" MaxLength="50" Height="20px" CssClass="InputText" Width="126px"></asp:textbox>&nbsp;&nbsp;<BUTTON class="InputButton" id="cmdSearchLocations" style="WIDTH: 24px; HEIGHT: 20px" onclick="cmdSearchLocations_onclick();" name="cmdSaveBtn" type="button" runat="server">...</BUTTON></TD>
					<TD width="30%">Issued By</TD>
					<TD width="20%"><asp:textbox id="txtUserId" runat="server" MaxLength="12" Height="20px" CssClass="InputText" Width="100px"></asp:textbox>&nbsp;<BUTTON class="InputButton" id="txtSearchUser" style="WIDTH: 23px; HEIGHT: 20px" onclick="cmdSearchUsers_onclick();" name="cmdSaveBtn" type="button" runat="server">...</BUTTON></TD>
				</TR>
				<TR>
					<TD></TD>
					<TD style="WIDTH: 146px"></TD>
					<TD colSpan="2">&nbsp;</TD>
				</TR>
				<TR>
					<TD></TD>
					<TD style="WIDTH: 146px"></TD>
					<TD colSpan="2" align="right"><INPUT class="InputButton" id="cmdSearch" type="submit" value="Search" runat="server" style="WIDTH: 80px; HEIGHT: 20px"></TD>
				</TR>
			</TABLE>
			<TABLE id="Table2" cellSpacing="0" cellPadding="0" width="100%" border="0">
				<TR>
					<TD><asp:button id="cmdPrev" runat="server" CssClass="InputButton" Text="<" Visible="False"></asp:button><asp:button id="cmdNext" runat="server" CssClass="InputButton" Text=">" Visible="False"></asp:button><INPUT id="currentpg" style="WIDTH: 67px; HEIGHT: 14px" type="hidden" size="5" name="currentpg" runat="server">&nbsp;
						<INPUT id="hdnFrmSubOnload" style="WIDTH: 77px; HEIGHT: 16px" type="hidden" size="7" value="true" name="hdnFrmSubOnload" runat="server"></TD>
				</TR>
				<TR>
					<TD><asp:xml id="XmlTransferDetails" runat="server" TransformSource="css/SlipBookTransferHelpList.xslt"></asp:xml></TD>
				</TR>
			</TABLE>
		</form>
	</body>
</HTML>
