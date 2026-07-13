<%@ Page language="c#" Codebehind="frmHelpListScrips.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.LADS.frmHelpListScrips" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>frmViewLoanRequests</title>
		<meta content="Microsoft Visual Studio .NET 7.1" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<!--<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>-->
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/tabsheet.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<script language="javascript">

			
		function addhandlers(f)
		{ 
			for(var i = 0; i < f.length; i++)
			{
				var e = f[i];    
					    
				// Dates        
					if (e.name == "txtMargin")		
					{        
						e.onkeypress = new Function ("eventHandler('AMOUNT','.')") ;	
						continue;
					}  
				else if (e.name == "txtScripIsin")
					{    
						e.onkeypress = new Function ("eventHandler('ISIN','')") ;	
						continue;
					}  
					if (
						e.name == "txtSearchSymbol" ||
						e.name == "txtSearchSeries" ||
						e.name == "txtSearchBseCode"||
						e.name == "txtSearchSymbol"  
						)
						{
							//e.onkeypress = new Function ("eventHandler('SLIP')");	
							var genericMask  = "!@#$%^&*_\\'{}<>[]-?+=|/\"";            
							e.onkeypress = new Function ("eventHandler('STRING','"+genericMask +"');") ;
							continue;
							
						}		

			}               
				return true ;
			    
		}
		
		
			function ValidateFilter()
			{
				var sErrors="";
				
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
			function cmdClear_onClick()
			{
				
				document.all("txtMargin").value = "";
				document.all("txtScripIsin").value = "";
				document.all("txtScripName").value = "";
				document.all("txtSearchSymbol").value = "";
				document.all("txtSearchSeries").value = "";
				document.all("txtSearchBseCode").value = "";
				document.all("txtSearchSymbol").value = "";
				document.all("txtSearchSymbol").value = "";
				document.all("txtSearchSeries").value = "";
				document.all("txtSearchBseCode").value = "";
				document.all("txtSearchOthExchange").value = "";
				document.all("lstSearchStatus").selectedIndex = 0;
				document.all("lstScripCategory").selectedIndex = 0;
				
			}
		</script>
	</HEAD>
	<body onload="addhandlers(document.all);">
		<form id="Form1" method="post" runat="server">
			<table>
				<tr>
					<td><asp:label id="lblTitle" runat="server" CssClass="pageTitle" Font-Size="X-Small" Font-Bold="True"
							Width="413px">Scrip Master Helplist</asp:label></td>
				</tr>
				<tr>
					<td><asp:label id="lblMessage" runat="server" CssClass="cslmsg" EnableViewState="False" WIDTH="526px"
							ForeColor="#C00000"></asp:label></td>
				</tr>
				<tr>
					<td>
						<TABLE id="Table1">
							<TR>
								<TD>Category</TD>
								<TD style="WIDTH: 110px"><SELECT id="lstScripCategory" style="WIDTH: 104px; HEIGHT: 20px" name="lstScripCategory"
										runat="server">
										<OPTION value="A" selected>Approved</OPTION>
										<OPTION value="U">Unapproved</OPTION>
									</SELECT></TD>
								<TD></TD>
								<TD></TD>
							</TR>
							<TR>
								<TD style="HEIGHT: 1px">
									ISIN</TD>
								<TD style="WIDTH: 110px; HEIGHT: 1px"><INPUT class="inputtext" id="txtScripIsin" style="WIDTH: 104px; HEIGHT: 20px" type="text"
										maxLength="12" size="12" name="txtScripIsin" runat="server"></TD>
								<TD style="WIDTH: 112px; HEIGHT: 1px">
									Company&nbsp;Name</TD>
								<TD style="HEIGHT: 1px"><INPUT class="inputtext" id="txtScripName" style="WIDTH: 160px; HEIGHT: 20px" type="text"
										maxLength="20" size="21" name="txtScripName" runat="server"></TD>
							</TR>
							<TR>
								<TD>
									Margin</TD>
								<TD style="WIDTH: 110px"><INPUT class="inputtext" id="txtMargin" style="WIDTH: 104px; HEIGHT: 20px" type="text"
										maxLength="22" size="12" name="txtMargin" runat="server"></TD>
								<TD>Symbol</TD>
								<TD><INPUT class="inputtext" id="txtSearchSymbol" style="WIDTH: 104px; HEIGHT: 20px" type="text"
										maxLength="14" size="12" name="Text2" runat="server"></TD>
							</TR>
							<TR>
								<TD>Series</TD>
								<TD style="WIDTH: 110px"><INPUT class="inputtext" id="txtSearchSeries" style="WIDTH: 104px; HEIGHT: 20px" type="text"
										maxLength="14" size="12" name="Text2" runat="server"></TD>
								<TD>BSE Code</TD>
								<TD><INPUT class="inputtext" id="txtSearchBseCode" style="WIDTH: 104px; HEIGHT: 20px" type="text"
										maxLength="9" size="12" name="Text2" runat="server"></TD>
							</TR>
							<TR>
								<TD>Other Exchg
								</TD>
								<TD style="WIDTH: 110px"><INPUT class="inputtext" id="txtSearchOthExchange" style="WIDTH: 104px; HEIGHT: 20px" type="text"
										maxLength="9" size="12" name="Text2" runat="server"></TD>
								<TD>Status</TD>
								<TD><SELECT id="lstSearchStatus" style="WIDTH: 160px; HEIGHT: 20px" name="lstClientType" runat="server"></SELECT></TD>
							</TR>
							<TR>
								<TD></TD>
								<TD style="WIDTH: 110px"></TD>
								<TD><INPUT id="hdnCurrentPage" style="WIDTH: 16px; HEIGHT: 15px" type="hidden" size="1" name="hdnCurrentPage"
										runat="server"><INPUT id="hdnTotalPage" style="WIDTH: 16px; HEIGHT: 12px" type="hidden" size="1" name="hdnTotalPage"
										runat="server"><INPUT id="hdnLastPage" style="WIDTH: 16px; HEIGHT: 8px" type="hidden" size="1" name="Hidden1"
										runat="server"><INPUT id="hdnBoStatus" style="WIDTH: 16px; HEIGHT: 15px" type="hidden" size="1" name="hdnBoStatus"
										runat="server"><INPUT id="hdnOpMode" style="WIDTH: 16px; HEIGHT: 15px" type="hidden" size="1" name="hdnOpMode"
										runat="server"></TD>
								<TD align="right"><INPUT class="inputbutton" id="cmdSearch" style="WIDTH: 80px; HEIGHT: 20px" accessKey="S"
										onclick="return ValidateFilter();" type="submit" value="Search" name="cmdSearch" runat="server">&nbsp;<INPUT class="inputbutton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="S"
										onclick="cmdClear_onClick()" type="button" value="Clear" name="cmdClear" runat="server">
								</TD>
							</TR>
						</TABLE>
					</td>
				</tr>
				<tr>
					<td><INPUT class="inputButton" id="cmdFirst" style="DISPLAY: none; WIDTH: 20px; HEIGHT: 20px"
							disabled type="button" value="<<" name="cmdFirst" runat="server">&nbsp;<INPUT class="inputButton" id="cmdPrev" style="DISPLAY: none; WIDTH: 20px; HEIGHT: 20px"
							disabled type="button" value="<" name="cmdFirst" runat="server">
						<asp:label id="lblPageDetails" runat="server" Width="124px"></asp:label>&nbsp;<INPUT class="inputButton" id="cmdNext" style="DISPLAY: none; WIDTH: 20px; HEIGHT: 20px"
							disabled type="button" value=">" name="cmdNext" runat="server">&nbsp;<INPUT class="inputButton" id="cmdLast" style="DISPLAY: none; WIDTH: 20px; HEIGHT: 20px"
							disabled type="button" value=">>" name="cmdLast" runat="server">
						<asp:label id="lblTotalRecords" runat="server" Width="164px"></asp:label></td>
				</tr>
				<tr>
					<td><asp:xml id="XmlLADSAccountMaster" runat="server" TransformSource="css/HelpListScripMaster.xslt"></asp:xml></td>
				</tr>
			</table>
		</form>
	</body>
</HTML>
