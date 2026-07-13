<%@ Page language="c#" Codebehind="FRM_RPT_CLI_INWARD_ACCT.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.Reports.FRM_RPT_CLI_INWARD_ACCT" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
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
		
		function cmdClear_onClick()
		{
			document.all("txtFromDate").value="dd/mm/yyyy"
			document.all("txtToDate").value="dd/mm/yyyy"
			document.all("txtBranchCode").value=""
			document.all("txtUserId").value=""
		
		}

		function cmdSearchUsers_onclick()
		{
			var sUserId;
			var retVal;
			retVal = window.showModalDialog("../Core/frameUserList.htm"); 
			if(retVal == null)
			return;
			document.all("txtUserId").value=retVal.UserId;
		}
		
		function configOnclick()
		{
			var oArg = new Object();		 				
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
				
				oArg.colPerLineMin = 120; 
				oArg.linesPerPageMin = 70 ;				
				///oArg.printedStationaryMax = 'N' ;
				oArg.topMarginMin  = 0;
				oArg.leftMarginMin = 0;							
				var oRetValue = window.showModalDialog("../core/POP_RPT_Config.aspx",oArg,"dialogWidth:400px;dialogHeight:300px");
				SetReportConfig(oRetValue); 
				document.all("DisplayType").value=oRetValue.DisplayType;
				  								
		}
		function cmdBranchSearch_onClick()
		{	var oArg = null;		
			var retVal = window.showModalDialog("FrameBranchHelpList.htm",oArg);			
			if (retVal != null)
			{
				document.getElementById("txtBranchCode").value = retVal.BranchCode ;
			}			
		}	

