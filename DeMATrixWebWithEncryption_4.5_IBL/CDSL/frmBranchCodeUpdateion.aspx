<%@ Page language="c#" Codebehind="frmBranchCodeUpdateion.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.frmBranchCodeUpdateion" %>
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
			if (e.name == "txtClientId" || e.name == "txtSearchClientId")
			{        
				e.onkeypress = new Function ("eventHandler('NUMBER','')") ;	
				continue;
			}   
			else
			{
			e.onkeypress = new Function ("eventHandler('STRING')");
			}
		}
	}
	
	function cmdSearchClient1_OnClick()
	{
		var oArg = null;
		var retVal = window.showModalDialog("FrameBOClientHelpList.htm",oArg);			
		if (retVal != null)
		{				
			
			document.getElementById("txtSearchClientId").value =retVal.ClientId.substring(8,16);			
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
	
	function cmdSearchClient_OnClick()
	{
		var oArg = null;
		var retVal = window.showModalDialog("FrameBOClientHelpList.htm",oArg);			
		if (retVal != null)
		{				
			document.getElementById("txtClientId").value =	retVal.ClientId.substring(8,16);			
		}
	}
	function cmdSearchBranch1_onclick()
	{
		
		var oArg = null;
		var oldCId
		var retVal = window.showModalDialog("../CDSL/FrameBranchHelpList.htm",oArg);			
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
	
	
	function ValidateForm()
	{
		 if(document.all("txtClientId").value=="" || document.all("txtBranch").value=="" )
		 {
			alert("Please Enter All Details");
			return false;
		 }
		 else
			return true;
		 
			
		 
	}
	
	function Body_OnLoad()
	{
		var CdslDpId = window.parent.parent.frames("Header").document.all('lblCDSLDpId').innerText;
		document.all("txtClientDPID").value =  CdslDpId ;
		document.all("txtSrchClientDPID").value =  CdslDpId ;
	}
		</script>
	</HEAD>
	<body onload="addhandlers(document.all);Body_OnLoad()" MS_POSITIONING="GridLayout">
		<DIV style="BORDER-RIGHT: #ffffff 1px solid; BORDER-TOP: #ffffff 1px solid; Z-INDEX: 1; LEFT: 80px; BORDER-LEFT: #ffffff 1px solid; WIDTH: 571px; BORDER-BOTTOM: #ffffff 1px solid; POSITION: absolute; TOP: 8px; HEIGHT: 288px">
			<form id="Form1" method="post" runat="server">
				<br>
				<asp:label id="lblTitle" runat="server" Width="192px" CssClass="pagetitle">Branch Updation</asp:label></TD><br>
				<table id="Table1" borderColor="#ffffff" width="616" border="0">
					<TR>
						<TD style="WIDTH: 667px" width="667" colSpan="4"><INPUT class="InputText" id="hdnOldClientId" style="WIDTH: 72px; HEIGHT: 20px" tabIndex="0"
								type="hidden" maxLength="8" size="6" name="hdnOldClientId" runat="server" Width="137" Height="20px"></TD>
						<TD colSpan="2"><B>Search Criteria</B></TD>
					</TR>
					<tr>
						<TD>Client Id</TD>
						<TD><INPUT class="InputText" id="txtClientDPID" style="WIDTH: 67px; HEIGHT: 20px" tabIndex="-1"
								readOnly type="text" maxLength="8" size="5" name="txtClientDPID" runat="server" Height="20px">&nbsp;<INPUT class="InputText" id="txtClientId" onblur="addZerosToLeft(this);" style="WIDTH: 67px; HEIGHT: 20px"
								tabIndex="1" maxLength="8" size="5" name="txtClientId" runat="server" Width="137" Height="20px">&nbsp;<BUTTON class="InputButton" id="cmdSearchClient" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchClient_OnClick();"
								tabIndex="2" type="button" runat="server" value="Save">...</BUTTON></TD>
						<TD>Branch</TD>
						<TD style="WIDTH: 614px"><INPUT class="InputText" id="txtBranch" onblur="addZerosToLeft(this);" style="WIDTH: 67px; HEIGHT: 20px"
								tabIndex="1" maxLength="6" size="5" name="txtBranch" runat="server" Width="137" Height="20px">&nbsp;<INPUT class="inputbutton" id="cmdSearchBranch" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchBranch_onclick();"
								tabIndex="4" type="button" value="..." name="cmdSearchBranch"></TD>
						<TD>Client&nbsp;Id</TD>
						<TD><INPUT class="InputText" id="txtSrchClientDPID" style="WIDTH: 67px; HEIGHT: 20px" tabIndex="-1"
								readOnly type="text" maxLength="8" size="5" name="txtSrchClientDPID" runat="server"
								Height="20px">&nbsp;<INPUT class="InputText" id="txtSearchClientId" onblur="addZerosToLeft(this);" style="WIDTH: 61px; HEIGHT: 20px"
								tabIndex="9" maxLength="8" size="4" name="txtSearchClientId" runat="server" Width="137" Height="20px">&nbsp;<BUTTON class="InputButton" id="cmdSrchClient" style="WIDTH: 18px; HEIGHT: 20px" onclick="cmdSearchClient1_OnClick();"
								tabIndex="10" type="button" runat="server" value="Save" name="cmdSrchClient">...</BUTTON>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</TD>
					</tr>
					<TR>
						<TD>Remarks</TD>
						<TD colSpan="3" style="WIDTH: 863px"><INPUT class="InputText" id="txtRemarks"  style="WIDTH: 300px; HEIGHT: 20px"
								tabIndex="1" maxLength="50" size="5" name="txtRemarks" runat="server" Width="137" Height="20px"></TD>
						<TD>Branch</TD>
						<TD><INPUT class="InputText" id="txtSearchBranch" onblur="addZerosToLeft(this);" style="WIDTH: 67px; HEIGHT: 20px"
								tabIndex="1" maxLength="6" size="5" name="txtSearchBranch" runat="server" Width="137"
								Height="20px">&nbsp;<INPUT class="inputbutton" id="cmdSrchBranch" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchBranch1_onclick();"
								tabIndex="12" type="button" value="..." name="cmdSrchBranch"></TD>
					</TR>
					<TR>
						<TD></TD>
						<TD style="WIDTH: 863px" colSpan="3"></TD>
						<TD></TD>
						<TD></TD>
					</TR>
					<tr>
						<td></td>
						<td align="right" colSpan="3" style="WIDTH: 863px"><INPUT class="inputbutton" id="cmdNew" style="WIDTH: 80px; HEIGHT: 20px" onclick="cmdNewOnClick();"
								tabIndex="6" type="button" value="New" name="cmdClear" runat="server" accessKey="N">&nbsp;<INPUT class="inputbutton" id="cmdUpdate" style="WIDTH: 80px; HEIGHT: 20px" accessKey="U"
								onclick="return ValidateForm();" tabIndex="7" type="submit" value="Update" name="cmdUpdate" runat="server">
						</td>
						<TD align="right"></TD>
						<TD align="right" style="HEIGHT: 18px"><INPUT class="inputbutton" id="Submit2" style="WIDTH: 80px; HEIGHT: 20px" accessKey="S"
								tabIndex="13" type="submit" value="Search" name="cmdUpdate" runat="server">&nbsp;<INPUT class="inputbutton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" onclick="cmdClearOnClick();"
								tabIndex="14" type="button" value="Clear" name="cmdClear" runat="server" accessKey="C"></TD>
					</tr>
					<TR>
						<TD colSpan="5">
							<asp:label id="lblMessage" runat="server" CssClass="clsMsg" Width="432px" Height="18px" ForeColor="#C00000"></asp:label></TD>
						<TD align="right"></TD>
					</TR>
					<TR id="trPaging" runat="server">
						<TD colSpan="4" style="WIDTH: 938px; HEIGHT: 13px">
							<asp:button id="cmdFirst" tabIndex="15" runat="server" Width="20px" CssClass="InputButton" Height="20px"
								Text="<<"></asp:button>
							<asp:button id="CmdPrev" accessKey="," tabIndex="16" runat="server" Width="20px" CssClass="Inputbutton"
								Height="20px" Text="<" CausesValidation="False"></asp:button>&nbsp;
							<asp:label id="currentpg" runat="server" Width="16px">1</asp:label>Of
							<asp:label id="TotalPg" runat="server" Width="23px">1</asp:label>
							<asp:button id="cmdNext" accessKey="." tabIndex="17" runat="server" Width="20px" CssClass="Inputbutton"
								Height="20px" Text=">" CausesValidation="False"></asp:button>
							<asp:button id="cmdLast" accessKey="]" tabIndex="18" runat="server" Width="20px" CssClass="InputButton"
								Height="20px" Text=">>"></asp:button>
							<asp:label id="lblReocrds" runat="server" Width="206px"></asp:label></TD>
						<TD style="WIDTH: 45px; HEIGHT: 13px"></TD>
						<TD style="HEIGHT: 13px"></TD>
					</TR>
					<TR>
						<TD style="WIDTH: 938px" colSpan="6" vAlign="top">
							<TABLE id="Table2" style="HEIGHT: 102px" cellSpacing="1" cellPadding="1" border="0">
								<TR>
									<TD vAlign="top" colSpan="3">
										<asp:xml id="XmlBranchUpdation" runat="server" TransformSource="css/BranchUpdation.xslt"></asp:xml></TD>
								</TR>
							</TABLE>
						</TD>
					</TR>
				</table>
			</form>
		</DIV>
	</body>
</HTML>
