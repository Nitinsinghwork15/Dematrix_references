<%@ Page language="c#" Codebehind="FRM_RPT_FA_LedgerStatement.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.FRM_FA_LedgerStatement" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>FRM_FA_LedgerStatement</title>
		<meta name="GENERATOR" Content="Microsoft Visual Studio .NET 7.1">
		<meta name="CODE_LANGUAGE" Content="C#">
		<meta name="vs_defaultClientScript" content="JavaScript">
		<meta name="vs_targetSchema" content="http://schemas.microsoft.com/intellisense/ie5">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<script language="javascript">
		function checkUserType()
		{
			var userType = window.parent.frames("Header").document.all('lblUserCategory').innerText;			
			if(userType == "Franchise User")
				document.all ("trAccount").style.display ="none" ;
			else			
				document.all ("trAccount").style.display ="inline" ;
			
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
				document.all("DisplayType").value=oReturnValue.Download;
				//document.all("ExportType").value = "EXCEL";
				//alert(document.all("ExportType").value);
			}
		}
		
		function cmdClear_Onclick()
		{
			document.all("txtFromClientId").value="";
			document.all("txtToClientId").value="";
			document.all("txtFromDate").value="dd/mm/yyyy";
			document.all("txtToDate").value="dd/mm/yyyy";
			document.all("lstAccountType").value=""; 
		}
		function onChange_AcctType()
		{
		 //alert(document.all("lstAccountType").value);
		 if (document.all("lstAccountType").value == "clients" )
		 {
			document.all("txtFromClientId").readOnly =false;
			document.all("txtToClientId").readOnly =false;	
			document.all("chkDrillDown").disabled = false;	
			document.all("chkTextFile").checked = true;
			document.all("MandatoryFromClientId").style.display ="inline";
			document.all("MandatoryToClientId").style.display ="inline";
		 }
		 else
		 {
			document.all("txtFromClientId").value = "";
			document.all("txtToClientId").value = "";
			document.all("txtFromClientId").readOnly =true;
			document.all("txtToClientId").readOnly = true;
			document.all("chkDrillDown").disabled = true;		
			document.all("chkDrillDown").checked = false;
			document.all("chkTextFile").checked = true;
			document.all("chkTextFile").disabled = false ;	
			document.all("MandatoryFromClientId").style.display ="none";
			document.all("MandatoryToClientId").style.display ="none";	
		 }
		 if (document.all("lstAccountType").value == "clients" )
		 {
			document.all("divRptOption").style.display = "none";
		 }
		 else
		 {
			document.all("divRptOption").style.display = "inline";
			reportType("LeadgrStatement");
		 }
		  return;		 
		}
		function reportType(val)
		{
			document.all("hdnReportType").value = val;
			if(val=="LeadgrStatement")
			{
				document.all("rdoPaymentCheckList").checked=false;
				document.all("rdoLeadgrStatement").checked=true;
				document.all("chkTextFile").checked=false;
				document.all("chkTextFile").disabled=false;
			}
			else
			{
				document.all("rdoLeadgrStatement").checked=false;
				document.all("rdoPaymentCheckList").checked=true;
				document.all("chkTextFile").checked=false;
				document.all("chkTextFile").disabled = true;		
			}
		}
		function chkDrillDown_onchange()
		{
			if(document.all("chkDrillDown").checked == true)
			{
			document.all("chkTextFile").checked = false;
			document.all("chkTextFile").disabled = true ;		
			}
			else
			{
			document.all("chkTextFile").checked = true;
			document.all("chkTextFile").disabled = false ;		
			}		 
		}
		
		function addhandlers(f)
		{
		for(var i = 0; i < f.length; i++){
         var e = f[i];      
         
        // Dates      
               if (e.name == "txtFromDate" ||  
				 e.name == "txtToDate") 
			{        
				//old event e.onkeypress = new Function ("eventHandler('DATE')") ;		
				e.onkeydown = new Function("date_onkeydown();");								
			}        
 		 else if (e.name == "txtFromClientId" ||
		 e.name == "txtToClientId" )
			{        
				e.onkeypress = new Function ("eventHandler('NUMBER')") ;
			}    
		}  
		 return true ;
	}
	
