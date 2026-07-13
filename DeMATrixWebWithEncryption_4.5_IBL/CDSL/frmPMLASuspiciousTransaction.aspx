<%@ Page language="c#" Codebehind="frmPMLASuspiciousTransaction.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.frmPMLASuspiciousTransaction" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>frmPMLASuspiciousTransaction</title>
		<meta name="GENERATOR" Content="Microsoft Visual Studio .NET 7.1">
		<meta name="CODE_LANGUAGE" Content="C#">
		<meta name="vs_defaultClientScript" content="JavaScript">
		<meta name="vs_targetSchema" content="http://schemas.microsoft.com/intellisense/ie5">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<script type="text/javascript" language="javascript">
			function ClearFilter()
			{
				document.all("txtFromClientId").value="";
				document.all("txtToClientId").value="";
				document.all("txtFromDate").value="dd/mm/yyyy";
				document.all("txtToDate").value="dd/mm/yyyy";
				document.all("lstStatus").value="0";
				document.all("txtBranch").value="";
			}
			function addhandlers(f)
			{
				for(var i = 0; i < f.length; i++){
				var e = f[i];      
		         
				// Dates      
					if (e.name == "txtFromDate" || e.name == "txtToDate" ) 
					{        
						//old event e.onkeypress = new Function ("eventHandler('DATE')") ;		
						e.onkeydown = new Function("date_onkeydown();");								
					}        
 				else if (e.name == "txtFromClientId" ||
				e.name == "txtToClientId" || e.name == "txtBranch")
					{        
						e.onkeypress = new Function ("eventHandler('NUMBER')") ;
					}    
				}  
				return true ;
			}
			
			function cmdSearchClient_OnClick(Dest,Type)
			{ 
				var retVal; 
				retVal = window.showModalDialog("FrameBOClientHelpList.htm"); 
				if (retVal != null && Dest == "FROM")
					document.all("txtFromClientId").value=retVal.ClientId.right(8);
				else if (retVal != null && Dest == "TO")
					document.all("txtToClientId").value=retVal.ClientId.right(8);
				return;
			}
			function cmdBranchSearch_onClick()
			{
				var oArg = null;
				var retVal = window.showModalDialog("FrameBranchHelpList.htm",oArg);			
				if (retVal != null)
					{				
						document.all("txtBranch").value =retVal.BranchCode;
					}
            }
            function OptReportType_Onclick() {
                document.getElementById("trStatus").style["display"] = "inline";
            }
			//function OptReportType_Onclick()
			//{
			//	if(document.getElementById("OptSummary").checked)
			//	document.getElementById("trStatus").style["display"] = "none";
			//	else
			//	document.getElementById("trStatus").style["display"] = "inline";
			//}
			function BodyOn_Load()
			{
				OptReportType_Onclick();
			}
			function Submit()
			{
					var sError = "";
					if((document.all("txtFromDate").value =="dd/mm/yyyy") && (document.all("txtToDate").value =="dd/mm/yyyy"))
					{
						sError = sError + "Enter Transaction date range.\n";
						document.all("txtFromDate").focus();
					}
					if((document.all("txtFromDate").value !="dd/mm/yyyy") && (document.all("txtToDate").value !="dd/mm/yyyy"))
					{
					
						if((isDate(document.all("txtFromDate").value,'dd/mm/yyyy')) && isDate(document.all("txtToDate").value,'dd/mm/yyyy'))	
						{
							var retValCompare = compareDates(document.all("txtFromDate").value,document.all("txtToDate").value);
							if(!retValCompare)
							{
								sError = sError + "Transaction from date is greater than To Date.\n";
								document.all("txtFromDate").focus();
							}
						}
					}
					
					if ((document.all("txtFromDate").value =="dd/mm/yyyy") && (document.all("txtToDate").value !="dd/mm/yyyy"))
					{
						sError = sError +"Enter valid Transaction date range.\n";
						document.all("txtFromDate").focus();
					}
					if ((document.all("txtFromDate").value !="dd/mm/yyyy") && (document.all("txtToDate").value =="dd/mm/yyyy"))
					{
						sError = sError +"Enter valid Transaction date range.\n";
						document.all("txtFromDate").focus();
					}
					
					if ((document.all("txtFromClientId").value =="") && (document.all("txtToClientId").value !=""))
					{
						sError = sError +"Enter valid Client Id range.\n";
						document.all("txtFromClientId").focus();
					}
					if ((document.all("txtFromClientId").value !="") && (document.all("txtToClientId").value ==""))
					{
						sError = sError +"Enter valid Client Id range.\n";
						document.all("txtFromClientId").focus();
					}
					
					if ((document.all("txtFromClientId").value !="") && (document.all("txtFromClientId").value>document.all("txtToClientId").value))
					{
						sError = sError +"From Client Id can not be greater than to client Id.\n";
						document.all("txtFromClientId").focus();
					}
					
					if(sError!="")
					{
						alert(sError);
						return false;
					}
					return true;
			}
		</script>
		</SCRIPT>
	</HEAD>
	<body language="javascript" onload="InitializeMenuArea();addhandlers(document.all);BodyOn_Load();">
		<DIV style="POSITION: absolute; WIDTH: 95%; HEIGHT: 125px; VISIBILITY: visible; TOP: 5px; LEFT: 50px">
			<form id="SuspiciousTransactionReport" method="post" runat="server">
				<table>
					<TR>
						<TD><asp:label id="lblTitle" runat="server" BackColor="Transparent" Width="264px" CssClass="pagetitle"> Suspicious Transaction Report</asp:label></TD>
					</TR>
					<TR>
						<TD><asp:label id="lblMessage" runat="server" Width="131px" CssClass="LabelError"></asp:label></TD>
					</TR>
				</table>
				<TABLE id="Table1" style="BORDER-BOTTOM: 1px solid; BORDER-LEFT: 1px solid; WIDTH: 568px; HEIGHT: 152px; BORDER-TOP: 1px solid; BORDER-RIGHT: 1px solid"
					cellSpacing="0" cellPadding="1" border="0">
                    <%--Mayur D.|PMLA|29092025|
					<%--<TR>
						<TD style="WIDTH: 92px; HEIGHT: 12px">Report Type</TD>
						<TD style="HEIGHT: 12px">
							<INPUT id="OptSummary" onclick="OptReportType_Onclick();" type="radio" CHECKED value="Radio1"
								name="OptSort" runat="server" tabIndex="1"> <label for="OptSummary">Summary </label>
							<INPUT id="OptDetails" onclick="OptReportType_Onclick();" type="radio" value="Radio2" name="OptSort"
								runat="server" tabIndex="1"> <label for="OptDetails">Details</label>
						</TD>
					</TR>--%>
					<TR>
						<TD style="WIDTH: 92px; HEIGHT: 12px">Branch</TD>
						<TD style="HEIGHT: 12px"><INPUT class="inputText" id="txtBranch" style="WIDTH: 64px; HEIGHT: 20px" maxLength="6"
								size="5" name="txtBranch" runat="server" tabIndex="1">&nbsp;<INPUT class="inputbutton" id="cmdSearchBranchCode" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdBranchSearch_onClick();"
								type="button" value="..." name="cmdSearchBranchCode"></TD>
					</TR>
					<TR>
						<TD style="WIDTH: 92px; HEIGHT: 12px">Client id From</TD>
						<TD style="HEIGHT: 12px">
							<INPUT style="WIDTH: 59px; HEIGHT: 20px" id="txtFromClientDpId" class="inputText" readOnly
								maxLength="8" size="5" name="txtFromClientDpId" runat="server"> <INPUT class="inputText" id="txtFromClientId" style="WIDTH: 59px; HEIGHT: 20px" maxLength="8"
								onchange="addZerosToLeft(this);CopyTo(this.value,'txtToClientId')" size="9" name="txtFromClientId" runat="server" tabIndex="1">&nbsp;<INPUT style="Z-INDEX: 0; WIDTH: 20px; HEIGHT: 20px" id="cmdFromSearchClient" class="InputButton"
								onclick="cmdSearchClient_OnClick('FROM');" value="..." type="button" name="Button1">&nbsp;To&nbsp;
							<INPUT style="WIDTH: 59px; HEIGHT: 20px" id="txtToClientDpId" class="inputText" readOnly
								maxLength="8" size="5" name="txtToClientDpId" runat="server"> <INPUT class="inputText" id="txtToClientId" style="WIDTH: 59px; HEIGHT: 20px" maxLength="8"
								size="8" name="txtToClientId" runat="server" onchange="addZerosToLeft(this);" tabIndex="1">&nbsp;<INPUT style="Z-INDEX: 0; WIDTH: 20px; HEIGHT: 20px" id="cmdToSearchClient" class="InputButton"
								onclick="cmdSearchClient_OnClick('TO');" value="..." type="button" name="Button2"></TD>
					</TR>
					<TR>
						<TD style="WIDTH: 92px; HEIGHT: 12px">
							Transaction Date
						</TD>
						<td style="HEIGHT: 12px">
							<INPUT class="InputText" id="txtFromDate" style="HEIGHT: 20px" tabIndex="1" maxLength="10"
								size="12" value="dd/mm/yyyy" name="txtFromDate" runat="server"> &nbsp;&nbsp;To&nbsp;&nbsp;
							<INPUT class="InputText" id="txtToDate" style="WIDTH: 85px; HEIGHT: 20px" tabIndex="1"
								maxLength="10" size="12" value="dd/mm/yyyy" name="txtToDate" runat="server">
						</td>
					</TR>
					<TR id="trStatus">
						<TD style="WIDTH: 92px; HEIGHT: 12px">
							<label for="lstStatus">Status </label>
						</TD>
						<TD style="HEIGHT: 12px">
							<SELECT id="lstStatus" style="WIDTH: 224px; HEIGHT: 20px" name="lstStatus" runat="server"
								tabIndex="1">
							</SELECT>
						</TD>
					</TR>
					<TR>
						<TD align="right" colSpan="2">
							<input type="submit" id="cmdView" accessKey="V" runat="server" class="inputbutton" value="View Report"
								tabIndex="1" onclick="return Submit()"> <INPUT class="inputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="C"
								type="button" value="Clear" name="cmdClear" tabIndex="1" onclick="ClearFilter();">
						</TD>
					</TR>
				</TABLE>
			</form>
		</DIV>
	</body>
</HTML>
