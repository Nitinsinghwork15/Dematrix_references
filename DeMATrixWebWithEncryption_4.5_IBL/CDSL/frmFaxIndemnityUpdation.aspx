<%@ Page language="c#" Codebehind="frmFaxIndemnityUpdation.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.frmFaxIndemnityUpdation" %>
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
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<script language="javascript">
	function cmdSearchBranch_onclick()
	{
		
		var oArg = null;
		var oldCId
		var retVal = window.showModalDialog("../CDSL/FrameBranchHelpList.htm",oArg);			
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
			document.getElementById("txtClientId").value =	retVal.ClientId.substring(8,16);			
			document.all("txtSourceClientName").value=retVal.FirstHolderName;;
		}
		
	}
	
	function ValidateForm()
	{
		 if(document.all("txtClientId").value=="" )
		 {
			alert("Please Enter All Details");
			return false;
		 }
		 else
			return true;
		 	 
	}
	function txtClientId_onChange()
	{
		document.all("txtSourceClientName").value="";
		GET_DECRIPTION_FOR_CODE('PledgeInit','HOLDER',document.all("txtClientId").value,'txtSourceClientName,null,null')
	
	}
	function cmdClear_Click()
	{
	  document.all("txtClientId").value="";
	  document.all("txtSourceClientName").value="";
	  document.all("chkFaxIndemnity").checked=false;
	  
	}
	function Body_OnLoad()
	{
		var CdslDpId = window.parent.parent.frames("Header").document.all('lblCDSLDpId').innerText;
		document.all("txtClientDPID").value =  CdslDpId ;
	}
		</script>
</HEAD>
	<body onload="addhandlers(document.all);Body_OnLoad()" MS_POSITIONING="GridLayout">
		<DIV style="Z-INDEX: 1; LEFT: 80px; VISIBILITY: visible; WIDTH: 100%; POSITION: absolute; TOP: 10px; HEIGHT: 139px">
			<form id="Form1" method="post" runat="server">
				<br>
				<asp:label id="lblTitle" runat="server" Width="192px" CssClass="pagetitle">Fax Indemnity Updation</asp:label></TD><br>
				<table id="Table1" borderColor="#ffffff" width="35%" border="1">
					<tr>
						<TD width="78" style="WIDTH: 78px">Client Id</TD>
						<TD width="5%"><INPUT class="InputText" id="txtClientDPID" style="WIDTH: 67px; HEIGHT: 20px" tabIndex="-1"
								readOnly type="text" maxLength="8" size="5" name="txtClientDPID" runat="server" Height="20px">&nbsp;<INPUT class="InputText" id="txtClientId" onchange="txtClientId_onChange();" onblur="addZerosToLeft(this);"
								style="WIDTH: 64px; HEIGHT: 20px" tabIndex="0" maxLength="8" size="5" name="txtClientId" runat="server" Width="137" Height="20px">&nbsp;<BUTTON class="InputButton" id="cmdSearchClient" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchClient_OnClick();"
								tabIndex="0" type="button" runat="server" value="Save">...</BUTTON>&nbsp; <INPUT class="InputText" id="txtSourceClientName" style="WIDTH: 260px; HEIGHT: 20px" readOnly type="text" size="34" name="txtSourceClientName" runat="server" Height="20px" WIDTH="271px">
						</TD>
					</tr>
					<TR>
						<TD style="WIDTH: 77px; HEIGHT: 24px" width="77">Fax Indemnity</TD>
						<TD width="5%" style="HEIGHT: 24px"><asp:checkbox id="chkFaxIndemnity" runat="server"></asp:checkbox></TD>
					</TR>
					<tr>
					</tr>
					<tr>
						<td style="WIDTH: 78px"></td>
						<td align="left">
							<INPUT class="inputbutton" id="cmdUpdate" style="WIDTH: 80px; HEIGHT: 20px" accessKey="U"
								onclick="return ValidateForm();" tabIndex="0" type="submit" value="Update" name="cmdUpdate"
								runat="server"> <INPUT class="inputbutton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="C"
								onclick="cmdClear_Click();" tabIndex="0" type="submit" value="Clear" name="cmdClear" runat="server">
						</td>
					</tr>
					<tr>
					</tr>
				</table>
			</form>
			<asp:label id="lblMessage" runat="server" Width="248px" CssClass="clsMsg" Height="18px" ForeColor="#C00000"></asp:label></DIV>
	</body>
</HTML>
