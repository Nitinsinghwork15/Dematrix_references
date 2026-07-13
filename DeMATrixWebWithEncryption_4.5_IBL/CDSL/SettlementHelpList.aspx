<%@ Page language="c#" Codebehind="SettlementHelpList.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.SettlementHelpList" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>Settlement Help List</title>
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="../CDSL/css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<script>
		var selectedExchange ;
		var selectedMarket ;			
		function lstExchangeInfo_onchange1()
		{
			
			var lstElement = document.getElementById("txtSearchExchangeID")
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
		
		function body_onload()
		{
		addhandlers(document.all);
			if(document.all("hdnFrmSubOnload").value == "true")
			{
				var oArgrequest = window.dialogArguments;
				
				if(typeof(oArgrequest) != "undefined" && typeof(oArgrequest) != "unknown" && typeof(oArgrequest) != null )
				{
					if (typeof(oArgrequest.ExchangeId)!= "undefined" )
					document.all("txtSearchExchangeID").value=oArgrequest.ExchangeId;
					
					selectedExchange=document.all("txtSearchExchangeID").value;
					lstExchangeInfo_onchange1();
					
					if (typeof(oArgrequest.MarketType)!= "undefined" && typeof(oArgrequest.MarketType)!= null)
					{
						document.all("lstMarketType").value = oArgrequest.MarketType;
						selectedMarket=oArgrequest.MarketType;
					}
					
					
					if (typeof(oArgrequest.compareOperator)!= "undefined" )
					document.all("lstCmp").value = oArgrequest.compareOperator;					
					
					if (typeof(oArgrequest.stmtDateFrom)!= "undefined" )
					document.all("txtSttmtDateFrm").value = oArgrequest.stmtDateFrom;
					
					if (typeof(oArgrequest.stmtDateTo)!= "undefined" )
					document.all("txtSttmtDateTo").value = oArgrequest.stmtDateTo;
					
					if (typeof(oArgrequest.EarMrkDate)!= "undefined" )
					document.all("txtEarMarkDate").value = oArgrequest.EarMrkDate;										
				    
				    //document.forms[0].submit(); 	
				}								
			}
			lstExchangeInfo_onchange1();
			selectedExchange=document.getElementById("txtSearchExchangeID").value;
			
		}
		
		function addhandlers(f)
		{
			for(var i = 0; i < f.length; i++)
			{
				var e = f[i];      
				if (e.name == "txtEarMarkDate"
					) 
				{
					e.onkeydown = new Function("date_onkeydown();");
				}
				else if (
							e.name == "txtSearchSettlementNo"
					)
				{   
					e.onkeypress = new Function ("eventHandler('NUMBER')");		
				} 
				
			}
			return true;
		}
		</script>
	</HEAD>
	<body onload="body_onload();">
		<form id="FormatIdHelpList" method="post" runat="server">
			<TABLE id="Table1" style="HEIGHT: 92px" cellSpacing="0" cellPadding="0" border="1">
				<TR>
					<TD>Exchange ID</TD>
					<TD><INPUT class="InputText" id="txtSearchExchangeID" style="WIDTH: 60px; HEIGHT: 20px" type="text"
							onblur="lstExchangeInfo_onchange1();" maxLength="4" name="txtSearchExchangeID" runat="server"></TD>
					<TD>Settlement No</TD>
					<TD><INPUT class="InputText" id="txtSearchSettlementNo" style="WIDTH: 136px; HEIGHT: 20px"
							type="text" maxLength="7" size="17" name="txtSearchSettlementNo" runat="server"></TD>
				<TR>
					<TD>Market Type</TD>
					<TD colSpan="3"><SELECT id="lstMarketType" style="WIDTH: 209px" name="lstMarketType" runat="server">
							<OPTION value="-1" selected>-- ALL --</OPTION>
						</SELECT></TD>
				</TR>
				<TR>
					<TD>Earmark Dates
					</TD>
					<TD align="left" colSpan="2"><asp:dropdownlist id="lstCmp" runat="server" Width="56px">
							<asp:ListItem Value="None">None</asp:ListItem>
							<asp:ListItem Value="GT">&gt;</asp:ListItem>
							<asp:ListItem Value="GE">&gt;=</asp:ListItem>
							<asp:ListItem Value="LT">&lt;</asp:ListItem>
							<asp:ListItem Value="LE">&lt;=</asp:ListItem>
							<asp:ListItem Value="EQ">=</asp:ListItem>
						</asp:dropdownlist></TD>
					<TD><INPUT class="InputText" id="txtEarMarkDate" style="WIDTH: 80px; HEIGHT: 20px" type="text"
							maxLength="10" size="8" value="dd/mm/yyyy" name="txtEarMarkDate" runat="server"></TD>
				</TR>
				<TR>
					<td align="right" colSpan="4"><asp:button id="CmdSearchSettlement" runat="server" Width="80px" Text="Search" Font-Size="X-Small"
							CssClass="InputButton" Height="20px"></asp:button></td>
				</TR>
			</TABLE>
			<TABLE id="Table2" style="WIDTH: 95%; HEIGHT: 60px" cellSpacing="0" cellPadding="0" width="544"
				border="0">
				<TR>
					<TD id="pnlresult" style="DISPLAY : none" runat="server"><INPUT class="InputButton" id="cmdFirst" title="Move to First Page" style="DISPLAY: none; WIDTH: 20px; HEIGHT: 20px"
							type="button" value="<<" name="cmdFirst" runat="server"><asp:button id="cmdPrev" runat="server" Width="20px" Text="<" CssClass="InputButton" Height="20px"
							Visible="False"></asp:button>&nbsp;Page&nbsp;
						<asp:label id="currentpg" runat="server" Width="16px">1</asp:label>&nbsp;&nbsp; 
						of&nbsp;
						<asp:label id="TotalPg" runat="server" Width="19px">1</asp:label><asp:button id="cmdNext" runat="server" Width="20px" Text=">" CssClass="InputButton" Height="20px"
							Visible="False"></asp:button><INPUT class="InputButton" id="cmdLast" title="Move to Last Page" style="DISPLAY: none; WIDTH: 20px; HEIGHT: 20px"
							type="button" value=">>" runat="server">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 
						&nbsp;
						<asp:label id="lblPageDetails" runat="server" Width="158px"></asp:label></TD>
				</TR>
				<TR>
					<TD><asp:xml id="XmlSettlementLookup" runat="server" TransformSource="css/SettlementHelpList.xslt"></asp:xml></TD>
				</TR>
			</TABLE>
			<asp:label id="lblMsg" runat="server" Width="399px" EnableViewState="False" ForeColor="Red"></asp:label><INPUT id="hdnFrmSubOnload" type="hidden" value="true" name="hdnFrmSubOnload" runat="server">
		</form>
	</body>
</HTML>
