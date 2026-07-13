<%@ Page language="c#" Codebehind="FRM_RPT_CLI_WelcomeLetter.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.Reports.FRM_RPT_CLI_WelcomeLetter" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>FRM_RPT_CLI_WelcomeLetter</title>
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
		function cmdSearchBranch_onclick()
		{
		var oArg = null;
		var retVal = window.showModalDialog("../FrameBranchHelpList.htm",oArg);			
		if (retVal != null)
			{				
				document.all("txtBranch").value =retVal.BranchCode;
			}
		}

		function cmdClear_onClick()
		{
			document.all("txtFromClientId").value="";
			document.all("txtFromDate").value="dd/mm/yyyy";
			document.all("txtToClientId").value="";
			document.all("txtToDate").value="dd/mm/yyyy";
			document.all("txtDispatchDateFrom").value="dd/mm/yyyy";
			document.all("txtDispatchDateTo").value="dd/mm/yyyy";
			document.all("txtDispatchSrNoFrom").value="";
			document.all("txtDispatchSrNoTo").value="";
			document.all("txtBranch").value="";
			document.all("chkPrintCoveringLetter").checked=true;
			document.all("chkDISSlipDetails").checked=false;
			document.all("optModify").checked=true;
			document.all("optEnvFormat2").checked=false;
			document.all("optEnvelope").checked=true;
			EnableDisable();
		}
		function configOnclick()
		{
		
			var oArgType= new Object();	
			oArgType.ExportType=document.all("ExportType").value;
				var oReturnValue= window.showModalDialog("../../nsdl/RPT_ExportType.aspx",oArgType,"dialogWidth:400px;dialogHeight:300px");
				document.all("ExportType").value= oReturnValue.ExportType;
				document.all("DisplayType").value= oReturnValue.Download;
		
		/*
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
				
				oArg.colPerLineMin = 90; 
				oArg.linesPerPageMin = 70 ;				
				///oArg.printedStationaryMax = 'N' ;
				oArg.topMarginMin  = 0;
				oArg.leftMarginMin = 0;							
				var oRetValue = window.showModalDialog("../../core/POP_RPT_Config.aspx",oArg,"dialogWidth:400px;dialogHeight:300px");
				SetReportConfig(oRetValue); 
				document.all("DisplayType").value=oRetValue.DisplayType;
				*/
		}
 		function submitMe()
			{
				var retVal = false;
				var sFromDate = document.all("txtFromDate").value;
				var sToDate = document.all("txtToDate").value;
				var IsDatePresent = ((sFromDate != "dd/mm/yyyy") || (sToDate != "dd/mm/yyyy"))
				
				if(sFromDate == "dd/mm/yyyy") 
				{
					//alert("Enter From Date")
					retVal=false;
				}
				if(sToDate == "dd/mm/yyyy") 
				{
					//alert("Enter To Date")
					retVal= false;
				}
				
				retVal = isDate(sFromDate,"dd/MM/yyyy") 
					&& isDate(sToDate,"dd/MM/yyyy");
					
				if(!retVal && IsDatePresent) 
				{
					alert("Enter valid date range")
				}
				if(retVal) 
				{
				var retValCompare = compareDates(sFromDate,sToDate);
					if(!retValCompare)
					{
					alert("Error, From Date is greater than To Date.");
					return(retValCompare);
					}
				}
				if (!IsDatePresent )
				{
					if (document.all("txtFromClientId").value == "" && document.all("txtToClientId").value=="") 
					{
						alert("Enter Client or Date Range");		
						retVal = false;
					}
					else
					{
						retVal = true;
					}
				}
				//alert(retVal);
				return(retVal);
				

			}
			
	function addhandlers(f)
	{
      for(var i = 0; i < f.length; i++){
         var e = f[i];      
         
        // Dates        
               if (e.name == "txtFromDate" ||  
				e.name == "txtToDate" ||
				e.name == "txtDispatchDateFrom" ||
				e.name == "txtDispatchDateTo") 
			{        
				//old event e.onkeypress = new Function ("eventHandler('DATE')") ;		
				e.onkeydown = new Function("date_onkeydown();");								
			}        
			///else if (e.name == "txtBranch")
			//{        
			//	e.onkeypress = new Function ("eventHandler('STRING1')") ;	
			//}    
		 else if (e.name == "txtFromClientId" ||
				e.name == "txtToClientId" ||
				e.name == "txtDispatchSrNoFrom" ||
				e.name == "txtDispatchSrNoTo"
				|| e.name == "txtBranch")
			{        
				e.onkeypress = new Function ("eventHandler('NUMBER')") ;	
			}    
		}  
		 return true ;
	}
	function optInland_OnChange()
	{
		document.getElementById("chkPrintCoveringLetter").checked = false;
		document.getElementById("chkPrintCoveringLetter").disabled = true;
		document.getElementById("chkDISSlipDetails").checked = false;
		document.getElementById("chkDISSlipDetails").disabled = true;
		document.getElementById("chkPrintClientMaster").checked = true;
		document.getElementById("chkPrintClientMaster").disabled = true;
	}
	function optEnvelope_OnChange()
	{
		document.getElementById("chkPrintClientMaster").disabled = false;
		document.getElementById("chkPrintCoveringLetter").disabled = false;
		if(document.getElementById("optWELCOME").checked)
		{
			document.getElementById("chkDISSlipDetails").disabled = false;
		}
		else
		{
			document.getElementById("chkDISSlipDetails").disabled = true;
		}
		if (document.getElementById("optWELCOME").checked)
		{
			document.getElementById("datefrom").innerHTML="Opening Date From";
		}
		else if (document.getElementById("optModify").checked)
		{
			document.getElementById("datefrom").innerHTML="Modification Date From";
		}
		else if(document.getElementById("optClosed").checked)
		{
			document.getElementById("datefrom").innerHTML="Closure Date From";
		}
            if (document.getElementById("optModify").checked) {
                if (document.all("hdndp_id").value == "IN300214") {


                    //document.all("trisnsdlmodificationexclude").sty = true;
                    document.getElementById("trisnsdlmodificationexclude").style.display = 'inline';

                }

                else {
                    document.getElementById("trisnsdlmodificationexclude").style.display = 'none';
                    document.getElementById("chkExcludedpmmodification").checked = false;
                }

            }
            else {

                document.getElementById("trisnsdlmodificationexclude").style.display = 'none';
                document.getElementById("chkExcludedpmmodification").checked = false;
            }
	}
	
	function optEnvFormat2_OnChange()
	{
		document.getElementById("chkPrintClientMaster").disabled = false;
		document.getElementById("chkPrintCoveringLetter").disabled = false;
		if(document.getElementById("optWELCOME").checked)
		{
			document.getElementById("chkDISSlipDetails").checked=true;
			document.getElementById("chkDISSlipDetails").disabled = true;
			//document.getElementById("chkDISSlipDetails").disabled = true;
		}
		else
		{
			document.getElementById("chkDISSlipDetails").checked=false;
			document.getElementById("chkDISSlipDetails").disabled = true;
		}
	}
	
	function EnableDisable()
	{
		if(document.getElementById("optEnvelope").checked)
		{

			if(document.getElementById("optWELCOME").checked)
			{
				document.getElementById("chkDISSlipDetails").disabled = false;
			}
			else 
			{

				document.getElementById("chkDISSlipDetails").disabled = true;
			}
		}
		else
		{
			document.getElementById("chkDISSlipDetails").disabled = true;
		}
		
		EnableDisableOptions();
		optEnvelope_OnChange();
		/*if(document.getElementById("optEnvelope").checked)
		{
		
			if(document.getElementById("optWELCOME").checked)
			{
		
				document.getElementById("chkDISSlipDetails").disabled = false;
			}
			else 
			{
				document.getElementById("optEnvFormat2").disabled=true;
				document.getElementById("chkDISSlipDetails").disabled = true;
			}
		}
		else if (document.getElementById("optInland").checked)
		{
			document.getElementById("optEnvFormat2").disabled=true;
			document.getElementById("chkDISSlipDetails").disabled = true;
		}
		else
		{
			
			if(document.getElementById("optWELCOME").checked)
			{
			
				document.getElementById("chkDISSlipDetails").checked = true;
				document.getElementById("chkDISSlipDetails").readOnly = true;
				
			}
			else 
			{
				document.getElementById("chkDISSlipDetails").disabled = true;
				document.getElementById("optEnvFormat2").checked=false;
				document.getElementById("optEnvelope").checked=false;
				document.getElementById("optEnvFormat2").disabled=true;

			}
		}*/
	}
	function EnableDisableOptions()
	{
		if(document.getElementById("optWELCOME").checked)
		{
			document.getElementById("optEnvFormat2").disabled=false;
			//document.getElementById("optEnvelope").checked=false;
		}
		else
		{
			document.getElementById("optEnvFormat2").checked=false;
			document.getElementById("optEnvFormat2").disabled=true;
			document.getElementById("optEnvelope").checked=true;
		}
		if(document.getElementById("optWELCOME").checked || document.getElementById("optClosed").checked)
		{
			document.getElementById("OptOldNewValue").disabled=true;
			document.getElementById("optCML").checked=true;
		}
		else
		{
			document.getElementById("OptOldNewValue").disabled=false;
			document.getElementById("optCML").checked=true;
		}
		
	}
	
		</script>
	</HEAD>
	<body onload="addhandlers(document.all);optEnvelope_OnChange();EnableDisableOptions();">
		<form id="FRM_RPT_CLI_WelcomeLetter" method="post" target="RptFrame" runat="server">
			<TABLE id="Table1" cellSpacing="0" cellPadding="0" width="100%" border="0">
				<TR>
					<TD><asp:label id="lblTitle" runat="server" CssClass="pagetitle" Width="264px">Client Account Letters</asp:label></TD>
				</TR>
				<TR>
					<TD><asp:label id="lblMessage" runat="server" CssClass="LabelError" Width="131px"></asp:label><INPUT id="hdnSessionUserId" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="hdnSessionUserId"
							runat="server"></TD>
				</TR>
			</TABLE>
			<TABLE id="Table2" style="BORDER-BOTTOM: 1px solid; BORDER-LEFT: 1px solid; WIDTH: 592px; HEIGHT: 251px; BORDER-TOP: 1px solid; BORDER-RIGHT: 1px solid; LEFT: 8px"
				cellSpacing="0" cellPadding="1" width="592" border="0">
				<TR>
					<TD style="WIDTH: 136px">Letter&nbsp;Type</TD>
					<TD colSpan="3"><INPUT id="optWELCOME" onclick="EnableDisable();" type="radio" value="optLetter" name="optType"
							runat="server"> Welcome Letter<INPUT id="optModify" onclick="EnableDisable();" type="radio" CHECKED value="optReport"
							name="optType" runat="server">&nbsp;Modification Letter&nbsp;<INPUT id="optClosed" onclick="EnableDisable();" type="radio" value="optClosed" name="optType"
							runat="server">Closure Letter</TD>
				</TR>
                <tr id="trisnsdlmodificationexclude">
                    <td style="width: 142px">Include DPM Modification</td>
                    <td colspan="3">
                        <input id="chkExcludedpmmodification" type="checkbox" runat="server" width="168px">
                    </td>
                </tr>
				<TR>
					<TD style="WIDTH: 136px">Letter SubType</TD>
					<TD colSpan="3"><INPUT id="optEnvelope" onclick="optEnvelope_OnChange();" type="radio" value="optEnvelope"
							name="optFormat" runat="server">&nbsp;Envelope(Format 
						1)&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<INPUT id="optEnvFormat2" onclick="optEnvFormat2_OnChange();" type="radio" value="optEnvFormat2"
							name="optFormat" runat="server" CHECKED>Envelope(Format 2)&nbsp;&nbsp;<INPUT id="optInland" onclick="optInland_OnChange();" type="radio" value="optInland" name="optFormat"
							runat="server">&nbsp;Inland Letter</TD>
				</TR>
				<TR>
					<TD style="WIDTH: 136px">Letter Content</TD>
					<TD colSpan="3"><INPUT id="optCML" onclick="optEnvelope_OnChange();" type="radio" CHECKED value="optCML"
							name="optContent" runat="server">&nbsp;Client Master List&nbsp; <INPUT id="OptOldNewValue" onclick="optEnvelope_OnChange();" type="radio" value="optOldNewValue"
							name="optContent" runat="server" style="DISPLAY:none"><p style="DISPLAY:none">&nbsp;Old 
							&amp; New Value Details</p>
					</TD>
				</TR>
				<TR>
					<TD style="WIDTH: 136px">Branch</TD>
					<TD><INPUT class="InputText" id="txtBranch" style="WIDTH: 80px; HEIGHT: 20px" maxLength="6"
							size="8" name="txtBranch" runat="server">&nbsp;<INPUT class="inputbutton" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchBranch_onclick();"
							type="button" value="..." id="cmdSearchBranch"></TD>
					<TD></TD>
					<TD></TD>
				</TR>
				<TR>
					<TD style="WIDTH: 136px">Client ID From
					</TD>
					<TD><INPUT class="InputText" id="txtFromClientId" style="WIDTH: 104px; HEIGHT: 20px" maxLength="8"
							onchange="CopyTo(this.value,'txtToClientId');" size="12" name="txtFromDate" runat="server"></TD>
					<TD>To</TD>
					<TD><INPUT class="InputText" id="txtToClientId" style="WIDTH: 104px; HEIGHT: 20px" maxLength="8"
							size="12" name="txtFromDate" runat="server"></TD>
				</TR>
				<TR>
					<TD style="WIDTH: 136px">
						<label id="datefrom">Date From</label>
					</TD>
					<TD><INPUT class="InputText" id="txtFromDate" style="WIDTH: 104px; HEIGHT: 20px" maxLength="10"
							size="12" value="dd/mm/yyyy" name="txtFromDate" runat="server"></TD>
					<TD>To</TD>
					<TD><INPUT class="InputText" id="txtToDate" style="WIDTH: 104px; HEIGHT: 20px" maxLength="10"
							size="12" value="dd/mm/yyyy" name="txtToDate" runat="server"></TD>
				</TR>
				<TR>
					<TD style="WIDTH: 136px">Dispatch Date From</TD>
					<TD><INPUT class="InputText" id="txtDispatchDateFrom" style="WIDTH: 104px; HEIGHT: 20px" maxLength="10"
							size="12" value="dd/mm/yyyy" name="txtDispatchDateFrom" runat="server"></TD>
					<TD>To</TD>
					<TD><INPUT class="InputText" id="txtDispatchDateTo" style="WIDTH: 104px; HEIGHT: 20px" maxLength="10"
							size="12" value="dd/mm/yyyy" name="txtDispatchDateTo" runat="server"></TD>
				</TR>
				<TR>
					<TD style="WIDTH: 136px">Dispatch Sr No From&nbsp;</TD>
					<TD><INPUT class="InputText" id="txtDispatchSrNoFrom" style="WIDTH: 104px; HEIGHT: 20px" maxLength="10"
							onchange="CopyTo(this.value,'txtDispatchSrNoTo');" size="12" name="txtFromDate" runat="server"></TD>
					<TD></TD>
					<TD><INPUT class="InputText" id="txtDispatchSrNoTo" style="WIDTH: 104px; HEIGHT: 20px" maxLength="10"
							size="12" name="txtFromDate" runat="server"></TD>
				</TR>
				<TR>
					<TD style="WIDTH: 136px; HEIGHT: 22px"><asp:checkbox id="chkPrintCoveringLetter" runat="server" Width="168px" Checked="True" Text="Print Covering Letter"></asp:checkbox></TD>
					<TD style="HEIGHT: 22px" colSpan="3">&nbsp;
						<asp:checkbox id="chkPrintClientMaster" runat="server" Width="168px" Text="Print Client Master"
							Checked="True"></asp:checkbox><INPUT id="chkDISSlipDetails" type="checkbox" value="" name="chkDISSlipDetails" runat="server">&nbsp;Print 
						DIS Slip details</TD>
				</TR>
				<TR>
					<TD style="WIDTH: 136px; HEIGHT: 22px"><asp:checkbox id="chkPrintBounceMali" runat="server" Width="168px" Text="Print Bounced Mail Report"></asp:checkbox></TD>
					<TD style="HEIGHT: 22px" colSpan="3">&nbsp;
						<asp:checkbox id="chkExcludeEstClients" runat="server" Width="198px" Text="Exclude Estatement Clients"></asp:checkbox></TD>
				</TR>
				<TR>
					<TD align="right" colSpan="4"><INPUT id="hdnPrintedStny" style="WIDTH: 22px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="Y" name="hdnPrintedStny" runat="server"> <INPUT id="hdnLinesPerPage" style="WIDTH: 27px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="70" name="hdnLinesPerPage" runat="server"> <INPUT id="hdnCharsPerRow" style="WIDTH: 25px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="85" name="hdnCharsPerRow" runat="server"> <INPUT id="hdnLeftMargin" style="WIDTH: 21px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="0" name="hdnLeftMargin" runat="server"> <INPUT id="hdnTopMargin" style="WIDTH: 23px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="0" name="hdnTopMargin" runat="server"> <INPUT id="hdnFormFeed" style="WIDTH: 14px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
							value="Y" name="hdnFormFeed" runat="server" DESIGNTIMEDRAGDROP="98"> <INPUT id="hdnRightMargin" style="WIDTH: 12px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="0" name="hdnRightMargin" runat="server"> <INPUT id="hdnBottomMargin" style="WIDTH: 14px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="0" name="hdnBottomMargin" runat="server"> <INPUT id="ExportType" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
							value="PDF" name="ExportType" runat="server"><INPUT id="DisplayType" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
							value="VIEW" name="DisplayType" runat="server">
                        <input id="hdndp_id" style="width: 14px; height: 19px" type="hidden" maxlength="2"
                        size="1" value="0" name="hdndp_id" runat="server">
						<asp:checkbox id="chkTextFile" runat="server" Width="68px" Text="Text File" Enabled="False"></asp:checkbox><asp:button id="cmdLetter" accessKey="V" runat="server" CssClass="inputbutton" Width="80px"
							Text="View Report" Height="20px"></asp:button><asp:button id="cmdView" accessKey="V" runat="server" CssClass="inputbutton" Width="80px" Text="View Report"
							Height="20px" Visible="False"></asp:button><INPUT class="InputButton" id="Config" style="WIDTH: 80px; HEIGHT: 20px" accessKey="F"
							onclick="configOnclick()" type="button" value="Configure" name="cmdConfig"> <INPUT class="InputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="C"
							onclick="cmdClear_onClick()" type="button" value="Clear" name="cmdClear"></TD>
				</TR>
			</TABLE>
		</form>
	</body>
</HTML>
