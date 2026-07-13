<%@ Page language="c#" Codebehind="FRM_RPT_OVERDUE.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.FRM_RPT_OVERDUE" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>AccountTransferInstruction</title>
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/tabsheet.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/IndividualAccnt.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/CLI_SimpleAcct.js"></SCRIPT>
		
		<script> 		
		var InstrNode;
		var selectedCC ;
		var selectedMarket ;								
		var price;
		var MarketFlag;
		var AcctTypeFlag="All";
		var remarkRequiredFlag  = "";
		var selectedExchange ;
	
	function onchange_lstMarketType()
	{	  
	  try
	  {	 
		document.all("hdnMarkType").value = document.all("lstMarketType").value ;	  
	  }
	  catch(e)
	  {
	   document.all("hdnMarkType").value = "" ;	  
	  }
	}
	
	function HideErrors()
	{
		if(document.all("divErrors").style.display=="block")
		{
		document.all("divErrors").style.display="none";
		document.all("divErrors").style.visibility="hidden";
		document.all("s1").innerText="Show Errors";
		
		}
		else
		{
		document.all("divErrors").style.display="block";
		document.all("divErrors").style.visibility="visible";
		document.all("s1").innerText="Hide Errors";
		}
	}
	
	function cmdClear_onClick()
	{
		document.all("txtSettlementNo").value = "" ;
		document.all("txtSettlementNo1").value = "" ;
		document.all("txtSourceClientId").value = "" ;
		document.all("txtFromDate").value = "dd/mm/yyyy" ;
		try
		{
			document.all("lstMarketType").value = "0" ;
			document.all("lstCcInfo").value = "0" ;		
		}
		catch(e){}
	}
	
	function configOnclick() 
		{
			var oArg = new Object();		 								
				oArg.topMargin = document.all("hdnTopMargin").value 
				oArg.leftMargin = document.all("hdnLeftMargin").value  
				oArg.colPerLine = document.all("hdnCharsPerRow").value 
				oArg.linesPerPage  = document.all("hdnLinesPerPage").value  
				oArg.printedStationary = document.all("hdnPrintedStny").value ;
				oArg.bottomMargin = document.all("hdnBottomMargin").value ;				
				oArg.RightMargin = document.all("hdnRightMargin").value ;
				oArg.formFeed = document.all("hdnFormFeed").value  ;								
				oArg.DisplayType= document.all("DisplayType").value;
												
				oArg.colPerLineMax = 140; 
				oArg.linesPerPageMax = 50 ;				
				oArg.topMarginMax  = 5;					 
				oArg.leftMarginMax = 5;	
				// new 		 			
				oArg.leftMarginMax = 15;													
				oArg.bottomMarginMax = 11 ;
				oArg.RightMarginMax = 15;
				
				
				oArg.colPerLineMin = 90; 
				oArg.linesPerPageMin = 75 ;				
				oArg.topMarginMin = 0;					 
				oArg.leftMarginMin = 0;							
				oArg.bottomMarginMin= 0 ;
				oArg.RightMarginMin = 0;				
				
							  								
				var oRetValue = window.showModalDialog("./../core/POP_RPT_Config.aspx",oArg,"dialogWidth:400px;dialogHeight:300px");
				try
				{
				SetReportConfig(oRetValue);
				document.all("DisplayType").value=oRetValue.DisplayType;
				}catch(e){}
		}

		function cmdSearchSourceClient_Onclick()
		{
			var retVal; 			
			retVal = window.showModalDialog("FrameBOClientHelpList.htm"); 
			document.all("txtSourceClientId").value= retVal.ClientId.substring(8,16);
			//document.all("txtSourceClientName").value=retVal.FirstHolderName;
			
			if(retVal.AcctTypeCode != 26)
				{
					alert("You Can Select Only Cm's For This Report");	
					document.all("txtSourceClientId").value="";
				}
		}


	function EnableMarketType()
	{
	document.all("cmdSearchMarketType").disabled=false;
	document.all("cmdSearchSettlementNo").disabled=false;
	}

	function cmdSearchSettlementNo_Onclick()
	{
		var CCId;
		var MarketType;
		var DeadLineDate;
		var BusinessDate = window.parent.frames("Header").document.all("lblNSDLBusinessDate").innerText;	
		CCId = document.all("lstCcInfo").value;
		MarketType= document.all("lstMarketType").value;
		if(MarketType=="")
		{
				alert("Please Select Market Type ");
		}
		else
		{
			var retVal;	
			var oArgrequest = new Object();			
			oArgrequest.EarMrkDate = BusinessDate ;
			retVal = window.showModalDialog("SettlementHelpList.htm",oArgrequest); 
			if(retVal != null)					
			{
			document.all("txtSettlementNo1").value=retVal.SettlementID.substring(0,6);	
			document.all("txtSettlementNo").value=retVal.SettlementID.substring(6,13);	
			document.all("hdnMarkType").value=document.all("lstMarketType").value;	
			}
		}
	}
	
	function setCmBpCcId(CmBpId)
	{
		var oldCcId = document.getElementById("lstCcInfo").value;
		var sCcId = getCcId(CmBpId);
		
		if((sCcId != null)&& (oldCcId != sCcId))
		{
			document.getElementById("lstCcInfo").value=sCcId;	
			CcInfo_onchange('lstCcInfo','lstMarketType');
		}
	}
	
	function setCmCcId(ClientId)
	{
		var oldCcId = document.getElementById("lstCcInfo").value;
		var sCcId = getCmCcId(ClientId);
		return;
		if(sCcId != null)
		{
			toggleOptMarketState('CM');
			HideCMRow(true);
			EnableCCDetails();			
			document.getElementById("lstCcInfo").value=sCcId;	
			if(oldCcId != sCcId)
				CcInfo_onchange('lstCcInfo','lstMarketType');
		}
		else
		{
				AcctTypeFlag="NonCM";
				HideCMRow(false);
				toggleOptMarketState('NonCM');
		}
	}


