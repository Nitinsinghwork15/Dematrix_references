<%@ Page language="c#" Codebehind="FRM_RPT_Dormant_Client.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.Reports.FRM_RPT_Dormant_Client" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
  <HEAD>
		<title>FRM_RPT_INS_PendingFax</title>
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
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<script language="javascript">
		function cmdClear_onclick()
		{
			//txtBranch
			//txtFromClientId
			//txtToClientId
			//txtFromDate
			//txtToDate
			//lstHoldingStat
			document.all("txtBranch").value = "";
			document.all("txtFromClientId").value = "";
			document.all("txtToClientId").value = "";
			document.all("txtFromDate").value = "dd/mm/yyyy";
			document.all("txtToDate").value = "dd/mm/yyyy";
			document.all("lstHoldingStat").selectedIndex = 0 ;
			return ;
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
				oArg.colPerLineMax = 90; 
				oArg.linesPerPageMax = 75;				
				oArg.topMarginMax  = 15;			
				
				oArg.leftMarginMax = 15;													
				oArg.bottomMarginMax = 11 ;
				oArg.RightMarginMax = 15;
			
			 //min value 
				oArg.colPerLineMin = 80; 
				oArg.linesPerPageMin = 75;				
				oArg.topMarginMin  = 0;					 
			     //new 
				oArg.leftMarginMin = 0;													
				oArg.bottomMarginMin= 0 ;
				oArg.RightMarginMin = 0;	
							
				var oRetValue = window.showModalDialog("../../core/POP_RPT_Config.aspx",oArg,"dialogWidth:400px;dialogHeight:300px");		  								
				SetReportConfig(oRetValue);	
				document.all("DisplayType").value=oRetValue.DisplayType ;
			}
			else
			{
				oArgType.ExportType=document.all("ExportType").value;
				var oReturnValue= window.showModalDialog("../../nsdl/RPT_ExportType.aspx",oArgType,"dialogWidth:400px;dialogHeight:300px");
				SetReportConfig(oRetValue);
				//SetReportConfig(oReturnValue);
				//SetReportTypeConfig(oReturnValue);
				document.all("ExportType").value= oReturnValue.ExportType;
				document.all("DisplayType").value= oReturnValue.Download;
				//document.all("ExportType").value = "EXCEL";
				//alert(document.all("ExportType").value);	
			}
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
        function body_onload()
		{
		var CdslDpId = window.parent.parent.frames("Header").document.all('lblCDSLDpId').innerText;
		document.all("txtDpId1").value = CdslDpId;
		document.all("txtDpId1").value = CdslDpId;
		var businessDate = window.parent.parent.frames("Header").document.all('lblcdslBusinessDate').innerText;
			if(document.all("txtFromDate").value == "dd/mm/yyyy")
			{
				document.all("txtFromDate").value =  businessDate;
				document.all("txtToDate").value= businessDate;
			}
		}
		
 		function submitMe()
			{
			 
				var retVal = false;
				var sFromDate = document.all("txtFromDate").value;
				var sToDate = document.all("txtToDate").value;
				var smsg = ""
				if(document.all("txtFromClientId").value > document.all("txtToClientId").value)
				{
					smsg = smsg + "Please enter valid Client Id\n" ;
					retVal=false;
				}
					
				if(sFromDate == "dd/mm/yyyy") 
				{
					smsg = smsg + "Enter From Date\n" ;
					retVal=false;
					
				}
				if(sFromDate == "dd/mm/yyyy") 
				{
					smsg = smsg + "Enter To Date\n" ;
					retVal=false;
				}
				
				retVal = isDate(sFromDate,"dd/MM/yyyy") 
					&& isDate(sToDate,"dd/MM/yyyy") ;
					
				if(!retVal) 
				{
					smsg = smsg + "Enter valid date range\n" ;
					retVal=false;
				}
				if(retVal) 
				{
				var retValCompare = compareDates(sFromDate,sToDate);
				
					if(!retValCompare)
					{ 
					smsg = smsg + "Error, From Date is greater than To Date.\n";
					//return(retValCompare);
					}
				}
				if (smsg == "" )
					return(true);
				else
				{
					alert(smsg);
					return(false);
				}
			}

	function addhandlers(f)
	{
	//var  DpId = window.parent.frames("Header").document.all('lblCDSLDpId').innerText;
	//document.all("txtDpId1").value=DpId;
	//document.all("txtDpId2").value=DpId;
      for(var i = 0; i < f.length; i++){
         var e = f[i];      
         
        // Dates        
               if (e.name == "txtFromDate" ||  
				e.name == "txtToDate") 
			{        
				//old event e.onkeypress = new Function ("eventHandler('DATE')") ;		
				e.onkeydown = new Function("date_onkeydown();");								
			}        
			else if (e.name == "txtBranch")
			{        
				e.onkeypress = new Function ("eventHandler('STRING1')") ;	
			}    
		 else if (e.name == "txtFromClientId" ||
				e.name == "txtToClientId")
			{        
				e.onkeypress = new Function ("eventHandler('NUMBER')") ;	
			}    
		}  
		 return true ;
	}
	
		</script>
