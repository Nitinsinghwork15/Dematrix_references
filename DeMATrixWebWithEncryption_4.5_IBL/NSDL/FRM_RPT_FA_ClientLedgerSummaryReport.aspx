<%@ Page language="c#" Codebehind="FRM_RPT_FA_ClientLedgerSummaryReport.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.FRM_RPT_FA_ClientLedgerSummaryReport" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>FRM_RPT_FA_ClientLedgerSummaryReport</title>
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<script language="javascript">
		function OptClientWise_Onclick()
		{
			if(document.all("OptClientWise").checked)
			{
				document.all("txtFromClientId").disabled=false;
				document.all("txtToClientId").disabled=false;
				//document.all("txtBranch").disabled=true;
				//document.all("cmdSearchBranchCode").disabled=true;
				document.all("chkTextFile").disabled=false;
				document.all("chkTextFile").checked= false;
				document.all("trClientCategory").style.display="inline";
				
			}
			if(document.all("OptBranchWise").checked)
			{
				document.all("txtFromClientId").disabled=true;
				document.all("txtToClientId").disabled=true;
				document.all("txtBranch").disabled=false;
				document.all("cmdSearchBranchCode").disabled=false;
				document.all("chkTextFile").checked= true;
				document.all("chkTextFile").disabled=true;
				document.all("trClientCategory").style.display="none";
			}
		}
		function configOnclick() 
  		{
			var oArg = new Object();	
			var oArgType= new Object();		
			if(document.all("chkTextFile").checked)
			{
			// default values  								
				oArg.topMargin   = document.all("hdnTopMargin").value ;
				oArg.leftMargin  = document.all("hdnLeftMargin").value  ;
				oArg.colPerLine  = document.all("hdnCharsPerRow").value ;
				oArg.linesPerPage= document.all("hdnLinesPerPage").value  ;																												
				oArg.bottomMargin = document.all("hdnBottomMargin").value ;				
				oArg.RightMargin = document.all("hdnRightMargin").value ;
				oArg.formFeed = document.all("hdnFormFeed").value  ;								
				oArg.printedStationary = document.all("hdnPrintedStny").value ;						
					
			  //max value 
				oArg.charsPerRow = 90; 
				oArg.linesPerPageMax = 75;				
				oArg.topMarginMax  = 15;			
			
				
				oArg.leftMarginMax = 15;													
				oArg.bottomMarginMax = 11 ;
				oArg.RightMarginMax = 15;
				
			 //min value 
				oArg.charsPerRow = 1; 
				oArg.linesPerPageMin = 75;				
				oArg.topMarginMin  = 5;					 
			     //new 
				oArg.leftMarginMin = 5;													
				oArg.bottomMarginMin= 0 ;
				oArg.RightMarginMin = 0;				
				
				// Added By Jigar
					oArgType.ExportType=1//"PDF"
					var oRetValue = window.showModalDialog("../core/POP_RPT_Config.aspx",oArg,"dialogWidth:400px;dialogHeight:300px");
					SetReportConfig(oRetValue);
					document.all("DisplayType").value=oRetValue.DisplayType;	
				}
				else
				{
					var oReturnValue= window.showModalDialog("../nsdl/RPT_ExportType.aspx",oArgType,"dialogWidth:400px;dialogHeight:300px");
					SetReportConfig(oRetValue);
					//SetReportTypeConfig(oReturnValue);
					document.all("ExportType").value= oReturnValue.ExportType;
					document.all("DisplayType").value=oReturnValue.Download;
				}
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
		
		function submitMe()
		{
			var sError="";
	 		var FromDate = document.all("txtAsonDate").value;

			if(!ValidateDate(FromDate))
			{
				sError = sError +" Invalid As On Date";
			}
			
			
			if(FromDate=="dd/mm/yyyy" )
			{
				sError = sError +"Enter Valid As On Date";
			}

			if(sError=="")
				return true;
			else
			{
				alert(sError);
				return false;
			}
			
		}
		
		function ClearFilter()
		{
			document.all("txtFromClientId").value="";
			document.all("txtToClientId").value="";
			document.all("txtAsonDate").value="dd/mm/yyyy";
			document.all("lstClientCategory").value="0";
			document.all("txtBranch").value="";
		}
		function addhandlers(f)
		{
		for(var i = 0; i < f.length; i++){
         var e = f[i];      
         
        // Dates      
               if (e.name == "txtAsonDate") 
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
		
	function body_onload()
	{
		var businessdate = window.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;
		if(document.all("txtAsonDate").value == "dd/mm/yyyy")
			document.all("txtAsonDate").value =businessdate ;
		OptClientWise_Onclick();
		
	}
	function cmdSearchClient_OnClick(Dest,Type)
		{ 
			var retVal; 
			retVal = window.showModalDialog("FrameBOClientHelpList.htm"); 
			if (retVal != null && Dest == "FROM")
				document.all("txtFromClientId").value=retVal.ClientId;
			else if (retVal != null && Dest == "TO")
				document.all("txtToClientId").value=retVal.ClientId;
			return;
		}
		</script>
	</HEAD>
	<body language="javascript" onload="InitializeMenuArea();addhandlers(document.all);body_onload()">
		<DIV style="POSITION: absolute; WIDTH: 95%; HEIGHT: 125px; VISIBILITY: visible; TOP: 5px; LEFT: 50px">
			<form id="FRM_RPT_FA_ClientLedgerSummaryReport" method="post" runat="server">
				<table>
					<TR>
						<TD><asp:label id="lblTitle" runat="server" BackColor="Transparent" Width="264px" CssClass="pagetitle"> Client Ledger Summary report</asp:label></TD>
					</TR>
					<TR>
						<TD><asp:label id="lblMessage" runat="server" Width="131px" CssClass="LabelError"></asp:label></TD>
					</TR>
				</table>
				<TABLE id="Table1" style="BORDER-BOTTOM: 1px solid; BORDER-LEFT: 1px solid; WIDTH: 568px; HEIGHT: 152px; BORDER-TOP: 1px solid; BORDER-RIGHT: 1px solid"
					cellSpacing="0" cellPadding="1" border="0">
					<TR>
						<TD style="WIDTH: 92px; HEIGHT: 12px">Report Type</TD>
						<TD style="HEIGHT: 12px"><INPUT id="OptClientWise" onclick="OptClientWise_Onclick();" type="radio" CHECKED value="Radio1"
								name="OptSort" runat="server">&nbsp;&nbsp;Client 
							Wise&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 
							&nbsp;&nbsp;<INPUT id="OptBranchWise" onclick="OptClientWise_Onclick();" type="radio" value="Radio2"
								name="OptSort" runat="server">&nbsp;Branch Wise</TD>
					</TR>
					<TR>
						<TD style="WIDTH: 92px; HEIGHT: 12px">Balances</TD>
						<TD style="HEIGHT: 12px"><INPUT id="OptBothBalance" tabIndex="0" type="radio" value="Radio1" name="BothBalance"
								runat="server"> &nbsp;Both (Db/Cr) Balance&nbsp;&nbsp;&nbsp; <INPUT id="OptWithDebitBalance" tabIndex="0" type="radio" CHECKED value="OptWithDebitBalance"
								name="BothBalance" runat="server">&nbsp;With Debit Balance &nbsp; <INPUT id="OptWithCreditBalance" tabIndex="0" type="radio" value="OptWithCreditBalance"
								name="BothBalance" runat="server">&nbsp;With Credit Balance
						</TD>
					</TR>
					<TR>
						<TD style="WIDTH: 92px; HEIGHT: 12px">Branch</TD>
						<TD style="HEIGHT: 12px"><INPUT class="inputText" id="txtBranch" style="WIDTH: 64px; HEIGHT: 20px" maxLength="6"
								size="5" name="txtBranch" runat="server">&nbsp;<INPUT class="inputbutton" id="cmdSearchBranchCode" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdBranchSearch_onClick();"
								type="button" value="..." name="cmdSearchBranchCode"></TD>
					</TR>
					<TR>
						<TD style="WIDTH: 92px; HEIGHT: 12px">Client id From</TD>
						<TD style="HEIGHT: 12px"><INPUT class="inputText" id="txtFromClientId" style="WIDTH: 87px; HEIGHT: 20px" maxLength="8"
								onchange="CopyTo(this.value,'txtToClientId')" size="9" name="txtFromClientId" runat="server">&nbsp;<INPUT style="Z-INDEX: 0; WIDTH: 20px; HEIGHT: 20px" id="cmdFromSearchClient" class="InputButton"
								onclick="cmdSearchClient_OnClick('FROM');" value="..." type="button" name="Button1">&nbsp;To&nbsp;
							<INPUT class="inputText" id="txtToClientId" style="WIDTH: 85px; HEIGHT: 20px" maxLength="8"
								size="8" name="txtToClientId" runat="server">&nbsp;<INPUT style="Z-INDEX: 0; WIDTH: 20px; HEIGHT: 20px" id="cmdToSearchClient" class="InputButton"
								onclick="cmdSearchClient_OnClick('TO');" value="..." type="button" name="Button2"></TD>
					</TR>
					<TR id="trClientCategory">
						<TD style="WIDTH: 92px; HEIGHT: 12px">Client Category</TD>
						<TD style="HEIGHT: 12px"><SELECT id="lstClientCategory" style="WIDTH: 224px; HEIGHT: 20px" name="lstClientCategory"
								runat="server">
								<OPTION value="0" selected>All</OPTION>
								<OPTION value="1">Clients with charge bank account</OPTION>
							</SELECT></TD>
					</TR>
					<TR>
						<TD style="WIDTH: 92px; HEIGHT: 15px">As on Date</TD>
						<TD style="HEIGHT: 15px">
							<P><INPUT class="InputText" id="txtAsonDate" style="HEIGHT: 20px" maxLength="10" size="12"
									value="dd/mm/yyyy" name="txtAsonDate" runat="server">&nbsp;
								<asp:label id="Label4" runat="server" Width="8px" ForeColor="OrangeRed">*</asp:label>&nbsp;&nbsp;</P>
						</TD>
					<TR>
						<TD style="WIDTH: 92px; HEIGHT: 16px"></TD>
						<TD style="HEIGHT: 16px">
							<P><INPUT id="chkUnprintedBalance" tabIndex="0" type="checkbox" CHECKED name="chkUnprintedBalance"
									runat="server" Width="68">&nbsp;Print Unprinted Balance 
								&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; <INPUT id="chkZeroBalance" tabIndex="0" type="checkbox" name="chkZeroBalance" runat="server"
									Width="68">&nbsp;Print Client Wise Zero Balance</P>
						</TD>
					</TR>
					<TR>
						<TD align="right" colSpan="2"><INPUT id="ExportType" style="WIDTH: 19px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="PDF" name="ExportType" runat="server"><INPUT id="hdnLeftMargin" style="WIDTH: 14px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnLeftMargin" runat="server"> <INPUT id="hdnLinesPerPage" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="75" name="hdnLinesPerPage" runat="server"> <INPUT id="hdnPrintedStny" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="N" name="hdnPrintedStny" runat="server"> <INPUT id="hdnCharsPerRow" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="90" name="hdnCharsPerRow" runat="server"> <INPUT id="hdnTopMargin" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="2" name="hdnTopMargin" runat="server"> <INPUT id="hdnBottomMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnBottomMargin" runat="server"> <INPUT id="hdnRightMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnRightMargin" runat="server"> <INPUT id="hdnFormFeed" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="Y" name="hdnFormFeed" runat="server"> <INPUT id="DisplayType" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="Y" name="DisplayType" runat="server">
							<asp:checkbox id="chkTextFile" runat="server" Width="68px" Checked="True" Text="Text File"></asp:checkbox><asp:button id="cmdView" accessKey="V" runat="server" Width="80px" CssClass="inputbutton" Text="View Report"
								Height="20px"></asp:button>&nbsp;<INPUT class="inputButton" id="cmdConfig" style="WIDTH: 80px; HEIGHT: 20px" accessKey="F"
								onclick="configOnclick()" type="button" value="Configure" name="cmdConfig"> <INPUT class="inputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="C"
								onclick="ClearFilter()" type="button" value="Clear" name="cmdClear"></TD>
					</TR>
				</TABLE>
			</form>
		</DIV>
	</body>
</HTML>
