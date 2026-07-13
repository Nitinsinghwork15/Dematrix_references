<%@ Page language="c#" Codebehind="FRM_RPT_INS_LateInstructions.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.Reports.FRM_RPT_INS_LateInstructions" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>FRM_RPT_INS_LateInstructions</title>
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
		function cmdClearOnclick()
		{
			document.all("txtLocation").value  = "";
			document.all("txtLocationName").value  = "";
			document.all("txtCharge").value  = "";
			document.all("txtFromDate").value  = "dd/mm/yyyy";
			document.all("txtToDate").value  = "dd/mm/yyyy";
			document.all("txtFromExecutionDate").value  = "dd/mm/yyyy";
			document.all("txtToExecutionDate").value  = "dd/mm/yyyy";
		}
		function onbodyload()
		{
			var businessdate = window.parent.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;

			if(document.all("txtFromExecutionDate").value == "dd/mm/yyyy")
				document.all("txtFromExecutionDate").value = businessdate ;
			if(document.all("txtToExecutionDate").value == "dd/mm/yyyy")
				document.all("txtToExecutionDate").value =businessdate ;	
		}
		function configOnclick()
		{
			var oArg = new Object();	
			 var oArgType= new Object();	
				
		//	if(document.all("chkTextFile").checked)
		//	{			 				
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
				//alert(oRetValue.DisplayType);
				document.all("DisplayType").value=oRetValue.DisplayType;
			/*  }
			else
			{
				//oArgType.ExportType=document.all("ExportType").value;
				var oReturnValue= window.showModalDialog("../nsdl/RPT_ExportType.aspx",oArgType,"dialogWidth:400px;dialogHeight:300px");
				//SetReportConfig(oRetValue);
				SetReportTypeConfig(oReturnValue);
				var strExpType= oReturnValue.ExportType;				
				var splitExpType=strExpType.split("~");					
				document.all("ExportType").value=splitExpType[0];//oReturnValue.ExportType;
				document.all("DisplayType").value=splitExpType[1];
				
			}*/
							  								
		}
		
		function addhandlers(f)
		{  
			for(var i = 0; i < f.length; i++)
			{
				var e = f[i];      
				if (e.name == "txtFromDate"
						|| e.name == "txtToDate"
						|| e.name == "txtFromExecutionDate"
						|| e.name == "txtToExecutionDate"
						) 
				{   
					e.onkeydown = new Function("date_onkeydown();");
				}  
				 else if (e.name == "txtCharge")
				{        
					e.onkeypress = new Function ("eventHandler('QUANTITY')") ;	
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
			{	document.all("txtLocation").value=retVal.LocationId; 
				document.all("txtLocationName").value=retVal.LocationName; 
			}
 
        }
 		function submitMe()
			{
				var sErrors = "";
				var retVal = false;
				var retValRecDate = false;
				var retValExeDate = false;
				var sFromDate = document.all("txtFromDate").value;
				var sToDate = document.all("txtToDate").value;
				var sFromExeDate = document.all("txtFromExecutionDate").value;
				var sToExeDate = document.all("txtToExecutionDate").value;

				if((sFromDate == "dd/mm/yyyy")||(sFromDate == "dd/mm/yyyy") ) 
				{
					retValRecDate=false;
				}
				if((sFromExeDate == "dd/mm/yyyy")||(sToExeDate == "dd/mm/yyyy") ) 
				{
					retValExeDate=false;
				}
				
				retValRecDate = isDate(sFromDate,"dd/MM/yyyy") 
					&& isDate(sToDate,"dd/MM/yyyy");
					
				retValExeDate = isDate(sFromExeDate,"dd/MM/yyyy") 
				&& isDate(sToExeDate,"dd/MM/yyyy");
				
					
				if(retValExeDate || retValRecDate) 
				{
					if(retValRecDate)
					{
						var retValCompare = compareDates(sFromDate,sToDate);
						if(!retValCompare )
						{
						sErrors = sErrors + "\nError, From Recd. Date is greater than To Date.";
						retVal = false;
						}
					}
					if(retValExeDate)
					{
						var retValCompare = compareDates(sFromExeDate,sToExeDate);
						if(!retValCompare )
						{
						sErrors = sErrors + "\nError, From Execution Date is greater than To Date.";
						retVal = false;
						}
					}
				}
				else
				{
					sErrors = sErrors + "\nEnter valid date range";
				}
				/*
				if (document.all("txtCharge").value=="")
				{
					sErrors = sErrors + "\nMissing Charge";
				}
				*/
				if(sErrors != "")
				{
				alert(sErrors);
				return false;
				}
				else
				return true;
			}

		</script>
	</HEAD>
	<body language="javascript" onload="InitializeMenuArea();addhandlers(document.all);onbodyload();">
		<DIV style="BORDER-TOP-WIDTH: 1px; BORDER-LEFT-WIDTH: 1px; Z-INDEX: 1; BORDER-LEFT-COLOR: #000000; LEFT: 50px; VISIBILITY: visible; BORDER-BOTTOM-WIDTH: 1px; BORDER-BOTTOM-COLOR: #000000; WIDTH: 95%; BORDER-TOP-COLOR: #000000; POSITION: absolute; TOP: 5px; BORDER-RIGHT-WIDTH: 1px; BORDER-RIGHT-COLOR: #000000">
			<form id="FRM_RPT_INS_LateInstructions" method="post" target="RptFrame" runat="server">
				<table>
					<TR>
						<TD><asp:label id="lblTitle" runat="server" BackColor="Transparent" CssClass="pagetitle" Width="264px">Late Instructions Report</asp:label><INPUT id="hdnSessionUserId" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="hdnSessionUserId"
								runat="server">&nbsp;&nbsp;&nbsp;&nbsp;
						</TD>
					</TR>
					<TR>
						<td><asp:label id="lblMessage" runat="server" CssClass="LabelError" Width="131px"></asp:label></td>
					</TR>
				</table>
				<TABLE id="Table1" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; WIDTH: 499px; BORDER-BOTTOM: 1px solid; HEIGHT: 120px"
					cellSpacing="0" cellPadding="1" width="499" border="0">
					<TR>
						<TD width="30%">Location Name&nbsp;&nbsp;</TD>
						<TD><INPUT class="inputtext" id="txtLocation" style="WIDTH: 128px; HEIGHT: 20px" type="text"
								maxLength="50" onchange="ClearDescription('txtLocationName')" size="16" name="txtLocation"
								runat="server">&nbsp;<INPUT class="inputbutton" id="cmdSearchLocations" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchLocations_onclick()"
								type="button" value="..." name="cmdSearchLocations" runat="server">&nbsp; <INPUT class="inputtext" id="txtLocationName" style="WIDTH: 201px; HEIGHT: 20px" readOnly
								type="text" maxLength="50" size="28" name="txtLocation" runat="server"></TD>
					</TR>
					<TR>
						<TD width="30%">Charge</TD>
						<TD><INPUT class="InputText" id="txtCharge" style="WIDTH: 126px; HEIGHT: 20px" type="text"
								maxLength="10" size="15" name="txtCharge" runat="server">&nbsp;</TD>
					</TR>
					<TR>
						<TD>Received Date&nbsp; From</TD>
						<TD><INPUT class="InputText" id="txtFromDate" style="WIDTH: 81px; HEIGHT: 20px" type="text"
								maxLength="10" size="8" value="dd/mm/yyyy" name="txtFromDate" runat="server">&nbsp;&nbsp;To&nbsp;&nbsp;&nbsp;<INPUT class="inputtext" id="txtToDate" style="WIDTH: 81px; HEIGHT: 20px" type="text" maxLength="10"
								size="8" value="dd/mm/yyyy" name="txtToDate" runat="server">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</TD>
					</TR>
					<TR>
						<TD>Execution Date&nbsp;From</TD>
						<TD><INPUT class="InputText" id="txtFromExecutionDate" style="WIDTH: 81px; HEIGHT: 20px" type="text"
								maxLength="10" size="8" value="dd/mm/yyyy" name="txtFromExecutionDate" runat="server">&nbsp;&nbsp;To&nbsp;&nbsp;
							<INPUT class="inputtext" id="txtToExecutionDate" style="WIDTH: 81px; HEIGHT: 20px" type="text"
								maxLength="10" size="8" value="dd/mm/yyyy" name="txtFromExecutionDate" runat="server"></TD>
					</TR>
					<TR style="DISPLAY:none">
						<TD></TD>
						<TD align="right">
							<INPUT id="hdnLeftMargin" style="WIDTH: 17px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnLeftMargin" runat="server"> <INPUT id="hdnPrintedStny" style="WIDTH: 19px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="N" name="hdnPrintedStny" runat="server"> <INPUT id="hdnLinesPerPage" style="WIDTH: 22px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="75" name="hdnLinesPerPage" runat="server"> <INPUT id="hdnCharsPerRow" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="90" name="hdnCharsPerRow" runat="server"> <INPUT id="hdnTopMargin" style="WIDTH: 17px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnTopMargin" runat="server">&nbsp; <INPUT id="hdnBottomMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnBottomMargin" runat="server"> <INPUT id="hdnRightMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnRightMargin" runat="server"> <INPUT id="hdnFormFeed" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="Y" name="hdnFormFeed" runat="server"><INPUT id="ExportType" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								name="ExportType" runat="server" value="PDF"><INPUT id="DisplayType" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								name="DisplayType" runat="server" value="VIEW"> &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</TD>
					</TR>
					<TR>
						<TD align="right" colSpan="2">
							<asp:checkbox id="chkTextFile" runat="server" Width="68px" Text="Text File" Checked="True"></asp:checkbox>&nbsp;&nbsp;&nbsp;
							<asp:button id="cmdView" accessKey="v" runat="server" CssClass="inputbutton" Text="View Report"
								Height="20px" Width="80px"></asp:button>
							<INPUT class="inputButton" id="cmdConfig" style="WIDTH: 80px; HEIGHT: 20px" onclick="configOnclick()"
								type="button" value="Configure" name="cmdConfig" accessKey="f"> <INPUT class="inputButton" id="cmdClear" onclick="cmdClearOnclick()" style="WIDTH: 90px; HEIGHT: 20px"
								accessKey="c" type="button" value="Clear" name="cmdClear">&nbsp;
						</TD>
					</TR>
				</TABLE>
				<IFRAME id="RptFrame" style="DISPLAY: none; LEFT: 10px; WIDTH: 100%; POSITION: absolute; TOP: 510px; HEIGHT: 10px"
					name="RptFrame" width="100%" scrolling="yes"></IFRAME>
			</form>
		</DIV>
	</body>
</HTML>
