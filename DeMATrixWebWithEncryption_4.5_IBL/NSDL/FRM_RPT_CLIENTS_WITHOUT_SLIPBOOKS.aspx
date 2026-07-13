<%@ Page language="c#" Codebehind="FRM_RPT_CLIENTS_WITHOUT_SLIPBOOKS.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.FRM_RPT_CLIENTS_WITHOUT_SLIPBOOKS" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>FRM_RPT_CLIENTS_WITHOUT_SLIPBOOKS</title>
		<meta name="GENERATOR" content="Microsoft Visual Studio 7.0">
		<meta name="CODE_LANGUAGE" content="C#">
		<meta name="vs_defaultClientScript" content="JavaScript">
		<meta name="vs_targetSchema" content="http://schemas.microsoft.com/intellisense/ie5">
		<LINK rel="stylesheet" type="text/css" href="css/eDPBOSS.css">
		<LINK rel="stylesheet" type="text/css" href="css/menu.css">
		<LINK rel="stylesheet" type="text/css" href="css/tabsheet.css">
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<script language="javascript">


		function cmdBranchSearch_onClick()
		{
		var oArg = null;
		var retVal = window.showModalDialog("FrameBranchHelpList.htm",oArg);			
		if (retVal != null)
			{				
				document.all("txtBranch").value =retVal.BranchCode;
			}
		}


		function cmdClearOnclick()
		{
			document.all("txtFromClientId").value  = "";
			document.all("txtToClientId").value  = "";
			document.all("txtFromDate").value  = "dd/mm/yyyy";
			document.all("txtToDate").value  = "dd/mm/yyyy";
			document.all("lstStatus").selectedIndex  = 0;
			document.all("txtBranch").value  = "";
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
				var oReturnValue= window.showModalDialog("../nsdl/RPT_ExportType.aspx",oArgType,"dialogWidth:400px;dialogHeight:300px");
				SetReportConfig(oRetValue);
				//SetReportTypeConfig(oReturnValue);
				document.all("ExportType").value= oReturnValue.ExportType;
			}
							  								
		}
		
	
			
		function OpenPrintWin()
		{
			window.open("PrintFile.aspx");	
		}

		function ValidateInputs()
		{
		var Errors ="";
		var FromDate = document.all("txtFromDate").value; 
		var ToDate = document.all("txtToDate").value;
				
			if((FromDate == 'dd/mm/yyyy') || (ToDate == 'dd/mm/yyyy'))
			Errors = Errors + "\n Missing Search Filter  Date";

			if(!ValidateDate(FromDate))
				Errors = Errors + "\n Invalid Serach Filter From Date";
					
			if(!ValidateDate(ToDate))
				Errors = Errors + "\n Invalid Serach Filter To Date";			
		
			if(Errors != "")
			{
				alert(Errors);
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
					|| e.name == "txtToDate") 
				{   
					e.onkeydown = new Function("date_onkeydown();");
				} 
				else
				{
					e.onkeypress = new Function ("eventHandler('STRING')");	
				} 
			}
			return true;
		}
		</script>
	</HEAD>
	<body language="javascript" onload="InitializeMenuArea();addhandlers(document.all)">
		<DIV style="Z-INDEX: 1; POSITION: absolute; WIDTH: 95%; VISIBILITY: visible; TOP: 5px; LEFT: 50px">
			<form id="FRM_RPT_CLIENTS_WITHOUT_SLIPBOOKS" method="post" runat="server">
				<table width="100%">
					<TR>
						<TD><asp:label id="lblTitle" runat="server" Width="213px" CssClass="pagetitle">Clients Without Slip Book</asp:label></TD>
					</TR>
					<TR>
						<TD><asp:label id="lblMessage" runat="server" Width="131px" CssClass="LabelError"></asp:label></TD>
					</TR>
				</table>
				<TABLE style="BORDER-BOTTOM: 1px solid; BORDER-LEFT: 1px solid; WIDTH: 530px; BORDER-TOP: 1px solid; BORDER-RIGHT: 1px solid"
					id="Table2" border="0" cellSpacing="0" cellPadding="1">
					<TR>
						<TD style="WIDTH: 153px; HEIGHT: 25px">Beneficiary Status</TD>
						<TD style="HEIGHT: 25px" colSpan="3"><asp:dropdownlist id=lstStatus runat="server" Width="209px" DataValueField="beneficiary_status_code" DataTextField="DESCRIPTION" DataSource="<%# oDVBeneficiaryStatus %>" Height="24px"></asp:dropdownlist></TD>
					</TR>
					<TR>
						<TD style="WIDTH: 153px">Client Id From</TD>
						<TD style="WIDTH: 122px"><INPUT style="WIDTH: 85px; HEIGHT: 20px" id="txtFromClientId" class="inputtext" onchange="CopyTo(this.value,'txtToClientId');"
								maxLength="8" size="8" name="txtFromClientId" runat="server">&nbsp;&nbsp;&nbsp;</TD>
						<TD>To</TD>
						<TD><INPUT style="WIDTH: 86px; HEIGHT: 20px" id="txtToClientId" class="inputtext" maxLength="8"
								size="9" name="txtToClientId" runat="server"></TD>
					</TR>
					<TR>
						<TD style="WIDTH: 153px; HEIGHT: 23px">
							Activation Date From</TD>
						<TD style="WIDTH: 122px; HEIGHT: 23px"><INPUT style="HEIGHT: 20px" id="txtFromDate" class="InputText" value="dd/mm/yyyy" maxLength="10"
								size="12" name="txtFromDate" runat="server">&nbsp;
							<DIV style="WIDTH: 8px; DISPLAY: inline; HEIGHT: 15px; COLOR: red" ms_positioning="FlowLayout">*</DIV>
							&nbsp;</TD>
						<TD style="HEIGHT: 23px" align="left">To
						</TD>
						<TD style="HEIGHT: 23px" align="left"><INPUT style="HEIGHT: 20px" id="txtToDate" class="InputText" value="dd/mm/yyyy" maxLength="10"
								size="12" name="txtToDate" runat="server">
							<DIV style="WIDTH: 8px; DISPLAY: inline; HEIGHT: 15px; COLOR: red" ms_positioning="FlowLayout">*</DIV>
						</TD>
					</TR>
					<TR>
						<TD style="WIDTH: 153px; HEIGHT: 18px">Branch Code</TD>
						<TD style="WIDTH: 122px; HEIGHT: 18px"><INPUT style="WIDTH: 85px; HEIGHT: 20px" id="txtBranch" class="inputtext" maxLength="8"
								size="8" name="txtBranch" runat="server">&nbsp;<INPUT style="WIDTH: 20px; HEIGHT: 20px" id="cmdSearchBranch" class="inputButton" onclick="cmdBranchSearch_onClick();"
								value="..." type="button" name="cmdSearchBranch"></TD>
						<TD style="HEIGHT: 18px" align="left"></TD>
						<TD style="HEIGHT: 18px" align="left"></TD>
					</TR>
					<TR>
						<TD style="WIDTH: 153px; HEIGHT: 18px">Report For</TD>
						<TD style="WIDTH: 122px; HEIGHT: 18px"><INPUT id="rdAll" value="rdAll" CHECKED type="radio" name="Group" runat="server">&nbsp;All</TD>
						<TD style="HEIGHT: 18px" align="left"></TD>
						<TD style="HEIGHT: 18px" align="left"></TD>
					</TR>
					<TR>
						<TD style="WIDTH: 153px; HEIGHT: 18px"></TD>
						<TD style="HEIGHT: 18px" colSpan="3"><INPUT id="rdRequested" value="rdRequested" type="radio" name="Group" runat="server">&nbsp;Client 
							who has request DIS booklet with account opening</TD>
					</TR>
					<TR>
						<TD style="WIDTH: 153px; HEIGHT: 18px"></TD>
						<TD style="HEIGHT: 18px" colSpan="3"><INPUT id="rdNotRequested" value="rdNotRequested" type="radio" name="Group" runat="server">&nbsp;Client 
							who do not request DIS booklet with account opening</TD>
					</TR>
					<TR height="10">
						<TD style="WIDTH: 153px"><INPUT style="WIDTH: 16px; HEIGHT: 20px" id="hdnSessionUserId" size="1" type="hidden" name="Hidden1"
								runat="server"> <INPUT style="WIDTH: 20px; HEIGHT: 19px" id="hdnBottomMargin" value="0" maxLength="2" size="1"
								type="hidden" name="hdnBottomMargin" runat="server"> <INPUT style="WIDTH: 20px; HEIGHT: 19px" id="hdnRightMargin" value="0" maxLength="2" size="1"
								type="hidden" name="hdnRightMargin" runat="server"> <INPUT style="WIDTH: 20px; HEIGHT: 19px" id="hdnFormFeed" value="N" maxLength="2" size="1"
								type="hidden" name="hdnFormFeed" runat="server"></TD>
						<TD style="WIDTH: 122px"><INPUT style="WIDTH: 18px; HEIGHT: 19px" id="hdnPrintedStny" value="N" maxLength="2" size="1"
								type="hidden" name="hdnPrintedStny" runat="server"> <INPUT style="WIDTH: 19px; HEIGHT: 19px" id="hdnLinesPerPage" value="70" maxLength="2"
								size="1" type="hidden" name="hdnLinesPerPage" runat="server"> <INPUT style="WIDTH: 18px; HEIGHT: 19px" id="hdnCharsPerRow" value="100" maxLength="2"
								size="1" type="hidden" name="hdnCharsPerRow" runat="server"> <INPUT style="WIDTH: 15px; HEIGHT: 19px" id="hdnLeftMargin" value="0" maxLength="2" size="1"
								type="hidden" name="hdnLeftMargin" runat="server"> <INPUT style="WIDTH: 15px; HEIGHT: 19px" id="hdnTopMargin" value="2" maxLength="2" size="1"
								type="hidden" name="hdnTopMargin" runat="server"><INPUT style="WIDTH: 15px; HEIGHT: 19px" id="ExportType" value="PDF" maxLength="2" size="1"
								type="hidden" name="ExportType" runat="server"> <INPUT style="WIDTH: 15px; HEIGHT: 19px" id="DisplayType" value="VIEW" maxLength="2" size="1"
								type="hidden" name="DisplayType" runat="server"></TD>
						<TD align="left"></TD>
						<TD align="left"></TD>
					</TR>
					<TR>
						<TD colSpan="4" align="right"><asp:checkbox id="chkTextFile" runat="server" Width="68px" Checked="True" Text="Text File"></asp:checkbox><INPUT accessKey="v" style="WIDTH: 80px; HEIGHT: 20px" id="cmdView" class="inputbutton"
								onclick="return ValidateInputs();" value="View Report" type="submit" name="cmdView" runat="server">
							<INPUT accessKey="f" style="WIDTH: 80px; HEIGHT: 20px" id="cmdConfig" class="inputButton"
								onclick="configOnclick()" value="Configure" type="button" name="cmdConfig"> <INPUT accessKey="C" style="WIDTH: 80px; HEIGHT: 20px" id="cmdClear" class="inputButton"
								onclick="cmdClearOnclick()" value="Clear" type="button" name="cmdClear"></TD>
					</TR>
				</TABLE>
			</form>
			<iframe style="WIDTH: 300px; DISPLAY: none; HEIGHT: 37px" name="framex"></iframe>
		</DIV>
	</body>
</HTML>
