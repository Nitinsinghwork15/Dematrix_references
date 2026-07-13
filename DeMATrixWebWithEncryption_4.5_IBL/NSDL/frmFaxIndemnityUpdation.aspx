<%@ Page language="c#" Codebehind="frmFaxIndemnityUpdation.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.frmFaxIndemnityUpdation" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
  <HEAD>
		<title>frmFaxIndemnityUpdation</title>
		<meta content="Microsoft Visual Studio .NET 7.1" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
		<!--SCRIPT language="Javascript" src="scripts/tabsheet.js"></SCRIPT-->
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/tabsheet.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/IndividualAccnt.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<script language="javascript">
	function cmdSearchBranch_onclick()
	{
		
		var oArg = null;
		var oldCId
		var retVal = window.showModalDialog("../NSDL/FrameBranchHelpList.htm",oArg);			
		if (retVal != null)
			{
				document.all("txtBranch").value =retVal.BranchCode;
			}
	}
	function addhandlers(f)
	{
		InitializeMenuArea();
		for(var i = 0; i < f.length; i++)
		{	
			var e = f[i];             
			// check for input control 
			if(e.tagName.toUpperCase() != "INPUT")
			{
				continue;
		    }  
			if (e.name == "txtClientId")
			{        
				e.onkeypress = new Function ("eventHandler('NUMBER','')") ;	
				continue;
			}   
			else if (e.name == "txtBranch")
			{
				e.onkeypress = new Function ("eventHandler('SLIP')");	
			}    
		}
	}
	function cmdSearchClient_OnClick()
	{
		var oArg = null;
		var retVal = window.showModalDialog("FrameBOClientHelpList.htm",oArg);			
		if (retVal != null)
		{				
			
			document.getElementById("txtClientId").value =	retVal.ClientId;
			document.getElementById("txtSourceClientName").value =	retVal.FirstHolderName;			
		}
	}
	
	function cmdClear_Click()
	{
	  document.all("txtClientId").value="";
	  document.all("txtSourceClientName").value="";
	  document.all("chkFaxIndemnity").checked=false;
	  
	}
	function txtClientId_onChange()
	{
		document.all("txtSourceClientName").value="";
		GET_DECRIPTION_FOR_CODE('PledgeInit','HOLDER',document.all("txtClientId").value,'txtSourceClientName,null,null')
	
	}
		</script>
</HEAD>
	<body onload="addhandlers(document.all)" MS_POSITIONING="GridLayout">
		<DIV style="Z-INDEX: 1; LEFT: 80px; VISIBILITY: visible; WIDTH: 100%; POSITION: absolute; TOP: 10px">
			<form id="Form1" method="post" runat="server">
				<br>
				<asp:label id="lblTitle" runat="server" Width="192px" CssClass="pagetitle">Fax Indemnity Updation</asp:label></TD><br>
				<table id="Table1" borderColor="#ffffff" width="100%" border="1">
					<tr>
						<TD width="20%">Client Id</TD>
						<TD width="80%"><INPUT class="InputText" id="txtClientId" style="WIDTH: 88px; HEIGHT: 20px" tabIndex="1"
								maxLength="8" size="9" onchange="txtClientId_onChange();" name="txtClientId" runat="server" Width="137"
								Height="20px">&nbsp;<BUTTON class="InputButton" id="cmdSearchClient" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchClient_OnClick();"
								tabIndex="2" type="button" runat="server" value="Save">...</BUTTON> <INPUT class="InputText" id="txtSourceClientName" style="WIDTH: 260px; HEIGHT: 20px" readOnly type="text" size="34" name="txtSourceClientName" runat="server" Height="20px" WIDTH="271px" tabIndex="7"></TD>
					</tr>
					<TR>
						<TD>Fax Indemnity</TD>
						<TD><asp:checkbox id="chkFaxIndemnity" runat="server" tabIndex="3"></asp:checkbox></TD>
					</TR>
					<TR>
						<TD></TD>
						<TD><INPUT class="inputbutton" id="cmdUpdate" style="WIDTH: 80px; HEIGHT: 20px" accessKey="U"
								tabIndex="4" type="submit" value="Update" name="cmdUpdate" runat="server">&nbsp;
							<INPUT class="inputbutton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="U"
								tabIndex="5" type="button" onclick="cmdClear_Click();" value="Clear" name="cmdClear"
								></TD>
					</TR>
				</table>
			</form>
			<asp:label id="lblMessage" runat="server" Width="248px" CssClass="clsMsg" Height="18px" ForeColor="#C00000"></asp:label></DIV>
	</body>
</HTML>
