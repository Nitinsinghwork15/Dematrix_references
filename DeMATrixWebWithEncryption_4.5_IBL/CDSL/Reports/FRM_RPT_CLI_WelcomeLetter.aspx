<%@ Page language="c#" Codebehind="FRM_RPT_CLI_WelcomeLetter.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.Reports.FRM_RPT_CLI_WelcomeLetter" %>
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
		
		
		function cmdSearchClient_OnClick(Dest)
		{ 
			var retVal; 
			retVal = window.showModalDialog("../FrameBOClientHelpList.htm"); 
			if (retVal != null && Dest == "FROM")
				document.all("txtFromClientId").value=retVal.ClientId.substring(8,16);
			else if (retVal != null && Dest == "TO")
				document.all("txtToClientId").value=retVal.ClientId.substring(8,16);
			return;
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
		}
		function configOnclick()
		{
			var oArg = new Object();		 				
				oArg.topMargin = document.all("hdnTopMargin").value 
				oArg.leftMargin = document.all("hdnLeftMargin").value  
				oArg.colPerLine = document.all("hdnCharsPerRow").value 
				oArg.linesPerPage  = document.all("hdnLinesPerPage").value  
				oArg.DisplayType= document.all("DisplayType").value;
				if (document.all("hdnPrintedStny").checked)
					oArg.printedStationary   =  "Y";
				else 
					oArg.printedStationary   =  "N";
				///oArg.printedStationaryMax = 'N' ;
				oArg.topMarginMax  = 2;
				oArg.leftMarginMax = 2;			
				
				oArg.colPerLineMin = 85; 
				oArg.linesPerPageMin = 70 ;				
				///oArg.printedStationaryMax = 'N' ;
				oArg.topMarginMin  = 2;
				oArg.leftMarginMin = 2;							
							  								
				var oRetValue = window.showModalDialog("../../core/POP_RPT_Config.aspx",oArg,"dialogWidth:400px;dialogHeight:300px");
				if(oRetValue == null)
				{							
					return ;
				}
				else 
				{					
				 	document.all("hdnTopMargin").value = oRetValue.topMargin ;
					document.all("hdnLeftMargin").value = oRetValue.leftMargin;
					document.all("hdnCharsPerRow").value = oRetValue.colPerLine;
					document.all("hdnLinesPerPage").value = oRetValue.linesPerPage;
					document.all("hdnPrintedStny").value = oRetValue.printedStationary;
					document.all("DisplayType").value=oRetValue.DisplayType;
					return ;
				}
		}
 		function submitMe()
			{
				var retVal = false;
				var sError="";
				var sFromDate = document.all("txtFromDate").value;
				var sToDate = document.all("txtToDate").value;
				
				var sFromDispDate = document.all("txtDispatchDateFrom").value;
				var sToDispDate = document.all("txtDispatchDateTo").value;
				
				var IsDatePresent = ((sFromDate != "dd/mm/yyyy") || (sToDate != "dd/mm/yyyy"))
				
				/*if(sFromDate == "dd/mm/yyyy") 
				{
					retVal=false;
				}
				if(sToDate == "dd/mm/yyyy") 
				{
					retVal= false;
				}*/
				
				retVal = (isDate(sFromDate,"dd/MM/yyyy") && isDate(sToDate,"dd/MM/yyyy"))
				
				if(!retVal && IsDatePresent)
				{
					//alert("Enter valid date range.");
					sError+="Enter valid date range.\n"
					//return false;
				}
				if(retVal) 
				{
				var retValCompare = compareDates(sFromDate,sToDate);
					if(!retValCompare)
					{
					//alert("Error, From Date is greater than To Date.");
					sError+="Error, From Date is greater than To Date.\n";
					//return(retValCompare);
					}
					
				}
				
				if (!IsDatePresent )
				{
					if (document.all("txtFromClientId").value == "" && document.all("txtToClientId").value=="") 
					{
						sError+="Enter client or date Range.\n";	
					}
					
				}
				if (document.all("txtFromClientId").value != "" && document.all("txtToClientId").value!="") 
					{
						if (document.all("txtFromClientId").value > document.all("txtToClientId").value )
						{
							sError+="Error, From Client is greater than To Client.\n";
							
						}
						
					}
					
				if (document.all("txtFromClientId").value == "" && document.all("txtToClientId").value!=""
					|| document.all("txtFromClientId").value != "" && document.all("txtToClientId").value =="")
					{
						sError+="Enter Valid Client Range.\n";		
					}
				
				
				if( sFromDispDate != "dd/mm/yyyy" && sToDispDate != "dd/mm/yyyy" )
				{
					var retValCompare = compareDates(sFromDispDate,sToDispDate);
					if(!retValCompare)
					{
						sError += "From dispatch date should be less than To dispatch date.\n"
					}
				}	
				if((sFromDispDate != "dd/mm/yyyy" && sToDispDate == "dd/mm/yyyy")||
				   (sFromDispDate == "dd/mm/yyyy" && sToDispDate != "dd/mm/yyyy"))
				{
					sError+="Enter valid dispatch date range.\n";
				}
			 
				if (document.all("txtDispatchSrNoFrom").value != "" && document.all("txtDispatchSrNoTo").value!="")
					{
						if (document.all("txtDispatchSrNoFrom").value*1 >  document.all("txtDispatchSrNoTo").value*1)
						{
							sError+="Error, From Dispatch Sr No. is greater than To Dispatch Sr No.\n";
						}
					}
					
				if (document.all("txtDispatchSrNoFrom").value == "" && document.all("txtDispatchSrNoTo").value!=""
					|| document.all("txtDispatchSrNoFrom").value != "" && document.all("txtDispatchSrNoTo").value =="")
					{
						sError+="Enter Valid Dispatch Sr No. Range.\n";
					}
					
				
				if(sError=="")
				{
					return true;
				}
				else
				{
					alert(sError);
					return false;
				}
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
			   
		 else if (e.name == "txtFromClientId" ||
				e.name == "txtToClientId" ||
				e.name == "txtDispatchSrNoFrom" ||
				e.name == "txtDispatchSrNoTo" || 
				e.name == "txtBranch")
			{        
				e.onkeypress = new Function ("eventHandler('NUMBER')") ;	
			}    
		}  
		 return true ;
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
		
		function optInland_OnChange()
		{
			document.getElementById("chkPrintCoveringLetter").checked = false;
			//document.getElementById("chkPrintCoveringLetter").disabled = true;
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
		
		}
		function optEnvFormat2_OnChange()
		{
			document.getElementById("chkPrintClientMaster").disabled = false;
			if(document.getElementById("optWELCOME").checked)
			{
				document.getElementById("chkDISSlipDetails").checked=true;
				document.getElementById("chkDISSlipDetails").Readonly = true;
				//document.getElementById("chkDISSlipDetails").disabled = true;
			}
			else
			{
				document.getElementById("chkDISSlipDetails").checked=false;
				document.getElementById("chkDISSlipDetails").disabled = true;
			}
			if(document.getElementById("optWELCOME").checked || document.getElementById("optClosed").checked)
			{
				document.getElementById("chkPrintCoveringLetter").checked = true;
			}
			else
			{
				document.getElementById("chkPrintCoveringLetter").checked = false;
			}
		}
		function optModify_OnChange()
		{
			
			document.getElementById("optEnvelope").checked=true;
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
		}
	
		</script>
	</HEAD>
	<body onload="addhandlers(document.all);optEnvelope_OnChange();EnableDisable()">
		<form id="FRM_RPT_CLI_WelcomeLetter" method="post" target="RptFrame" runat="server">
			<TABLE id="Table2" style="BORDER-BOTTOM: black 1px ridge; BORDER-LEFT: black 1px ridge; WIDTH: 576px; HEIGHT: 224px; BORDER-TOP: black 1px ridge; BORDER-RIGHT: black 1px ridge; LEFT: 8px"
				cellSpacing="0" cellPadding="0" width="576" border="0">
				<TR>
					<TD colSpan="4"><asp:label id="lblTitle" runat="server" CssClass="pagetitle" Width="264px">Client Account Letters</asp:label></TD>
				</TR>
				<TR>
					<TD colSpan="4"><asp:label id="lblMessage" runat="server" CssClass="LabelError" Width="131px"></asp:label><INPUT id="hdnSessionUserId" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="hdnSessionUserId"
							runat="server"></TD>
				</TR>
				<TR>
					<TD>Letter&nbsp;Type</TD>
					<TD colSpan="3"><INPUT id="optWELCOME" onclick="EnableDisable();" type="radio" CHECKED value="optLetter"
							name="optType" runat="server">Welcome 
						Letter&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<INPUT id="optModify" onclick="EnableDisable();optModify_OnChange();" type="radio" value="optReport"
							name="optType" runat="server">&nbsp;Modification Letter&nbsp;<INPUT id="optClosed" onclick="EnableDisable();" type="radio" value="optClosed" name="optType"
							runat="server">&nbsp;Closure Letter</TD>
				</TR>
				<TR>
					<TD>Letter SubType</TD>
					<TD colSpan="3"><INPUT id="optEnvelope" onclick="optEnvelope_OnChange();" type="radio" CHECKED value="optEnvelope"
							name="optFormat" runat="server">Envelope(Format 1) <INPUT id="optEnvFormat2" onclick="optEnvFormat2_OnChange();" type="radio" value="optEnvFormat2"
							name="optFormat" runat="server">&nbsp;Envelope(Format 2)<INPUT id="optInland" onclick="optInland_OnChange();" type="radio" value="optInland" name="optFormat"
							runat="server">&nbsp;Inland Letter</TD>
				</TR>
				<TR>
					<TD>Branch</TD>
					<TD><INPUT class="InputText" id="txtBranch" style="WIDTH: 80px; HEIGHT: 20px" maxLength="6"
							size="8" name="txtBranch" runat="server">&nbsp;<INPUT class="inputbutton" style="WIDTH: 20px; HEIGHT: 20px" accessKey="cmdSearchBranch"
							onclick="cmdSearchBranch_onclick();" type="button" value="..."></TD>
					<TD></TD>
					<TD></TD>
				</TR>
				<TR>
					<TD>Client Id From
					</TD>
					<TD><INPUT class="InputText" id="txtFromClientDPID" style="WIDTH: 80px; HEIGHT: 20px" disabled
							size="4" runat="server">&nbsp;<INPUT class="InputText" id="txtFromClientId" style="WIDTH: 70px; HEIGHT: 20px" maxLength="8"
							onchange="addZerosToLeft(this);CopyTo(this.value,'txtToClientId');" size="6" name="txtFromDate" runat="server">&nbsp;<INPUT class="InputButton" id="cmdFromSearchClient" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchClient_OnClick('FROM');"
							type="button" value="..." name="cmdFromSearchClient"></TD>
					<TD>To&nbsp;&nbsp;</TD>
					<TD><INPUT class="InputText" id="txtToClientDPID" style="WIDTH: 80px; HEIGHT: 20px" disabled
							size="3" name="txtToClientDPID" runat="server"> <INPUT class="InputText" id="txtToClientId" style="WIDTH: 70px; HEIGHT: 20px" maxLength="8"
							onchange="addZerosToLeft(this);" size="8" name="txtFromDate" runat="server">&nbsp;<INPUT class="InputButton" id="cmdToSearchClient" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchClient_OnClick('TO');"
							type="button" value="..." name="cmdToSearchClient"></TD>
				</TR>
				<TR>
					<TD><label id="datefrom">Date from</label>
					</TD>
					<TD><INPUT class="InputText" id="txtFromDate" style="WIDTH: 80px; HEIGHT: 20px" maxLength="10"
							size="8" value="dd/mm/yyyy" name="txtFromDate" runat="server"></TD>
					<TD>To</TD>
					<TD><INPUT class="InputText" id="txtToDate" style="WIDTH: 81px; HEIGHT: 20px" maxLength="10"
							size="8" value="dd/mm/yyyy" name="txtToDate" runat="server"></TD>
				</TR>
				<TR>
					<TD>Dispatch Date From</TD>
					<TD><INPUT class="InputText" id="txtDispatchDateFrom" style="WIDTH: 80px; HEIGHT: 20px" maxLength="10"
							size="8" value="dd/mm/yyyy" name="txtDispatchDateFrom" runat="server"></TD>
					<TD>To</TD>
					<TD><INPUT class="InputText" id="txtDispatchDateTo" style="WIDTH: 80px; HEIGHT: 20px" maxLength="10"
							size="8" value="dd/mm/yyyy" name="txtDispatchDateTo" runat="server"></TD>
				</TR>
				<TR>
					<TD>Dispatch SrNo From&nbsp;</TD>
					<TD><INPUT class="InputText" id="txtDispatchSrNoFrom" style="WIDTH: 80px; HEIGHT: 20px" maxLength="10"
							onchange="CopyTo(this.value,'txtDispatchSrNoTo');" size="12" name="txtDispatchSrNoFrom"
							runat="server"></TD>
					<TD>To</TD>
					<TD><INPUT class="InputText" id="txtDispatchSrNoTo" style="WIDTH: 80px; HEIGHT: 20px" maxLength="10"
							size="12" name="txtDispatchSrNoTo" runat="server"></TD>
				</TR>
				<TR>
					<TD><asp:checkbox id="chkPrintCoveringLetter" runat="server" Width="168px" Text="Print Covering Letter"
							Checked="True"></asp:checkbox></TD>
					<TD>
						<asp:checkbox id="chkPrintClientMaster" runat="server" Width="168px" Checked="True" Text="Print Client Master"></asp:checkbox></TD>
					<TD colSpan="2"><INPUT id="chkDISSlipDetails" type="checkbox" value="" name="chkDISSlipDetails" runat="server">&nbsp;Print 
						DIS Slip details</TD>
				</TR>
				<TR>
					<TD style="WIDTH: 136px; HEIGHT: 22px"><asp:checkbox id="chkPrintBounceMali" runat="server" Width="168px" Text="Print Bounced Mail Report"></asp:checkbox></TD>
					<TD style="HEIGHT: 22px" colSpan="3">
						<asp:checkbox id="chkExcludeEstClients" runat="server" Width="198px" Text="Exclude Estatement Clients"></asp:checkbox></TD>
				</TR>
				<TR>
					<TD><INPUT id="hdnPrintedStny" style="WIDTH: 22px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="Y" name="hdnPrintedStny" runat="server"> <INPUT id="hdnLinesPerPage" style="WIDTH: 27px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="70" name="hdnLinesPerPage" runat="server">&nbsp;&nbsp;</TD>
					<TD><INPUT id="hdnCharsPerRow" style="WIDTH: 25px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="85" name="hdnCharsPerRow" runat="server"> <INPUT id="hdnLeftMargin" style="WIDTH: 21px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="0" name="hdnLeftMargin" runat="server"> <INPUT id="hdnTopMargin" style="WIDTH: 23px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="1" name="hdnTopMargin" runat="server"> <INPUT id="DisplayType" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
							value="Y" name="DisplayType" runat="server"><INPUT id="ExportType" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
							value="PDF" name="ExportType" runat="server"></TD>
					<TD></TD>
					<TD></TD>
				</TR>
				<TR>
					<TD></TD>
					<TD align="right" colSpan="3"><asp:checkbox id="chkTextFile" runat="server" Width="68px" Text="Text File" Enabled="False"></asp:checkbox>&nbsp;
						<asp:button id="cmdViewLetters" accessKey="V" runat="server" CssClass="inputbutton" Width="80px"
							Text="View Report" Height="20px"></asp:button>&nbsp;<asp:button id="cmdView" accessKey="V" runat="server" CssClass="inputbutton" Width="80px" Text="View Report"
							Height="20px" Visible="False"></asp:button><INPUT class="InputButton" id="Config" style="WIDTH: 80px; HEIGHT: 20px" accessKey="F"
							onclick="configOnclick()" type="button" value="Configure" name="cmdConfig"> <INPUT class="InputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="C"
							onclick="cmdClear_onClick()" type="button" value="Clear" name="cmdClear"></TD>
				</TR>
			</TABLE>
		</form>
	</body>
</HTML>
