<%@ Page language="c#" Codebehind="FRM_RPT_FA_ClientWiseTotalBilling.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.FRM_RPT_FA_ClientWiseTotalBilling" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>FRM_RPT_FA_ClientWiseTotalBilling</title>
		<meta name="GENERATOR" Content="Microsoft Visual Studio .NET 7.1">
		<meta name="CODE_LANGUAGE" Content="C#">
		<meta name="vs_defaultClientScript" content="JavaScript">
		<meta name="vs_targetSchema" content="http://schemas.microsoft.com/intellisense/ie5">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<script language="javascript">
		
		function submitMe()
		{
			var retVal = false;
			
			var sFromDate = document.all("txtFromDate").value;
			var sToDate = document.all("txtToDate").value;
			var sFClientId= document.all("txtFromClientId").value;
			var sTClientId= document.all("txtToClientId").value;
			if (sFClientId !="" && sTClientId != "")
			{
				if(sFClientId > sTClientId)
				{ 
					alert("From Client Id can not be greater than To Client Id.");
					return false;
				}
			}
			
			if (sFromDate.length == 0)
			{
				alert("Enter valid From Date");
				return retVal;
			}
			if (sToDate.length == 0)
			{
				alert("Enter valid To Date");
				return retVal;
			}
			retVal = isDate(sFromDate,"dd/MM/yyyy") 
				&& isDate(sToDate,"dd/MM/yyyy");
			
			if((sFromDate.length == 0) && (sToDate.length == 0))
			{
				return true;
			}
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
		function ClearFilter()
		{
			document.all("txtFromClientId").value="";
			document.all("txtToClientId").value="";
			document.all("txtFromDate").value="dd/mm/yyyy";
			document.all("txtToDate").value="dd/mm/yyyy";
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
		
		</script>
	</HEAD>
	<body language="javascript" onload="InitializeMenuArea();addhandlers(document.all)">
		<DIV style="LEFT: 50px; VISIBILITY: visible; WIDTH: 0.01%; POSITION: absolute; TOP: 5px; HEIGHT: 224px">
			<form id="Form1" method="post" runat="server">
				<table>
					<TR>
						<TD><asp:label id="lblTitle" runat="server" BackColor="Transparent" Width="264px" CssClass="pagetitle"> Clientwise Total Billing</asp:label></TD>
					</TR>
					<TR>
						<TD><asp:label id="lblMessage" runat="server" Width="131px" CssClass="LabelError"></asp:label></TD>
					</TR>
				</table>
				<TABLE id="Table1" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; WIDTH: 552px; BORDER-BOTTOM: 1px solid; HEIGHT: 163px"
					cellSpacing="0" cellPadding="1" border="0">
					<TR>
						<TD colspan="2" style="HEIGHT: 17px">
							Date From&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; <INPUT class="InputText" id="txtFromDate" style="HEIGHT: 20px" type="text" maxLength="10"
								size="12" value="dd/mm/yyyy" name="txtFromDate" runat="server">&nbsp;To&nbsp;
							<INPUT class="InputText" id="txtToDate" style="WIDTH: 85px; HEIGHT: 20px" type="text" maxLength="10"
								size="12" value="dd/mm/yyyy" name="txtToDate" runat="server">
						</TD>
					</TR>
					<TR>
						<TD colspan="1" style="HEIGHT: 12px">
							Client id From&nbsp;&nbsp;&nbsp; <INPUT class="inputText" id="txtFromDPId" style="WIDTH: 80px; HEIGHT: 20px" type="text"
								maxLength="8" size="8" name="txtFromDPId" runat="server" readOnly><INPUT class="inputText" id="txtFromClientId" style="WIDTH: 80px; HEIGHT: 20px" type="text"
								maxLength="8" onchange="addZerosToLeft(this);CopyTo(this.value,'txtToClientId')" size="8" name="txtFromClientId" runat="server">&nbsp;To&nbsp;
							<INPUT class="inputText" id="txtToDPId" style="WIDTH: 80px; HEIGHT: 20px" type="text" maxLength="8"
								size="8" name="txtToDPId" runat="server" readOnly><INPUT class="inputText" id="txtToClientId" style="WIDTH: 85px; HEIGHT: 20px" type="text"
								maxLength="8" size="8" onchange="addZerosToLeft(this);" name="txtToClientId" runat="server">
						</TD>
						&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<TD style="HEIGHT: 12px"></TD>
					</TR>
					<TR>
						<TD style="HEIGHT: 13px"><INPUT id="chkOpeningBalance" type="checkbox" name="chkOpeningBalance" runat="server">&nbsp;Debit 
							Credit Notes for Clients
						</TD>
					</TR>
					<TR>
						<TD colSpan="2" align="right"><INPUT id="ExportType" style="WIDTH: 19px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								name="ExportType" runat="server" value="PDF"> <INPUT id="hdnLeftMargin" style="WIDTH: 14px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnLeftMargin" runat="server"> <INPUT id="hdnLinesPerPage" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="75" name="hdnLinesPerPage" runat="server"> <INPUT id="hdnPrintedStny" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="N" name="hdnPrintedStny" runat="server"> <INPUT id="hdnCharsPerRow" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="90" name="hdnCharsPerRow" runat="server"> <INPUT id="hdnTopMargin" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="2" name="hdnTopMargin" runat="server"> <INPUT id="hdnBottomMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnBottomMargin" runat="server"> <INPUT id="hdnRightMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnRightMargin" runat="server"> <INPUT id="hdnFormFeed" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="Y" name="hdnFormFeed" runat="server"><INPUT id="DisplayType" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="Y" name="DisplayType" runat="server">
							<asp:checkbox id="chkTextFile" runat="server" Width="68px" Text="Text File" Enabled="False"></asp:checkbox>
							<asp:button id="cmdView" accessKey="V" runat="server" CssClass="inputbutton" Width="80px" Text="View Report"
								Height="20px"></asp:button>
							<INPUT class="inputButton" id="cmdConfig" style="WIDTH: 80px; HEIGHT: 20px" accessKey="F"
								onclick="configOnclick()" type="button" value="Configure" name="cmdConfig"> <INPUT class="inputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="C"
								onclick="ClearFilter()" type="button" value="Clear" name="cmdClear"></TD>
					</TR>
				</TABLE>
			</form>
		</DIV>
	</body>
</HTML>
