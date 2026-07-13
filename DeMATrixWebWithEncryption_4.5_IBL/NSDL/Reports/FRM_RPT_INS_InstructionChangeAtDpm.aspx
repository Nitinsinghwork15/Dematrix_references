<%@ Page language="c#" Codebehind="FRM_RPT_INS_InstructionChangeAtDpm.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.Reports.FRM_RPT_INS_InstructionChangeAtDpm" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>FRM_RPT_INS_InstructionChangeAtDpm</title>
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
		
		function lstInstructionCode_onchange()
		{
		  try
		  {
			var inst_code = document.all("lstInstructionCode").value;
			var businessdate=window.parent.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;
		  }
		  catch(e){}
			if((inst_code == 'A')|| (inst_code == 'B')|| (inst_code == 'W'))
			{
				document.all("hdnCharsPerRow").value = 100;
				document.all("txtFromExeDate").disabled = true;
				document.all("txtToExeDate").disabled = true;				
				if(document.all("txtFromBusinessDate").value == "dd/mm/yyyy")
					document.all("txtFromBusinessDate").value = businessdate ;
				if(document.all("txtToBusinessDate").value == "dd/mm/yyyy")
					document.all("txtToBusinessDate").value = businessdate ;
				document.all("txtFromExeDate").value = "dd/mm/yyyy" ;
				document.all("txtToExeDate").value = "dd/mm/yyyy" ;
			}
			else
			{
				
				document.all("hdnCharsPerRow").value = 120;
				document.all("txtFromExeDate").disabled = false;
				document.all("txtToExeDate").disabled = false;
		
				if(document.all("txtFromExeDate").value == "dd/mm/yyyy")
					document.all("txtFromExeDate").value = businessdate ;
				if(document.all("txtToExeDate").value == "dd/mm/yyyy")
					document.all("txtToExeDate").value = businessdate ;
				document.all("txtFromBusinessDate").value = "dd/mm/yyyy" ;
				document.all("txtToBusinessDate").value = "dd/mm/yyyy" ;
			}		
			
		}
		function cmdClearOnclick()
		{		
			document.all("txtBranch").value="";
			document.all("lstInstructionCode").selectedIndex = 0;
			document.all("lstStatus").selectedIndex  =  0;
			document.all("txtLocation").value =  "";
			document.all("txtFromBusinessDate").value =  "dd/mm/yyyy";
			document.all("txtToBusinessDate").value =  "dd/mm/yyyy";
			document.all("txtFromExeDate").value = "dd/mm/yyyy" ;  
			document.all("txtToExeDate").value =  "dd/mm/yyyy" ;
			document.all("txtFromClient").value="";
			document.all("txtToClient").value="";
			document.all("txtUserId").value="";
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
		
		function cmdSearchBranch_onclick()
		{
			var oArg = null;
			var retVal = window.showModalDialog("../FrameBranchHelpList.htm",oArg);			
			if (retVal != null)
				{				
					document.all("txtBranch").value =retVal.BranchCode;
				}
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
		
		
		/*function submitMe()
		{
			var retVal = false;
			
			var sFromDate = document.all("txtFromBusinessDate").value;
			var sToDate = document.all("txtToBusinessDate").value;
			var sFromClient = document.all("txtFromClient").value;
			var sToClient = document.all("txtToClient").value;
			var sFromExeDate=document.all("txtFromExeDate").value; 
			var sToExeDate=document.all("txtToExeDate").value; 
			
				if(sFromDate =="dd/mm/yyyy" && sToDate=="dd/mm/yyyy")
					{
						var inst_code = document.all("lstInstructionCode").value;
						if((inst_code == 'A')|| (inst_code == 'B')|| (inst_code == 'W'))
						{
							alert("Enter Business Date");
							return false;
						}
						if(sFromExeDate =="dd/mm/yyyy" && sToExeDate=="dd/mm/yyyy")
						{
							alert("Enter either Business Date or Execution Date");				 
							return false;
						}					
					}
			 
			
			if(sFromDate =="dd/mm/yyyy" && sToDate=="dd/mm/yyyy" && 
				sFromExeDate =="dd/mm/yyyy" && sToExeDate=="dd/mm/yyyy" )
				{ 
				    alert("Enter either Business Date or Execution Date");
					return false;
					
				}
				
			
			if(	 ((sFromClient.length==0) && (sToClient.length!=0)) ||
			 ((sFromClient.length!=0) && (sToClient.length==0))) 
			{
				alert("Enter Valid Client Range");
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
			
			
			
			if(sFromDate !="dd/mm/yyyy" && sToDate!="dd/mm/yyyy")
			{ 			  
			if(!ValidateBusinessDate(sFromDate,sToDate))
				 return false;
			}
			sFromDate=document.all("txtFromExeDate").value; 
			sToDate=document.all("txtToExeDate").value;  
			if(!ValidateExeDate(sFromDate,sToDate))
				return false;
			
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
		
		function ValidateExeDate(sFromDate,sToDate)
		{			
			retVal = isDate(sFromDate,"dd-MM-yyyy") 
				&& isDate(sToDate,"dd-MM-yyyy");
					
			if(retVal) 
			{
			var retValCompare = compareDates(sFromDate,sToDate);
				if(!retValCompare)
				{
				alert("From Date is greater than To Date.");
				return(false);
				}
			}			
			return(true);
			
		}
		
		function ValidateBusinessDate(sFromDate,sToDate)
		{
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
				alert("From Date is greater than To Date.");
				return(retValCompare);
				}
				
				var DateDiff;
				DateDiff=getDateDiff(sFromDate,sToDate);  
				if(DateDiff > 7)
				{
				alert("Date difference can not be greater than 7 days");
				return(false);
				}
				return(true);
				
			}
			
			return(retVal);
			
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
				
				if (e.name == "txtFromClient" 
					|| e.name == "txtToClient" 
					)
				{   
					e.onkeypress = new Function ("eventHandler('NUMBER')");		
				}        
			}
			return true;
		}
		
	function cmdSearchUsers_onclick()
    {
	var retVal;
	retVal = window.showModalDialog("../../Core/frameUserList.htm"); 
	
	if(retVal == null)
		return;
	
	 document.all("txtUserId").value=retVal.UserId;
     }
		
		function SetBusinessDate()
		{		
		var businessdate=window.parent.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;
		//if(document.all("txtFromBusinessDate").value == "dd/mm/yyyy")
		//	document.all("txtFromBusinessDate").value = businessdate ;
		//if(document.all("txtToBusinessDate").value == "dd/mm/yyyy")
		//	document.all("txtToBusinessDate").value =businessdate ;
		if(document.all("txtFromExeDate").value == "dd/mm/yyyy")
			document.all("txtFromExeDate").value = businessdate ;
		if(document.all("txtToExeDate").value == "dd/mm/yyyy")
			document.all("txtToExeDate").value =businessdate ;
		}
		
		function cmdSearchClient_OnClick(Dest)
		{ 
			var retVal; 
			retVal = window.showModalDialog("../FrameBOClientHelpList.htm"); 
			if (retVal != null && Dest == "FROM")
			{				
				document.all("txtFromClient").value=retVal.ClientId;
			}
			else if (retVal != null && Dest == "TO")
				document.all("txtToClient").value=retVal.ClientId;
			return;
		}
		</script>
	</HEAD>
	<body leftMargin="30" topMargin="2" onload="addhandlers(document.all);SetBusinessDate();chkDispOnlyWarn_onClick()">
		<form id="FRM_RPT_INS_InstructionChangeAtDpm" method="post" runat="server">
			<table>
				<TR>
					<TD><asp:label id="lblTitle" runat="server" CssClass="pagetitle" Width="264px"> Instruction Punched At DPM</asp:label></TD>
				</TR>
				<TR>
					<TD><asp:label id="lblMsg" runat="server" Width="199px" ForeColor="Black"></asp:label></TD>
				</TR>
			</table>
			<TABLE id="Table1" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; WIDTH: 592px; BORDER-BOTTOM: 1px solid; HEIGHT: 168px"
				cellSpacing="0" cellPadding="1" width="592" border="0">
				<TR>
					<TD style="WIDTH: 52px">Instr Code&nbsp;</TD>
					<TD style="WIDTH: 197px"><SELECT id="lstInstructionCode" style="WIDTH: 167px" onchange="lstInstructionCode_onchange()"
							name="lstInstructionCode" runat="server">
							<OPTION selected></OPTION>
						</SELECT></TD>
					<TD>Business Date From</TD>
					<TD style="WIDTH: 89px"><INPUT class="inputtext" id="txtFromBusinessDate" onkeydown="date_onkeydown()" style="WIDTH: 78px; HEIGHT: 20px"
							type="text" maxLength="10" size="7" value="dd/mm/yyyy" runat="server"><font color="red">*</font>
					</TD>
					<TD style="WIDTH: 17px">To</TD>
					<TD><INPUT class="inputtext" id="txtToBusinessDate" onkeydown="date_onkeydown()" style="WIDTH: 78px; HEIGHT: 20px"
							type="text" maxLength="10" value="dd/mm/yyyy" runat="server"><font color="red">*</font></TD>
				</TR>
				<TR>
					<TD style="WIDTH: 52px; HEIGHT: 13px">Status</TD>
					<TD style="WIDTH: 197px; HEIGHT: 13px"><asp:dropdownlist id=lstStatus runat="server" Width="168px" DataSource="<%# oDVTransactionStatus %>" DataTextField="DESCRIPTION" DataValueField="STATUS_CODE" Height="20px">
						</asp:dropdownlist><INPUT id="hdnSessionUserId" style="WIDTH: 21px; HEIGHT: 20px" type="hidden" size="1" name="Hidden1"
							runat="server"></TD>
					<TD style="HEIGHT: 13px">Execution Date From</TD>
					<TD style="WIDTH: 89px; HEIGHT: 13px"><INPUT class="inputtext" id="txtFromExeDate" onkeydown="date_onkeydown()" style="WIDTH: 78px; HEIGHT: 20px"
							type="text" maxLength="10" value="dd/mm/yyyy" runat="server"></TD>
					<TD style="WIDTH: 17px; HEIGHT: 13px">To</TD>
					<TD style="HEIGHT: 13px"><INPUT class="inputtext" id="txtToExeDate" onkeydown="date_onkeydown()" style="WIDTH: 78px; HEIGHT: 20px"
							type="text" maxLength="10" value="dd/mm/yyyy" runat="server"></TD>
				</TR>
				<TR>
					<TD style="WIDTH: 52px">Location</TD>
					<TD style="WIDTH: 197px"><asp:textbox id="txtLocation" tabIndex="1" runat="server" CssClass="inputtext" Width="80px" Height="20px"
							MaxLength="6"></asp:textbox>&nbsp;<INPUT class="inputbutton" id="cmdSearchLocation" style="WIDTH: 20px; HEIGHT: 20px" accessKey="cmdSearchLocation"
							onclick="cmdSearchLocations_onclick();" type="button" value="..." name="Button1" runat="server"></TD>
					<TD style="HEIGHT: 26px" align="left">Client ID&nbsp;&nbsp;&nbsp;</TD>
					<td style="WIDTH: 107px"><INPUT class="inputtext" id="txtFromClient" style="WIDTH: 75px; HEIGHT: 20px" type="text"
							maxLength="8" onchange="CopyTo(this.value,'txtToClient');" size="7" name="txtFromClient" runat="server">&nbsp;<INPUT class="InputButton" id="cmdFromSearchClient" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchClient_OnClick('FROM');"
							type="button" value="..." name="cmdFromSearchClient">&nbsp;</td>
					<TD>To
					</TD>
					<td><INPUT class="inputtext" id="txtToClient" style="WIDTH: 79px; HEIGHT: 20px" type="text"
							maxLength="8" size="7" name="txtToClient" runat="server">&nbsp;<INPUT class="InputButton" id="cmdToSearchClient" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchClient_OnClick('TO');"
							type="button" value="..." name="cmdToSearchClient"></td>
				</TR>
				<TR>
					<TD style="WIDTH: 21px">Branch</TD>
					<TD style="WIDTH: 197px; HEIGHT: 15px"><INPUT class="inputtext" id="txtBranch" onblur="addZerosToLeft(this)" style="HEIGHT: 20px"
							type="text" maxLength="6" size="11" name="Text2" runat="server"> <INPUT class="inputbutton" id="cmdSearchBranch" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchBranch_onclick();"
							type="button" value="..." name="Button1" runat="server">
					<TD style="WIDTH: 107px">Entry By</TD>
					<TD style="HEIGHT: 15px"><INPUT class="InputText" id="txtUserId" style="WIDTH: 75px; HEIGHT: 20px" maxLength="8"
							size="12" name="txtUserId" runat="server">&nbsp;<BUTTON class="InputButton" id="txtSearchUser" style="WIDTH: 20px" onclick="cmdSearchUsers_onclick();"
							name="cmdSaveBtn" type="button" runat="server">...</BUTTON>&nbsp;&nbsp;</TD>
				</TR>
				<TR>
					<TD style="HEIGHT: 5px" colSpan="10"><INPUT id="chkElectronic" type="checkbox" runat="server">Only 
						Electronic Instructions&nbsp;&nbsp;<INPUT id="chkPOA" type="checkbox" runat="server">&nbsp; 
						Only POA&nbsp; <INPUT class="InputButton" id="cmdSearchUser" style="DISPLAY: none" onclick="cmdSearchUsers_onclick();"
							type="button" size="50" value="..." name="cmdSearchUser"> <INPUT id="hdnBottomMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="0" name="hdnBottomMargin" runat="server"> <INPUT id="hdnRightMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="0" name="hdnRightMargin" runat="server"> <INPUT id="hdnFormFeed" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
							value="Y" name="hdnFormFeed" runat="server">&nbsp; <INPUT id="hdnLeftMargin" style="WIDTH: 21px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="0" name="hdnLeftMargin" runat="server"> <INPUT id="hdnLinesPerPage" style="WIDTH: 29px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="75" name="hdnLinesPerPage" runat="server"> <INPUT id="hdnPrintedStny" style="WIDTH: 24px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="N" name="hdnPrintedStny" runat="server"> <INPUT id="hdnCharsPerRow" style="WIDTH: 27px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="130" name="hdnCharsPerRow" runat="server"> <INPUT id="hdnTopMargin" style="WIDTH: 25px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="0" name="hdnTopMargin" runat="server"> <INPUT id="DisplayType" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
							value="VIEW" name="DisplayType" runat="server"></TD>
				</TR>
				<TR>
					<TD style="HEIGHT: 11px" colSpan="6"><input id="chkDisplayWarnings" type="checkbox" name="chkDisplayWarnings" runat="server"
							onclick="chkDispWarn_onClick();">Display Warning&nbsp;&nbsp;&nbsp; 
						&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &nbsp; <input id="chkDisplayOnlyWarnings" type="checkbox" name="chkDisplayOnlyWarnings" runat="server"
							onclick="chkDispOnlyWarn_onClick();">&nbsp; Display Only Warning Records
					</TD>
				</TR>
				<TR>
					<TD style="HEIGHT: 11px" colSpan="6"><INPUT id="chkWithoutSlipNo" onclick="chkDispWarn_onClick();" type="checkbox" name="chkWithoutSlipNo"
							runat="server">Instructions without Slip No</TD>
				</TR>
				<TR>
					<TD style="DISPLAY:none" colSpan="6">Warning <input class="InputText" id="txtWarnings" style="WIDTH: 79px; HEIGHT: 20px" type="text"
							name="txtWarnings" runat="server">&nbsp;<input id="cmdWarnings" disabled type="button" value="..." name="cmdWarnings" class="InputButton"
							style="WIDTH: 20px; HEIGHT: 20px"> <input class="InputText" id="txtDisplayWarning" style="WIDTH: 400px; HEIGHT: 20px" disabled
							type="text" size="61" name="txtDisplayWarning" runat="server">
					</TD>
				</TR>
				<TR>
					<td align="right" colSpan="6"><asp:button id="cmdView" accessKey="v" runat="server" CssClass="inputbutton" Width="80px" Height="20px"
							Text="View Report"></asp:button>&nbsp; <INPUT class="inputButton" id="cmdConfig" style="WIDTH: 80px; HEIGHT: 20px" accessKey="f"
							onclick="configOnclick()" type="button" value="Configure" name="cmdConfig"> <INPUT class="inputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="C"
							onclick="cmdClearOnclick()" type="button" value="Clear" name="cmdClear"></td>
				</TR>
			</TABLE>
			&nbsp;<iframe style="DISPLAY: none" name="framex"></iframe>
		</form>
	</body>
</HTML>
