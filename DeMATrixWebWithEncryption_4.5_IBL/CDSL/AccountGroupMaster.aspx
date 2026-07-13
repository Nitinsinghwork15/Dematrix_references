<%@ Page language="c#" Codebehind="AccountGroupMaster.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.AccountGroupMaster" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>Account Group Master</title>
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<SCRIPT language="Javascript" src="./scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<script>
		function addhandlers(f)
		{
      for(var i = 0; i < f.length; i++)
			{
         var e = f[i];      
                    if (e.name == "txtGroupCode" ||
						e.name == "txtGroupDesc" ||						
						e.name == "txtParentDesc" ||
						e.name == "txtParentCode" )
					{        
						e.onkeypress = new Function ("eventHandler('STRING')") ;	
					}				
			}      
			return true ;
		}
	
		function cmdSearchParent_onClick()
		{
			var retVal;
			retVal = window.showModalDialog("../CDSL/frameAccountGroupHelpList.htm"); 
			if(retVal == null)
				return;
			document.all("txtParentCode").value=retVal.GroupCode;
			document.all("txtParentDesc").value=retVal.GroupDesc;
			document.all("lstGroupType").value=retVal.GroupType;
			//document.all("lstGroupType").readOnly=true;
			document.all("lstGroupType").disabled=true;
		}
	
		function ClearDetails()
		{
			document.getElementById("lblMessage").innerText="";
			document.all("txtGroupCode").value="";
			document.all("txtGroupDesc").value="";
			document.all("txtParentCode").value="*";
			document.all("txtParentDesc").value="";
			document.all("cmdSave").style.display="inline";
			document.all("cmdUpdate").style.display="none";
			document.all("cmdSearchParent").style.display="inline";
			//document.all("lstGroupType").readOnly=false;
			document.all("lstGroupType").disabled=false;
		}

		function ValidateEntry()
		{
			var sErrors="";
			if(document.all("txtGroupDesc").value.length==0)
				sErrors=sErrors + "Missing Group Description";
			if(sErrors.length!=0)
			{
				alert(sErrors);
				return false;
			}
			else
				return true;
		}
		</script>
	</HEAD>
	<body onload="InitializeMenuArea();addhandlers(document.all)">
		<DIV style="Z-INDEX: 1; LEFT: 40px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 5px">
			<form id="View_Group_master" method="post" runat="server">
				<TABLE id="MainPanel" cellSpacing="0" cellPadding="0" width="100%" border="0">
					<TR>
						<TD colSpan="2"><asp:label id="lblTitle" runat="server" Font-Bold="True" Font-Size="X-Small" CssClass="pagetitle"
								Width="328px" Height="20px">Account Group Master</asp:label></TD>
					</TR>
					<TR>
						<TD colSpan="2"><asp:label id="lblMessage" runat="server" WIDTH="526px" ForeColor="Red"></asp:label></TD>
					</TR>
					<TR>
						<TD style="WIDTH: 486px" vAlign="top" width="486">
							<TABLE id="Table2" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; WIDTH: 408px; BORDER-BOTTOM: 1px solid; HEIGHT: 120px"
								cellSpacing="0" cellPadding="0" border="0">
								<TR>
									<TD style="WIDTH: 83px"></TD>
									<TD></TD>
								</TR>
								<TR>
									<TD style="WIDTH: 83px">Group Code</TD>
									<TD><INPUT class="InputText" id="txtGroupCode" style="WIDTH: 88px; HEIGHT: 20px" readOnly type="text"
											maxLength="10" size="9" name="txtGroupCode" runat="server" Width="138px" Height="20px">&nbsp;</TD>
								</TR>
								<TR>
									<TD style="WIDTH: 83px">Description</TD>
									<TD><INPUT class="InputText" id="txtGroupDesc" style="WIDTH: 189px; HEIGHT: 20px" type="text"
											maxLength="50" size="50" name="txtGroupDesc" runat="server" Width="138px" Height="20px"></TD>
								</TR>
								<TR>
									<TD style="WIDTH: 83px">Parent Group</TD>
									<TD><INPUT class="InputText" id="txtParentCode" style="WIDTH: 88px; HEIGHT: 20px" readOnly
											type="text" maxLength="10" size="9" name="txtParentCode" runat="server" Width="138px"
											Height="20px"> <INPUT class="InputText" id="txtParentDesc" style="WIDTH: 189px; HEIGHT: 20px" readOnly
											type="text" maxLength="50" size="50" name="txtParentDesc" runat="server" Width="138px" Height="20px">
										<BUTTON class="InputButton" id="cmdSearchParent" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchParent_onClick();"
											name="cmdSearchParent" type="button" runat="server">...</BUTTON>
									</TD>
								</TR>
								<TR>
									<TD style="WIDTH: 83px">Group Type</TD>
									<TD><SELECT id="lstGroupType" style="WIDTH: 135px; HEIGHT: 20px" name="lstGroupType" runat="server"></SELECT></TD>
								</TR>
								<TR>
									<TD style="WIDTH: 83px">Default Side</TD>
									<TD><SELECT id="lstDefaultSide" style="WIDTH: 135px; HEIGHT: 20px" name="lstDefaultSide" runat="server"></SELECT></TD>
								</TR>
								<TR>
									<TD style="WIDTH: 83px"></TD>
									<TD align="right"><INPUT class="inputbutton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="n"
											onclick="ClearDetails()" type="button" value="New" name="cmdClear"> <INPUT class="inputbutton" id="cmdSave" style="WIDTH: 80px; HEIGHT: 20px" accessKey="s"
											onclick="return ValidateEntry();" type="submit" value="Save" name="cmdSave" runat="server">
										<INPUT class="inputbutton" id="cmdUpdate" style="DISPLAY: none; WIDTH: 80px; HEIGHT: 20px"
											accessKey="u" onclick="return ValidateEntry();" type="submit" value="Update" name="cmdUpdate"
											runat="server"></TD>
								</TR>
							</TABLE>
						</TD>
						<TD vAlign="top">
							<TABLE id="Table1" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; WIDTH: 100%; BORDER-BOTTOM: 1px solid; HEIGHT: 52px"
								cellSpacing="1" cellPadding="1" width="100%" border="1">
								<TR>
									<TD colSpan="4"><asp:xml id="XmlGroupDetails" runat="server" TransformSource="css/Group_Master.xslt"></asp:xml></TD>
								</TR>
							</TABLE>
						</TD>
					</TR>
				</TABLE>
			</form>
		</DIV>
	</body>
</HTML>
