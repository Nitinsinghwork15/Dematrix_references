<%@ Page language="c#" Codebehind="FRM_RPT_INS_InstructionDetails.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.Reports.FRM_RPT_INS_InstructionDetails" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>FRM_RPT_INS_InstructionDetails</title>
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../core/scripts/Masking.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../cdsl/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<script language="javascript">
		
			var WarningsText="";
						WarningsText="72$Difference between Settlement Date and Business Date is more than 3 days.,"
						WarningsText+="73$Difference between Execution Date and Business Date is more than 3 days.,"
						WarningsText+="74$Valuation not found for entered ISIN.,"
						WarningsText+="75$Insufficient free balance for the selected ISIN.,"
						WarningsText+="76$No free balance available for the selected ISIN.,"
						WarningsText+="77$Selected client is dormant and has not performed transactions since last 6 months.,"
						WarningsText+="78$This is a first time high value delivery instruction to target DP account.,"
						WarningsText+="79$Previous Slip is Unused.,"
						WarningsText+="81$Minor Attaining Majority.";


		function chkDispWarn_onClick()
		 { 
		   if(document.all("chkDisplayOnlyWarnings").checked)
		    {
		      alert("You can not uncheck if Display Only Warning Records is checked.")
		      document.all("chkDisplayWarnings").checked = true ; 
		    }  
		 }
		
		function chkDispOnlyWarn_onClick()
		{
		  if(document.all("chkDisplayOnlyWarnings").checked)
		    {
		    document.all("chkDisplayWarnings").checked = true ;
		    }
		  else
		    {
		    document.all("chkDisplayWarnings").checked = false ;   
		    }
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
				document.all("txtClientIdFrom").value=retVal.ClientId.substring(8,16);
			else if (retVal != null && Dest == "TO")
				document.all("txtClientIdTo").value=retVal.ClientId.substring(8,16);;
			return;
		}


		
			function validate_Data()
			{
			 var instCode = document.all("lstInstructionCode").value;
			 var ExecFrom = document.all("txtFromExeDate").value ;  
		     var EXecTo = document.all("txtToExeDate").value ;
		     var BusinessFrom = document.all("txtFromBusinessDate").value;
		     var BusinessTo =  document.all("txtToBusinessDate").value ;
		     			
			  if (instCode == 'A' || instCode == 'B' || instCode == 'W')
			   {
			     if(ExecFrom == "dd/mm/yyyy" && EXecTo == "dd/mm/yyyy")
			      {
			       alert("Enter Execution Date.");
			      }
			      return false;
			   }
			   else
			   {
			     if(ExecFrom == "dd/mm/yyyy" && EXecTo == "dd/mm/yyyy" && BusinessFrom == "dd/mm/yyyy" && BusinessFrom == "dd/mm/yyyy")
			      {
			        alert("Enter either Business Date or execution Date.");
			        return false;
			      }
			   }
			   return true;
			}
		
		function  lstInstCode_onChange()
		{
		var instCode = document.all("lstInstructionCode").value ;
		
		/*  if ((document.all("lstInstructionCode").selectedIndex == 0) ||(document.all("lstInstructionCode").selectedIndex == 6)|| (document.all("lstInstructionCode").selectedIndex == 9) || (document.all("lstInstructionCode").selectedIndex == 10))
		  {
			document.all("txtFromExeDate").readOnly = true;
			document.all("txtToExeDate").readOnly = true;
			document.all("txtFromExeDate").value = "dd/mm/yyyy";
		  document.all("txtToExeDate").value = "dd/mm/yyyy";
		  }
		  else
		  {
		  document.all("txtFromExeDate").value = "dd/mm/yyyy";
		  document.all("txtToExeDate").value = "dd/mm/yyyy";
		  document.all("txtFromExeDate").readOnly = false;
		  document.all("txtToExeDate").readOnly = false;
		  }
		  
		  */
		  
		  if (instCode == 'A' || instCode == 'B' || instCode == 'W' || instCode == 'N')
		  {
			document.all("txtFromExeDate").readOnly = true;
			document.all("txtToExeDate").readOnly = true;
			document.all("txtFromExeDate").value = "dd/mm/yyyy";
			document.all("txtToExeDate").value = "dd/mm/yyyy";		  
		  }
		  else
		  {
			document.all("txtFromExeDate").readOnly = false;
			document.all("txtToExeDate").readOnly = false;  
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
			if(selectedItem != "P" && selectedItem != "S" && selectedItem != "W" && selectedItem != "T") 
			{
				newoption = document.createElement("OPTION");			
				newoption.value = "9999";
				newoption.text = "Other Than Closed";
				document.getElementById("lstDPMStatus").add(newoption);				
			}
		   }
		}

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
		function cmdClearOnclick()
		{
			document.all("lstInstructionCode").selectedIndex = 0 ;
			document.all("lstStatus").selectedIndex = 0 ;
			document.all("txtLocation").value = "";
			document.all("txtFromBusinessDate").value = "dd/mm/yyyy";
			document.all("txtToBusinessDate").value = "dd/mm/yyyy";
			document.all("txtFromExeDate").value = "dd/mm/yyyy";
			document.all("txtToExeDate").value = "dd/mm/yyyy";
			document.all("txtWarnings").value="";
			document.all("txtDisplayWarning").value="";
			document.all("txtClientIdFrom").value="";
			document.all("txtClientIdTo").value="";
			document.all("lstDPMStatus").selectedIndex = 0 ;
			document.all("txtBranch").value = "";
			document.all("txtEntryBy").value = "";
			
			document.getElementById("chkOnlyHighValue").checked = false;
			document.getElementById("chkElectronic").checked = false;
			document.getElementById("chkDisplayWarnings").checked = false;
			document.getElementById("chkCDASOnly").checked = false;
			document.getElementById("chkPOA").checked = false;
			document.getElementById("chkDisplayOnlyWarnings").checked = false;
			
			document.getElementById("chblstInstType_0").checked = false;
			document.getElementById("chblstInstType_1").checked = false;
		}
		function configOnclick() 
		{
				var oArg = new Object();		
			// default values  								
				oArg.topMargin   = document.all("hdnTopMargin").value ;
				oArg.leftMargin  = document.all("hdnLeftMargin").value  ;
				oArg.colPerLine  = document.all("hdnCharsPerRow").value ;
				oArg.linesPerPage= document.all("hdnLinesPerPage").value  ;																												
				oArg.bottomMargin = document.all("hdnBottomMargin").value ;				
				oArg.RightMargin = document.all("hdnRightMargin").value ;
				oArg.formFeed = document.all("hdnFormFeed").value  ;								
				oArg.printedStationary = document.all("hdnPrintedStny").value ;						
				oArg.DisplayType= document.all("DisplayType").value;
		
			  //max value 
				oArg.colPerLineMax = 130; 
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
			
		}
		
		function BodyOn_Load()
		{
			addhandlers(document.forms[0].all);
			InitializeMenuArea();		
			document.all("lstInstructionCode").onchange(); 
			document.all("txthdnDpmStatus").Value="";
			
		}
		
		function OpenPrintWin()
		{
			window.open("PrintFile.aspx");	
		}
		
		function submitMe()
		{
			var retVal = false;
			var retValCompare = false;
			var sFromDate = document.all("txtFromExeDate").value;
			var sToDate = document.all("txtToExeDate").value;
			
			var sBFromDate  = document.all("txtFromBusinessDate").value;
			var sBToDate = document.all("txtToBusinessDate").value;
			
			var sFromClientId  = document.all("txtClientIdFrom").value;
			var sToClientId  = document.all("txtClientIdTo").value;
			
			if((sFromClientId == "" && sToClientId != "") || (sFromClientId != "" && sToClientId == ""))
			{
				alert("Enter valid Client Id range.");
				return false;
			}
			if(sFromClientId != "" && sToClientId != "")
			{	
				if(sFromClientId > sToClientId)
				{
					alert("From Client Id can not be greater than To Client Id.");
					return false;
				}
			}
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
	function cmdSearchUsers_onclick()
	{
	var sUserId;
	var retVal;
	retVal = window.showModalDialog("../Core/frameUserList.htm"); 
	
	if(retVal == null)
		return;
	
	document.all("txtEntryBy").value=retVal.UserId;
	}
	
	function body_onload()
	{
			
		var businessDate = window.parent.parent.frames("Header").document.all('lblcdslBusinessDate').innerText;
		if(document.all("txtFromBusinessDate").value == "dd/mm/yyyy")
		{
	  		document.all("txtFromBusinessDate").value =  businessDate;
			document.all("txtToBusinessDate").value= businessDate;
		}
		else if(document.all("txtFromBusinessDate").value !=businessDate)
		{
			document.all("txtFromBusinessDate").value =  document.all("txtFromBusinessDate").value;
			document.all("txtToBusinessDate").value= document.all("txtToBusinessDate").value;
		}
		
		if(document.all("txtFromExeDate").value != "dd/mm/yyyy")
		{
	  	  document.all("txtFromExeDate").value =  document.all("txtFromExeDate").value;//businessDate;
		  document.all("txtToExeDate").value= document.all("txtToExeDate").value;//businessDate;
		}
		lstInstCode_onChange();
		document.all("hdnWarning").value=WarningsText
		
		if(document.all("txthdnInstCode").value !="")
		{
			document.all("lstInstructionCode").value=document.all("txthdnInstCode").value;
			document.all("lstDPMStatus").value=document.all("txthdnDpmStatus").value;
		}
	}
		
		function ShowWarnings()
		{
			var oDialog ; 
			var oTable ;
			var oSourceButton;
			var newRow ;
			var newCell ;	
			//var AryAcctCode;
			// j1
			var AryAcctCode= new Array(); 
			document.getElementById("WarningCodeDialog").style.visibility = "visible"  ;	
			oTable = document.all("tblWarningCode");
			oDialog = document.all("WarningCodeDialog");	
			oDialog.style.visibility = "visible";				
			
			oDialog.style.left = event.clientX;
			oDialog.style.top =  event.clientY ;	
			
			selectedCodeTextBox = window.event.srcElement ;
			
			selectedCodeHidden = window.event.srcElement.parentElement.children.item(1) ;
			
			for (curr_row = oTable.rows.length -1 ; curr_row >= 1  ; curr_row--)
			{	 
				oTable.deleteRow(curr_row);  	 
			}	
			
			
			var Tmp_Warning=document.all("hdnWarning").value.split(",")	;			
			
			
			for(var i=0;i<Tmp_Warning.length;i++)
			{
				
				var Token_no = Tmp_Warning[i].substring(0,Tmp_Warning[i].indexOf("$"));
				var Warning_Desc = Tmp_Warning[i].substring(Tmp_Warning[i].indexOf("$")+1,((Tmp_Warning[i].length + 1) - Tmp_Warning[i].indexOf("$")));
		
				//var AcctCodeDescr = nodeAcctCode.item(i).text;
				AryAcctCode[i]=Token_no;
				newRow = oTable.insertRow();				
				newRow.style.cursor = "HAND";
				newCell =  newRow.insertCell();	
				newCell.innerHTML = Token_no;		
				newCell =  newRow.insertCell();	
				newCell.innerHTML = Warning_Desc;	
				newRow.attachEvent("onclick", selectCode);
			}
			document.all("WarningCodeDialog").style.visibility = "visible";
		
		}
		
		function selectCode()
		{		
			document.all("txtWarnings").value= window.event.srcElement.parentElement.children.item(0).innerHTML ;	
			document.all("txtDisplayWarning").value= window.event.srcElement.parentElement.children.item(1).innerHTML ;	
			document.all("WarningCodeDialog").style.visibility = "hidden";
	
		}
		
		function WarningCodeDialog_onmouseleave()
		{	
			document.all("WarningCodeDialog").style.visibility = "hidden";	 
		}
		
		function ClearWarning_Desc()
		{
			document.all("txtDisplayWarning").value="";
		}

		</script>
	</HEAD>
	<body topMargin="2" onload="InitializeMenuArea();addhandlers(document.all);lstInstCode_onChange();body_onload()"
		ms_positioning="GridLayout">
		<DIV style="Z-INDEX: 101; LEFT: 50px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 5px">
			<form id="FRM_RPT_INS_InstructionDetails" method="post" runat="server">
				<P>
					<TABLE id="Table1" cellSpacing="0" cellPadding="0" width="100%" border="0">
						<TR>
							<TD>
								<P><asp:label id="lblTitle" runat="server" Width="220px" CssClass="pagetitle"> Instruction Detailed Report</asp:label></P>
							</TD>
						</TR>
						<TR>
							<TD>
								<P><asp:label id="lblMsg" runat="server" Width="270px" ForeColor="Black"></asp:label></P>
							</TD>
						</TR>
					</TABLE>
				</P>
				<P>
					<TABLE id="Table2" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; WIDTH: 730px; BORDER-BOTTOM: 1px solid; HEIGHT: 116px"
						cellSpacing="0" cellPadding="1" width="730" border="0">
						<TR>
							<TD style="WIDTH: 126px; HEIGHT: 25px">
								<P>Instruction</P>
							</TD>
							<TD style="WIDTH: 184px; HEIGHT: 25px" colSpan="3"><SELECT id="lstInstructionCode" style="WIDTH: 159px" onchange="lstInstCode_onChange();"
									name="lstInstructionCode" runat="server">
									<OPTION selected></OPTION>
								</SELECT><INPUT id="hdnSessionUserId" style="WIDTH: 21px; HEIGHT: 20px" type="hidden" size="1" name="Hidden1"
									runat="server"></TD>
							<TD style="WIDTH: 74px" width="74">Business Date From&nbsp;</TD>
							<TD style="WIDTH: 488px" width="488"><INPUT class="inputtext" id="txtFromBusinessDate" onkeydown="date_onkeydown()" style="WIDTH: 90px; HEIGHT: 20px"
									type="text" maxLength="10" value="dd/mm/yyyy" name="txtFromBusinessDate" runat="server"><font color="#ff0066">*</font></TD>
							<TD>To</TD>
							<TD><INPUT class="inputtext" id="txtToBusinessDate" onkeydown="date_onkeydown()" style="WIDTH: 90px; HEIGHT: 20px"
									type="text" maxLength="10" value="dd/mm/yyyy" name="txtToBusinessDate" runat="server"><font color="#ff0066">*</font>&nbsp;</TD>
							<TD></TD>
						</TR>
						<TR>
							<TD style="WIDTH: 126px; HEIGHT: 21px">Status</TD>
							<TD style="WIDTH: 184px; HEIGHT: 21px" colSpan="3"><asp:dropdownlist id=lstStatus runat="server" Width="183px" Height="20px" DataValueField="STATUS_CODE" DataTextField="DESCRIPTION" DataSource="<%# oDVTransactionStatus %>">
								</asp:dropdownlist></TD>
							<TD style="WIDTH: 74px; HEIGHT: 21px">Execution Date From</TD>
							<TD style="WIDTH: 488px; HEIGHT: 21px"><INPUT class="inputtext" id="txtFromExeDate" onkeydown="date_onkeydown()" style="WIDTH: 90px; HEIGHT: 20px"
									type="text" maxLength="10" value="dd/mm/yyyy" name="txtFromExeDate" runat="server"></TD>
							<TD style="HEIGHT: 21px">To</TD>
							<TD style="HEIGHT: 21px"><INPUT class="inputtext" id="txtToExeDate" onkeydown="date_onkeydown()" style="WIDTH: 90px; HEIGHT: 20px"
									type="text" maxLength="10" value="dd/mm/yyyy" name="txtToExeDate" runat="server"></TD>
							<TD style="HEIGHT: 21px"></TD>
						</TR>
						<TR>
							<TD style="WIDTH: 126px; HEIGHT: 21px"><asp:label id="lblDpmStatus" runat="server">CDAS Status</asp:label></TD>
							<TD style="WIDTH: 184px; HEIGHT: 21px" colSpan="3"><SELECT id="lstDPMStatus" style="WIDTH: 153px" onchange="setStatusCombo();" name="lstDPMStatus"
									runat="server">
									<OPTION value="0" selected>--Select CDAS Status--</OPTION>
								</SELECT></TD>
							<TD style="WIDTH: 74px; HEIGHT: 21px"></TD>
							<TD style="WIDTH: 488px; HEIGHT: 21px"></TD>
							<TD style="HEIGHT: 21px"></TD>
							<TD style="HEIGHT: 21px"></TD>
							<TD style="HEIGHT: 21px"></TD>
						</TR>
						<TR>
							<TD style="WIDTH: 128px; HEIGHT: 10px" colSpan="3">Location</TD>
							<TD style="WIDTH: 182px; HEIGHT: 10px"><asp:textbox id="txtLocation" tabIndex="1" runat="server" Width="79px" CssClass="inputtext" Height="20px"
									MaxLength="6"></asp:textbox>&nbsp; <INPUT class="inputbutton" id="cmdSearchLocation" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchLocations_onclick();"
									type="button" value="..." name="Button1" runat="server"></TD>
							<TD style="WIDTH: 74px; HEIGHT: 10px">Client ID</TD>
							<TD><asp:textbox id="txtDPIDFrom" tabIndex="1" runat="server" Width="72px" CssClass="inputtext" Height="20px"
									MaxLength="6"></asp:textbox><INPUT class="InputText" id="txtClientIdFrom" style="WIDTH: 62px; HEIGHT: 20px" tabIndex="1"
									type="text" maxLength="8" onchange="addZerosToLeft(this);CopyTo(this.value,'txtClientIdTo');" runat="server">&nbsp;<INPUT class="inputbutton" id="cmdSearchClientFrom" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchClient_OnClick('FROM','SM');"
									type="button" value="..." name="cmdSearchClientFrom" runat="server"></TD>
							<TD style="HEIGHT: 10px">To</TD>
							<TD style="HEIGHT: 10px"><asp:textbox id="txtDPIDTo" tabIndex="1" runat="server" Width="78px" CssClass="inputtext" Height="20px"
									MaxLength="6"></asp:textbox><INPUT class="InputText" id="txtClientIdTo" style="WIDTH: 62px; HEIGHT: 20px" tabIndex="1"
									type="text" maxLength="8" runat="server">&nbsp;<INPUT class="inputbutton" id="cmdSearchClientTo" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchClient_OnClick('TO','SM');"
									type="button" value="..." name="cmdSearchClientTo" runat="server"></TD>
							<TD style="HEIGHT: 10px"></TD>
						</TR>
						<TR>
							<TD style="WIDTH: 126px; HEIGHT: 7px">Branch Code</TD>
							<TD style="WIDTH: 184px; HEIGHT: 7px" colSpan="3"><asp:textbox id="txtBranch" tabIndex="1" runat="server" Width="79px" CssClass="inputtext" Height="20px"
									MaxLength="2"></asp:textbox>&nbsp; <INPUT class="inputbutton" id="cmdBranchSearch" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchBranch_onclick();"
									type="button" value="..." name="cmdBranchSearch" runat="server">&nbsp;</TD>
							<TD style="WIDTH: 74px; HEIGHT: 7px">Entry By</TD>
							<TD style="WIDTH: 488px; HEIGHT: 7px"><asp:textbox id="txtEntryBy" tabIndex="1" runat="server" Width="79px" CssClass="inputtext" Height="20px"
									MaxLength="6"></asp:textbox>&nbsp;<INPUT class="inputbutton" id="cmdEntryBy" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchUsers_onclick();"
									type="button" value="..." name="cmdEntryBy" runat="server"></TD>
							<TD style="WIDTH: 184px; HEIGHT: 7px"></TD>
						</TR>
						<TR>
							<TD style="WIDTH: 876px" colSpan="6"></TD>
							<TD align="right" colSpan="3"></TD>
							<TD align="right"></TD>
						</TR>
						<TR>
							<TD style="HEIGHT: 5px" colSpan="10"><INPUT id="chkOnlyHighValue" type="checkbox" name="chkOnlyHighValue" runat="server">&nbsp;Only&nbsp;High 
								Value&nbsp;Instructions&nbsp;&nbsp;<INPUT id="chkCDASOnly" type="checkbox" name="chkCDASOnly" runat="server">
								Only&nbsp;CDAS Instructions<INPUT id="hdnWarning" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
									name="hdnWarning"></TD>
							<TD style="HEIGHT: 5px"></TD>
						</TR>
						<TR>
							<TD style="WIDTH: 876px" colSpan="6"><input id="chkElectronic" type="checkbox" name="chkElectronic" runat="server">&nbsp;Only 
								Electronic Instructions &nbsp;&nbsp;<input id="chkPOA" type="checkbox" name="chkPOA" runat="server">&nbsp;Only 
								POA &nbsp;</TD>
							<TD align="right" colSpan="3">&nbsp;&nbsp;&nbsp;</TD>
							<TD align="right"></TD>
						</TR>
						<TR>
							<TD style="WIDTH: 876px; HEIGHT: 26px" colSpan="6"><input id="chkDisplayWarnings" type="checkbox" name="chkDisplayWarnings" runat="server">
								Display 
								Warning&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 
								&nbsp;<input id="chkDisplayOnlyWarnings" type="checkbox" name="chkDisplayOnlyWarnings" runat="server">&nbsp;Display 
								Only Warning Records</TD>
							<TD style="HEIGHT: 26px" align="right" colSpan="3"></TD>
							<TD style="HEIGHT: 26px" align="right"></TD>
						</TR>
						<TR>
							<TD style="WIDTH: 126px">Instruction&nbsp;Type</TD>
							<TD style="HEIGHT: 26px" colSpan="9"><asp:checkboxlist id="chblstInstType" runat="server" Width="128px" Height="16px" RepeatDirection="Horizontal">
									<asp:ListItem Value="D">Digi</asp:ListItem>
									<asp:ListItem Value="N">Non Digi</asp:ListItem>
								</asp:checkboxlist></TD>
						</TR>
						<TR>
							<TD style="HEIGHT: 26px" colSpan="9">Warning&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
								<input class="inputtext" id="txtWarnings" style="WIDTH: 90px; HEIGHT: 20px" type="text"
									name="txtWarnings" runat="server">&nbsp;<input class="inputbutton" id="cmdWarnings" style="WIDTH: 20px; HEIGHT: 20px" onclick="ShowWarnings();"
									type="button" value="..." name="cmdWarnings">&nbsp;<input class="inputtext" id="txtDisplayWarning" style="WIDTH: 368px; HEIGHT: 20px" type="text"
									size="56" name="txtDisplayWarning">
							</TD>
							<TD style="HEIGHT: 26px"></TD>
						</TR>
						<TR>
							<TD style="HEIGHT: 14px" colSpan="5"><INPUT id="txthdnDpmStatus" style="DISPLAY: none; WIDTH: 10px; HEIGHT: 19px" type="text"
									size="1" name="txthdnDpmStatus" runat="server"><INPUT id="txthdnInstCode" style="DISPLAY: none; WIDTH: 10px; HEIGHT: 19px" type="text"
									size="1" name="txthdnInstCode" runat="server"></TD>
							<TD style="HEIGHT: 14px" align="right" colSpan="3"><asp:button id="cmdView" accessKey="v" runat="server" Width="80px" CssClass="inputbutton" Height="20px"
									Text="View Report"></asp:button>&nbsp;<INPUT class="inputButton" id="cmdConfig" style="WIDTH: 80px; HEIGHT: 20px" accessKey="f"
									onclick="configOnclick()" type="button" value="Configure" name="cmdConfig"> <INPUT class="inputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="C"
									onclick="cmdClearOnclick()" type="button" value="Clear" name="cmdClear"></TD>
							<TD style="HEIGHT: 14px" align="right"></TD>
						</TR>
						<TR>
							<TD style="WIDTH: 268px" align="right" colSpan="4"><INPUT id="hdnTopMargin" style="WIDTH: 25px; HEIGHT: 19px" type="hidden" maxLength="2"
									size="1" value="2" name="hdnTopMargin" runat="server"> <INPUT id="hdnCharsPerRow" style="WIDTH: 27px; HEIGHT: 19px" type="hidden" maxLength="2"
									size="1" value="125" name="hdnCharsPerRow" runat="server"> <INPUT id="hdnPrintedStny" style="WIDTH: 24px; HEIGHT: 19px" type="hidden" maxLength="2"
									size="1" value="N" name="hdnPrintedStny" runat="server"> <INPUT id="hdnLinesPerPage" style="WIDTH: 29px; HEIGHT: 19px" type="hidden" maxLength="2"
									size="1" value="70" name="hdnLinesPerPage" runat="server"> <INPUT id="hdnLeftMargin" style="WIDTH: 21px; HEIGHT: 19px" type="hidden" maxLength="2"
									size="1" value="2" name="hdnLeftMargin" runat="server">&nbsp; <INPUT id="hdnFormFeed" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
									value="N" name="hdnFormFeed" runat="server"> <INPUT id="hdnRightMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
									size="1" value="0" name="hdnRightMargin" runat="server"> <INPUT id="hdnBottomMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
									size="1" value="0" name="hdnBottomMargin" runat="server"><INPUT id="DisplayType" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
									value="VIEW" name="DisplayType" runat="server">
							</TD>
							<TD style="WIDTH: 268px" align="right"></TD>
						</TR>
					</TABLE>
				</P>
				&nbsp; <IFRAME style="DISPLAY: none" name="tmpFrame"></IFRAME>
			</form>
		</DIV>
		<DIV id="WarningCodeDialog" onmouseleave="WarningCodeDialog_onmouseleave();" style="Z-INDEX: 102; LEFT: 200px; VISIBILITY: hidden; OVERFLOW: auto; POSITION: absolute; TOP: 10px; BACKGROUND-COLOR: gainsboro">
			<table id="tblWarningCode">
				<tr>
					<th>
						<font color="#00000">Select Code </font>
					</th>
				</tr>
			</table>
		</DIV>
	</body>
</HTML>
