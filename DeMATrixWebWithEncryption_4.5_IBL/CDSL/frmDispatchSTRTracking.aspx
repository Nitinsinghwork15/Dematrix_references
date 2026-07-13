<%@ Page language="c#" Codebehind="frmDispatchSTRTracking.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.frmDispatchSTRTracking" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>Dispatch STR Tracking</title>
		<meta content="True" name="vs_showGrid">
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/tabsheet.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<script language="Javascript">

	function body_onload()
	{
		
	}
	
	
	
	function ValidateSearchDetails()
	{
		var sErrors="";
		
		if((document.all("txtDateFrom").value == "dd/mm/yyyy") || (document.all("txtDateTo").value == "dd/mm/yyyy"))
		{
			sErrors = sErrors + "Enter Valid Date range.\n";
		}
		
		if((document.all("txtDateFrom").value != "dd/mm/yyyy") && (document.all("txtDateTo").value != "dd/mm/yyyy"))
		{
			var retValCompare = compareDates(document.all("txtDateFrom").value,document.all("txtDateTo").value);
			if(!retValCompare)
			{
				sErrors = sErrors + "From date should be less than To date.\n";
			}					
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

	function cmdCler_Click()
	{
		document.all("txtClientId").value="";
		document.all("txtBranch").value="";
		document.all("txtConfByUser").value="";
		document.all("txtDateFrom").value="dd/mm/yyyy";
		document.all("txtDateTo").value="dd/mm/yyyy";
	
	}
	function cmdSearchBranch_onclick()
		{
		var oArg = null;
		var retVal = window.showModalDialog("../CDSL/FrameBranchHelpList.htm",oArg);			
		if (retVal != null)
			{				
				document.all("txtBranch").value =retVal.BranchCode;
			}
		}
	function addhandlers(f)
	{
		for(var i = 0; i < f.length; i++)
		{
			var e = f[i];      
			
			if (e.name == "txtClientId" || e.name == "txtBranch"  )
			{        
				e.onkeypress = new Function ("eventHandler('NUMBER','')") ;	
			}
			 
			else if(e.name == "txtConfByUser" )
			{
				e.onkeypress = new Function ("eventHandler('STRING','')") ;	
			} 
			
			else if (e.name == "txtDateFrom" || e.name == "txtDateTo")
			{ 			
				e.onkeydown = new Function("date_onkeydown();");			
			}  
				     
		}		      
		
			return true ; 
	}

 function cmdClientId_OnClick()
	{
		var retVal; 
		var oArg = new Object();
		oArg.AcctType="All";
		retVal = window.showModalDialog("FrameBOClientHelpList.htm",oArg); 
		if(retVal == null)
		{
			return;
		}	
		document.all("txtClientId").value=retVal.ClientId.right(8);
	}
	
	
	
	
	
		</script>
	</HEAD>
	<body language="javascript" onload="body_onload();addhandlers(document.all);InitializeMenuArea();">
		<DIV style="Z-INDEX: 1; POSITION: absolute; WIDTH: 96.44%; HEIGHT: 709px; VISIBILITY: visible; TOP: 10px; LEFT: 40px">
			<form id="InwardSlips" method="post" runat="server">
				<TABLE width="70%">
					<TR>
						<TD style="WIDTH: 761px; HEIGHT: 16px" align="left"><asp:label id="lblTitle" runat="server" ForeColor="Blue" Width="413px" Font-Bold="True" Font-Size="X-Small"
								CssClass="&#13;&#10;&#9;&#9;&#9;&#9;&#9;&#9;Title"> Dispatch Of STR to FIU-IND</asp:label></TD>
					</TR>
					<TR>
						<td vAlign="top">
							<table style="WIDTH: 656px; HEIGHT: 414px">
								<tr>
									<td style="WIDTH: 431px" vAlign="top">
										<table style="BORDER-BOTTOM: 1px solid; BORDER-LEFT: 1px solid; WIDTH: 776px; HEIGHT: 399px; BORDER-TOP: 1px solid; BORDER-RIGHT: 1px solid"
											borderColor="aliceblue" width="776">
											<TR>
												<TD style="WIDTH: 108px">Date range From</TD>
												<TD style="WIDTH: 379px; HEIGHT: 24px"><INPUT class="InputText" id="txtDateFrom" style="WIDTH: 80px; HEIGHT: 20px" maxLength="10"
														size="10" value="dd/mm/yyyy" name="txtDateFrom" runat="server" Width="138" Height="20" tabIndex="1">&nbsp; 
													To <INPUT class="InputText" id="txtDateTo" style="WIDTH: 80px; HEIGHT: 20px" maxLength="10"
														size="10" value="dd/mm/yyyy" name="txtDateTo" runat="server" Width="138" Height="20" tabIndex="2">&nbsp;<FONT color="red">*</FONT></TD>
											</TR>
											<TR>
												<TD style="WIDTH: 108px">Client&nbsp;ID</TD>
												<TD style="WIDTH: 400px; HEIGHT: 24px">
												<INPUT style="Z-INDEX: 0; WIDTH: 59px; HEIGHT: 20px" id="txtClientDpId" class="inputText"
														readOnly maxLength="8" size="5" name="txtClientDpId" runat="server">
														<INPUT class="InputText" id="txtClientId" style="WIDTH: 59px; HEIGHT: 20px" tabIndex="3"
														maxLength="8" size="9" name="txtClientId" runat="server" onchange="addZerosToLeft(this);">&nbsp;
														<INPUT class="InputButton" id="cmdFromSearchClient" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdClientId_OnClick()"
														tabIndex="4" type="button" value="..." name="cmdFromSearchClient">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 
													&nbsp;Branch <INPUT class="InputText" id="txtBranch" style="WIDTH: 88px; HEIGHT: 20px" tabIndex="5"
														maxLength="6" size="9" name="txtBranch" runat="server"> <INPUT class="inputbutton" id="cmdSearchBranch" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchBranch_onclick();"
														tabIndex="6" type="button" value="..." name="cmdSearchBranch">
												</TD>
												
											</TR>
											<TR>
												<TD style="WIDTH: 108px">Confirmed by
												</TD>
												<TD style="WIDTH: 379px; HEIGHT: 17px"><INPUT class="InputText" id="txtConfByUser" style="WIDTH: 112px; HEIGHT: 20px" tabIndex="7"
														maxLength="10" size="13" name="txtConfByUser" runat="server"></TD>
											</TR>
											<TR>
												<TD style="HEIGHT: 24px" align="right" colSpan="2"><INPUT class="InputButton" id="cmdSearch" style="WIDTH: 80px; HEIGHT: 20px" tabIndex="8"
														type="submit" value="Search" name="cmdSearch" onclick="return ValidateSearchDetails();" runat="server">&nbsp;<INPUT class="InputButton" id="Button3" style="WIDTH: 80px; HEIGHT: 20px" onclick="cmdCler_Click();"
														tabIndex="9" type="button" value="Clear" name="cmdClear" runat="server"></TD>
											</TR>
											<TR>
												<TD style="WIDTH: 443px; HEIGHT: 23px" align="left" colSpan="2"><asp:label id="lblMessage" runat="server" ForeColor="Red" Width="330px">Label</asp:label></TD>
											</TR>
											<TR id="MappingDetails">
												<TD vAlign="top" colSpan="2"><STRONG>
														<DIV id="divResult" style="WIDTH: 100%; HEIGHT: 232px; OVERFLOW: auto"><asp:xml id="XMlViewSTRDetails" runat="server" TransformSource="css/ViewSTRDetails.xslt"></asp:xml>&nbsp;
														</DIV>
													</STRONG>
												</TD>
											</TR>
											<tr>
												<td align="right" colSpan="2"><INPUT class="InputButton" id="CmdConfirm" style="WIDTH: 80px; HEIGHT: 20px" tabIndex="10"
														type="submit" value="Confirm" name="CmdConfirm" runat="server"></td>
											</tr>
										</table>
									</td>
								</tr>
							</table>
						</td>
					</TR>
				</TABLE>
			</form>
		</DIV>
	</body>
</HTML>
