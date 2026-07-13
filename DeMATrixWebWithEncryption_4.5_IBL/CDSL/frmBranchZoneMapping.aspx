<%@ Page language="c#" Codebehind="frmBranchZoneMapping.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.frmBranchZoneMapping" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>frmBranchZoneMapping</title>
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
		
		function cmdSave_Click()
		{
			var sErrors ="";
						
			if(document.all("txtBranchCode").value == "")
			{
				sErrors = sErrors + "Select the Branch to map with Zone.";
			}
			else if(document.all("txtZoneCode").value == "")
			{
				sErrors = sErrors + "Enter the Zone Code to map the selected branch.";
			}
			
			if(sErrors=="")
			{				
				return true;
			}
			else
			{
				alert(sErrors);
				return false;			
			}
			
		}
		function cmdUpdate_Click()
		{
			var sErrors ="";
						
			if(document.all("txtZoneCode").value == "")
			{
				sErrors = sErrors + "Enter the Zone Code to change the branch zone mapping.";
			}			
			if(sErrors=="")
			{				
				return true;
			}
			else
			{
				alert(sErrors);
				return false;			
			}
			
		}
		function cmdDelete_Click()
		{
			var sErrors ="";
						
			if(document.all("txtZoneCode").value == "")
			{
				sErrors = sErrors + "Enter the Zone Code to delete the branch zone mapping.";
			}			
			if(sErrors=="")
			{				
				return true;
			}
			else
			{
				alert(sErrors);
				return false;			
			}		
		}
		function body_onload()
		{		 
			var TabNo = document.all("hdnTabNo").value;
			fnTabClick(TabNo);
		}
		// Search Zone
		function cmdSearchZone_OnClick()
		{
			var oArg = null;
			var retVal = window.showModalDialog("./FrameZoneHelpList.htm",oArg);			
			if (retVal != null)
			{				
				document.all("txtSearchZoneCode").value = retVal.ZoneId;					
				
			}
		}
		function cmdZone_OnClick()
		{
			var oArg = null;
			var retVal = window.showModalDialog("./FrameZoneHelpList.htm",oArg);			
			if (retVal != null)
			{					
				document.all("txtZoneCode").value = retVal.ZoneId;
				document.all("txtZoneName").value = retVal.ZoneName;		
			}
		}
		function fnTabClick(TabNo)
		{
			
			
			document.all("pnlSearch").style.display="inline";
			//document.all("Td2").className="clsTabSelected1";
			
		}
		
		function HideErrors()
		{
			if(document.all("divErrors").style.display=="block")
			{
			document.all("divErrors").style.display="none";
			document.all("divErrors").style.visibility="hidden";
			document.all("s1").innerText="Show Errors";
			
			}
			else
			{
			document.all("divErrors").style.display="block";
			document.all("divErrors").style.visibility="visible";
			document.all("s1").innerText="Hide Errors";
			}
		}
			
		function cmdClear_OnClick()
		{
			document.all("txtSearchBranchCode").value = "";
			document.all("txtSearchZoneCode").value = "";		
			document.all("txtBranchCode").value = "";
			document.all("txtBranchName").value = "";		
			document.all("txtZoneCode").value = "";
			document.all("txtZoneName").value = "";
			
		}
			
		function addhandlers(f)
		{
			for(var i = 0; i < f.length; i++)
			{
				var e = f[i];      
				if (					
					e.name == "txtSearchBranchCode" 					
        			)
				{        
					e.onkeypress = new Function ("eventHandler('NUMBER')") ;	
				}
				else if(e.name == "txtSearchZoneCode" || e.name == "txtZoneCode")
				{
					var genericMask  = 	"`-_./!#$%^&*\\';:()~{}<>[]\\\\?+=|\"@";										   
					e.onkeypress = new Function ("eventHandler('STRING','" + genericMask + "')");		
				} 
	        }
	        return true;	        
		}
		
		</script>
	</HEAD>
	<body onload="InitializeMenuArea();addhandlers(document.all);body_onload()">
		<DIV style="Z-INDEX: 1; LEFT: 50px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 5px">
			<form id="Branch_Zone_Mapping" method="post" runat="server">
				<asp:label id="lblTitle" runat="server" Width="413px" Height="20px" Font-Bold="True" Font-Size="X-Small"
					CssClass="pageTitle">Branch Zone Mapping</asp:label><asp:label id="lblMessage" runat="server" Width="464px" ForeColor="Red"></asp:label><INPUT id="hdnTabNo" style="DISPLAY: none; WIDTH: 13px; HEIGHT: 19px" type="text" maxLength="2"
					size="1" value="1" runat="server">
				<TABLE width="100%" border="1" runat="server">
					<TR id="pnlSearch" style="DISPLAY: none" height="280">
						<td width="100%" colSpan="2">
							<table width="100%">
								<TBODY>
									<TR>
										<TD style="WIDTH: 571px" width="573">
											<TABLE id="Table2" cellSpacing="0" cellPadding="0" width="100%" border="0">
												<TR>
													<TD>Branch</TD>
													<TD><INPUT class="inputtext" id="txtSearchBranchCode" style="WIDTH: 80px; HEIGHT: 20px" type="text"
															maxLength="6" size="8" name="txtBranchCode" runat="server"></TD>
													<TD>Zone Code</TD>
													<TD><INPUT class="inputtext" id="txtSearchZoneCode" style="WIDTH: 145px; HEIGHT: 20px" type="text"
															maxLength="20" size="8" name="txtBranchCode" runat="server">&nbsp;<INPUT class="InputButton" id="cmdZoneIdSearch" style="WIDTH: 20px; HEIGHT: 20px" accessKey="cmdZoneIdSearch"
															onclick="cmdSearchZone_OnClick();" type="button" value="..." name="cmdZoneIdSearch"></TD>
													<TD></TD>
													<TD align="right"><INPUT class="inputbutton" id="cmdSearch" style="WIDTH: 76px; HEIGHT: 20px" accessKey="S"
															onclick="" type="submit" value="Search" name="cmdSearch" runat="server">&nbsp;<INPUT class="inputbutton" id="cmdClear" style="WIDTH: 76px; HEIGHT: 20px" accessKey="S"
															onclick="cmdClear_OnClick();" type="button" value="Clear" name="cmdClear" runat="server"></TD>
												</TR>
											</TABLE>
										</TD>
										<TD vAlign="top" width="35%"></TD>
									</TR>
									<tr>
										<td width="573" style="WIDTH: 571px">
											<div style="OVERFLOW: auto; WIDTH: 100%; HEIGHT: 299px"><asp:xml id="xmlBranchZoneMap" runat="server" TransformSource="css/BranchZoneMapping.xslt"></asp:xml></div>
											&nbsp;
										</td>
										<td vAlign="top" width="35%">
											<TABLE id="Table1" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; WIDTH: 100%; BORDER-BOTTOM: 1px solid"
												cellSpacing="1" cellPadding="1" runat="server">
												<TR>
													<TD style="WIDTH: 75px">Branch Code</TD>
													<TD><INPUT class="inputtext" id="txtBranchCode" style="WIDTH: 145px; HEIGHT: 20px" readOnly
															type="text" maxLength="16" size="14" name="txtBranchCode" runat="server"></TD>
												</TR>
												<TR>
													<TD style="WIDTH: 75px">Branch</TD>
													<TD><INPUT class="inputtext" id="txtBranchName" style="WIDTH: 225px; HEIGHT: 20px" readOnly
															type="text" maxLength="20" size="22" name="txtBranchName" runat="server"></TD>
												</TR>
												<TR>
													<TD style="WIDTH: 75px">Zone Code</TD>
													<TD><INPUT class="inputtext" id="txtZoneCode" style="WIDTH: 145px; HEIGHT: 20px" type="text"
															maxLength="20" size="14" name="txtZoneCode" runat="server">&nbsp;<INPUT class="InputButton" id="cmdZoneSearch" style="WIDTH: 20px; HEIGHT: 20px" accessKey="cmdZoneSearch"
															onclick="cmdZone_OnClick();" type="button" value="..." name="cmdZoneSearch"></TD>
												</TR>
												<TR>
													<TD style="WIDTH: 75px; HEIGHT: 24px">Zone
													</TD>
													<TD style="HEIGHT: 24px"><INPUT class="inputtext" id="txtZoneName" style="WIDTH: 169px; HEIGHT: 20px" type="text"
															maxLength="20" size="22" name="txtZoneName" runat="server" readOnly></TD>
												</TR>
												<TR>
													<TD colSpan="3"></TD>
												</TR>
												<TR>
													<TD align="right" colSpan="2">&nbsp;<INPUT class="inputbutton" id="cmdSave" style="WIDTH: 76px; HEIGHT: 20px" accessKey="S"
															onclick="return cmdSave_Click();" type="submit" value="Save" name="cmdSave" runat="server">&nbsp;<INPUT class="inputbutton" id="cmdUpdate" style="WIDTH: 76px; HEIGHT: 20px" accessKey="S"
															onclick="return cmdUpdate_Click();" type="submit" value="Update" name="cmdUpdate" runat="server">&nbsp;<INPUT class="inputbutton" id="cmdDelete" style="WIDTH: 76px; HEIGHT: 20px" accessKey="S"
															onclick="return cmdDelete_Click();" type="submit" value="Delete" name="cmdDelete" runat="server">
													</TD>
												</TR>
											</TABLE>
										</td>
									</tr>
					</TR>
				</TABLE>
				</TD></TR>
				<TR class="clsTab" height="20" width="100%">
					<td colSpan="2"></td>
				</TR>
				</TBODY></TABLE></form>
			<INPUT id="hdnHelpFileName" type="hidden" value="..\nsdl\help\1033\Help_Slip_inventory.htm"
				name="hdnHelpFileName">
		</DIV>
		<div id="DivToggleErros" style="DISPLAY: none; Z-INDEX: 102; LEFT: 550px; COLOR: #ff0033; POSITION: absolute; TOP: 5px; BACKGROUND-COLOR: gainsboro"
			runat="server"><span id="s1" style="CURSOR: hand" onclick="HideErrors();" runat="server"><u>Hide 
					Errors</u></span>
		</div>
		<div id="divErrors" style="DISPLAY: none; Z-INDEX: 102; LEFT: 550px; COLOR: #ff0033; POSITION: absolute; TOP: 18px; BACKGROUND-COLOR: gainsboro"
			runat="server"></SPAN></div>
	</body>
</HTML>
