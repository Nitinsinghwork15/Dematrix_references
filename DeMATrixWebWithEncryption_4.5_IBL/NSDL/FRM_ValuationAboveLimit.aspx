<%@ Page language="c#" Codebehind="FRM_ValuationAboveLimit.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.FRM_ValuationAboveLimit" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>FRM_ValuationAboveLimit</title>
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
		<SCRIPT language="Javascript" src="../nsdl/scripts/util.js"></SCRIPT>
		<script language="javascript">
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
				oArg.printedStationary = document.all("hdnPrintedStny").value ;
				oArg.bottomMargin = document.all("hdnBottomMargin").value ;				
				oArg.RightMargin = document.all("hdnRightMargin").value ;
				oArg.formFeed = document.all("hdnFormFeed").value  ;								
				oArg.DisplayType= document.all("DisplayType").value;							
				oArg.colPerLineMax = 100; 
				oArg.linesPerPageMax = 50 ;				
				oArg.topMarginMax  = 5;					 
				oArg.leftMarginMax = 5;	
				// new 		 			
				oArg.leftMarginMax = 15;													
				oArg.bottomMarginMax = 11 ;
				oArg.RightMarginMax = 15;
				
				
				oArg.colPerLineMin = 85; 
				oArg.linesPerPageMin = 75 ;				
				oArg.topMarginMin = 0;					 
				oArg.leftMarginMin = 0;							
				oArg.bottomMarginMin= 0 ;
				oArg.RightMarginMin = 0;				
							  								
				var oRetValue = window.showModalDialog("../../core/POP_RPT_Config.aspx",oArg,"dialogWidth:400px;dialogHeight:300px");
				SetReportConfig(oRetValue);
				document.all("DisplayType").value=oRetValue.DisplayType;
			}
			else
			{
				oArgType.ExportType=document.all("ExportType").value;
				var oReturnValue= window.showModalDialog("../nsdl/RPT_ExportType.aspx",oArgType,"dialogWidth:400px;dialogHeight:300px");
				document.all("ExportType").value= oReturnValue.ExportType;
				document.all("DisplayType").value= oReturnValue.Download;
			}
		}
		function cmdClear_Onclick()
		{
			document.all("txtBranch").value="";
			document.all("txtHoldingDate").value="dd/mm/yyyy";			
			document.all("txtFromClientId").value="";
			document.all("txtToClientId").value="";
			document.all("txtTopRecordsCnt").value="";
			document.all("optAscending").checked=true;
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

		function addhandlers(f)
		{
		for(var i = 0; i < f.length; i++){
         var e = f[i];      
         
        // Dates      
               if (e.name == "txtHoldingDate" ) 
			{        
				//old event e.onkeypress = new Function ("eventHandler('DATE')") ;		
				e.onkeydown = new Function("date_onkeydown();");								
			}        
 		 else if (e.name == "txtFromClientId" ||
		 e.name == "txtToClientId" ||  e.name == "txtTopRecordsCnt")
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
	function openHoldingDataPage()
	{ 
		window.showModalDialog("FrameHoldingDataDates.htm","","dialogWidth:325px;dialogHeight:400px"); 
		return;
	}
	function submitMe()
	{
		var fromClient=document.all("txtFromClientId").value;
		var toClient=document.all("txtToClientId").value;
		
		if((fromClient * 1) > (toClient * 1))
		{
			alert("From Client ID Should Be Greater Than To Client ID");
			return false;
		}
		 
		if(toClient=="")
			toClient=fromClient;
		var isTransORHold="HOLD";
		var sValueCSV=document.all('txtHoldingDate').value +","+ document.all('txtHoldingDate').value +","+ fromClient +","+ toClient +","+isTransORHold;
		if(!GET_DECRIPTION_FOR_CODE('','HOLDINGRECO',sValueCSV,''))
				{
					return false;
				}	
				
		return true;
	}
		
	function body_onload()
		{
		var FinYear= window.parent.parent.frames("Header").document.all('lblFinYear').innerText;
			if(FinYear == "Current")
				document.all("trNote").style.display = "none";
			else 
				document.all("trNote").style.display = "inline";
		}
			
		</script>
	</HEAD>
	<body language="javascript" onload="InitializeMenuArea();addhandlers(document.all);body_onload();">
		<DIV style="LEFT: 50px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 5px; HEIGHT: 207px">
			<form id="FRM_RPT_FA_AgingAnalyasis" method="post" runat="server">
				<table>
					<TR>
						<TD><asp:label id="lblTitle" runat="server" CssClass="pagetitle" Width="264px" BackColor="Transparent"> Client Valuation Above Limit</asp:label></TD>
					</TR>
					<TR>
						<TD><asp:label id="lblMessage" runat="server" CssClass="LabelError" Width="131px"></asp:label></TD>
					</TR>
				</table>
				<TABLE id="Table1" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; WIDTH: 472px; BORDER-BOTTOM: 1px solid; HEIGHT: 88px"
					cellSpacing="0" cellPadding="1" border="0">
					<TR>
						<TD style="WIDTH: 138px; HEIGHT: 9px">Branch</TD>
						<TD style="HEIGHT: 9px"><INPUT class="inputText" id="txtBranch" style="WIDTH: 110px; HEIGHT: 20px" type="text"
								maxLength="6" size="6" name="txtBranch" runat="server">&nbsp;<INPUT class="inputbutton" id="cmdSearchBranchCode" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdBranchSearch_onClick();"
								type="button" value="..." name="cmdSearchBranchCode"></TD>
					</TR>
					<TR>
						<TD style="WIDTH: 138px; HEIGHT: 6px">Holding Date</TD>
						<TD style="HEIGHT: 6px">
							<P align="left"><INPUT class="InputText" id="txtHoldingDate" style="HEIGHT: 20px" type="text" maxLength="10"
									size="12" value="dd/mm/yyyy" name="txtHoldingDate" runat="server">&nbsp;&nbsp; 
								Holding Limit&nbsp;<INPUT class="InputText" id="txtHoldingLimit" style="HEIGHT: 20px" type="text" maxLength="16"
									size="16" name="txtHoldingLimit" runat="server"> &nbsp;&nbsp;&nbsp;&nbsp;</P>
						</TD>
					<TR>
						<TD>Client&nbsp;ID From</TD>
						<TD style="HEIGHT: 28px"><INPUT class="inputText" id="txtFromClientId" style="WIDTH: 87px; HEIGHT: 20px" type="text"
								maxLength="8" onchange="CopyTo(this.value,'txtToClientId')" size="9" name="txtFromClientId" runat="server">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 
							&nbsp;&nbsp;&nbsp; &nbsp;To&nbsp;&nbsp;<INPUT class="inputText" id="txtToClientId" style="WIDTH: 85px; HEIGHT: 20px" type="text"
								maxLength="8" size="8" name="txtToClientId" runat="server"></TD>
					</TR>
					<TR>
						<TD style="WIDTH: 81px; HEIGHT: 28px">Top Records Count</TD>
						<TD style="HEIGHT: 28px"><INPUT class="inputText" id="txtTopRecordsCnt" style="WIDTH: 88px; HEIGHT: 20px" type="text"
								maxLength="6" size="9" name="txtTopRecordsCnt" runat="server">&nbsp; 
							Sort&nbsp; <INPUT id="optAscending" tabIndex="13" type="radio" CHECKED value="optAscending" name="RadioGroup"
								runat="server">&nbsp;Ascending <INPUT id="optDescending" tabIndex="13" type="radio" value="optDescending" name="RadioGroup"
								runat="server">&nbsp;Descending</TD>
					</TR>
					<TR>
						<TD style="WIDTH: 81px"></TD>
						<TD style="HEIGHT: 6px" colSpan="3"><INPUT id="chkShowTrading" type="checkbox" name="chkShowTrading" runat="server">&nbsp;Show&nbsp;Total&nbsp;DP 
							Valuation (Branch-wise)</TD>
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
								value="Y" name="hdnFormFeed" runat="server"><INPUT id="ExportType" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="PDF" name="ExportType" runat="server"><INPUT id="DisplayType" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								name="DisplayType" runat="server" value="VIEW">
							<asp:checkbox id="chkTextFile" runat="server" Width="68px" Text="Text File" Enabled="False"></asp:checkbox><asp:button id="cmdView" accessKey="V" runat="server" CssClass="inputbutton" Width="80px" Text="View Report"
								Height="20px"></asp:button>&nbsp;<INPUT class="inputButton" id="cmdConfig" style="WIDTH: 80px; HEIGHT: 20px" accessKey="F"
								onclick="configOnclick()" type="button" value="Configure" name="cmdConfig"> <INPUT class="inputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="C"
								onclick="cmdClear_Onclick()" type="button" value="Clear" name="cmdClear"></TD>
					</TR>
					<TR>
						<TD align="right" colSpan="3">&nbsp;</TD>
					</TR>
					<TR>
						<TD id="trNote" align="left" colSpan="3">Note :<br>
							<br>
							Holding data for in between dates will not be available.
							<br>
							The data will be available for.<br>
							a) 14 <SUP>th</SUP> day of month if it’s a working day otherwise its previous 
							working day.<br>
							b) As well for last working day of the month.<br>
							<SPAN id="SpanHoldingData" style="FONT-SIZE: 12px; CURSOR: hand; COLOR: #993333; FONT-FAMILY: Sans-Serif"
								onclick="openHoldingDataPage();" runat="server"><U>Holding Data Dates…</U></SPAN>
						</TD>
					</TR>
				</TABLE>
			</form>
		</DIV>
	</body>
</HTML>
