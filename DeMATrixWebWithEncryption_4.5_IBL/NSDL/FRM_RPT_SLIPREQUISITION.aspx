<%@ Page language="c#" Codebehind="FRM_RPT_SLIPREQUISITION.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.FRM_RPT_SLIPREQUISITION" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>SlipRequisition</title>
		<meta content="False" name="vs_showGrid">
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/tabsheet.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<script>
		
		function ClearFilter()
		{
	
	        var businessdate = window.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;
			document.all("txtLocation").value ="";
			document.all("txtSearchRequesterId").value=""; 
			document.all("txtRecievedOnFrom").value=businessdate; 
			document.all("txtRecievedOnTo").value=businessdate;
			document.all("ddlInstCodeSearch").selectedIndex= 0; 
			document.all("txtLocationName").value=""; 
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
				oArg.printedStationary = document.all("hdnPrintedStny").value ;
				oArg.bottomMargin = document.all("hdnBottomMargin").value ;				
				oArg.RightMargin = document.all("hdnRightMargin").value ;
				oArg.formFeed = document.all("hdnFormFeed").value  ;								
				oArg.DisplayType= document.all("DisplayType").value;							
				oArg.colPerLineMax = 100; 
				oArg.linesPerPageMax = 50 ;				
				oArg.topMarginMax  = 5;					 
				oArg.leftMarginMax = 5;	
				// new 		 			
				oArg.leftMarginMax = 15;													
				oArg.bottomMarginMax = 11 ;
				oArg.RightMarginMax = 15;
				
				
				oArg.colPerLineMin = 85; 
				oArg.linesPerPageMin = 75 ;				
				oArg.topMarginMin = 0;					 
				oArg.leftMarginMin = 0;							
				oArg.bottomMarginMin= 0 ;
				oArg.RightMarginMin = 0;				
							  								
				var oRetValue = window.showModalDialog("../core/POP_RPT_Config.aspx",oArg,"dialogWidth:400px;dialogHeight:300px");
				SetReportConfig(oRetValue);
				document.all("DisplayType").value=oRetValue.DisplayType;
			}
			else
			{
				oArgType.ExportType=document.all("ExportType").value;
				var oReturnValue= window.showModalDialog("../nsdl/RPT_ExportType.aspx",oArgType,"dialogWidth:400px;dialogHeight:300px");
				document.all("ExportType").value= oReturnValue.ExportType;
				document.all("DisplayType").value= oReturnValue.Download;
			}
							  								
		}
	
	
		function optPOA_Click(bFlag)
		{
			document.all("txtRequesterId").onkeypress = new Function ("eventHandler('SLIP')") ; 
			document.all("txtRequesterId").maxLength = 16;
		}
		function optClient_Click(bFlag)
		{
			document.all("txtRequesterId").onkeypress = new Function ("eventHandler('NUMBER')") ; 
			document.all("txtRequesterId").maxLength = 8;
		}
		// added by jigar on 13-dec-2005
		function getSignatureClientId()
		{
			return document.all("txtRequesterId").value;
		}
		//end	
		function cmdSearchLocations_onclick() 
		{
			var sUserId;
			var retVal;
			retVal = window.showModalDialog("../Core/frameLocationHelpList.htm"); 
	
			if(retVal == null)
			return;
			if(retVal != null)
			{	
			document.all("txtLocation").value=retVal.LocationId; 
			document.all("txtLocationName").value=retVal.LocationName; 
			}
 
        }
		function SetControlFocus(ctrl)
		{
		if(trim(document.all(ctrl.id).value).length==0)
			document.all(ctrl.id).value="";
		}
		
		function SetBlankValue(ctrl) 
		{
		var txt =document.all(ctrl.id).value;
		
		if(trim(txt).length==0)
			document.all(ctrl.id).value="         ";
		}
		
		function body_onload()
		{
			
			var businessdate = window.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;
			
			//document.all("txtRecievedOnFrom").value =  businessdate ;
			//document.all("txtRecievedOnTo").value= businessdate;
			
			if(document.all("txtRecievedOnFrom").value =="dd/mm/yyyy")
				document.all("txtRecievedOnFrom").value = businessdate ;
			if(document.all("txtRecievedOnTo").value =="dd/mm/yyyy")
				document.all("txtRecievedOnTo").value= businessdate ;
			
		}
	
	function cmdSearchSlipBookRequests_onclick() 
	{
	 var retVal;
	retVal = window.showModalDialog("../NSDL/FrameInwardSlipsHelpList.htm"); 
	if(retVal != null)
	{
	
	}
	
	}

	function chkNoOfBooks()
	{
		var instcode = document.all("ddlInstCode").value;
		
		if(instcode == "A" || instcode =="B" || instcode =="W")
		{
		 document.all("txtNoOfBooks").value = "01";	
		 event.keyCode = 0;
		}
	}

	
	
		
	function validateEntry(cmdFlag) 
	{	
	   var BusinessDate = window.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;
         
	   var RecdFDate = document.all("txtRecievedOnFrom").value.substring(0,10);			 
	   var RecdTDate = document.all("txtRecievedOnTo").value.substring(0,10);
	   var ReqID = document.all("txtSearchRequesterId").value;			 
	   var sErrors="";
	   
	   if(RecdFDate=="dd/mm/yyyy" && RecdTDate=="dd/mm/yyyy" && ReqID=="") 
	        sErrors = "Either Selection of Date Or Requester Id Mandatory";
		
	
	  if(RecdFDate!="dd/mm/yyyy" || RecdTDate!="dd/mm/yyyy")	
	  {
		if(!ValidateDate(RecdFDate))
					sErrors = sErrors + "Invalid From Date";
					
		  
		if((isDate(RecdFDate,'dd/mm/yyyy')) < isDate(BusinessDate,'dd/mm/yyyy'))
			sErrors = sErrors + "From Date Must be Greater than Business Date";			
	        
	        
	 		
	 		if(document.all("txtRecievedOnTo").value == "")
	 		{
	 			sErrors = sErrors + "\n"  + "Invalid To Received on Date";
	 		}
	 		else if(!isDate(RecdTDate,"dd/MM/yyyy"))
			{
				sErrors = sErrors + "\n"  + "Invalid TO Received on Date";
			
			}
	 		else
	 		{
 				if(!compareDates(RecdTDate,BusinessDate))
 				{
 		    		sErrors = sErrors + "\n"  + "Invalid To Received on Date, future date not allowed";
 				}
 			}
 		}
	 	

		if(sErrors == "")
		{
			return true;
		}
		else
		{
			alert(sErrors);
			RecdOnDateTime = document.all("txtRecievedOnFrom").value;
			document.all("txtRecievedOnFrom").value =  BusinessDate  ;
			document.all("txtRecievedOnTo").value =  BusinessDate  ;
			return false;
		}
	}


	function cmdNew_Click()
	{
	document.all("txtRequesterId").value='';
	document.all("txtNoOfBooks").value='01';
	document.all("txtBookSize").value='';
	document.all("txtInstType").style.display="none";
	document.all("txtInstType").style.visibility="hidden";
	document.all("ddlInstCode").style.visibility="visible";
	document.all("ddlInstCode").style.display="block";
	document.all("txtInstType").value='';
	document.all("txtReceivedOn").value='';
	document.all("cmdSave").disabled=false;
	try{
	document.all("cmdDelete").disabled="disabled";
	document.all("cmdUpdate").disabled="disabled";
	}
	catch(e){}
	}
	
	////
	function addhandlers(f)
 {
      for(var i = 0; i < f.length; i++)
      {
         var e = f[i];      
         if(e.type=="text")
         {
         //SetBlankValue(e);
       //  e.onfocus = new Function ("SetControlFocus(this)") ;	
       //  e.onblur = new Function ("SetBlankValue(this)") ;	
         }
         
        // Dates        
        if (e.name == "txtRecievedOnFrom" ||
			e.name == "txtRecievedOnTo" )
			{   
				e.onkeydown = new Function("date_onkeydown();");			
			}        
        // numbers  
        
        else if(e.name == "txtLocation" || e.name == "txtSearchRequesterId")
		{
			e.onkeypress = new Function ("eventHandler('NUMBER', '')") ;
		}  
			     
	}		      
		 return true ;
}
	/////
	
