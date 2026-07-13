<%@ Page language="c#" Codebehind="FRM_RPT_INV_LostSlips.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.RPT_INV_LostSlips" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>LostSlips</title>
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
		<SCRIPT language="Javascript" src="scripts/tabsheet.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<script>
		
	function ClearFilter()
	{
	document.all("txtSearchClientId").value="";
	document.all("txtSearchSlipSeries").value="";
	document.all("txtSearchFromSlip").value="";
	document.all("txtSearchToSlip").value="";
	document.all("txtSearchRemarks").value="";
	document.all("txtSearchMarkedBy").value="";
	document.all("txtFromDate").value="dd/mm/yyyy";
	document.all("txtToDate").value="dd/mm/yyyy";
	document.all("chkText").checked=true;
	document.all("chkPunchedAtDpm").checked=false;
	document.all("lstSearchInstType").selectedIndex=0;
	document.all("lstStatus").selectedIndex=0;
	EnableDisable();
	}
	function cmdSearchClients_OnClick()
	{ 
		var oArg = new Object();
		oArg.AcctType = "All" ;
		var retVal; 
		retVal = window.showModalDialog("FrameBOClientHelpList.htm",oArg); 
		if(retVal != null)
		{
		//document.all("txtClientId").value=retVal.ClientId;
		document.all("txtClientId").value=retVal.ClientId.substring(8,16);
		document.all("txtClientDPID").value=retVal.ClientId.substring(0,8);

		}
	}
	
	function EnableDisable()
		{
		
			if(document.all("chkText").checked)
			{
			
				//document.all("chkTextFile").disabled =false;
				document.all("cmdConfig").disabled =false;
				document.all("chkCSVOutput").checked=false;
				document.all("chkText").checked=true;
			}
			else
			{
			
				document.all("chkText").checked=false;
				document.all("chkCSVOutput").checked=true;
				document.all("cmdConfig").disabled=true;
			}
		}
		
		function EnableTextFile()
		{
		
			//document.all("chkCSVOutput").checked=false;
			//document.all("cmdConfig").disabled=false;
			if(document.all("chkText").checked)
			{
			document.all("chkCSVOutput").checked=false;
			document.all("cmdConfig").disabled=false;
			}
			else
			{
			document.all("chkCSVOutput").checked=true;
			document.all("cmdConfig").disabled=true;
			}
		}
		
		function EnableCSVFile()
		{
			//alert(12);
			//document.all("chkTextFile").checked=false;
			//document.all("cmdConfig").disabled=true;
			if(document.all("chkCSVOutput").checked)
			{
			document.all("chkText").checked=false;
			document.all("cmdConfig").disabled=true;
			}
			else
			{
			document.all("chkText").checked=true;
			document.all("cmdConfig").disabled=false;
			}
		}
		
	function addhandlers(f)
	{
      try{document.all("ddlInstType").focus();} 
	  catch(e){}
	   
      for(var i = 0; i < f.length; i++){
         var e = f[i];      
	       if (e.name == "txtSearchRemarks" ||
				e.name == "txtSeries" ||e.name == "txtSearchMarkedBy")
			{        
				e.onkeypress = new Function ("eventHandler('STRING')") ;	
			}    
			else if (e.name == "txtToSlipNo" ||
					 e.name == "txtFromSlipNo" ||
					 e.name == "txtSearchFromSlip" ||
					 e.name == "txtSearchToSlip"
					 )
			{        
				e.onkeypress = new Function ("eventHandler('NUMBER')");
			}
			else if (e.name == "txtClientId" )
			{        
				e.onkeypress = new Function ("eventHandler('NUMBER_FILTER')") ;	
			}
			else if (e.name == "txtSearchSlipSeries" )
			{        
				e.onkeypress = new Function ("eventHandler('FILTER')") ;	
			}    
			else if (e.name == "txtFromDate" ||
					e.name == "txtToDate")
		{        
			e.onkeydown = new Function("date_onkeydown();");			
		}         
		}  
		 return true ;
	}
	
	function cmdToggleFilter_Onclick(flag)
	{
		document.all("hdnFilterFlag").value =flag;
		if(flag == "-")
		{
			document.all("tblFilter").style.display="none"
			document.all("cmdToggleFilter").value = "+";
		}
		else
		{
			document.all("tblFilter").style.display="inline"
			document.all("cmdToggleFilter").value = "-";
		}
	}
	
	
	function ValidateEntry()
	{
	 var sErrors="";
	
		if(trim(document.all("txtFromSlipNo").value)=="")
	 		// sErrors =  sErrors + "\nMissing From Slip No";
		
		if(trim(document.all("txtToSlipNo").value)=="")
	 		// sErrors =  sErrors + "\nMissing To Slip No";
	 	
		var FromSlip =  document.all("txtFromSlipNo").value;
		var ToSlip =  document.all("txtToSlipNo").value;		
			

		
		if(FromSlip * 1 > ToSlip * 1)
		{	
		sErrors =  sErrors + "\nFrom slip no can't be greater than To slip no";
		}
		if(sErrors == "")
		{
			return true;
		}
		else
		{
			alert(sErrors);
			return false;
		}
	}
	
	function configOnclick()
		{
			var oArg = new Object();
			var oArgType= new Object();	
				
			if(document.all("chkText").checked)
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
	  
	  function ValidateForm()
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
			var DateDiff;
			DateDiff = getDateDiff(FromDate, ToDate);
			if (DateDiff > 90) {
			    sError = sError + "Date difference can not be greater than 90 days \n";
			}
		}
				 								  
		var FromSlip =  document.all("txtSearchFromSlip").value;
		var ToSlip   =  document.all("txtSearchToSlip").value;		
		
		if(ToSlip != "")
		{
			if(FromSlip == "")
				sError =  sError + "Missing From Slip no\n";
		}
		
		if(FromSlip * 1 > ToSlip * 1)
		{	
			sError =  sError + "From slip no can't be greater than To slip no \n";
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
			
			var businessDate = window.parent.parent.frames("Header").document.all('lblcdslBusinessDate').innerText;
			if(document.all("txtFromDate").value == "dd/mm/yyyy")
			{
				document.all("txtFromDate").value =  businessDate;
				document.all("txtToDate").value= businessDate;
			}
			
			EnableDisable();
		}
			
		</script>
	</HEAD>
	<body language="javascript" onload="InitializeMenuArea();addhandlers(document.all);body_onload()">
		<DIV style="Z-INDEX: 1; POSITION: absolute; WIDTH: 100%; VISIBILITY: visible; TOP: 10px; LEFT: 50px">
			<form id="LostSlips" method="post" runat="server">
				<table style="WIDTH: 100%; HEIGHT: 27px">
					<TR>
						<TD align="left"><STRONG>
								<asp:label id="lblTitle" runat="server" Width="413px" CssClass="pageTitle"> Block Slips Report</asp:label></STRONG></TD>
					</TR>
					<TR>
						<TD align="left"><asp:label id="lblMessage" runat="server" Width="100%" ForeColor="Red"></asp:label></TD>
					</TR>
					<tr id="tblFilter">
						<td>
							<table style="BORDER-BOTTOM: lightsteelblue 1px solid; BORDER-LEFT: lightsteelblue 1px solid; BORDER-TOP: lightsteelblue 1px solid; BORDER-RIGHT: lightsteelblue 1px solid"
								border="0">
								<TR>
									<TD style="HEIGHT: 22px">Instrunction</TD>
									<TD style="WIDTH: 104px; HEIGHT: 22px"><SELECT id="lstSearchInstType" name="lstSearchInstType" runat="server"></SELECT></TD>
									<TD style="HEIGHT: 22px">Slip Series</TD>
									<TD style="HEIGHT: 22px"><INPUT class="inputtext" id="txtSearchSlipSeries" style="WIDTH: 60px; HEIGHT: 20px" maxLength="8"
											size="7" name="txtFromSlipNo" runat="server">&nbsp;From <INPUT class="inputtext" id="txtSearchFromSlip" style="WIDTH: 100px; HEIGHT: 20px" onchange="CopyTo(this.value,'txtSearchToSlip');"
											maxLength="16" size="14" name="Text1" runat="server">&nbsp;To <INPUT class="inputtext" id="txtSearchToSlip" style="WIDTH: 100px; HEIGHT: 20px" maxLength="16"
											size="14" name="Text1" runat="server"></TD>
								</TR>
								<TR>
									<TD style="HEIGHT: 23px">Remarks</TD>
									<TD colSpan="3" style="HEIGHT: 23px"><INPUT class="inputtext" id="txtSearchRemarks" style="WIDTH: 326px; HEIGHT: 20px" maxLength="20"
											size="49" name="Text1" runat="server">&nbsp;<INPUT id="chkPunchedAtDpm" tabIndex="0" type="checkbox" name="chkPunchedAtDpm" runat="server"
											Width="68">&nbsp;Punched At CDAS</TD>
								</TR>
								<TR>
									<TD>Marked By</TD>
									<TD style="WIDTH: 104px"><INPUT class="inputtext" id="txtSearchMarkedBy" style="WIDTH: 100px; HEIGHT: 20px" maxLength="20"
											size="14" name="Text1" runat="server"></TD>
									<TD>From Date</TD>
									<TD align="left"><INPUT class="inputText" id="txtFromDate" style="WIDTH: 86px; HEIGHT: 20px" maxLength="10"
											value="dd/mm/yyyy" name="txtFromDate" runat="server">&nbsp;To <INPUT class="inputText" id="txtToDate" style="WIDTH: 86px; HEIGHT: 20px" maxLength="10"
											value="dd/mm/yyyy" name="Text1" runat="server">&nbsp;<INPUT class="inputtext" id="txtSearchClientId" style="WIDTH: 56px; DISPLAY: none; HEIGHT: 20px"
											maxLength="20" size="4" name="Text1" runat="server"></TD>
								</TR>
								<TR>
									<TD>Status</TD>
									<TD style="WIDTH: 104px"><SELECT id="lstStatus" style="WIDTH: 104px" name="lstStatus" runat="server">
											<OPTION value="All" selected>All</OPTION>
											<OPTION value="1">Captured</OPTION>
											<OPTION value="2">Released</OPTION>
										</SELECT></TD>
									<TD></TD>
									<TD align="right">
									</TD>
								</TR>
								<TR>
									<TD>DPM Export Status</TD>
									<TD style="WIDTH: 104px">
										<SELECT style="Z-INDEX: 0; WIDTH: 145px" id="ddlStatus" name="ddlStatus" runat="server">
											<OPTION selected value="0">All</OPTION>
											<OPTION value="1002">Not Exported to DPM</OPTION>
											<OPTION value="1004">Exported to DPM</OPTION>
											<OPTION value="1007">Captured at DPM</OPTION>
											<OPTION value="1006">Rejected at DPM</OPTION>
										</SELECT>
									</TD>

									<td>&nbsp;</td>
									<td>&nbsp;</td>
								</TR>
                                	<TR>
									<td>DIS Cancellation Reason</td>
									<td colspan="3"><asp:DropDownList ID="ddlDISCacellation"  Runat="server" Height="16px" Width="250px"></asp:DropDownList></td>
								</TR>
							</table>
							<INPUT id="hdnSessionUserId" style="WIDTH: 16px; HEIGHT: 20px" type="hidden" size="1" name="Hidden1"
								runat="server"><INPUT id="hdnBottomMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnBottomMargin" runat="server"><INPUT id="hdnRightMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnRightMargin" runat="server"><INPUT id="hdnFormFeed" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="N" name="hdnFormFeed" runat="server"><INPUT id="hdnPrintedStny" style="WIDTH: 18px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="N" name="hdnPrintedStny" runat="server"><INPUT id="hdnLinesPerPage" style="WIDTH: 19px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="70" name="hdnLinesPerPage" runat="server"><INPUT id="hdnCharsPerRow" style="WIDTH: 18px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="80" name="hdnCharsPerRow" runat="server"><INPUT id="hdnLeftMargin" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnLeftMargin" runat="server"><INPUT id="hdnTopMargin" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="2" name="hdnTopMargin" runat="server"><INPUT id="ExportType" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="PDF" name="ExportType" runat="server"><INPUT id="DisplayType" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="VIEW" name="DisplayType" runat="server">
						</td>
					</tr>
					<TR id="rowViewLostSlipDetails" runat="server">
						<TD align="left">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<INPUT id="chkText" onclick="EnableTextFile();" type="checkbox" CHECKED name="chkText"
								runat="server">&nbsp;Text File<INPUT id="chkCSVOutput" onclick="EnableCSVFile();" type="checkbox" name="chkCSVOutput"
								runat="server">&nbsp;CSV File&nbsp;<INPUT class="inputbutton" id="cmdView" style="WIDTH: 80px; HEIGHT: 20px" accessKey="V"
								type="submit" onclick="return ValidateForm();" value="View Report" name="cmdView" runat="server">&nbsp;<INPUT class="inputButton" id="cmdConfig" style="WIDTH: 80px; HEIGHT: 20px" accessKey="f"
								onclick="configOnclick();" type="button" value="Configure" name="cmdConfig">&nbsp;
							<INPUT class="inputbutton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="c"
								onclick="ClearFilter()" type="button" value="Clear" name="cmdClear">&nbsp;&nbsp;
						</TD>
					</TR>
				</table>
			</form>
		</DIV>
	</body>
</HTML>
