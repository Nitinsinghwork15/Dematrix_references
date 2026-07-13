<%@ Page language="c#" Codebehind="FRM_RPT_LEDGERSTAHISTORY.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.Reports.FRM_RPT_LEDGERSTAHISTORY" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>InwardSlips</title>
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
		
	function configOnclick() 
		{
			var oArg = new Object();		 								
				oArg.topMargin = document.all("hdnTopMargin").value 
				oArg.leftMargin = document.all("hdnLeftMargin").value  
				oArg.colPerLine = document.all("hdnCharsPerRow").value 
				oArg.linesPerPage = document.all("hdnLinesPerPage").value  
				oArg.printedStationary = document.all("hdnPrintedStny").value ;
				oArg.bottomMargin = document.all("hdnBottomMargin").value ;				
				oArg.RightMargin = document.all("hdnRightMargin").value ;
				oArg.formFeed = document.all("hdnFormFeed").value  ;	
				oArg.DisplayType= document.all("DisplayType").value;								
				
				oArg.colPerLineMax = 110; 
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
				//SetReportConfig(oArg);
				if(oRetValue!=null)
				{
					document.all("DisplayType").value=oRetValue.DisplayType ;
					document.all("hdnPrintedStny").value  = oRetValue.printedStationary ; 
				}
			
		}

	function cmdSearchLocations_onclick() 
	{
		var sUserId;
		var retVal;
		retVal = window.showModalDialog("../FrameBranchHelpList.htm"); 
		if(retVal == null)
		return;
		if(retVal != null)
		{	
		document.all("txtLocation").value=retVal.BranchCode; 
		}

    }
   	

	
	function cmdFromClient_Click()
	{ 
		var retVal; 
		retVal = window.showModalDialog("../FrameBOClientHelpList.htm"); 
		
		if (retVal != null)
		{
			document.all("txtClientIDFrom").value=retVal.ClientId.substring(8,16);
		}
		
	}
	
	function cmdToClient_Click()
	{ 
		var retVal; 
		retVal = window.showModalDialog("../FrameBOClientHelpList.htm"); 
		if (retVal != null)
		{
			document.all("txtClientIDTo").value=retVal.ClientId.substring(8,16);
		}
		
	}
	

	function body_onload()
	{
		 var CdslDpId = window.parent.parent.frames("Header").document.all('lblCDSLDpId').innerText;
		 document.all("txtFromDpId").value = CdslDpId;
		 document.all("txtToDpId").value = CdslDpId;
	}
	
	function cmdClear_Click()
	{
		document.all("txtClientIDFrom").value="";
		document.all("txtClientIDTo").value="";
		document.all("txtFromDate").value="dd/mm/yyyy";
		document.all("txtToDate").value="dd/mm/yyyy";
		document.all("txtLocation").value="";
	}
	
	
	function submitMe()
	{
	
		var FClient_id;
		var TClient_id;
		var sError="";
	 
	 	var FromDate = document.all("txtFromDate").value;
		var ToDate = document.all("txtToDate").value;

		if(FromDate=="dd/mm/yyyy" && ToDate == "dd/mm/yyyy")
		{
			sError = sError +"Enter Search Dates";
		}
		if(!ValidateDate(FromDate))
		{
			sError = sError +"Invalid Search Filter From Date";
		}
		
		if(!ValidateDate(ToDate))
		{
			sError = sError +" Invalid Search Filter To Date";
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
			
		
		FClient_id=document.all("txtClientIDFrom").value
		TClient_id=document.all("txtClientIDTo").value
	 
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
		for(var i = 0; i < f.length; i++)
		{
			var e = f[i];      
			
				if ( e.name == "txtClientIDFrom"  
					|| e.name == "txtClientIDTo" 
					|| e.name == "txtLocation" )
			{        
				e.onkeypress = new Function ("eventHandler('NUMBER','')") ;		
			}
			else if (e.name == "txtFromDate" || e.name == "txtToDate") 
			{   
				e.onkeydown = new Function("date_onkeydown();");
			}  
		}	      
			return true ; 
	}

	// body_onload(); addhandlers(document.all);
		</script>
	</HEAD>
	<body onload="addhandlers(document.all);body_onload();">
		<DIV style="Z-INDEX: 1; LEFT: 40px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 10px">
			<form id="InwardSlips" method="post" runat="server">
				<TABLE id="Table2" style="WIDTH: 100%" cellSpacing="0" cellPadding="0" align="center" border="0">
					<TR>
						<td><asp:label id="Label1" runat="server" Width="413px" Font-Bold="True" Font-Size="X-Small" CssClass="pageTitle">  View  Ledger Statement History</asp:label>
							<TABLE style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; WIDTH: 100%; BORDER-BOTTOM: 1px solid"
								borderColor="black">
								<TR>
									<TD>
										<TABLE id="Table3" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; WIDTH: 86.89%; BORDER-BOTTOM: 1px solid; HEIGHT: 147px"
											cellSpacing="0" cellPadding="0" border="1">
											<TR>
												<TD style="WIDTH: 63px; HEIGHT: 15px" colSpan="4"><asp:label id="lblMessage" runat="server" Width="480px" CssClass="LabelError"></asp:label></TD>
											</TR>
											<TR>
												<TD style="WIDTH: 63px; HEIGHT: 15px">Client Id</TD>
												<TD style="WIDTH: 347px; HEIGHT: 15px"><INPUT class="inputText" id="txtFromDpId" style="WIDTH: 62px; HEIGHT: 20px" readOnly type="text"
														maxLength="8" size="5" name="txtFromDpId" runat="server">&nbsp;<INPUT class="InputText" id="txtClientIDFrom" onblur="addZerosToLeft(this); CopyTo(this.value,'txtClientIDTo')"
														style="WIDTH: 65px; HEIGHT: 20px" type="text" maxLength="8" size="5" name="txtClientIDFrom" runat="server">&nbsp;<BUTTON class="InputButton" id="cmdFromClient" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdFromClient_Click();"
														tabIndex="5" name="cmdFromClient" type="button" value="Save">...</BUTTON>&nbsp;To&nbsp;
													<INPUT class="inputText" id="txtToDpId" style="WIDTH: 62px; HEIGHT: 20px" readOnly type="text"
														maxLength="8" size="5" name="txtToDpId" runat="server">&nbsp; <INPUT class="InputText" id="txtClientIDTo" style="WIDTH: 65px; HEIGHT: 20px" type="text"
														maxLength="8" size="4" name="txtClientIDTo" runat="server">&nbsp;<BUTTON class="InputButton" id="cmdToClient" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdToClient_Click();"
														tabIndex="5" name="cmdToClient" type="button" value="Save">...</BUTTON></TD>
												<TD style="WIDTH: 81px; HEIGHT: 15px" colSpan="2"></TD>
											</TR>
											<TR>
												<TD style="WIDTH: 63px; HEIGHT: 4px">Date From</TD>
												<td style="WIDTH: 347px; HEIGHT: 4px"><INPUT class="inputtext" id="txtFromDate" style="WIDTH: 78px; HEIGHT: 20px" type="text"
														maxLength="10" size="7" value="dd/mm/yyyy" name="txtFromDate" runat="server">
													&nbsp;&nbsp; To <INPUT class="inputtext" id="txtToDate" style="WIDTH: 77px; HEIGHT: 20px" type="text" maxLength="10"
														size="7" value="dd/mm/yyyy" name="txtToDate" runat="server"></td>
												<TD style="WIDTH: 81px; HEIGHT: 4px" colSpan="2"></TD>
											</TR>
											<TR>
												<TD style="WIDTH: 63px; HEIGHT: 1px">Branch
												</TD>
												<TD style="WIDTH: 347px; HEIGHT: 1px"><INPUT class="inputtext" id="txtLocation" style="WIDTH: 110px; HEIGHT: 20px" type="text"
														maxLength="6" size="13" name="txtLocation" runat="server">&nbsp;<INPUT class="inputbutton" id="cmdSearchLocations" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchLocations_onclick()"
														type="button" value="..." name="cmdSearchLocations"></TD>
												<TD style="WIDTH: 81px; HEIGHT: 1px" colSpan="2"><SPAN id="Valuation"></SPAN></TD>
											</TR>
											<TR>
												<td style="WIDTH: 63px; HEIGHT: 16px"><INPUT id="DisplayType" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
														value="VIEW" name="DisplayType" runat="server"></td>
												<TD style="HEIGHT: 16px" align="right" colSpan="3"><INPUT id="chkReport" disabled type="checkbox" CHECKED name="chkReport" runat="server">Text 
													Report
													<asp:button id="CmdViewReport" accessKey="E" runat="server" Width="80px" CssClass="InputButton"
														Text="View Report" Height="20px"></asp:button>&nbsp;<INPUT class="inputButton" id="cmdConfig" style="WIDTH: 80px; HEIGHT: 20px" accessKey="F"
														onclick="configOnclick()" type="button" value="Configure" name="cmdConfig">&nbsp;<INPUT class="InputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="C"
														onclick="cmdClear_Click()" type="button" value="Clear" name="cmdClear"></TD>
											</TR>
											<TR>
												<TD style="WIDTH: 244px; HEIGHT: 20px" align="right" colSpan="4"><INPUT id="hdnTopMargin" style="WIDTH: 23px; HEIGHT: 19px" type="hidden" maxLength="2"
														size="1" value="0" name="hdnTopMargin" runat="server"> <INPUT id="hdnLeftMargin" style="WIDTH: 21px; HEIGHT: 19px" type="hidden" maxLength="2"
														size="1" value="0" name="hdnLeftMargin" runat="server"> <INPUT id="hdnCharsPerRow" style="WIDTH: 25px; HEIGHT: 19px" type="hidden" maxLength="2"
														size="1" value="85" name="hdnCharsPerRow" runat="server"> <INPUT id="hdnLinesPerPage" style="WIDTH: 27px; HEIGHT: 19px" type="hidden" maxLength="2"
														size="1" value="70" name="hdnLinesPerPage" runat="server"> <INPUT id="hdnPrintedStny" style="WIDTH: 22px; HEIGHT: 19px" type="hidden" maxLength="2"
														size="1" value="Y" name="hdnPrintedStny" runat="server"> <INPUT id="hdnSessionUserId" type="hidden" size="1" name="Hidden1" runat="server">
													<INPUT id="hdnBottomMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
														size="1" value="0" name="hdnBottomMargin" runat="server"> <INPUT id="hdnRightMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
														size="1" value="0" name="hdnRightMargin" runat="server"> <INPUT id="hdnFormFeed" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
														value="Y" name="hdnFormFeed" runat="server"></TD>
											</TR>
											<TR>
												<TD align="right" colSpan="4"></TD>
											</TR>
										</TABLE>
									</TD>
								</TR>
							</TABLE>
						</td>
					</TR>
				</TABLE>
			</form>
		</DIV>
	</body>
</HTML>
