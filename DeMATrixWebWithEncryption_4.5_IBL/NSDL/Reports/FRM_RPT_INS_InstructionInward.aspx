<%@ Page language="c#" Codebehind="FRM_RPT_INS_InstructionInward.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.Reports.FRM_RPT_INS_InstructionInward" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>FRM_RPT_INS_InstructionInward</title>
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="../css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="../css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../../core/scripts/Masking.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../../nsdl/scripts/util.js"></SCRIPT>
		<script language="javascript">
		function body_onload()
		{
		
		
		var businessdate = window.parent.parent.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;
		
		document.all("txtFromBusinessDate").value = businessdate ;
		document.all("txtToBusinessDate").value =businessdate ;
		document.all("txtFromExeDate").value = businessdate ;
		document.all("txtToExeDate").value =businessdate ;
		document.all("lstInstructionCode").onchange(); 
		document.all("txthdnDpmStatus").Value="";
		
		
		}
		function lstInstructionCode_onchange()
		{
		var inst_code = document.all("lstInstructionCode").value;
		if((inst_code == 'A')|| (inst_code == 'B')|| (inst_code == 'W'))
		{
			document.all("hdnCharsPerRow").value = 90;
			document.all("txtFromExeDate").disabled = true;
			document.all("txtToExeDate").disabled = true;
		}
		else
		{
			document.all("hdnCharsPerRow").value = 120;
			document.all("txtFromExeDate").disabled = false;
			document.all("txtToExeDate").disabled = false;
		}
		//code added by ajay for dpm status		
		if(document.getElementById("lstDPMStatus")!=null)
		{
		// get dpm status for instruction slected
			var lstElement = document.getElementById("lstInstructionCode")
			var selectedItem = lstElement.value;	
			if(selectedItem == 'H')
				selectedItem = 'E'
			var objTypesXMLDOM = new ActiveXObject("Microsoft.XMLDOM");	
			var OptionSize = document.getElementById("lstDPMStatus").options.length-1 ;
			for (var i= OptionSize; i>0; i--)		  
			document.getElementById("lstDPMStatus").remove(i);			
			
			//alert("market : " +document.getElementById("lstMarketType").value);		
			if(!objTypesXMLDOM.loadXML(XMLDPM.xml ))
			{		
			var Err = "XML string incorrect " ;
			alert(Err);		
			}
			else
			{
			var nodes = objTypesXMLDOM.getElementsByTagName("DPM_STATUS/STATUS");						
			var listsize = document.getElementById("lstDPMStatus").options.length-1

				for(var i=0 ; i < nodes.length ; i++)
				{	
						if (nodes.item(i).attributes.item(0).text == selectedItem )
						{
							if(selectedItem == 'B')
							{
							if(nodes.item(i).attributes.item(1).text == '902')
							{
							newoption = document.createElement("OPTION");			
							newoption.value = nodes.item(i).attributes(2).text;
							newoption.text = nodes.item(i).text  + " ("+ newoption.value + ")";
							document.getElementById("lstDPMStatus").add(newoption);				
							}
							}
							else
							{
							newoption = document.createElement("OPTION");			
							newoption.value = nodes.item(i).attributes(2).text;
							newoption.text = nodes.item(i).text  + " ("+ newoption.value + ")";
							document.getElementById("lstDPMStatus").add(newoption);				
							}
							
						}			
						else if((selectedItem == 'W')&& (nodes.item(i).attributes.item(1).text == '900'))
							{
							newoption = document.createElement("OPTION");			
							newoption.value = nodes.item(i).attributes(2).text;
							newoption.text = nodes.item(i).text  + " ("+ newoption.value + ")";
							document.getElementById("lstDPMStatus").add(newoption);				
							}
						
					}
				}
				if(document.getElementById("lstStatus")!=null)
				{
					if(document.getElementById("lstStatus").value != '')
					{
					document.getElementById("lstDPMStatus").disabled=true;
					}
					if(document.getElementById("lstDPMStatus").value != '0')
					{
					document.getElementById("lstStatus").disabled=true;
					}
					
				}	
		}	
		//code ended for dpm status		
		
		}
		
		
		function cmdClearOnclick()
		{		
			document.all("lstInstructionCode").selectedIndex = 0;
			document.all("lstStatus").selectedIndex  =  0;
			document.all("txtLocation").value =  "";
			document.all("txtFromBusinessDate").value =  "dd/mm/yyyy";
			document.all("txtToBusinessDate").value =  "dd/mm/yyyy";
			document.all("txtFromExeDate").value = "dd/mm/yyyy" ;  
			document.all("txtToExeDate").value =  "dd/mm/yyyy" ;
		}
		
		function setStatusCombo()
		{
			if(document.getElementById("lstStatus")!=null)
			{
			document.all("txthdnInstCode").value=document.all("lstInstructionCode").value;
			document.all("txthdnDpmStatus").value=document.all("lstDPMStatus").value;
			}
			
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
				
							  								
				var oRetValue = window.showModalDialog("../../core/POP_RPT_Config.aspx",oArg,"dialogWidth:400px;dialogHeight:300px");
				SetReportConfig(oRetValue);
				document.all("DisplayType").value=oRetValue.DisplayType;
		}
		function cmdSearchLocations_onclick() 
		{
			var sUserId; 
			sUserId = document.all("hdnSessionUserId").value; 
			var retVal;
			retVal = window.showModalDialog("../../Core/frameLocationHelpList.htm"); 
			if(retVal != null)
			{	document.all("txtLocation").value=retVal.LocationId; 
			}
 
		}
		function OpenPrintWin()
		{
			window.open("PrintFile.aspx");	
		}
		/*
		function submitMe()
		{
			var retVal = false;
			
			var sFromDate = document.all("txtFromDate").value;
			var sToDate = document.all("txtToDate").value;
			
			if (sFromDate.length == 0)
			{
				alert("Enter valid From Date")
				return retVal;
			}
			if (sToDate.length == 0)
			{
				alert("Enter valid To Date")
				return retVal;
			}
			retVal = isDate(sFromDate,"dd-MM-yyyy") 
				&& isDate(sToDate,"dd-MM-yyyy");
			
			if((sFromDate.length == 0) && (sToDate.length == 0))
			{
				return true;
			}
			if(!retVal) 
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
			
			return(retVal);
			
		}
		*/
		
		function submitMe()
		{
			var retVal = false;
			var retValCompare = false;
			var sFromDate = document.all("txtFromExeDate").value;
			var sToDate = document.all("txtToExeDate").value;
			
			var sBFromDate  = document.all("txtFromBusinessDate").value;
			var sBToDate = document.all("txtToBusinessDate").value;
			
				if(sBFromDate =="dd/mm/yyyy" && sBToDate=="dd/mm/yyyy")
					{
						var inst_code = document.all("lstInstructionCode").value;
						if((inst_code == 'A')|| (inst_code == 'B')|| (inst_code == 'W'))
						{
							alert("Enter Business Date");
							return false;
						}
						if(sFromDate =="dd/mm/yyyy" && sToDate=="dd/mm/yyyy")
						{
							alert("Enter either Business Date or Execution Date");				 
							return false;
						}
					}
			 
			
			if(sFromDate == "dd/mm/yyyy" && sToDate == "dd/mm/yyyy" && sBFromDate == "dd/mm/yyyy" && sBToDate == "dd/mm/yyyy")
			 {
			   alert("Enter Either Business Date or Execution Date.");
			   return false;			 
			 }	
			 
			 if(sFromDate != "dd/mm/yyyy" || sToDate != "dd/mm/yyyy")
			 {
			  if (sFromDate == "dd/mm/yyyy")
				{
					alert("Enter valid Execution From Date")
					return false;
				}
				if (sToDate == "dd/mm/yyyy")
				{
					alert("Enter valid Execution To Date")
					return false;
				}
			 }
			if(sFromDate != "dd/mm/yyyy" && sToDate != "dd/mm/yyyy")
			 {				
			  	retValCompare = compareDates(sFromDate,sToDate);
				if(!retValCompare)
				{
				alert("From Execution Date is greater than To Date.");
				return(retValCompare);
				} 
			}		 		
			if(sBFromDate != "dd/mm/yyyy" || sBToDate != "dd/mm/yyyy")
			{
				if (sBFromDate == "dd/mm/yyyy")
				{
					alert("Enter valid From Business Date")
					return false;
				}
				if (sBToDate == "dd/mm/yyyy")
				{
					alert("Enter valid Business To Date")
					return false;
				}
			
			}
			if(sBFromDate != "dd/mm/yyyy" && sBToDate != "dd/mm/yyyy")
			 {
				if (sBFromDate == "dd/mm/yyyy")
				{
					alert("Enter valid From Business Date")
					return false;
				}
				if (sBToDate == "dd/mm/yyyy")
				{
					alert("Enter valid Business To Date")
					return false;
				}
					
			  	retValCompare = compareDates(sBFromDate,sBToDate);
				if(!retValCompare)
				{
				alert("From Business Date is greater than To Date.");
				return(retValCompare);
				} 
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
		
		function addhandlers(f)
		{
			for(var i = 0; i < f.length; i++)
			{
				var e = f[i];      
				if (e.name == "txtBranch" 
						|| e.name == "txtScheme")
				{
					e.onkeypress = new Function ("eventHandler('SLIP')");						
				}
			}
			return true;
		}
		</script>
	</HEAD>
	<body leftMargin="30" topMargin="2" onload="addhandlers(document.all); body_onload()">
		<form id="FRM_RPT_INS_InstructionInward" method="post" target="framex" runat="server">
			<table>
				<TR>
					<TD><asp:label id="lblTitle" runat="server" Width="264px" CssClass="pagetitle"> Instruction Inward Report</asp:label></TD>
				</TR>
				<TR>
					<TD><asp:label id="lblMsg" runat="server" Width="199px" ForeColor="Black"></asp:label></TD>
				</TR>
			</table>
			<TABLE id="Table1" cellSpacing="0" cellPadding="1" width="80%" border="0" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; BORDER-BOTTOM: 1px solid">
				<TR>
					<TD style="WIDTH: 66px">Instr Code&nbsp;</TD>
					<TD><SELECT id="lstInstructionCode" style="WIDTH: 167px" name="lstInstructionCode" runat="server"
							onchange="lstInstructionCode_onchange()">
							<OPTION selected></OPTION>
						</SELECT></TD>
					<TD>Business Date From</TD>
					<TD style="WIDTH: 86px">
						<INPUT class="inputtext" id="txtFromBusinessDate" onkeydown="date_onkeydown()" style="WIDTH: 78px; HEIGHT: 20px"
							type="text" value="dd/mm/yyyy" runat="server" size="7" maxLength="10" NAME="txtFromBusinessDate"></TD>
					<TD style="WIDTH: 16px">To</TD>
					<TD>
						<INPUT class="inputtext" id="txtToBusinessDate" onkeydown="date_onkeydown()" style="WIDTH: 78px; HEIGHT: 20px"
							type="text" value="dd/mm/yyyy" runat="server" maxLength="10" NAME="txtToBusinessDate"></TD>
				</TR>
				<TR>
					<TD style="WIDTH: 66px">Status</TD>
					<TD><asp:dropdownlist id=lstStatus runat="server" Width="168px" Height="20px" DataValueField="STATUS_CODE" DataTextField="DESCRIPTION" DataSource="<%# oDVTransactionStatus %>">
						</asp:dropdownlist><INPUT id="hdnSessionUserId" style="WIDTH: 21px; HEIGHT: 20px" type="hidden" size="1" name="Hidden1"
							runat="server"></TD>
					<TD>Execution Date From</TD>
					<TD style="WIDTH: 86px">
						<INPUT class="inputtext" id="txtFromExeDate" onkeydown="date_onkeydown()" style="WIDTH: 78px; HEIGHT: 20px"
							type="text" value="dd/mm/yyyy" runat="server" maxLength="10" NAME="txtFromExeDate"></TD>
					<TD style="WIDTH: 16px">To</TD>
					<TD>
						<INPUT class="inputtext" id="txtToExeDate" onkeydown="date_onkeydown()" style="WIDTH: 78px; HEIGHT: 20px"
							type="text" value="dd/mm/yyyy" runat="server" maxLength="10" NAME="txtToExeDate"></TD>
				</TR>
				<TR>
					<TD style="WIDTH: 66px; HEIGHT: 29px">DPM Status</TD>
					<TD style="HEIGHT: 29px"><SELECT id="lstDPMStatus" style="WIDTH: 200px" onchange="setStatusCombo();" name="lstDPMStatus"
							runat="server">
							<OPTION value="0" selected>--Select DPM Status--</OPTION>
						</SELECT></TD>
					<TD style="HEIGHT: 29px"></TD>
					<TD style="WIDTH: 86px; HEIGHT: 29px"></TD>
					<TD style="WIDTH: 16px; HEIGHT: 29px"></TD>
					<TD style="HEIGHT: 29px"></TD>
				</TR>
				<TR>
					<TD style="WIDTH: 66px">Location</TD>
					<TD>
						<asp:textbox id="txtLocation" tabIndex="1" runat="server" CssClass="inputtext" Width="79px" Height="20px"
							MaxLength="6"></asp:textbox>&nbsp; <INPUT class="inputbutton" id="cmdSearchLocation" style="WIDTH: 20px; HEIGHT: 20px" accessKey="cmdSearchLocation"
							onclick="cmdSearchLocations_onclick();" type="button" value="..." name="Button1" runat="server"></TD>
					<TD>Branch Code</TD>
					<TD style="WIDTH: 86px"><INPUT class="inputtext" id="txtBranch" style="WIDTH: 78px; HEIGHT: 20px" type="text" maxLength="6"
							onblur="addZerosToLeft(this)" name="Text2" runat="server" size="7">&nbsp;&nbsp;</TD>
					<TD style="WIDTH: 16px"><INPUT class="inputbutton" id="cmdSearchBranch" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchBranch_onclick();"
							type="button" value="..." name="Button1" runat="server">&nbsp;</TD>
					<TD>&nbsp;</TD>
				</TR>
				<TR>
					<TD align="right" colSpan="2"><INPUT id="chkElectronic" type="checkbox" name="chkElectronic" runat="server" value="Electronic">
						Only Electronic Instructions&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</TD>
					<TD align="left" colSpan="6"><INPUT id="chkPOA" type="checkbox" name="chkPOA" runat="server" value="POA">&nbsp;&nbsp;Only 
						POA&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; <INPUT class="inputText" id="txtEntryBy" style="DISPLAY: none; WIDTH: 68px; HEIGHT: 20px"
							type="text" size="6" name="txtEntryBy" runat="server"> <INPUT class="InputButton" id="cmdSearchUser" style="DISPLAY: none" onclick="cmdSearchUsers_onclick();"
							type="button" size="50" value="..." name="cmdSearchUser"></TD>
				</TR>
				<TR>
					<TD align="right" colSpan="6"><INPUT id="txthdnInstCode" style="DISPLAY: none; WIDTH: 10px; HEIGHT: 19px" type="text"
							size="1" name="txthdnInstCode" runat="server"><INPUT id="txthdnDpmStatus" style="DISPLAY: none; WIDTH: 10px; HEIGHT: 19px" type="text"
							size="1" name="txthdnDpmStatus" runat="server">&nbsp;&nbsp; <INPUT id="hdnBottomMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="0" name="hdnBottomMargin" runat="server"> <INPUT id="hdnRightMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="0" name="hdnRightMargin" runat="server"> <INPUT id="hdnFormFeed" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
							value="Y" name="hdnFormFeed" runat="server">&nbsp; <INPUT id="hdnLeftMargin" style="WIDTH: 21px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="0" name="hdnLeftMargin" runat="server">&nbsp; <INPUT id="hdnLinesPerPage" style="WIDTH: 29px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="75" name="hdnLinesPerPage" runat="server">&nbsp; <INPUT id="hdnPrintedStny" style="WIDTH: 24px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="N" name="hdnPrintedStny" runat="server"> <INPUT id="hdnCharsPerRow" style="WIDTH: 27px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="125" name="hdnCharsPerRow" runat="server"> <INPUT id="hdnTopMargin" style="WIDTH: 25px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="0" name="hdnTopMargin" runat="server"><INPUT id="DisplayType" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
							name="DisplayType" runat="server" value="VIEW">
						<asp:button id="cmdView" runat="server" CssClass="inputbutton" Height="20px" Text="View Report"
							Width="80px" accessKey="v"></asp:button>&nbsp; <INPUT class="inputButton" id="cmdConfig" style="WIDTH: 80px; HEIGHT: 20px" onclick="configOnclick()"
							type="button" value="Configure" name="cmdConfig" accessKey="f"> <INPUT class="inputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="C"
							onclick="cmdClearOnclick()" type="button" value="Clear" name="cmdClear"></TD>
				</TR>
			</TABLE>
			&nbsp;
		</form>
		<iframe name="framex" style="DISPLAY:none"></iframe>
	</body>
</HTML>
