<%@ Page language="c#" Codebehind="View_CC_calendar.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.View_CC_calendar" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>View Settlement Calendar</title>
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/tabsheet.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/IndividualAccnt.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<script>
		var selectedCC ;
		var selectedMarket ;		
		function cmdClear_onclick()
		{	
			document.all("lstCcInfo").selectedIndex = 0 ;
			document.all("lstMarketType").selectedIndex = 0 ;
			document.all("txtSettlementFromDate").value = "dd/mm/yyyy";
			document.all("txtSettlementToDate").value = "dd/mm/yyyy";
			document.all("txtDeadLineFromDate").value = "dd/mm/yyyy";
			document.all("txtDeadLineToDate").value = "dd/mm/yyyy"; 			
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
						
						if(document.all("lstMarketType").value=="")
							document.all("lstMarketType").value= 0 ;
						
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
		/*if(document.all("lstCcInfo").value == "0")
		{
		alert("Please Select CC Id ");
		return false;
		}
		*/
		var Errors = "";
		var sErrors=false;
		var DeadLineFromDate = document.all("txtDeadLineFromDate").value;
		var DeadLineToDate = document.all("txtDeadLineToDate").value;
		
		var SettlementFromDate = document.all("txtSettlementFromDate").value;
		var SettlementToDate = document.all("txtSettlementToDate").value;

		sErrors = ValidateDates(SettlementFromDate,SettlementToDate, "SettlementDate");
					
			if(sErrors != "")
			{
				Errors = sErrors; 
			}
			
		sErrors = ValidateDates(DeadLineFromDate,DeadLineToDate,"DeadlineDate");
		
			if(sErrors != "")
			{
				Errors = sErrors; 
			}
		
		
			if(Errors=="")
				return true
			else
			{
				alert(Errors);	
				return false			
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
		
		
		function ValidateDates(PFromDate,PToDate, type)
		{
			try
			{		
					var retVal = false;
					
					if(type == "SettlementDate")
					{
						var FromDate = PFromDate;
						var ToDate = PToDate;
						retVal = isDate(FromDate,"dd/MM/yyyy") 
							&& isDate(ToDate,"dd/MM/yyyy");		
							
						if((FromDate == "dd/mm/yyyy") && (ToDate !="dd/mm/yyyy"))
						{
							return "Enter Valid Settlement Date Range";
							
						}
						else if((FromDate != "dd/mm/yyyy") && (ToDate =="dd/mm/yyyy"))
						{
							return "Enter Valid Settlement Date Range";
							
						}
						if((FromDate != "dd/mm/yyyy") && (ToDate !="dd/mm/yyyy"))
						{
							var retValCompare = compareDates(FromDate, ToDate);
							if(!retValCompare)
							{
									return "Invalid Settlement Start Date, From Date is greater than To Date.";
							}
						}
					}
					retVal = false;
					if(type == "DeadlineDate")
					{
						var FromDate = PFromDate;
						var ToDate = PToDate;
						
						retVal = isDate(FromDate,"dd/MM/yyyy") 
							&& isDate(ToDate,"dd/MM/yyyy");			
						if((FromDate == "dd/mm/yyyy") && (ToDate !="dd/mm/yyyy"))
						{
							return "Enter Valid NSDL Deadline Date Range";
							
						}
						else if((FromDate != "dd/mm/yyyy") && (ToDate =="dd/mm/yyyy"))
						{
							
							return "Enter Valid NSDL Deadline Date Range";
							
						}
						if((FromDate != "dd/mm/yyyy") && (ToDate !="dd/mm/yyyy"))
						{
							var retValCompare = compareDates(FromDate, ToDate);
							if(!retValCompare)
							{
									return "Invalid NSDL Deadline Date, From Date is greater than To Date.";
							}
						}
					}
					return "";
			}
			catch(err)
			{
				
				return "Invalid Date Range";
			}
		}
		
		</script>
	</HEAD>
	<body onload="InitializeMenuArea();populatelstCcInfo();addhandlers(document.all)">
		<DIV style="Z-INDEX: 1; LEFT: 50px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 5px; HEIGHT: 184px">
			<form id="View_CC_calendar" method="post" encType="multipart/form-data" runat="server">
				<TABLE id="Table1" cellSpacing="0" cellPadding="0" width="100%" border="0">
					<TR>
						<TD>
							<asp:label id="lblTitle" runat="server" Width="264px" CssClass="pagetitle" BackColor="Transparent">Settlement Calendar</asp:label></TD>
					</TR>
					<TR>
						<TD><asp:label id="lblMessage" runat="server" WIDTH="526px" ForeColor="Red" CssClass="clsMsg"></asp:label></TD>
					</TR>
					<TR>
						<TD>
							<TABLE id="Table2" cellSpacing="0" cellPadding="0" width="100%" border="0" style="BORDER-RIGHT: lightsteelblue 1px solid; BORDER-TOP: lightsteelblue 1px solid; BORDER-LEFT: lightsteelblue 1px solid; BORDER-BOTTOM: lightsteelblue 1px solid">
								<TR>
									<TD style="WIDTH: 185px">CC Id</TD>
									<TD colSpan="4"><SELECT id="lstCcInfo" style="WIDTH: 292px" onchange="lstCcInfo_onchange()" name="lstCcInfo"
											runat="server">
											<OPTION value="0" selected>- Select CC Details -</OPTION>
										</SELECT></TD>
									<TD></TD>
								</TR>
								<TR>
									<TD style="WIDTH: 185px">Market Type</TD>
									<TD style="WIDTH: 168px" colspan="3"><SELECT id="lstMarketType" style="WIDTH: 228px" name="lstMarketType" runat="server">
											<OPTION value="0" selected>-- ALL --</OPTION>
										</SELECT></TD>
									<TD></TD>
								</TR>
								<TR>
									<TD style="WIDTH: 185px; HEIGHT: 3px">Settlement Start Date between</TD>
									<TD style="WIDTH: 84px; HEIGHT: 3px"><INPUT class="inputtext" id="txtSettlementFromDate" type="text" maxLength="10" value="dd/mm/yyyy"
											name="Text1" runat="server" style="WIDTH: 80px; HEIGHT: 20px" size="7"></TD>
									<TD style="HEIGHT: 3px">&nbsp;and &nbsp;<INPUT class="inputtext" id="txtSettlementToDate" type="text" maxLength="10" value="dd/mm/yyyy"
											name="Text2" runat="server" style="WIDTH: 80px; HEIGHT: 20px" size="8"></TD>
									<TD style="WIDTH: 140px; HEIGHT: 3px"></TD>
									<TD style="HEIGHT: 3px"></TD>
								</TR>
								<TR>
									<TD style="WIDTH: 185px; HEIGHT: 4px">NSDL Deadline Date between
									</TD>
									<TD style="WIDTH: 84px; HEIGHT: 4px"><INPUT class="inputtext" id="txtDeadLineFromDate" type="text" maxLength="10" value="dd/mm/yyyy"
											name="Text3" runat="server" style="WIDTH: 80px; HEIGHT: 20px" size="7"></TD>
									<TD style="HEIGHT: 4px">&nbsp;and &nbsp;<INPUT class="inputtext" id="txtDeadLineToDate" type="text" maxLength="10" value="dd/mm/yyyy"
											name="Text4" runat="server" style="WIDTH: 80px; HEIGHT: 20px" size="8"></TD>
									<TD style="WIDTH: 140px; HEIGHT: 4px"></TD>
									<TD style="HEIGHT: 4px"></TD>
								</TR>
								<TR>
									<TD style="WIDTH: 185px">&nbsp;</TD>
									<TD style="WIDTH: 84px"></TD>
									<TD></TD>
									<TD style="WIDTH: 140px"></TD>
									<TD></TD>
								</TR>
								<TR>
									<TD style="WIDTH: 185px"></TD>
									<TD style="WIDTH: 84px"></TD>
									<TD colSpan="3">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; <INPUT class="inputbutton" id="cmdView" style="WIDTH: 90px; HEIGHT: 20px" onclick="return ValidateFilterInputs();"
											type="submit" value="Search" runat="server" accessKey="e"> <INPUT class="inputButton" id="cmdClear" style="WIDTH: 85px; HEIGHT: 20px" onclick="cmdClear_onclick()"
											type="button" value="Clear" name="cmdClear" CssClass="inputButton" Width="90px" Height="20px" Text="Clear" accessKey="c">&nbsp;&nbsp;</TD>
								</TR>
							</TABLE>
						</TD>
					</TR>
					<TR>
						<TD>&nbsp;<asp:button id="cmdFirst" runat="server" Text="<<" CssClass="InputButton" Width="20px" Height="20px"
								accessKey="["></asp:button>&nbsp;<asp:button id="cmdPrev" runat="server" Text="<" CssClass="InputButton" Width="20px" Height="20px"
								accessKey=","></asp:button>&nbsp;Page
							<asp:label id="currentpg" runat="server" Width="16px">1</asp:label>of&nbsp;
							<asp:label id="TotalPg" runat="server" Width="19px">1</asp:label>&nbsp;
							<asp:button id="cmdNext" runat="server" Text=">" CssClass="InputButton" Width="20px" Height="20px"
								accessKey="."></asp:button>&nbsp;<asp:button id="cmdLast" runat="server" Text=">>" CssClass="InputButton" Width="20px" Height="20px"
								accessKey="]"></asp:button></TD>
					</TR>
					<TR>
						<TD><asp:xml id="XmlCcCalendar" runat="server" TransformSource="css/View_CC_Calendar.xslt"></asp:xml></TD>
					</TR>
				</TABLE>
			</form>
		</DIV>
	</body>
</HTML>
