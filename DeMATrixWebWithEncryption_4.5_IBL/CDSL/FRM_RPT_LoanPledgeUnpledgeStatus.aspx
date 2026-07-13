<%@ Page language="c#" Codebehind="FRM_RPT_LoanPledgeUnpledgeStatus.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.FRM_RPT_LoanPledgeUnpledgeStatus" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>FRM_RPT_LoanPledgeUnpledgeStatus</title>
		<meta name="GENERATOR" Content="Microsoft Visual Studio .NET 7.1">
		<meta name="CODE_LANGUAGE" Content="C#">
		<meta name="vs_defaultClientScript" content="JavaScript">
		<meta name="vs_targetSchema" content="http://schemas.microsoft.com/intellisense/ie5">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../nsdl/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<script language="javascript">
		function configOnclick()
		{
			var oArg = new Object();		 				
				oArg.topMargin = document.all("hdnTopMargin").value 
				oArg.leftMargin = document.all("hdnLeftMargin").value  
				oArg.colPerLine = document.all("hdnCharsPerRow").value 
				oArg.linesPerPage  = document.all("hdnLinesPerPage").value  
				oArg.bottomMargin = document.all("hdnBottomMargin").value ;				
				oArg.RightMargin = document.all("hdnRightMargin").value ;
				oArg.formFeed = document.all("hdnFormFeed").value  ;
				oArg.DisplayType= document.all("DisplayType").value;								
				if (document.all("hdnPrintedStny").checked)
					oArg.printedStationary   =  "Y";
				else 
					oArg.printedStationary   =  "N";
				///oArg.printedStationaryMax = 'N' ;
				oArg.topMarginMax  = 10;
				oArg.leftMarginMax = 10;			
				
				oArg.colPerLineMin = 85; 
				oArg.linesPerPageMin = 70 ;				
				///oArg.printedStationaryMax = 'N' ;
				oArg.topMarginMin  = 0;
				oArg.leftMarginMin = 0;							
				var oRetValue = window.showModalDialog("../core/POP_RPT_Config.aspx",oArg,"dialogWidth:400px;dialogHeight:300px");
				SetReportConfig(oRetValue); 
				document.all("DisplayType").value= oRetValue.DisplayType;
							  								
		}
		function cmdSearchClient_OnClick(Dest,Type)
		{ 
			var retVal; 
			retVal = window.showModalDialog("FrameBOClientHelpList.htm"); 
			if (retVal != null && Dest == "FROM")
				document.all("txtFromClientId").value=retVal.ClientId.substring(8,16);
			else if (retVal != null && Dest == "TO")
				document.all("txtToClientId").value=retVal.ClientId.substring(8,16);
			return;
		}
		function cmdSearchBranch_onclick()
		{
		var oArg = null;
		var retVal = window.showModalDialog("FrameBranchHelpList.htm",oArg);			
		if (retVal != null)
			{				
				document.all("txtBranch").value =retVal.BranchCode;
			}
		}
		function cmdClear_onClick()
		{
			//document.all("lstAcType").selectedIndex = 0;
			document.all("txtFromClientId").value="";
			document.all("txtToClientId").value=""; 
			
			document.all("txtPledgeNo").value="";
			document.all("txtBranch").value=""; 
			
			document.all("txtFromLoanAcctId").value="";
			document.all("txtToLoanAcctId").value=""; 
			
			document.all("txtFromDate").value="dd/mm/yyyy";
			document.all("txtToDate").value="dd/mm/yyyy"; 
		
		}
		
	
		function addhandlers(f)
		{
			
			for(var i = 0; i < f.length; i++)
			{
				var e = f[i];      
				if ((e.name == "txtFromClientId")
					||( e.name == "txtToClientId")
					||( e.name == "txtFromLoanAcctId")
					||( e.name == "txtToLoanAcctId")
					)
				{   
					e.onkeypress = new Function ("eventHandler('NUMBER')");		
				}        
				else if ((e.name == "txtFromDate")
						||(e.name == "txtToDate"))
				{   
					e.onkeydown = new Function("date_onkeydown();");
				} 
			}
			
			return true;
		}
		function submitMe()
		{
			var retVal = false;
			var retVal1 = false;
			var sFromDate = document.all("txtFromDate").value;
			var sToDate = document.all("txtToDate").value;
			var sFromClient = document.all("txtFromClientId").value;
			var sToClient = document.all("txtToClientId").value;
			
			var sFromAcctId = document.all("txtFromLoanAcctId").value;
			var sToAcctId = document.all("txtToLoanAcctId").value;
			
			var sDateInput;
			retVal = isDate(sFromDate,"dd/MM/yyyy") 
			retVal1 = isDate(sToDate,"dd/MM/yyyy") 
			
			if(sFromDate.length == 0 || sToDate.length == 0) 
				sDateInput=false;
			else
				sDateInput=true;
			
			if (sDateInput)
			{
				if((!retVal)||(!retVal)) 
				{
					alert("Enter valid date ")
					return(retVal)
				}
			}
			
			if (((sFromClient.length != 0) && (sToClient.length == 0)) ||  ((sFromClient.length == 0) && (sToClient.length != 0)))
			{
				alert("Enter valid Client Id range")
				return false;
			}
			if (sFromClient * 1 > sToClient * 1)
			{
				alert("From Client ID cannot be greater than To Client ID")
				return false;
			}
			if (sFromAcctId != "" && sToAcctId != "")
			if (((sFromAcctId.length != 0) && (sToAcctId.length == 0)) ||  ((sFromAcctId.length == 0) && (sToAcctId.length != 0)))
			{
				alert("Enter valid Account Id range")
				return false;
			}
			if (sFromAcctId * 1 > sToAcctId * 1)
			{
				alert("From Account ID cannot be greater than To Account ID")
				return false;
			}
			retVal = true;
			return(retVal);		
		}
		
		function Body_OnLoad()
		{
		var CdslDpId = window.parent.parent.frames("Header").document.all('lblCDSLDpId').innerText;
		document.all("txtFromClientDPID").value = CdslDpId;
		document.all("txtToClientDPID").value = CdslDpId;
		document.all("hdnFromDPID").value = CdslDpId;
		document.all("hdnToDPID").value = CdslDpId;
		}
		
		</script>
	</HEAD>
	<body language="javascript" onload="InitializeMenuArea();Body_OnLoad();addhandlers(document.all)">
		<DIV style="Z-INDEX: 1; LEFT: 50px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 5px">
			<form id="FRM_RPT_LoanPledgeUnpledgeStatus" method="post" runat="server">
				<table width="100%">
					<TR>
						<TD><asp:label id="lblTitle" runat="server" Width="264px" CssClass="pagetitle" BackColor="Transparent">Pledge Unpledge Status Report</asp:label><INPUT id="hdnSessionUserId" style="WIDTH: 16px; HEIGHT: 20px" type="hidden" size="1" name="Hidden1"
								runat="server">
						</TD>
					</TR>
					<tr>
						<TD><asp:label id="lblMessage" runat="server" Width="131px" CssClass="LabelError"></asp:label></TD>
					</tr>
				</table>
				<TABLE id="Table1" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; WIDTH: 476px; BORDER-BOTTOM: 1px solid; HEIGHT: 117px"
					cellSpacing="0" cellPadding="1" width="476" border="0">
					<TR>
						<TD style="HEIGHT: 20px">&nbsp;Pledge No&nbsp;&nbsp;</TD>
						<TD style="HEIGHT: 20px"><INPUT class="inputtext" id="txtPledgeNo" style="WIDTH: 78px; HEIGHT: 20px" type="text"
								maxLength="10" size="7" name="txtPledgeNo" runat="server">&nbsp;</TD>
						<TD style="HEIGHT: 20px">&nbsp;Branch</TD>
						<TD style="HEIGHT: 20px" colSpan="2">
							<asp:textbox id="txtBranch" tabIndex="1" runat="server" CssClass="inputtext" Width="80px" MaxLength="6"
								Height="20px"></asp:textbox>&nbsp;<INPUT class="inputbutton" id="cmdSearchBranch" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchBranch_onclick();"
								type="button" value="..." name="cmdSearchBranch"></TD>
					</TR>
					<TR>
						<TD style="HEIGHT: 17px">&nbsp;Client&nbsp;Id&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</TD>
						<TD style="HEIGHT: 17px"><INPUT class="inputtext" id="txtFromClientDPID" style="WIDTH: 63px; HEIGHT: 20px" readOnly
								type="text" maxLength="16" size="5" name="txtFromDPID" runat="server" disabled>&nbsp;<INPUT class="InputText" id="txtFromClientId" style="WIDTH: 77px; HEIGHT: 20px" type="text"
								maxLength="8" onchange="CopyTo(this.value,'txtToClientId');" size="7" name="txtFromClientId" runat="server">&nbsp;<INPUT class="InputButton" id="cmdFromSearchClient" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchClient_OnClick('FROM');"
								type="button" value="..." name="cmdFromSearchClient">
						</TD>
						<TD style="HEIGHT: 17px">To&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
						</TD>
						<TD style="HEIGHT: 17px" colSpan="2"><INPUT class="inputtext" id="txtToClientDPID" style="WIDTH: 62px; HEIGHT: 20px" readOnly
								type="text" maxLength="16" size="5" name="txtToClientDPID" runat="server" disabled>&nbsp;<INPUT class="InputText" id="txtToClientId" style="WIDTH: 80px; HEIGHT: 20px" type="text"
								maxLength="8" name="txtToClientId" runat="server" size="8">&nbsp;<INPUT class="InputButton" id="cmdToSearchClient" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchClient_OnClick('TO');"
								type="button" value="..." name="cmdToSearchClient">&nbsp;</TD>
					</TR>
					<TR>
						<TD style="HEIGHT: 16px">
							&nbsp;Loan A/C Id</TD>
						<TD style="HEIGHT: 16px"><INPUT class="InputText" id="txtFromLoanAcctId" style="WIDTH: 80px; HEIGHT: 20px" type="text"
								maxLength="8" onchange="CopyTo(this.value,'txtToLoanAcctId');" size="7" name="txtFromLoanAcctNo" runat="server">
							&nbsp;&nbsp;</TD>
						<TD style="HEIGHT: 16px">To</TD>
						<TD style="HEIGHT: 16px" colSpan="2"><INPUT class="InputText" id="txtToLoanAcctId" style="WIDTH: 80px; HEIGHT: 20px" type="text"
								maxLength="8" onchange="CopyTo(this.value,'txtToLoanAcctId');" size="7" name="txtToLoanAcctNo" runat="server"></TD>
					</TR>
					<TR>
						<TD style="HEIGHT: 16px">&nbsp;Deposite Date</TD>
						<TD style="HEIGHT: 16px"><INPUT class="InputText" id="txtFromDate" style="WIDTH: 80px; HEIGHT: 20px" type="text"
								maxLength="10" size="8" value="dd/mm/yyyy" name="txtFromDate" runat="server"></TD>
						<TD style="HEIGHT: 16px">To</TD>
						<TD style="HEIGHT: 16px" colSpan="2"><INPUT class="InputText" id="txtToDate" style="WIDTH: 80px; HEIGHT: 20px" type="text" maxLength="10"
								size="8" value="dd/mm/yyyy" name="txtToDate" runat="server"></TD>
					</TR>
					<TR>
						<TD style="HEIGHT: 20px" align="right" colSpan="5">&nbsp;&nbsp;&nbsp;&nbsp; <INPUT id="chkTextFile" disabled accessKey="chkTextFile" type="checkbox" name="chkTextFile"
								runat="server">&nbsp;
							<DIV style="DISPLAY: inline; WIDTH: 50px; HEIGHT: 15px" ms_positioning="FlowLayout">Text 
								File</DIV>
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; <INPUT class="InputButton" id="cmdView" style="WIDTH: 80px; HEIGHT: 20px" accessKey="V"
								onclick="return submitMe();" type="submit" value="View Report" name="cmdView" runat="server">
							<INPUT class="inputButton" id="cmdConfig" style="WIDTH: 80px; HEIGHT: 20px" accessKey="F"
								onclick="configOnclick()" type="button" value="Configure" name="cmdConfig"> <INPUT class="InputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="C"
								onclick="cmdClear_onClick()" type="button" value="Clear" name="cmdClear" DESIGNTIMEDRAGDROP="100"></TD>
					</TR>
					<TR>
						<TD align="right" colSpan="5"><INPUT id="hdnFromDPID" style="WIDTH: 23px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="0" name="hdnFromDPID" runat="server"><INPUT id="hdnToDPID" style="WIDTH: 23px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="0" name="hdnToDPID" runat="server"><INPUT id="hdnTopMargin" style="WIDTH: 23px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnTopMargin" runat="server"> <INPUT id="hdnLeftMargin" style="WIDTH: 21px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnLeftMargin" runat="server"> <INPUT id="hdnCharsPerRow" style="WIDTH: 25px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="80" name="hdnCharsPerRow" runat="server"> <INPUT id="hdnLinesPerPage" style="WIDTH: 27px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="70" name="hdnLinesPerPage" runat="server"> <INPUT id="hdnPrintedStny" style="WIDTH: 22px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="N" name="hdnPrintedStny" runat="server"> <INPUT id="hdnBottomMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnBottomMargin" runat="server"> <INPUT id="hdnRightMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnRightMargin" runat="server"> <INPUT id="hdnFormFeed" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="Y" name="hdnFormFeed" runat="server"> <INPUT id="ExportType" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="PDF" name="ExportType" runat="server"> <INPUT id="DisplayType" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="VIEW" name="DisplayType" runat="server"></TD>
					</TR>
				</TABLE>
			</form>
			<iframe style="DISPLAY: none" name="rptFrame"></iframe>
		</DIV>
	</body>
</HTML>
