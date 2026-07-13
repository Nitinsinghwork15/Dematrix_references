<%@ Page language="c#" Codebehind="FRM_RPT_FA_AgingAnalyasis.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.FRM_RPT_FA_AgingAnalyasis" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>FRM_RPT_FA_AgingAnalyasis</title>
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
				}
			else
			{
				oArgType.ExportType=document.all("ExportType").value;
				var oReturnValue= window.showModalDialog("../nsdl/RPT_ExportType.aspx",oArgType,"dialogWidth:400px;dialogHeight:300px");
				SetReportConfig(oRetValue);
				//SetReportConfig(oReturnValue);
				//SetReportTypeConfig(oReturnValue);
				document.all("ExportType").value= oReturnValue.ExportType;
				document.all("DisplayType").value= oReturnValue.Download;
				//document.all("ExportType").value = "EXCEL";
				//alert(document.all("ExportType").value);
			}
		}
		function cmdClear_Onclick()
		{
			document.all("txtBranch").value="";
			document.all("txtPreviousFY").value="dd/mm/yyyy";
			document.all("txtAsOnDate").value="dd/mm/yyyy";
			document.all("txtFromClientId").value="";
			document.all("txtToClientId").value="";
			document.all("OptSummary").checked=true;
		}
		
		function optsum_onclick()
		{
		  //document.all("chkTextFile").checked = true;
		  //document.all("chkTextFile").disabled = false;
		}
		
		function optDet_onclick()
		{
			//document.all("chkTextFile").checked = false;
			//document.all("chkTextFile").disabled = true;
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
	var FClient_id;
	 var TClient_id;
	 var sError="";
	 
	 	/*var FromDate = document.all("txtFromDate").value;
		var ToDate = document.all("txtToDate").value;

		if(!ValidateDate(FromDate))
		{
			sError = sError +"Invalid Serach Filter From Date";
		}
		
		if(!ValidateDate(ToDate))
		{
			sError = sError +" Invalid Serach Filter To Date";
		}
		
		
		if((FromDate=="dd/mm/yyyy" && ToDate!= "dd/mm/yyyy") || (ToDate=="dd/mm/yyyy" && FromDate!= "dd/mm/yyyy"))
		{
			sError = sError +"Enter Valid Date Range";
		}

		if((isDate(FromDate,'dd/mm/yyyy')) && isDate(ToDate,'dd/mm/yyyy'))		
		{
			if(!compareDates(FromDate,ToDate))
			{
			sError = sError +"To Date Must be Greater than From Date";
			
			}
		}
			*/
		
		FClient_id=document.all("txtFromClientId").value
		TClient_id=document.all("txtToClientId").value
		 
		if(FClient_id=="" && TClient_id=="")
			sError=sError+"Enter Client ID Range";
		else
		{
		 
			if(FClient_id!="" && TClient_id=="")
			sError+="Enter Valid To Client ID";
			   
			if(FClient_id=="" && TClient_id!="")
			sError+="Enter Valid From Client ID";
			   
			if(FClient_id > TClient_id)
				sError+="To Client ID Should Be Greater Than From Client ID";
		}
			if(sError=="")
				return true;
			else
			{
			alert(sError);
			return false;
			}
	 
	}
		
		function addhandlers(f)
		{
		for(var i = 0; i < f.length; i++){
         var e = f[i];      
         
        // Dates      
               if (e.name == "txtPreviousFY" ||  
				 e.name == "txtAsOnDate") 
			{        
				//old event e.onkeypress = new Function ("eventHandler('DATE')") ;		
				e.onkeydown = new Function("date_onkeydown();");								
			}        
 		 else if (e.name == "txtFromClientId" ||
		 e.name == "txtToClientId" )
			{        
				e.onkeypress = new Function ("eventHandler('NUMBER')") ;
			} 
			else
			{
				e.onkeypress = new Function ("eventHandler('STRING')") ;
			}   
		}  
		 return true ;
	}
	function CheckClient()
	{
		return true;
		var FClient_id;
		var	TClient_id;
		
		FClient_id=document.all("txtFromClientId").value;
		TClient_id=document.all("txtToClientId").value;
		
		if(( TClient_id - FClient_id ) > 10)
			{
				alert("Difference between From Client and To Client Should not be greater then 10");
				document.all("txtToClientId").focus();
				return false;
			}
		else
			{
				return true;
			}
	}
	
	function body_onload()
	{
		var businessdate = window.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;
		if(document.all("txtAsOnDate").value=="dd/mm/yyyy")
		{
			document.all("txtAsOnDate").value =businessdate ;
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
	<body language="javascript" onload="InitializeMenuArea();addhandlers(document.all);optDet_onclick();body_onload()">
		<DIV style="POSITION: absolute; WIDTH: 95%; HEIGHT: 207px; VISIBILITY: visible; TOP: 5px; LEFT: 50px">
			<form id="FRM_RPT_FA_AgingAnalyasis" method="post" runat="server">
				<table>
					<TR>
						<TD><asp:label id="lblTitle" runat="server" BackColor="Transparent" Width="264px" CssClass="pagetitle"> Aging Analysis</asp:label></TD>
					</TR>
					<TR>
						<TD><asp:label id="lblMessage" runat="server" Width="131px" CssClass="LabelError"></asp:label></TD>
					</TR>
				</table>
				<TABLE id="Table1" style="BORDER-BOTTOM: 1px solid; BORDER-LEFT: 1px solid; WIDTH: 472px; HEIGHT: 143px; BORDER-TOP: 1px solid; BORDER-RIGHT: 1px solid"
					cellSpacing="0" cellPadding="1" border="0">
					<TR>
						<TD style="HEIGHT: 18px" colSpan="3"><INPUT id="OptSummary" onclick="optsum_onclick();" tabIndex="6" type="radio" CHECKED value="Summary"
								name="OptSummaryDetail" runat="server"> &nbsp;&nbsp;&nbsp;Summary <INPUT id="optDetail" onclick="optDet_onclick();" tabIndex="6" type="radio" value="Detailed"
								name="OptSummaryDetail" runat="server">&nbsp;Detailed&nbsp;&nbsp;<INPUT id="chkBillPrinting" type="checkbox" CHECKED name="chkBillPrinting" runat="server">&nbsp;Use 
							Bill Printing date&nbsp;
						</TD>
					</TR>
					<TR>
						<TD style="WIDTH: 138px; HEIGHT: 9px">Branch</TD>
						<TD style="HEIGHT: 9px"><INPUT class="inputText" id="txtBranch" style="WIDTH: 88px; HEIGHT: 20px" maxLength="6"
								size="9" name="txtBranch" runat="server">&nbsp;<INPUT class="inputbutton" id="cmdSearchBranchCode" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdBranchSearch_onClick();"
								type="button" value="..." name="cmdSearchBranchCode"></TD>
					</TR>
					<TR>
						<TD style="WIDTH: 138px; HEIGHT: 12px">End Date of&nbsp;Previous FY</TD>
						<TD style="HEIGHT: 12px">
							<P align="left"><INPUT class="InputText" id="txtPreviousFY" style="HEIGHT: 20px" maxLength="10" size="12"
									value="dd/mm/yyyy" name="txtPreviousFY" runat="server">&nbsp;As on 
								Date&nbsp;<INPUT class="InputText" id="txtAsOnDate" style="HEIGHT: 20px" maxLength="10" size="12"
									value="dd/mm/yyyy" name="txtAsOnDate" runat="server"> &nbsp;&nbsp;&nbsp;&nbsp;</P>
						</TD>
					<TR>
						<TD style="WIDTH: 81px; HEIGHT: 6px">Client id From</TD>
						<TD style="HEIGHT: 6px"><INPUT class="inputText" id="txtFromClientId" style="WIDTH: 87px; HEIGHT: 20px" maxLength="8"
								onchange="CopyTo(this.value,'txtToClientId')" size="9" name="txtFromClientId" runat="server">&nbsp;<INPUT style="Z-INDEX: 0; WIDTH: 20px; HEIGHT: 20px" id="cmdFromSearchClient" class="InputButton"
								onclick="cmdSearchClient_OnClick('FROM');" value="..." type="button" name="Button1"><FONT color="#ff6666">*</FONT>
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;To&nbsp; <INPUT class="inputText" id="txtToClientId" style="WIDTH: 85px; HEIGHT: 20px" onblur="return CheckClient();"
								maxLength="8" size="8" name="txtToClientId" runat="server">&nbsp;<INPUT style="Z-INDEX: 0; WIDTH: 20px; HEIGHT: 20px" id="cmdToSearchClient" class="InputButton"
								onclick="cmdSearchClient_OnClick('TO');" value="..." type="button" name="Button2"><FONT color="#ff6666">*</FONT></TD>
					</TR>
					<TR>
						<TD align="right" colSpan="2"><INPUT id="hdnLeftMargin" style="WIDTH: 14px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnLeftMargin" runat="server"> <INPUT id="hdnLinesPerPage" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="75" name="hdnLinesPerPage" runat="server"> <INPUT id="hdnPrintedStny" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="N" name="hdnPrintedStny" runat="server"> <INPUT id="hdnCharsPerRow" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="90" name="hdnCharsPerRow" runat="server"> <INPUT id="hdnTopMargin" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="2" name="hdnTopMargin" runat="server"> <INPUT id="hdnBottomMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnBottomMargin" runat="server"> <INPUT id="hdnRightMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnRightMargin" runat="server"> <INPUT id="hdnFormFeed" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="Y" name="hdnFormFeed" runat="server"> <INPUT id="ExportType" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="PDF" name="ExportType" runat="server"><INPUT id="DisplayType" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="Y" name="DisplayType" runat="server">
							<asp:checkbox id="chkTextFile" runat="server" Width="68px" Text="Text File" Enabled="False"></asp:checkbox><asp:button id="cmdView" accessKey="V" runat="server" Width="80px" CssClass="inputbutton" Text="View Report"
								Height="20px"></asp:button>&nbsp;<INPUT class="inputButton" id="cmdConfig" style="WIDTH: 80px; HEIGHT: 20px" accessKey="F"
								onclick="configOnclick()" type="button" value="Configure" name="cmdConfig"> <INPUT class="inputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="C"
								onclick="cmdClear_Onclick()" type="button" value="Clear" name="cmdClear"></TD>
					</TR>
				</TABLE>
			</form>
		</DIV>
	</body>
</HTML>
