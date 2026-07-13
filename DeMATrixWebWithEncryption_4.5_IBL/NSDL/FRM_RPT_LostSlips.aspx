<%@ Page language="c#" Codebehind="FRM_RPT_LostSlips.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.RPT_LostSlips" %>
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
	document.all("lstStatus").selectedIndex = 0;
	document.all("lstSearchInstType").selectedIndex = 0;
	document.all("chkText").checked=true;
	document.all("chkPunchedAtDpm").checked=false;
	EnableDisable();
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
							  								
				var oRetValue = window.showModalDialog("../core/POP_RPT_Config.aspx",oArg,"dialogWidth:400px;dialogHeight:300px");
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
	
	function addhandlers(f)
	{
      try{document.all("ddlInstType").focus();} 
	  catch(e){}
	  
       
      for(var i = 0; i < f.length; i++){
         var e = f[i];      
	       if (e.name == "txtRemarks" ||
				e.name == "txtSeries" ||e.name == "txtSearchRemarks" ||e.name == "txtSearchMarkedBy"   )
			{        
				e.onkeypress = new Function ("eventHandler('STRING')") ;	
			}    
			else if (e.name == "txtToSlipNo" ||
					 e.name == "txtFromSlipNo" ||
					 e.name == "txtSearchFromSlip" ||
					 e.name == "txtSearchToSlip" ||
					 e.name == "txtClientId"||
					 e.name == "txtSearchClientId"
					 )
			{        
				e.onkeypress = new Function ("eventHandler('NUMBER')");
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
	
	function body_onload()
		{
			
			var businessdate = window.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;
			if(document.all("txtFromDate").value == "dd/mm/yyyy")
			{
			 document.all("txtFromDate").value =  businessdate ;
			 document.all("txtToDate").value= businessdate;
			}
		
			var txtRecievedOnFrom = document.all("txtFromDate").value;
			var txtRecievedOnTo = document.all("txtToDate").value
			EnableDisable();
			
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
		
	 function ValidateForm()
	  {
		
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
	  
	function ValidateEntry()
	{
	 var sErrors="";
	
		if(trim(document.all("txtFromSlipNo").value)=="")
	 		 sErrors =  sErrors + "\nMissing From Slip No";
		
		if(trim(document.all("txtToSlipNo").value)=="")
	 		 sErrors =  sErrors + "\nMissing To Slip No";
	 	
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
		</script>
	</HEAD>
	<body language="javascript" onload="InitializeMenuArea();body_onload();addhandlers(document.all)">
		<DIV style="Z-INDEX: 1; POSITION: absolute; WIDTH: 100%; VISIBILITY: visible; TOP: 10px; LEFT: 50px">
			<form id="LostSlips" method="post" runat="server">
				<table style="WIDTH: 100%; HEIGHT: 27px">
					<TR>
						<TD align="left"><STRONG><asp:label id="lblTitle" runat="server" Font-Bold="True" CssClass="pagetitle" Font-Size="X-Small"
									Width="413px">Blocked Slip Books</asp:label><INPUT id="hdnOprMode" style="WIDTH: 21px; HEIGHT: 19px" type="hidden" size="1" runat="server"><INPUT id="hdnUserId" style="WIDTH: 8px; HEIGHT: 19px" type="hidden" size="1" name="hdnUserId"
									runat="server"></STRONG></TD>
					</TR>
					<TR>
						<TD align="left"><asp:label id="lblMessage" runat="server" Width="100%" ForeColor="Red"></asp:label></TD>
					</TR>
					<tr id="tblFilter">
						<td>
							<table style="BORDER-BOTTOM: lightsteelblue 1px solid; BORDER-LEFT: lightsteelblue 1px solid; WIDTH: 95%; BORDER-TOP: lightsteelblue 1px solid; BORDER-RIGHT: lightsteelblue 1px solid"
								width="95%" border="0">
								<TR>
									<TD style="HEIGHT: 22px">Instruction</TD>
									<TD style="HEIGHT: 22px"><SELECT id="lstSearchInstType" name="lstSearchInstType" runat="server" style="WIDTH: 175px"></SELECT></TD>
									<TD style="HEIGHT: 22px">Slip Series</TD>
									<TD style="HEIGHT: 22px"><INPUT class="inputtext" id="txtSearchSlipSeries" style="WIDTH: 60px; HEIGHT: 20px" maxLength="8"
											size="7" name="txtFromSlipNo" runat="server">&nbsp;From <INPUT class="inputtext" id="txtSearchFromSlip" style="WIDTH: 100px; HEIGHT: 20px" maxLength="16"
											size="14" name="Text1" onchange="CopyTo(this.value,'txtSearchToSlip');" runat="server">&nbsp;To
										<INPUT class="inputtext" id="txtSearchToSlip" style="WIDTH: 100px; HEIGHT: 20px" maxLength="16"
											size="14" name="Text1" runat="server"></TD>
								</TR>
								<TR>
									<TD style="HEIGHT: 24px">Client ID</TD>
									<TD style="HEIGHT: 24px"><INPUT class="inputtext" id="txtSearchClientId" style="WIDTH: 100px; HEIGHT: 20px" maxLength="8"
											size="14" name="Text1" runat="server"></TD>
									<TD style="HEIGHT: 24px">Remarks</TD>
									<TD style="HEIGHT: 24px" align="left"><INPUT class="inputtext" id="txtSearchRemarks" style="WIDTH: 319px; HEIGHT: 20px" maxLength="20"
											size="47" name="Text1" runat="server"></TD>
								</TR>
								<TR>
									<TD>Marked By</TD>
									<TD><INPUT class="inputtext" id="txtSearchMarkedBy" style="WIDTH: 100px; HEIGHT: 20px" maxLength="20"
											size="14" name="Text1" runat="server"></TD>
									<TD>Date From</TD>
									<TD align="left"><INPUT class="inputText" id="txtFromDate" style="WIDTH: 86px; HEIGHT: 20px" maxLength="10"
											value="dd/mm/yyyy" name="txtFromDate" runat="server">&nbsp;To <INPUT class="inputText" id="txtToDate" style="WIDTH: 86px; HEIGHT: 20px" maxLength="10"
											value="dd/mm/yyyy" name="Text1" runat="server"></TD>
								</TR>
								<TR>
									<TD style="HEIGHT: 23px">Status</TD>
									<TD style="HEIGHT: 23px"><SELECT id="lstStatus" style="WIDTH: 110px" name="lstStatus" runat="server">
											<OPTION value="0" selected>All</OPTION>
											<OPTION value="1">Captured</OPTION>
											<OPTION value="2">Authorized</OPTION>
										</SELECT></TD>
									<TD style="HEIGHT: 23px"></TD>
									<TD align="left" style="HEIGHT: 22px"><INPUT id="chkPunchedAtDpm" tabIndex="0" type="checkbox" name="chkPunchedAtDpm" runat="server"
											Width="68">&nbsp;Punched At DPM</TD>
								</TR>
								<TR>
									<TD style="HEIGHT: 23px">DPM Export Status</TD>
									<TD style="HEIGHT: 23px">
										<SELECT style="Z-INDEX: 0; WIDTH: 145px" id="ddlStatus" name="ddlStatus" runat="server">
											<option selected value="0">All</option>
											<option value="1002">Not Exported to DPM</option>
											<option value="1004">Exported to DPM</option>
											<option value="1007">Captured at DPM</option>
											<option value="1006">Rejected at DPM</option>
										</SELECT>
									</TD>
									<TD style="HEIGHT: 23px"></TD>
									<TD align="left" style="HEIGHT: 22px"><INPUT id="Checkbox1" tabIndex="0" type="checkbox" name="chkPunchedAtDpm" runat="server"
											Width="68">&nbsp;Punched At DPM</TD>
								</TR>
                                <%-- Added by kajal --%>
                                <TR>
									<TD style="HEIGHT: 23px">Cancellation Reason</TD>
									<TD style="HEIGHT: 23px" colspan="3">
										<asp:DropDownList ID="ddlDISCacellation" CssClass="InputSelect" Runat="server" Height="22px" Width="145px"></asp:DropDownList>
									</TD>
									
								</TR>
                                <%--  --%>
								<TR>
									<TD style="HEIGHT: 12px"></TD>
									<TD style="HEIGHT: 12px" colSpan="3"><INPUT id="ExportType" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
											value="PDF" name="ExportType" runat="server"><INPUT id="hdnLeftMargin" style="WIDTH: 14px; HEIGHT: 19px" type="hidden" maxLength="2"
											size="1" value="0" name="hdnLeftMargin" runat="server"><INPUT id="hdnLinesPerPage" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
											size="1" value="75" name="hdnLinesPerPage" runat="server"><INPUT id="hdnPrintedStny" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" maxLength="2"
											size="1" value="N" name="hdnPrintedStny" runat="server"><INPUT id="hdnCharsPerRow" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
											size="1" value="90" name="hdnCharsPerRow" runat="server"><INPUT id="hdnTopMargin" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2"
											size="1" value="2" name="hdnTopMargin" runat="server"><INPUT id="hdnBottomMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
											size="1" value="0" name="hdnBottomMargin" runat="server"><INPUT id="hdnRightMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
											size="1" value="0" name="hdnRightMargin" runat="server"><INPUT id="hdnFormFeed" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
											value="Y" name="hdnFormFeed" runat="server"><INPUT id="DisplayType" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
											value="VIEW" name="DisplayType" runat="server"></TD>
								</TR>
								<TR>
									<TD></TD>
									<TD></TD>
									<TD></TD>
									<TD align="right"><INPUT id="chkText" onclick="EnableTextFile();" type="checkbox" CHECKED name="chkText"
											runat="server">Text File <INPUT id="chkCSVOutput" onclick="EnableCSVFile();" type="checkbox" name="chkCSVOutput"
											runat="server">CSV&nbsp;File&nbsp;<INPUT class="inputbutton" id="cmdViewReport" style="WIDTH: 80px; HEIGHT: 20px" accessKey="V"
											onclick="return ValidateForm();" type="submit" value="View Report" name="cmdViewReport" runat="server">&nbsp;<INPUT class="inputButton" id="cmdConfig" style="WIDTH: 80px; HEIGHT: 20px" accessKey="F"
											onclick="configOnclick()" type="button" value="Configure" name="cmdConfig"> <INPUT class="inputbutton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="c"
											onclick="ClearFilter()" type="button" value="Clear" name="cmdClear"><INPUT id="hdnSessionUserId" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="hdnSessionUserId"
											runat="server"></TD>
								</TR>
							</table>
						</td>
					</tr> <!--<TR id="rowViewLostSlipDetails" runat="server">
						<TD align="left">
							<TABLE id="Table2" style="BORDER-RIGHT: lightsteelblue 1px solid; BORDER-TOP: lightsteelblue 1px solid; BORDER-LEFT: lightsteelblue 1px solid; WIDTH: 95%; BORDER-BOTTOM: lightsteelblue 1px solid"
								cellSpacing="0" cellPadding="0" border="0">
								<TR>
									<TD colSpan="6">&nbsp;</TD>
									<TD></TD>
								</TR>
								<TR>
									<TD colSpan="6"></TD>
									<TD></TD>
								</TR>
								<TR id="rowAutho" style="DISPLAY: none" runat="server">
									<TD align="right" colSpan="6"></TD>
									<TD></TD>
								</TR>
							</TABLE> 
					</TD></TR>-->
				</table>
			</form>
		</DIV>
	</body>
</HTML>
