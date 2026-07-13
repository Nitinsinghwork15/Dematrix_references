<%@ Page language="c#" Codebehind="FRM_RPT_TRN_StatementTransaction.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.Reports.FRM_RPT_TRN_StatementTransaction" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>FRM_RPT_TRN_StatementTransaction</title>
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="../css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="../css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../../core/scripts/maskcontrols.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src=../Scripts/util.js></SCRIPT>
		<SCRIPT language="Javascript" src="../scripts/CLI_SimpleAcct.js"></SCRIPT>
		<script language="javascript">
		function cmdClear_onClick()
		{
			document.all("txtBranch").value="";
			document.all("txtFromClient").value="";
			document.all("txtFromDate").value="dd/mm/yyyy";
			document.all("txtGroupId").value="";
			document.all("txtIsinNo").value="";
			document.all("txtScheme").value="";
			document.all("txtToClient").value="";
			document.all("txtPAN").value="";
			document.all("txtToDate").value="dd/mm/yyyy";
			document.all("chkFrequency").checked=0;
			document.all("chkGroupWiseSort").checked=0;
			document.all("chkNoData").checked=0;
			document.all("chkPincodeWiseSort").checked=0;
			//document.all("chkSkipClosed").checked=0;
			document.all("lstClientType").selectedIndex=0
			document.all("lstReportType").selectedIndex=0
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
				var oRetValue = window.showModalDialog("../../core/POP_RPT_Config.aspx",oArg,"dialogWidth:400px;dialogHeight:300px");
				SetReportConfig(oRetValue); 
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
				if (e.name == "txtFromClient" 
					|| e.name == "txtToClient" 
					|| e.name == "txtGroupId"
					|| e.name == "txtBranch" 
					)
				{   
					e.onkeypress = new Function ("eventHandler('NUMBER','')");		
				}        
				else if (e.name == "txtFromDate"
					|| e.name == "txtToDate") 
				{   
					//e.onkeypress = new Function ("eventHandler('DATE')");	
					e.onkeydown = new Function("date_onkeydown();");
				} 
				else if (e.name == "txtScheme"
						)
				{
					e.onkeypress = new Function ("eventHandler('SLIP')");	
					
				}
				else if (e.name == "txtIsinNo")
				{
					e.onkeypress = new Function ("eventHandler('ISIN')");	
					
				}    
				else if(e.name == "txtPAN")
				{
					e.onkeypress = new Function ("eventHandler('PAN','')") ;
				}               
			}
			return true;
		}
		function cmdSearchClient_OnClick(Dest,Type)
		{ 
			var retVal; 
			
			
			var oArg = new Object();
			if (Type != "CM") 
				Type = "NonCM";
			oArg.AcctType=Type;
			retVal = window.showModalDialog("../FrameBOClientHelpList.htm",oArg); 
			if (retVal != null && Dest == "FROM")
			{
				document.all("txtFromClient").value=retVal.ClientId.substring(8,16);
				document.all("txtToClient").value=retVal.ClientId.substring(8,16);
			}
			else if (retVal != null && Dest == "TO")
				document.all("txtToClient").value=retVal.ClientId.substring(8,16);;
			return;
		}
		function cmdSearchISIN_Onclick()
		{
			var retVal; 
			retVal = window.showModalDialog("../FrameISINHelpList.htm"); 
			if (retVal != null)
			{
				document.all("txtIsinNo").value=retVal.Isin;
			}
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
		function cmdSearchScheme_onclick()
		{
		var oArg = null;
		var retVal = window.showModalDialog("../FrameBillSchemeHelpList.htm",oArg);			
		if (retVal != null)
			{				
				document.all("txtScheme").value =retVal.SchemeCode;
			}
		}
		function OpenPrintWin()
		{
			window.open("PrintFile.aspx");	
		}
		function submitMe()
		{
			var retVal = false;
			var sReportFor = document.all("optClientsGrouped");
			var sFromDate = document.all("txtFromDate").value;
			var sToDate = document.all("txtToDate").value;
			var sFromClient = document.all("txtFromClient").value;
			var sToClient = document.all("txtToClient").value;
			var sGroupID  = document.all("txtGroupId").value;
			var sPan = document.all("txtPAN").value;
			var sDateInput;
			var MaxTransDate = document.all("hdnMaxTranDate").value;
			if(sFromClient!="" && sToClient!="")
			{
				return ValidateClientId(sFromClient,sToClient);
			}
			if(sFromDate == "dd/mm/yyyy" && sToDate == "dd/mm/yyyy" )
			{
				alert("Enter valid date range");
					return false;
			}
			
			if(sFromDate == "dd/mm/yyyy" && sToDate != "dd/mm/yyyy" )
			{
				alert("Enter valid date range");
					return false;
			}
			
			if(sFromDate != "dd/mm/yyyy" && sToDate == "dd/mm/yyyy" )
			{
				alert("Enter valid date range");
					return false;
			}
			
			if(sFromDate != "dd/mm/yyyy" && sToDate != "dd/mm/yyyy")
			{
				if((isDate(sFromDate,'dd/mm/yyyy')) && isDate(sToDate,'dd/mm/yyyy'))		
				{
					if(!compareDates(sFromDate,sToDate))
					{
						alert("From date can not be greater than To date");
						return false;
					}
				}
				else
				{
					return false;
				}
			}
		
			var retValComp = compareDates(sFromDate, MaxTransDate);	
			if(!retValComp)
			{
					alert("From Date cannot be greater than last transaction date");
					return(retValComp);
			}		
				
			 retValComp = compareDates(sToDate, MaxTransDate);	
			if(!retValComp)
			{
					alert("To Date cannot be greater than last transaction date");
					return(retValComp);
			}	
			
			retVal = isDate(sFromDate,"dd/MM/yyyy") 
				&& isDate(sToDate,"dd/MM/yyyy");
			if((sFromDate.length == 0) && (sToDate.length == 0))
				sDateInput=false;
			else
				sDateInput=true;
			if (sDateInput)
			{
				if(!retVal) 
				{
					alert("Enter valid date range")
					return(retVal)
				}
				if(retVal) 
				{
					var retValCompare = compareDates(sFromDate,sToDate);
					if(!retValCompare)
					{
					alert("From Date is greater than To Date.");
					return(retValCompare);
					}
				}
			}
			if(sReportFor.checked != true && sFromClient == "" && sToClient == "" && (sPan == "" || sPan.length < 10))
			{// if report is not for Group and user has no entered from & to client then prompt user
			  alert("Enter Client ID or PAN");
			  return false;
			}
			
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
			
			//Holding Reco Validation
			if(sToClient=="")
				sToClient=sFromClient;
			var isTransORHold="TRAN";
			var sValueCSV=document.all('txtFromDate').value +","+ document.all('txtToDate').value +","+ sFromClient +","+ sToClient +","+ isTransORHold;
			if(!GET_DECRIPTION_FOR_CODE_Reports('','HOLDINGRECO',sValueCSV,''))
			{
				return false;
			}
										
			retVal = true;
			return(retVal);
			
		}
		function enableGroupID()
		{
			var sReportFor;
			var sGroupCmd;
			sReportFor = document.all("optClientsGrouped");
			sGroupCmd = document.all("cmdGroupIdSearch");
			sGroup = document.all("txtGroupId");
			if (sReportFor.checked == true)
			{
				sGroup.readOnly = false;
				sGroupCmd.disabled=false;
			}
			else
			{
				sGroup.readOnly = true;
				sGroupCmd.disabled=true;
				sGroup.value = "";
			}
				
		}
		function showNotesDialog()
		{
			var retVal = new Object();	
			retVal.Note1 = document.all("txtNote1").value;
			retVal.Note2 = document.all("txtNote2").value;
			retVal.Note3 = document.all("txtNote3").value;
			retVal.Note4 = document.all("txtNote4").value;
			var retVal = window.showModalDialog("../ReportNotes.htm",retVal);
			document.all("txtNote1").value=(retVal.Note1);
			document.all("txtNote2").value=(retVal.Note2);
			document.all("txtNote3").value=(retVal.Note3);
			document.all("txtNote4").value=(retVal.Note4);
			//alert(retVal.Note1);
			
		}
		function cmdGroupIdSearch_onclick()
		{
			var oArg = null;
			var retVal = window.showModalDialog("../FrameGroupHelpList.htm",oArg);			
			if (retVal != null)
			{						
				document.all("txtGroupId").value = retVal.GroupId;		
			}
		}
	
		
		</script>
	</HEAD>
	<body onload="addhandlers(document.all)">
		<form id="FRM_RPT_TRN_StatementTransaction" method="post" target="RptFrame" runat="server">
			<TABLE id="Table1" style="BORDER-RIGHT: 1px; BORDER-TOP: 1px; BORDER-LEFT: 1px; WIDTH: 693px; BORDER-BOTTOM: 1px; HEIGHT: 17px"
				cellSpacing="0" cellPadding="0" width="693" border="0">
				<TR>
					<TD style="WIDTH: 211px" colSpan="3"><asp:label id="lblTitle" runat="server" CssClass="pagetitle" Width="182px">Statement Transaction</asp:label></TD>
				</TR>
				<TR>
					<TD style="WIDTH: 211px" colSpan="3"><asp:label id="lblMessage" runat="server" CssClass="LabelError" Width="194px"></asp:label></TD>
				</TR>
			</TABLE>
			&nbsp;
			<TABLE id="Table2" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; WIDTH: 756px; BORDER-BOTTOM: 1px solid; HEIGHT: 128px"
				cellSpacing="0" cellPadding="1" width="756" border="0">
				<TR>
					<TD>Client Type</TD>
					<TD style="WIDTH: 172px"><SELECT id="lstClientType" style="WIDTH: 112px; HEIGHT: 20px" name="lstClientType" runat="server"></SELECT></TD>
					<TD>Report for</TD>
					<TD colSpan="2"><INPUT id="optClientsAll" onclick="enableGroupID();" type="radio" CHECKED value="optClientsAll"
							name="optClients" runat="server">&nbsp;All&nbsp; <INPUT id="optClientsGrouped" onclick="enableGroupID();" type="radio" value="optClientsGrouped"
							name="optClients" runat="server">&nbsp;Grouped <INPUT id="optClientsNonGrouped" dataSrc="optClientsNonGrouped" onclick="enableGroupID();"
							type="radio" value="optClientsNonGrouped" name="optClients" runat="server">&nbsp;&nbsp;Non 
						Grouped</TD>
					<TD><INPUT id="chkFrequency" type="checkbox" name="chkFrequency" runat="server">&nbsp;Frequency</TD>
				</TR>
				<TR>
					<TD>Branch</TD>
					<TD style="WIDTH: 172px"><INPUT class="inputtext" id="txtBranch" style="WIDTH: 90px; HEIGHT: 20px" type="text" maxLength="6"
							name="Text2" runat="server">&nbsp;<INPUT class="inputbutton" id="cmdSearchBranch" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchBranch_onclick();"
							type="button" value="..." name="Button1" runat="server"></TD>
					<TD>Date</TD>
					<TD><INPUT class="inputtext" id="txtFromDate" style="WIDTH: 75px; HEIGHT: 20px" type="text"
							maxLength="10" value="dd/mm/yyyy" name="txtFromDate" runat="server" onfocus="moveCaret(this,0)">&nbsp;<font color="red">*</font>To
						<INPUT class="inputtext" id="txtToDate" style="WIDTH: 79px; HEIGHT: 20px" type="text" maxLength="10"
							size="8" value="dd/mm/yyyy" name="txtToDate" onfocus="moveCaret(this,0)" runat="server">&nbsp;<font color="red">*</font></TD>
					<TD></TD>
					<TD><INPUT id="chkPincodeWiseSort" type="checkbox" name="chkPincodeWiseSort" runat="server">&nbsp;Pincode-wise</TD>
				</TR>
				<TR>
					<TD>Client</TD>
					<TD style="WIDTH: 172px"><INPUT class="inputtext" id="txtFromClientDPID" style="WIDTH: 70px; HEIGHT: 20px" readOnly
							type="text" maxLength="16" size="6" name="txtFromDPID" runat="server"> <INPUT class="inputtext" id="txtFromClient" onchange="addZerosToLeft(this);CopyTo(this.value,'txtToClient');"
							style="WIDTH: 70px; HEIGHT: 20px" type="text" maxLength="8" size="3" name="txtFromClient" runat="server">&nbsp;<INPUT class="InputButton" id="cmdFromSearchClient" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchClient_OnClick('FROM',document.all('lstClientType').value);"
							type="button" value="..."></TD>
					<TD>To</TD>
					<TD><INPUT class="inputtext" id="txtToClientDPID" style="WIDTH: 70px; HEIGHT: 20px" readOnly
							type="text" maxLength="16" size="6" name="txtToClientDPID" runat="server"> <INPUT class="inputtext" id="txtToClient" onchange="addZerosToLeft(this);" style="WIDTH: 70px; HEIGHT: 20px"
							type="text" maxLength="8" size="7" name="txtToClient" runat="server">&nbsp; <INPUT class="InputButton" id="cmdToSearchClient" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchClient_OnClick('TO',document.all('lstClientType').value);"
							type="button" value="..." name="cmdToSearchClient"></TD>
					<TD></TD>
					<TD><INPUT id="chkGroupWiseSort" type="checkbox" runat="server">&nbsp;Group-wise</TD>
				</TR>
				<TR>
					<TD>ISIN</TD>
					<TD style="WIDTH: 172px"><INPUT class="inputtext" id="txtIsinNo" style="WIDTH: 90px; HEIGHT: 20px" type="text" maxLength="12"
							size="9" name="txtIsinNo" runat="server">&nbsp;<INPUT class="inputbutton" id="cmdSearchISIN" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchISIN_Onclick();"
							type="button" value="..." name="cmdSearchISIN"></TD>
					<TD>Group</TD>
					<TD><INPUT class="inputtext" id="txtGroupId" style="WIDTH: 76px; HEIGHT: 20px" readOnly type="text"
							maxLength="4" size="7" name="txtGroupId" runat="server">&nbsp; <INPUT class="InputButton" id="cmdGroupIdSearch" style="WIDTH: 20px; HEIGHT: 20px" disabled
							onclick="cmdGroupIdSearch_onclick();" type="button" value="..."></TD>
					<TD></TD>
					<TD><INPUT id="chkNoData" type="checkbox" name="chkNoData" runat="server" CHECKED>&nbsp;No 
						data to Print</TD>
				</TR>
				<TR>
					<TD>Report Type</TD>
					<TD style="WIDTH: 172px"><SELECT id="lstReportType" style="WIDTH: 116px" name="lstReportType" runat="server"></SELECT><INPUT id="ExportType" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
							value="PDF" name="ExportType" runat="server"></TD>
					<TD>Scheme</TD>
					<TD><INPUT class="inputtext" id="txtScheme" style="WIDTH: 48px; HEIGHT: 20px" type="text" maxLength="2"
							size="2" name="Text1" runat="server">&nbsp;<INPUT class="inputbutton" id="cmdSearchScheme" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchScheme_onclick();"
							type="button" value="..." name="cmdSearchScheme" runat="server"></TD>
					<TD></TD>
					<TD>
						<INPUT id="chkPrintAllHolder" type="checkbox" name="chkPrintAllHolder" runat="server" CHECKED>&nbsp;Print 
						All Holder</TD>
				</TR>
				<TR>
					<TD>Separate Cr/Dr</TD>
					<TD style="WIDTH: 172px"><SELECT id="lstSeperateCrDr" style="WIDTH: 151px" name="lstReportType" runat="server"><OPTION value="N" selected>Single 
								Cr/Dr Column</OPTION>
							<OPTION value="Y">Separate Cr/Dr Column</OPTION>
						</SELECT></TD>
					<TD>PAN</TD>
					<TD><INPUT class="inputtext" id="txtPAN" style="WIDTH: 104px; HEIGHT: 20px" type="text" maxLength="10"
							size="12" name="txtPAN" runat="server"></TD>
					<TD></TD>
					<TD></TD>
				</TR>
				<TR>
					<TD><INPUT id="hdnLinesPerPage" style="WIDTH: 26px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="70" name="hdnLinesPerPage" runat="server"> <INPUT id="hdnPrintedStny" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="N" name="hdnPrintedStny" runat="server"> <INPUT id="txtNote4" type="hidden" size="1" name="txtNote4" runat="server">
						<INPUT id="txtNote3" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="txtNote3"
							runat="server"></TD>
					<TD style="WIDTH: 172px"><INPUT id="txtNote2" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="txtNote2"
							runat="server"> <INPUT id="txtNote1" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="txtNote1"
							runat="server"> <INPUT id="hdnCharsPerRow" style="WIDTH: 18px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="85" name="hdnCharsPerRow" runat="server"> <INPUT id="hdnTopMargin" style="WIDTH: 17px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="0" name="hdnTopMargin" runat="server"> <INPUT id="hdnLeftMargin" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="0" name="hdnLeftMargin" runat="server"> <INPUT id="hdnSessionUserId" style="WIDTH: 16px; HEIGHT: 20px" type="hidden" size="1" name="Hidden1"
							runat="server"> <INPUT id="hdnBottomMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="0" name="hdnBottomMargin" runat="server"> <INPUT id="hdnRightMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="0" name="hdnRightMargin" runat="server"> <INPUT id="hdnFormFeed" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
							value="Y" name="hdnFormFeed" runat="server"><INPUT id="DisplayType" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
							value="VIEW" name="DisplayType" runat="server"><INPUT id="hdnMaxTranDate" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="VIEW" name="hdnMaxTranDate" runat="server"></TD>
					<TD style="TEXT-ALIGN: right" colSpan="4"><INPUT id="chkTextFile" accessKey="chkTextFile" type="checkbox" CHECKED name="chkTextFile"
							runat="server">
						<DIV style="DISPLAY: inline; WIDTH: 50px; HEIGHT: 15px" ms_positioning="FlowLayout">Text 
							File</DIV>
						&nbsp; <INPUT class="inputbutton" id="cmdAddNotes" style="WIDTH: 80px; HEIGHT: 20px" accessKey="N"
							onclick="showNotesDialog();" type="button" value="Add Notes" name="cmdAddNotes" runat="server">
						<INPUT class="InputButton" id="cmdView" style="WIDTH: 80px; HEIGHT: 20px" accessKey="V"
							onclick="return submitMe();" type="submit" value="View Report" name="cmdView" runat="server">
						<INPUT class="inputButton" id="cmdConfig" style="WIDTH: 80px; HEIGHT: 20px" accessKey="F"
							onclick="configOnclick()" type="button" value="Configure" name="cmdConfig"> <INPUT class="InputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="C"
							onclick="cmdClear_onClick()" type="button" value="Clear" name="cmdClear"></TD>
				</TR>
			</TABLE>
		</form>
	</body>
</HTML>
