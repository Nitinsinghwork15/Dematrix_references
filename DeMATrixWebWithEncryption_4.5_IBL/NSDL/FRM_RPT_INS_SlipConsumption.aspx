<%@ Page language="c#" Codebehind="FRM_RPT_INS_SlipConsumption.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.Reports.FRM_RPT_INS_SlipConsumption" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>FRM_RPT_INS_SlipConsumption</title>
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<script language="javascript">
		
		function cmdClearOnclick()
		{
		
			document.all("txtFromClientId").value  = "";
			document.all("txtToClientId").value  = "";
			document.all("txtFromDate").value  = "dd/mm/yyyy";
			document.all("txtToDate").value  = "dd/mm/yyyy";
			document.all("ddlInstCodeSearch").selectedIndex  = 0;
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
				
				oArg.colPerLineMin = 85; 
				oArg.linesPerPageMin = 70 ;				
				///oArg.printedStationaryMax = 'N' ;
				oArg.topMarginMin  = 0;
				oArg.leftMarginMin = 0;							
				var oRetValue = window.showModalDialog("../core/POP_RPT_Config.aspx",oArg,"dialogWidth:400px;dialogHeight:300px");
				SetReportConfig(oRetValue); 
				document.all("DisplayType").value=oRetValue.DisplayType;
							  								
		}
		
	function cmdSearchLocation_onclick()
	{
	var sUserId;
	sUserId = document.all("hdnUserId").value;
	var retVal;
	retVal = window.showModalDialog("../Core/frameLocationHelpList.htm"); 
	if(retVal == null)
		return;
	document.all("txtLocationId").value=retVal.LocationId;
	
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
		var FromClient = document.all("txtFromClientId").value; 
		var ToClient = document.all("txtToClientId").value;
		if(FromClient!="")
		{
			document.all("txtToClientId").value=FromClient;
		}
			if(FromClient=="")
			{
				Errors = Errors + "\n Please enter valid Client Id";
			}
			else
			{
				document.all("txtToClientId").value=FromClient;
			}	
				
			if(!ValidateDate(FromDate))
				Errors = Errors + "\n Invalid Serach Filter From Date";
					
			if(!ValidateDate(ToDate))
				Errors = Errors + "\n Invalid Serach Filter To Date";		
		
			
			if((isDate(FromDate,'dd/mm/yyyy')) && isDate(ToDate,'dd/mm/yyyy'))		
			{
				if(!compareDates(FromDate,ToDate))
				{
					Errors = Errors +"\n To Date Must be Greater than From Date";
				}
			}	
		
			if((FromClient!="" && ToClient=="") || (FromClient=="" && ToClient!=""))
			{
					Errors = Errors +"\n Enter Valid Client Range";
			}
			if(FromClient!="" && ToClient!="")		
			{
				if( FromClient.length < 8 || ToClient.length< 8 )
				{
					Errors = Errors +"\n  Enter Valid Client ID";
				}
				if(FromClient > ToClient)
				{
					Errors = Errors +"\n To Client ID Must be Greater than From Client ID";
				}
			}
			/*if(FromClient=="" && ToClient=="")
			{
				Errors = Errors +"\n  Missing Search Filter Client ID";
			}*/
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
				else if (e.name == "txtLocationID" )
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
		</script>
	</HEAD>
	<body language="javascript" onload="InitializeMenuArea();addhandlers(document.all)">
		<DIV style="Z-INDEX: 1; LEFT: 50px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 5px">
			<form id="FRM_RPT_INS_SlipConsumption" method="post" target="framex" runat="server">
				&nbsp;
				<table width="100%">
					<TR>
						<TD><asp:label id="lblTitle" runat="server" CssClass="pagetitle" Width="213px">Slip Consumption Report</asp:label></TD>
					</TR>
					<TR>
						<TD><asp:label id="lblMessage" runat="server" CssClass="LabelError" Width="131px"></asp:label></TD>
					</TR>
				</table>
				<TABLE id="Table2" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; WIDTH: 464px; BORDER-BOTTOM: 1px solid"
					cellSpacing="0" cellPadding="1" width="464" border="0">
					<TR>
						<TD>Instruction Type</TD>
						<TD colSpan="3"><asp:dropdownlist id="ddlInstCodeSearch" runat="server" Width="209px" Height="20px"></asp:dropdownlist></TD>
					</TR>
					<TR>
						<TD>Client Id
						</TD>
						<TD><INPUT class="inputtext" id="txtFromClientId" onblur="CopyTo(this.value,'txtToClientId');"
								style="WIDTH: 85px; HEIGHT: 20px" type="text" maxLength="8" size="8" name="txtFromClientId"
								runat="server"><FONT color="#ff6666">*</FONT>&nbsp;&nbsp;</TD>
						<TD></TD>
						<TD><INPUT class="inputtext" id="txtToClientId" style="WIDTH: 86px; HEIGHT: 20px" type="hidden"
								maxLength="8" size="9" name="txtToClientId" runat="server"><FONT color="#ff6666"></FONT></TD>
					</TR>
					<TR>
						<TD>Issue Date</TD>
						<TD><INPUT class="InputText" id="txtFromDate" style="HEIGHT: 20px" type="text" maxLength="10"
								size="12" value="dd/mm/yyyy" name="txtFromDate" runat="server">&nbsp;&nbsp;&nbsp;&nbsp;</TD>
						<TD align="left">To
						</TD>
						<TD align="left"><INPUT class="InputText" id="txtToDate" style="HEIGHT: 20px" type="text" maxLength="10"
								size="12" value="dd/mm/yyyy" name="txtToDate" runat="server">&nbsp;
						</TD>
					</TR>
					<TR height="10">
						<TD><INPUT id="hdnSessionUserId" style="WIDTH: 16px; HEIGHT: 20px" type="hidden" size="1" name="Hidden1"
								runat="server"> <INPUT id="hdnBottomMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnBottomMargin" runat="server"> <INPUT id="hdnRightMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnRightMargin" runat="server"> <INPUT id="hdnFormFeed" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="N" name="hdnFormFeed" runat="server"></TD>
						<TD><INPUT id="hdnPrintedStny" style="WIDTH: 18px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="N" name="hdnPrintedStny" runat="server"> <INPUT id="hdnLinesPerPage" style="WIDTH: 19px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="70" name="hdnLinesPerPage" runat="server"> <INPUT id="hdnCharsPerRow" style="WIDTH: 18px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="80" name="hdnCharsPerRow" runat="server"> <INPUT id="hdnLeftMargin" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnLeftMargin" runat="server"> <INPUT id="hdnTopMargin" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="2" name="hdnTopMargin" runat="server"> <INPUT id="DisplayType" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								name="DisplayType" runat="server" value="VIEW"></TD>
						<TD align="left"></TD>
						<TD align="left"></TD>
					</TR>
					<TR>
						<TD align="right" colSpan="4"><asp:checkbox id="chkTextFile" runat="server" Width="68px" Checked="True" Text="Text File" Enabled="False"></asp:checkbox>
							<INPUT class="inputbutton" id="cmdView" style="WIDTH: 80px; HEIGHT: 20px" accessKey="v"
								onclick="return ValidateInputs();" type="submit" value="View Report" name="cmdView"
								runat="server"> <INPUT class="inputButton" id="cmdConfig" style="WIDTH: 80px; HEIGHT: 20px" accessKey="f"
								onclick="configOnclick()" type="button" value="Configure" name="cmdConfig"> <INPUT class="inputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="C"
								onclick="cmdClearOnclick()" type="button" value="Clear" name="cmdClear"></TD>
					</TR>
				</TABLE>
			</form>
			<iframe style="DISPLAY: none; WIDTH: 300px; HEIGHT: 37px" name="framex"></iframe>
		</DIV>
	</body>
</HTML>
