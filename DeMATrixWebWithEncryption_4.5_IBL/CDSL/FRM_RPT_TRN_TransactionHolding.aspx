<%@ Page language="c#" Codebehind="FRM_RPT_TRN_TransactionHolding.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.Reports.FRM_RPT_TRN_HoldingValuation" %>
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
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<!--<SCRIPT language=Javascript src="scripts/CLI_SimpleAcct.js"></SCRIPT>-->
		<script language="javascript">
		
		function cmdClear_onClick()
		{
		 document.all("txtFromClientId").value="";
		 document.all("txtToClientId").value="";
		 document.all("chkSkipDemat").checked=false;
		 document.all("chkSkipOneTimeCustody").checked = false; 
		 document.all("txtPAN").value="";
		 document.all("lstAcType").selectedIndex = 0
		 
		document.all("optClientsAll").checked=true;
		enableGroupID();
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
				//SetReportConfig(oRetValue); 
				document.all("DisplayType").value=oRetValue.DisplayType ;	
			}
			else
			{
				oArgType.ExportType=document.all("ExportType").value;
				var oReturnValue= window.showModalDialog("../nsdl/RPT_ExportType.aspx",oArgType,"dialogWidth:400px;dialogHeight:300px");
				SetReportConfig(oRetValue);
				//SetReportConfig(oReturnValue);
				//SetReportTypeConfig(oReturnValue);
				document.all("ExportType").value= oReturnValue.ExportType;
				document.all("DisplayType").value= oReturnValue.Download;
				//document.all("ExportType").value = "EXCEL";
				//alert(document.all("ExportType").value);	
			}								  								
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
					e.onkeypress = new Function ("eventHandler('NUMBER')");		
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
			var oArg = new Object();
			if (Type != "CM") 
				Type = "NonCM";
			oArg.AcctType=Type;
			retVal = window.showModalDialog("FrameBOClientHelpList.htm",oArg); 
			if (retVal != null && Dest == "FROM")
			{
				document.all("txtFromClientId").value=retVal.ClientId.substring(8,16);
				document.all("txtToClientId").value=retVal.ClientId.substring(8,16);
			}
			else if (retVal != null && Dest == "TO")
				document.all("txtToClientId").value=retVal.ClientId.substring(8,16);
			return;
		}
		
		
		function body_onload()
		{
			InitializeMenuArea();
			addhandlers(document.all);			
			var mDpId = window.parent.parent.frames("Header").document.all('lblCDSLDpId').innerText;
			document.all("txtDpId1").value = mDpId;
			document.all("txtDpId2").value = mDpId;
		}
		
		function submitMe()
		{
			var retVal = false;
			var sFromDate = document.all("txtHoldDate").value;
			var sFromClient = document.all("txtFromClientId").value;
			var sToClient = document.all("txtToClientId").value;
			var sGroupId = document.all("txtGroupId").value;
			var sDateInput;
			if(sFromClient!="" && sToClient!="")
			{
				return ValidateClientId(sFromClient,sToClient);
			}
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

			var voptClientsGrouped = document.all("optClientsGrouped");
			if (voptClientsGrouped.checked == false)
			{
			    if (((sFromClient.length != 0) && (sToClient.length == 0)) || ((sFromClient.length == 0) && (sToClient.length != 0)) || (sFromClient.length == 0) && (sToClient.length == 0))
			    {
			        alert("From and To client Id are mandatory, Enter valid Client Id details")
			        return false;
			    }

			}

			if (voptClientsGrouped.checked == true)
			{
			    if (sGroupId.length == 0)
			    {
			        alert("Group Id is Mandatory,Enter valid Group Id")
			        return false;
			    }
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
			
			if(sToClient=="")
				sToClient=sFromClient;
			var isTransORHold="HOLD";
			var sValueCSV=document.all('txtHoldDate').value +","+ document.all('txtHoldDate').value +","+ sFromClient +","+ sToClient+","+isTransORHold;
			if(!GET_DECRIPTION_FOR_CODE('','HOLDINGRECO',sValueCSV,''))
			{
				return false;
			}	
				
			retVal = true;
			return(retVal);		
		}
		
		</script>
</HEAD>
	<body language="javascript" onload="body_onload();">
		<DIV style="Z-INDEX: 1; LEFT: 50px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 5px">
			<form id="FRM_RPT_TRN_TransactionHolding" method="post" target="RptFrame" runat="server">
				<table width="100%">
					<TR>
						<TD><asp:label id="lblTitle" runat="server" BackColor="Transparent" CssClass="pagetitle" Width="264px">Holding Valuation Report</asp:label><INPUT id="hdnSessionUserId" style="WIDTH: 16px; HEIGHT: 20px" type="hidden" size="1" name="Hidden1"
								runat="server">
						</TD>
					</TR>
					<tr>
						<TD><asp:label id="lblMessage" runat="server" CssClass="LabelError" Width="448px"></asp:label></TD>
					</tr>
				</table>
				<TABLE id="Table1" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; WIDTH: 576px; BORDER-BOTTOM: 1px solid; HEIGHT: 115px"
					cellSpacing="0" cellPadding="0" width="576" border="0">
					<TR>
						<TD>Report Type</TD>
						<TD colSpan="2"><INPUT id="optClientsAll" onclick="enableGroupID();" type="radio" CHECKED value="optClientsAll"
								name="optClients" runat="server">&nbsp;All <INPUT id="optClientsGrouped" onclick="enableGroupID();" type="radio" value="optClientsGrouped"
								name="optClients" runat="server">&nbsp;Grouped <INPUT id="optClientsNonGrouped" dataSrc="optClientsNonGrouped" onclick="enableGroupID();"
								type="radio" value="optClientsNonGrouped" name="optClients" runat="server">&nbsp;Non 
							Group</TD>
						<TD colSpan="2">Group &nbsp;ID <INPUT class="inputtext" id="txtGroupId" style="WIDTH: 76px; HEIGHT: 20px" readOnly type="text"
								maxLength="7" size="7" name="txtGroupId" runat="server">&nbsp;<INPUT class="InputButton" id="cmdGroupIdSearch" style="WIDTH: 20px; HEIGHT: 20px" disabled onclick="cmdGroupIdSearch_onclick();" type="button" value="..." name="cmdGroupIdSearch" runat="server"></TD>
						<TD></TD>
					</TR>
					<TR>
						<TD>Holding Date&nbsp;&nbsp;&nbsp;</TD>
						<TD><INPUT class="inputtext" id="txtHoldDate" style="WIDTH: 78px; HEIGHT: 20px" type="text"
								maxLength="10" size="7" value="dd/mm/yyyy" name="txtHoldDate" runat="server"></TD>
						<TD>A/c Type</TD>
						<TD colSpan="2"><SELECT id="lstAcType" style="WIDTH: 193px" name="lstAcType" runat="server">
								<OPTION selected></OPTION>
							</SELECT></TD>
						<TD></TD>
					</TR>
					<TR>
						<TD>From&nbsp;Client&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</TD>
						<TD><INPUT class="InputText" id="txtDpId1" style="WIDTH: 62px; HEIGHT: 20px" readOnly type="text"
								maxLength="8" size="5" name="txtFromClientId" runat="server"><INPUT class="InputText" id="txtFromClientId" style="WIDTH: 62px; HEIGHT: 20px" type="text"
								maxLength="8" size="7" name="txtFromClientId" onchange="addZerosToLeft(this);CopyTo(this.value,'txtToClientId');" runat="server">&nbsp;<INPUT class="InputButton" id="cmdFromSearchClient" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchClient_OnClick('FROM');"
								type="button" value="..." name="Button1">&nbsp;&nbsp;&nbsp;&nbsp;
						</TD>
						<TD>To&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
						</TD>
						<TD colSpan="2"><INPUT class="InputText" id="txtDpId2" style="WIDTH: 62px; HEIGHT: 20px" readOnly type="text"
								maxLength="8" size="6" name="txtFromClientId" runat="server"><INPUT class="InputText" id="txtToClientId" onchange="addZerosToLeft(this)" style="WIDTH: 62px; HEIGHT: 20px"
								type="text" maxLength="8" name="txtToClientId" runat="server">&nbsp;<INPUT class="InputButton" id="cmdToSearchClient" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchClient_OnClick('TO');"
								type="button" value="..." name="Button2"></TD>
						<TD></TD>
					</TR>
					<tr>
						<td>
							PAN
						</td>
						<td>
							<INPUT class="InputText" id="txtPAN" style="WIDTH: 96px; HEIGHT: 20px" type="text" maxLength="10"
								size="10" name="txtPAN" runat="server">
						</td>
						<TD colspan="3"><INPUT id="chkSkipDemat" type="checkbox" name="chkSkipDemat" runat="server">
							&nbsp;Skip Demat</TD>
					</tr>
					<TR>
						<TD><INPUT id=hdnInstruction 
      style="WIDTH: 20px; HEIGHT: 19px" type=hidden maxLength=2 size=1 
      name=hdnRightMargin runat="server" value=ACCTTRAN><INPUT id=hdnCode 
      style="WIDTH: 20px; HEIGHT: 19px" type=hidden maxLength=2 size=1 
      name=hdnRightMargin runat="server" value=HOLDER><INPUT id=hdnCtrlCSV 
      style="WIDTH: 20px; HEIGHT: 19px" type=hidden maxLength=2 size=1 
      name=hdnRightMargin runat="server"></TD>
						<TD></TD>
						<TD>&nbsp;<INPUT id="chkSkipOneTimeCustody" style="DISPLAY: none" type="checkbox" name="chkSkipOneTimeCustody"
								runat="server"></TD>
						<TD colSpan="2">
							<DIV style="DISPLAY: none; WIDTH: 166px; HEIGHT: 15px" ms_positioning="FlowLayout">Skip 
								One Time Custody ISIN</DIV>
						</TD>
						<TD></TD>
					</TR>
					<TR>
						<TD><INPUT id="hdnCharsPerRow" style="WIDTH: 18px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="84" name="hdnCharsPerRow" runat="server"><INPUT id="hdnTopMargin" style="WIDTH: 17px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnTopMargin" runat="server"><INPUT id="hdnLeftMargin" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnLeftMargin" runat="server"><INPUT id="hdnBottomMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnBottomMargin" runat="server"><INPUT id="hdnRightMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnRightMargin" runat="server"></TD>
						<TD style="TEXT-ALIGN: right" colSpan="5"><INPUT id="DisplayType" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="VIEW" name="DisplayType" runat="server"><INPUT id="ExportType" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="PDF" name="ExportType" runat="server"><INPUT id="hdnFormFeed" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="Y" name="hdnFormFeed" runat="server"> <INPUT id="hdnLinesPerPage" style="WIDTH: 26px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="70" name="hdnLinesPerPage" runat="server"> <INPUT id="hdnPrintedStny" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="N" name="hdnPrintedStny" runat="server"><INPUT id="chkTextFile" accessKey="chkTextFile" type="checkbox" CHECKED name="chkTextFile"
								runat="server">
							<DIV style="DISPLAY: inline; WIDTH: 50px; HEIGHT: 15px" ms_positioning="FlowLayout">Text 
								File</DIV>
							<INPUT class="InputButton" id="cmdView" style="WIDTH: 75px; HEIGHT: 20px" accessKey="V"
								onclick="return submitMe();" type="submit" value="View Report" name="cmdView" runat="server">&nbsp;<INPUT class="inputButton" id="cmdConfig" style="WIDTH: 80px; HEIGHT: 20px" accessKey="F"
								onclick="configOnclick()" type="button" value="Configure" name="cmdConfig"> <INPUT class="InputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="C"
								onclick="cmdClear_onClick()" type="button" value="Clear" name="cmdClear"></TD>
					</TR>
				</TABLE>
				&nbsp;</form>
		</DIV>
		<IFRAME style="DISPLAY: none; HEIGHT: 10px" name="RptFrame"></IFRAME>
	</body>
</HTML>
