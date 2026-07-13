<%@ Page language="c#" Codebehind="FRM_RPT_TRN_StatementTransaction.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.Reports.FRM_RPT_TRN_StatementTransaction" %>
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
		<SCRIPT language="Javascript" src="../../nsdl/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../../core/scripts/Report.js"></SCRIPT>
		<!--<SCRIPT language="Javascript" src="../scripts/IndividualAccnt.js"></SCRIPT>-->
		<script language="javascript">
		
			
		
		
		function body_onload()
		{
			//code block for Kotak, to disable text file generation, kotak wants only pdfs to be generated from this option
			var DPId= window.parent.parent.frames("Header").document.all('lblNSDLDpId').innerText;
			if(DPId == 'IN300214')
			{
				document.all("chkTextFile").checked = false;  
				document.all("chkTextFile").disabled = true;  
			}
			
			var NoOfClients;
			NoOfClients = document.all("hdnNoOfClientsPrinted").value;
			if(NoOfClients != '')
				alert(NoOfClients + ' Clients have data as per the specified criteria');
				
			var FinYear= window.parent.parent.frames("Header").document.all('lblFinYear').innerText;
			if(FinYear == "Current")
				document.all("trNote").style.display = "none";
			else 
				document.all("trNote").style.display = "inline";
		}
		function cmdClear_onClick()
		{
			document.all("txtBranch").value="";
			document.all("txtFromClient").value="";
			document.all("txtFromDate").value="dd/mm/yyyy";
			document.all("txtGroupId").value="";
			document.all("txtIsinNo").value="";
			document.all("txtScheme").value="";
			document.all("txtToClient").value="";
			document.all("txtToDate").value="dd/mm/yyyy";
			document.all("chkFrequency").checked=0;
			document.all("chkGroupWiseSort").checked=0;
			document.all("chkNoData").checked=0;
			document.all("chkPincodeWiseSort").checked=0;
			document.all("chkPrintHolder").checked=0;
			document.all("chkSkipClosed").checked=0;
			document.all("lstClientType").selectedIndex=0;
			document.all("lstReportType").selectedIndex=0;
			document.all("lstSortLevel1").selectedIndex=0;
			document.all("lstSortLevel2").selectedIndex=0;
			document.all("lstSortLevel3").selectedIndex=0;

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
				oArg.ShowEmailOption = "Y";			
							  								
				var oRetValue = window.showModalDialog("../../core/POP_RPT_Config.aspx",oArg,"dialogWidth:400px;dialogHeight:300px");
				//SetReportConfig(oArg);
				document.all("DisplayType").value=oRetValue.DisplayType ;
				
				document.all("hdnPrintedStny").value  = oRetValue.printedStationary ; 
			}
			else
			{
				oArgType.ShowEmailOption = "Y";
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
			//body_onload();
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
			else
				Type = "CM";
			
			oArg.AcctType=Type;
			
			retVal = window.showModalDialog("../FrameBOClientHelpList.htm",oArg); 
			if (retVal != null && Dest == "FROM")
				document.all("txtFromClient").value=retVal.ClientId;
			else if (retVal != null && Dest == "TO")
				document.all("txtToClient").value=retVal.ClientId;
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
			var sFromDate = document.all("txtFromDate").value;
			var sToDate = document.all("txtToDate").value;
			var sFromClient = document.all("txtFromClient").value;
			var sToClient = document.all("txtToClient").value;
			var sGroupID  = document.all("txtGroupId").value;
			var sReportFor = document.all("optClientsGrouped");
			var sPan = document.all("txtPAN").value;
			var sDateInput;
			var MaxTransDate = document.all("hdnMaxTranDate").value;
			var sKeyValue="N";
			sKeyValue=window.parent.parent.frames("Footer").window.getKeyValueSetting('SINGLE_CLIENT_RESTRICTION','NSDL');
			if(sFromClient!="" && sToClient!="")
			{
				return ValidateClientId(sFromClient,sToClient);
			}
			if(sFromDate=="dd/mm/yyyy" || sToDate=="dd/mm/yyyy")
			{
				alert("From and To date are mandatory, Enter valid Date details");
				return false;
			}
			if(sFromClient.length != 0)
			{
				if ((sFromClient.length < 8) )
				{
					alert("From Client Id must be 8 digit long.")
					return false;
				}
			}
			if(sToClient.length != 0)
			{
				if(sToClient.length < 8)
				{
					alert("To Client Id must be 8 digit long.")
					return false;
				}
			}
			if (((sFromClient.length != 0) && (sToClient.length == 0)) ||  ((sFromClient.length == 0) && (sToClient.length != 0)) || ((sFromClient.length == 0) && (sToClient.length == 0)) && !document.getElementById("optClientsGrouped").checked)
			{
				alert("From and To client Id are mandatory, Enter valid Client Id details")
				return false;
			}
			else if(document.getElementById("optClientsGrouped").checked)
			{
					alert("Group Id is mandatory, Enter valid Group Id details")
				return false;
			}
			if(sKeyValue == "1")
			{
				if ((sFromClient.length == 0) && (sToClient.length == 0))
				{
					alert("From and To client Id are mandatory, Enter valid Client Id details")
					return false;
				}
				if(sFromClient != sToClient)
				{
					alert("Report is allowed for only single client, Please enter same client id in From and To Client Id")
					return false;
				}
			}
			else
			{
				var FromToClientIDDiff=sToClient-sFromClient;
				if(FromToClientIDDiff > sKeyValue)
				{
						alert("Client Id range diffrence should not be greater than "+sKeyValue);
						return false;
				}
			}
			
			if(document.all("lstSortLevel2").value == "0" && document.all("lstSortLevel3").value != "0" )
			{
					alert("Invalid selection,Select Sort level 2.")
					return false;
			}
			if((document.all("lstSortLevel1").value==document.all("lstSortLevel2").value) ||(document.all("lstSortLevel1").value==document.all("lstSortLevel3").value))
			{
				alert("Invalid selection,Two sort levels can not be same.")
					return false;
			}
			if(document.all("lstSortLevel2").value !="0" &&document.all("lstSortLevel3").value != "0")
			{
				if(document.all("lstSortLevel2").value==document.all("lstSortLevel3").value)
				{
				 alert("Invalid selection,Two sort levels can not be same.")
					return false;
				}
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
				
			if(document.all("DisplayType").value == "EMAIL")
			{
				if(document.all("txtFromClient").value.length < 8)
				{
					alert("Invalid Client Id");
					return false ;
				} 	
				
				var dtFromDate = document.all("txtFromDate").value;
				var dtToDate = document.all("txtToDate").value;
				
				var iDays = getDateDiff(dtFromDate,dtToDate);
				
				var strStatementType = "";
				if(document.all("lstReportType").value == "OT")
					strStatementType = "TRN";
				else
					strStatementType = "THD";
				
				var strClientId = document.all("txtFromClient").value;
				
				var strStatementParameter = dtFromDate + "," + iDays;
				
				
				var strResultMessage =  LogEmailRequest(strClientId,strStatementType,strStatementParameter);	
				alert(strResultMessage);
				return false ;
			}
			else
				return true;
			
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
				
			if (sReportFor.checked != true)
			{
			if(
			((sFromClient.length==0) && (sToClient.length==0)) &&
			  (sPan.length == 0 || sPan.length < 10)) 
			{
				alert("Either Client Range or PAN must be entered");
				return false;
			}
			if( ((sFromClient.length==0) && (sToClient.length!=0)) ||
			 ((sFromClient.length!=0) && (sToClient.length==0))
			 
			 )
			 {
				alert("Enter valid client range");
				return false;
			 }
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
					var businessdate = window.parent.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;
					var retValCompare1 = compareDates(sToDate,businessdate);
					if(!retValCompare1)
					{
					alert("To Date must be less than or equal to Business Date.");
					return(retValCompare1);
					}
				}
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
			/*if (document.all("optClientsGrouped").checked == true && sGroupID.length ==0)
			{
				alert("Enter Group ID");
				return false;
			}
			*/
			
			
			//retVal = true;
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
				document.all("txtFromClient").readOnly= true;
				document.all("txtToClient").readOnly= true;
				document.all("txtFromClient").value= "";
				document.all("txtToClient").value= "";
				document.all("cmdFromSearchClient").disabled= false;
				document.all("cmdToSearchClient").disabled= false;
				document.all("txtBranch").readOnly= true;
				document.all("txtBranch").value= "";
				document.all("cmdSearchBranch").disabled= true;
			}
			else
			{
				sGroup.readOnly = true;
				sGroupCmd.disabled=true;
				sGroup.value = "";
				document.all("txtFromClient").readOnly= false;
				document.all("txtToClient").readOnly= false;
				document.all("cmdFromSearchClient").disabled= false;
				document.all("cmdToSearchClient").disabled= false;
				document.all("txtBranch").readOnly= false;
				document.all("cmdSearchBranch").disabled= false;
			}
				
		}
	
		function showNotesDialog()
		{ 
			var InputVal = new Object();
			InputVal.Note1 =document.all("txtNote1").value;
			InputVal.Note2 =document.all("txtNote2").value;
			InputVal.Note3 =document.all("txtNote3").value;
			InputVal.Note4 =document.all("txtNote4").value;
			
			var retVal = window.showModalDialog("../ReportNotes.htm",InputVal);
			document.all("txtNote1").value=(retVal.Note1);
			document.all("txtNote2").value=(retVal.Note2);
			document.all("txtNote3").value=(retVal.Note3);
			document.all("txtNote4").value=(retVal.Note4);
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
		
		/*
		function SetBusinessDate()
		{		
		var businessdate=window.parent.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;
		if(document.all("txtFromDate").value == "dd/mm/yyyy")
			document.all("txtFromDate").value = businessdate ;
		if(document.all("txtToDate").value == "dd/mm/yyyy")
			document.all("txtToDate").value =businessdate ;
		}
		*/
		function openHoldingDataPage()
		{ 
			window.showModalDialog("../FrameHoldingDataDates.htm","","dialogWidth:325px;dialogHeight:400px"); 
			return;
		}
		
		function lstReportType_OnChange()
		{
			if(document.all("lstReportType").value == "TV" || document.all("lstReportType").value == "OT")
			{
				document.all("chkPrintSeparateHolding").checked =false;
				document.all("chkPrintSeparateHolding").disabled =true;
			}
			else
			{
				document.all("chkPrintSeparateHolding").disabled =false;
			}
		}
		
		/*function body_onload()
		{alert('b');
		var FinYear= window.parent.parent.frames("Header").document.all('lblFinYear').innerText;
			if(FinYear == "Current")
				document.all("trNote").style.display = "none";
			else 
				document.all("trNote").style.display = "inline";
		}
		*/
	</script>
	</HEAD>
	<body onload="addhandlers(document.all);lstReportType_OnChange();body_onload();">
		<form id="FRM_RPT_TRN_StatementTransaction" method="post" target="RptFrame" runat="server">
			<table style="Z-INDEX: 101">
				<TR>
					<TD colSpan="3"><asp:label id="lblTitle" runat="server" CssClass="pagetitle" Width="264px" BackColor="Transparent">Statement Transaction</asp:label></TD>
				</TR>
				<TR>
					<TD align="left" colSpan="3"><asp:label id="lblMessage" runat="server" CssClass="LabelError" Width="131px"></asp:label><INPUT id="hdnSessionUserId" style="WIDTH: 16px; HEIGHT: 11px" type="hidden" size="1" name="Hidden1"
							runat="server"></TD>
				</TR>
			</table>
			<TABLE id="Table1" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; Z-INDEX: 101; LEFT: 8px; BORDER-LEFT: 1px solid; BORDER-BOTTOM: 1px solid"
				cellSpacing="0" cellPadding="1" width="100%" border="0">
				<TR>
					<TD style="WIDTH: 98px">Branch:</TD>
					<TD><INPUT class="inputtext" id="txtBranch" style="WIDTH: 90px; HEIGHT: 20px" type="text" maxLength="6"
							name="Text2" runat="server">&nbsp;<INPUT class="inputbutton" id="cmdSearchBranch" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchBranch_onclick();"
							type="button" value="..." name="cmdSearchBranch" runat="server"></TD>
					<TD>Report For:</TD>
					<TD style="WIDTH: 272px" colSpan="2"><INPUT id="optClientsAll" onclick="enableGroupID();" type="radio" CHECKED name="optClients"
							runat="server">
						<DIV style="DISPLAY: inline; WIDTH: 17px; HEIGHT: 15px" ms_positioning="FlowLayout">All</DIV>
						&nbsp; <INPUT id="optClientsGrouped" onclick="enableGroupID();" type="radio" value="" name="optClients"
							runat="server">
						<DIV style="DISPLAY: inline; WIDTH: 51px; HEIGHT: 15px" ms_positioning="FlowLayout">Grouped</DIV>
						&nbsp; <INPUT id="optClientsNonGrouped" dataSrc="optClientsNonGrouped" onclick="enableGroupID();"
							type="radio" value="" name="optClients" runat="server">
						<DIV style="DISPLAY: inline; WIDTH: 79px; HEIGHT: 17px" ms_positioning="FlowLayout">Non 
							Grouped</DIV>
					</TD>
					<TD><INPUT id="chkFrequency" type="checkbox" runat="server">&nbsp;
						<DIV style="DISPLAY: inline; WIDTH: 70px; HEIGHT: 15px" ms_positioning="FlowLayout">Frequency</DIV>
					</TD>
				</TR>
				<TR>
					<TD style="WIDTH: 98px">Scheme:</TD>
					<TD><INPUT class="inputtext" id="txtScheme" style="WIDTH: 90px; HEIGHT: 20px" type="text" maxLength="2"
							size="9" name="Text1" runat="server">&nbsp;<INPUT class="inputbutton" id="cmdSearchScheme" style="WIDTH: 20px; HEIGHT: 20px" accessKey="cmdSearchScheme"
							onclick="cmdSearchScheme_onclick();" type="button" value="..." name="cmdSearchScheme" runat="server"></TD>
					<TD>Date:</TD>
					<TD style="COLOR: red"><INPUT class="inputtext" id="txtFromDate" style="WIDTH: 75px; HEIGHT: 20px" type="text"
							maxLength="10" onchange="CopyTo(this.value,'txtToDate');" value="dd/mm/yyyy" name="Text3" runat="server">&nbsp;*</TD>
					<TD style="WIDTH: 138px">&nbsp;To <INPUT class="inputtext" id="txtToDate" style="WIDTH: 79px; HEIGHT: 20px" type="text" maxLength="10"
							size="8" value="dd/mm/yyyy" name="txtToDate" runat="server">&nbsp;<font color="red">*</font></TD>
					<TD><INPUT id="chkNoData" type="checkbox" CHECKED name="chkNoData" runat="server">&nbsp;
						<DIV style="DISPLAY: inline; WIDTH: 99px; HEIGHT: 15px" ms_positioning="FlowLayout">No 
							Data to print</DIV>
					</TD>
				</TR>
				<TR>
					<TD style="WIDTH: 98px">ISIN:</TD>
					<TD><INPUT class="inputtext" id="txtIsinNo" style="WIDTH: 90px; HEIGHT: 20px" type="text" maxLength="12"
							size="9" name="txtIsinNo" runat="server">&nbsp;<INPUT class="inputbutton" id="cmdSearchISIN" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchISIN_Onclick();"
							type="button" value="..." name="cmdSearchISIN"></TD>
					<TD>Client ID:</TD>
					<TD><INPUT class="inputtext" id="txtFromClient" style="WIDTH: 75px; HEIGHT: 20px" type="text"
							maxLength="8" onchange="CopyTo(this.value,'txtToClient');" name="txtFromClient" runat="server">
						<INPUT class="InputButton" id="cmdFromSearchClient" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchClient_OnClick('FROM',document.all('lstClientType').value);"
							type="button" value="...">&nbsp;<font color="red">*</font>
					</TD>
					<TD style="WIDTH: 138px">&nbsp;To <INPUT class="inputtext" id="txtToClient" style="WIDTH: 79px; HEIGHT: 20px" type="text"
							maxLength="8" size="7" name="txtToClient" runat="server"> <INPUT class="InputButton" id="cmdToSearchClient" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchClient_OnClick('TO',document.all('lstClientType').value);"
							type="button" value="...">&nbsp;<font color="red">*</font>
					</TD>
					<TD><INPUT id="chkPincodeWiseSort" type="checkbox" name="chkPincodeWiseSort" style="DISPLAY: none"
							runat="server">&nbsp;
						<DIV style="DISPLAY: none; WIDTH: 93px; HEIGHT: 15px" ms_positioning="FlowLayout">PinCode 
							- wise</DIV>
					</TD>
				</TR>
				<TR>
					<TD style="WIDTH: 98px">Print</TD>
					<TD><SELECT id="lstReportType" style="WIDTH: 122px" name="lstReportType" onchange="lstReportType_OnChange();"  runat="server"></SELECT></TD>
					<TD>Group &nbsp;ID:</TD>
					<TD><INPUT class="inputtext" id="txtGroupId" style="WIDTH: 76px; HEIGHT: 20px" readOnly type="text"
							maxLength="7" size="7" name="txtGroupId" runat="server"> <INPUT class="InputButton" id="cmdGroupIdSearch" style="WIDTH: 20px; HEIGHT: 20px" disabled
							onclick="cmdGroupIdSearch_onclick();" type="button" value="..."></TD>
					<TD style="WIDTH: 138px">&nbsp;
					</TD>
					<TD><INPUT id="chkGroupWiseSort" type="checkbox" style="DISPLAY: none" runat="server">&nbsp;
						<DIV style="DISPLAY: none; WIDTH: 95px; HEIGHT: 15px" ms_positioning="FlowLayout">Group 
							- wise</DIV>
					</TD>
				</TR>
				<TR>
					<TD style="WIDTH: 98px; HEIGHT: 25px">Client Type</TD>
					<TD style="HEIGHT: 25px"><SELECT id="lstClientType" style="WIDTH: 120px; HEIGHT: 20px" name="lstClientType" runat="server"></SELECT></TD>
					<TD style="HEIGHT: 25px; TEXT-ALIGN: left">PAN</TD>
					<TD style="HEIGHT: 25px"><INPUT class="inputtext" id="txtPAN" style="WIDTH: 104px; HEIGHT: 20px" type="text" maxLength="10"
							size="12" name="txtPAN" runat="server">&nbsp;
					</TD>
					<TD style="WIDTH: 138px; HEIGHT: 25px">&nbsp;</TD>
					<TD style="HEIGHT: 25px"><INPUT id="chkSkipClosed" type="checkbox" CHECKED name="chkSkipClosed" runat="server">&nbsp;Skip 
						Closed Clients</TD>
				</TR>
				<TR>
					<TD style="WIDTH: 98px">Separate Cr/Dr</TD>
					<TD><SELECT id="lstSeperateCrDr" style="WIDTH: 136px; HEIGHT: 20px" name="lstClientType" runat="server"><OPTION value="N" selected>single 
								Cr/Dr Column</OPTION>
							<OPTION value="Y">Separate Cr/Dr columns</OPTION>
							<OPTION value=""></OPTION>
							<OPTION value=""></OPTION>
						</SELECT></TD>
					<TD style="TEXT-ALIGN: right"></TD>
					<TD></TD>
					<TD style="WIDTH: 138px"></TD>
					<TD><INPUT id="chkPrintHolder" type="checkbox" CHECKED name="chkPrintHolder" runat="server">&nbsp;Print 
						All Holder</TD>
				</TR>
				<TR>
					<TD style="WIDTH: 98px">Sort Level 1</TD>
					<TD><SELECT id="lstSortLevel1" style="WIDTH: 120px; HEIGHT: 20px" name="lstSortLevel1" runat="server">
							<OPTION value="Client_ID" selected>Client Id</OPTION>
							<OPTION value="FIRST_HOLDER_NAME">First Holder Name</OPTION>
							<OPTION value="BRANCH_CODE">Branch wise</OPTION>
							<OPTION value="CHARGE_BANK_ACCT_NO">Saving account wise</OPTION>
							<OPTION value="FIRST_HOLDER_PIN">Pin code wise</OPTION>
							<OPTION value="[GROUP]">Group wise</OPTION>
						</SELECT></TD>
					<TD align="left">Sort Level 2</TD>
					<TD><SELECT id="lstSortLevel2" style="WIDTH: 120px; HEIGHT: 20px" name="lstSortLevel2" runat="server">
							<OPTION value="0" selected>All</OPTION>
							<OPTION value="Client_ID">Client Id</OPTION>
							<OPTION value="FIRST_HOLDER_NAME">First Holder Name</OPTION>
							<OPTION value="BRANCH_CODE">Branch wise</OPTION>
							<OPTION value="CHARGE_BANK_ACCT_NO">Saving account wise</OPTION>
							<OPTION value="FIRST_HOLDER_PIN">Pin code wise</OPTION>
							<OPTION value="[GROUP]">Group wise</OPTION>
						</SELECT></TD>
					</SELECT></TD>
					<TD style="WIDTH: 138px">Sort Level 3</TD>
					<TD><SELECT id="lstSortLevel3" style="WIDTH: 120px; HEIGHT: 20px" name="lstSortLevel3" runat="server">
							<OPTION value="0" selected>All</OPTION>
							<OPTION value="Client_ID">Client Id</OPTION>
							<OPTION value="FIRST_HOLDER_NAME">First Holder Name</OPTION>
							<OPTION value="BRANCH_CODE">Branch wise</OPTION>
							<OPTION value="CHARGE_BANK_ACCT_NO">Saving account wise</OPTION>
							<OPTION value="FIRST_HOLDER_PIN">Pin code wise</OPTION>
							<OPTION value="[GROUP]">Group wise</OPTION>
						</SELECT></TD>
					</SELECT></TD></TR>
				<TR>
					<TD style="WIDTH: 98px"></TD>
					<TD><INPUT id="chkPrintSeparateHolding" accessKey="chkPrintSeparateHolding" type="checkbox"
							name="chkPrintSeparateHolding" runat="server">&nbsp;Print Holdings on new 
						page</TD>
					<TD colSpan="4" align="right"><INPUT id="chkSpeedEClients" type="checkbox" name="chkPrintHolder" runat="server">exclude 
						SpeedE Clients
					</TD>
				</TR>
				<TR>
					<TD style="WIDTH: 98px"></TD>
					<TD><INPUT id="txtNote1" type="hidden" size="1" name="txtNote1" runat="server"> <INPUT id="txtNote2" type="hidden" size="1" name="txtNote2" runat="server">
						<INPUT id="txtNote3" type="hidden" size="1" name="txtNote3" runat="server"> <INPUT id="txtNote4" type="hidden" size="1" name="txtNote4" runat="server"><INPUT id="hdnNoOfClientsPrinted" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1"
							name="hdnNoOfClientsPrinted" runat="server"></TD>
					<TD style="TEXT-ALIGN: right" colSpan="4"><INPUT id="chkTextFile" accessKey="chkTextFile" type="checkbox" CHECKED name="chkTextFile"
							runat="server">
						<DIV style="DISPLAY: inline; WIDTH: 50px; HEIGHT: 15px" ms_positioning="FlowLayout">Text 
							File</DIV>
						&nbsp;&nbsp; <INPUT class="inputbutton" id="cmdAddNotes" style="WIDTH: 80px; HEIGHT: 20px" accessKey="A"
							onclick="showNotesDialog();" type="button" value="Add Notes" name="cmdAddNotes" runat="server">
						<INPUT class="InputButton" id="cmdView" style="WIDTH: 80px; HEIGHT: 20px" accessKey="V"
							onclick="submitMe();" type="submit" value="View Report" name="cmdView" runat="server">
						<INPUT class="inputButton" id="cmdConfig" style="WIDTH: 80px; HEIGHT: 20px" accessKey="F"
							onclick="configOnclick()" type="button" value="Configure" name="cmdConfig"> <INPUT class="InputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="C"
							onclick="cmdClear_onClick()" type="button" value="Clear" DESIGNTIMEDRAGDROP="100"></TD>
				</TR>
				<TR>
					<TD align="right" colSpan="6">&nbsp;</TD>
				</TR>
				<TR>
					<TD id="trNote" align="left" colSpan="6">Note :<br>
						<br>
						Holding data for in between dates will not be available. &nbsp;
						<br>
						The data will be available for.<br>
						a) 14 <SUP>th</SUP> day of month if it’s a working day otherwise its previous 
						working day.<br>
						b) As well for last working day of the month.
						<br>
						<b>Hence Statement period date need to be appropriate with the available holding 
							dates.<br>
							e.g. : If the holding data is available on 14th june 2007 then Statement 
							Transaction From Date should be 15th june 2007, but if From Date is mentioned 
							as&nbsp;16th June 2007 then report will not be generated. </b>
						<br>
						<SPAN id="SpanHoldingData" style="FONT-SIZE: 12px; CURSOR: hand; COLOR: #993333; FONT-FAMILY: Sans-Serif"
							onclick="openHoldingDataPage();" runat="server"><U>Holding Data Dates…</U></SPAN>
					</TD>
				</TR>
				<TR>
					<TD style="WIDTH: 98px"></TD>
					<TD><INPUT id="hdnTopMargin" style="WIDTH: 23px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="0" name="hdnTopMargin" runat="server"> <INPUT id="hdnLeftMargin" style="WIDTH: 21px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="0" name="hdnLeftMargin" runat="server"> <INPUT id="hdnCharsPerRow" style="WIDTH: 25px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="85" name="hdnCharsPerRow" runat="server"> <INPUT id="hdnLinesPerPage" style="WIDTH: 27px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="70" name="hdnLinesPerPage" runat="server"> <INPUT id="hdnPrintedStny" style="WIDTH: 22px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="N" name="hdnPrintedStny" runat="server"><INPUT id="ExportType" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
							value="PDF" name="ExportType" runat="server"></TD>
					<TD><INPUT id="hdnBottomMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="0" name="hdnBottomMargin" runat="server"> <INPUT id="hdnRightMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="0" name="hdnRightMargin" runat="server"> <INPUT id="hdnFormFeed" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
							value="Y" name="hdnFormFeed" runat="server"><INPUT id="DisplayType" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
							value="VIEW" name="DisplayType" runat="server"><INPUT id="hdnMaxTranDate" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="VIEW" name="hdnMaxTranDate" runat="server"></TD>
					<TD></TD>
					<TD style="WIDTH: 138px"></TD>
					<TD></TD>
				</TR>
			</TABLE>
			&nbsp;</form>
	</body>
</HTML>
