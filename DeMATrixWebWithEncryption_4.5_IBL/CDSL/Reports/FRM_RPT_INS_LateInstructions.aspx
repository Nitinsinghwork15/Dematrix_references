<%@ Page language="c#" Codebehind="FRM_RPT_INS_LateInstructions.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.Reports.FRM_RPT_INS_LateInstructions" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>FRM_RPT_INS_LateInstructions</title>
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
		
		function cmdClear_onclick()
		{		
			document.all("txtLocation").value =  "";
			document.all("txtEntryDate").value = "dd/mm/yyyy";
			document.all("txtEntryDateTo").value = "dd/mm/yyyy";
			document.all("txtExeDateFrom").value = "dd/mm/yyyy";
			document.all("txtExeDateTo").value = "dd/mm/yyyy";
			document.all("txtCharge").value =  "";
		}
		
		function configOnclick() 
		{
				var oArg = new Object();		
			// default values  								
				oArg.topMargin   = document.all("hdnTopMargin").value ;
				oArg.leftMargin  = document.all("hdnLeftMargin").value  ;
				oArg.colPerLine  = document.all("hdnCharsPerRow").value ;
				oArg.linesPerPage= document.all("hdnLinesPerPage").value  ;																												
				oArg.bottomMargin = document.all("hdnBottomMargin").value ;				
				oArg.RightMargin = document.all("hdnRightMargin").value ;
				oArg.formFeed = document.all("hdnFormFeed").value  ;								
				oArg.printedStationary = document.all("hdnPrintedStny").value ;						
				oArg.DisplayType= document.all("DisplayType").value;

			  //max value 
				oArg.colPerLineMax = 90; 
				oArg.linesPerPageMax = 75;				
				oArg.topMarginMax  = 15;			
				
				oArg.leftMarginMax = 15;													
				oArg.bottomMarginMax = 11 ;
				oArg.RightMarginMax = 15;
			
			 //min value 
				oArg.colPerLineMin = 80; 
				oArg.linesPerPageMin = 75;				
				oArg.topMarginMin  = 0;					 
			     //new 
				oArg.leftMarginMin = 0;													
				oArg.bottomMarginMin= 0 ;
				oArg.RightMarginMin = 0;	
							
				var oRetValue = window.showModalDialog("../../core/POP_RPT_Config.aspx",oArg,"dialogWidth:400px;dialogHeight:300px");		  								
				SetReportConfig(oRetValue);	
				document.all("DisplayType").value=oRetValue.DisplayType;		
		}
		function addhandlers(f)
		{
			for(var i = 0; i < f.length; i++)
			{
				var e = f[i];      				
				if (e.name == "txtEntryDate" ||
				e.name == "txtEntryDateTo" ||
				e.name == "txtExeDateFrom" ||
				e.name == "txtExeDateTo" ) 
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
		function cmdSearchLocations_onclick() 
		{
			var sUserId; 
			sUserId = document.all("hdnSessionUserId").value; 
			var retVal;
			retVal = window.showModalDialog("../../Core/frameLocationHelpList.htm"); 
			if(retVal != null)
			{	document.all("txtLocation").value=retVal.LocationId; 
			}
 
        }
 		function submitMe()
			{
				var retVal = false;
				var sFromDate = document.all("txtEntryDate").value;
/*				retVal = isDate(sFromDate,"dd/MM/yyyy") ;
				if((sFromDate == "dd/mm/yyyy"))
				{
					alert("Enter entry on date");
					return false;
				}
				if(!retVal) 
				{
					alert("Enter valid date");
				}
				return(retVal);
				
*/				var sErrors = "";
				var retVal = false;
				var retValRecDate = false;
				var retValExeDate = false;
				var sFromDate = document.all("txtEntryDate").value;
				var sToDate = document.all("txtEntryDateTo").value;
				var sFromExeDate = document.all("txtExeDateFrom").value;
				var sToExeDate = document.all("txtExeDateTo").value;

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
			
		function body_onload()
		{
			
			var businessDate = window.parent.parent.frames("Header").document.all('lblcdslBusinessDate').innerText;
			if(document.all("txtEntryDate").value == "dd/mm/yyyy")
			{
				document.all("txtEntryDate").value =  businessDate;
				document.all("txtEntryDateTo").value= businessDate;
			}
			
			if(document.all("txtExeDateFrom").value == "dd/mm/yyyy")
			{
				document.all("txtExeDateFrom").value =  businessDate;
				document.all("txtExeDateTo").value= businessDate;
			}
			
		}

		</script>
	</HEAD>
	<body onload="addhandlers(document.all);body_onload()">
		<form id="FRM_RPT_INS_LateInstructions" method="post" target="RptFrame" runat="server">
			<table>
				<TR>
					<TD colSpan="4"><asp:label id="lblTitle" runat="server" CssClass="pagetitle" Width="359px">Late Instructions Report</asp:label></TD>
				</TR>
				<TR>
					<TD colSpan="4">&nbsp;
						<asp:label id="lblMessage" runat="server" CssClass="LabelError" Width="131px"></asp:label></TD>
				</TR>
			</table>
			<TABLE id="Table1" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; Z-INDEX: 101; LEFT: 8px; BORDER-LEFT: 1px solid; BORDER-BOTTOM: 1px solid"
				cellSpacing="0" cellPadding="1" width="60%" border="0">
				<TR>
					<TD>
						<P>Location</P>
					</TD>
					<TD style="WIDTH: 315px"><INPUT class="inputtext" id="txtLocation" style="WIDTH: 128px; HEIGHT: 20px" type="text"
							maxLength="50" size="16" runat="server">&nbsp;&nbsp;<INPUT class="inputbutton" id="cmdSearchLocations" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchLocations_onclick()"
							type="button" value="..." name="cmdSearchLocations" runat="server">&nbsp; <INPUT id="hdnSessionUserId" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="hdnSessionUserId"
							runat="server"></TD>
				</TR>
				<TR>
					<TD>Charge</TD>
					<TD style="WIDTH: 315px">
						<INPUT class="inputTExt" id="txtCharge" style="WIDTH: 66px; HEIGHT: 19px" type="text" maxLength="6"
							size="5" name="txtCharge" runat="server">&nbsp;
					</TD>
				</TR>
				<TR>
					<TD>Entry On&nbsp;&nbsp;&nbsp;</TD>
					<TD style="WIDTH: 315px"><INPUT class="InputText" id="txtEntryDate" style="WIDTH: 79px; HEIGHT: 20px" type="text"
							maxLength="10" size="7" value="dd/mm/yyyy" name="txtEntryDate" runat="server">&nbsp;&nbsp;&nbsp; 
						&nbsp;To <INPUT class="inputText" id="txtEntryDateTo" style="WIDTH: 79px; HEIGHT: 20px" type="text"
							maxLength="10" size="8" value="dd/mm/yyyy" name="txtEntryDateTo" runat="server">&nbsp;
					</TD>
				</TR>
				<TR>
					<TD>Execution</TD>
					<TD style="WIDTH: 315px"><INPUT class="inputText" id="txtExeDateFrom" style="WIDTH: 79px; HEIGHT: 19px" type="text"
							maxLength="10" size="7" value="dd/mm/yyyy" name="txtExeDateFrom" runat="server">&nbsp;&nbsp;&nbsp;&nbsp; 
						To <INPUT class="inputText" id="txtExeDateTo" style="WIDTH: 79px; HEIGHT: 20px" type="text"
							maxLength="10" size="8" value="dd/mm/yyyy" name="txtExeDateTo" runat="server"></TD>
				</TR>
				<TR>
					<TD align="right" colSpan="2">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; <INPUT id="hdnLeftMargin" style="WIDTH: 17px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="0" name="hdnLeftMargin" runat="server"> <INPUT id="hdnPrintedStny" style="WIDTH: 19px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="N" name="hdnPrintedStny" runat="server"> <INPUT id="hdnLinesPerPage" style="WIDTH: 22px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="68" name="hdnLinesPerPage" runat="server"> <INPUT id="hdnCharsPerRow" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="90" name="hdnCharsPerRow" runat="server"> <INPUT id="hdnTopMargin" style="WIDTH: 17px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="0" name="hdnTopMargin" runat="server"> <INPUT id="hdnBottomMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="0" name="hdnBottomMargin" runat="server"> <INPUT id="hdnRightMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="0" name="hdnRightMargin" runat="server"> <INPUT id="hdnFormFeed" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
							value="Y" name="hdnFormFeed" runat="server">
						<asp:checkbox id="chkTextFile" runat="server" Width="68px" Text="Text File" Checked="True" Enabled="False"></asp:checkbox>
						<asp:button id="cmdView" accessKey="V" runat="server" Width="80px" CssClass="inputbutton" Text="View Report"
							Height="20px"></asp:button>
						<INPUT class="inputButton" id="cmdConfig" style="WIDTH: 80px; HEIGHT: 20px" accessKey="F"
							onclick="configOnclick()" type="button" value="Configure" name="cmdConfig"> <INPUT class="inputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="C"
							onclick="cmdClear_onclick()" type="button" value="Clear" name="cmdClear"><INPUT id="DisplayType" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
							name="DisplayType" runat="server" value="VIEW"></TD>
				</TR>
			</TABLE>
			&nbsp;
		</form>
	</body>
</HTML>
