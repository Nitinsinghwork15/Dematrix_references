<%@ Page language="c#" Codebehind="FRM_ValuationAboveLimit.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.FRM_ValuationAboveLimit" %>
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
		<SCRIPT language="Javascript" src="../cdsl/scripts/util.js"></SCRIPT>
		<script language="javascript">
		function configOnclick() 
  		{
			var oArg = new Object();		
			// default values  								
				oArg.topMargin   = document.all("hdnTopMargin").value ;
				oArg.leftMargin  = document.all("hdnLeftMargin").value  ;
				oArg.colPerLine  = document.all("hdnCharsPerRow").value ;
				oArg.linesPerPage= document.all("hdnLinesPerPage").value  ;																												
				oArg.bottomMargin = document.all("hdnBottomMargin").value ;				
				oArg.RightMargin = document.all("hdnRightMargin").value ;
				oArg.formFeed = document.all("hdnFormFeed").value  ;								
				oArg.printedStationary = document.all("hdnPrintedStny").value ;						
				oArg.DisplayType= document.all("DisplayType").value;	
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
				document.all("DisplayType").value=oRetValue.DisplayType ;
		}
		function cmdClear_Onclick()
		{
			document.all("txtBranch").value="";
			document.all("txtHoldingDate").value="dd/mm/yyyy";			
			document.all("txtFromClientId").value="";
			document.all("txtToClientId").value="";
			document.all("txtTopRecordsCnt").value="";
			document.all("optAscending").checked=true;
			document.all("txtHoldingLimit").value="";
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
				document.all("txtFromClientId").value=retVal.ClientId.substring(8,16);
			else if (retVal != null && Dest == "TO")
				document.all("txtToClientId").value=retVal.ClientId.substring(8,16);
			return;
		}
		
		function submitMe()
		{
			var retVal = false;
			
			var sFromClient = document.all("txtFromClientId").value;
			var sToClient = document.all("txtToClientId").value;
			var sDateInput;
			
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
			
			if(sToClient=="")
				sToClient=sFromClient;
			var isTransORHold="HOLD";
			var sValueCSV=document.all('txtHoldingDate').value +","+ document.all('txtHoldingDate').value +","+ sFromClient +","+ sToClient +","+isTransORHold;
			if(!GET_DECRIPTION_FOR_CODE('','HOLDINGRECO',sValueCSV,''))
			{
				return false;
			}	
				
		
			retVal = true;
			return(retVal);		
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
		 e.name == "txtToClientId" ||  e.name == "txtTopRecordsCnt" ||  e.name == "txtHoldingLimit")
			{        
				e.onkeypress = new Function ("eventHandler('NUMBER')") ;
			}    
		}  
		 return true ;
	}
		
		function Body_OnLoad()
		{
			var CdslDpId = window.parent.parent.frames("Header").document.all('lblCDSLDpId').innerText;
			document.all("txtFromClientDPID").value = CdslDpId;
			document.all("txtToClientDPID").value = CdslDpId;
			document.all("hdnFromDPID").value = CdslDpId;
			document.all("hdnToDPID").value = CdslDpId;
			chkShowTrading_Changed();
		}
		
		function chkShowTrading_Changed()
		{
			if(document.all("chkShowTrading").checked==true)
			{
				document.all("txtFromClientId").value="";
				document.all("txtToClientId").value="";			
				document.all("txtFromClientId").readOnly=true;
				document.all("txtToClientId").readOnly=true;
				document.all("cmdFromSearchClient").disabled=true;
				document.all("cmdToSearchClient").disabled=true;
			}
			else
			{
				document.all("txtFromClientId").value="";
				document.all("txtToClientId").value	="";
				document.all("txtFromClientId").readOnly=false;
				document.all("txtToClientId").readOnly=false;
				document.all("cmdToSearchClient").disabled=false;
				document.all("cmdFromSearchClient").disabled=false;
			}
			
		}
		
		
		</script>
	</HEAD>
	<body language="javascript" onload="InitializeMenuArea();Body_OnLoad();addhandlers(document.all)">
		<DIV style="LEFT: 50px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 5px; HEIGHT: 207px">
			<form id="FRM_RPT_FA_AgingAnalyasis" method="post" runat="server">
				<table>
					<TR>
						<TD><asp:label id="lblTitle" runat="server" BackColor="Transparent" Width="264px" CssClass="pagetitle"> Client Valuation Above Limit</asp:label></TD>
					</TR>
					<TR>
						<TD><asp:label id="lblMessage" runat="server" Width="264px" CssClass="LabelError"></asp:label></TD>
					</TR>
				</table>
				<TABLE id="Table1" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; WIDTH: 560px; BORDER-BOTTOM: 1px solid; HEIGHT: 161px"
					cellSpacing="0" cellPadding="1" border="0">
					<TR>
						<TD style="WIDTH: 89px; HEIGHT: 9px">Branch</TD>
						<TD style="HEIGHT: 9px"><INPUT class="inputText" id="txtBranch" style="WIDTH: 110px; HEIGHT: 20px" type="text"
								maxLength="6" size="6" name="txtBranch" runat="server">&nbsp;<INPUT class="inputbutton" id="cmdSearchBranchCode" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdBranchSearch_onClick();"
								type="button" value="..." name="cmdSearchBranchCode"></TD>
					</TR>
					<TR>
						<TD style="WIDTH: 89px; HEIGHT: 6px">Holding Date</TD>
						<TD style="HEIGHT: 6px">
							<P align="left"><INPUT class="InputText" id="txtHoldingDate" style="HEIGHT: 20px" type="text" maxLength="10"
									size="12" value="dd/mm/yyyy" name="txtHoldingDate" runat="server">&nbsp;&nbsp; 
								Holding Limit&nbsp;<INPUT class="InputText" id="txtHoldingLimit" style="HEIGHT: 20px" type="text" maxLength="16"
									size="16" name="txtHoldingLimit" runat="server"> &nbsp;&nbsp;&nbsp;&nbsp;</P>
						</TD>
					<TR>
						<TD style="WIDTH: 89px; HEIGHT: 6px">Client id From</TD>
						<TD style="HEIGHT: 6px"><INPUT class="inputtext" id="txtFromClientDPID" style="WIDTH: 63px; HEIGHT: 20px" disabled
								readOnly type="text" maxLength="16" size="5" name="txtFromDPID" runat="server">&nbsp;<INPUT class="inputText" id="txtFromClientId" style="WIDTH: 87px; HEIGHT: 20px" type="text"
								maxLength="8" onchange="addZerosToLeft(this);CopyTo(this.value,'txtToClientId');" size="9" name="txtFromClientId" runat="server">&nbsp;<INPUT class="InputButton" id="cmdFromSearchClient" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchClient_OnClick('FROM');"
								type="button" value="..." name="cmdFromSearchClient">&nbsp;To&nbsp;<INPUT class="inputtext" id="txtToClientDPID" style="WIDTH: 62px; HEIGHT: 20px" disabled
								readOnly type="text" maxLength="16" size="5" name="txtToClientDPID" runat="server">
							<INPUT class="inputText" id="txtToClientId" onchange="addZerosToLeft(this);" style="WIDTH: 85px; HEIGHT: 20px"
								type="text" maxLength="8" size="8" name="txtToClientId" runat="server">&nbsp;<INPUT class="InputButton" id="cmdToSearchClient" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchClient_OnClick('TO');"
								type="button" value="..." name="cmdToSearchClient"></TD>
					</TR>
					<TR>
						<TD style="WIDTH: 89px; HEIGHT: 6px">Top Records Count</TD>
						<TD style="HEIGHT: 6px"><INPUT class="inputText" id="txtTopRecordsCnt" style="WIDTH: 88px; HEIGHT: 20px" type="text"
								maxLength="6" size="9" name="txtTopRecordsCnt" runat="server">&nbsp;Sort <INPUT id="optAscending" tabIndex="13" type="radio" CHECKED value="optAscending" name="RadioGroup"
								runat="server">&nbsp;Ascending <INPUT id="optDescending" tabIndex="13" type="radio" value="optDescending" name="RadioGroup"
								runat="server">&nbsp;Descending</TD>
					</TR>
					<TR>
						<TD style="WIDTH: 89px"></TD>
						<TD style="HEIGHT: 6px" colSpan="3"><INPUT id="chkShowTrading" type="checkbox" name="chkShowTrading" onclick="chkShowTrading_Changed();"
								runat="server">&nbsp;Show&nbsp;Total&nbsp;DP Valuation (Branchwise)</TD>
					</TR>
					<TR>
						<TD align="right" colSpan="2"><INPUT id="hdnToDPID" style="WIDTH: 23px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="0" name="hdnToDPID" runat="server"><INPUT id="hdnFromDPID" style="WIDTH: 23px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="0" name="hdnFromDPID" runat="server"><INPUT id="hdnLeftMargin" style="WIDTH: 14px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnLeftMargin" runat="server"> <INPUT id="hdnLinesPerPage" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="75" name="hdnLinesPerPage" runat="server"> <INPUT id="hdnPrintedStny" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="N" name="hdnPrintedStny" runat="server"><INPUT id="DisplayType" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="VIEW" name="DisplayType" runat="server"> <INPUT id="hdnCharsPerRow" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="90" name="hdnCharsPerRow" runat="server"> <INPUT id="hdnTopMargin" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="2" name="hdnTopMargin" runat="server"> <INPUT id="hdnBottomMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnBottomMargin" runat="server"> <INPUT id="hdnRightMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnRightMargin" runat="server"> <INPUT id="hdnFormFeed" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="Y" name="hdnFormFeed" runat="server"><INPUT id="ExportType" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="PDF" name="ExportType" runat="server">
							<asp:checkbox id="chkTextFile" runat="server" Width="68px" Enabled="False" Text="Text File"></asp:checkbox>&nbsp;
							<INPUT class="inputbutton" id="CmdViewReport" style="WIDTH: 80px; HEIGHT: 20px" onclick="return submitMe();"
								type="submit" value="View Report" name="CmdViewReport" runat="server" accessKey="v">&nbsp;<INPUT class="inputButton" id="cmdConfig" style="WIDTH: 80px; HEIGHT: 20px" accessKey="F"
								onclick="configOnclick()" type="button" value="Configure" name="cmdConfig"> <INPUT class="inputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="C"
								onclick="cmdClear_Onclick()" type="button" value="Clear" name="cmdClear"></TD>
					</TR>
				</TABLE>
			</form>
		</DIV>
	</body>
</HTML>
