<%@ Page language="c#" Codebehind="FRM_RPT_USER_STATUS_HISTORY.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CORE.Reports.FRM_RPT_USER_STATUS_HISTORY" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>FRM_RPT_USER_STATUS_HISTORY</title>
		<LINK href="../css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<SCRIPT language="Javascript" src="scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../../core/scripts/maskcontrols.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../../nsdl/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript">
		
		function cmdClearOnclick()
		{
			document.all("txtFromDate").value  ="dd/mm/yyyy";
			document.all("txtToDate").value  ="dd/mm/yyyy";
			document.all("txtUserId").value  ="";
			
		}
		
		function cmdSearchUsers_onclick()
		{
			var retVal;
			 
			retVal = window.showModalDialog("../frameUserList.htm"); 
			
			if(retVal == null)
				return;
			
			document.all("txtUserId").value=retVal.UserId;
			document.all("txtUserName").value=retVal.UserName;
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
				oArg.linesPerPageMin = 50;				
				oArg.topMarginMin  = 0;					 
			     //new 
				oArg.leftMarginMin = 0;													
				oArg.bottomMarginMin= 0 ;
				oArg.RightMarginMin = 0;	
							
				var oRetValue = window.showModalDialog("../POP_RPT_Config.aspx",oArg,"dialogWidth:400px;dialogHeight:300px");		  								
				SetReportConfig(oRetValue);	
				document.all("DisplayType").value=oRetValue.DisplayType;
				
		}	
		
		function addhandlers(f)
		{
			for(var i = 0; i < f.length; i++)
			{
				var e = f[i];      
				if (e.name == "txtFromDate" || e.name == "txtToDate") 
				{   
					e.onkeydown = new Function("date_onkeydown();");
				}
			}
			return true;
			
		}
		
		function submitMe()
		{
		 var sFromDate = document.all("txtFromDate").value;
		  var sToDate = document.all("txtToDate").value;
		  
		  var sErrors="";
		  
		 if(sFromDate !='dd/mm/yyyy' && sToDate!='dd/mm/yyyy')
		 {
		   if(! compareDates(sFromDate,sToDate))
				 sErrors =  sErrors + "To date must be greater than from date";
		 }
		 if(sErrors=="")
		 {
			return true;
		 }
		 else
		 {
			alert(sErrors);
			return false;
		 }
		 
		}
		
	
		</SCRIPT>
	</HEAD>
	<body language="javascript" onload="addhandlers(document.all)">
		<DIV style="Z-INDEX: 1; LEFT: 50px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 5px">
			<form id="FRM_RPT_USER_STATUS_HISTORY" method="post" runat="server">
				<TR>
					<TD style="HEIGHT: 20px" colSpan="3"><asp:label id="lblTitle" runat="server" Width="264px" CssClass="pagetitle">User Status History Report</asp:label></TD>
				</TR>
				<TR>
					<TD style="HEIGHT: 20px" colSpan="3"><asp:label id="lblMessage" runat="server" Width="131px" CssClass="LabelError"></asp:label><INPUT id="hdnSessionUserId" style="WIDTH: 16px; HEIGHT: 20px" type="hidden" size="1" name="Hidden1"
							runat="server"></TD>
				</TR>
				<TABLE style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; BORDER-BOTTOM: 1px solid; HEIGHT: 136px"
					width="70%">
					<TR>
						<TD></TD>
						<td colSpan="3"></td>
					</TR>
					<TR>
						<TD style="WIDTH: 115px">User ID</TD>
						<TD width="27%" colSpan="1" rowSpan="1"><INPUT class="InputText" id="txtUserId" style="WIDTH: 108px; HEIGHT: 20px" maxLength="8"
								size="12" name="txtUserId" runat="server">&nbsp;<BUTTON class="InputButton" id="txtSearchUser" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchUsers_onclick();"
								name="txtSearchUser" type="button">...</BUTTON>&nbsp;</TD>
						<td width="89" style="WIDTH: 89px">User Name</td>
						<td><INPUT class="InputText" id="txtUserName" style="WIDTH: 108px; HEIGHT: 20px" maxLength="8"
								size="12" name="txtUserName" runat="server"></td>
					</TR>
					<TR>
						<TD style="WIDTH: 115px">Suspension&nbsp;Period&nbsp;From</TD>
						<TD><INPUT class="inputtext" id="txtFromDate" style="WIDTH: 78px; HEIGHT: 20px" type="text"
								maxLength="10" size="7" value="dd/mm/yyyy" name="txtFromDate" runat="server">&nbsp;&nbsp;&nbsp;&nbsp; 
							To</TD>
						<td style="WIDTH: 89px"><INPUT class="InputText" id="txtToDate" style="WIDTH: 78px; HEIGHT: 20px" type="text" maxLength="10"
								size="7" value="dd/mm/yyyy" name="txtToDate" runat="server"></td>
						<td></td>
					</TR>
					<TR>
						<TD style="WIDTH: 115px">Suspension Reason</TD>
						<TD colSpan="3"><INPUT class="InputText" id="txtProcessName" style="WIDTH: 282px; HEIGHT: 20px" maxLength="30"
								size="41" name="txtUserId" runat="server"></TD>
					</TR>
					<TR>
						<TD align="right" colSpan="4">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
							<asp:checkbox id="chkTextFile" runat="server" Width="106px" Text="Text File" Enabled="False"></asp:checkbox>&nbsp;
							<asp:button id="cmdView" accessKey="v" runat="server" CssClass="inputbutton" Width="80px" Text="View Report"
								Height="20px"></asp:button>&nbsp;<INPUT class="inputButton" id="cmdConfig" style="WIDTH: 80px; HEIGHT: 20px" accessKey="f"
								onclick="configOnclick()" type="button" value="Configure" name="cmdConfig">&nbsp;<INPUT class="inputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="C"
								onclick="cmdClearOnclick()" type="button" value="Clear" name="cmdClear"></TD>
					</TR>
					<TR>
						<TD align="right" colSpan="4"><INPUT id="hdnLinesPerPage" style="WIDTH: 29px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="75" name="hdnLinesPerPage" runat="server"><INPUT id="hdnPrintedStny" style="WIDTH: 24px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="N" name="hdnPrintedStny" runat="server"> <INPUT id="hdnCharsPerRow" style="WIDTH: 27px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="80" name="hdnCharsPerRow" runat="server"> <INPUT id="hdnTopMargin" style="WIDTH: 25px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnTopMargin" runat="server"><INPUT id="ExportType" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="PDF" name="ExportType" runat="server"> <INPUT id="hdnBottomMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnBottomMargin" runat="server"><INPUT id="hdnRightMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnRightMargin" runat="server"><INPUT id="hdnFormFeed" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="Y" name="hdnFormFeed" runat="server"><INPUT id="DisplayType" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="VIEW" name="DisplayType" runat="server"><INPUT id="hdnLeftMargin" style="WIDTH: 21px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnLeftMargin" runat="server"></TD>
					</TR>
				</TABLE>
			</form>
		</DIV>
	</body>
</HTML>