function submitMe()
{
		var sErrors="";
		//if(document.all("txtFromDate").value == "dd/mm/yyyy" || document.all("txtSourceClientId").value == "")
		if(document.all("optMark1").checked==true || document.all("optBusinessDate").checked==true)
		{ 
			if(document.all("txtFromDate").value == "dd/mm/yyyy" || document.all("txtFromDate").value == "")
			{
				alert("Enter Date");
				return false;
			}
		}

		if(document.all("optMark1").checked == false && document.all("optBusinessDate").checked==false)
		{ 
			if (document.all("lstMarketType").selectedIndex == 0 || document.all("txtSettlementNo").value == "" || document.all("txtSettlementNo1").value == "")
			{  
			alert("Select Market Type and Settlement No.");
			return false;
			}
		}
		return true ;
 }		
	   

		function populatelstCcInfo()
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
				
				var newoption = document.createElement("OPTION");
				newoption.value = nodes.item(i).attributes.item(0).text ;
				newoption.text = nodes.item(i).attributes.item(1).text + " (" + newoption.value +")" ;
				document.getElementById("lstCcInfo").add(newoption);											
				}	
				if (selectedExchange  != null)	
					{								
					document.getElementById("lstCcInfo").value=selectedExchange;	
					}	
				lstCcInfo_onchage(); 
			}			
		lstCcInfo_onchage(); 
	}
	
		function lstCcInfo_onchage()
		{
			
			var lstElement = document.getElementById("lstCcInfo")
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
						var newoption = document.createElement("OPTION");			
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

function loadCcMarketDetails()
	{
	//alert(selectedCC);
		CacheCmBpCcDetails();
		populateCcInfo('lstCcInfo','lstMarketType');
		
		if (selectedCC  != null)	
		{								
			document.all("lstCcInfo").value=selectedCC;
			CcInfo_onchange('lstCcInfo','lstMarketType');
		}	
		
		if (selectedMarket != null)													
					document.all("lstMarketType").value= selectedMarket ;
	}

function body_onload()
{
	
	populatelstCcInfo();	
	//loadCcMarketDetails();
	if (document.all("hdnMarketOpt").value == "0")
	{
	document.all("optMark").checked==false
	document.all("optMark1").checked=true; 
	optMarkDt_Click();
	}
	else
	{
	document.all("optMark").checked = true ;
	document.all("optMark1").checked = false;
	optMrk_Click();
	}	
}

function optMarkDt_Click()
{
	if(document.all("optBusinessDate").checked==true)
	{
		var BusinessDate = window.parent.frames("Header").document.all('lblCDSLBusinessDate').innerText; 
		document.all("txtFromDate").value = BusinessDate;
	} 
 if(document.all("optMark1").checked==true || document.all("optBusinessDate").checked==true )  
  {
	document.all("txtSettlementNo").disabled="disabled";
	document.all("txtSettlementNo1").disabled="disabled";
	document.all("lstCcInfo").disabled="disabled";
	document.all("lstMarketType").disabled="disabled";
	document.all("cmdSearchSettlementNo").disabled="disabled";	
	document.all("txtSettlementNo").value = "" ;
	document.all("txtSettlementNo1").value = "" ;
	document.all("lstCcInfo").setindex = 0 ;  
	document.all("lstMarketType").setindex = 0 ;
	document.all("txtFromDate").readOnly=false;
  }  
  document.all("hdnMarketOpt").value = "0" ;  
}


function optMrk_Click()
{
 //if(document.all("optMark").checked==false)  
 //{
	document.all("txtSettlementNo1").disabled=false;
	document.all("txtSettlementNo").disabled=false;
	document.all("lstCcInfo").disabled=false;
	document.all("lstMarketType").disabled=false;
	document.all("cmdSearchSettlementNo").disabled=false;	
	document.all("hdnMarketOpt").value = "1" ;	
	document.all("txtFromDate").value="dd/mm/yyyy";
	document.all("txtFromDate").readOnly=true;
 //}
}

function addhandlers(f)
{
      for(var i = 0; i < f.length; i++){
         var e = f[i];      
         
        // Dates        
        if (e.name == "txtExecutionDate")
			{        
				//old event e.onkeypress = new Function ("eventHandler('DATE')") ;		
				e.onkeydown = new Function("date_onkeydown();");								
			}        
        // numbers  
        
        
			else if (e.name == "txtSourceClientId")
			{        
				e.onkeypress = new Function ("eventHandler('NUMBER')") ;	
			}
            else if (	e.name == "txtSettlementNo")
			{        
				e.onkeypress = new Function ("eventHandler('STRING1')") ;	
			}
			else if (	e.name == "txtFromDate" || e.name == "txtToDate")
			{        
					e.onkeydown = new Function("date_onkeydown();");	
			}
		} 
		 return true ;
	}
	
function txtFromSettlementNo_Onchange()
{
	document.all("lblDeadLineDate").innerHTML = "";	
}
function  txtCMBPId_onchange()
{
	//Remove target client details 
	var retValue ;
	if (document.all("txtTargetClientId").value != 0)		
	 {
		retValue = confirm('Remove Target client details ?');
		if (retValue)		 
		 {
			document.all("txtTargetClientId").value = "";		 
			document.all("txtTargetClientName").value ="";
		 }
		else 
		 {
			document.all("txtCMBPId").value = "";
			document.all("txtCMBPName").value = "";
		 }
	 }
}
function txtTargetClientId_onchange()
{
	//Remove target CM id details   
	var retValue
	if (document.all("txtCMBpId").value != 0)		
	 {
		retValue = confirm('Remove CMBP details ?');
		if (retValue)		 
		 {
			document.all("txtCMBPId").value = "";
			document.all("txtCMBPName").value = "";			
		 }
		else 
		 {
			document.all("txtTargetClientId").value = "";		 
			document.all("txtTargetClientName").value ="";			
		 }	
	 }
	
}	
		</script>
	</HEAD>
	<BODY onload="InitializeMenuArea();body_onload();addhandlers(document.all);">
		<DIV style="Z-INDEX: 1; LEFT: 50px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 10px"><input id="hdnHelpFileName" type="hidden" value="..\nsdl\help\1033\help_AccountTransfer.htm"
				name="hdnHelpFileName">
			<TABLE id="Table2" width="100%" align="center" border="0">
				<TR>
					<TD><asp:label id="lblTitle" CssClass="pageTitle" runat="server" Font-Size="X-Small" Width="413px"
							Font-Bold="True"> OverDue</asp:label></TD>
				</TR>
				<TR>
					<TD>
						<FORM id="AccountTransferInstruction" method="post" runat="server">
							<TABLE id="Table3" style="BORDER-TOP-STYLE: none; BORDER-RIGHT-STYLE: none; BORDER-LEFT-STYLE: none; BORDER-BOTTOM-STYLE: none"
								cellSpacing="0" cellPadding="0" width="100%">
								<TR>
									<TD><asp:label id="lblMessage" CssClass="cslmsg" runat="server" ForeColor="#C00000" WIDTH="526px"
											EnableViewState="False"></asp:label></TD>
								</TR>
							</TABLE>
							<TABLE class="clsErrMsg" id="Table1" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; BORDER-BOTTOM: 1px solid"
								cellPadding="0" width="100%">
								<TBODY>
									<TR id="RowMarket" runat="server">
										<TD colSpan="4">
											<TABLE id="tblMkt" cellSpacing="0" cellPadding="0" width="100%" border="0" runat="server">
												<TR>
													<TD style="HEIGHT: 11px">Genrate Report On</TD>
													<TD style="WIDTH: 240px; HEIGHT: 11px"><INPUT id="optMark" style="WIDTH: 16px; HEIGHT: 20px" type="radio" name="optMark" onclick="optMrk_Click();"
															runat="server" VALUE="optMark">Market Type + Settelment NO</TD>
													<TD style="HEIGHT: 11px"><INPUT id="optMark1" type="radio" CHECKED name="optMark" onclick="optMarkDt_Click();" runat="server"
															VALUE="optMark1">&nbsp;DeadLine<INPUT id="optBusinessDate" onclick="optMarkDt_Click();" type="radio" CHECKED value="Radio1"
															name="optMark" runat="server">&nbsp;Business Date</TD>
												</TR>
												<TR>
													<TD>CC Id</TD>
													<TD colSpan="2"><SELECT id="lstCcInfo" style="WIDTH: 292px" onchange="lstCcInfo_onchage()"
															name="lstCcInfo" runat="server">
															<option value="0" selected>- Select CC Details -</option>
														</SELECT>
														<!-- <INPUT class="InputText" id="txtCCId" onblur="EnableMarketType();" style="WIDTH: 137px; HEIGHT: 20px" type="text" maxLength="8" runat="server" WIDTH="136px" Height="20px">
												</TD>
												<TD><INPUT class="InputText" id="txtCCName" style="WIDTH: 236px; HEIGHT: 20px" readOnly type="text" size="34" runat="server" WIDTH="273px" Height="20px">&nbsp;<BUTTON class="InputButton" id="cmdSearchCCId" style="WIDTH: 20px; HEIGHT: 20px" name="cmdSaveBtn" type="button" runat="server" value="Save">...</BUTTON>
												--></TD>
												</TR>
												<TR>
													<TD>Market Type</TD>
													<TD style="WIDTH: 240px"><SELECT id="lstMarketType" style="WIDTH: 166px" name="lstMarketType" runat="server" onchange="onchange_lstMarketType();">
															<option value="1" selected>--Select Market Type---</option>
														</SELECT>
													</TD>
													<TD>Settlement No&nbsp;&nbsp; <INPUT class="InputText" id="txtSettlementNo1" style="WIDTH: 82px; HEIGHT: 20px" type="text"
															maxLength="6" size="8" name="txtSettlementNo1" runat="server" WIDTH="133px" Height="20px">
														<INPUT class="InputText" id="txtSettlementNo" style="WIDTH: 82px; HEIGHT: 20px" type="text"
															maxLength="7" size="8" name="txtSettlementNo" runat="server" WIDTH="133px" Height="20px">&nbsp;<BUTTON class="InputButton" id="cmdSearchSettlementNo" style="WIDTH: 20px; HEIGHT: 20px"
															onclick="cmdSearchSettlementNo_Onclick();" type="button" runat="server">...</BUTTON></TD>
												</TR>
												<tr>
													<td>From Date</td>
													<td style="WIDTH: 240px"><INPUT class="inputtext" id="txtFromDate" style="WIDTH: 78px; HEIGHT: 20px" type="text"
															maxLength="10" size="7" value="dd/mm/yyyy" name="txtFromDate" runat="server">&nbsp;&nbsp;<FONT color="#ff0066">*</FONT>
														&nbsp; <INPUT class="inputtext" id="txtToDate" style="VISIBILITY: hidden; WIDTH: 78px; HEIGHT: 20px"
															type="text" maxLength="10" size="7" value="dd/mm/yyyy" name="txtToDate" runat="server"></td>
												</tr>
												<TR>
													<TD>Client ID</TD>
													<TD style="WIDTH: 240px"><INPUT class="InputText" id="txtDpId" style="WIDTH: 80px; HEIGHT: 20px" readOnly type="text"
															maxLength="8" size="8" name="txtDpId" runat="server" WIDTH="137" Height="20px"><INPUT class="InputText" id="txtSourceClientId" onblur="addZerosToLeft(this)" style="WIDTH: 80px; HEIGHT: 20px"
															type="text" maxLength="8" name="txtSourceClientId" runat="server" WIDTH="137" Height="20px" size="8">&nbsp;<BUTTON class="InputButton" id="cmdSearchSourceClient" style="WIDTH: 20px; HEIGHT: 20px"
															onclick="cmdSearchSourceClient_Onclick();" type="button" runat="server" value="Save">...</BUTTON><INPUT id="hdnFormFeed" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
															value="Y" name="hdnFormFeed" runat="server"><FONT color="#ff0066"></FONT></TD>
												</TR>
											</TABLE>
											&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<INPUT id="DisplayType" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
												value="VIEW" name="DisplayType" runat="server"> &nbsp;<INPUT id="hdnCharsPerRow" style="WIDTH: 21px; HEIGHT: 19px" type="hidden" maxLength="2"
												size="1" value="100" name="hdnCharsPerRow" runat="server"> <INPUT id="hdnPrintedStny" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" maxLength="2"
												size="1" value="N" name="hdnPrintedStny" runat="server"> <INPUT id="hdnLeftMargin" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2"
												size="1" value="0" name="hdnLeftMargin" runat="server"> <INPUT id="hdnLinesPerPage" style="WIDTH: 21px; HEIGHT: 19px" type="hidden" maxLength="2"
												size="1" value="70" name="hdnLinesPerPage" runat="server"> <INPUT id="hdnRightMargin" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" value="0"
												name="hdnRightMargin" runat="server"> <INPUT id="hdnTopMargin" style="WIDTH: 17px; HEIGHT: 19px" type="hidden" maxLength="2"
												size="1" value="0" name="hdnTopMargin" runat="server"> <INPUT id="hdnBottomMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
												size="1" value="0" name="hdnBottomMargin" runat="server">&nbsp;<INPUT id="hdnSessionUserId" style="WIDTH: 11px; HEIGHT: 19px" type="hidden" size="1" name="hdnSessionUserId"
												runat="server"><INPUT id="hdnMarkType" style="WIDTH: 11px; HEIGHT: 19px" type="hidden" size="1" name="hdnMarkType"
												runat="server"><INPUT id="ExportType" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" value="PDF"
												name="ExportType" runat="server"><INPUT id="hdnMarketOpt" style="WIDTH: 17px; HEIGHT: 19px" type="hidden" maxLength="2"
												size="1" value="0" name="hdnMarketOpt" runat="server"> &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
											<INPUT id="chkTextFile" type="checkbox" CHECKED name="chkTextFile" runat="server" disabled>Text 
											File&nbsp;
											<asp:button id="cmdView" accessKey="v" CssClass="inputbutton" runat="server" Width="80px" Height="20px"
												Text="View Report"></asp:button>&nbsp;<INPUT class="inputButton" id="cmdConfig" style="WIDTH: 90px; HEIGHT: 20px" accessKey="f"
												onclick="configOnclick()" type="button" value="Configure" name="cmdConfig">&nbsp;<INPUT class="inputButton" id="cmdClear" style="WIDTH: 90px; HEIGHT: 20px" accessKey="C"
												onclick="cmdClear_onClick()" type="button" value="Clear" name="cmdClear">
										</TD>
									</TR>
						</FORM>
					</TD>
			</TABLE>
			<DIV></DIV>
			<div id="DivToggleErros" style="DISPLAY: none; Z-INDEX: 102; LEFT: 550px; COLOR: #ff0033; POSITION: absolute; TOP: 5px; BACKGROUND-COLOR: gainsboro"
				runat="server"><span id="s1" style="CURSOR: hand" onclick="HideErrors();" runat="server"><u>Hide 
						Errors</u></span>
			</div>
			<div id="divErrors" style="DISPLAY: none; Z-INDEX: 102; LEFT: 550px; COLOR: #ff0033; POSITION: absolute; TOP: 18px; BACKGROUND-COLOR: gainsboro"
				runat="server"></SPAN></div>
			</TD></TR></TBODY></TABLE></DIV>
	</BODY>
</HTML>
