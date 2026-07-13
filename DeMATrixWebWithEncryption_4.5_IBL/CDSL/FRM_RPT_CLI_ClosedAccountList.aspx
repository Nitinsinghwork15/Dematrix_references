<%@ Page language="c#" Codebehind="FRM_RPT_CLI_ClosedAccountList.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.FRM_RPT_CLI_ClosedAccountList" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>FRM_RPT_CLI_ClosedAccountList</title>
		<meta name="GENERATOR" Content="Microsoft Visual Studio 7.0">
		<meta name="CODE_LANGUAGE" Content="C#">
		<meta name="vs_defaultClientScript" content="JavaScript">
		<meta name="vs_targetSchema" content="http://schemas.microsoft.com/intellisense/ie5">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../nsdl/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<script language="javascript">
		function addhandlers(f)
		{
			for(var i = 0; i < f.length; i++)
			{
				var e = f[i];      
				if (e.name == "txtFromDate"
						|| e.name == "txtToDate") 
				{   
					e.onkeydown = new Function("date_onkeydown();");
				} 
				else if (e.name == "txtBranch")
				{
					e.onkeypress = new Function ("eventHandler('NUMBER')");	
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
				if (document.all("hdnPrintedStny").checked)
					oArg.printedStationary   =  "Y";
				else 
					oArg.printedStationary   =  "N";
				///oArg.printedStationaryMax = 'N' ;
				oArg.topMarginMax  = 10;
				oArg.leftMarginMax = 10;	
				oArg.rightMarginMax = 10;
				oArg.bottomMarginMax=10;			
				oArg.colPerLineMin = 80; 
				oArg.colPerLineMax = 120; 
				oArg.linesPerPageMin = 70 ;				
				///oArg.printedStationaryMax = 'N' ;
				oArg.topMarginMin  = 0;
				oArg.leftMarginMin = 0;	
				oArg.rightMarginMin =0;
				oArg.bottomMarginMin=0;						
				var oRetValue = window.showModalDialog("../core/POP_RPT_Config.aspx",oArg,"dialogWidth:400px;dialogHeight:300px");
				SetReportConfig(oRetValue); 	
				document.all("DisplayType").value=oRetValue.DisplayType ;	
		}
		function cmdClear_onClick()
		{
			document.all("txtFromDate").value="dd/mm/yyyy"
			document.all("txtToDate").value="dd/mm/yyyy"
			document.all("txtBranch").value=""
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
		
		function body_onload()
		{
			
			var businessDate = window.parent.parent.frames("Header").document.all('lblcdslBusinessDate').innerText;
			if(document.all("txtFromDate").value == "dd/mm/yyyy")
			{
				document.all("txtFromDate").value =  businessDate;
				document.all("txtToDate").value= businessDate;
			}
		}
		function submitMe()
		{
			var sError = "";
			var sFromDate = document.all("txtFromDate").value;
			var sToDate = document.all("txtToDate").value;
			if((sFromDate=='dd/mm/yyyy')&&(sToDate=='dd/mm/yyyy')&& (document.all("txtBranch").value=="")) 
				{
				 sError ="Enter either Date or Branch.\n";
				}
			
			if((sFromDate != "dd/mm/yyyy") && (sToDate != "dd/mm/yyyy"))
			{
				var retValCompare = compareDates(sFromDate,sToDate);
				if(!retValCompare)
				{
					sError = sError + "From date should be less than To date.\n";
				}					
			}
			if((sFromDate != "dd/mm/yyyy" && sToDate == "dd/mm/yyyy")||
			   (sFromDate == "dd/mm/yyyy" && sToDate != "dd/mm/yyyy"))
				{
					sError = sError + "Enter valid date range.\n";
				}
			if(sError != "")
			{
				alert(sError);
				return false;
			}
				return true;
		}
		
		</script>
	</HEAD>
	<body onload="InitializeMenuArea();addhandlers(document.all);body_onload()" MS_POSITIONING="GridLayout">
		<DIV style="BORDER-TOP-WIDTH: 1px; BORDER-LEFT-WIDTH: 1px; BORDER-LEFT-COLOR: white; LEFT: 50px; VISIBILITY: visible; BORDER-BOTTOM-WIDTH: 1px; BORDER-BOTTOM-COLOR: white; WIDTH: 95%; BORDER-TOP-COLOR: white; POSITION: absolute; TOP: 5px; BORDER-RIGHT-WIDTH: 1px; BORDER-RIGHT-COLOR: white">
			<form id="FRM_RPT_CLI_ClosedAccountList" method="post" runat="server">
				<table>
					<TR>
						<TD colSpan="3">
							<asp:label id="lblTitle" runat="server" CssClass="pagetitle" Width="226px">Client Account List</asp:label></TD>
					</TR>
					<TR>
						<TD colSpan="3"><asp:label id="lblMessage" runat="server" CssClass="LabelError" Width="131px"></asp:label></TD>
					</TR>
					<TR>
					</TR>
				</table>
				<TABLE id="Table1" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; BORDER-BOTTOM: 1px solid">
					<TR>
						<TD style="HEIGHT: 28px"></TD>
						<TD style="HEIGHT: 28px">
							<asp:radiobuttonlist id="OptReportType" runat="server" Width="216px" RepeatDirection="Horizontal" tabIndex="1">
								<asp:ListItem Value="N" Selected="True">New</asp:ListItem>
								<asp:ListItem Value="M">Modified</asp:ListItem>
								<asp:ListItem Value="C">Closed</asp:ListItem>
							</asp:radiobuttonlist></TD>
					</TR>
					<TR>
						<TD style="HEIGHT: 28px">Branch</TD>
						<TD style="HEIGHT: 28px">
							<asp:textbox id="txtBranch" tabIndex="2" runat="server" MaxLength="6" Height="20px" CssClass="inputtext"
								Width="78px"></asp:textbox>&nbsp; <INPUT class="inputbutton" id="cmdSearchBranch" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchBranch_onclick();"
								type="button" value="..." name="cmdSearchBranch" tabIndex="3"></TD>
					</TR>
					<TR>
						<TD>From Date</TD>
						<TD>
							<INPUT class="inputtext" id="txtFromDate" style="WIDTH: 78px; HEIGHT: 20px" type="text"
								maxLength="10" value="dd/mm/yyyy" name="txtFromDate" runat="server" tabIndex="4">&nbsp;&nbsp; 
							To&nbsp;Date &nbsp; <INPUT class="inputtext" id="txtToDate" style="WIDTH: 78px; HEIGHT: 20px" type="text" maxLength="10"
								value="dd/mm/yyyy" name="txtToDate" runat="server" tabIndex="5"> <INPUT id="hdnSessionUserId" style="WIDTH: 11px; HEIGHT: 19px" type="hidden" size="1" name="hdnSessionUserId"
								runat="server">&nbsp;&nbsp; <INPUT id="hdnCharsPerRow" style="WIDTH: 21px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="97" name="hdnCharsPerRow" runat="server"> <INPUT id="hdnPrintedStny" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="N" name="hdnPrintedStny" runat="server"> <INPUT id="hdnLeftMargin" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnLeftMargin" runat="server"> <INPUT id="hdnLinesPerPage" style="WIDTH: 21px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="80" name="hdnLinesPerPage" runat="server"> <INPUT id="hdnRightMargin" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" value="0"
								name="hdnRightMargin" runat="server"> <INPUT id="hdnTopMargin" style="WIDTH: 17px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnTopMargin" runat="server"> <INPUT id="hdnBottomMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnBottomMargin" runat="server"> <INPUT id="hdnFormFeed" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="Y" name="hdnFormFeed" runat="server"><INPUT id="DisplayType" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="VIEW" name="DisplayType" runat="server"></TD>
					</TR>
					<TR>
						<TD></TD>
						<TD align="right">
							<INPUT id="chkTextFile" type="checkbox" name="chkTextFile" runat="server" disabled CHECKED>Text 
							File
							<asp:button id="cmdView" runat="server" Height="20px" CssClass="inputbutton" Text="View Report"
								Width="80px" accessKey="v" tabIndex="6"></asp:button>
							<INPUT class="inputButton" id="cmdConfig" style="WIDTH: 90px; HEIGHT: 20px" onclick="configOnclick()"
								type="button" value="Configure" name="cmdConfig" accessKey="f" tabIndex="7">
							<INPUT class="inputButton" id="cmdClear" style="WIDTH: 90px; HEIGHT: 20px" onclick="cmdClear_onClick()"
								accessKey="C" type="button" value="Clear" name="cmdClear" tabIndex="8"></TD>
					</TR>
				</TABLE>
			</form>
			<IFRAME style="DISPLAY: none; Z-INDEX: 102; LEFT: 148px; WIDTH: 300px; POSITION: absolute; TOP: 196px; HEIGHT: 63px"
				name="framex"></IFRAME>
		</DIV>
	</body>
</HTML>