function submitMe()
	{
	 var FClient_id;
	 var TClient_id;
	 var sError="";
	 
	 	var FromDate = document.all("txtFromDate").value;
		var ToDate = document.all("txtToDate").value;

		if(!ValidateDate(FromDate))
		{
			sError = sError +"Invalid Serach Filter From Date \n";
		}
		
		if(!ValidateDate(ToDate))
		{
			sError = sError +" Invalid Serach Filter To Date \n";
		}
		
		
		if(FromDate=="dd/mm/yyyy" && ToDate=="dd/mm/yyyy" )
		{
			sError = sError +"Enter Valid Date Range"+"\n";
		}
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
			
		
		if(document.all("txtFromClientId").readOnly != true)
		{
			FClient_id=document.all("txtFromClientId").value
			TClient_id=document.all("txtToClientId").value
			 
			if(FClient_id=="" && TClient_id=="")
				sError=sError+"Enter Client ID Range \n";
			else
			{
			 
				if(FClient_id!="" && TClient_id=="")
				sError+="Enter Valid To Client ID";
				   
				if(FClient_id=="" && TClient_id!="")
				sError+="Enter Valid From Client ID \n";
				   
				if(FClient_id > TClient_id)
					sError+="To Client ID Should Be Greater Than From Client ID \n";
			}
		}
		
		var SelectedFinYear = window.parent.frames("Header").document.all('lblFinYear').innerText;		
		
		if(SelectedFinYear == "Current")
		{
			var FinYearStartDate = document.all("hdnFinYearStartDate").value;
			if(FinYearStartDate != "")
			{
				if((isDate(FromDate,'dd/mm/yyyy')) && isDate(FinYearStartDate,'dd/mm/yyyy'))		
				{
					if(!compareDates(FinYearStartDate,FromDate))
					{
						sError = sError +"From Date Must be Greater than Current Financial Year Start Date i.e. " + FinYearStartDate;
					}
				}
			}
		}
			if(sError=="")
				return true;
			else
			{
			alert(sError);
			return false;
			}
	}
	function body_onload()
			{
				var businessdate = window.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;
				if(document.all("txtFromDate").value == "dd/mm/yyyy")
				{
					document.all("txtFromDate").value = businessdate ;
					document.all("txtToDate").value =businessdate ;
				}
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
	<body language="javascript" onload="InitializeMenuArea();body_onload();addhandlers(document.all);onChange_AcctType();checkUserType();">
		<DIV style="POSITION: absolute; WIDTH: 95%; HEIGHT: 191px; VISIBILITY: visible; TOP: 5px; LEFT: 50px">
			<form id="Form1" method="post" runat="server">
				<table>
					<TR>
						<TD><asp:label id="lblTitle" runat="server" BackColor="Transparent" Width="264px" CssClass="pagetitle"> Ledger Statement</asp:label></TD>
					</TR>
					<TR>
						<TD><asp:label id="lblMessage" runat="server" Width="131px" CssClass="LabelError"></asp:label></TD>
					</TR>
				</table>
				<TABLE id="Table1" style="BORDER-BOTTOM: 1px solid; BORDER-LEFT: 1px solid; WIDTH: 460px; HEIGHT: 94px; BORDER-TOP: 1px solid; BORDER-RIGHT: 1px solid"
					cellSpacing="0" cellPadding="1" border="0">
					<TR id="trAccount">
						<TD style="WIDTH: 159px; HEIGHT: 24px">Account Name</TD>
						<TD style="HEIGHT: 24px"><SELECT id="lstAccountType" style="WIDTH: 364px" name="lstAccountType" runat="server" onchange="onChange_AcctType()"></SELECT></TD>
					</TR>
					<TR>
						<TD style="WIDTH: 159px; HEIGHT: 25px">From Date</TD>
						<TD style="HEIGHT: 23px">
							<P><INPUT class="InputText" id="txtFromDate" style="WIDTH: 87px; HEIGHT: 20px" maxLength="10"
									size="9" value="dd/mm/yyyy" name="txtFromDate" runat="server"><FONT color="#ff6666">*</FONT>&nbsp;To 
								&nbsp;<INPUT class="InputText" id="txtToDate" style="HEIGHT: 20px" maxLength="10" size="12" value="dd/mm/yyyy"
									name="txtToDate" runat="server"><FONT color="#ff6666">*</FONT>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</P>
						</TD>
					<TR>
						<TD style="WIDTH: 157px; HEIGHT: 23px">
							From Client ID
						</TD>
						<TD>
							<INPUT class="inputText" id="txtFromClientId" style="WIDTH: 87px; HEIGHT: 20px" readonly
								maxLength="8" onchange="CopyTo(this.value,'txtToClientId')" size="9" name="txtFromClientId"
								runat="server">&nbsp;<INPUT style="Z-INDEX: 0; WIDTH: 20px; HEIGHT: 20px" id="cmdFromSearchClient" class="InputButton"
								onclick="cmdSearchClient_OnClick('FROM');" value="..." type="button" name="Button1"><span id="MandatoryFromClientId" style="DISPLAY: none; COLOR: #ff6666">*</span>&nbsp;To&nbsp;
							<INPUT class="inputText" id="txtToClientId" style="WIDTH: 87px; HEIGHT: 20px" readonly
								maxLength="8" size="8" name="txtToClientId" runat="server">&nbsp;<INPUT style="Z-INDEX: 0; WIDTH: 20px; HEIGHT: 20px" id="cmdToSearchClient" class="InputButton"
								onclick="cmdSearchClient_OnClick('TO');" value="..." type="button" name="Button2"><span id="MandatoryToClientId" style="DISPLAY: none; COLOR: #ff6666">*</span>
						</TD>
					</TR>
					<TR>
						<td colspan="2">
							<div id="divRptOption">
								<table width="100%">
									<tr>
										<td style="WIDTH: 75px; HEIGHT: 23px">Report Type</td>
										<td><div>&nbsp; <input type="radio" checked id="rdoLeadgrStatement" name="rdoLeadgrStatement" onclick="reportType('LeadgrStatement');">
												Ledger Statement<input type="radio" id="rdoPaymentCheckList" name="rdoPaymentCheckList" onclick="reportType('PaymentCheckList');">
												Payment Checklist
											</div>
										</td>
									</tr>
								</table>
							</div>
						</td>
					</TR>
					<TR>
						<TD align="right" colspan="2">
							<INPUT id="hdnLeftMargin" style="WIDTH: 14px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnLeftMargin" runat="server"> <INPUT id="hdnLinesPerPage" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="75" name="hdnLinesPerPage" runat="server"> <INPUT id="hdnPrintedStny" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="N" name="hdnPrintedStny" runat="server"> <INPUT id="hdnCharsPerRow" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="90" name="hdnCharsPerRow" runat="server"> <INPUT id="hdnTopMargin" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="2" name="hdnTopMargin" runat="server"> <INPUT id="hdnBottomMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnBottomMargin" runat="server"> <INPUT id="hdnRightMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnRightMargin" runat="server"> <INPUT id="hdnFormFeed" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="Y" name="hdnFormFeed" runat="server"> <INPUT id="hdnAllowedClientRange" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="100" name="hdnAllowedClientRange" runat="server"><INPUT id="hdnAllowedDateRange" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="-1" name="hdnAllowedDateRange" runat="server"> <input type="checkbox" runat="server" id="chkDrillDown" name="chkDrillDown" onclick="chkDrillDown_onchange();"
								style="DISPLAY: none; VISIBILITY: hidden"> &nbsp;&nbsp; <INPUT id="ExportType" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								name="ExportType" runat="server" value="PDF"><INPUT id="DisplayType" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="Y" name="DisplayType" runat="server"><INPUT id="hdnReportType" runat="server" style="WIDTH: 20px; HEIGHT: 19px" type="hidden"
								value="LeadgrStatement" name="hdnReportType">
							<asp:checkbox id="chkTextFile" runat="server" Width="68px" Text="Text File" Checked="True"></asp:checkbox>
							<asp:button id="cmdView" accessKey="V" runat="server" CssClass="inputbutton" Width="80px" Text="View Report"
								Height="20px"></asp:button><INPUT id="hdnFinYearStartDate" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" name="DisplayType" runat="server"> <INPUT class="inputButton" id="cmdConfig" style="WIDTH: 80px; HEIGHT: 20px" accessKey="F"
								onclick="configOnclick()" type="button" value="Configure" name="cmdConfig"> <INPUT class="inputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="C"
								onclick="cmdClear_Onclick()" type="button" value="Clear" name="cmdClear"></TD>
					</TR>
				</TABLE>
			</form>
		</DIV>
	</body>
</HTML>
