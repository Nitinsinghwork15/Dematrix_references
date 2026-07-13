<%@ Page language="c#" Codebehind="FRM_RPT_INS_InwardSlip.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.FRM_RPT_INS_InwardSlip" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
  <HEAD>
		<title>FRM_RPT_INS_InwardSlip</title>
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
		
	function cmdView_onClick()
	{
		var sError = "";
		if(!submitMe())
		{
			return false;
		}
		
		
		/*if(document.all("txtClientId").value == "")
		{
			if((document.all("txtFromDate").value =="dd/mm/yyyy") && (document.all("txtToDate").value =="dd/mm/yyyy"))
			{
				if((document.all("txtFromDate").value =="dd/mm/yyyy") && (document.all("txtToDate").value =="dd/mm/yyyy"))
				{
					sError = sError +"Enter atleast Client Id,Execution Date or Process Date.\n";
				}
			}
		}
		
		if(document.all("txtFromCId").value != "")
		{
			if(document.all("txtFromCId").value.length != 8)
			{
				sError = sError +"Please Enter 8 digit Client Id.\n";
			}
		}
		
		if((document.all("txtFromDate").value !="dd/mm/yyyy") && (document.all("txtToDate").value !="dd/mm/yyyy"))
		{
			var retValCompare = compareDates(document.all("txtFromDate").value,document.all("txtToDate").value);
			if(!retValCompare)
			{
				sError = sError + "From Execution Date is greater than To Execution Date.\n";
			}
		}
		
		if ((document.all("txtFromDate").value =="dd/mm/yyyy") && (document.all("txtToDate").value !="dd/mm/yyyy"))
		{
			sError = sError +"Enter valid Execution Date range.\n";
		}
		if ((document.all("txtFromDate").value !="dd/mm/yyyy") && (document.all("txtToDate").value =="dd/mm/yyyy"))
		{
			sError = sError +"Enter valid Execution Date range.\n";
		}
		
		if((document.all("txtProcessFromDate").value !="dd/mm/yyyy") && (document.all("txtProcessToDate").value !="dd/mm/yyyy"))
		{
			var retValCompare = compareDates(document.all("txtProcessFromDate").value,document.all("txtProcessToDate").value);
			if(!retValCompare)
			{
				sError = sError + "From Process Date is greater than To Execution Date.\n";
			}
		}
		
		if ((document.all("txtProcessFromDate").value =="dd/mm/yyyy") && (document.all("txtProcessToDate").value !="dd/mm/yyyy"))
		{
			sError = sError +"Enter valid Process Date range.\n";
		}
		if ((document.all("txtProcessFromDate").value !="dd/mm/yyyy") && (document.all("txtProcessToDate").value =="dd/mm/yyyy"))
		{
			sError = sError +"Enter valid Process Date range.\n";
		}
		
		if(sError != "")
		{
			alert(sError);
			return false;
		}*/
			//Get_DP_Details();
			
			if(!document.all("chkTextFile").checked)
			{
				var ExpType="";
				ExpType=document.all("ExportType").value;
				var xml1="";
				
				var FClientId="";
				var FClientDesc="";
				var TClientId="";
				var TClientIdDesc="";
				var LocationId="";
				var LocationIdDesc="";
				
				var FromDate="";
				var DateFromDesc="";
				var DateToDesc="";
				var ToDate="";
				var ExecFromDate="";
				var ExecFromDateDesc="";
				var ExecToDate="";
				var ExecToDateDesc="";
				var sIsLate="";
				var ReceiptMode="";
				var sHOReceiptStatus="";
				var InstCode="";
				var ViewMode="";
				var sIsLate="";
				
				Display=document.all("DisplayType").value;
				
				if(document.all("txtLocation").value!="")
				{
					LocationId= document.all("txtLocation").value;
					LocationIdDesc = document.all("txtLocation").value;
				}
				else
				{
					LocationId="ALL";
					LocationIdDesc ="ALL";
				}
				
				if(document.all("txtFromCId").value!="")
				{
					FClientId= document.all("txtFromCId").value;
					FClientDesc = document.all("txtFromCId").value;
				}
				else
				{
					FClientId="NULL";
					FClientDesc ="ALL";
				}
				
				if(document.all("txtToCId").value!="")
				{
					TClientId= document.all("txtToCId").value;
					TClientIdDesc = document.all("txtToCId").value;
				}
				else
				{
					TClientId="NULL";
					TClientIdDesc ="ALL";
				}
				
				InstCode=document.all("lstInstructionType").value;
				ReceiptMode=document.all("lstInstRcptMode").value;
				if(ReceiptMode=="All")
				{
					ReceiptMode="NULL";
				}
				sHOReceiptStatus=document.all("lstRcvdAtHo").value;
				if(document.all("chkavailable").checked)
				{
					ViewMode="Available";
				}
				else
				{
					ViewMode="All";
				}
				//chkLateInst
				if(document.all("chkLateInst").checked)
				{
					sIsLate="Y";
				}
				else
				{
					sIsLate="All";
				}
				
				if(document.all("txtFromDate").value =="dd/mm/yyyy")
				{
					FromDate="NULL";
					DateFromDesc="ALL";
				}
				else
				{
					FromDate=document.all("txtFromDate").value;
					DateFromDesc=document.all("txtFromDate").value;
				}
				if(document.all("txtToDate").value =="dd/mm/yyyy")
				{
					ToDate="NULL";
					DateToDesc="ALL";
				}
				else
				{
					ToDate=document.all("txtToDate").value;
					DateToDesc =document.all("txtToDate").value;
				}
				
				if(document.all("txtExeDtFrom").value =="dd/mm/yyyy")
				{
					ExecFromDate="NULL";
					ExecFromDateDesc="ALL";
				}
				else
				{
					ExecFromDate=document.all("txtExeDtFrom").value;
					ExecFromDateDesc=document.all("txtExeDtFrom").value;
				}
				if(document.all("txtExeDtTo").value =="dd/mm/yyyy")
				{
					ExecToDate="NULL";
					ExecToDateDesc="ALL";
				}
				else
				{
					ExecToDate=document.all("txtExeDtTo").value;
					ExecToDateDesc =document.all("txtExeDtTo").value;
				}
				
				xml1 += "<REQUEST>";
				xml1 += "<REPORT REPORTNAME=\"XYZ\" EXPORTTYPE=\"";
				if(ExpType=="EXCEL")
				{
					ExpType="EXCELRECORD";
				}
				xml1 +=ExpType;
				xml1 +="\" RPTNAME=\"RPT_INWARD_SLIP.rpt\">";
				xml1 += "<PARAMETERS>";
				xml1 += "<PARAM NAME=\"@LOCATION_ID\" VALUE=\"" + LocationId + "\" TYPE=\"STRING\" SIZE=\"6\" />";
				xml1 += "<PARAM NAME=\"@FROM_DATE\" VALUE=\"" + FromDate + "\" TYPE=\"DATETIME\" SIZE=\"8\" />";
				xml1 += "<PARAM NAME=\"@TO_DATE\" VALUE=\"" + ToDate + "\" TYPE=\"DATETIME\" SIZE=\"8\" />";
				xml1 += "<PARAM NAME=\"@INST_CODE\" VALUE=\"" + InstCode + "\" TYPE=\"STRING\" SIZE=\"3\" />";
				xml1 += "<PARAM NAME=\"@EXE_FROM_DATE\" VALUE=\"" + ExecFromDate + "\" TYPE=\"DATETIME\" SIZE=\"8\" />";
				xml1 += "<PARAM NAME=\"@EXE_TO_DATE\" VALUE=\"" + ExecToDate + "\" TYPE=\"DATETIME\" SIZE=\"8\" />";
				xml1 += "<PARAM NAME=\"@FROM_CLIENTID\" VALUE=\"" + FClientId + "\" TYPE=\"INT\" SIZE=\"4\" />";
				xml1 += "<PARAM NAME=\"@TO_CLIENTID\" VALUE=\"" + TClientId + "\" TYPE=\"INT\" SIZE=\"4\" />";
				xml1 += "<PARAM NAME=\"@isLate\" VALUE=\"" + sIsLate + "\" TYPE=\"STRING\" SIZE=\"10\" />";
				xml1 += "<PARAM NAME=\"@ReceiveMode\" VALUE=\"" + ReceiptMode + "\" TYPE=\"STRING\" SIZE=\"5\" />";
				xml1 += "<PARAM NAME=\"@ViewMode\" VALUE=\"" + ViewMode + "\" TYPE=\"STRING\" SIZE=\"10\" />";
				xml1 += "<PARAM NAME=\"@HOReceiptStatus\" VALUE=\"" + sHOReceiptStatus + "\" TYPE=\"STRING\" SIZE=\"10\" />";
				xml1 += "</PARAMETERS>";
				xml1 += "<FORMULAFIELDS>";
				
			
				xml1 += "<FRMFLD NAME=\"sclients\" VALUE=\""+FClientDesc+"\" />";
				xml1 += "<FRMFLD NAME=\"sToClient\" VALUE=\""+TClientIdDesc+"\" />";
				xml1 += "<FRMFLD NAME=\"sfromdate\" VALUE=\""+DateFromDesc+"\" />";
				xml1 += "<FRMFLD NAME=\"stodate\" VALUE=\""+DateToDesc+"\" />";
				//xml1 += "<FRMFLD NAME=\"FExecDate\" VALUE=\""+DateFromDesc+"\" />"; 
				//xml1 += "<FRMFLD NAME=\"TExecDate\" VALUE=\""+DateToDesc+"\" />"; 
				xml1 += "<FRMFLD NAME=\"slocation\" VALUE=\""+LocationIdDesc+"\" />"; 
				//xml1 += "<FRMFLD NAME=\"TProcessDate\" VALUE=\""+ProcessToDateDesc+"\" />"; 
				xml1 += "</FORMULAFIELDS>";
				xml1 += "<DISPLAYSETTING TYPE=\""+Display+"\" />";
				xml1 += "</REPORT>";
				xml1 += "</REQUEST>";
				//alert(xml1);
				document.all("Rptxml").value = escape(xml1);
				return true	;
		}
		else
		{
			return true	;
		}
	}
	
		function ClearFilter()
		{
			
			document.all("txtLocationName").value ="";
			
			document.all("txtLocation").value ="";
			
			document.all("txtFromCId").value=""; 
			
			document.all("txtToCId").value=""; 
			
			document.all("txtExeDtFrom").value="dd/mm/yyyy"; 
			document.all("txtExeDtTo").value="dd/mm/yyyy"; 
			document.all("txtFromDate").value="dd/mm/yyyy"; 
			document.all("txtToDate").value="dd/mm/yyyy";
			document.all("lstInstructionType").selectedIndex= 0; 
						
		}
		
		function addhandlers(f)
		{  
			
			for(var i = 0; i < f.length; i++)
			{
				var e = f[i];      
				if (e.name == "txtFromDate"
						|| e.name == "txtToDate" || e.name == "txtExeDtFrom"
						|| e.name == "txtExeDtTo"
						) 
				{   
					e.onkeydown = new Function("date_onkeydown();");
				}
				if(e.name == "txtLocation")
				{
				e.onkeypress = new Function ("eventHandler('FILTER')") ;	
				}  
				if(e.name == "txtLocation" || e.name == "txtFromCId" || e.name == "txtToCId")
				{
				e.onkeypress = new Function ("eventHandler('NUMBER', '')") ;	
				}  
			}
			 
			return true;
		}

		function cmdSearchLocations_onclick() 
		{
			var sUserId; 
			sUserId = document.all("hdnSessionUserId").value; 
			var retVal;
			retVal = window.showModalDialog("../Core/frameLocationHelpList.htm"); 
			if(retVal != null)
			{	
			document.all("txtLocation").value=retVal.LocationId; 
			document.all("txtLocationName").value=retVal.LocationName; 
			}
 
        }
        
 		function submitMe()
			{
				var retValCommon = false;
				var retVal = false;
				var retValExe = false;
				var sFromDate = document.all("txtFromDate").value;
				var sToDate = document.all("txtToDate").value;
				var sFromExe = document.all("txtExeDtFrom").value;
				var sToExe = document.all("txtExeDtTo").value;

				if(sFromDate == "dd/mm/yyyy" && sToDate == "dd/mm/yyyy") 
				{
					retVal=false;
					alert("Date From and Date to cannot be empty");
					return(retVal);
					
				}
				else
				{
					retVal = isDate(sFromDate,"dd/MM/yyyy") 
								&& isDate(sToDate,"dd/MM/yyyy");
					
					if(!retVal)
					{
						alert("Invalid Date");
						return(retVal);
					}
					
				}
				if(sFromExe != "dd/mm/yyyy" || sToExe != "dd/mm/yyyy") 
				{
					retValExe = isDate(sFromExe,"dd/MM/yyyy") 
								&& isDate(sToExe,"dd/MM/yyyy");
					if(!retValExe)
					{
						alert("Invalid Date");
						return(retValExe);
					}
				}
				
				/*
				if(!retVal) 
				{
					retValCommon = retVal;
					alert("Enter valid date range")
				}
				if(!retValExe) 
				{
					retValCommon = retValExe;
					alert("Enter valid date range")
				}
*/				
				
				if(retVal) 
				{
					//retValCommon = retVal;
					var retValCompare = compareDates(sFromDate,sToDate);
				
					if(!retValCompare)
					{
					alert("Error, From Date is greater than To Date.");
					return(retValCompare);
					}
				}
				
				if(retValExe) 
				{
					//retValCommon = retValExe;
					var retValCompare = compareDates(sFromExe,sToExe);
				
					if(!retValCompare)
					{
						alert("Error, Execution From Date is greater than Execution To Date.");
						return(retValCompare);
					}
				}
				
				return(true);

			}
			
			function body_onload()
			{
				
				var businessdate = window.parent.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;
				document.all("txtFromDate").value = businessdate ;
				document.all("txtToDate").value =businessdate ;
				
			}

		</script>
