<%@ Page language="c#" Codebehind="FRM_RPT_INS_PledgeMaster.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.Reports.FRM_RPT_INS_PledgeMaster" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>FRM_RPT_INS_PledgeMaster</title>
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="../css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="../css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../../core/scripts/maskcontrols.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../../nsdl/scripts/util.js"></SCRIPT>
		<script language="javascript">
		function cmdClearOnclick()
		{
			document.all("txtDPId").value = "";
			document.all("txtFromDate").value = "dd/mm/yyyy";
			document.all("txtToDate").value = "dd/mm/yyyy";
			document.all("txtISINNo").value = "";
			document.all("txtAgreementNo").value = "";
			document.all("txtFromClientId").value = "";
			document.all("txtCounterClientID").value = "";
			document.all("cmbStatusPR").selectedIndex = 0;		
			document.all("cmbStatusPG").selectedIndex = 0;		
		}		
		function configOnclick()
		{
			var oArg = new Object();
			var oArgType= new Object();	
			if(document.all("chkTextFile").checked)
			{			 				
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
				oArg.rightMarginMax = 10;
				oArg.bottomMarginMax=10;			
				oArg.colPerLineMin = 90; 
				oArg.linesPerPageMin = 70 ;				
				///oArg.printedStationaryMax = 'N' ;
				oArg.topMarginMin  = 0;
				oArg.leftMarginMin = 0;	
				oArg.rightMarginMin =0;
				oArg.bottomMarginMin=0;						
				var oRetValue = window.showModalDialog("../../core/POP_RPT_Config.aspx",oArg,"dialogWidth:400px;dialogHeight:300px");
				SetReportConfig(oRetValue); 
				document.all("DisplayType").value=oRetValue.DisplayType;
			}
			else
			{
				oArgType.ExportType=document.all("ExportType").value;
				var oReturnValue= window.showModalDialog("../../nsdl/RPT_ExportType.aspx",oArgType,"dialogWidth:400px;dialogHeight:300px");
				//SetReportConfig(oRetValue);
				//SetReportConfig(oReturnValue);
				//SetReportTypeConfig(oReturnValue);
				
				document.all("ExportType").value= oReturnValue.ExportType;
				document.all("DisplayType").value= oReturnValue.Download;
				
				//document.all("ExportType").value = "EXCEL";
				//alert(document.all("ExportType").value);	
			}		
								
		}
		function addhandlers(f)
		{ 
			for(var i = 0; i < f.length; i++)
			{ 
				var e = f[i];      
								if (e.name == "txtFromDate"
						|| e.name == "txtToDate"
						) 
				{   
					e.onkeydown = new Function("date_onkeydown();");	
				} 
				if (e.name == "txtFromClientId" 
					|| e.name == "txtCounterClientID") 
				{   
					e.onkeypress = new Function ("eventHandler('NUMBER')");		
				}        
				else
				{
					e.onkeypress = new Function ("eventHandler('STRING')");	
				} 
			}
			return true;
		}
		function cmdSearchClient_OnClick(Dest)
		{ 
			var retVal; 
			retVal = window.showModalDialog("../FrameBOClientHelpList.htm"); 
			if (retVal != null && Dest == "FROM")
				document.all("txtFromClientId").value=retVal.ClientId;
			else if (retVal != null && Dest == "TO")
				document.all("txtCounterClientID").value=retVal.ClientId;
			return;
		}
		
		function cmdSearchBranch_onclick()
		{
		var oArg = null;
		var retVal = window.showModalDialog("../FrameBranchHelpList.htm",oArg);			
		if (retVal != null)
			{				
				document.all("txtBranch").value =retVal.BranchCode;
			}
		}

		function OptPledgor_onClick()
		{
			document.all("cmbStatusPG").style.display = "none";
			document.all("cmbStatusPR").style.display = "inline";
			document.all("cmbStatusPG").style.visibility = "Hidden";
			document.all("cmbStatusPR").style.visibility= "Visible";
			document.all("PlnDPID").style.display = "none";

		}
		function OptPledgee_onClick()
		{ 
			document.all("cmbStatusPR").style.display = "none";
			document.all("cmbStatusPG").style.display = "inline";

			document.all("cmbStatusPR").style.visibility = "Hidden";
			document.all("cmbStatusPG").style.visibility = "Visible";
			
			document.all("PlnDPID").style.display = "block";
		}
		function submitMe()
		{
			var retVal = false;
			
			var sFromDate = document.all("txtFromDate").value;
			var sToDate = document.all("txtToDate").value;
			
			if (sFromDate.length == 0)
			{
				alert("Enter valid From Date");
				return retVal;
			}
			if (sToDate.length == 0)
			{
				alert("Enter valid To Date");
				return retVal;
			}
			retVal = isDate(sFromDate,"dd/MM/yyyy") 
				&& isDate(sToDate,"dd/MM/yyyy");
			
			if((sFromDate.length == 0) && (sToDate.length == 0))
			{
				return true;
			}
			if(!retVal) 
			{
				alert("Enter valid date range")
			}
			if(retVal) 
			{
			var retValCompare = compareDates(sFromDate,sToDate);
				if(!retValCompare)
				{
				alert("Error, From Date is greater than To Date.");
				return(retValCompare);
				}
			}
			return(retVal);
			
		}
	function cmdSearchISIN_Onclick()
	{
		var retVal; 
		retVal = window.showModalDialog("../FrameISINHelpList.htm"); 
		if(retVal != null)
		{
		document.all("txtISINNo").value=retVal.Isin;
		document.all("txtISINShortName").value = retVal.CompanyName +"[" + retVal.IsinShortName +"]";
		}
		return;
	}
	function cmdSearchDPId_Onclick()
	{
		var retVal; 
		retVal = window.showModalDialog("../FrameDPIdHelpList.htm"); 					
		if (retVal!=null)
		{
			document.all("txtDPId").value=retVal.DPId ;
		}
	
	}
	
	function cmbStatusPR_Change()
	{
		document.all("hdncmbPR").value=document.all("cmbStatusPR").value
	}
	function cmbStatusPG_Change()
	{
		document.all("hdncmdpg").value=document.all("cmbStatusPG").value
	}
	function body_onload()
	{
		if(document.all("hdncmbPR").value=="")
			document.all("hdncmbPR").value=0;
		if(document.all("hdncmdpg").value=="")
			document.all("hdncmdpg").value=0;
	}
	
		</script>
	</HEAD>
	<body language="javascript" onload="addhandlers(document.all); body_onload();" ms_positioning="GridLayout">
		<form id="FRM_RPT_INS_PledgeMaster" method="post" target="framex" runat="server">
			<table>
				<TR>
					<TD colSpan="3"><asp:label id="lblTitle" runat="server" Width="213px" CssClass="pagetitle" BackColor="Transparent">Pledge Master Report</asp:label></TD>
				</TR>
				<Tr>
					<TD align="right" colSpan="3"><asp:label id="lblMessage" runat="server" Width="131px" CssClass="LabelError"></asp:label></TD>
				</Tr>
			</table>
			<TABLE id="Table1" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; Z-INDEX: 101; LEFT: 14px; BORDER-LEFT: 1px solid; WIDTH: 594px; BORDER-BOTTOM: 1px solid; POSITION: absolute; HEIGHT: 193px"
				cellSpacing="0" cellPadding="1" width="594" border="0">
				<TR>
					<TD style="HEIGHT: 17px">
						<P>Client</P>
					</TD>
					<TD width="25%" style="HEIGHT: 17px"><INPUT id="OptPledgee" onclick="OptPledgee_onClick();" type="radio" CHECKED name="OptClientType"
							runat="server">Pledgee <INPUT id="OptPledgor" onclick="OptPledgor_onClick();" type="radio" name="OptClientType"
							runat="server">&nbsp;Pledgor <INPUT id="hdnSessionUserId" style="WIDTH: 17px; HEIGHT: 19px" type="hidden" size="1" name="hdnSessionUserId"
							runat="server"></TD>
					<TD width="85" style="WIDTH: 85px; HEIGHT: 17px"><asp:label id="Label2" runat="server"> Client</asp:label></TD>
					<TD style="HEIGHT: 17px"><INPUT class="inputtext" id="txtFromClientId" style="WIDTH: 75px; HEIGHT: 20px" type="text"
							maxLength="8" name="txtFromClientId" runat="server">&nbsp; <INPUT class="InputButton" id="cmdFromSearchClient" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchClient_OnClick('FROM');"
							type="button" value="..." name="cmdFromSearchClient"></TD>
					<TD style="HEIGHT: 17px"></TD>
				</TR>
				<TR id="PlnDPID">
					<TD style="HEIGHT: 11px">Counter&nbsp;DP :</TD>
					<TD style="HEIGHT: 11px"><INPUT class="InputText" id="txtDPId" style="WIDTH: 137px; HEIGHT: 20px" type="text" maxLength="8"
							name="txtDPId" runat="server" Height="20px" WIDTH="137">&nbsp; <BUTTON class="InputButton" id="cmdSearchDPId" style="WIDTH: 20px; HEIGHT: 20px" accessKey="S"
							onclick="cmdSearchDPId_Onclick();" type="button" runat="server">...</BUTTON></TD>
					<TD style="WIDTH: 85px; HEIGHT: 11px"></TD>
					<TD style="HEIGHT: 11px">&nbsp;</TD>
					<TD style="HEIGHT: 11px"></TD>
				</TR>
				<TR>
					<TD style="HEIGHT: 11px">
						<asp:label id="Label1" runat="server">Counter Client</asp:label></TD>
					<TD style="HEIGHT: 11px"><INPUT class="inputtext" id="txtCounterClientID" style="WIDTH: 75px; HEIGHT: 20px" type="text"
							maxLength="8" runat="server">&nbsp; <INPUT class="InputButton" id="Button1" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchClient_OnClick('TO');"
							type="button" value="..." name="cmdFromSearchClient"></TD>
					<TD style="WIDTH: 85px; HEIGHT: 11px"></TD>
					<TD style="HEIGHT: 11px"></TD>
					<TD style="HEIGHT: 11px"></TD>
				</TR>
				<TR>
					<TD style="HEIGHT: 5px"><asp:label id="Label3" runat="server">Date :</asp:label></TD>
					<TD style="HEIGHT: 5px"><INPUT class="inputtext" id="txtFromDate" style="WIDTH: 75px; HEIGHT: 20px" type="text"
							maxLength="10" value="dd/mm/yyyy" name="txtFromDate" runat="server">&nbsp;
						<DIV style="DISPLAY: inline; WIDTH: 9px; COLOR: red; HEIGHT: 15px" ms_positioning="FlowLayout">*</DIV>
					</TD>
					<TD style="WIDTH: 85px; HEIGHT: 5px">To</TD>
					<TD style="HEIGHT: 5px"><INPUT class="inputtext" id="txtToDate" style="WIDTH: 75px; HEIGHT: 20px" type="text" maxLength="10"
							value="dd/mm/yyyy" name="txtToDate" runat="server">&nbsp;
						<DIV style="DISPLAY: inline; WIDTH: 9px; COLOR: red; HEIGHT: 15px" ms_positioning="FlowLayout">*</DIV>
					</TD>
					<TD style="HEIGHT: 5px"></TD>
				</TR>
				<TR>
					<TD style="HEIGHT: 18px">ISIN</TD>
					<TD style="HEIGHT: 18px"><INPUT class="InputText" id="txtISINNo" style="WIDTH: 137px; HEIGHT: 20px" type="text"
							maxLength="12" name="txtISINNo" runat="server" Height="20px" WIDTH="134px">&nbsp;<BUTTON class="InputButton" id="cmdSearchISIN" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchISIN_Onclick();"
							name="cmd" type="button" runat="server" value="...">...</BUTTON></TD>
					<TD style="WIDTH: 85px; HEIGHT: 18px">Agreement No</TD>
					<TD style="HEIGHT: 18px"><INPUT class="InputText" id="txtAgreementNo" style="WIDTH: 137px; HEIGHT: 20px" type="text"
							maxLength="12" name="txtAgreementNo" runat="server" Height="20px" WIDTH="134px"></TD>
				</TR>
				<TR>
					<TD style="HEIGHT: 41px">Status</TD>
					<TD vAlign="top" style="HEIGHT: 41px">
						<TABLE id="Table2" cellSpacing="0" cellPadding="0" width="100%" border="0">
							<TR>
								<TD><SELECT id="cmbStatusPG" style="DISPLAY: inline; WIDTH: 165px" onchange="cmbStatusPG_Change();"
										name="cmbStatusPG" runat="server">
										<OPTION selected></OPTION>
									</SELECT></TD>
							</TR>
							<TR>
								<TD><SELECT id="cmbStatusPR" style="DISPLAY: inline; WIDTH: 165px" onchange="cmbStatusPR_Change();"
										name="cmbStatusPR" runat="server">
										<OPTION selected></OPTION>
									</SELECT></TD>
							</TR>
						</TABLE>
					</TD>
					<TD style="WIDTH: 85px; HEIGHT: 41px"><INPUT id="hdncmbPR" style="WIDTH: 21px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
							name="hdncmbPR" runat="server"><INPUT id="hdncmdpg" style="WIDTH: 21px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
							name="hdncmdpg" runat="server"><INPUT id="ExportType" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
							value="PDF" name="ExportType" runat="server"></TD>
					<TD style="HEIGHT: 41px">
						<INPUT id="hdnLeftMargin" style="WIDTH: 21px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="2" name="hdnLeftMargin" runat="server"> <INPUT id="hdnLinesPerPage" style="WIDTH: 29px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="75" name="hdnLinesPerPage" runat="server"> <INPUT id="hdnPrintedStny" style="WIDTH: 24px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="N" name="hdnPrintedStny" runat="server"> <INPUT id="hdnCharsPerRow" style="WIDTH: 27px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="90" name="hdnCharsPerRow" runat="server"> <INPUT id="hdnTopMargin" style="WIDTH: 25px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="2" name="hdnTopMargin" runat="server"> <INPUT id="hdnFormFeed" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
							value="Y" name="hdnFormFeed" runat="server"> <INPUT id="hdnRightMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="0" name="hdnRightMargin" runat="server"> <INPUT id="hdnBottomMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="0" name="hdnBottomMargin" runat="server"> <INPUT id="DisplayType" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
							name="DisplayType" runat="server" value="VIEW"></TD>
				</TR>
				<TR>
					<TD align="right" colSpan="4"><asp:checkbox id="chkTextFile" runat="server" Width="68px" Checked="True" Text="Text File"></asp:checkbox>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
						<INPUT class="InputButton" id="cmdView" style="WIDTH: 90px; HEIGHT: 20px" onclick="return submitMe()"
							type="submit" value="View Report" name="cmdView" runat="server" accessKey="V">&nbsp;
						<INPUT class="inputButton" id="cmdConfig" style="WIDTH: 90px; HEIGHT: 20px" accessKey="F"
							onclick="configOnclick()" type="button" value="Configure" name="cmdConfig"> <INPUT class="inputButton" id="cmdClear" onclick="cmdClearOnclick()" style="WIDTH: 90px; HEIGHT: 20px"
							accessKey="C" type="button" value="Clear" name="cmdClear"></TD>
				</TR>
			</TABLE>
		</form>
		<iframe name="framex" style="DISPLAY:none; Z-INDEX:102; LEFT:55px; WIDTH:420px; POSITION:absolute; TOP:239px; HEIGHT:60px">
		</iframe>
	</body>
</HTML>
