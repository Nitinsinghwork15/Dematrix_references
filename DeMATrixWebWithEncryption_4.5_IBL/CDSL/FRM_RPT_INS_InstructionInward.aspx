<%@ Page language="c#" Codebehind="FRM_RPT_INS_InstructionInward.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.Reports.FRM_RPT_INS_InstructionInward" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>FRM_RPT_INS_InstructionInward</title>
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<script language="javascript">

		function cmdSearchBranch_onclick()
		{
		var oArg = null;
		var retVal = window.showModalDialog("./FrameBranchHelpList.htm",oArg);			
		if (retVal != null)
			{				
				document.all("txtBranch").value =retVal.BranchCode;
				//document.all("txtBranchName").value =retVal.BranchName;
			}
		}		
		function lstInstructionCode_onchange()
		{
		var inst_code = document.all("lstInstructionCode").value;
		
		if((inst_code == 'A')|| (inst_code == 'B')|| (inst_code == 'W') || (inst_code == 'N'))
		 {
			document.all("hdnCharsPerRow").value = 132;
			document.all("txtFromExeDate").value = "dd/mm/yyyy" ;  
			document.all("txtToExeDate").value =  "dd/mm/yyyy" ;
			document.all("txtFromExeDate").readOnly = true ;  
			document.all("txtToExeDate").readOnly = true ;
		}
		else
		 {
			document.all("hdnCharsPerRow").value = 132;
			document.all("txtFromExeDate").value = "dd/mm/yyyy" ;  
			document.all("txtToExeDate").value =  "dd/mm/yyyy" ;
			document.all("txtFromExeDate").readOnly = false ;  
			document.all("txtToExeDate").readOnly = false ;
		 }
		 
		 if (document.getElementById("lstDPMStatus")!= null)
			{
				var lstElement = document.getElementById("lstInstructionCode")
				var selectedItem = lstElement.value;			
				var objTypesXMLDOM = new ActiveXObject("Microsoft.XMLDOM");	
				var OptionSize = document.getElementById("lstDPMStatus").options.length-1 ;
				
				// remove all items 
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
				if (document.getElementById("lstDPMStatus")!= null)
				{

				var listsize = document.getElementById("lstDPMStatus").options.length-1

					for(var i=0 ; i < nodes.length ; i++)
					{	
							if (nodes.item(i).attributes.item(0).text == selectedItem )
							{
								newoption = document.createElement("OPTION");			
								newoption.value = nodes.item(i).attributes(2).text;
								newoption.text = nodes.item(i).text  + " ("+ newoption.value + ")";
								document.getElementById("lstDPMStatus").add(newoption);				
							}			
					}
				}	
			 }
		   }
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
				
												
				oArg.colPerLineMax = 132; 
				oArg.linesPerPageMax = 50 ;				
				oArg.topMarginMax  = 5;					 
				oArg.leftMarginMax = 5;	
				// new 		 			
				oArg.leftMarginMax = 15;													
				oArg.bottomMarginMax = 11 ;
				oArg.RightMarginMax = 15;
				
				
				oArg.colPerLineMin = 132; 
				oArg.linesPerPageMin = 75 ;				
				oArg.topMarginMin = 0;					 
				oArg.leftMarginMin = 0;							
				oArg.bottomMarginMin= 0 ;
				oArg.RightMarginMin = 0;				
				
							  								
				var oRetValue = window.showModalDialog("../core/POP_RPT_Config.aspx",oArg,"dialogWidth:400px;dialogHeight:300px");
				SetReportConfig(oRetValue);
				document.all("DisplayType").value=oRetValue.DisplayType;		
		}
		function cmdSearchLocations_onclick() 
		{
			var sUserId; 
			sUserId = document.all("hdnSessionUserId").value; 
			var retVal;
			retVal = window.showModalDialog("../Core/frameLocationHelpList.htm"); 
			if(retVal != null)
			{	document.all("txtLocation").value=retVal.LocationId; 
			}
 
		}
		
		function setStatusCombo()
		{
		  
			if(document.getElementById("lstStatus")!=null)
			{
			document.all("txthdnInstCode").value=document.all("lstInstructionCode").value;
			document.all("txthdnDpmStatus").value=document.all("lstDPMStatus").value;
			
			}
			else
			{			
			document.all("txthdnDpmStatus").value = 0;
			}
			
		}
		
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
						if((inst_code == 'A')|| (inst_code == 'B')|| (inst_code == 'W') || (inst_code == 'N'))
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
		function OpenPrintWin()
		{
			window.open("PrintFile.aspx");	
		}
	/*	function submitMe()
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
			
		}*/
		
		function body_onload()
		{
			var businessDate = window.parent.parent.frames("Header").document.all('lblcdslBusinessDate').innerText;
			if(document.all("txtFromBusinessDate").value == "dd/mm/yyyy")
			{
				document.all("txtFromBusinessDate").value =  businessDate;
				document.all("txtToBusinessDate").value= businessDate;
			}
			
			if(document.all("txtFromExeDate").value == "dd/mm/yyyy")
			{
				document.all("txtFromExeDate").value =  businessDate;
				document.all("txtToExeDate").value= businessDate;
			}
			document.all("lstInstructionCode").onchange(); 
			document.all("txthdnDpmStatus").Value="";
		
			setStatusCombo();	
		}
		
		</script>
	</HEAD>
	<body onload="InitializeMenuArea();lstInstructionCode_onchange();body_onload()">
		<DIV style="BORDER-TOP-WIDTH: 1px; BORDER-LEFT-WIDTH: 1px; BORDER-LEFT-COLOR: white; LEFT: 50px; VISIBILITY: visible; BORDER-BOTTOM-WIDTH: 1px; BORDER-BOTTOM-COLOR: white; WIDTH: 95%; BORDER-TOP-COLOR: white; POSITION: absolute; TOP: 5px; BORDER-RIGHT-WIDTH: 1px; BORDER-RIGHT-COLOR: white">
			<form id="FRM_RPT_INS_InstructionInward" method="post" runat="server">
				<table>
					<TR>
						<TD><asp:label id="lblTitle" runat="server" CssClass="pagetitle" Width="264px"> Instruction Inward Report</asp:label></TD>
					</TR>
					<TR>
						<TD><asp:label id="lblMsg" runat="server" Width="199px" ForeColor="Black"></asp:label></TD>
					</TR>
				</table>
				<TABLE id="Table1" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; WIDTH: 552px; BORDER-BOTTOM: 1px solid; HEIGHT: 88px"
					cellSpacing="0" cellPadding="1" width="552" border="0">
					<TR>
						<TD>Instr Code&nbsp;</TD>
						<TD style="WIDTH: 192px"><SELECT id="lstInstructionCode" style="WIDTH: 167px" onchange="lstInstructionCode_onchange()"
								name="lstInstructionCode" runat="server">
								<OPTION selected></OPTION>
							</SELECT></TD>
						<TD>Business Date From</TD>
						<TD><INPUT class="inputtext" id="txtFromBusinessDate" onkeydown="date_onkeydown()" style="WIDTH: 78px; HEIGHT: 20px"
								type="text" maxLength="10" size="7" value="dd/mm/yyyy" name="txtFromBusinessDate" runat="server"></TD>
						<TD>To</TD>
						<TD><INPUT class="inputtext" id="txtToBusinessDate" onkeydown="date_onkeydown()" style="WIDTH: 78px; HEIGHT: 20px"
								type="text" maxLength="10" value="dd/mm/yyyy" name="txtToBusinessDate" runat="server"></TD>
					</TR>
					<TR>
						<TD>Status</TD>
						<TD style="WIDTH: 192px"><asp:dropdownlist id=lstStatus runat="server" Width="168px" DataSource="<%# oDVTransactionStatus %>" DataTextField="DESCRIPTION" DataValueField="STATUS_CODE" Height="20px">
							</asp:dropdownlist><INPUT id="hdnSessionUserId" style="WIDTH: 21px; HEIGHT: 20px" type="hidden" size="1" name="Hidden1"
								runat="server"></TD>
						<TD>Execution Date From</TD>
						<TD><INPUT class="inputtext" id="txtFromExeDate" onkeydown="date_onkeydown()" style="WIDTH: 78px; HEIGHT: 20px"
								type="text" maxLength="10" value="dd/mm/yyyy" name="txtFromExeDate" runat="server"></TD>
						<TD>To</TD>
						<TD><INPUT class="inputtext" id="txtToExeDate" onkeydown="date_onkeydown()" style="WIDTH: 78px; HEIGHT: 20px"
								type="text" maxLength="10" value="dd/mm/yyyy" name="txtToExeDate" runat="server"></TD>
					</TR>
					<TR>
						<TD>
							<asp:label id="lblDpmStatus" runat="server">CDAS Status</asp:label></TD>
						<TD style="WIDTH: 192px"><SELECT id="lstDPMStatus" style="WIDTH: 153px" onchange="setStatusCombo();" name="lstDPMStatus"
								runat="server">
								<OPTION value="0" selected>--Select CDAS Status--</OPTION>
							</SELECT></TD>
						<TD></TD>
						<TD></TD>
						<TD></TD>
						<TD></TD>
					</TR>
					<TR>
						<TD style="HEIGHT: 13px">Location</TD>
						<TD style="WIDTH: 192px; HEIGHT: 13px"><asp:textbox id="txtLocation" tabIndex="1" runat="server" CssClass="inputtext" Width="79px" Height="20px"
								MaxLength="6"></asp:textbox>&nbsp; <INPUT class="inputbutton" id="cmdSearchLocation" style="WIDTH: 20px; HEIGHT: 20px" accessKey="cmdSearchLocation"
								onclick="cmdSearchLocations_onclick();" type="button" value="..." name="Button1" runat="server"></TD>
						<TD style="HEIGHT: 13px">Branch Code</TD>
						<TD style="HEIGHT: 13px" colSpan="3"><INPUT class="inputText" id="txtBranch" style="WIDTH: 80px; HEIGHT: 20px" type="text" maxLength="6"
								size="8" name="txtBranch" runat="server"> <INPUT class="InputButton" id="cmdBranchSearch" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchBranch_onclick();"
								type="button" size="50" value="..." name="cmdBranchSearch"></TD>
						<TD style="HEIGHT: 13px"></TD>
						<TD style="HEIGHT: 13px"></TD>
					</TR>
					<TR>
						<TD align="right" colSpan="6"><INPUT id="txthdnDpmStatus" style="DISPLAY: none; WIDTH: 10px; HEIGHT: 19px" type="text"
								size="1" name="txthdnDpmStatus" runat="server"><INPUT id="txthdnInstCode" style="DISPLAY: none; WIDTH: 10px; HEIGHT: 19px" type="text"
								size="1" name="txthdnInstCode" runat="server">&nbsp;&nbsp; <INPUT id="hdnBottomMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnBottomMargin" runat="server"> <INPUT id="hdnRightMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnRightMargin" runat="server"> <INPUT id="hdnFormFeed" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="Y" name="hdnFormFeed" runat="server">&nbsp; <INPUT id="hdnLeftMargin" style="WIDTH: 21px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnLeftMargin" runat="server">&nbsp; <INPUT id="hdnLinesPerPage" style="WIDTH: 29px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="68" name="hdnLinesPerPage" runat="server">&nbsp; <INPUT id="hdnPrintedStny" style="WIDTH: 24px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="N" name="hdnPrintedStny" runat="server"> <INPUT id="hdnCharsPerRow" style="WIDTH: 27px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="132" name="hdnCharsPerRow" runat="server"> <INPUT id="hdnTopMargin" style="WIDTH: 25px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnTopMargin" runat="server">
						</TD>
					</TR>
					<TR>
						<TD colSpan="6" align="right">
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
							<asp:button id="cmdView" accessKey="v" runat="server" CssClass="inputbutton" Width="80px" Height="20px"
								Text="View Report"></asp:button>&nbsp;<INPUT class="inputButton" id="cmdConfig" style="WIDTH: 80px; HEIGHT: 20px" accessKey="f"
								onclick="configOnclick()" type="button" value="Configure" name="cmdConfig"> <INPUT class="inputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="C"
								onclick="cmdClearOnclick()" type="button" value="Clear" name="cmdClear"><INPUT id="DisplayType" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="VIEW" name="DisplayType" runat="server"></TD>
					</TR>
					<TR style="DISPLAY:none">
						<TD colSpan="6"><input id="chkElectronic" type="checkbox" name="chkElectronic" runat="server">
							&nbsp;Only Electronic Instructions<input id="chkPOA" type="checkbox" name="chkPOA" runat="server">&nbsp;Only 
							POA
						</TD>
					</TR>
				</TABLE>
				&nbsp;
			</form>
			<iframe style="DISPLAY: none" name="framex"></iframe>
		</DIV>
	</body>
</HTML>
