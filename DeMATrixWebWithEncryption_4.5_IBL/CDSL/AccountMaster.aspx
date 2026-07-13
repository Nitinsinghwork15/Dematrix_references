<%@ Page language="c#" Codebehind="AccountMaster.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.AccountMaster" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>View_Courier_master</title>
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<script>
		
		function addhandlers(f)
		{
		
      for(var i = 0; i < f.length; i++){
         var e = f[i];      
       // numbers  
        if (e.name == "txtAccountCd")
        {
					e.onkeypress = new Function ("eventHandler('NUMBER')") ;	
        }
		}      
		 return true ;
	}
	
	function cmdSearchGroups_onclick() 
		{
			var retVal;
			retVal = window.showModalDialog("../CDSL/frameAccountGroupHelpList.htm"); 
			if(retVal == null)
				return;
			document.all("txtGroupCd").value=retVal.GroupCode;
			document.all("txtGroupDesc").value=retVal.GroupDesc;
    }
	
	function ClearDetails()
	{
		document.getElementById("lblMessage").innerText="";
		document.all("txtAccountCd").value="";
		document.all("txtAccountDesc").value="";
		document.all("txtGroupCd").value="";
		document.all("txtDate").value="";
		document.all("txtAmt").value="";
		document.all("cmdSave").style.display="inline";
		document.all("cmdUpdate").style.display="none";
		document.all("txtAccountCd").readOnly=false;
	}
	
	function ValidateEntry()
	{
	var sErrors="";
	if(document.all("txtAccountCd").value.length==0)
	{
	sErrors=sErrors + "Missing Account Id\n";
	}
	
	if(document.all("txtAccountDesc").value.length==0)
	{
	sErrors=sErrors + "Missing Account Description\n";
	}
	if(document.all("txtGroupCd").value.length==0)
	{
	sErrors=sErrors + "Missing Group Code\n";
	}	
	if(sErrors.length!=0)
	{
	alert(sErrors);
	return false;
	}
	else
	{
	return true;
	}
	
	}

		</script>
	</HEAD>
	<body onload="InitializeMenuArea();addhandlers(document.all)">
		<DIV style="Z-INDEX: 1; LEFT: 40px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 5px">
			<form id="View_Courier_master" method="post" runat="server">
				<TABLE id="MainPanel" cellSpacing="0" cellPadding="0" width="100%" border="0">
					<TR>
						<TD colSpan="2"><asp:label id="lblTitle" runat="server" Font-Bold="True" Font-Size="X-Small" CssClass="pagetitle"
								Width="328px" Height="20px">Account Master</asp:label></TD>
					</TR>
					<TR>
						<TD colSpan="2"><asp:label id="lblMessage" runat="server" WIDTH="526px" ForeColor="Red"></asp:label></TD>
					</TR>
					<TR>
						<TD vAlign="top" width="444" style="WIDTH: 444px">
							<TABLE id="Table2" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; WIDTH: 408px; BORDER-BOTTOM: 1px solid; HEIGHT: 152px"
								cellSpacing="0" cellPadding="0" width="408" border="0">
								<TR>
									<TD style="HEIGHT: 7px"></TD>
									<TD style="HEIGHT: 7px"></TD>
								</TR>
								<TR>
									<TD style="HEIGHT: 23px">Account Code</TD>
									<TD style="HEIGHT: 23px"><INPUT class="InputText" id="txtAccountCd" style="WIDTH: 135px; HEIGHT: 20px" type="text"
											size="17" name="txtAccountCd" runat="server" Width="138px" Height="20px" maxLength="16">&nbsp;</TD>
								</TR>
								<TR>
									<TD style="HEIGHT: 22px">Account Description</TD>
									<TD style="HEIGHT: 22px"><INPUT class="InputText" id="txtAccountDesc" style="WIDTH: 264px; HEIGHT: 20px" type="text"
											size="38" name="Text1" runat="server" Width="138px" Height="20px"></TD>
								</TR>
								<TR>
									<TD style="HEIGHT: 22px">Bank Account No</TD>
									<TD style="HEIGHT: 22px"><INPUT class="InputText" id="txtBankAccountNo" style="WIDTH: 160px; HEIGHT: 20px" type="text"
											size="21" name="Text1" runat="server" Width="135px" Height="20px" maxLength="20"></TD>
								</TR>
								<TR>
									<TD style="HEIGHT: 24px">Group</TD>
									<TD style="HEIGHT: 24px"><INPUT class="InputText" id="txtGroupCd" style="WIDTH: 80px; HEIGHT: 20px" type="text"
											size="8" name="txtGroupCd" readonly runat="server" Width="138px" Height="20px">&nbsp;
										<INPUT class="inputtext" id="txtGroupDesc" readonly style="WIDTH: 134px; HEIGHT: 20px"
											type="text" size="17">&nbsp;<INPUT id="cmdSearchGroups" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchGroups_onclick()"
											type="button" value="..." class="InputButton"></TD>
								</TR>
								<TR   style="display:none" >
									<TD style="HEIGHT: 23px">Balance Date&nbsp;</TD>
									<TD style="HEIGHT: 23px">
										<INPUT class="InputText" id="txtDate" style="WIDTH: 80px; HEIGHT: 20px" type="text" maxLength="35"
											size="8" name="Text1" runat="server" Width="138px" Height="20px" readOnly></TD>
								</TR>
								<TR style="display:none">
									<td style="HEIGHT: 9px">Balance Amount</td>
									<td style="HEIGHT: 9px"><INPUT class="InputText" id="txtAmt" style="WIDTH: 80px; HEIGHT: 20px" type="text" maxLength="35"
											size="8" name="Text1" runat="server" Width="138px" Height="20px" readOnly></td>
								</TR>
								<TR>
								</TR>
								<TR>
									<TD style="HEIGHT: 6px"></TD>
									<TD style="HEIGHT: 6px"></TD>
								</TR>
								<TR>
									<TD></TD>
									<TD align="right"><INPUT class="inputbutton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="n"
											onclick="ClearDetails()" type="button" value="New" name="Submit1"> <INPUT class="inputbutton" id="cmdSave" style="WIDTH: 80px; HEIGHT: 20px" accessKey="s"
											onclick="return ValidateEntry();" type="submit" value="Save" name="cmdSave" runat="server">
										<INPUT class="inputbutton" id="cmdUpdate" style="DISPLAY: none; WIDTH: 80px; HEIGHT: 20px"
											accessKey="u" onclick="return ValidateEntry();" type="submit" value="Update" name="Submit1"
											runat="server"></TD>
								</TR>
							</TABLE>
						</TD>
						<TD vAlign="top">
							<TABLE id="Table1" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; WIDTH: 100%; BORDER-BOTTOM: 1px solid; HEIGHT: 52px"
								cellSpacing="1" cellPadding="1" width="100%" border="1">
								<TR>
									<TD colSpan="4"><asp:xml id="XmlAccountDetails" runat="server" TransformSource="css/Account_Master.xslt"></asp:xml></TD>
								</TR>
								<tr>
									<td>
										<asp:button id="cmdFirst" accessKey="{" designtimesp="14017" runat="server" Height="20px" Width="24px"
											CssClass="InputButton" Text="<<"></asp:button>
										<asp:button id="cmdPrev" accessKey="<" runat="server" Height="20px" Width="20px" CssClass="InputButton"
											Text="<"></asp:button>&nbsp; Page&nbsp;&nbsp;
										<asp:label id="currentpg" runat="server" Width="16px">1</asp:label>&nbsp;of&nbsp;&nbsp;
										<asp:label id="TotalPg" runat="server" Width="19px">1</asp:label>&nbsp;
										<asp:button id="cmdNext" accessKey=">" runat="server" Height="20px" Width="20px" CssClass="InputButton"
											Text=">"></asp:button>
										<asp:button id="cmdLast" accessKey="}" designtimesp="14022" runat="server" Height="20px" Width="20px"
											CssClass="InputButton" Text=">>"></asp:button>&nbsp;&nbsp;&nbsp;
									</td>
								</tr>
							</TABLE>
						</TD>
					</TR>
					</TD></TR>
				</TABLE>
			</form>
		</DIV>
	</body>
</HTML>
