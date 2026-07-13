<%@ Page language="c#" Codebehind="frmAccountStatistics.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.frmAccountStatistics" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>Account Statistics</title>
		<meta content="Microsoft Visual Studio .NET 7.1" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/tabsheet.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/IndividualAccnt.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<script>
		function validateSearchFilter()
		{
			
			var sErrors="";
			//var BusinessDate = window.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;
			var EntryDateFrom = document.all("txtFromDate").value;
			var EntryDateTo = document.all("txtToDate").value;
			if(EntryDateFrom =="dd/mm/yyyy" && EntryDateTo != "dd/mm/yyyy" )
			{
				sErrors = sErrors +"<LI>" + "Error, Enter From Entry Date.";
			}
			if(EntryDateFrom !="dd/mm/yyyy" && EntryDateTo == "dd/mm/yyyy" )
			{
				sErrors = sErrors +"<LI>" + "Error, Enter To Entry Date.";
			}
			
			if(EntryDateFrom != "dd/mm/yyyy" && EntryDateTo != "dd/mm/yyyy" )
				{
				if((isDate(EntryDateFrom,'dd/mm/yyyy')) && isDate(EntryDateTo,'dd/mm/yyyy'))	
				{
					var retValCompare = compareDates(EntryDateFrom,EntryDateTo);
			
					if(!retValCompare)
					{
					
						sErrors = sErrors +"<LI>" + "Error, From Entry Date must be greater or equal to To Entry Date.";
					}
				}
				else
				{
					return false;
				}
			}
			if(EntryDateFrom == "dd/mm/yyyy" && EntryDateTo == "dd/mm/yyyy" )
			{
				sErrors = sErrors +"<LI>" + "Error, Please Enter Entry Date.";
			}
			if(sErrors=="")
			{
				document.all("divErrors").innerHTML =  sErrors;
				document.all("divErrors").style.display="none";
				document.all("divErrors").style.visibility="hidden";
				
				document.all("DivToggleErros").style.display="none";
				document.all("DivToggleErros").style.visibility="hidden";
				
				return true;
			}
			else
			{
				document.all("s1").style.display="block";
				document.all("divErrors").innerHTML =  sErrors;
				document.all("divErrors").style.display="block";
				document.all("divErrors").style.visibility="visible";
				
				document.all("DivToggleErros").style.display="block";
				document.all("DivToggleErros").style.visibility="visible";
				
				return false;			
			}
			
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
			document.all("s1").innerText="Hide Errors ";
		}
	}	
		function cmdSearchUsers_onclick()
		{
			//var sUserId;
			//sUserId = document.all("hdnUserId").value;
			var retVal;
			retVal = window.showModalDialog("../Core/frameUserList.htm"); 
			
			if(retVal == null)
				return;
			
			document.all("txtUserId").value=retVal.UserId;
		}
		function cmdSearchBranch_onclick()
		{
		var oArg = null;
		var retVal = window.showModalDialog("./FrameBranchHelpList.htm",oArg);			
		if (retVal != null)
			{				
				document.all("txtBranchCode").value =retVal.BranchCode;
			}
		}	
		function cmdSearchLocations_onclick() 
		{
			var sUserId; 
			//sUserId = document.all("hdnSessionUserId").value;
			var retVal;
			retVal = 
			window.showModalDialog("../Core/frameLocationHelpList.htm"); 
			if(retVal != null)
			{ document.all("txtLocationId").value=retVal.LocationId; 
			}
		}
		function cmdClear_onClick()
		{
			document.all("txtLocationId").value ="";
			document.all("txtBranchCode").value="";
			document.all("txtFromDate").value="dd/mm/yyyy";
			document.all("txtToDate").value="dd/mm/yyyy";
			document.all("txtUserId").value="";
			document.all("divErrors").style.display="none";
			document.all("s1").style.display="none";
		}
		function bodyonload()
		{
			InitializeMenuArea();
			addhandlers(document.all);
			document.all("lblMessage").value="";
			
			//var businessdate = window.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;
			//document.all("hdnBusinessDate").value = businessdate ;
			//alert(businessdate );
			//document.all("txtExecDateFrom").value = businessdate ;
			//document.all("txtExecDateTo").value = businessdate ;
		}
		function addhandlers(f)
		{
			for(var i = 0; i < f.length; i++)
			{	
				var e = f[i];             
			 
	 			if (e.name == "txtFromDate" || e.name == "txtToDate")
				{        
					e.onkeydown = new Function("date_onkeydown();");
					continue;				
				}        
				 // numbers  
				if (	 e.name == "txtLocationId" ||
						e.name == "txtUserId" || e.name == "txtBranchCode" 
				
        			)
				{        
		        
					e.onkeypress = new Function ("eventHandler('FILTER')") ;	
				}
			 
			}
		}
		function Body_Unload()
		{
		}

		</script>
	</HEAD>
	<body onload="bodyonload()" onunload="Body_Unload()">
		<DIV style="Z-INDEX: 101; LEFT: 50px; VISIBILITY: visible; WIDTH: 48.27%; POSITION: absolute; TOP: 10px; HEIGHT: 384px">
			<form id="frmInstructionStatistics" method="post" runat="server">
				<table width="100%">
					<TR>
						<TD>
							<DIV class="pagetitle" id="lblTitle" style="DISPLAY: inline; WIDTH: 357px; HEIGHT: 16px"
								align="left" runat="server" ms_positioning="FlowLayout">Account&nbsp;Statistics</DIV>
						</TD>
					</TR>
					<tr>
						<td><asp:label id="lblMessage" runat="server" ForeColor="#C00000" Width="563px"></asp:label></td>
					</tr>
				</table>
				<table id="tblInputFlds" style="BORDER-RIGHT: lightsteelblue 1px solid; BORDER-TOP: lightsteelblue 1px solid; BORDER-LEFT: lightsteelblue 1px solid; WIDTH: 568px; BORDER-BOTTOM: lightsteelblue 1px solid; HEIGHT: 92px"
					width="568" border="1">
					<tr>
						<td style="WIDTH: 59px; HEIGHT: 23px">Location</td>
						<td style="WIDTH: 109px; HEIGHT: 23px"><input class="inputtext" id="txtLocationId" style="WIDTH: 80px; HEIGHT: 20px" maxLength="15"
								size="8" name="txtLocationId" runat="server">&nbsp;<BUTTON class="InputButton" id="cmdSearchLocation" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchLocations_onclick();"
								name="cmdSearchLocation" type="button" runat="server">...</BUTTON></td>
						<td style="WIDTH: 90px; HEIGHT: 23px">Branch</td>
						<td style="WIDTH: 109px; HEIGHT: 23px"><input class="inputtext" id="txtBranchCode" style="WIDTH: 80px; HEIGHT: 20px" maxLength="6"
								size="8" name="txtBranchCode" runat="server">&nbsp;<INPUT class="inputbutton" id="cmdSearchBranch" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchBranch_onclick();"
								type="button" value="..." name="Button1" runat="server"></td>
						<td style="HEIGHT: 23px" colSpan="2"><input id="chkIsBillable" style="DISPLAY: none" type="checkbox" name="chkIsBillable" runat="server">
							<asp:label id="lblBranchwise" runat="server" Width="72px" Visible="False">Branchwise</asp:label></td>
					</tr>
					<tr>
						<td style="WIDTH: 59px">UserId</td>
						<td style="WIDTH: 109px"><input class="inputtext" id="txtUserId" style="WIDTH: 80px; HEIGHT: 20px" maxLength="8"
								size="8" name="txtUserId" runat="server">&nbsp;<BUTTON class="InputButton" id="cmdSearchUser" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchUsers_onclick();"
								name="cmdSearchUser" type="button" runat="server">...</BUTTON></td>
						<td style="WIDTH: 90px">Execution Date</td>
						<td style="WIDTH: 201px" colSpan="2"><INPUT class="inputtext" id="txtFromDate" style="WIDTH: 78px; HEIGHT: 20px" type="text"
								maxLength="10" size="7" value="dd/mm/yyyy" name="txtFromDate" runat="server">To
							<INPUT class="inputtext" id="txtToDate" style="WIDTH: 77px; HEIGHT: 20px" type="text" maxLength="10"
								size="7" value="dd/mm/yyyy" name="txtToDate" runat="server"></td>
						<td>&nbsp;
						</td>
					</tr>
					<tr align="right">
						<td align="right" colSpan="6"><INPUT id="hdnTotalPage" style="WIDTH: 16px; HEIGHT: 20px" type="hidden" size="1" name="hdnTotalPage"
								runat="server"><INPUT id="hdnCurrentPage" style="WIDTH: 16px; HEIGHT: 20px" type="hidden" size="1" name="hdnCurrentPage"
								runat="server"><INPUT id="hdnLastPage" style="WIDTH: 16px; HEIGHT: 20px" type="hidden" size="1" name="Hidden1"
								runat="server"><INPUT id="hdnBusinessDate" style="WIDTH: 18px; HEIGHT: 19px" type="hidden" size="1" name="hdnBusinessDate"
								runat="server"><INPUT id="hdnUserId" style="WIDTH: 18px; HEIGHT: 19px" type="hidden" size="1" name="hdnUserId"
								runat="server">&nbsp;<INPUT class="inputButton" id="cmdSearch" style="WIDTH: 80px; HEIGHT: 20px" accessKey="E"
								onclick="return validateSearchFilter()" type="submit" value="Search" name="cmdSearch" runat="server">&nbsp;<input class="inputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="C"
								onclick="cmdClear_onClick()" type="button" value="Clear" name="cmdClear" runat="server">
						</td>
					</tr>
					<tr>
						<td colSpan="6"></td>
					</tr>
				</table>
				<TABLE id="pnlResultDisplay" width="464" style="WIDTH: 464px; HEIGHT: 262px">
					<TR>
						<TD vAlign="top" noWrap align="left">
							<table style="DISPLAY: none">
								<TR>
									<TD><INPUT class="inputButton" id="cmdFirst" style="DISPLAY: none; WIDTH: 20px; HEIGHT: 20px"
											disabled type="button" value="<<" name="cmdFirst" runat="server"><INPUT class="inputButton" id="cmdPrev" style="DISPLAY: none; WIDTH: 20px; HEIGHT: 20px"
											disabled type="button" value="<" name="cmdFirst" runat="server">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</TD>
									<TD>&nbsp;</TD>
									<TD><asp:label id="lblPageDetails" runat="server" Width="130px"></asp:label></TD>
									<TD><INPUT class="inputButton" id="cmdNext" style="DISPLAY: none; WIDTH: 20px; HEIGHT: 20px"
											disabled type="button" value=">" name="cmdNext" runat="server"><INPUT class="inputButton" id="cmdLast" style="DISPLAY: none; WIDTH: 20px; HEIGHT: 20px"
											disabled type="button" value=">>" name="cmdLast" runat="server">
									</TD>
									<TD><asp:label id="lblTotalRecords" runat="server" Width="144px"></asp:label></TD>
									<TD></TD>
								</TR>
							</table>
						</TD>
						<TD></TD>
						<TD vAlign="top" align="right" width="50%"></TD>
					</TR>
					<TR>
						<TD colSpan="3">
							<div id="divResult" style="WIDTH: 408px; HEIGHT: 210px"><asp:xml id="XmlInstructionStatistics" runat="server" TransformSource="css/AccountStatistics.xslt"></asp:xml></div>
						</TD>
					</TR>
				</TABLE>
			</form>
		</DIV>
		<div id="DivToggleErros" style="DISPLAY: none; Z-INDEX: 102; LEFT: 250px; COLOR: #ff0033; POSITION: absolute; TOP: 5px; BACKGROUND-COLOR: #ffffcc"
			runat="server"><span id="s1" style="CURSOR: hand; BACKGROUND-COLOR: gainsboro" onclick="HideErrors();"
				runat="server">Hide</span>
		</div>
		<div id="divErrors" style="Z-INDEX: 102; LEFT: 250px; WIDTH: 30.86%; COLOR: #ff0000; POSITION: absolute; TOP: 18px; HEIGHT: 0.01%"
			runat="server"></div>
	</body>
</HTML>
