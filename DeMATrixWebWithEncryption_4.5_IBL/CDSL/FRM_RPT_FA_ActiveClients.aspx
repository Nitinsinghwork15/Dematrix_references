<%@ Page language="c#" Codebehind="FRM_RPT_FA_ActiveClients.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.FRM_RPT_FA_ActiveClients" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>FRM_RPT_FA_ActiveClients</title>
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
			// default values  								
				oArg.topMargin   = document.all("hdnTopMargin").value ;
				oArg.leftMargin  = document.all("hdnLeftMargin").value  ;
				oArg.colPerLine  = document.all("hdnCharsPerRow").value ;
				oArg.linesPerPage= document.all("hdnLinesPerPage").value  ;																												
				oArg.bottomMargin = document.all("hdnBottomMargin").value ;				
				oArg.RightMargin = document.all("hdnRightMargin").value ;
				oArg.formFeed = document.all("hdnFormFeed").value  ;								
				oArg.printedStationary = document.all("hdnPrintedStny").value ;						
					
			  //max value 
				oArg.charsPerRow = 90; 
				oArg.linesPerPageMax = 75;				
				oArg.topMarginMax  = 15;			
				oArg.leftMarginMax = 15;													
				oArg.bottomMarginMax = 11 ;
				oArg.RightMarginMax = 15;
				
			 //min value 
				oArg.charsPerRow = 1; 
				oArg.linesPerPageMin = 75;				
				oArg.topMarginMin  = 5;					 
			     //new 
				oArg.leftMarginMin = 5;													
				oArg.bottomMarginMin= 0 ;
				oArg.RightMarginMin = 0;		
				oArgType.ExportType=1//"PDF"		

				var oRetValue = window.showModalDialog("../core/POP_RPT_Config.aspx",oArg,"dialogWidth:400px;dialogHeight:300px");
				SetReportConfig(oRetValue);
			}
			else
			{
				var oReturnValue= window.showModalDialog("../nsdl/RPT_ExportType.aspx",oArgType,"dialogWidth:400px;dialogHeight:300px");
				SetReportConfig(oRetValue);
				//SetReportTypeConfig(oReturnValue);
				document.all("ExportType").value= oReturnValue.ExportType;
				document.all("DisplayType").value= oReturnValue.Download;
			}
		}
		function cmdClear_Onclick()
		{
			document.all("txtBranch").value="";
			document.all("txtFromDate").value="dd/mm/yyyy";
			document.all("txtToDate").value="dd/mm/yyyy";
			document.all("txtFromClientId").value="";
			document.all("txtToClientId").value="";
		}
		
	function submitMe()
	{
	 var FClient_id ="";
	 var TClient_id ="";
	 var sError="";
	 
	 	var FromDate = document.all("txtFromDate").value;
		var ToDate = document.all("txtToDate").value;

		if(!ValidateDate(FromDate))
		{
			sError = sError +"Invalid Serach Filter From Date";
		}
		
		if(!ValidateDate(ToDate))
		{
			sError = sError +" Invalid Serach Filter To Date";
		}
		
		
		if(FromDate=="dd/mm/yyyy" && ToDate=="dd/mm/yyyy" )
		{
			sError = sError +"Enter Valid Date Range"+"\n";
		}
		if((FromDate=="dd/mm/yyyy" && ToDate!= "dd/mm/yyyy") || (ToDate=="dd/mm/yyyy" && FromDate!= "dd/mm/yyyy"))
		{
			sError = sError +"Enter Valid Date Range";
		}

		if((isDate(FromDate,'dd/mm/yyyy')) && isDate(ToDate,'dd/mm/yyyy'))		
		{
			if(!compareDates(FromDate,ToDate))
			{
			sError = sError +"To Date Must be Greater than From Date";
			
			}
		}
		FClient_id=document.all("txtFromClientId").value
		TClient_id=document.all("txtToClientId").value
		 
		if(FClient_id=="" && TClient_id=="")
			sError=sError+"Enter Client ID Range";
		else
		{
		 
			if(FClient_id!="" && TClient_id=="")
			sError+="Enter Valid To Client ID" + "\n";
			   
			if(FClient_id=="" && TClient_id!="")
			sError+="Enter Valid From Client ID" + "\n";
			   
			if(FClient_id > TClient_id)
				sError+="To Client ID Should Be Greater Than From Client ID" + "\n";
		}
			if(sError=="")
				return true;
			else
			{
			alert(sError);
			return false;
			}
	 
	}
	
		function cmdBranchSearch_onClick()
		{
		var oArg = null;
		var retVal = window.showModalDialog("FrameBranchHelpList.htm",oArg);			
		if (retVal != null)
			{				
				document.all("txtBranch").value =retVal.BranchCode;
			}
		}

		function addhandlers(f)
		{
		for(var i = 0; i < f.length; i++){
         var e = f[i];      
         
        // Dates      
               if (e.name == "txtFromDate" ||  
				 e.name == "txtToDate") 
			{        
				//old event e.onkeypress = new Function ("eventHandler('DATE')") ;		
				e.onkeydown = new Function("date_onkeydown();");								
			}        
 		 else if (e.name == "txtFromClientId" ||
		 e.name == "txtToClientId" )
			{        
				e.onkeypress = new Function ("eventHandler('NUMBER')") ;
			}    
		}  
		 return true ;
	}
	
	function bodyonload()
	{
		var businessdate = window.parent.frames("Header").document.all('lblCDSLBusinessDate').innerText;
		if(document.all("txtFromDate").value=="dd/mm/yyyy")
		{
		//	document.all("txtFromDate").value=businessdate;
		//s	document.all("txtToDate").value=businessdate;
		}	
	}
		</script>
	</HEAD>
	<body language="javascript" onload="InitializeMenuArea();bodyonload();addhandlers(document.all);">
		<DIV style="LEFT: 50px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 5px">
			<form id="FRM_RPT_FA_ActiveClients" method="post" runat="server">
				<table>
					<TR>
						<TD><asp:label id="lblTitle" runat="server" CssClass="pagetitle" Width="264px" BackColor="Transparent"> Active/Inactive Clients</asp:label></TD>
					</TR>
					<TR>
						<TD><asp:label id="lblMessage" runat="server" CssClass="LabelError" Width="131px"></asp:label></TD>
					</TR>
				</table>
				<TABLE id="Table1" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; WIDTH: 408px; BORDER-BOTTOM: 1px solid; HEIGHT: 144px"
					cellSpacing="0" cellPadding="1" border="0">
					<TR>
						<TD style="WIDTH: 82px; HEIGHT: 7px">Branch</TD>
						<TD style="HEIGHT: 7px"><INPUT class="inputText" id="txtBranch" style="WIDTH: 110px; HEIGHT: 20px" type="text"
								maxLength="6" size="6" name="txtBranch" runat="server">&nbsp;<INPUT class="inputbutton" id="cmdSearchBranchCode" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdBranchSearch_onClick();"
								type="button" value="..." name="cmdSearchBranchCode"></TD>
					</TR>
					<TR>
						<TD style="WIDTH: 82px; HEIGHT: 1px">Report Type</TD>
						<TD style="HEIGHT: 1px">
							<P><SELECT id="cmdReport" name="cmbReport" runat="server">
									<OPTION value="Activated Clients Bill Details" selected>Activated Clients Bill 
										Details</OPTION>
									<OPTION value="Dormancy Details">Dormancy Details</OPTION>
								</SELECT></P>
						</TD>
					<TR>
						<TD style="WIDTH: 82px; HEIGHT: 9px">From Date&nbsp;
						</TD>
						<TD style="HEIGHT: 9px">
							<P><INPUT class="InputText" id="txtFromDate" style="HEIGHT: 20px" type="text" maxLength="10"
									size="12" value="dd/mm/yyyy" name="txtFromDate" runat="server">&nbsp;<FONT color="red">*</FONT>&nbsp; 
								To <INPUT class="InputText" id="txtToDate" style="HEIGHT: 20px" type="text" maxLength="10"
									size="12" value="dd/mm/yyyy" name="txtToDate" runat="server">&nbsp;<FONT color="red">*</FONT>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</P>
						</TD>
					</TR>
					<TR>
						<TD style="WIDTH: 82px; HEIGHT: 23px">From Client id</TD>
						</TD>
						<td style="HEIGHT: 23px">
							<INPUT class="inputText" id="txtFromDPId" style="WIDTH: 64px; HEIGHT: 20px" type="text"
								maxLength="8" size="5" name="txtFromDPId"
								runat="server" readOnly><INPUT class="inputText" id="txtFromClientId" style="WIDTH: 64px; HEIGHT: 20px" type="text"
								maxLength="8" onchange="addZerosToLeft(this);CopyTo(this.value,'txtToClientId')" size="5" name="txtFromClientId" runat="server">&nbsp;<FONT color="red">*</FONT>&nbsp;&nbsp;To&nbsp;<INPUT class="inputText" id="txtToDPId" style="WIDTH: 66px; HEIGHT: 20px" type="text" maxLength="8"
								size="5" name="txtToDPId" runat="server" readOnly><INPUT class="inputText" id="txtToClientId" style="WIDTH: 70px; HEIGHT: 20px" type="text"
								maxLength="8" size="6" onchange="addZerosToLeft(this);" name="txtToClientId" runat="server">&nbsp;<FONT color="red">*</FONT>&nbsp;&nbsp;
						</td>
					<TR>
						<TD colSpan="2" align="right"><INPUT id="hdnLeftMargin" style="WIDTH: 14px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnLeftMargin" runat="server"> <INPUT id="hdnLinesPerPage" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="75" name="hdnLinesPerPage" runat="server"> <INPUT id="hdnPrintedStny" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="N" name="hdnPrintedStny" runat="server"> <INPUT id="hdnCharsPerRow" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="90" name="hdnCharsPerRow" runat="server"> <INPUT id="hdnTopMargin" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="2" name="hdnTopMargin" runat="server"> <INPUT id="hdnBottomMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnBottomMargin" runat="server"> <INPUT id="hdnRightMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnRightMargin" runat="server"> <INPUT id="hdnFormFeed" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="Y" name="hdnFormFeed" runat="server"> <INPUT id="ExportType" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								name="ExportType" runat="server" value="PDF">&nbsp;<INPUT id="DisplayType" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="Y" name="DisplayType" runat="server">
							<asp:checkbox id="chkTextFile" runat="server" Width="68px" Text="Text File" Enabled="False"></asp:checkbox>
							<asp:button id="cmdView" accessKey="V" runat="server" Width="80px" CssClass="inputbutton" Text="View Report"
								Height="20px"></asp:button>
							<INPUT class="inputButton" id="cmdConfig" style="WIDTH: 80px; HEIGHT: 20px" accessKey="F"
								onclick="configOnclick()" type="button" value="Configure" name="cmdConfig"> <INPUT class="inputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="C"
								onclick="cmdClear_Onclick()" type="button" value="Clear" name="cmdClear"></TD>
					</TR>
				</TABLE>
			</form>
			<DIV></DIV>
		</DIV>
	</body>
</HTML>
