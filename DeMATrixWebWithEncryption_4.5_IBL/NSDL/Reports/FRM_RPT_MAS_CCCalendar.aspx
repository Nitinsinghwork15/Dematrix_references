<%@ Page language="c#" Codebehind="FRM_RPT_MAS_CCcalendar.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.FRM_RPT_MAS_CCCalender" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>FRM_RPT_MAS_CCcalendar</title>
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="../css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/tabsheet.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/IndividualAccnt.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../../core/scripts/maskcontrols.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../../nsdl/scripts/util.js"></SCRIPT>
		<script>
		var selectedCC ;
		var selectedMarket ;		
		function cmdClear_onClick()
		{
			document.all("lstCcInfo").selectedIndex = 0;
			document.all("lstMarketType").selectedIndex=0;
			document.all("txtDeadLineFromDate").value="dd/mm/yyyy"
			document.all("txtDeadLineToDate").value="dd/mm/yyyy"
			document.all("txtSettlementFromDate").value="dd/mm/yyyy";
			document.all("txtSettlementToDate").value="dd/mm/yyyy"; 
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
				oArg.rightMarginMax = 10;
				oArg.bottomMarginMax=10;			
				oArg.colPerLineMin = 85; 
				oArg.linesPerPageMin = 70 ;				
				///oArg.printedStationaryMax = 'N' ;
				oArg.topMarginMin  = 0;
				oArg.leftMarginMin = 0;	
				oArg.rightMarginMin =0;
				oArg.bottomMarginMin=0;						
				var oRetValue = window.showModalDialog("../../core/POP_RPT_Config.aspx",oArg,"dialogWidth:400px;dialogHeight:300px");
				SetReportConfig(oRetValue); 
				document.all("DisplayType").value=oRetValue.DisplayType;					
		}

		function populatelstCcInfo()
		{			
		
			var objTypesXMLDOM = new ActiveXObject("Microsoft.XMLDOM");		
			if(!objTypesXMLDOM.loadXML(XMLCCMKT.xml))
			{		
			var Err = "XML string incorrect " ;
			alert(Err);		
			}
			else
			{
			
				var nodes = objTypesXMLDOM.getElementsByTagName("CC");						
				for(var i=0 ; i < nodes.length ; i++)
				{	
				newoption = document.createElement("OPTION");
				newoption.value = nodes.item(i).attributes.item(0).text ;
				newoption.text = nodes.item(i).attributes.item(1).text + " (" + newoption.value +")" ;
				document.getElementById("lstCcInfo").add(newoption);											
				}	
				if (selectedCC  != null)	
					{								
					document.getElementById("lstCcInfo").value=selectedCC;	
					}	
				lstCcInfo_onchange(); 
			}			
		lstCcInfo_onchange(); 
	}
	
	function lstCcInfo_onchange()
		{
		
			var lstElement = document.getElementById("lstCcInfo")
			var selectedItem = lstElement.value;			
			var objTypesXMLDOM = new ActiveXObject("Microsoft.XMLDOM");	
			var OptionSize = document.getElementById("lstMarketType").options.length-1 ;
			// remove all items 
			for (var i= OptionSize; i>0; i--)		  
			document.getElementById("lstMarketType").remove(i);			
			
			if(!objTypesXMLDOM.loadXML(XMLCCMKT.xml ))
			{		
			var Err = "XML string incorrect " ;
			alert(Err);		
			}
			else
			{
			var nodes = objTypesXMLDOM.getElementsByTagName("CC_MKT/CC");						
			var listsize = document.getElementById("lstMarketType").options.length-1
				for(var i=0 ; i < nodes.length ; i++)
				{	
					if (nodes.item(i).attributes.item(0).text == selectedItem )
					{
						for(var j=0 ; j < nodes.item(i).childNodes.length ; j++)
						{
						newoption = document.createElement("OPTION");			
						newoption.value = nodes.item(i).childNodes.item(j).attributes(0).text;// nodes.item(i).attributes.item(0).text ;										
						newoption.text = nodes.item(i).childNodes.item(j).attributes(1).text  + " ("+ newoption.value + ")";//nodes.item(i).attributes.item(1).text  ;			
						document.getElementById("lstMarketType").add(newoption);				
						}
						if (selectedMarket != null)													
						document.all("lstMarketType").value= selectedMarket ;
					}			
				} //for
			}//else	
		}

		function cmdSearchSettlementNo_Onclick()
		{
		var CCId;
		var MarketType;
		var DeadLineDate;
		var BusinessDate = window.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;
			CCId = document.all("lstCcInfo").value;
				MarketType= document.all("lstMarketType").value;
				
				DeadLineDate="GT"+BusinessDate; //non pay in
			if(MarketType=="")
			{
			alert("Please Select Market Type ");
			}
			else
			{
			var retVal;	
			retVal = window.showModalDialog("SettlementNoHelpList.aspx?ccid="+CCId+"&markettype="+MarketType+"&deadlinedate="+DeadLineDate); 
			if(retVal == null)
				return;
			document.all("txtSettlementNo").value=retVal.SettlementNo;	
			}
		}
		
		
		function ValidateFilterInputs()
		{
		/*
		if(document.all("lstCcInfo").value == "0")
		{
		alert("Please Select CC Id ");
		return false;
		}*/
		
		
		var Errors = "";
		var sErrors = "";
		var DeadLineFromDate = document.all("txtDeadLineFromDate").value;
		var DeadLineToDate = document.all("txtDeadLineToDate").value;		
		var SettlementFromDate = document.all("txtSettlementFromDate").value;
		var SettlementToDate = document.all("txtSettlementToDate").value;
		
		if (DeadLineFromDate == "dd/mm/yyyy" && DeadLineToDate == "dd/mm/yyyy" &&  SettlementFromDate == "dd/mm/yyyy" &&  SettlementToDate == "dd/mm/yyyy")
		{
		 alert("Enter either Settlement Start Date or \nNSDL Deadline Date.");
		 return false;
		}
		{		
		 sErrors = ValidateDates(SettlementFromDate,SettlementToDate);
		
			if(sErrors != "")
			{
			Errors = Errors + "\nInvalid Settlement Dates :" + sErrors; 
			}
			
		sErrors = ValidateDates(DeadLineFromDate,DeadLineToDate);
		
			if(sErrors != "")
			{
			Errors = Errors + "\n\nInvalid DeadLine Dates :" + sErrors; 
			}

			if(Errors=="")
				return true
			else
			{
			alert(Errors);	
				return false			
			}
		 }
		}
		
		function addhandlers(f)
		{
		  for(var i = 0; i < f.length; i++)
		  {
			var e = f[i];      
			// Dates          
			if (e.name == "txtDeadLineFromDate" ||
			e.name == "txtDeadLineToDate" ||
			e.name == "txtSettlementFromDate" ||
			e.name == "txtSettlementToDate" 
			)
			{        
				//old event e.onkeypress = new Function ("eventHandler('DATE')") ;		
				e.onkeydown = new Function("date_onkeydown();");								
			}        
        
		 }  
		 return true ;
		 
	   }
				
		</script>
	</HEAD>
	<body onload="populatelstCcInfo();addhandlers(document.all)">
		<form id="View_CC_calendar" method="post" target="RptFrame" runat="server">
			<div>
				<TABLE id="Table1" style="WIDTH: 734px; HEIGHT: 24px" cellSpacing="0" cellPadding="0" width="734"
					border="0">
					<TR>
						<TD><asp:label id="lblTitle" runat="server" CssClass="pagetitle" BackColor="Transparent" Width="264px">CC Calender</asp:label></TD>
					</TR>
					<TR>
						<TD><asp:label id="lblMessage" runat="server" ForeColor="Red" WIDTH="526px"></asp:label></TD>
					</TR>
				</TABLE>
				<table style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; BORDER-BOTTOM: 1px solid">
					<TR>
						<TD></TD>
						<TD></TD>
						<TD></TD>
						<TD></TD>
					</TR>
					<tr>
						<td>CC Id&nbsp;
						</td>
						<td colSpan="3"><SELECT id="lstCcInfo" style="WIDTH: 292px" onchange="lstCcInfo_onchange()" name="lstCcInfo"
								runat="server">
								<OPTION value="0" selected>- Select CC Details -</OPTION>
							</SELECT>&nbsp;
						</td>
					</tr>
					<TR>
						<TD>Market Type</TD>
						<TD colSpan="3"><SELECT id="lstMarketType" style="WIDTH: 166px" name="lstMarketType" runat="server">
								<OPTION value="0" selected>-- ALL --</OPTION>
							</SELECT></TD>
					</TR>
					<TR>
						<TD>Settlement Start Date From</TD>
						<TD><INPUT class="inputtext" id="txtSettlementFromDate" style="WIDTH: 94px; HEIGHT: 20px" type="text"
								maxLength="10" size="10" value="dd/mm/yyyy" name="Text1" runat="server"><font color="red">*</font></TD>
						<TD>To&nbsp;</TD>
						<TD><INPUT class="inputtext" id="txtSettlementToDate" style="WIDTH: 91px; HEIGHT: 20px" type="text"
								maxLength="10" size="9" value="dd/mm/yyyy" name="Text2" runat="server"><font color="red">*</font></TD>
					</TR>
					<TR>
						<TD>NSDL Deadline Date From
						</TD>
						<TD><INPUT class="inputtext" id="txtDeadLineFromDate" style="WIDTH: 95px; HEIGHT: 20px" type="text"
								maxLength="10" size="10" value="dd/mm/yyyy" name="Text3" runat="server"><font color="red">*</font></TD>
						<TD>To
						</TD>
						<TD><INPUT class="inputtext" id="txtDeadLineToDate" style="WIDTH: 92px; HEIGHT: 20px" type="text"
								maxLength="10" size="10" value="dd/mm/yyyy" name="Text4" runat="server"><font color="red">*</font></TD>
					</TR>
					<TR>
						<TD style="HEIGHT: 22px">Settlement No. From</TD>
						<TD style="HEIGHT: 22px"><INPUT class="inputtext" id="txtSettlementNoFrom" style="WIDTH: 96px; HEIGHT: 20px" type="text"
								maxLength="7" size="10" name="txtSettlementNoFrom" runat="server"></TD>
						<TD style="HEIGHT: 22px">To&nbsp;</TD>
						<TD style="HEIGHT: 22px"><INPUT class="inputtext" id="txtSettlementNoTo" style="WIDTH: 95px; HEIGHT: 20px" type="text"
								maxLength="7" size="10" name="txtSettlementNoTo" runat="server"></TD>
					</TR>
					<TR>
						<TD align="right" colSpan="4"><INPUT id="hdnTopMargin" style="WIDTH: 23px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnTopMargin" runat="server"> <INPUT id="hdnLeftMargin" style="WIDTH: 21px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnLeftMargin" runat="server"> <INPUT id="hdnLinesPerPage" style="WIDTH: 27px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="70" name="hdnLinesPerPage" runat="server"> <INPUT id="hdnCharsPerRow" style="WIDTH: 25px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="80" name="hdnCharsPerRow" runat="server"> <INPUT id="hdnPrintedStny" style="WIDTH: 22px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="N" name="hdnPrintedStny" runat="server"> <INPUT id="hdnBottomMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnBottomMargin" runat="server"> <INPUT id="hdnRightMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnRightMargin" runat="server"> <INPUT id="hdnFormFeed" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="Y" name="hdnFormFeed" runat="server"> <INPUT id="DisplayType" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								name="DisplayType" runat="server" value="VIEW"> <INPUT id="chkTextFile" type="checkbox" CHECKED name="chkTextFile" runat="server" disabled>Text&nbsp;Report
							<INPUT class="inputbutton" id="cmdView" style="WIDTH: 80px; HEIGHT: 20px" accessKey="v"
								onclick="return ValidateFilterInputs();" type="submit" value="View Report" name="cmdView"
								runat="server"> <INPUT class="InputButton" id="Config" style="WIDTH: 80px; HEIGHT: 20px" accessKey="F"
								onclick="configOnclick()" type="button" value="Configure" name="cmdConfig"> <INPUT class="InputButton" id="cmdClear" style="WIDTH: 80px" accessKey="C" onclick="cmdClear_onClick()"
								type="button" value="Clear" name="cmdClear">&nbsp;
						</TD>
					</TR>
				</table>
			</div>
		</form>
	</body>
</HTML>
