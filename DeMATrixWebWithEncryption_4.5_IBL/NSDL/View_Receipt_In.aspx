<%@ Page language="c#" Codebehind="View_Receipt_In.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.Scripts.View_Receipt_In" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>View_Receipt_In</title>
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
			document.all("txtCMId").value = "";
			document.all("txtCMName").value = "";
			document.all("lstCcInfo").selectedIndex = 0 ;
			document.all("lstMarketType").selectedIndex = 0;
			document.all("txtSettlementNo").value = "";
			document.all("txtISINNo").value = "";
			document.all("txtISINShortName").value = "";		
	   }
	   
	 function cmdSearchISIN_Onclick()
		{
		var retVal; 
		var oArg = new Object();	
		oArg.AcctType = 'ACTIVE';
		retVal = window.showModalDialog("FrameISINHelpList.htm",oArg); 
		if(retVal != null)
		{
			document.all("txtISINNo").value=retVal.Isin;
			document.all("txtISINShortName").value = retVal.CompanyName +"[" + retVal.IsinShortName +"]";
		}
		return;
		}
		
		function cmdSearchSourceClient_Onclick()
		{
			var retVal; 
			var oArg = new Object();
			oArg.AcctType="CM";
			retVal = window.showModalDialog("FrameBOClientHelpList.htm",oArg); 
			if(retVal == null)
			{
				return;
			}	
			document.all("txtCMId").value=retVal.ClientId;
			document.all("txtCMName").value=retVal.FirstHolderName;
			document.all("lstCcInfo").value = retVal.CcId;
			lstCcInfo_onchange();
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
			if(document.all("txtCMId").value.length == 0)
			{
			alert("Please Enter CM Id ");
			return false;
			}
		}

	function addhandlers(f)
	{
      for(var i = 0; i < f.length; i++)
      {
         var e = f[i];      
           
         if (e.name == "txtCMId" ||
				 e.name == "txtSettlementNo"
				 )
			{        
				e.onkeypress = new Function ("eventHandler('STRING1')") ;	
			}    
			else if (e.name == "txtISINNo")
			{        
				e.onkeypress = new Function ("eventHandler('ISIN')") ;	
			}        
	   }  
		 return true ;
	}


		</script>
	</HEAD>
	<body onload="InitializeMenuArea();populatelstCcInfo();addhandlers(document.all)">
		<DIV style="Z-INDEX: 1; LEFT: 50px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 5px">
			<form id="View_Receipt_In" method="post" runat="server">
				<TABLE id="Table1" style="BORDER-RIGHT: lightsteelblue 1px solid; BORDER-TOP: lightsteelblue 1px solid; BORDER-LEFT: lightsteelblue 1px solid; BORDER-BOTTOM: lightsteelblue 1px solid"
					cellSpacing="0" cellPadding="0" width="100%" border="0">
					<TR>
						<TD style="HEIGHT: 9px"><asp:label id="lblTitle" runat="server" Height="20px" Width="328px" Font-Size="X-Small" CssClass="pageTitle">Receipt In Details</asp:label></TD>
					</TR>
					<TR>
						<TD style="HEIGHT: 10px"><asp:label id="lblMessage" runat="server" CssClass="clsMsg" ForeColor="Red" WIDTH="526px"></asp:label></TD>
					</TR>
					<TR>
						<TD align="right">
							<TABLE id="Table2" style="BORDER-RIGHT: lightsteelblue 1px solid; BORDER-TOP: lightsteelblue 1px solid; BORDER-LEFT: lightsteelblue 1px solid; BORDER-BOTTOM: lightsteelblue 1px solid"
								cellSpacing="0" cellPadding="0" width="100%" border="0">
								<TR>
									<TD style="WIDTH: 75px; HEIGHT: 20px">CM Id</TD>
									<TD style="WIDTH: 186px; HEIGHT: 20px"><INPUT class="InputText" id="txtCMId" style="WIDTH: 137px; HEIGHT: 20px" type="text" maxLength="8"
											onchange="ClearDescription('txtCMName')" name="txtCMId" runat="server" Height="20px" WIDTH="137">&nbsp;<BUTTON class="InputButton" id="cmdSearchSourceClient" style="WIDTH: 20px; HEIGHT: 20px"
											accessKey="S" onclick="cmdSearchSourceClient_Onclick();" type="button" runat="server" value="Save">...</BUTTON></TD>
									<TD style="HEIGHT: 20px"><INPUT class="InputText" id="txtCMName" style="WIDTH: 238px; HEIGHT: 20px" readOnly type="text"
											size="34" name="txtCMName" runat="server" Height="20px" WIDTH="271px">&nbsp;</TD>
									<TD style="HEIGHT: 20px"></TD>
									<TD style="HEIGHT: 20px"></TD>
								</TR>
								<TR>
									<TD style="WIDTH: 75px">CC Id</TD>
									<TD colSpan="3"><SELECT id="lstCcInfo" style="WIDTH: 292px" onchange="lstCcInfo_onchange()" name="lstCcInfo"
											runat="server">
											<OPTION value="0" selected>-- ALL --</OPTION>
										</SELECT></TD>
									<TD></TD>
								</TR>
								<TR>
									<TD style="WIDTH: 75px; HEIGHT: 20px">Market Type</TD>
									<TD style="WIDTH: 186px; HEIGHT: 20px"><SELECT id="lstMarketType" style="WIDTH: 166px" name="lstMarketType" runat="server">
											<OPTION value="0" selected>-- ALL --</OPTION>
										</SELECT></TD>
									<TD style="HEIGHT: 20px">Settlement No. <INPUT class="InputText" id="txtSettlementNo" style="WIDTH: 150px; HEIGHT: 20px" type="text"
											maxLength="7" size="19" name="txtSettlementNo" runat="server" Height="20px" WIDTH="133px">&nbsp;<BUTTON class="InputButton" id="cmdSearchSettlementNo" style="WIDTH: 20px; HEIGHT: 20px"
											accessKey="S" onclick="cmdSearchSettlementNo_Onclick();" type="button" runat="server">...</BUTTON></TD>
									<TD style="HEIGHT: 20px"></TD>
									<TD style="HEIGHT: 20px"></TD>
								</TR>
								<TR>
									<TD style="WIDTH: 75px">ISIN</TD>
									<TD style="WIDTH: 186px"><INPUT class="InputText" id="txtISINNo" style="WIDTH: 137px; HEIGHT: 20px" type="text"
											maxLength="12" onchange="ClearDescription('txtISINShortName')" name="txtISINNo" runat="server" Height="20px"
											WIDTH="134px">&nbsp;<BUTTON class="InputButton" id="cmdSearchISIN" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchISIN_Onclick();"
											name="cmd" type="button" runat="server" value="...">...</BUTTON></TD>
									<TD><INPUT class="InputText" id="txtISINShortName" style="WIDTH: 238px; HEIGHT: 20px" tabIndex="-1"
											readOnly type="text" size="34" name="txtISINShortName" runat="server" Height="20px"
											WIDTH="273px">&nbsp;</TD>
									<TD></TD>
									<TD align="right"></TD>
								</TR>
							</TABLE>
							<INPUT class="inputbutton" id="cmdView" style="WIDTH: 90px; HEIGHT: 20px" accessKey="e"
								onclick="return ValidateFilterInputs();" type="submit" value="Search" name="cmdView"
								runat="server">&nbsp;&nbsp; <INPUT class="inputButton" id="cmdClear" style="WIDTH: 85px; HEIGHT: 20px" accessKey="c"
								onclick="cmdClear_onclick()" type="button" value="Clear" name="cmdClear" Height="20px" Width="90px" CssClass="inputButton"
								Text="Clear">
						</TD>
					</TR>
					<TR>
						<TD><asp:button id="cmdFirst" accessKey="[" runat="server" Height="20px" Width="20px" CssClass="InputButton"
								Text="<<"></asp:button>
							<asp:button id="cmdPrev" accessKey="," runat="server" Height="20px" Width="20px" CssClass="InputButton"
								Text="<"></asp:button>&nbsp;Page
							<asp:label id="currentpg" runat="server" Width="16px">1</asp:label>&nbsp;of&nbsp;
							<asp:label id="TotalPg" runat="server" Width="19px">1</asp:label>&nbsp;
							<asp:button id="cmdNext" accessKey="." runat="server" Height="20px" Width="20px" CssClass="InputButton"
								Text=">"></asp:button>
							<asp:button id="cmdLast" accessKey="]" runat="server" Height="20px" Width="20px" CssClass="InputButton"
								Text=">>"></asp:button></TD>
					</TR>
					<TR>
						<TD style="HEIGHT: 45px"><asp:xml id="xmlRecptIn" runat="server" TransformSource="css/View_Receipt_In.xslt"></asp:xml></TD>
					</TR>
				</TABLE>
			</form>
		</DIV>
	</body>
</HTML>