document.onkeydown = function(){

if(window.event && window.event.keyCode == 116) 
        { // Capture and remap F5
	window.event.keyCode = 505;
  	}

if(window.event && window.event.keyCode == 505) 
        { // New action for F5
	//alert('F5 key was pressed');
	return false; 
        // Must return false or the browser will refresh anyway
	}
}
	
	/*		function cmdDelete_OnClick()
			{
				var RetVal = confirm("Are you sure, you want to delete an entry");
				//alert("RetVal: "+RetVal);
				//if(
				return RetVal;
			}*/
		</script>
	</HEAD>
	<body language="javascript" onload="InitializeMenuArea();body_onload();addhandlers(document.all)">
		<DIV style="Z-INDEX: 1; LEFT: 40px; VISIBILITY: visible; WIDTH: 96.54%; POSITION: absolute; TOP: 10px; HEIGHT: 194px">
			<form id="InwardSlips" method="post" runat="server">
				<TABLE id="Table2" style="WIDTH: 100%" cellSpacing="0" cellPadding="0" align="center" border="0">
					<TR>
						<TD style="HEIGHT: 10px" align="left"><asp:label id="lblMessage" runat="server" Width="330px" ForeColor="Red">Label</asp:label></TD>
					</TR>
					<TR>
						<td><asp:label id="lblTitle" runat="server" CssClass="pageTitle" Font-Size="X-Small" Font-Bold="True"
								Width="413px">  Slip  Book Requests</asp:label>
							<TABLE style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; WIDTH: 98.19%; BORDER-BOTTOM: 1px solid; HEIGHT: 120px"
								borderColor="black">
								<TR>
									<TD>
										<TABLE id="Table3" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; WIDTH: 100%; BORDER-BOTTOM: 1px solid"
											cellSpacing="0" cellPadding="0" width="604" border="1">
											<TR>
												<TD style="HEIGHT: 14px">Instruction&nbsp;Type&nbsp; &nbsp;&nbsp;
													<asp:dropdownlist id="ddlInstCodeSearch" runat="server" Width="192px"></asp:dropdownlist></TD>
												<TD style="HEIGHT: 14px">Issue Type&nbsp;&nbsp;&nbsp;<INPUT id="rdClient" type="radio" CHECKED value="optClient" name="optIssueType1" runat="server">&nbsp;Client&nbsp;&nbsp;&nbsp;&nbsp;
													<INPUT id="rdPOA" type="radio" value="optPOA" name="optIssueType1" runat="server">
													&nbsp;POA</TD>
											</TR>
											<TR>
												<TD>Requester&nbsp;Id&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; <INPUT class="InputText" id="txtSearchRequesterId" style="WIDTH: 107px; HEIGHT: 20px" type="text"
														maxLength="8" size="8" name="txtSearchRequesterId" runat="server"></TD>
												<TD align="left">Location &nbsp; <INPUT class="inputtext" id="txtLocation" style="WIDTH: 110px; HEIGHT: 20px" type="text"
														maxLength="6" onchange="ClearDescription('txtLocationName');" size="13" name="txtLocation" runat="server">
													<INPUT class="inputbutton" id="cmdSearchLocations" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchLocations_onclick()"
														type="button" value="..." name="cmdSearchLocations" runat="server"> <INPUT class="inputtext" id="txtLocationName" style="WIDTH: 124px; HEIGHT: 20px" readOnly
														type="text" maxLength="15" size="15" name="txtLocationName" runat="server">&nbsp;</TD>
											</TR>
											<TR>
												<TD>Recvd.&nbsp;Date From&nbsp;&nbsp;&nbsp;<INPUT class="InputText" id="txtRecievedOnFrom" style="WIDTH: 81px; HEIGHT: 20px" type="text"
														maxLength="10" size="8" value="dd/mm/yyyy" name="Text1" runat="server"> To <INPUT class="InputText" id="txtRecievedOnTo" style="WIDTH: 82px; HEIGHT: 20px" type="text"
														maxLength="10" size="8" value="dd/mm/yyyy" name="Text2" runat="server"></TD>
												<td>Status&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<SELECT id="lstsStatus" style="WIDTH: 118px" tabIndex="12" name="lstStatus" runat="server">
														<OPTION value="ALL" selected>ALL</OPTION>
														<OPTION value="Y">Issued</OPTION>
														<OPTION value="N">Pending</OPTION>
													</SELECT></td>
												<TD align="right" colSpan="2">&nbsp;&nbsp;</TD>
											</TR>
											<TR>
												<TD style="HEIGHT: 11px" colSpan="2"><INPUT id="ExportType" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
														value="PDF" name="ExportType" runat="server"><INPUT id="hdnLeftMargin" style="WIDTH: 14px; HEIGHT: 19px" type="hidden" maxLength="2"
														size="1" value="0" name="hdnLeftMargin" runat="server"><INPUT id="hdnLinesPerPage" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
														size="1" value="75" name="hdnLinesPerPage" runat="server"><INPUT id="hdnPrintedStny" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" maxLength="2"
														size="1" value="N" name="hdnPrintedStny" runat="server"><INPUT id="hdnCharsPerRow" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
														size="1" value="95" name="hdnCharsPerRow" runat="server"><INPUT id="hdnTopMargin" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2"
														size="1" value="2" name="hdnTopMargin" runat="server"><INPUT id="hdnBottomMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
														size="1" value="0" name="hdnBottomMargin" runat="server"><INPUT id="hdnRightMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
														size="1" value="0" name="hdnRightMargin" runat="server"><INPUT id="hdnFormFeed" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
														value="Y" name="hdnFormFeed" runat="server"><INPUT id="DisplayType" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
														value="VIEW" name="DisplayType" runat="server">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</TD>
											</TR>
											<TR>
												<TD align="right" colSpan="2"><asp:checkbox id="chkTextFile" runat="server" Width="68px" Text="Text File" Checked="True" Enabled="False"></asp:checkbox><asp:button id="cmdView" accessKey="V" runat="server" CssClass="inputbutton" Width="80px" Height="20px"
														Text="View Report"></asp:button>&nbsp;<INPUT class="inputButton" id="cmdConfig" style="WIDTH: 80px; HEIGHT: 20px" accessKey="F"
														onclick="configOnclick()" type="button" value="Configure" name="cmdConfig">&nbsp;<INPUT class="inputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="C"
														onclick="ClearFilter()" type="button" value="Clear" name="cmdClear">&nbsp;<INPUT id="hdnSessionUserId" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="hdnSessionUserId"
														runat="server"></TD>
											</TR>
										</TABLE>
									</TD>
								</TR>
							</TABLE>
						</td>
					</TR>
				</TABLE>
			</form>
		</DIV>
	</body>
</HTML>
