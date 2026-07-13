<%@ Page language="c#" Codebehind="FRM_RPT_TRN_StatementHolding.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.Reports.FRM_RPT_TRN_StatementHolding" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>FRM_RPT_TRN_StatementHolding</title>
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="../css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="../css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../../core/scripts/maskcontrols.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../../nsdl/scripts/util.js"></SCRIPT>
		<!--<SCRIPT language="Javascript" src="../scripts/IndividualAccnt.js"></SCRIPT>-->
		<script language="javascript">
		
		var accntType = ""; 
		var accntSubType = "";
		
		function getSignatureClientId()
		{
		alert(document.all("txtFromClient").value)
			return document.all("txtFromClient").value;
		}
		
		function addhandlers(f)
		{
			for(var i = 0; i < f.length; i++)
			{
				var e = f[i];      
				if (e.name == "txtFromClient" 
					|| e.name == "txtToClient" 
					|| e.name == "txtGroupId"
					|| e.name == "txtBranch" 
					)
				{   
					e.onkeypress = new Function ("eventHandler('NUMBER','')");		
				}        
				else if (e.name == "txtHoldDate") 
				{   
					e.onkeydown = new Function("date_onkeydown();");
				} 
				else if (e.name == "txtScheme"
						)
				{
					e.onkeypress = new Function ("eventHandler('SLIP')");	
				}  
	
				else if(e.name == "txtPAN")
				{
					e.onkeypress = new Function ("eventHandler('PAN','')") ;	
				} 
			}
			return true;
		}
		
		function cmdSearchISIN_Onclick()
		{
			var retVal; 
			retVal = window.showModalDialog("../FrameISINHelpList.htm"); 
			if (retVal != null)
			{
				document.all("txtIsinNo").value=retVal.Isin;
			}
			return;
		}
		
		function cmdSearchBranch_onclick()
		{
		var oArg = null;
		var retVal = window.showModalDialog("../FrameBranchHelpList.htm",oArg);			
		if (retVal != null)
			{				
				document.all("txtBranch").value =retVal.BranchCode;
			}
		}
		function cmdSearchScheme_onclick()
		{
		var oArg = null;
		var retVal = window.showModalDialog("../FrameBillSchemeHelpList.htm",oArg);			
		if (retVal != null)
			{				
				document.all("txtScheme").value =retVal.SchemeCode;
			}
		}
		function OpenPrintWin()
		{
			window.open("PrintFile.aspx");	
		}
		function submitMe()
		{	
			var retVal = false;
			var sFromClient = document.all("txtFromClient").value;
			var sToClient = document.all("txtToClient").value;
			var sGroupID  = document.all("txtGroupId").value;
			if (document.all("txtHoldDate").value == "dd/mm/yyyy")
			{
				alert("Enter Holding Date")
				return false;
			}
			else
			{
				retVal = isDate(document.all("txtHoldDate").value,"dd/MM/yyyy") 
				if (!retVal)
				{
					alert("Enter valid Hold date ");
					return false;
				}				
			}
			var txtBranch = document.all("txtBranch");
			
			
			/* 
			if ((sFromClient.length == 0 || sToClient.length == 0) && trim(txtBranch.value) == "") 
			{
				alert("Enter client id range or branch code");
				return false;
			}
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
			if (document.all("optClientsGrouped").checked == true && sGroupID.length ==0)
			{
				alert("Enter Group ID");
				return false;
			}
			retVal = true;
			return(retVal);
			
		}
		function cmdSearchClient_OnClick(Dest,Type)
		{ 
			var retVal; 
			var oArg = new Object();
			if (Type != "CM") 
				Type = "NonCM";
			oArg.AcctType=Type;
			retVal = window.showModalDialog("../FrameBOClientHelpList.htm",oArg); 
			if (retVal != null && Dest == "FROM")
				document.all("txtFromClient").value=retVal.ClientId;
			else if (retVal != null && Dest == "TO")
				document.all("txtToClient").value=retVal.ClientId;
			return;
		}
		function enableControls()
		{
			var sReportType;
			sReportType = document.all("optClientwise");
			if (sReportType.checked == true)
			{
				document.all("txtIsinNo").value= "";
				document.all("txtIsinNo").disabled= true;
				document.all("cmdSearchISIN").disabled= true;
				document.all("chkTextFile").checked= true;
				document.all("chkTextFile").disabled= false;
			}
			else
			{
				document.all("txtIsinNo").disabled= false;
				document.all("cmdSearchISIN").disabled= false;
				document.all("chkTextFile").checked= false;
				document.all("chkTextFile").disabled= true;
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
				document.all("txtFromClient").readOnly= true;
				document.all("txtToClient").readOnly= true;
				document.all("txtFromClient").value= "";
				document.all("txtToClient").value= "";
				document.all("cmdFromSearchClient").disabled= true;
				document.all("cmdToSearchClient").disabled= true;
				document.all("txtBranch").readOnly= true;
				document.all("txtBranch").value= "";
				document.all("Button1").disabled= true;
			}
			else
			{
				sGroup.readOnly = true;
				sGroupCmd.disabled=true;
				sGroup.value = "";
				document.all("txtFromClient").readOnly= false;
				document.all("txtToClient").readOnly= false;
				document.all("cmdFromSearchClient").disabled= false;
				document.all("cmdToSearchClient").disabled= false;
				document.all("txtBranch").readOnly= false;
				document.all("Button1").disabled= false;
			}
				
		}
		/*
		function showNotesDialog()
		{
			var retVal = new Object();	
			retVal.Note1 = document.all("txtNote1").value;
			retVal.Note2 = document.all("txtNote2").value;
			retVal.Note3 = document.all("txtNote3").value;
			retVal.Note4 = document.all("txtNote4").value;
			var retVal = window.showModalDialog("../ReportNotes.htm",retVal);
			document.all("txtNote1").value=(retVal.Note1);
			document.all("txtNote2").value=(retVal.Note2);
			document.all("txtNote3").value=(retVal.Note3);
			document.all("txtNote4").value=(retVal.Note4);
			alert(document.all("txtNote3").value);
			
		}
		*/
		function showNotesDialog()
		{
			var retVal = new Object();	
			retVal.Note1 = document.all("txtNote1").value;
			retVal.Note2 = document.all("txtNote2").value;
			retVal.Note3 = document.all("txtNote3").value;
			retVal.Note4 = document.all("txtNote4").value;
			var retVal = window.showModalDialog("../ReportNotes.htm",retVal);
			document.all("txtNote1").value=(retVal.Note1);
			document.all("txtNote2").value=(retVal.Note2);
			document.all("txtNote3").value=(retVal.Note3);
			document.all("txtNote4").value=(retVal.Note4);
		}
		function cmdGroupIdSearch_onclick()
		{
			var oArg = null;
			var retVal = window.showModalDialog("../FrameGroupHelpList.htm",oArg);			
			if (retVal != null)
			{						
				document.all("txtGroupId").value = retVal.GroupId;		
			}
		}
		function txtFromClient_onchange()
		{
			var txtFromClient = document.all("txtFromClient"); 
			//var txtToClient = document.all("txtToClient"); 
			CopyTo(txtFromClient.value, "txtToClient");		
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
				oArg.ShowEmailOption = "Y";
						
				///oArg.printedStationaryMax = 'N' ;
				oArg.topMarginMin  = 0;
				oArg.leftMarginMin = 0;							
				var oRetValue = window.showModalDialog("../../core/POP_RPT_Config.aspx",oArg,"dialogWidth:400px;dialogHeight:300px");
				SetReportConfig(oRetValue); 
				document.all("DisplayType").value=oRetValue.DisplayType;	
			}
			else
			{
				oArgType.ExportType=document.all("ExportType").value;
				oArgType.ShowEmailOption = "Y";
				var oReturnValue= window.showModalDialog("../../nsdl/RPT_ExportType.aspx",oArgType,"dialogWidth:400px;dialogHeight:300px");
				//SetReportConfig(oRetValue);
				//SetReportConfig(oReturnValue);
				//SetReportTypeConfig(oReturnValue);
				
				document.all("ExportType").value= oReturnValue.ExportType;
				document.all("DisplayType").value= oReturnValue.Download;
				
				
				//document.all("ExportType").value = "EXCEL";
				//alert(document.all("ExportType").value);	
			}
		}
		function cmdClear_onClick()
		{
			document.all("txtBranch").value="";
			document.all("txtFromClient").value="";
			document.all("txtGroupId").value="";
			/*document.all("txtNote1").value="";
			document.all("txtNote2").value="";
			document.all("txtNote3").value="";
			document.all("txtNote4").value="";*/
			document.all("txtScheme").value="";
			document.all("txtToClient").value=""; 
			document.all("chkGroupWiseSort").checked=false;
			document.all("chkPincodeWiseSort").checked = false;
			document.all("chkSkipClosed").checked= false; 
			document.all("optClientsAll").checked=true;
			document.all("lstClientType").selectedIndex=0;
			document.all("txtPAN").value="";
			document.all("txtIsinNo").value="";
			document.all("lstAcType").selectedIndex=0;
			document.all("lstSortLevel1").selectedIndex=0;
			document.all("lstSortLevel2").selectedIndex=0;
			document.all("lstSortLevel3").selectedIndex=0;
		}		
		function openHoldingDataPage()
		{ 
			window.showModalDialog("../FrameHoldingDataDates.htm","","dialogWidth:325px;dialogHeight:400px"); 
			return;
		}
		function body_onload()
		{
			//code block for Kotak, to disable text file generation, kotak wants only pdfs to be generated from this option
			var DPId= window.parent.parent.frames("Header").document.all('lblNSDLDpId').innerText;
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
			
			var FinYear= window.parent.parent.frames("Header").document.all('lblFinYear').innerText;
			if(FinYear == "Current")
				document.all("trNote").style.display = "none";
			else 
				document.all("trNote").style.display = "inline";
           
		}
		function CheckEmailRequest()
		{
		
			var sFromClient = document.all("txtFromClient").value;
			var sToClient = document.all("txtToClient").value;
			var sKeyValue="N";
			sKeyValue=window.parent.parent.frames("Footer").window.getKeyValueSetting('SINGLE_CLIENT_RESTRICTION','NSDL');
			if(sFromClient!="" && sToClient!="")
			{
				return ValidateClientId(sFromClient,sToClient);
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
			if (((sFromClient.length != 0) && (sToClient.length == 0)) ||  ((sFromClient.length == 0) && (sToClient.length != 0)))
			{
				alert("From and To client Id are mandatory, Enter valid Client Id details")
				return false;
			}
			
			if(sKeyValue == '1')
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
			
			if(sToClient=="")
				sToClient=sFromClient;
			var isTransORHold="HOLD";
			var sValueCSV=document.all('txtHoldDate').value +","+ document.all('txtHoldDate').value +","+ sFromClient +","+ sToClient +","+ isTransORHold;
			if(!GET_DECRIPTION_FOR_CODE_Reports('','HOLDINGRECO',sValueCSV,''))
				{
					return false;
				}	
		
			if(document.all("DisplayType").value == "EMAIL")
			{
				if(document.all("txtFromClient").value.length < 8)
				{
					alert("Invalid Client Id");
					return false ;
				} 	
				var strClientId = document.all("txtFromClient").value;
				var strStatementType = "HLD";
				var strStatementParameter = "";
				
				var strResultMessage =  LogEmailRequest(strClientId,strStatementType,strStatementParameter);	
				alert(strResultMessage);
				return false ;
			}
			else
				return true;
				
			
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
		}
		
		
		
		
		</script>
	</HEAD>
	<body onload="addhandlers(document.all);enableControls();body_onload()">
		<form id="FRM_RPT_TRN_StatementTransaction" target="RptFrame" method="post" runat="server">
			<table style="Z-INDEX: 101">
				<TR>
					<TD colSpan="3">
						<DIV id="lblTitle" class="pagetitle" style="DISPLAY: inline; WIDTH: 161px; HEIGHT: 18px"
							ms_positioning="FlowLayout">Statement Holding</DIV>
					</TD>
				</TR>
				<tr>
					<TD align="right" colSpan="3" style="HEIGHT: 15px"><asp:label id="lblMessage" runat="server" CssClass="LabelError" Width="131px" Height="11px"></asp:label>
					</TD>
				</tr>
			</table>
			<TABLE id="Table2" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; WIDTH: 744px; BORDER-BOTTOM: 1px solid; HEIGHT: 452px"
				cellSpacing="0" cellPadding="1" width="744" border="0">
				<TR>
					<TD style="HEIGHT: 24px" colSpan="7"><INPUT id="optClientwise" onclick="enableControls();" type="radio" value="Client" name="optReportType"
							runat="server" CHECKED>&nbsp;Client 
						Wise&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<INPUT id="optISINWise" onclick="enableControls();" type="radio" value="ISIN" name="optReportType"
							runat="server">&nbsp;ISIN Wise</TD>
				</TR>
				<TR>
					<TD style="WIDTH: 101px; HEIGHT: 19px">Client Type</TD>
					<TD style="HEIGHT: 19px"><SELECT id="lstClientType" style="WIDTH: 120px; HEIGHT: 20px" name="lstClientType" runat="server"></SELECT></TD>
					<TD style="WIDTH: 72px; HEIGHT: 19px">Report For</TD>
					<TD colSpan="3" style="HEIGHT: 19px">
						<INPUT id="optClientsAll" onclick="enableGroupID();" type="radio" CHECKED value="optClientsAll"
							name="optClients" runat="server">&nbsp;All&nbsp; <INPUT id="optClientsGrouped" onclick="enableGroupID();" type="radio" value="optClientsGrouped"
							name="optClients" runat="server">&nbsp;Grouped&nbsp; <INPUT id="optClientsNonGrouped" dataSrc="optClientsNonGrouped" onclick="enableGroupID();"
							type="radio" value="optClientsNonGrouped" name="optClients" runat="server">&nbsp;NonGroup</TD>
					<TD>
						<INPUT id="chkGroupWiseSort" type="checkbox" name="chkGroupWiseSort" style="DISPLAY: none"
							runat="server">
						<DIV style="DISPLAY: none; WIDTH: 78px; HEIGHT: 17px" ms_positioning="FlowLayout">Group 
							- Wise</DIV>
						&nbsp; <INPUT id="hdnSessionUserId" type="hidden" size="1" name="Hidden1" runat="server" style="WIDTH: 17px; HEIGHT: 13px"></TD>
				</TR>
				<TR>
					<TD style="WIDTH: 101px; HEIGHT: 16px">Branch</TD>
					<TD style="HEIGHT: 16px">
						<INPUT class="inputtext" id="txtBranch" style="WIDTH: 90px; HEIGHT: 20px" type="text" maxLength="6"
							name="Text2" runat="server"> <INPUT class="inputbutton" id="Button1" style="WIDTH: 20px; HEIGHT: 20px" accessKey="cmdSearchBranch"
							onclick="cmdSearchBranch_onclick();" type="button" value="..." name="Button1" runat="server"></TD>
					<TD style="WIDTH: 72px; HEIGHT: 16px">Group &nbsp;ID</TD>
					<TD style="HEIGHT: 16px">
						<INPUT class="inputtext" id="txtGroupId" style="WIDTH: 76px; HEIGHT: 20px" readOnly type="text"
							maxLength="7" size="7" name="txtGroupId" runat="server">&nbsp; <INPUT class="InputButton" id="cmdGroupIdSearch" style="WIDTH: 20px; HEIGHT: 20px" disabled
							onclick="cmdGroupIdSearch_onclick();" type="button" value="..." name="cmdGroupIdSearch" runat="server"></TD>
					<TD style="WIDTH: 84px; HEIGHT: 16px">Date&nbsp;&nbsp;</TD>
					<TD style="HEIGHT: 16px">
						<INPUT class="inputtext" id="txtHoldDate" style="WIDTH: 73px; HEIGHT: 20px" type="text"
							maxLength="10" size="6" value="dd/mm/yyyy" name="Text3" runat="server">&nbsp;</TD>
					<TD style="HEIGHT: 16px">
						<INPUT id="chkPincodeWiseSort" type="checkbox" name="chkPincodeWiseSort" style="DISPLAY: none"
							runat="server">&nbsp;
						<DIV style="DISPLAY: none; WIDTH: 99px; HEIGHT: 15px" ms_positioning="FlowLayout">PinCode 
							- Wise</DIV>
						&nbsp;</TD>
				</TR>
				<TR>
					<TD style="WIDTH: 101px; HEIGHT: 10px">Scheme</TD>
					<TD style="HEIGHT: 10px"><INPUT class="inputtext" id="txtScheme" style="WIDTH: 90px; HEIGHT: 20px" type="text" maxLength="2"
							size="9" name="Text1" runat="server">&nbsp;<INPUT class="inputbutton" id="cmdSearchScheme" style="WIDTH: 20px; HEIGHT: 20px" accessKey="cmdSearchScheme"
							onclick="cmdSearchScheme_onclick();" type="button" value="..." name="cmdSearchScheme" runat="server"></TD>
					<TD style="WIDTH: 72px; HEIGHT: 10px">Client ID</TD>
					<TD style="HEIGHT: 10px"><INPUT class="inputtext" id="txtFromClient" style="WIDTH: 75px; HEIGHT: 20px" type="text"
							maxLength="8" name="txtFromClient" runat="server" onchange="txtFromClient_onchange();CopyTo(this.value,'txtToClient');">&nbsp;
						<INPUT class="InputButton" id="cmdFromSearchClient" style="WIDTH: 20px; HEIGHT: 20px" type="button"
							onclick="cmdSearchClient_OnClick('FROM',document.all('lstClientType').value);" value="..."></TD>
					<TD style="WIDTH: 84px; HEIGHT: 10px">To</TD>
					<TD style="HEIGHT: 10px">
						<INPUT class="inputtext" id="txtToClient" style="WIDTH: 75px; HEIGHT: 20px" type="text"
							maxLength="8" size="5" name="txtToClient" runat="server"> <INPUT class="InputButton" id="cmdToSearchClient" style="WIDTH: 20px; HEIGHT: 20px" type="button"
							onclick="cmdSearchClient_OnClick('TO',document.all('lstClientType').value);" value="..."></TD>
					<TD>
						<INPUT id="chkSkipClosed" type="checkbox" name="chkSkipClosed" runat="server">&nbsp;Skip 
						Closed Clients&nbsp;</TD>
				</TR>
				<TR>
					<TD style="WIDTH: 101px; HEIGHT: 23px">ISIN:</TD>
					<TD style="HEIGHT: 23px"><INPUT class="inputtext" id="txtIsinNo" style="WIDTH: 90px; HEIGHT: 20px" type="text" maxLength="12"
							size="9" name="txtIsinNo" runat="server">&nbsp;<INPUT class="inputbutton" id="cmdSearchISIN" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchISIN_Onclick();"
							type="button" value="..." name="cmdSearchISIN"></TD>
					<TD style="WIDTH: 72px; HEIGHT: 23px">A/C Type</TD>
					<TD style="HEIGHT: 23px" colSpan="4"><SELECT id="lstAcType" style="WIDTH: 184px" name="lstAcType" runat="server">
							<OPTION selected></OPTION>
						</SELECT>&nbsp; PAN No&nbsp; <INPUT class="inputtext" id="txtPAN" style="WIDTH: 90px; HEIGHT: 20px" type="text" maxLength="10"
							size="9" name="txtPAN" runat="server"></TD>
				</TR>
				<TR>
					<TD style="WIDTH: 101px; HEIGHT: 23px">Type &amp; Sub-Type</TD>
					<TD style="HEIGHT: 23px" colSpan="6"><SELECT id="lstAccntType" style="WIDTH: 124px" tabIndex="0" onchange="lstAccntType_onchange()"
							name="lstAccntType" runat="server">
							<OPTION selected></OPTION>
						</SELECT><SELECT id="lstAcctSubType" style="WIDTH: 252px" tabIndex="0" onchange="lstAcctSubType_onchange()"
							name="lstAcctSubType" runat="server">
							<OPTION selected></OPTION>
						</SELECT></TD>
				</TR>
				<TR>
					<TD style="WIDTH: 101px; HEIGHT: 28px">Sort Level 1</TD>
					<TD style="HEIGHT: 28px"><SELECT id="lstSortLevel1" style="WIDTH: 120px; HEIGHT: 20px" name="lstSortLevel1" runat="server">
							<OPTION value="Client_ID" selected>Client Id</OPTION>
							<OPTION value="FIRST_HOLDER_NAME">First Holder Name</OPTION>
							<OPTION value="BRANCH_CODE">Branch wise</OPTION>
							<OPTION value="CHARGE_BANK_ACCT_NO">Saving account wise</OPTION>
							<OPTION value="FIRST_HOLDER_PIN">Pin code wise</OPTION>
							<OPTION value="[GROUP]">Group wise</OPTION>
						</SELECT></TD>
					<TD style="WIDTH: 72px; HEIGHT: 28px">Sort Level 2</TD>
					<TD style="HEIGHT: 28px"><SELECT id="lstSortLevel2" style="WIDTH: 120px; HEIGHT: 20px" name="lstSortLevel2" runat="server">
							<OPTION value="0" selected>All</OPTION>
							<OPTION value="Client_ID">Client Id</OPTION>
							<OPTION value="FIRST_HOLDER_NAME">First Holder Name</OPTION>
							<OPTION value="BRANCH_CODE">Branch wise</OPTION>
							<OPTION value="CHARGE_BANK_ACCT_NO">Saving account wise</OPTION>
							<OPTION value="FIRST_HOLDER_PIN">Pin code wise</OPTION>
							<OPTION value="[GROUP]">Group wise</OPTION>
						</SELECT></TD>
					<TD style="WIDTH: 84px; HEIGHT: 28px">Sort Level 3</TD>
					<TD style="HEIGHT: 28px"><SELECT id="lstSortLevel3" style="WIDTH: 120px; HEIGHT: 20px" name="lstSortLevel3" runat="server">
							<OPTION value="0" selected>All</OPTION>
							<OPTION value="Client_ID">Client Id</OPTION>
							<OPTION value="FIRST_HOLDER_NAME">First Holder Name</OPTION>
							<OPTION value="BRANCH_CODE">Branch wise</OPTION>
							<OPTION value="CHARGE_BANK_ACCT_NO">Saving account wise</OPTION>
							<OPTION value="FIRST_HOLDER_PIN">Pin code wise</OPTION>
							<OPTION value="[GROUP]">Group wise</OPTION>
						</SELECT></TD>
					<TD style="HEIGHT: 28px"></TD>
				</TR>
				<TR>
					<TD style="WIDTH: 101px; HEIGHT: 13px"><INPUT id="HdnAcctSubType" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="HdnAcctSubType"
							runat="server"><INPUT id="hdnAcType" style="WIDTH: 21px; HEIGHT: 19px" type="hidden" size="1" name="hdnAcType"
							runat="server"><INPUT id="HdnAcctTypeValue" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="HdnAcctTypeValue"
							runat="server"><INPUT id="HdnAcctSubTypeValue" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1"
							name="HdnAcctSubTypeValue" runat="server"></TD>
					<TD colspan="6">&nbsp; <INPUT id="txtNote1" type="hidden" size="1" name="txtNote1" runat="server">
						<INPUT id="txtNote2" type="hidden" size="1" name="txtNote2" runat="server"> <INPUT id="txtNote3" type="hidden" size="1" name="txtNote3" runat="server">
						<INPUT id="txtNote4" type="hidden" size="1" name="txtNote4" runat="server"> <INPUT id="hdnTopMargin" style="WIDTH: 23px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="0" name="hdnTopMargin" runat="server"> <INPUT id="hdnLeftMargin" style="WIDTH: 21px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="0" name="hdnLeftMargin" runat="server"> <INPUT id="hdnCharsPerRow" style="WIDTH: 25px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="90" name="hdnCharsPerRow" runat="server"> <INPUT id="hdnLinesPerPage" style="WIDTH: 27px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="70" name="hdnLinesPerPage" runat="server"> <INPUT id="hdnPrintedStny" style="WIDTH: 22px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="N" name="hdnPrintedStny" runat="server"><INPUT id="DisplayType" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
							name="DisplayType" runat="server" value="VIEW"> <INPUT id="hdnBottomMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="0" name="hdnBottomMargin" runat="server"> <INPUT id="hdnRightMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="0" name="hdnRightMargin" runat="server"> <INPUT id="hdnFormFeed" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
							value="Y" name="hdnFormFeed" runat="server"> <INPUT id="ExportType" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
							value="PDF" name="ExportType" runat="server"> <INPUT id="chkTextFile" accessKey="chkTextFile" type="checkbox" CHECKED name="chkTextFile"
							runat="server">
						<DIV style="DISPLAY: inline; WIDTH: 50px; HEIGHT: 15px" ms_positioning="FlowLayout">Text 
							File</DIV>
						&nbsp; <INPUT class="inputbutton" id="cmdAddNotes" style="WIDTH: 80px; HEIGHT: 20px" accessKey="N"
							onclick="showNotesDialog();" type="button" value="Add Notes" name="cmdAddNotes" runat="server">
						<INPUT class="inputbutton" id="cmdView" style="WIDTH: 80px; HEIGHT: 20px" accessKey="V"
							type="submit" value="View Report" onclick="return CheckEmailRequest();" name="cmdView"
							runat="server"> <INPUT class="inputButton" id="cmdConfig" style="WIDTH: 80px; HEIGHT: 20px" accessKey="F"
							onclick="configOnclick()" type="button" value="Configure" name="cmdConfig"> <INPUT class="InputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="C"
							onclick="cmdClear_onClick()" type="button" value="Clear" name="cmdClear" DESIGNTIMEDRAGDROP="100"></TD>
				</TR>
				<TR>
					<TD align="right" colSpan="7">&nbsp;</TD>
				</TR>
				<TR>
					<TD id="trNote" align="left" colSpan="7">Note :<br>
						<br>
						Holding data for in between dates will not be available.
						<br>
						The data will be available for.<br>
						a) 14 <SUP>th</SUP> day of month if it’s a working day otherwise its previous 
						working day.<br>
						b) As well for last working day of the month.<br>
						<SPAN id="SpanHoldingData" style="FONT-SIZE: 12px; CURSOR: hand; COLOR: #993333; FONT-FAMILY: Sans-Serif"
							onclick="openHoldingDataPage();" runat="server"><U>Holding Data Dates…</U></SPAN>
					</TD>
				</TR>
			</TABLE>
		</form>
	</body>
</HTML>
