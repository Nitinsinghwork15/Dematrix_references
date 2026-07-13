<%@ Page language="c#" Codebehind="FRM_RPT_TRN_TransactionHolding.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.Reports.FRM_RPT_TRN_HoldingValuation" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
  <HEAD>
		<title>FRM_RPT_TRN_StatementTransaction</title>
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../nsdl/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/IndividualAccnt.js"></SCRIPT>
		<SCRIPT language="Javascript" src="Scripts/util.js"></SCRIPT>
		<script language="javascript">
		
		var accntType = ""; 
		var accntSubType = "";
		
		function chkExcelRecordFile_checked()
		{
		 if(document.all("chkExcelRecordFile").checked)
		  {
		   document.all("ExportType").value="EXCELRECORD";
		   document.all("cmdConfig").disabled=true;
		   document.all("chkTextFile").checked=false;
		   document.all("chkTextFile").disabled=true;
		  }
		 else
		  {
		  document.all("chkTextFile").disabled=false;
		   document.all("cmdConfig").disabled=false;
		   document.all("chkTextFile").checked=true;
		   document.all("ExportType").value="PDF";
		  }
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
				document.all("DisplayType").value= oRetValue.DisplayType;
			}
			else
			{
				oArgType.ExportType=document.all("ExportType").value;
				var oReturnValue= window.showModalDialog("../nsdl/RPT_ExportType.aspx",oArgType,"dialogWidth:400px;dialogHeight:300px");
				//SetReportConfig(oRetValue);
				//SetReportConfig(oReturnValue);
				//SetReportTypeConfig(oReturnValue);
				
				document.all("ExportType").value= oReturnValue.ExportType;
				document.all("DisplayType").value= oReturnValue.Download;
				
				//document.all("ExportType").value = "EXCEL";
				//alert(document.all("ExportType").value);	
			}
							  								
		}
		
		function cmdGroupIdSearch_onclick()
		{
			var oArg = null;
			var retVal = window.showModalDialog("FrameGroupHelpList.htm",oArg);			
			if (retVal != null)
			{						
				document.all("txtGroupId").value = retVal.GroupId;		
			}
		}
		
		function enableGroupID()
		{
			var sReportFor;
			sReportFor = document.all("optClientsGrouped");
			sGroupCmd = document.all("cmdGroupIdSearch");
			sGroup = document.all("txtGroupId");
			if (sReportFor.checked == true)
			{
				sGroup.readOnly = false;
				sGroupCmd.disabled=false;
				document.all("txtFromClientId").readOnly= true;
				document.all("txtToClientId").readOnly= true;
				document.all("txtFromClientId").value= "";
				document.all("txtToClientId").value= "";
				document.all("cmdFromSearchClient").disabled= true;
				document.all("cmdToSearchClient").disabled= true;
				
			}
			else
			{
				sGroup.readOnly = true;
				sGroupCmd.disabled=true;
				sGroup.value = "";
				document.all("txtFromClientId").readOnly= false;
				document.all("txtToClientId").readOnly= false;
				document.all("cmdFromSearchClient").disabled= false;
				document.all("cmdToSearchClient").disabled= false;
				
			}
				
		}
		
		function cmdClear_onClick()
		{
			document.all("lstAcType").selectedIndex = 0;
			document.all("txtFromClientId").value="";
			document.all("txtToClientId").value=""; 
			document.all("txtPAN").value=""; 
			if (document.getElementById("lstAccntType") != null)	
			{
				document.getElementById("lstAccntType").selectedIndex = 0  ;	
			}
			if (document.getElementById("lstAcctSubType") != null)	
			{
				document.getElementById("lstAcctSubType").selectedIndex = 0  ;	
			}
			document.all("lstSortLevel1").selectedIndex=0;
			document.all("lstSortLevel2").selectedIndex=0;
			document.all("lstSortLevel3").selectedIndex=0;
			
			document.all("optClientsAll").checked=true;
			enableGroupID();
			
		}
		function addhandlers(f)
		{
			for(var i = 0; i < f.length; i++)
			{
				var e = f[i];      
				if (e.name == "txtFromClientId" 
					|| e.name == "txtToClientId" 
					)
				{   
					e.onkeypress = new Function ("eventHandler('NUMBER','')");		
				}        
				else if (e.name == "txtHoldDate")
				{   
					e.onkeydown = new Function("date_onkeydown();");
				} 
				else if(e.name == "txtPAN")
				{
					e.onkeypress = new Function ("eventHandler('PAN','')") ;	
				} 
			}
			return true;
		}
		
		function cmdSearchClient_OnClick(Dest,Type)
		{ 
			var retVal; 
			retVal = window.showModalDialog("FrameBOClientHelpList.htm"); 
			if (retVal != null && Dest == "FROM")
			{
				document.all("txtFromClientId").value=retVal.ClientId;
				document.all("txtToClientId").value=retVal.ClientId;
			}
			else if (retVal != null && Dest == "TO")
				document.all("txtToClientId").value=retVal.ClientId;
			return;
		}
		function openHoldingDataPage()
		{ 
			window.showModalDialog("FrameHoldingDataDates.htm","","dialogWidth:325px;dialogHeight:400px"); 
			return;
		}
		function submitMe()
		{
		
			var retVal = false;
			var sFromDate = document.all("txtHoldDate").value;
			var sFromClient = document.all("txtFromClientId").value;
			var sToClient = document.all("txtToClientId").value;
			var sDateInput;
			var sKeyValue="N";
			if(sFromClient!="" && sToClient!="")
			{
				return ValidateClientId(sFromClient,sToClient);
			}
			sKeyValue=window.parent.parent.frames("Footer").window.getKeyValueSetting('SINGLE_CLIENT_RESTRICTION','NSDL');
			
			retVal = isDate(sFromDate,"dd/MM/yyyy") 
			if(sFromDate.length == 0) 
				sDateInput=false;
			else
				sDateInput=true;
			if (sDateInput)
			{
				if(!retVal) 
				{
					alert("Enter valid date ")
					return(retVal)
				}
			}
			
			var voptClientsGrouped=document.all("optClientsGrouped");
			if (voptClientsGrouped.checked==false)
			{
				if (((sFromClient.length != 0) && (sToClient.length == 0)) ||  ((sFromClient.length == 0) && (sToClient.length != 0))||(sFromClient.length == 0) && (sToClient.length == 0))
				{
					alert("From and To client Id are mandatory, Enter valid Client Id details")
					return false;
				}
			
			}
			
			if(sFromClient.length != 0)
			{
				if ((sFromClient.length < 8) )
				{
					alert("From Client Id must be 8 digit long.")
					return false;
				}
			}
			if(sToClient.length != 0)
			{
				if(sToClient.length < 8)
				{
					alert("To Client Id must be 8 digit long.")
					return false;
				}
			}
			
			/*if ((sToClient-sFromClient)>100)
			{
				alert("Client Id range diffrence should not be greater than 100")
				return false;
			}*/
			
			
			if(sKeyValue == "1")
			{
				if ((sFromClient.length == 0) && (sToClient.length == 0))
				{
					alert("From and To client Id are mandatory, Enter valid Client Id details")
					return false;
				}
				if(sFromClient != sToClient)
				{
					alert("Report is allowed for only single client, Please enter same client id in From and To Client Id")
					return false;
				}
			}
			else
			{
				var FromToClientIDDiff=sToClient-sFromClient;
				if(FromToClientIDDiff > sKeyValue)
				{
						alert("Client Id range diffrence should not be greater than "+sKeyValue);
						return false;
				}
			}
				
			if(sToClient=="")
				sToClient=sFromClient;
			var isTransORHold="HOLD";
			var sValueCSV=document.all('txtHoldDate').value +","+ document.all('txtHoldDate').value +","+ sFromClient +","+ sToClient+","+isTransORHold;
			if(!GET_DECRIPTION_FOR_CODE('','HOLDINGRECO',sValueCSV,''))
				{
					return false;
				}	
				
			/*
			if (((sFromClient.length != 0) && (sToClient.length == 0)) ||  ((sFromClient.length == 0) && (sToClient.length != 0)))
			{
				alert("Enter valid Client Id range")
				return false;
			}
			if (sFromClient * 1 > sToClient * 1)
			{
				alert("From Client ID cannot be greater than To Client ID")
				return false;
			}
			*/
			if(document.all("lstSortLevel2").value == "0" && document.all("lstSortLevel3").value != "0" )
			{
					alert("Invalid selection,Select Sort level 2.")
					return false;
			}
			if((document.all("lstSortLevel1").value==document.all("lstSortLevel2").value) ||(document.all("lstSortLevel1").value==document.all("lstSortLevel3").value))
			{
				alert("Invalid selection,Two sort levels can not be same.")
					return false;
			}
			if(document.all("lstSortLevel2").value !="0" &&document.all("lstSortLevel3").value != "0")
			{
				if((document.all("lstSortLevel2").value==document.all("lstSortLevel3").value))
				{
				 alert("Invalid selection,Two sort levels can not be same.")
					return false;
				}
			}
			retVal = true;
			return(retVal);		
		}
		
		function body_onload()
		{
			//code block for Kotak, to disable text file generation, kotak wants only pdfs to be generated from this option
			var DPId= window.parent.parent.frames("Header").document.all('lblNSDLDpId').innerText;
			var FinYear= window.parent.parent.frames("Header").document.all('lblFinYear').innerText;
			if(DPId == 'IN300214')
			{
				document.all("chkTextFile").checked = false;  
				document.all("chkTextFile").disabled = true;  
			}
			
			populatelstAccntType();
			//lstAcctSubType_onchange();
			if(document.all("HdnAcctTypeValue").value != "")
			document.all("lstAccntType").value=document.all("HdnAcctTypeValue").value;
			lstAccntType_onchange();
			if(document.all("HdnAcctSubTypeValue").value != "")
			document.all("lstAcctSubType").value =document.all("HdnAcctSubTypeValue").value ; 
			
			if(FinYear == "Current")
				document.all("trNote").style.display = "none";
			else
				document.all("trNote").style.display = "inline";
		}
		function populatelstAccntType()
		{			
		
			var objTypesXMLDOM = new ActiveXObject("Microsoft.XMLDOM");		
			if(!objTypesXMLDOM.loadXML(XMLAccntTypesDetails.xml))
			{		
			var Err = "XML string incorrect " ;
			alert(Err);		
			}
			else
			{
				var OptionSizelstAccntType = document.getElementById("lstAccntType").options.length-1 ;
				// remove all items 
				for (var i= OptionSizelstAccntType; i>=0; i--)		  
				document.getElementById("lstAccntType").remove(i);	
				
				var nodes = objTypesXMLDOM.getElementsByTagName("beneficiary_type_master");						
				for(var i=0 ; i < nodes.length ; i++)
				{					
				newoption = document.createElement("OPTION");
				newoption.text = nodes.item(i).childNodes.item(1).text  ;
				newoption.value = nodes.item(i).childNodes.item(0).text ;
				if (accntType != null &&   newoption.value == accntType )	
				{								
					newoption.selected = true ;		
				}
				document.getElementById("lstAccntType").add(newoption);											
				}				
				lstAccntType_onchange();
			}		 
		}		
		
		function lstAccntType_onchange()
		{		
			document.all("hdnAcType").value = document.all("lstAccntType").value  ;
			var lstElement = document.getElementById("lstAccntType")
			var selectedItem = lstElement.value;			
			//alert("Acct Type:"+selectedItem);
			//alert(document.all("hdnAcType").value );
			var objTypesXMLDOM = new ActiveXObject("Microsoft.XMLDOM");	
			var OptionSize = document.getElementById("lstAcctSubType").options.length-1 ;
			// remove all items 
			for (var i= OptionSize; i>=0; i--)		  
			document.getElementById("lstAcctSubType").remove(i);			
			
			if(!objTypesXMLDOM.loadXML(XMLAccntTypesDetails.xml ))
			{		
			var Err = "XML string incorrect " ;
			alert(Err);		
			}
			else
			{
			var nodes = objTypesXMLDOM.getElementsByTagName("beneficiary_type_master/beneficiary_subType_master");						
			var listsize = document.getElementById("lstAcctSubType").options.length-1
					
			for(var i=0 ; i < nodes.length ; i++)
			{			
			if (nodes.item(i).childNodes.item(0).text == selectedItem )
			{
				//alert(nodes.item(i).childNodes.item(0).text +":"+nodes.item(i).childNodes.item(2).text +":"+ nodes.item(i).childNodes.item(1).text );						
				newoption = document.createElement("OPTION");			
				newoption.text = nodes.item(i).childNodes.item(2).text  ;			
				newoption.value = nodes.item(i).childNodes.item(1).text ;										
				if (accntSubType != null &&  newoption.value == accntSubType)	
					{								
					newoption.selected = true ;	
					}
				document.getElementById("lstAcctSubType").add(newoption);				
				}			
			}
			}	
			lstAcctSubType_onchange();			
			return true
		}
		
		function lstAcctSubType_onchange()
		{
			//alert(document.all("lstAcctSubType").value);
			document.all("HdnAcctSubType").value = document.all("lstAcctSubType").value ;
			//alert(document.all("HdnAcctSubType").value);
		}
		
		</script>