function addhandlers(f)
{
      for(var i = 0; i < f.length; i++){
         var e = f[i];      
         
        // Dates        
         
        if (e.name == "txtFromDate" || e.name=="txtToDate")
			{        
				//old event e.onkeypress = new Function ("eventHandler('DATE')") ;		
				e.onkeydown = new Function("date_onkeydown();");						
			}
	 
	}
	InitializeMenuArea();    
	return true ;					
}
function cmdView_onClick()
{
			var retVal = true;
			var sFromDate = document.all("txtFromDate").value;
			var sToDate = document.all("txtToDate").value;

			if(sFromDate == "dd/mm/yyyy") 
			{
				//alert("Enter From Date")
				retVal=false;
			}
			if(sFromDate == "dd/mm/yyyy") 
			{
				//alert("Enter To Date")
				retVal=false;
			}
			
			retVal = isDate(sFromDate,"dd/MM/yyyy") 
				&& isDate(sToDate,"dd/MM/yyyy");
				
			if(!retVal) 
			{
				alert("Enter valid date range")
			}
			if(retVal) 
			{
			var retValCompare = compareDates(sFromDate,sToDate);
				if(!retValCompare)
				{
				alert("Error, From Date is greater than To Date.");
				return(retValCompare);
				}
			}
			return(retVal);
}
		</script>
	</HEAD>
	<body language="javascript" onload="addhandlers(document.all)">
		<DIV style="LEFT: 50px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 5px; HEIGHT: 58px">
			<form id="FRM_RPT_CLI_INWARD_ACCT" method="post" runat="server" target="RptFrame">
				<TABLE id="Table2" style="WIDTH: 369px; HEIGHT: 61px" cellSpacing="0" cellPadding="0" border="0">
					<TR>
						<TD style="WIDTH: 369px; HEIGHT: 14px"><asp:label id="lblTitle" runat="server" CssClass="PageTitle">Inward Account Report</asp:label></TD>
					</TR>
					<TR>
						<TD style="WIDTH: 369px; HEIGHT: 14px"><asp:label id="lblMessage" runat="server" ForeColor="Red" Width="59px"></asp:label></TD>
					</TR>
				</TABLE>
				<TABLE id="Table1" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; WIDTH: 369px; BORDER-BOTTOM: 1px solid; HEIGHT: 98px"
					cellSpacing="0" cellPadding="1" width="369" border="0">
					<TR>
						<TD>Branch Code</TD>
						<TD>
							<INPUT class="inputText" id="txtBranchCode" style="WIDTH: 110px; HEIGHT: 20px" type="text"
								maxLength="6" size="6" name="txtBranchCode" runat="server"> <INPUT class="inputbutton" id="cmdSearchBranchCode" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdBranchSearch_onClick();"
								type="button" value="..." name="cmdSearchBranchCode" runat="server"></TD>
						<TD></TD>
						<TD></TD>
					</TR>
					<TR>
						<TD>Entry By</TD>
						<TD>
							<INPUT class="InputText" id="txtUserId" style="WIDTH: 110px; HEIGHT: 20px" maxLength="8"
								size="12" name="txtUserId" runat="server">&nbsp;<BUTTON class="InputButton" id="txtSearchUser" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchUsers_onclick();"
								name="cmdSaveBtn" type="button" runat="server">...</BUTTON></TD>
						<TD></TD>
						<TD></TD>
					</TR>
					<TR>
						<TD>
							<P>Entry From Date</P>
						</TD>
						<TD>
							<INPUT class="InputText" id="txtFromDate" style="WIDTH: 80px; HEIGHT: 20px" type="text"
								maxLength="10" size="8" value="dd/mm/yyyy" name="txtFromDate" runat="server">&nbsp;<FONT color="red">*</FONT></TD>
						<TD>To</TD>
						<TD>
							<INPUT class="InputText" id="txtToDate" style="WIDTH: 81px; HEIGHT: 20px" type="text" maxLength="10"
								size="8" value="dd/mm/yyyy" name="txtToDate" runat="server">&nbsp;<FONT color="red">*</FONT></TD>
					</TR>
					<TR>
						<TD>
							<INPUT id="hdnPrintedStny" style="WIDTH: 18px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="N" name="hdnPrintedStny" runat="server"> <INPUT id="hdnLinesPerPage" style="WIDTH: 19px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="70" name="hdnLinesPerPage" runat="server"> <INPUT id="hdnCharsPerRow" style="WIDTH: 18px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="120" name="hdnCharsPerRow" runat="server"> <INPUT id="hdnLeftMargin" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnLeftMargin" runat="server"> <INPUT id="hdnTopMargin" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnTopMargin" runat="server"></TD>
						<TD>
							<INPUT id="hdnSessionUserId" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="hdnSessionUserId"
								runat="server"> <INPUT id="hdnBottomMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnBottomMargin" runat="server"> <INPUT id="hdnRightMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnRightMargin" runat="server"> <INPUT id="hdnFormFeed" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="Y" name="hdnFormFeed" runat="server"> <INPUT id="DisplayType" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								name="DisplayType" runat="server" value="VIEW"></TD>
						<TD></TD>
						<TD></TD>
					</TR>
					<TR>
						<TD style="TEXT-ALIGN: right" colSpan="4">
							<asp:checkbox id="chkTextFile" runat="server" Width="68px" Text="Text File" Checked="True" Enabled="False"></asp:checkbox>
							<INPUT class="InputButton" id="cmdView" style="WIDTH: 80px; HEIGHT: 20px" accessKey="V"
								onclick="return cmdView_onClick();" type="submit" value="View Report" name="cmdView"
								runat="server">&nbsp; <INPUT class="inputButton" id="cmdConfig" style="WIDTH: 80px; HEIGHT: 20px" accessKey="f"
								onclick="configOnclick()" type="button" value="Configure" name="cmdConfig">&nbsp;
							<INPUT class="inputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="c"
								onclick="cmdClear_onClick()" type="button" value="Clear" name="cmdClear"></TD>
					</TR>
				</TABLE>
			</form>
			<iframe name="RptFrame" style="WIDTH: 265px; HEIGHT: 0px">xxx</iframe>
		</DIV>
	</body>
</HTML>
