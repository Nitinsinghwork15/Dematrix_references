<%@ Page language="c#" Codebehind="View_CC_calendar.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.View_CC_calendar" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
  <HEAD>
		<title>View_CC_calendar</title>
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
		<SCRIPT language="Javascript" src="scripts/IndividualAExchangent.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<script>
		var selectedExchange ;
		var selectedMarket ;		
		
		function cmdClear_onclick()
		{			
			document.all("lstExchangeInfo").selectedIndex = 0 ;
			document.all("lstMarketType").selectedIndex   = 0 ;
			document.all("txtSettlementFromDate").value =  "dd/mm/yyyy";
			document.all("txtDeadLineFromDate").value =  "dd/mm/yyyy" ;
			document.all("txtSettlementToDate").value =  "dd/mm/yyyy" ;
			document.all("txtDeadLineToDate").value =  "dd/mm/yyyy" ;
		}
		function populatelstExchangeInfo()
		{			
			
			var objTypesXMLDOM = new ActiveXObject("Microsoft.XMLDOM");		
			
			if(!objTypesXMLDOM.loadXML(XMLExchangeMKT.xml))
			{		
			var Err = "XML string incorrect " ;
			alert(Err);		
			}
			else
			{
			
				var nodes = objTypesXMLDOM.getElementsByTagName("Exchange");						
				for(var i=0 ; i < nodes.length ; i++)
				{	
				newoption = document.createElement("OPTION");
				newoption.value = nodes.item(i).attributes.item(0).text ;
				newoption.text = nodes.item(i).attributes.item(1).text + " (" + newoption.value +")" ;
				document.getElementById("lstExchangeInfo").add(newoption);											
				}	
				if (selectedExchange  != null)	
					{								
					document.getElementById("lstExchangeInfo").value=selectedExchange;	
					}	
				//lstExchangeInfo_onchange(); 
			}			
		lstExchangeInfo_onchange(); 
	}
	
	function lstExchangeInfo_onchange()
		{
		
			var lstElement = document.getElementById("lstExchangeInfo")
			var selectedItem = lstElement.value;			
			var objTypesXMLDOM = new ActiveXObject("Microsoft.XMLDOM");	
			var OptionSize = document.getElementById("lstMarketType").options.length-1 ;
			// remove all items 
			for (var i= OptionSize; i>0; i--)		  
			document.getElementById("lstMarketType").remove(i);			
			
			if(!objTypesXMLDOM.loadXML(XMLExchangeMKT.xml ))
			{		
			var Err = "XML string incorrect " ;
			alert(Err);		
			}
			else
			{
			var nodes = objTypesXMLDOM.getElementsByTagName("Exchange_MKT/Exchange");						
			var listsize = document.getElementById("lstMarketType").options.length-1
			var tmpselectedMarket=0;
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
							if(selectedMarket==nodes.item(i).childNodes.item(j).attributes(0).text)
								tmpselectedMarket=1;
						}
						if (selectedMarket != null)													
						{
							document.all("lstMarketType").value= selectedMarket ;
							
						}
						else
						{
							document.all("lstMarketType").value="-1";
							
						}
					}			
				} //for
				if(tmpselectedMarket!=1)
				{
					document.all("lstMarketType").value="-1";
					selectedMarket = null;
				}
			}//else	
		}

		function cmdSearchSettlementNo_Onclick()
		{
		var ExchangeId;
		var MarketType;
		var DeadLineDate;
		var BusinessDate = window.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;
			ExchangeId = document.all("lstExchangeInfo").value;
				MarketType= document.all("lstMarketType").value;
				
				DeadLineDate="GT"+BusinessDate; //non pay in
			if(MarketType=="")
			{
			alert("Please Select Market Type ");
			}
			else
			{
			var retVal;	
			retVal = window.showModalDialog("SettlementNoHelpList.aspx?Exchangeid="+ExchangeId+"&markettype="+MarketType+"&deadlinedate="+DeadLineDate); 
			if(retVal == null)
				return;
			document.all("txtSettlementNo").value=retVal.SettlementNo;	
			}
		}
		
		
		function ValidateFilterInputs()
		{
		/*
		if(document.all("lstExchangeInfo").value == "0")
		{
		alert("Please Select Exchange Id ");
		return false;
		}*/
		var Errors = "";
		var sErrors = "";
		var DeadLineFromDate = document.all("txtDeadLineFromDate").value;
		var DeadLineToDate = document.all("txtDeadLineToDate").value;
		
		var SettlementFromDate = document.all("txtSettlementFromDate").value;
		var SettlementToDate = document.all("txtSettlementToDate").value;

		 sErrors = ValidateDates(SettlementFromDate,SettlementToDate,"SettlementDate");
		
			if(sErrors != "")
			{
			Errors = Errors +  sErrors; 
			}
			
		sErrors = ValidateDates(DeadLineFromDate,DeadLineToDate,"DeadlineDate");
		
			if(sErrors != "")
			{
			Errors = Errors +  sErrors; 
			}
			
			

			if(Errors=="")
				return true
			else
			{
			alert(Errors);	
				return false			
			}
		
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
									return "Invalid Settlement Start Date, From Date is greater than To Date." ;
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
							return "Enter Valid CDSL Deadline Date Range";
							
						}
						else if((FromDate != "dd/mm/yyyy") && (ToDate =="dd/mm/yyyy"))
						{
							
							return "Enter Valid CDSL Deadline Date Range";
							
						}
						if((FromDate != "dd/mm/yyyy") && (ToDate !="dd/mm/yyyy"))
						{
							var retValCompare = compareDates(FromDate, ToDate);
							if(!retValCompare)
							{
									return "Invalid CDSL Deadline Date, From Date is greater than To Date." ;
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
	<body onload="InitializeMenuArea();populatelstExchangeInfo();addhandlers(document.all)">
		<DIV style="Z-INDEX: 1; LEFT: 50px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 10px">
			<form id="View_CC_calendar" method="post" runat="server">
				<TABLE id="Table1" cellSpacing="0" cellPadding="0" width="100%" border="0">
					<TR>
						<TD>
							<asp:label id="lblTitle" runat="server" CssClass="pagetitle" Width="328px" Font-Bold="True" Font-Size="X-Small" Height="20px" BackColor="Transparent">Settlement Master</asp:label></TD>
					</TR>
					<TR>
						<TD><asp:label id="lblMessage" runat="server" WIDTH="526px" ForeColor="Red"></asp:label></TD>
					</TR>
					<TR>
						<TD>
							<TABLE id="Table2" cellSpacing="0" cellPadding="0" width="100%" border="0" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; BORDER-BOTTOM: 1px solid">
								<TR>
									<TD style="WIDTH: 195px">Exchange Id</TD>
									<TD colSpan="4"><SELECT id="lstExchangeInfo" style="WIDTH: 387px" onchange="lstExchangeInfo_onchange()" name="lstExchangeInfo" runat="server">
											<OPTION value="0" selected>- Select Exchange Details -</OPTION>
										</SELECT></TD>
									<TD></TD>
								</TR>
								<TR>
									<TD style="WIDTH: 195px">Market Type</TD>
									<TD style="WIDTH: 403px"><SELECT id="lstMarketType" style="WIDTH: 209px" name="lstMarketType" runat="server">
											<OPTION value="-1" selected>-- ALL --</OPTION>
										</SELECT></TD>
									<TD style="WIDTH: 317px"></TD>
									<TD style="WIDTH: 140px"></TD>
									<TD></TD>
								</TR>
								<TR>
									<TD style="WIDTH: 195px">Settlement Start Date From</TD>
									<TD style="WIDTH: 403px"><INPUT class="inputtext" id="txtSettlementFromDate" type="text" maxLength="10" value="dd/mm/yyyy" name="Text1" runat="server" style="WIDTH: 94px; HEIGHT: 17px" size="10">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;To&nbsp;&nbsp;&nbsp; 
            <INPUT class=inputtext id=txtSettlementToDate 
            style="WIDTH: 91px; HEIGHT: 17px" type=text maxLength=10 size=9 
            value="dd/mm/yyyy" name=Text2 runat="server"></TD>
									<TD style="WIDTH: 317px" colSpan=2></TD>
          <TD></TD>
								</TR>
        <TR>
									<TD style="WIDTH: 195px">CDSL Deadline Date From
									</TD>
									<TD style="WIDTH: 403px"><INPUT class="inputtext" id="txtDeadLineFromDate" type="text" maxLength="10" value="dd/mm/yyyy" name="Text3" runat="server" style="WIDTH: 94px; HEIGHT: 17px" size="10">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;To&nbsp;&nbsp;&nbsp;&nbsp;<INPUT class="inputtext" id="txtDeadLineToDate" type="text" maxLength="10" value="dd/mm/yyyy" name="Text4" runat="server" style="WIDTH: 91px; HEIGHT: 17px" size="10"></TD>
									<TD style="WIDTH: 317px" colSpan=2></TD>
          <TD vAlign=top align=right></TD></TR>
        <TR>
          <TD></TD>
          <TD align=right colSpan=3><INPUT class=inputbutton id=cmdView style="WIDTH: 80px; HEIGHT: 20px" accessKey=E onclick="return ValidateFilterInputs();" type=submit value=Search runat="server"> 
<INPUT class=inputButton id=cmdClear style="WIDTH: 85px; HEIGHT: 20px" accessKey=C onclick=cmdClear_onclick() type=button value=Clear name=cmdClear Height="20px" Width="90px" CssClass="inputButton" Text="Clear"></TD>
          <TD vAlign=top align=right></TD></TR>
							</TABLE>
						</TD>
					</TR>
  <TR>
    <TD>
<asp:button id=cmdFirst accessKey={ designtimesp="24947" runat="server" Height="20px" Width="20px" CssClass="InputButton" Text="<<"></asp:button>
<asp:button id=cmdPrev accessKey=, runat="server" Height="20px" Width="20px" CssClass="InputButton" Text="<"></asp:button>&nbsp;page 
<asp:label id=currentpg runat="server" Width="16px">1</asp:label>of&nbsp; 
<asp:label id=TotalPg runat="server" Width="19px">1</asp:label>&nbsp; 
<asp:button id=cmdNext accessKey=. runat="server" Height="20px" Width="20px" CssClass="InputButton" Text=">"></asp:button>
<asp:button id=cmdLast accessKey=} designtimesp="24952" runat="server" Height="20px" Width="20px" CssClass="InputButton" Text=">>"></asp:button></TD></TR>
  <TR>
    <TD>
<asp:xml id=XmlExchangeCalendar runat="server" TransformSource="css/View_CC_calendar.xslt"></asp:xml></TD></TR>
				</TABLE>
			</form>
		</DIV>
	</body>
</HTML>