</HEAD>
	<body language="javascript" onload="InitializeMenuArea();addhandlers(document.all);body_onload()">
		<DIV style="Z-INDEX: 1; POSITION: absolute; WIDTH: 95%; VISIBILITY: visible; TOP: 5px; LEFT: 50px">
			<form id="FRM_RPT_TRN_TransactionHolding" method="post" target="rptFrame" runat="server">
				<table width="100%">
					<TR>
						<TD><asp:label id="lblTitle" runat="server" BackColor="Transparent" CssClass="pagetitle" Width="264px">Holding Valuation Report</asp:label><INPUT id="hdnSessionUserId" style="WIDTH: 16px; HEIGHT: 20px" type="hidden" size="1" name="Hidden1"
								runat="server">
						</TD>
					</TR>
					<tr>
						<TD><asp:label id="lblMessage" runat="server" CssClass="LabelError" Width="131px"></asp:label></TD>
					</tr>
				</table>
				<TABLE id="Table1" style="BORDER-BOTTOM: 1px solid; BORDER-LEFT: 1px solid; WIDTH: 768px; HEIGHT: 325px; BORDER-TOP: 1px solid; BORDER-RIGHT: 1px solid"
					cellSpacing="0" cellPadding="1" width="768" border="0">
					<TR>
						<TD style="WIDTH: 129px; HEIGHT: 20px">&nbsp;Report For</TD>
						<TD style="WIDTH: 437px; HEIGHT: 20px" colSpan="4"><INPUT id="optClientsAll" onclick="enableGroupID();" type="radio" CHECKED value="optClientsAll"
								name="optClients" runat="server">All <INPUT id="optClientsGrouped" onclick="enableGroupID();" type="radio" value="optClientsGrouped"
								name="optClients" runat="server">&nbsp;Grouped <INPUT id="optClientsNonGrouped" dataSrc="optClientsNonGrouped" onclick="enableGroupID();"
								type="radio" value="optClientsNonGrouped" name="optClients" runat="server">&nbsp;Non 
							Group&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; Group 
							&nbsp;ID <INPUT class="inputtext" id="txtGroupId" style="WIDTH: 76px; HEIGHT: 20px" readOnly maxLength="7"
								size="7" name="txtGroupId" runat="server">&nbsp;<INPUT class="InputButton" id="cmdGroupIdSearch" style="WIDTH: 20px; HEIGHT: 20px" disabled onclick="cmdGroupIdSearch_onclick();" type="button" value="..." name="cmdGroupIdSearch" runat="server"></TD>
						<TD style="HEIGHT: 20px"></TD>
					</TR>
					<TR>
						<TD style="WIDTH: 129px; HEIGHT: 20px">&nbsp;Holding Date&nbsp;&nbsp;&nbsp;</TD>
						<TD style="WIDTH: 166px; HEIGHT: 20px"><INPUT class="inputtext" id="txtHoldDate" style="WIDTH: 78px; HEIGHT: 20px" maxLength="10"
								size="7" value="dd/mm/yyyy" name="txtHoldDate" runat="server">&nbsp;<font color="red">*</font></TD>
						<TD style="WIDTH: 80px; HEIGHT: 20px">A/c Type</TD>
						<TD style="WIDTH: 193px; HEIGHT: 20px" colSpan="2"><SELECT id="lstAcType" style="WIDTH: 167px" name="lstAcType" runat="server">
								<OPTION selected></OPTION>
							</SELECT></TD>
						<TD style="HEIGHT: 20px">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
						</TD>
					</TR>
					<TR>
						<TD style="WIDTH: 129px; HEIGHT: 17px">&nbsp;From&nbsp;Client&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</TD>
						<TD style="WIDTH: 166px; HEIGHT: 17px"><INPUT class="InputText" id="txtFromClientId" style="WIDTH: 77px; HEIGHT: 20px" maxLength="8"
								onchange="CopyTo(this.value,'txtToClientId');" size="7" name="txtFromClientId" runat="server">&nbsp;
							<INPUT class="InputButton" id="cmdFromSearchClient" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchClient_OnClick('FROM');"
								type="button" value="..." name="Button1">&nbsp;&nbsp;&nbsp;&nbsp;
						</TD>
						<TD style="WIDTH: 80px; HEIGHT: 17px">To&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
						</TD>
						<TD style="WIDTH: 193px; HEIGHT: 17px" colSpan="2"><INPUT class="InputText" id="txtToClientId" style="WIDTH: 71px; HEIGHT: 20px" maxLength="8"
								name="txtToClientId" runat="server"> <INPUT class="InputButton" id="cmdToSearchClient" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchClient_OnClick('TO');"
								type="button" value="..." name="Button2"></TD>
						<TD style="HEIGHT: 17px"></TD>
					</TR>
					<TR>
						<TD style="WIDTH: 129px; HEIGHT: 17px">&nbsp;PAN&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</TD>
						<TD style="WIDTH: 437px; HEIGHT: 17px" colSpan="4"><INPUT class="InputText" id="txtPAN" style="WIDTH: 96px; HEIGHT: 20px" maxLength="10" size="10"
								name="txtPAN" runat="server">&nbsp;
						</TD>
						<TD style="HEIGHT: 17px"></TD>
					</TR>
					<TR>
						<TD style="WIDTH: 129px; HEIGHT: 17px">&nbsp;Type &amp; Sub Type</TD>
						<TD style="WIDTH: 437px; HEIGHT: 17px" colSpan="4"><SELECT id="lstAccntType" style="WIDTH: 124px" tabIndex="0" onchange="lstAccntType_onchange()"
								name="lstAccntType" runat="server">
								<OPTION selected></OPTION>
							</SELECT><SELECT id="lstAcctSubType" style="WIDTH: 252px" tabIndex="0" onchange="lstAcctSubType_onchange()"
								name="lstAcctSubType" runat="server">
								<OPTION selected></OPTION>
							</SELECT></TD>
						<TD style="HEIGHT: 17px"></TD>
					</TR>
					<TR>
						<TD style="WIDTH: 129px; HEIGHT: 17px">&nbsp;Sort Level 1</TD>
						<TD style="WIDTH: 166px; HEIGHT: 17px"><SELECT id="lstSortLevel1" style="WIDTH: 120px; HEIGHT: 20px" name="lstSortLevel1" runat="server">
								<OPTION value="Client_ID" selected>Client Id</OPTION>
								<OPTION value="FIRST_HOLDER_NAME">First Holder Name</OPTION>
								<OPTION value="BRANCH_CODE">Branch wise</OPTION>
								<OPTION value="CHARGE_BANK_ACCT_NO">Saving account wise</OPTION>
								<OPTION value="FIRST_HOLDER_PIN">Pin code wise</OPTION>
								<OPTION value="[GROUP]">Group wise</OPTION>
							</SELECT></TD>
						<TD style="WIDTH: 80px">Sort Level 2</TD>
						<TD style="HEIGHT: 17px"><SELECT id="lstSortLevel2" style="WIDTH: 120px; HEIGHT: 20px" name="lstSortLevel2" runat="server">
								<OPTION value="0" selected>All</OPTION>
								<OPTION value="Client_ID">Client Id</OPTION>
								<OPTION value="FIRST_HOLDER_NAME">First Holder Name</OPTION>
								<OPTION value="BRANCH_CODE">Branch wise</OPTION>
								<OPTION value="CHARGE_BANK_ACCT_NO">Saving account wise</OPTION>
								<OPTION value="FIRST_HOLDER_PIN">Pin code wise</OPTION>
								<OPTION value="[GROUP]">Group wise</OPTION>
							</SELECT></TD>
						<TD style="WIDTH: 70px">Sort Level 3</TD>
						<TD style="HEIGHT: 17px" colSpan="4"><SELECT id="lstSortLevel3" style="WIDTH: 120px; HEIGHT: 20px" name="lstSortLevel3" runat="server">
								<OPTION value="0" selected>All</OPTION>
								<OPTION value="Client_ID">Client Id</OPTION>
								<OPTION value="FIRST_HOLDER_NAME">First Holder Name</OPTION>
								<OPTION value="BRANCH_CODE">Branch wise</OPTION>
								<OPTION value="CHARGE_BANK_ACCT_NO">Saving account wise</OPTION>
								<OPTION value="FIRST_HOLDER_PIN">Pin code wise</OPTION>
								<OPTION value="[GROUP]">Group wise</OPTION>
							</SELECT></TD>
					</TR>
					<TR>
						<TD style="WIDTH: 129px; HEIGHT: 17px">&nbsp;Sort Holdings By</TD>
						<TD style="WIDTH: 166px; HEIGHT: 17px"><SELECT id="lstSortHoldingsBy" style="WIDTH: 120px; HEIGHT: 20px" name="lstSortHoldingsBy"
								runat="server">
								<OPTION value="COMPANY_NAME" selected>Company Name</OPTION>
								<OPTION value="VALUE">Valuation Ascending</OPTION>
								<OPTION value="VALUE DESC">Valuation Descending</OPTION>
							</SELECT></TD>
						<TD style="WIDTH: 80px"></TD>
						<TD style="HEIGHT: 17px"></TD>
						<TD style="WIDTH: 70px"></TD>
						<TD style="HEIGHT: 17px" colSpan="4"></TD>
					</TR>
					<TR>
						<TD style="WIDTH: 129px; HEIGHT: 16px"></TD>
						<TD style="WIDTH: 166px; HEIGHT: 16px"><INPUT id="chkSkipDemat" type="checkbox" name="chkSkipDemat" runat="server">
							&nbsp;Skip Demat</TD>
						<TD style="WIDTH: 275px; HEIGHT: 16px" colSpan="3"><INPUT id="chkSkipOneTimeCustody" type="checkbox" name="chkSkipOneTimeCustody" runat="server">&nbsp;Skip 
							One Time Custody ISIN</TD>
						<TD style="HEIGHT: 16px"></TD>
					</TR>
					<TR>
						<TD align="right" colSpan="6">
						
						<INPUT id="chkExcelRecordFile" accessKey="chkExcelRecordFile" type="checkbox" name="chkExcelRecordFile"
								runat="server" onclick="return chkExcelRecordFile_checked();">
								<DIV style="WIDTH: 100px; DISPLAY: inline; HEIGHT: 15px" ms_positioning="FlowLayout"> 
								Excel Record File</DIV>
						
					
								
						<INPUT id="chkTextFile" accessKey="chkTextFile" type="checkbox" name="chkTextFile" 
								runat="server">
							<DIV style="WIDTH: 50px; DISPLAY: inline; HEIGHT: 15px" ms_positioning="FlowLayout">Text 
								File</DIV>
								
							&nbsp;<INPUT class="InputButton" id="cmdView" style="WIDTH: 80px; HEIGHT: 20px" accessKey="V"
								onclick="return submitMe();" type="submit" value="View Report" name="cmdView" runat="server">&nbsp;<INPUT class="inputButton" id="cmdConfig" style="WIDTH: 80px; HEIGHT: 20px" accessKey="F"
								onclick="configOnclick()" type="button" value="Configure" name="cmdConfig">&nbsp;<INPUT class="InputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="C"
								onclick="cmdClear_onClick()" type="button" value="Clear" name="cmdClear"></TD></TR>
					<TR>
						<TD style="WIDTH: 668px; HEIGHT: 20px" align="right" colSpan="6">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</TD>
					</TR>
					<TR>
						<TD style="WIDTH: 560px" align="right" colSpan="5"><INPUT id="HdnAcctSubType" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="HdnAcctSubType"
								runat="server"><INPUT id="hdnAcType" style="WIDTH: 21px; HEIGHT: 19px" type="hidden" size="1" name="hdnAcType"
								runat="server"><INPUT id="HdnAcctTypeValue" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="HdnAcctTypeValue"
								runat="server"><INPUT id="HdnAcctSubTypeValue" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1"
								name="HdnAcctSubTypeValue" runat="server"> <INPUT id="hdnTopMargin" style="WIDTH: 23px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnTopMargin" runat="server"> <INPUT id="hdnLeftMargin" style="WIDTH: 21px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnLeftMargin" runat="server"> <INPUT id="hdnCharsPerRow" style="WIDTH: 25px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="80" name="hdnCharsPerRow" runat="server"> <INPUT id="hdnLinesPerPage" style="WIDTH: 27px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="70" name="hdnLinesPerPage" runat="server"> <INPUT id="hdnPrintedStny" style="WIDTH: 22px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="N" name="hdnPrintedStny" runat="server"> <INPUT id="hdnBottomMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnBottomMargin" runat="server"> <INPUT id="hdnRightMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnRightMargin" runat="server"> <INPUT id="hdnFormFeed" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="Y" name="hdnFormFeed" runat="server"> <INPUT id="ExportType" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="PDF" name="ExportType" runat="server"> <INPUT id="DisplayType" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="VIEW" name="DisplayType" runat="server"></TD>
						<TD align="right"></TD>
					</TR>
					<TR>
						<TD style="WIDTH: 560px" align="right" colSpan="5">&nbsp;</TD>
						<TD align="right"></TD>
					</TR>
					<TR>
						<TD id="trNote" style="WIDTH: 560px" align="left" colSpan="5">Note :<br>
							<br>
							Holding data for in between dates will not be available.
							<br>
							The data will be available for.<br>
							a) 14 <SUP>th</SUP> day of month if it’s a working day otherwise its previous 
							working day.<br>
							b) As well for last working day of the month.<br>
							<SPAN id="SpanHoldingData" style="FONT-FAMILY: Sans-Serif; COLOR: #993333; FONT-SIZE: 12px; CURSOR: hand"
								onclick="openHoldingDataPage();" runat="server"><U>Holding Data Dates…</U></SPAN>
						</TD>
						<TD align="left"></TD>
					</TR></TABLE>&nbsp;</form>
			<iframe name="rptFrame" style="DISPLAY:none"></iframe></DIV>
	</body>
</HTML>
