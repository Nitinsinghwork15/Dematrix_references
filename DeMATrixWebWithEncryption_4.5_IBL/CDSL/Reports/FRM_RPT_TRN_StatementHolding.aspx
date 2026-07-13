<%@ Page language="c#" Codebehind="FRM_RPT_TRN_StatementHolding.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.Reports.FRM_RPT_TRN_StatementHolding" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>FRM_RPT_TRN_StatementHolding</title>
		<meta name="GENERATOR" content="Microsoft Visual Studio 7.0">
		<meta name="CODE_LANGUAGE" content="C#">
		<meta name="vs_defaultClientScript" content="JavaScript">
		<meta name="vs_targetSchema" content="http://schemas.microsoft.com/intellisense/ie5">
		<LINK rel="stylesheet" type="text/css" href="../css/eDPBOSS.css">
		<LINK rel="stylesheet" type="text/css" href="../css/menu.css">
		<LINK rel="stylesheet" type="text/css" href="css/tabsheet.css">
		<SCRIPT language="Javascript" src="../../core/scripts/maskcontrols.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../Scripts/util.js"></SCRIPT>
		<!--<SCRIPT language=Javascript src="../scripts/CLI_SimpleAcct.js"></SCRIPT>-->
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
				SetReportConfig(oRetValue);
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
					e.onkeypress = new Function ("eventHandler('NUMBER')");		
				}        
				else if (e.name == "txtHoldDate") 
				{   
					e.onkeydown = new Function("date_onkeydown();");
				} 
				else if (e.name == "txtScheme"
						)
				{
					e.onkeypress = new Function ("eventHandler('SLIP')");	
				}   
				else if(e.name == "txtPAN")
				{
					e.onkeypress = new Function ("eventHandler('PAN','')") ;
				} 
				else if (e.name == "txtIsinNo")
				{
					e.onkeypress = new Function ("eventHandler('ISIN')");	
					
				}       
				else
				{
					e.onkeypress = new Function ("eventHandler('STRING')");	
				} 
			}
			return true;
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
				function cmdClear_onClick()
		{
			document.all("txtBranch").value="";
			document.all("txtFromClient").value="";
			document.all("txtGroupId").value="";
			document.all("txtNote1").value="";
			document.all("txtNote2").value="";
			document.all("txtNote3").value="";
			document.all("txtNote4").value="";
			document.all("txtScheme").value="";
			document.all("txtToClient").value=""; 
			document.all("txtPAN").value=""; 
			document.all("chkGroupWiseSort").checked=false;
			document.all("chkPincodeWiseSort").checked = false;
			//document.all("chkSkipClosed").checked= false; 
			document.all("optClientsAll").checked=true;
			//document.all("lstClientType").selectedIndex=0
			document.all("txtIsinNo").value= "";
		}		

		function submitMe()
		{
			
			var sFromClient = document.all("txtFromClient").value;
			var sToClient = document.all("txtToClient").value;
			var sGroupID  = document.all("txtGroupId").value;
			var sDate = document.all("txtHoldDate").value;
			var sPan = document.all("txtPAN").value;
			var strMsg="";
			var RetVal=false;
			if(sDate == "dd/mm/yyyy")
			{
				strMsg="Enter Date \n";
				RetVal=true;
			}
			
			if(document.all("optClientsGrouped").checked == false)
			{
				if(sFromClient == "" && sToClient == "" && (sPan = "" || sPan.length < 10))
				{
				strMsg="Enter valid Client ID range or PAN. \n";
				RetVal=true;
				}
			}
			
			if (((sFromClient.length != 0) && (sToClient.length == 0)) ||  ((sFromClient.length == 0) && (sToClient.length != 0)))
			{
				strMsg="Enter valid Client Id range \n";
				RetVal=true;
			}
			if (sFromClient * 1 > sToClient * 1)
			{
				strMsg="From Client ID cannot be greater than To Client ID \n";
				RetVal=true;
			}
			if (document.all("optClientsGrouped").checked == true && sGroupID.length ==0)
			{
				strMsg="Enter Group ID \n";
				RetVal=true;
			}	
			if(RetVal)
			{
			alert(strMsg);
			return false;
			} 
			if(sFromClient!="" && sToClient!="")
			{
				return ValidateClientId(sFromClient,sToClient);
			}
			if(sToClient=="")
				sToClient=sFromClient;
			var isTransORHold="HOLD";
			if(sFromClient!="" && sToClient!="")
			{
				var sValueCSV=document.all('txtHoldDate').value +","+ document.all('txtHoldDate').value +","+ sFromClient +","+ sToClient +","+ isTransORHold;
				if(!GET_DECRIPTION_FOR_CODE_Reports('','HOLDINGRECO',sValueCSV,''))
				{
					return false;
				}
			}	
			return true;
			
			
		}
		function cmdSearchClient_OnClick(Dest,Type)
		{ 
			var retVal; 
			
			
			//var oArg = new Object();
			//if (Type != "CM") 
			//	Type = "NonCM";
			//oArg.AcctType=Type;
			retVal = window.showModalDialog("../FrameBOClientHelpList.htm");//,oArg); 
			if (retVal != null && Dest == "FROM")
			{
				document.all("txtFromClient").value=retVal.ClientId.substring(8,16);
				document.all("txtToClient").value=retVal.ClientId.substring(8,16);
			}
			else if (retVal != null && Dest == "TO")
				document.all("txtToClient").value=retVal.ClientId.substring(8,16);;
			return;
		}
		function enableGroupID()
		{
			var sReportFor;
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
				document.all("cmdFromSearchClient").disabled= true;
				document.all("cmdToSearchClient").disabled= true;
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
		function enableControls()
		{
			var sReportType;
			sReportType = document.all("optClientwise");
			if (sReportType.checked == true)
			{
				//document.all("txtIsinNo").value= "";
				//document.all("txtIsinNo").disabled= true;
				//document.all("cmdSearchISIN").disabled= true;
				document.all("chkTextFile").checked= true;
				document.all("chkTextFile").disabled= false;
				document.all('lstAcType').disabled= true;
			}
			else
			{
				//document.all("txtIsinNo").disabled= false;
				document.all("lstAcType").disabled= false;
				document.all("chkTextFile").checked= false;
				document.all("chkTextFile").disabled= true;
			}
			
			
		}
		</script>
	</HEAD>
	<body onload="addhandlers(document.all);document.all('lstAcType').disabled= true;">
		<form id="FRM_RPT_TRN_StatementTransaction" method="post" target="RptFrame" runat="server">
			<TABLE style="WIDTH: 399px" id="Table2" border="0" cellSpacing="0" cellPadding="0" width="399">
				<TR>
					<TD><asp:label id="lblTitle" runat="server" CssClass="pagetitle" BackColor="Transparent">Statement of Holding</asp:label></TD>
				</TR>
				<TR>
					<TD><asp:label id="lblMessage" runat="server" CssClass="LabelError" Width="131px" Height="11px"></asp:label></TD>
				</TR>
			</TABLE>
			<TABLE style="BORDER-BOTTOM: 1px solid; BORDER-LEFT: 1px solid; WIDTH: 784px; HEIGHT: 152px; BORDER-TOP: 1px solid; BORDER-RIGHT: 1px solid"
				id="NewTable" border="0" cellSpacing="0" cellPadding="1" width="784">
				<TR>
					<TD style="WIDTH: 91px"><INPUT id="optClientwise" onclick="enableControls();" value="Client" CHECKED type="radio"
							name="optReportType" runat="server">Client Wise&nbsp;</TD>
					<TD style="WIDTH: 193px"><INPUT id="optISINWise" onclick="enableControls();" value="ISIN" type="radio" name="optReportType"
							runat="server">ISIN Wise</TD>
					<TD></TD>
					<TD style="WIDTH: 268px"></TD>
					<TD></TD>
				</TR>
				<TR>
					<TD style="WIDTH: 91px">Branch</TD>
					<TD style="WIDTH: 193px"><INPUT style="WIDTH: 70px; HEIGHT: 20px" id="txtBranch" class="inputtext" maxLength="6"
							name="Text2" runat="server">&nbsp; <INPUT accessKey="cmdSearchBranch" style="WIDTH: 20px; HEIGHT: 20px" id="Button1" class="inputbutton"
							onclick="cmdSearchBranch_onclick();" value="..." type="button" name="Button1" runat="server"></TD>
					<TD>Report For</TD>
					<TD style="WIDTH: 268px"><INPUT id="optClientsAll" onclick="enableGroupID();" value="optClientsAll" CHECKED type="radio"
							name="optClients" runat="server">
						<DIV style="WIDTH: 17px; DISPLAY: inline; HEIGHT: 15px" ms_positioning="FlowLayout">All</DIV>
						&nbsp; <INPUT id="optClientsGrouped" onclick="enableGroupID();" value="optClientsGrouped" type="radio"
							name="optClients" runat="server">
						<DIV style="WIDTH: 51px; DISPLAY: inline; HEIGHT: 15px" ms_positioning="FlowLayout">Grouped</DIV>
						&nbsp; <INPUT id="optClientsNonGrouped" dataSrc="optClientsNonGrouped" onclick="enableGroupID();"
							value="optClientsNonGrouped" type="radio" name="optClients" runat="server">
						<DIV style="WIDTH: 79px; DISPLAY: inline; HEIGHT: 17px" ms_positioning="FlowLayout">Non 
							Grouped</DIV>
					</TD>
					<TD><INPUT id="chkGroupWiseSort" type="checkbox" name="chkGroupWiseSort" runat="server">
						<DIV style="WIDTH: 78px; DISPLAY: inline; HEIGHT: 17px" ms_positioning="FlowLayout">Group 
							- Wise</DIV>
						<INPUT style="WIDTH: 17px; HEIGHT: 13px" id="hdnSessionUserId" size="1" type="hidden" name="Hidden1"
							runat="server"></TD>
				</TR>
				<TR>
					<TD style="WIDTH: 91px; HEIGHT: 1px">Client ID</TD>
					<TD style="WIDTH: 193px; HEIGHT: 1px"><INPUT style="WIDTH: 70px; HEIGHT: 20px" id="txtFromClientDPID" class="inputtext" readOnly
							maxLength="16" size="6" name="txtFromDPID" runat="server"> <INPUT style="WIDTH: 70px; HEIGHT: 20px" id="txtFromClient" class="inputtext" onchange="addZerosToLeft(this);CopyTo(this.value,'txtToClient');"
							maxLength="8" size="3" name="txtFromClient" runat="server"> <INPUT style="WIDTH: 20px; HEIGHT: 20px" id="cmdFromSearchClient" class="InputButton" onclick="cmdSearchClient_OnClick('FROM','ALL');"
							value="..." type="button" name="Button2"></TD>
					<TD style="HEIGHT: 1px">To</TD>
					<TD style="WIDTH: 268px; HEIGHT: 1px"><INPUT style="WIDTH: 70px; HEIGHT: 20px" id="txtToClientDPID" class="inputtext" readOnly
							maxLength="16" size="6" name="txtToClientDPID" runat="server"> <INPUT style="WIDTH: 70px; HEIGHT: 20px" id="txtToClient" class="inputtext" onchange="addZerosToLeft(this);"
							maxLength="8" size="7" name="txtToClient" runat="server"> <INPUT style="WIDTH: 20px; HEIGHT: 20px" id="cmdToSearchClient" class="InputButton" onclick="cmdSearchClient_OnClick('TO','ALL');"
							value="..." type="button" name="cmdToSearchClient"></TD>
					<TD style="HEIGHT: 1px"><INPUT id="chkPincodeWiseSort" type="checkbox" name="chkPincodeWiseSort" runat="server">
						<DIV style="WIDTH: 99px; DISPLAY: inline; HEIGHT: 15px" ms_positioning="FlowLayout">PinCode 
							- Wise</DIV>
					</TD>
				</TR>
				<TR>
					<TD style="WIDTH: 91px">Group&nbsp;ID</TD>
					<TD style="WIDTH: 193px"><INPUT style="WIDTH: 70px; HEIGHT: 20px" id="txtGroupId" class="inputtext" onchange="addZerosToLeft(this);"
							readOnly maxLength="4" size="7" name="txtGroupId" runat="server"> <INPUT style="WIDTH: 20px; HEIGHT: 20px" id="cmdGroupIdSearch" class="InputButton" disabled
							onclick="cmdGroupIdSearch_onclick();" value="..." type="button" name="cmdGroupIdSearch" runat="server"></TD>
					<TD>Date</TD>
					<TD style="WIDTH: 268px"><INPUT style="WIDTH: 77px; HEIGHT: 20px" id="txtHoldDate" class="inputtext" value="dd/mm/yyyy"
							maxLength="10" size="7" name="Text3" runat="server"></TD>
					<TD></TD>
				</TR>
				<TR>
					<TD style="WIDTH: 91px">Scheme</TD>
					<TD style="WIDTH: 193px"><INPUT style="WIDTH: 70px; HEIGHT: 20px" id="txtScheme" class="inputtext" maxLength="2"
							size="1" name="Text1" runat="server"> <INPUT accessKey="cmdSearchScheme" style="WIDTH: 20px; HEIGHT: 20px" id="cmdSearchScheme"
							class="inputbutton" onclick="cmdSearchScheme_onclick();" value="..." type="button" name="cmdSearchScheme" runat="server"></TD>
					<TD>PAN</TD>
					<TD style="WIDTH: 268px"><INPUT style="WIDTH: 104px; HEIGHT: 20px" id="txtPAN" class="inputtext" maxLength="10"
							size="12" name="txtPAN" runat="server">
					</TD>
					<TD><INPUT style="WIDTH: 15px; HEIGHT: 19px" id="DisplayType" value="VIEW" maxLength="2" size="1"
							type="hidden" name="DisplayType" runat="server"> &nbsp; <INPUT style="WIDTH: 22px; HEIGHT: 19px" id="hdnPrintedStny" value="N" maxLength="2" size="1"
							type="hidden" name="hdnPrintedStny" runat="server"> <INPUT style="WIDTH: 27px; HEIGHT: 19px" id="hdnLinesPerPage" value="70" maxLength="2"
							size="1" type="hidden" name="hdnLinesPerPage" runat="server"> <INPUT style="WIDTH: 25px; HEIGHT: 19px" id="hdnCharsPerRow" value="80" maxLength="2" size="1"
							type="hidden" name="hdnCharsPerRow" runat="server"> <INPUT style="WIDTH: 21px; HEIGHT: 19px" id="hdnLeftMargin" value="0" maxLength="2" size="1"
							type="hidden" name="hdnLeftMargin" runat="server"> <INPUT style="WIDTH: 23px; HEIGHT: 19px" id="hdnTopMargin" value="0" maxLength="2" size="1"
							type="hidden" name="hdnTopMargin" runat="server"><INPUT style="WIDTH: 15px; HEIGHT: 19px" id="ExportType" value="PDF" maxLength="2" size="1"
							type="hidden" name="ExportType" runat="server">
					</TD>
				</TR>
				<TR>
					<TD style="WIDTH: 91px">ISIN</TD>
					<TD style="WIDTH: 193px"><INPUT style="WIDTH: 90px; HEIGHT: 20px" id="txtIsinNo" class="inputtext" maxLength="12"
							size="9" name="txtIsinNo" runat="server">&nbsp;<INPUT style="WIDTH: 20px; HEIGHT: 20px" id="cmdSearchISIN" class="inputbutton" onclick="cmdSearchISIN_Onclick();"
							value="..." type="button" name="cmdSearchISIN"></TD>
					<TD>A/c Type</TD>
					<TD style="WIDTH: 268px"><SELECT style="Z-INDEX: 0; WIDTH: 193px" id="lstAcType" name="lstAcType" runat="server">
							<OPTION selected></OPTION>
						</SELECT></TD>
					<TD><INPUT style="WIDTH: 20px; HEIGHT: 19px" id="hdnInstruction" value="ACCTTRAN" maxLength="2"
							size="1" type="hidden" name="hdnRightMargin" runat="server"><INPUT style="WIDTH: 20px; HEIGHT: 19px" id="hdnCode" value="HOLDER" maxLength="2" size="1"
							type="hidden" name="hdnRightMargin" runat="server"><INPUT style="WIDTH: 20px; HEIGHT: 19px" id="hdnCtrlCSV" maxLength="2" size="1" type="hidden"
							name="hdnRightMargin" runat="server"></TD>
				</TR>
				<TR>
					<TD style="WIDTH: 91px"></TD>
					<TD style="WIDTH: 193px"><INPUT id="txtNote1" size="1" type="hidden" name="txtNote1" runat="server">
						<INPUT id="txtNote2" size="1" type="hidden" name="txtNote2" runat="server"> <INPUT id="txtNote3" size="1" type="hidden" name="txtNote3" runat="server">
						<INPUT id="txtNote4" size="1" type="hidden" name="txtNote4" runat="server"> <INPUT style="WIDTH: 20px; HEIGHT: 19px" id="hdnBottomMargin" value="0" maxLength="2" size="1"
							type="hidden" name="hdnBottomMargin" runat="server"> <INPUT style="WIDTH: 20px; HEIGHT: 19px" id="hdnRightMargin" value="0" maxLength="2" size="1"
							type="hidden" name="hdnRightMargin" runat="server"> <INPUT style="WIDTH: 20px; HEIGHT: 19px" id="hdnFormFeed" value="Y" maxLength="2" size="1"
							type="hidden" name="hdnFormFeed" runat="server"></TD>
					<TD style="TEXT-ALIGN: right" colSpan="3"><INPUT accessKey="chkTextFile" id="chkTextFile" CHECKED type="checkbox" name="chkTextFile"
							runat="server">
						<DIV style="WIDTH: 50px; DISPLAY: inline; HEIGHT: 15px" ms_positioning="FlowLayout">Text 
							File</DIV>
						&nbsp; <INPUT style="WIDTH: 80px; HEIGHT: 20px" id="cmdAddNotes" class="inputbutton" onclick="showNotesDialog();"
							value="Add Notes" type="button" name="cmdAddNotes" runat="server"> <INPUT accessKey="V" style="WIDTH: 80px; HEIGHT: 20px" id="cmdView" class="inputbutton"
							onclick="return submitMe();" value="View Report" type="submit" name="cmdView" runat="server">
						<INPUT accessKey="F" style="WIDTH: 80px; HEIGHT: 20px" id="cmdConfig" class="inputButton"
							onclick="configOnclick()" value="Configure" type="button" name="cmdConfig"> <INPUT accessKey="C" style="WIDTH: 80px; HEIGHT: 20px" id="cmdClear" class="InputButton"
							onclick="cmdClear_onClick()" value="Clear" type="button" name="cmdClear"></TD>
				</TR>
			</TABLE>
		</form>
	</body>
</HTML>
