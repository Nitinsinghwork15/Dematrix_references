<%@ Page language="c#" Codebehind="frmBranchCodeUpdateion.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.frmBranchCodeUpdateion" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>frmBranchCodeUpdateion</title>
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
	
	function cmdSearchBranch1_onclick()
	{
		
		var oArg = null;
		var oldCId
		var retVal = window.showModalDialog("../NSDL/FrameBranchHelpList.htm",oArg);			
		if (retVal != null)
			{
				document.all("txtSearchBranch").value =retVal.BranchCode;
			}
	}
	
	function ValidateEntry()
	{
		
		var sRetValue = true 
		
		var sError="" ;
		if(document.getElementById("txtClientId").value == "" || document.getElementById("txtBranch").value == "")
		{
			sError="Enter Client Id and Branch Code.";
		}
		if(sError.length!=0)
		{
			alert(sError);
			return false;
		}
		else
		{
			return true;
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
			if (e.name == "txtClientId" || e.name == "txtSearchClientId" )
			{        
				e.onkeypress = new Function ("eventHandler('NUMBER','')") ;	
				continue;
			}   
			else if (e.name == "txtBranch")
			{
				e.onkeypress = new Function ("eventHandler('SLIP')");	
			}    
			else
			{
			e.onkeypress = new Function ("eventHandler('STRING')");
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
			document.getElementById("txtBranch").value =	retVal.BranchCode;			
		}
		
	}
	function cmdSearchClient1_OnClick()
	{
		var oArg = null;
		var retVal = window.showModalDialog("FrameBOClientHelpList.htm",oArg);			
		if (retVal != null)
		{				
			
			document.getElementById("txtSearchClientId").value =	retVal.ClientId;			
		}
		
	}
	function cmdClearOnClick()
	{
	document.getElementById("txtSearchClientId").value="";
	document.getElementById("txtSearchBranch").value="";
	}
	function cmdNewOnClick()
	{
	document.getElementById("txtClientId").value="";
	document.getElementById("txtBranch").value="";
	document.getElementById("txtRemarks").value="";
	document.getElementById("cmdUpdate").disabled=false;
	}
	
	
		</script>
	</HEAD>
	<body onload="addhandlers(document.all)" MS_POSITIONING="GridLayout">
		<DIV style="BORDER-RIGHT: #ffffff 1px solid; BORDER-TOP: #ffffff 1px solid; Z-INDEX: 1; LEFT: 80px; BORDER-LEFT: #ffffff 1px solid; WIDTH: 571px; BORDER-BOTTOM: #ffffff 1px solid; POSITION: absolute; TOP: 8px; HEIGHT: 288px">
			<form id="Form1" method="post" runat="server">
				<br>
				<asp:label id="lblTitle" runat="server" CssClass="pagetitle" Width="192px">Branch Updation</asp:label></TD><br>
				<table id="Table1" border="0">
					<tr>
						<td><INPUT class="InputText" id="hdnOldClientId" style="WIDTH: 72px; HEIGHT: 20px" tabIndex="0"
								type="hidden" maxLength="8" size="6" name="hdnOldClientId" runat="server" Width="137"
								Height="20px"></td>
						<td></td>
						<td style="WIDTH: 41px"></td>
						<td></td>
						<td></td>
						<td></td>
					</tr>
					<tr>
						<td>Client Id</td>
						<td><INPUT class="InputText" id="txtClientId" style="WIDTH: 70px; HEIGHT: 20px" tabIndex="1"
								maxLength="8" size="9" name="txtClientId" runat="server">&nbsp;<BUTTON class="InputButton" id="cmdSearchClient" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchClient_OnClick();"
								tabIndex="2" type="button" runat="server" value="Save">...</BUTTON></td>
						<td style="WIDTH: 41px">Branch</td>
						<td>&nbsp;<INPUT class="InputText" id="txtBranch" style="WIDTH: 70px; HEIGHT: 20px" tabIndex="1"
								maxLength="6" size="9" name="txtBranch" runat="server">&nbsp;<INPUT class="inputbutton" id="cmdSearchBranch" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchBranch_onclick();"
								tabIndex="4" type="button" value="..." name="cmdSearchBranch"></td>
						<td>Client Id</td>
						<td><INPUT class="InputText" id="txtSearchClientId" style="WIDTH: 70px; HEIGHT: 20px" tabIndex="8"
								maxLength="8" size="9" name="txtSearchClientId" runat="server" Width="137" Height="20px">&nbsp;<BUTTON class="InputButton" id="cmdSrchClient" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchClient1_OnClick();"
								tabIndex="9" name="cmdSrchClient" type="button" runat="server" value="Save">...</BUTTON></td>
						<td></td>
						<td></td>
					</tr>
					<tr>
						<td>Remarks</td>
						<td colSpan="3"><INPUT class="InputText" id="txtRemarks" style="WIDTH: 250px; HEIGHT: 20px" tabIndex="1"
								maxLength="50" size="9" name="txtRemarks" runat="server"></td>
						<td>Branch</td>
						<td><INPUT class="InputText" id="txtSearchBranch" style="WIDTH: 70px; HEIGHT: 20px" tabIndex="1"
								maxLength="6" size="9" name="txtSearchBranch" runat="server">&nbsp;<INPUT class="inputbutton" id="cmdSrchBranch" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchBranch1_onclick();"
								tabIndex="11" type="button" value="..." name="cmdSrchBranch"></td>
						<td></td>
						<td></td>
					</tr>
					<tr>
						<td></td>
						<td></td>
						<td style="WIDTH: 41px"></td>
						<td></td>
						<td></td>
						<td></td>
						<td></td>
						<td></td>
					</tr>
					<tr>
						<td></td>
						<td align="right" colSpan="3"><INPUT class="inputbutton" id="cmdNew" style="WIDTH: 80px; HEIGHT: 20px" accessKey="N"
								onclick="cmdNewOnClick();" tabIndex="6" type="button" value="New" name="cmdClear" runat="server">&nbsp;<INPUT class="inputbutton" id="cmdUpdate" style="WIDTH: 80px; HEIGHT: 20px" accessKey="U"
								onclick="return ValidateEntry();" tabIndex="7" type="submit" value="Update" name="cmdUpdate" runat="server"></td>
						<td></td>
						<td align="right" colSpan="3"><INPUT class="inputbutton" id="Submit2" style="WIDTH: 80px; HEIGHT: 20px" accessKey="S"
								tabIndex="12" type="submit" value="Search" name="cmdUpdate" runat="server">&nbsp;<INPUT class="inputbutton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="C"
								onclick="cmdClearOnClick();" tabIndex="13" type="button" value="Clear" name="cmdClear" runat="server"></td>
					</tr>
					<tr>
						<td colSpan="4">
							<asp:label id="lblMessage" runat="server" CssClass="clsMsg" Width="267px" Height="18px" ForeColor="#C00000"></asp:label></td>
						<td></td>
						<td></td>
					</tr>
					<tr id="trPaging" runat="server">
						<td style="HEIGHT: 21px" colSpan="4">
							<asp:button id="cmdFirst" tabIndex="14" runat="server" CssClass="InputButton" Width="20px" Height="20px"
								Text="<<"></asp:button>
							<asp:button id="CmdPrev" accessKey="," tabIndex="15" runat="server" CssClass="Inputbutton" Width="20px"
								Height="20px" Text="<" CausesValidation="False"></asp:button>
							<asp:label id="currentpg" runat="server" Width="16px">1</asp:label>Of
							<asp:label id="TotalPg" runat="server" Width="23px">1</asp:label>
							<asp:button id="cmdNext" accessKey="." tabIndex="16" runat="server" CssClass="Inputbutton" Width="20px"
								Height="20px" Text=">" CausesValidation="False"></asp:button>
							<asp:button id="cmdLast" accessKey="]" tabIndex="17" runat="server" CssClass="InputButton" Width="20px"
								Height="20px" Text=">>"></asp:button>
							<asp:label id="lblReocrds" runat="server" Width="176px"></asp:label></td>
						<td style="HEIGHT: 21px"></td>
						<td style="HEIGHT: 21px"></td>
					</tr>
					<tr>
						<td colSpan="6"><TABLE id="Table2" style="HEIGHT: 102px" cellSpacing="1" cellPadding="1" border="0">
								<TR>
									<TD colSpan="3" vAlign="top"><asp:xml id="XmlBranchUpdation" runat="server" TransformSource="css/BranchUpdation.xslt"></asp:xml></TD>
								</TR>
							</TABLE>
						</td>
					</tr>
				</table>
			</form>
		</DIV>
	</body>
</HTML>
