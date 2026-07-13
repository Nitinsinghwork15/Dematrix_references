<%@ Page language="c#" Codebehind="FRM_RPT_INS_PledgeMaster.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.Reports.FRM_RPT_INS_PledgeMaster" %>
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
		<SCRIPT language="Javascript" src="../../CDSL/scripts/util.js"></SCRIPT>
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
				//SetReportConfig(oRetValue); 
				//alert(oRetValue);
				document.all("DisplayType").value=oRetValue.DisplayType ;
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
				document.all("txtFromClientId").value=retVal.ClientId.substring(8,16);
			else if (retVal != null && Dest == "TO")
				document.all("txtCounterClientID").value=retVal.ClientId.substring(8,16);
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
			//document.all("cmbStatusPG").style.display = "none";
			//document.all("cmbStatusPR").style.display = "inline";
			//document.all("cmbStatusPG").style.visibility = "Hidden";
			//document.all("cmbStatusPR").style.visibility= "Visible";
			document.all("PnlDpID").style.display = "none";
			document.all("PnlStatusPG").style.display = "none";
			document.all("PnlStatusPR").style.display = "inline";

		}
		function OptPledgee_onClick()
		{ 
			//document.all("cmbStatusPR").style.display = "none";
			//document.all("cmbStatusPG").style.display = "inline";

			//document.all("cmbStatusPR").style.visibility = "Hidden";
			//document.all("cmbStatusPG").style.visibility = "Visible";
			document.all("PnlDpID").style.display = "block";
			document.all("PnlStatusPG").style.display = "inline";
			document.all("PnlStatusPR").style.display = "none";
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
		retVal = window.showModalDialog("../FrameDPMasterHelpList.htm"); 					
		if (retVal!=null)
		{
			document.all("txtDPId").value= retVal.DPCode ;
		}
	
	}
	
	function body_onload()
		{
			if(document.all("txtFromDate").value == "dd/mm/yyyy")
			{
				var businessDate = window.parent.parent.frames("Header").document.all('lblcdslBusinessDate').innerText;
			
				document.all("txtFromDate").value =  businessDate;
				document.all("txtToDate").value= businessDate;
			}
			OptPledgor_onClick();
		}
		
		</script>
	</HEAD>
	<body onload="addhandlers(document.all);body_onload()" ms_positioning="GridLayout">
		<form id="FRM_RPT_INS_PledgeMaster" method="post" target="framex" runat="server">
			<table>
				<TR>
					<TD colSpan="3"><asp:label id="lblTitle" runat="server" BackColor="Transparent" CssClass="pagetitle" Width="213px">Pledge Master Report</asp:label></TD>
				</TR>
				<TR>
					<TD align="right" colSpan="3"><asp:label id="lblMessage" runat="server" CssClass="LabelError" Width="131px"></asp:label></TD>
				</TR>
			</table>
			<TABLE id="Table1" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; Z-INDEX: 101; LEFT: 14px; BORDER-LEFT: 1px solid; WIDTH: 664px; BORDER-BOTTOM: 1px solid; POSITION: absolute; HEIGHT: 208px"
				cellSpacing="0" cellPadding="1" width="664" border="0">
				<TR>
					<TD style="HEIGHT: 17px">
						<P>Client</P>
					</TD>
					<TD style="WIDTH: 192px; HEIGHT: 17px" width="192"><INPUT id="OptPledgee" onclick="OptPledgee_onClick();" type="radio" name="OptClientType"
							runat="server">Pledgee <INPUT id="OptPledgor" onclick="OptPledgor_onClick();" type="radio" name="OptClientType"
							runat="server" CHECKED>&nbsp;Pledgor <INPUT id="hdnSessionUserId" style="WIDTH: 17px; HEIGHT: 19px" type="hidden" size="1" name="hdnSessionUserId"
							runat="server"></TD>
					<TD style="WIDTH: 86px; HEIGHT: 17px" width="86"><asp:label id="Label2" runat="server"> Client</asp:label></TD>
					<TD style="HEIGHT: 17px"><INPUT class="inputtext" id="txtClientDPId" style="WIDTH: 75px; HEIGHT: 20px" readOnly
							maxLength="8" name="txtClientDPId" runat="server">&nbsp;<INPUT class="inputtext" id="txtFromClientId" onchange="addZerosToLeft(this);" style="WIDTH: 75px; HEIGHT: 20px"
							maxLength="8" name="txtFromClientId" runat="server"> <INPUT class="InputButton" id="cmdFromSearchClient" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchClient_OnClick('FROM');"
							type="button" value="..." name="cmdFromSearchClient"></TD>
					<TD style="HEIGHT: 17px"></TD>
				</TR>
				<TR id="PnlDpID">
					<TD style="HEIGHT: 11px">Counter&nbsp;DP :</TD>
					<TD style="WIDTH: 192px; HEIGHT: 11px"><INPUT class="InputText" id="txtDPId" style="WIDTH: 153px; HEIGHT: 20px" maxLength="8"
							name="txtDPId" runat="server" WIDTH="137" Height="20">&nbsp;<BUTTON class="InputButton" id="cmdSearchDPId" style="WIDTH: 20px; HEIGHT: 20px" accessKey="S"
							onclick="cmdSearchDPId_Onclick();" runat="server" type="button">...</BUTTON></TD>
					<TD style="WIDTH: 86px; HEIGHT: 11px"></TD>
					<TD style="HEIGHT: 11px">&nbsp;</TD>
					<TD style="HEIGHT: 11px"></TD>
				</TR>
				<TR>
					<TD style="HEIGHT: 11px">
						<asp:label id="Label1" runat="server">Counter Client</asp:label></TD>
					<TD style="WIDTH: 192px"><INPUT class="inputtext" id="txtCounterClientDPId" style="WIDTH: 75px; HEIGHT: 20px" maxLength="8"
							onchange="" name="txtCounterClientDPId" runat="server">&nbsp;<INPUT class="inputtext" id="txtCounterClientID" onchange="addZerosToLeft(this);" style="WIDTH: 75px; HEIGHT: 20px"
							maxLength="8" runat="server"> <INPUT class="InputButton" id="Button1" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchClient_OnClick('TO');"
							type="button" value="..." name="cmdFromSearchClient"></TD>
					<TD style="WIDTH: 86px; HEIGHT: 11px"></TD>
					<TD style="HEIGHT: 11px"></TD>
					<TD style="HEIGHT: 11px"></TD>
				</TR>
				<TR>
					<TD style="HEIGHT: 5px"><asp:label id="Label3" runat="server">Date :</asp:label></TD>
					<TD style="WIDTH: 192px; HEIGHT: 5px"><INPUT class="inputtext" id="txtFromDate" style="WIDTH: 80px; HEIGHT: 20px" maxLength="10"
							size="8" value="dd/mm/yyyy" name="txtFromDate" runat="server">&nbsp;
						<DIV style="DISPLAY: inline; WIDTH: 9px; COLOR: red; HEIGHT: 15px" ms_positioning="FlowLayout">*</DIV>
					</TD>
					<TD style="WIDTH: 86px; HEIGHT: 5px">To</TD>
					<TD style="HEIGHT: 5px"><INPUT class="inputtext" id="txtToDate" style="WIDTH: 75px; HEIGHT: 20px" maxLength="10"
							value="dd/mm/yyyy" name="txtToDate" runat="server">&nbsp;
						<DIV style="DISPLAY: inline; WIDTH: 9px; COLOR: red; HEIGHT: 15px" ms_positioning="FlowLayout">*</DIV>
					</TD>
					<TD style="HEIGHT: 5px"></TD>
				</TR>
				<TR>
					<TD style="HEIGHT: 18px">ISIN</TD>
					<TD style="WIDTH: 192px; HEIGHT: 18px"><INPUT class="InputText" id="txtISINNo" style="WIDTH: 152px; HEIGHT: 20px" maxLength="12"
							name="txtISINNo" runat="server" WIDTH="134" Height="20">&nbsp;<BUTTON class="InputButton" id="cmdSearchISIN" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchISIN_Onclick();"
							name="cmd" runat="server" value="..." type="button">...</BUTTON></TD>
					<TD style="WIDTH: 86px; HEIGHT: 18px">Agreement No</TD>
					<TD style="HEIGHT: 18px"><INPUT class="InputText" id="txtAgreementNo" style="WIDTH: 137px; HEIGHT: 20px" maxLength="20"
							name="txtAgreementNo" runat="server" WIDTH="134" Height="20"></TD>
				</TR>
				<TR id="PnlStatusPG">
					<TD style="HEIGHT: 18px"></TD>
					<TD style="WIDTH: 192px; HEIGHT: 18px"><SELECT id="cmbStatusPG" style="DISPLAY: inline; WIDTH: 176px" name="cmbStatusPG" runat="server">
							<OPTION selected></OPTION>
						</SELECT></TD>
					<TD style="WIDTH: 86px; HEIGHT: 18px"></TD>
					<TD style="HEIGHT: 18px"></TD>
				</TR>
				<TR id="PnlStatusPR">
					<TD style="HEIGHT: 18px"></TD>
					<TD style="WIDTH: 192px; HEIGHT: 18px"><SELECT id="cmbStatusPR" style="DISPLAY: inline; WIDTH: 176px" name="cmbStatusPR" runat="server">
							<OPTION selected></OPTION>
						</SELECT></TD>
					<TD style="WIDTH: 86px; HEIGHT: 18px"></TD>
					<TD style="HEIGHT: 18px"></TD>
				</TR>
				<TR>
					<TD align="right" colSpan="4"><INPUT id="hdnBottomMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="0" name="hdnBottomMargin" runat="server"><INPUT id="hdnRightMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="0" name="hdnRightMargin" runat="server"><INPUT id="hdnFormFeed" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
							value="Y" name="hdnFormFeed" runat="server"><INPUT id="hdnTopMargin" style="WIDTH: 25px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="2" name="hdnTopMargin" runat="server"><INPUT id="hdnCharsPerRow" style="WIDTH: 27px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="90" name="hdnCharsPerRow" runat="server"> <INPUT id="hdnPrintedStny" style="WIDTH: 24px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="N" name="hdnPrintedStny" runat="server"> <INPUT id="hdnLinesPerPage" style="WIDTH: 29px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="75" name="hdnLinesPerPage" runat="server"><INPUT id="hdnLeftMargin" style="WIDTH: 21px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="2" name="hdnLeftMargin" runat="server"><INPUT id="ExportType" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
							value="PDF" name="ExportType" runat="server"><INPUT id="DisplayType" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
							value="Y" name="DisplayType" runat="server">
						<asp:checkbox id="chkTextFile" runat="server" Width="68px" Checked="True" Text="Text File"></asp:checkbox>&nbsp;&nbsp;&nbsp;&nbsp;
						<INPUT class="InputButton" id="cmdView" style="WIDTH: 90px; HEIGHT: 20px" accessKey="V"
							onclick="return submitMe()" type="submit" value="View Report" name="cmdView" runat="server">&nbsp;<INPUT class="inputButton" id="cmdConfig" style="WIDTH: 90px; HEIGHT: 20px" accessKey="F"
							onclick="configOnclick()" type="button" value="Configure" name="cmdConfig"> <INPUT class="inputButton" id="cmdClear" style="WIDTH: 90px; HEIGHT: 20px" accessKey="C"
							onclick="cmdClearOnclick()" type="button" value="Clear" name="cmdClear"></TD>
				</TR>
			</TABLE>
		</form>
		<IFRAME style="DISPLAY: none; Z-INDEX: 102; LEFT: 48px; WIDTH: 420px; POSITION: absolute; TOP: 352px; HEIGHT: 60px"
			name="framex"></IFRAME>
	</body>
</HTML>
