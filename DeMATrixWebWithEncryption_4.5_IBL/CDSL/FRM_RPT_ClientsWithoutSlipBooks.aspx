<%@ Page language="c#" Codebehind="FRM_RPT_ClientsWithoutSlipBooks.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.FRM_RPT_ClientsWithoutSlipBooks" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>FRM_RPT_CLIENTS_WITHOUT_SLIPBOOKS</title>
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<script language="javascript">
		
		function cmdClearOnclick()
		{
			document.all("txtFromClient").value  = "";
			document.all("txtToClient").value  = "";
			document.all("txtFromDate").value  = "dd/mm/yyyy";
			document.all("txtToDate").value  = "dd/mm/yyyy";
			document.all("lstStatus").selectedIndex  = 0;
			document.all("txtBranch").value  ="";		
			
		}
		
		function submitMe()
		 {
		  var sError ="";
		var FromDate = document.all("txtFromDate").value; 
		var ToDate = document.all("txtToDate").value;
				
			if((FromDate == 'dd/mm/yyyy') || (ToDate == 'dd/mm/yyyy'))
			sError = sError + "Missing Search Filter  Date \n";

			if(!ValidateDate(FromDate))
				sError = sError + "Invalid Serach Filter From Date \n";
					
			if(!ValidateDate(ToDate))
				sError = sError + "Invalid Serach Filter To Date \n";			
		
				
			if((FromDate=="dd/mm/yyyy" && ToDate!= "dd/mm/yyyy") || (ToDate=="dd/mm/yyyy" && FromDate!= "dd/mm/yyyy"))
			{
				sError = sError +"Enter Valid Date Range \n";
			}

			if((isDate(FromDate,'dd/mm/yyyy')) && isDate(ToDate,'dd/mm/yyyy'))		
			{
				if(!compareDates(FromDate,ToDate))
				{
				sError = sError +"To Date Must be Greater than From Date \n";
				
				}
			}
			
			var FClient_id=document.all("txtFromClient").value
			var TClient_id=document.all("txtToClient").value
	 
			if(FClient_id!="" && TClient_id!="")
			{
			if(FClient_id!="" && TClient_id=="")
			sError+="Enter Valid To Client ID \n";
			   
			if(FClient_id=="" && TClient_id!="")
			sError+="Enter Valid From Client ID \n";
			   
			if(FClient_id > TClient_id)
				sError+="To Client ID Should Be Greater Than From Client ID \n";
			}
			
			if(sError != "")
			{
				alert(sError);
				return false;
			}
			else
			{
			return true;
			}
			
			return false;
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
				
				oArg.colPerLineMin = 85; 
				oArg.linesPerPageMin = 70 ;				
				///oArg.printedStationaryMax = 'N' ;
				oArg.topMarginMin  = 0;
				oArg.leftMarginMin = 0;							
				var oRetValue = window.showModalDialog("../core/POP_RPT_Config.aspx",oArg,"dialogWidth:400px;dialogHeight:300px");
				SetReportConfig(oRetValue); 
				document.all("DisplayType").value=oRetValue.DisplayType;				
			}
			else
			{
				oArgType.ExportType=document.all("ExportType").value;
				var oReturnValue= window.showModalDialog("../nsdl/RPT_ExportType.aspx",oArgType,"dialogWidth:400px;dialogHeight:300px");
				SetReportConfig(oRetValue);
				//SetReportTypeConfig(oReturnValue);
				document.all("ExportType").value= oReturnValue.ExportType;
			}
							  								
		}
		function cmdSearchClient_OnClick(Dest,Type)
		{ 
			var retVal; 			
			var oArg = new Object();
			if (Type != "CM") 
				Type = "NonCM";
			oArg.AcctType=Type;
			retVal = window.showModalDialog("FrameBOClientHelpList.htm",oArg); 
			if (retVal != null && Dest == "FROM")
				document.all("txtFromClient").value=retVal.ClientId.substring(8,16);
			else if (retVal != null && Dest == "TO")
				document.all("txtToClient").value=retVal.ClientId.substring(8,16);
			return;
		}
	
	
		function OpenPrintWin()
		{
			window.open("PrintFile.aspx");	
		}

		function addhandlers(f)
		{
			for(var i = 0; i < f.length; i++)
			{
				var e = f[i];      
				if (e.name == "txtFromDate"	|| e.name == "txtToDate") 
				{   
					e.onkeydown = new Function("date_onkeydown();");
				} 
				else
				{
					e.onkeypress = new Function ("eventHandler('STRING')");	
				} 
			}
			return true;			
		}
		
		function ValidateInputs()
		{		
		var Errors ="";
		var FromDate = document.all("txtFromDate").value; 
		var ToDate = document.all("txtToDate").value;
				
			if((FromDate == 'dd/mm/yyyy') || (ToDate == 'dd/mm/yyyy'))
			Errors = Errors + "\n Missing Search Filter  Date";

			if(!ValidateDate(FromDate))
				Errors = Errors + "\n Invalid Serach Filter From Date";
					
			if(!ValidateDate(ToDate))
				Errors = Errors + "\n Invalid Serach Filter To Date";			
		
			if(Errors != "")
			{
				alert(Errors);
				return false;
			}
			else
			{
			return true;
			}
			
			return false;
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
		
		
/*		function body_onload()
		{							
			var mDpId = window.parent.frames("Header").document.all('lblCDSLDpId').innerText;
			document.all("txtFromClientDPID").value = mDpId;
			document.all("txtToClientDPID").value = mDpId;
		} */
		</script>
	</HEAD>
	<body onload="InitializeMenuArea();addhandlers(document.all);">
		<DIV style="Z-INDEX: 1; BORDER-BOTTOM: black 1px; POSITION: absolute; BORDER-LEFT: black 1px; WIDTH: 80%; HEIGHT: 208px; VISIBILITY: visible; BORDER-TOP: black 1px; TOP: 10px; BORDER-RIGHT: black 1px; LEFT: 50px">
			<form id="FRM_RPT_CLIENTS_WITHOUT_SLIPBOOKS" method="post" runat="server">
				<table width="100%" id="Table1">
					<TR>
						<TD><asp:label id="lblTitle" runat="server" Width="213px" CssClass="pagetitle">Clients Without Slip Book</asp:label></TD>
					</TR>
					<TR>
						<TD><asp:label id="lblMessage" runat="server" Width="131px" CssClass="LabelError"></asp:label></TD>
					</TR>
				</table>
				<TABLE id="Table2" style="BORDER-BOTTOM: 1px solid; BORDER-LEFT: 1px solid; WIDTH: 515px; HEIGHT: 165px; BORDER-TOP: 1px solid; BORDER-RIGHT: 1px solid"
					cellSpacing="0" cellPadding="1" width="512" border="0">
					<TR>
						<TD style="WIDTH: 139px; HEIGHT: 25px">Beneficiary Status</TD>
						<TD style="HEIGHT: 25px" colSpan="3"><asp:dropdownlist id=lstStatus runat="server" Width="209px" DataValueField="beneficiary_status_code" DataTextField="DESCRIPTION" DataSource="<%# oDVBeneficiaryStatus %>" Height="24px"></asp:dropdownlist></TD>
					</TR>
					<TR>
						<TD style="WIDTH: 139px">Client ID</TD>
						<TD style="WIDTH: 172px"><INPUT class="inputtext" id="txtFromClientDPID" style="WIDTH: 70px; HEIGHT: 20px" readOnly
								maxLength="16" size="6" name="txtFromClientDPID" runat="server"> <INPUT class="inputtext" id="txtFromClient" style="WIDTH: 70px; HEIGHT: 20px" maxLength="8"
								onchange="addZerosToLeft(this);CopyTo(this.value,'txtToClient');" size="3" name="txtFromClient" runat="server">
							<INPUT class="InputButton" id="cmdFromSearchClient" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchClient_OnClick('FROM','ALL');"
								type="button" value="..." name="Button2"></TD>
						<TD>To</TD>
						<TD><INPUT class="inputtext" id="txtToClientDPID" style="WIDTH: 70px; HEIGHT: 20px" readOnly
								maxLength="16" size="6" name="txtToClientDPID" runat="server"> <INPUT class="inputtext" id="txtToClient" style="WIDTH: 70px; HEIGHT: 20px" maxLength="8"
								onchange="addZerosToLeft(this);" size="7" name="txtToClient" runat="server">
							<INPUT class="InputButton" id="cmdToSearchClient" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchClient_OnClick('TO','ALL');"
								type="button" value="..." name="cmdToSearchClient"></TD>
					</TR>
					<TR>
						<TD style="WIDTH: 139px">
							Activation Date From</TD>
						<TD style="WIDTH: 172px"><INPUT class="InputText" id="txtFromDate" style="HEIGHT: 20px" maxLength="10" size="12"
								value="dd/mm/yyyy" name="txtFromDate" runat="server">&nbsp;&nbsp;
							<DIV style="WIDTH: 8px; DISPLAY: inline; HEIGHT: 15px; COLOR: red">*</DIV>
							&nbsp;</TD>
						<TD align="left">To
						</TD>
						<TD align="left"><INPUT class="InputText" id="txtToDate" style="HEIGHT: 20px" maxLength="10" size="12" value="dd/mm/yyyy"
								name="txtToDate" runat="server">&nbsp;
							<DIV style="WIDTH: 8px; DISPLAY: inline; HEIGHT: 15px; COLOR: red">*</DIV>
						</TD>
					</TR>
					<TR>
						<TD style="WIDTH: 139px; HEIGHT: 6px">Branch Code</TD>
						<TD style="WIDTH: 172px; HEIGHT: 6px"><INPUT class="InputText" id="txtBranch" style="HEIGHT: 20px" maxLength="6" size="12" name="txtBranch"
								runat="server">&nbsp;<INPUT class="InputButton" id="cmdSearchBranch" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchBranch_onclick();"
								type="button" value="..." name="cmdSearchBranch"></TD>
						<TD style="HEIGHT: 6px" align="left"></TD>
						<TD style="HEIGHT: 6px" align="left"></TD>
					</TR>
					<TR>
						<TD style="HEIGHT: 18px">Report For</TD>
						<TD style="HEIGHT: 18px"><INPUT type="radio" runat="server" id="rdAll" checked value="rdAll" name="Group">&nbsp;All</TD>
						<TD style="HEIGHT: 18px" align="left"></TD>
						<TD style="HEIGHT: 18px" align="left"></TD>
					</TR>
					<TR>
						<TD style="HEIGHT: 18px"></TD>
						<TD style="HEIGHT: 18px" colspan="3"><INPUT type="radio" runat="server" id="rdRequested" value="rdRequested" name="Group">&nbsp;Client 
							who has request DIS booklet with account opening</TD>
					</TR>
					<TR>
						<TD style="HEIGHT: 18px"></TD>
						<TD style="HEIGHT: 18px" colspan="3"><INPUT type="radio" runat="server" id="rdNotRequested" value="rdNotRequested" name="Group">&nbsp;Client 
							who do not request DIS booklet with account opening</TD>
					</TR>
					<TR height="10">
						<TD style="WIDTH: 139px"><INPUT id="hdnSessionUserId" style="WIDTH: 16px; HEIGHT: 20px" type="hidden" size="1" name="Hidden1"
								runat="server"> <INPUT id="hdnBottomMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnBottomMargin" runat="server"> <INPUT id="hdnRightMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnRightMargin" runat="server"> <INPUT id="hdnFormFeed" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="N" name="hdnFormFeed" runat="server"></TD>
						<TD style="WIDTH: 172px"><INPUT id="hdnPrintedStny" style="WIDTH: 18px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="N" name="hdnPrintedStny" runat="server"> <INPUT id="hdnLinesPerPage" style="WIDTH: 19px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="70" name="hdnLinesPerPage" runat="server"> <INPUT id="hdnCharsPerRow" style="WIDTH: 18px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="80" name="hdnCharsPerRow" runat="server"> <INPUT id="hdnLeftMargin" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnLeftMargin" runat="server"> <INPUT id="hdnTopMargin" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="2" name="hdnTopMargin" runat="server"><INPUT id="ExportType" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="PDF" name="ExportType" runat="server"><INPUT id="DisplayType" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="VIEW" name="DisplayType" runat="server"></TD>
						<TD align="left"></TD>
						<TD align="left"></TD>
					</TR>
					<TR>
						<TD align="right" colSpan="4"><asp:checkbox id="chkTextFile" runat="server" Width="68px" Text="Text File" Checked="True"></asp:checkbox>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
							<INPUT class="inputbutton" id="cmdView" style="WIDTH: 80px; HEIGHT: 20px" accessKey="V"
								type="submit" value="View Report" name="cmdView" runat="server"> <INPUT class="inputButton" id="cmdConfig" style="WIDTH: 80px; HEIGHT: 20px" accessKey="f"
								onclick="configOnclick();" type="button" value="Configure" name="cmdConfig">
							<INPUT class="inputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="C"
								onclick="cmdClearOnclick();" type="button" value="Clear" name="cmdClear"></TD>
					</TR>
				</TABLE>
			</form>
			<iframe style="WIDTH: 300px; DISPLAY: none; HEIGHT: 37px" name="framex"></iframe>
		</DIV>
	</body>
</HTML>