</HEAD>
	<body language="javascript" onload="InitializeMenuArea();addhandlers(document.all);body_onload()">
		<DIV style="LEFT: 50px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 5px">
			<form id="FRM_RPT_INS_InwardSlip" method="post" target="rptFrm" runat="server">
				<table>
					<TR>
						<TD><asp:label id="lblTitle" runat="server" BackColor="Transparent" Width="264px" CssClass="pagetitle">Inward Slips Report</asp:label></TD>
					</TR>
					<TR>
						<TD><asp:label id="lblMessage" runat="server" Width="131px" CssClass="LabelError"></asp:label></TD>
					</TR>
				</table>
				<TABLE id="Table1" cellSpacing="0" cellPadding="1" width="517" border="0" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; WIDTH: 517px; BORDER-BOTTOM: 1px solid; HEIGHT: 174px">
					<TR>
						<TD style="HEIGHT: 30px">Location&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<INPUT id="hdnSessionUserId" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="hdnSessionUserId"
								runat="server"></TD>
						<TD style="HEIGHT: 30px">
							<INPUT class="inputtext" id="txtLocation" style="WIDTH: 110px; HEIGHT: 20px" type="text"
								maxLength="6" size="13" name="txtLocation" runat="server" onchange="ClearDescription('txtLocationName');">
							<INPUT class="inputbutton" id="cmdSearchLocations" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchLocations_onclick()"
								type="button" value="..." name="cmdSearchLocations" runat="server">&nbsp; <INPUT class="inputtext" id="txtLocationName" style="WIDTH: 191px; HEIGHT: 20px" readOnly type="text" maxLength="15" size="26" name="txtLocationName" runat="server"></TD>
					</TR>
					<TR>
						<TD style="HEIGHT: 26px">Client Id From</TD>
						<TD style="HEIGHT: 26px">
							<INPUT id="txtFromCId" onchange="CopyTo(this.value,'txtToCId');" type="text" runat="server"
								class="inputtext" style="WIDTH: 66px; HEIGHT: 19px" maxLength="8" size="5">&nbsp;to
							<INPUT id="txtToCId" type="text" runat="server" class="inputtext" style="WIDTH: 65px; HEIGHT: 19px"
								maxLength="8" size="5"></TD>
					</TR>
					<TR>
						<TD style="HEIGHT: 26px">Instruction</TD>
						<TD style="HEIGHT: 26px"><SELECT id="lstInstructionType" style="WIDTH: 173px; HEIGHT: 20px" name="lstInstructionType"
								runat="server"></SELECT>&nbsp; <INPUT id="chkLateInst" type="checkbox" runat="server">&nbsp;Late 
							Instructions</TD>
					</TR>
					<TR>
						<TD style="HEIGHT: 26px">Receipt Mode</TD>
						<TD style="HEIGHT: 26px">
							<SELECT id="lstInstRcptMode" name="lstInstRcptMode"
								runat="server">
								<OPTION value="All" selected>All</OPTION>
								<OPTION value="0">By Hand</OPTION>
								<OPTION value="1">By Fax</OPTION>
							</SELECT>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
							<INPUT id="chkavailable" type="checkbox" name="chkavailable" runat="server">Available 
							Slips only&nbsp;</TD>
					</TR>
					<TR>
						<TD style="WIDTH: 93px">Received At Ho</TD>
						<TD><SELECT id="lstRcvdAtHo" style="WIDTH: 156px" name="lstRcvdAtHo" runat="server">
								<OPTION value="All" selected>All</OPTION>
								<OPTION value="Y">Received At Ho</OPTION>
								<OPTION value="N">Not Received At Ho</OPTION>
							</SELECT>
						</TD>
					</TR>
					<TR>
						<TD style="HEIGHT: 26px">Execution Date From</TD>
						<TD style="HEIGHT: 26px">
							<INPUT id="txtExeDtFrom" type="text" runat="server" class="inputtext" style="WIDTH: 81px; HEIGHT: 19px"
								maxLength="10" size="8" value="dd/mm/yyyy">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 
							To <INPUT id="txtExeDtTo" type="text" runat="server" class="inputtext" style="WIDTH: 80px; HEIGHT: 19px"
								maxLength="10" size="8" value="dd/mm/yyyy"></TD>
					</TR>
					<TR>
						<TD style="HEIGHT: 26px">Date&nbsp;From
						</TD>
						<TD style="HEIGHT: 26px">
							<INPUT class="InputText" id="txtFromDate" style="WIDTH: 80px; HEIGHT: 20px" type="text"
								maxLength="10" size="8" value="dd/mm/yyyy" name="txtFromDate" runat="server">&nbsp;
							<DIV style="DISPLAY: inline; WIDTH: 9px; COLOR: red; HEIGHT: 15px" ms_positioning="FlowLayout">*</DIV>
							&nbsp; To <INPUT class="InputText" id="txtToDate" style="WIDTH: 81px; HEIGHT: 20px" type="text" maxLength="10"
								size="8" value="dd/mm/yyyy" name="txtToDate" runat="server">&nbsp;
							<DIV style="DISPLAY: inline; WIDTH: 9px; COLOR: red; HEIGHT: 15px" ms_positioning="FlowLayout">*</DIV>
						</TD>
					</TR>
					<TR>
						<TD style="HEIGHT: 26px"></TD>
						<TD style="HEIGHT: 26px"></TD>
					</TR>
					<TR>
						<TD colSpan="2" align="right"><INPUT id=RptXml 
      style="WIDTH: 32px; HEIGHT: 19px" type=hidden size=1 name=RptXml 
      runat="server">
							<INPUT id="hdnLeftMargin" style="WIDTH: 14px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnLeftMargin" runat="server"> <INPUT id="hdnLinesPerPage" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="75" name="hdnLinesPerPage" runat="server"> <INPUT id="hdnPrintedStny" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="N" name="hdnPrintedStny" runat="server"> <INPUT id="hdnCharsPerRow" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="110" name="hdnCharsPerRow" runat="server"> <INPUT id="hdnTopMargin" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="2" name="hdnTopMargin" runat="server"> <INPUT id="hdnBottomMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnBottomMargin" runat="server"> <INPUT id="hdnRightMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnRightMargin" runat="server"> <INPUT id="hdnFormFeed" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="Y" name="hdnFormFeed" runat="server"><INPUT id="DisplayType" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								name="DisplayType" runat="server" value="VIEW"><INPUT id="ExportType" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="PDF" name="ExportType" runat="server">
							<asp:checkbox id="chkTextFile" runat="server" Width="68px" Text="Text File" Checked="True"></asp:checkbox><INPUT class="InputButton" id="cmdView" style="WIDTH: 88px; HEIGHT: 20px" onclick="return cmdView_onClick();"
								tabIndex="9" type="submit" value="View Report" name="cmdView" runat="server">&nbsp;
							<INPUT class="inputButton" id="cmdConfig" style="WIDTH: 80px; HEIGHT: 20px" onclick="configOnclick()"
								type="button" value="Configure" name="cmdConfig" accessKey="F"> <INPUT class="inputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="C"
								onclick="ClearFilter()" type="button" value="Clear" name="cmdClear"></TD>
					</TR>
				</TABLE>
			</form>
		</DIV>
		&nbsp; <IFRAME style="DISPLAY: none; WIDTH: 300px; HEIGHT: 10px" name="rptFrm"></IFRAME>
	</body>
</HTML>
