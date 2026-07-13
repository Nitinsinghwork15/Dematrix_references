<%@ Page language="c#" Codebehind="FRM_RPT_INS_DRFInwordSlipDetails.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.Reports.FRM_RPT_INS_DRFInwordSlipDetails" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>FRM_RPT_INS_DRFInwordSlipDetails</title>
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../nsdl/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<script language="javascript">
		function ValidateInputs()
		{
		var FrmDate = document.all("txtFromDate").value;
		var ToDate = document.all("txtToDate").value;
			if(FrmDate == "dd/mm/yyyy" || ToDate=="dd/mm/yyyy")
			{
			alert("Missing Date Filter ");
			return false;
			}
			else
			{
			return true;
			}
		}
		function addhandlers(f)
		{
			for(var i = 0; i < f.length; i++)
			{
				var e = f[i];      
				if (e.name == "txtFromDate"
						|| e.name == "txtToDate" || e.name == "txtRcvdAtHOTo" || e.name == "txtRcvdAtHOFrom" || e.name == "txtauthorisedTo" || e.name == "txtauthorisedFrom") 
				{   
					e.onkeydown = new Function("date_onkeydown();");
				} 
				else if (e.name == "txtBranch")
				{
					e.onkeypress = new Function ("eventHandler('SLIP')");	
				}       
				else
				{
					e.onkeypress = new Function ("eventHandler('STRING')");	
				} 
			}
			return true;
		}
			function configOnclick()
		{
			var oArg = new Object();		 				
				oArg.topMargin = document.all("hdnTopMargin").value; 
				oArg.leftMargin = document.all("hdnLeftMargin").value;  
				oArg.colPerLine = document.all("hdnCharsPerRow").value; 
				oArg.linesPerPage  = document.all("hdnLinesPerPage").value;  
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
				oArg.rightMarginMax = 10;
				oArg.bottomMarginMax=10;			
				oArg.colPerLineMin = 85; 
				oArg.linesPerPageMin = 70 ;				
				///oArg.printedStationaryMax = 'N' ;
				oArg.topMarginMin  = 0;
				oArg.leftMarginMin = 0;	
				oArg.rightMarginMin =0;
				oArg.bottomMarginMin=0;						
				var oRetValue = window.showModalDialog("../core/POP_RPT_Config.aspx",oArg,"dialogWidth:400px;dialogHeight:300px");
				SetReportConfig(oRetValue); 	
				document.all("DisplayType").value=oRetValue.DisplayType;		
		}
		function cmdClear_onClick()
		{
			document.all("txtFromDate").value="dd/mm/yyyy"
			document.all("txtToDate").value="dd/mm/yyyy"
			document.all("txtauthorisedFrom").value="dd/mm/yyyy"
			document.all("txtauthorisedTo").value="dd/mm/yyyy"
			document.all("txtRcvdAtHOFrom").value="dd/mm/yyyy"
			document.all("txtRcvdAtHOTo").value="dd/mm/yyyy"
			document.all("txtBranch").value=""
			document.all("txtUserId").value=""
			document.all("txtFromDispatchSrNo").value=""
			document.all("txtToDispatchSrNo").value=""
		}

		function cmdSearchClient_OnClick(Dest)
		{ 
			var sUserId;
			var retVal;
			retVal = window.showModalDialog("../Core/frameUserList.htm"); 
			if(retVal == null)
				return;
			document.all("txtUserId").value=retVal.UserId;
		}
		
		function cmdSearchBranch_onclick()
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
				
				var retVal = false;
				var sYear = new String()
				var sFromDate = document.all("txtFromDate").value;
				var sToDate = document.all("txtToDate").value;
				var sAuthFromDate = document.all("txtauthorisedFrom").value;
				var sAuthToDate = document.all("txtauthorisedTo").value;
				var sRcvdFromDate = document.all("txtRcvdAtHOFrom").value;
				var sRcvdToDate = document.all("txtRcvdAtHOTo").value;
				var sDispatchSerialNoFrom = document.all("txtFromDispatchSrNo").value;
				var sDispatchSerialNoTo = document.all("txtToDispatchSrNo").value;
				
				if(sDispatchSerialNoFrom=="" && sDispatchSerialNoTo=="")
				{
					if(sFromDate == "dd/mm/yyyy" && sToDate == "dd/mm/yyyy" && sAuthFromDate == "dd/mm/yyyy" && sAuthToDate == "dd/mm/yyyy" &&  sRcvdFromDate == "dd/mm/yyyy" && sRcvdToDate == "dd/mm/yyyy")
					{
						alert("Enter either From date and To Date or \n Auth. On From and To or \n Rcvd At Ho Date From And To or \n Dispatch Serial No From And To  ");
						return false;
					}
				}
				
				if(sFromDate != "dd/mm/yyyy" && sToDate != "dd/mm/yyyy" )				
				{
				retVal = isDate(sFromDate,"dd/mm/yyyy") && isDate(sToDate,"dd/mm/yyyy") ;
							
				if(!retVal) 
				{
					alert("Enter valid date range")
				}
				if(retVal) 
				{
					sYear = sFromDate;
					if (sYear.substr(6,4)*1 < 1753)
					{
						alert("Invalid From Date");
						return false;	
					}

					
					var retValCompare = compareDates(sFromDate,sToDate);
					if(!retValCompare)
					{
					alert("Error, From Date is greater than To Date.");
					return(retValCompare);
					}
				//	var DateDiff;
				//	DateDiff=getDateDiff(sFromDate,sToDate);  
				//	if(DateDiff > 7)
				//	{
				//	alert("Date difference can not be greater than 7 days");
				//	return(false);
				//	}
					//return(true);
				  }
				}
				if(sAuthFromDate != "dd/mm/yyyy" && sAuthToDate != "dd/mm/yyyy")
				{
				  retVal = isDate(sAuthFromDate,"dd/mm/yyyy") && isDate(sAuthToDate,"dd/mm/yyyy") ;
							
				if(!retVal) 
				{
					alert("Enter valid date range")
				}
				if(retVal) 
				{
					sYear = sAuthFromDate;
					if (sYear.substr(6,4)*1 < 1753)
					{
						alert("Invalid From Date");
						return false;	
					}

					
					var retValCompare = compareDates(sAuthFromDate,sAuthToDate);
					if(!retValCompare)
					{
					alert("Error, From Date is greater than To Date.");
					return(retValCompare);
					}
				//	var DateDiff;
				//	DateDiff=getDateDiff(sAuthFromDate,sAuthToDate);  
				//	if(DateDiff > 7)
				//	{
				//	alert("Date difference can not be greater than 7 days");
				//	return(false);
				//	}
					//return(true);
				 }
				}
				
				if(sRcvdFromDate != "dd/mm/yyyy" && sRcvdToDate != "dd/mm/yyyy")
				{
					 retVal = isDate(sRcvdFromDate,"dd/mm/yyyy") && isDate(sRcvdToDate,"dd/mm/yyyy") ;
							
				if(!retVal) 
				{
					alert("Enter valid date range")
				}
				if(retVal) 
				{
					sYear = sRcvdFromDate;
					if (sYear.substr(6,4)*1 < 1753)
					{
						alert("Invalid From Date");
						return false;	
					}					
					var retValCompare = compareDates(sRcvdFromDate,sRcvdToDate);
					if(!retValCompare)
					{
					alert("Error, From Date is greater than To Date.");
					return(retValCompare);
					}
				//	var DateDiff;
				//	DateDiff=getDateDiff(sRcvdFromDate,sRcvdToDate);  
				//	if(DateDiff > 7)
				//	{
				//	alert("Date difference can not be greater than 7 days");
				//	return(false);
				//	}
					//return(true);
				 }				
				}				
				return(true);				
			}
			
		function body_onload()
		{
			var businessDate = window.parent.parent.frames("Header").document.all('lblcdslBusinessDate').innerText;
			if(document.all("txtFromDate").value == "dd/mm/yyyy")
			{
				document.all("txtFromDate").value =  businessDate;
				document.all("txtToDate").value= businessDate;
			}
			
			if(document.all("txtauthorisedFrom").value == "dd/mm/yyyy")
			{
				document.all("txtauthorisedFrom").value =  businessDate;
				document.all("txtauthorisedTo").value= businessDate;
			}
			
			if(document.all("txtRcvdAtHOFrom").value == "dd/mm/yyyy")
			{
				document.all("txtRcvdAtHOFrom").value =  businessDate;
				document.all("txtRcvdAtHOTo").value= businessDate;
			}
		}
		
		
		</script>
	</HEAD>
	<body onload="InitializeMenuArea();addhandlers(document.all);body_onload()" ms_positioning="GridLayout">
		<DIV style="BORDER-TOP-WIDTH: 1px; BORDER-LEFT-WIDTH: 1px; BORDER-LEFT-COLOR: white; LEFT: 50px; VISIBILITY: visible; BORDER-BOTTOM-WIDTH: 1px; BORDER-BOTTOM-COLOR: white; WIDTH: 95%; BORDER-TOP-COLOR: white; POSITION: absolute; TOP: 5px; BORDER-RIGHT-WIDTH: 1px; BORDER-RIGHT-COLOR: white">
			<form id="FRM_RPT_INS_DRFInwordSlipDetails" method="post" target="framex" runat="server">
				<table>
					<TR>
						<TD colSpan="3">
							<asp:label id="lblTitle" runat="server" CssClass="pagetitle" Width="226px">DRF Inward List</asp:label></TD>
					</TR>
					<TR>
						<TD colSpan="3"><asp:label id="lblMessage" runat="server" CssClass="LabelError" Width="131px"></asp:label></TD>
					</TR>
					<TR>
					</TR>
				</table>
				<TABLE id="Table1" cellPadding="1" width="536" border="0" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; WIDTH: 536px; BORDER-BOTTOM: 1px solid; HEIGHT: 128px">
					<TR>
						<TD style="WIDTH: 328px; HEIGHT: 9px">Branch</TD>
						<TD style="WIDTH: 192px; HEIGHT: 9px"><INPUT class="inputtext" id="txtBranch" style="WIDTH: 79px; HEIGHT: 20px" type="text" maxLength="6"
								size="7" name="txtBranch" runat="server">&nbsp; <INPUT class="inputbutton" id="cmdSearchBranch" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchBranch_onclick();"
								type="button" value="..." name="cmdSearchBranch"></TD>
						<TD style="WIDTH: 88px; HEIGHT: 9px">User Id</TD>
						<TD style="HEIGHT: 9px"><INPUT class="inputtext" id="txtUserId" style="WIDTH: 79px; HEIGHT: 20px" type="text" maxLength="10"
								size="7" name="txtUserId" runat="server">&nbsp; <INPUT class="InputButton" id="cmdFromSearchClient" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchClient_OnClick('FROM');"
								type="button" value="..." name="Button1"></TD>
					</TR>
					<TR>
						<TD style="WIDTH: 328px">From Date</TD>
						<TD style="WIDTH: 192px">
							<INPUT class="inputtext" id="txtFromDate" style="WIDTH: 79px; HEIGHT: 20px" type="text"
								maxLength="10" value="dd/mm/yyyy" name="txtFromDate" runat="server" size="7">&nbsp;</TD>
						<TD style="WIDTH: 88px">To&nbsp;Date&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</TD>
						<TD>
							<INPUT class="inputtext" id="txtToDate" style="WIDTH: 79px; HEIGHT: 20px" type="text" maxLength="10"
								value="dd/mm/yyyy" name="txtToDate" runat="server">&nbsp;</TD>
					</TR>
					<tr>
						<td style="WIDTH: 328px; HEIGHT: 7px">Authorised On From</td>
						<td style="WIDTH: 192px; HEIGHT: 7px"><INPUT class="inputtext" id="txtauthorisedFrom" style="WIDTH: 79px; HEIGHT: 20px" type="text"
								maxLength="10" value="dd/mm/yyyy" name="txtauthorisedFrom" runat="server"></td>
						<td style="WIDTH: 88px; HEIGHT: 7px">&nbsp;&nbsp;To
						</td>
						<td style="HEIGHT: 7px"><INPUT class="inputtext" id="txtauthorisedTo" style="WIDTH: 79px; HEIGHT: 20px" type="text"
								maxLength="10" value="dd/mm/yyyy" name="txtauthorisedTo" runat="server"></td>
					</tr>
					<TR>
						<TD style="WIDTH: 328px; HEIGHT: 15px">Received at HO Date From</TD>
						<TD style="WIDTH: 192px; HEIGHT: 15px"><INPUT class="InputText" id="txtRcvdAtHOFrom" style="WIDTH: 80px; HEIGHT: 20px" type="text"
								maxLength="10" size="8" value="dd/mm/yyyy" name="txtRcvdAtHOFrom" runat="server">&nbsp;</TD>
						<td style="WIDTH: 88px; HEIGHT: 15px">&nbsp; To</td>
						<td style="HEIGHT: 15px"><INPUT class="InputText" id="txtRcvdAtHOTo" style="WIDTH: 80px; HEIGHT: 20px" type="text"
								maxLength="10" size="8" value="dd/mm/yyyy" name="txtRcvdAtHOTo" runat="server"></td>
					</TR>
					<TR>
						<TD style="WIDTH: 328px; HEIGHT: 14px">Dispatch Sr. No From</TD>
						<TD style="WIDTH: 192px; HEIGHT: 14px"><INPUT class="inputText" id="txtFromDispatchSrNo" style="WIDTH: 116px; HEIGHT: 20px" type="text"
								maxLength="30" onchange="CopyTo(this.value,'txtToDispatchSrNo')" size="14" name="txtFromDispatchSrNo" runat="server"></TD>
						<TD style="WIDTH: 88px; HEIGHT: 14px">&nbsp; To</TD>
						<TD style="HEIGHT: 14px"><INPUT class="inputText" id="txtToDispatchSrNo" style="WIDTH: 112px; HEIGHT: 20px" type="text"
								maxLength="30" size="13" name="txtToDispatchSrNo" runat="server"></TD>
					</TR>
					<TR>
						<TD style="WIDTH: 328px; HEIGHT: 7px">Status</TD>
						<TD style="WIDTH: 192px"><asp:dropdownlist id=lstStatus runat="server" Width="168px" Height="20px" DataValueField="STATUS_CODE" DataTextField="DESCRIPTION" DataSource="<%# oDVTransactionStatus %>">
							</asp:dropdownlist></TD>
					</TR>
					<TR>
						<TD align="right" colSpan="4">
							<INPUT id="hdnSessionUserId" style="WIDTH: 11px; HEIGHT: 19px" type="hidden" size="1" name="hdnSessionUserId"
								runat="server"> <INPUT id="hdnCharsPerRow" style="WIDTH: 21px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="125" name="hdnCharsPerRow" runat="server"> <INPUT id="hdnPrintedStny" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="N" name="hdnPrintedStny" runat="server"> <INPUT id="hdnLeftMargin" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnLeftMargin" runat="server"> <INPUT id="hdnLinesPerPage" style="WIDTH: 21px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="70" name="hdnLinesPerPage" runat="server"> <INPUT id="hdnRightMargin" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" value="0"
								name="hdnRightMargin" runat="server"> <INPUT id="hdnTopMargin" style="WIDTH: 17px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnTopMargin" runat="server"> <INPUT id="hdnBottomMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnBottomMargin" runat="server"> <INPUT id="hdnFormFeed" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="Y" name="hdnFormFeed" runat="server"> <INPUT id="chkTextFile" type="checkbox" CHECKED name="chkTextFile" runat="server" disabled>Text 
							File&nbsp; <INPUT class="inputbutton" id="cmdView" style="WIDTH: 80px; HEIGHT: 20px" accessKey="v"
								type="submit" value="View Report" name="cmdView" runat="server" onclick="return submitMe();">
							<INPUT class="inputButton" id="cmdConfig" style="WIDTH: 80px; HEIGHT: 20px" onclick="configOnclick()"
								type="button" value="Configure" name="cmdConfig" accessKey="f"> <INPUT class="inputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="C"
								onclick="cmdClear_onClick()" type="button" value="Clear" name="cmdClear"><INPUT id="DisplayType" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								name="DisplayType" runat="server" value="VIEW"></TD>
					</TR>
				</TABLE>
			</form>
		</DIV>
		<IFRAME style="DISPLAY: none; Z-INDEX: 102; LEFT: 148px; WIDTH: 300px; POSITION: absolute; TOP: 196px; HEIGHT: 63px"
			name="framex"></IFRAME>
	</body>
</HTML>