</HEAD>
	<body onload="addhandlers(document.all);body_onload();">
		<form id="Form1" method="post" runat="server">
			&nbsp;
			<table>
				<tr>
					<td>
						<asp:label id="lblTitle" runat="server" CssClass="pagetitle" Width="331px">Dormant Clients</asp:label>&nbsp;</td>
				</tr>
				<tr>
					<td>
						<asp:label id="lblMessage" runat="server" CssClass="LabelError" Width="131px"></asp:label></td>
				</tr>
			</table>
			<table id="TABLE1" runat="server" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; BORDER-BOTTOM: 1px solid"
				cellPadding="1">
				<tr>
					<td>Branch&nbsp;</td>
					<td colSpan="3">
						<INPUT class="inputtext" id="txtBranch" style="WIDTH: 74px; HEIGHT: 20px" type="text" maxLength="6"
							size="7" name="txtBranch" runat="server">&nbsp; <INPUT class="inputbutton" id="cmdSearchBranch" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchBranch_onclick()"
							type="button" value="..." name="cmdSearchLocations" runat="server">&nbsp;
						<asp:textbox id="txtBranchName" tabIndex="-1" runat="server" Width="263px" CssClass="inputtext"
							Height="20px" ReadOnly="True" MaxLength="2"></asp:textbox></td>
				</tr>
				<tr>
					<td>Client Id</td>
					<td>
						<INPUT class="InputText" id="txtDpId1" style="WIDTH: 68px; HEIGHT: 20px" readOnly type="text"
							maxLength="8" size="6" name="txtFromDate" runat="server"> <INPUT class="InputText" id="txtFromClientId" onchange="addZerosToLeft(this);CopyTo(this.value,'txtToClientId');"
							style="WIDTH: 69px; HEIGHT: 20px" type="text" maxLength="8" size="6" name="txtFromDate" runat="server">
					</td>
					<td>To</td>
					<td>
						<INPUT class="InputText" id="txtDpId2" style="WIDTH: 68px; HEIGHT: 20px" readOnly type="text"
							maxLength="8" size="6" name="txtFromDate" runat="server"> <INPUT class="InputText" id="txtToClientId" style="WIDTH: 69px; HEIGHT: 20px" type="text"
							maxLength="8" size="6" name="txtFromDate" runat="server">
					</td>
				</tr>
				<tr>
					<td>Date</td>
					<td>
						<INPUT class="InputText" id="txtFromDate" style="WIDTH: 80px; HEIGHT: 20px" type="text"
							maxLength="10" size="8" value="dd/mm/yyyy" name="txtFromDate" runat="server">
						<DIV style="DISPLAY: inline; WIDTH: 3px; COLOR: red; HEIGHT: 15px" ms_positioning="FlowLayout">*</DIV>
					</td>
					<td>To</td>
					<td>
						<INPUT class="InputText" id="txtToDate" style="WIDTH: 81px; HEIGHT: 20px" type="text" maxLength="10"
							size="8" value="dd/mm/yyyy" name="txtToDate" runat="server">
						<DIV style="DISPLAY: inline; WIDTH: 3px; COLOR: red; HEIGHT: 15px" ms_positioning="FlowLayout">*</DIV>
					</td>
				</tr>
				<TR>
					<TD>Holding</TD>
					<TD colSpan="3">
						<asp:DropDownList id="lstHoldingStat" runat="server" Width="132px">
							<asp:ListItem Value="WH">With Holding</asp:ListItem>
							<asp:ListItem Value="WOH">With out Holding</asp:ListItem>
							<asp:ListItem Value="BTH">Both</asp:ListItem>
						</asp:DropDownList>
						<INPUT id="hdnSessionUserId" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="hdnSessionUserId"
							runat="server"></TD>
				</TR>
				<TR>
					<TD align="right" colSpan="4">
						<INPUT id="hdnRightMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="0" name="hdnRightMargin" runat="server"> <INPUT id="hdnBottomMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="0" name="hdnBottomMargin" runat="server"> <INPUT id="hdnFormFeed" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
							value="Y" name="hdnFormFeed" runat="server"> <INPUT id="hdnLeftMargin" style="WIDTH: 17px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="2" name="hdnLeftMargin" runat="server"> <INPUT id="hdnLinesPerPage" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="70" name="hdnLinesPerPage" runat="server"> <INPUT id="hdnPrintedStny" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="Y" name="hdnPrintedStny" runat="server"> <INPUT id="hdnCharsPerRow" style="WIDTH: 22px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="80" name="hdnCharsPerRow" runat="server"> <INPUT id="hdnTopMargin" style="WIDTH: 14px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="2" name="hdnTopMargin" runat="server">
							<INPUT id="DisplayType" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
							value="VIEW" name="DisplayType" runat="server">
							<INPUT id="ExportType" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
							value="PDF" name="ExportType" runat="server">
						<asp:checkbox id="chkTextFile" runat="server" Width="68px" Checked="True" Text="Text File"></asp:checkbox>
						<asp:button id="cmdView" runat="server" CssClass="inputbutton" Text="View Report" Height="20px"
							accessKey="V" Width="90px"></asp:button>
						<INPUT class="inputButton" id="cmdConfig" style="WIDTH: 90px; HEIGHT: 20px" accessKey="F"
							onclick="configOnclick()" type="button" value="Configure" name="cmdConfig"> <INPUT class="inputButton" onclick="cmdClear_onclick()" id="cmdClear" style="WIDTH: 90px; HEIGHT: 20px"
							accessKey="C" type="button" value="Clear" name="cmdClear"></TD>
				</TR>
			</table>
		</form>
	</body>
</HTML>
