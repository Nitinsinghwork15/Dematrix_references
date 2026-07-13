<%@ Page language="c#" Codebehind="FRM_RPT_INS_DRFInwordSlipDetails.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.Reports.FRM_RPT_INS_DRFInwordSlipDetails" %>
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
				if (e.name == "txtFromDate"	|| e.name == "txtToDate" || e.name== "txtRcvdAtHOFrom" || e.name== "txtRcvdAtHOTo" ) 
				{   
					e.onkeydown = new Function("date_onkeydown();");
				} 
				else if (e.name == "txtauthorisedFrom"	|| e.name == "txtauthorisedTo" ) 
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
			document.all("txtFromDate").value="dd/mm/yyyy";
			document.all("txtToDate").value="dd/mm/yyyy";
			document.all("txtBranch").value="";
			document.all("txtUserId").value="";
			document.all("txtauthorisedFrom").value ="dd/mm/yyyy";
			document.all("txtauthorisedTo").value ="dd/mm/yyyy";
			document.all("txtFromDispatchSrNo").value="";
			document.all("txtToDispatchSrNo").value="";
			document.all("txtRcvdAtHOFrom").value ="dd/mm/yyyy";
			document.all("txtRcvdAtHOTo").value ="dd/mm/yyyy";
			document.all("lstStatus").value="";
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
				var retVal1 = false;
				
				var sYear = new String()
				var sFromDate = document.all("txtFromDate").value;
				var sToDate = document.all("txtToDate").value;
				
				var sFromRcvdAtHoDate = document.all("txtRcvdAtHOFrom").value;
				var sToRcvdAtHoDate = document.all("txtRcvdAtHOTo").value;
				
				retVal = isDate(sFromDate,"dd/MM/yyyy") 
						&& isDate(sToDate,"dd/MM/yyyy") ;
						
				retVal1 = isDate(sFromRcvdAtHoDate,"dd/MM/yyyy") 
						&& isDate(sToRcvdAtHoDate,"dd/MM/yyyy") ;
						
				
				
				if(document.all("txtFromDispatchSrNo").value == "" && document.all("txtToDispatchSrNo").value !="")
				{
					alert("Enter valid dispatch serial number range.");
					return false;
				}
				
				if(document.all("txtFromDispatchSrNo").value != "" && document.all("txtToDispatchSrNo").value =="")
				{
					alert("Enter valid dispatch serial number range.");
					return false;
				}
				if(document.all("txtFromDispatchSrNo").value != "" && document.all("txtToDispatchSrNo").value != "" )
				{
					if(parseInt(document.all("txtFromDispatchSrNo").value) > parseInt(document.all("txtToDispatchSrNo").value) )
					{
						alert("From dispatch serial number can not be greater than To dispatch serial number.");
						return false;
					}
				}
				/*if(!retVal ) 
				{
					alert("Enter valid date range")
					return false;
				}*/
				
				if(retVal == false && retVal1 == false )
				{
					alert("Please enter From To Date or Received At Ho Date Range.");
					return false;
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
					return false;
					}
					
					var DateDiff;
					DateDiff=getDateDiff(sFromDate,sToDate);  
					if(DateDiff > 7)
					{
					alert("Date difference can not be greater than 7 days");
					return(false);
					}
					return(true);
				}
				
				return  true;
				
			}
		function SetBusinessDate()
		{		
		var businessdate=window.parent.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;
		if(document.all("txtFromDate").value == "dd/mm/yyyy")
			document.all("txtFromDate").value = businessdate ;
		if(document.all("txtToDate").value == "dd/mm/yyyy")
			document.all("txtToDate").value =businessdate ;
		}
		
		</script>
	</HEAD>
	<body onload="InitializeMenuArea();addhandlers(document.all);SetBusinessDate()" ms_positioning="GridLayout">
		<DIV style="BORDER-TOP-WIDTH: 1px; BORDER-LEFT-WIDTH: 1px; BORDER-LEFT-COLOR: white; LEFT: 50px; VISIBILITY: visible; BORDER-BOTTOM-WIDTH: 1px; BORDER-BOTTOM-COLOR: white; WIDTH: 95%; BORDER-TOP-COLOR: white; POSITION: absolute; TOP: 5px; HEIGHT: 176px; BORDER-RIGHT-WIDTH: 1px; BORDER-RIGHT-COLOR: white">
			<form id="FRM_RPT_INS_DRFInwordSlipDetails" method="post" target="framex" runat="server">
				<table>
					<TR>
						<TD colSpan="3"><asp:label id="lblTitle" runat="server" CssClass="pagetitle" Width="226px">DRF Inward List</asp:label></TD>
					</TR>
					<TR>
						<TD colSpan="3"><asp:label id="lblMessage" runat="server" CssClass="LabelError" Width="131px"></asp:label></TD>
					</TR>
					<TR>
					</TR>
				</table>
				<TABLE id="Table1" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; WIDTH: 464px; BORDER-BOTTOM: 1px solid; HEIGHT: 152px"
					cellPadding="1" width="464" border="0">
					<TR>
						<TD style="WIDTH: 77px; HEIGHT: 15px">Branch</TD>
						<TD style="WIDTH: 107px; HEIGHT: 15px"><asp:textbox id="txtBranch" onblur="addZerosToLeft(this)" tabIndex="1" runat="server" CssClass="inputtext"
								Width="80px" MaxLength="6" Height="20px"></asp:textbox>&nbsp;<INPUT class="inputbutton" id="cmdSearchBranch" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchBranch_onclick();"
								type="button" value="..." name="cmdSearchBranch"></TD>
						<TD style="WIDTH: 56px; HEIGHT: 15px">&nbsp;&nbsp;User Id</TD>
						<TD style="WIDTH: 113px; HEIGHT: 15px"><asp:textbox id="txtUserId" tabIndex="3" runat="server" CssClass="inputtext" Width="78px" MaxLength="8"
								Height="20px" Columns="14"></asp:textbox>&nbsp;<INPUT class="InputButton" id="cmdFromSearchClient" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchClient_OnClick('FROM');"
								type="button" value="..." name="Button1"></TD>
					</TR>
					<TR>
						<TD style="WIDTH: 77px; HEIGHT: 16px">From Date</TD>
						<TD style="WIDTH: 107px; HEIGHT: 16px"><INPUT class="inputtext" id="txtFromDate" style="WIDTH: 79px; HEIGHT: 20px" type="text"
								maxLength="10" size="7" value="dd/mm/yyyy" name="txtFromDate" runat="server">&nbsp;</TD>
						<TD style="WIDTH: 56px; HEIGHT: 16px">&nbsp;&nbsp;To&nbsp;Date&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</TD>
						<TD style="HEIGHT: 16px"><INPUT class="inputtext" id="txtToDate" style="WIDTH: 79px; HEIGHT: 20px" type="text" maxLength="10"
								value="dd/mm/yyyy" name="txtToDate" runat="server">&nbsp;&nbsp;</TD>
					</TR>
					<tr>
						<td style="HEIGHT: 10px">Authorised On From</td>
						<td style="WIDTH: 107px; HEIGHT: 10px"><INPUT class="inputtext" id="txtauthorisedFrom" style="WIDTH: 79px; HEIGHT: 20px" type="text"
								maxLength="10" value="dd/mm/yyyy" name="txtauthorisedFrom" runat="server"></td>
						<td style="WIDTH: 56px; HEIGHT: 10px">&nbsp;&nbsp;To
						</td>
						<td style="HEIGHT: 10px"><INPUT class="inputtext" id="txtauthorisedTo" style="WIDTH: 79px; HEIGHT: 20px" type="text"
								maxLength="10" value="dd/mm/yyyy" name="txtauthorisedTo" runat="server"></td>
					</tr>
					<TR>
						<TD style="HEIGHT: 14px">Received at HO Date From</TD>
						<TD style="WIDTH: 107px; HEIGHT: 14px"><INPUT class="InputText" id="txtRcvdAtHOFrom" style="WIDTH: 80px; HEIGHT: 20px" type="text"
								maxLength="10" size="8" value="dd/mm/yyyy" name="txtRcvdAtHOFrom" runat="server">&nbsp;</TD>
						<td style="WIDTH: 56px; HEIGHT: 14px">&nbsp; To</td>
						<td style="HEIGHT: 14px"><INPUT class="InputText" id="txtRcvdAtHOTo" style="WIDTH: 80px; HEIGHT: 20px" type="text"
								maxLength="10" size="8" value="dd/mm/yyyy" name="txtRcvdAtHOTo" runat="server"></td>
					</TR>
					<TR>
						<TD style="HEIGHT: 14px">Dispatch Sr. No From</TD>
						<TD style="WIDTH: 107px; HEIGHT: 14px"><INPUT class="inputText" id="txtFromDispatchSrNo" style="WIDTH: 80px; HEIGHT: 20px" type="text"
								maxLength="8" onchange="CopyTo(this.value,'txtToDispatchSrNo')" size="9" name="txtFromDispatchSrNo" runat="server"></TD>
						<TD style="WIDTH: 56px; HEIGHT: 14px">&nbsp; To</TD>
						<TD style="HEIGHT: 14px"><INPUT class="inputText" id="txtToDispatchSrNo" style="WIDTH: 80px; HEIGHT: 20px" type="text"
								maxLength="8" size="8" name="txtToDispatchSrNo" runat="server"></TD>
					</TR>
					<TR>
						<TD style="WIDTH: 52px; HEIGHT: 7px">Status</TD>
						<TD style="WIDTH: 177px; HEIGHT: 7px" colSpan="2"><asp:dropdownlist id=lstStatus runat="server" Width="168px" Height="20px" DataValueField="STATUS_CODE" DataTextField="DESCRIPTION" DataSource="<%# oDVTransactionStatus %>">
							</asp:dropdownlist></TD>
					</TR>
					<tr>
						<td colSpan="5"><INPUT id="Hidden1" style="WIDTH: 21px; HEIGHT: 20px" type="hidden" size="1" name="Hidden1"
								runat="server"> <INPUT id="hdnSessionUserId" style="WIDTH: 11px; HEIGHT: 19px" type="hidden" size="1" name="hdnSessionUserId"
								runat="server"> <INPUT id="hdnCharsPerRow" style="WIDTH: 21px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="152" name="hdnCharsPerRow" runat="server"> <INPUT id="hdnPrintedStny" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="N" name="hdnPrintedStny" runat="server"> <INPUT id="hdnLeftMargin" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnLeftMargin" runat="server"> <INPUT id="hdnLinesPerPage" style="WIDTH: 21px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="70" name="hdnLinesPerPage" runat="server"> <INPUT id="hdnRightMargin" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" value="0"
								name="hdnRightMargin" runat="server"> <INPUT id="hdnTopMargin" style="WIDTH: 17px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnTopMargin" runat="server"> <INPUT id="hdnBottomMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnBottomMargin" runat="server"> <INPUT id="hdnFormFeed" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="Y" name="hdnFormFeed" runat="server"> <INPUT id="DisplayType" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="VIEW" name="DisplayType" runat="server"><INPUT id="chkTextFile" disabled type="checkbox" CHECKED name="chkTextFile" runat="server">Text 
							File&nbsp; <INPUT class="inputbutton" id="cmdView" style="WIDTH: 80px; HEIGHT: 20px" accessKey="v"
								onclick=" return submitMe()" type="submit" value="View Report" name="cmdView" runat="server">
							<INPUT class="inputButton" id="cmdConfig" style="WIDTH: 80px; HEIGHT: 20px" accessKey="f"
								onclick="configOnclick()" type="button" value="Configure" name="cmdConfig"> <INPUT class="inputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="C"
								onclick="cmdClear_onClick()" type="button" value="Clear" name="cmdClear"></td>
					</tr>
				</TABLE>
			</form>
		</DIV>
		<IFRAME style="DISPLAY: none; Z-INDEX: 102; LEFT: 88px; WIDTH: 300px; POSITION: absolute; TOP: 264px; HEIGHT: 63px"
			name="framex"></IFRAME>
	</body>
</HTML>
