<%@ Page language="c#" Codebehind="FRM_RPT_INS_ScannedInwardSlip.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.FRM_RPT_INS_ScannedInwardSlip" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
  <HEAD>
		<title>FRM_RPT_INS_ScannedInwardSlip</title>
<meta content="Microsoft Visual Studio 7.0" name=GENERATOR>
<meta content=C# name=CODE_LANGUAGE>
<meta content=JavaScript name=vs_defaultClientScript>
<meta content=http://schemas.microsoft.com/intellisense/ie5 name=vs_targetSchema><LINK href="css/eDPBOSS.css" type=text/css rel=stylesheet ><LINK href="css/menu.css" type=text/css rel=stylesheet ><LINK href="css/tabsheet.css" type=text/css rel=stylesheet >
<SCRIPT language=Javascript src="../core/scripts/maskcontrols.js"></SCRIPT>

<SCRIPT language=Javascript src="../core/scripts/util.js"></SCRIPT>

<SCRIPT language=Javascript src="../core/scripts/menu.js"></SCRIPT>

<SCRIPT language=Javascript src="../nsdl/scripts/util.js"></SCRIPT>

<script language=javascript>
		 
	function cmdClear_onclick()
		{		
			document.all("txtLocation").value = ""  ;
			document.all("txtLocationName").value = ""  ;
			document.all("txtCliFrom").value = ""  ;
			document.all("txtCliTo").value = ""  ;  
			document.all("lstInstructionCode").selectedIndex = 0;
			document.all("txtFromDate").value ="dd/mm/yyyy" ;
			document.all("txtToDate").value  ="dd/mm/yyyy";
			document.all("txtExeFrom").value ="dd/mm/yyyy" ;
			document.all("txtExeTo").value  ="dd/mm/yyyy";
			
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
				document.all("txtLocationName").value=retVal.LocationName; 
			}
 
        }
        
 		function submitMe()
			{
				var retVal = false;
				var sError="";
				var FromDate = document.all("txtFromDate").value;
				var ToDate = document.all("txtToDate").value;
				var sFromExe = document.all("txtExeFrom").value;
				var sToExe = document.all("txtExeTo").value;

			if(
			   ((FromDate == 'dd/mm/yyyy') && (ToDate == 'dd/mm/yyyy')) && 
			   ((sFromExe == 'dd/mm/yyyy') && (sToExe == 'dd/mm/yyyy'))
			  )
			sError = sError + "Missing Search Filter  Date \n";

			if(!ValidateDate(FromDate))
				sError = sError + "Invalid Serach Filter From Date \n";
					
			if(!ValidateDate(ToDate))
				sError = sError + "Invalid Serach Filter To Date \n";			

			if(!ValidateDate(sFromExe))
				sError = sError + "Invalid Serach Filter Execution From Date \n";
					
			if(!ValidateDate(sToExe))
				sError = sError + "Invalid Serach Filter Execution To Date \n";	
						
		
			if((sFromExe=="dd/mm/yyyy" && sToExe!= "dd/mm/yyyy") || (sToExe=="dd/mm/yyyy" && sFromExe!= "dd/mm/yyyy"))
			{
				sError = sError +"Enter Valid Execution Date Range \n";
			}
				
			if((FromDate=="dd/mm/yyyy" && ToDate!= "dd/mm/yyyy") || (ToDate=="dd/mm/yyyy" && FromDate!= "dd/mm/yyyy"))
			{
				sError = sError +"Enter Valid Date Range \n";
			}

			if((isDate(FromDate,'dd/mm/yyyy')) && isDate(ToDate,'dd/mm/yyyy'))		
			{
				if(!compareDates(FromDate,ToDate))
				{
				sError = sError +"To Date Must be Greater than From Date \n";
				
				}
			}
			
			if((isDate(sFromExe,'dd/mm/yyyy')) && isDate(sToExe,'dd/mm/yyyy'))		
			{
				if(!compareDates(sFromExe,sToExe))
				{
				sError = sError +"Execution To Date Must be Greater than Execution From Date \n";
				
				}
			}
			
			/*	if(sFromDate == "dd/mm/yyyy" || sToDate == "dd/mm/yyyy") 
				{
				
					if(sFromExe == "dd/mm/yyyy" || sToExe == "dd/mm/yyyy") 
					{
						retVal=false;
						alert("Invalid Date Range");
						return retVal;
					}
					else
					{	
						retVal=true;
					}
				}
				else
				{			
				retVal = isDate(sFromDate,"dd/MM/yyyy") 
					&& isDate(sToDate,"dd/MM/yyyy");		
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
				alert(1);

				retVal = isDate(sFromExe,"dd/MM/yyyy") 
					&& isDate(sToExe,"dd/MM/yyyy");		
			
				if(!retVal) 
				{
					alert("Enter valid Execution date range")
				}
				if(retVal) 
				{
				var retValCompare = compareDates(sFromExe,sToExe);
				ALERT(retValCompare);
					if(!retValCompare)
					{
					alert("Error, Execution From Date is greater than Execution To Date.");
					return(retValCompare);
					}
				}
				
				return(retVal);**/
			if(sError != "")
			{
				alert(sError);
				return false;
			}
			else
			{
			return true;
			}
			
			return false;
			}
			
function addhandlers(f)
{
      for(var i = 0; i < f.length; i++)
      {
         var e = f[i];      
         
        // Dates       
           
        if (e.name == "txtFromDate" || e.name == "txtToDate" || e.name =="txtExeFrom" || e.name == "txtExeTo")
			{        
				e.onkeydown = new Function("date_onkeydown();");								
			}
			if(e.name == "txtFromClientDPID" 
					|| e.name == "txtCliFrom"
					|| e.name == "txtToClientDPID"
					|| e.name == "txtCliTo"
					|| e.name == "txtLocation" 
					)
				{
				e.onkeypress = new Function ("eventHandler('NUMBER')") ;	
				} 
			      
		}  
		 return true ;
		 
}

function chkAllNonHO_OnClock()
{

	if(document.getElementById("chkAllNonHO").checked==true)
	{
		document.all("txtLocation").disabled=true;
		document.all("cmdSearchLocations").disabled=true;
		document.all("txtLocation").value ="";
	}
	else
	{
		document.all("txtLocation").disabled=false;
		document.all("cmdSearchLocations").disabled=false;
	}

}

		</script>
</HEAD>
<body language=javascript onload=InitializeMenuArea();addhandlers(document.all) ms_positioning="GridLayout">
<DIV style="Z-INDEX: 101; LEFT: 50px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 5px">
<form id=FRM_RPT_INS_ScannedInwardSlip method=post target=rptFrame runat="server">
<table>
  <TR>
    <TD><asp:label id=lblTitle runat="server" Width="264px" CssClass="pagetitle">Inward Slips Report</asp:label></TD></TR>
  <TR>
    <TD><asp:label id=lblMessage runat="server" Width="131px" CssClass="LabelError"></asp:label><INPUT id=hdnSessionUserId style="WIDTH: 16px; HEIGHT: 19px" type=hidden size=1 
      name=hdnSessionUserId 
runat="server"></TD></TR></TABLE>
<TABLE id=Table1 
style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; BORDER-BOTTOM: 1px solid; HEIGHT: 219px" 
cellSpacing=0 cellPadding=1 width="90%" border=0>
  <TR>
    <TD style="WIDTH: 125px">Location</TD>
    <TD><INPUT class=inputtext id=txtLocation 
      style="WIDTH: 90px; HEIGHT: 20px" type=text maxLength=6 
      onchange="ClearDescription('txtLocationName');" size=9 name=txtLocation 
       runat="server">&nbsp;<INPUT class=inputbutton id=cmdSearchLocations style="WIDTH: 20px; HEIGHT: 20px" onclick=cmdSearchLocations_onclick() type=button value=... name=cmdSearchLocations runat="server">&nbsp; 
      <INPUT class=inputtext id=txtLocationName style="WIDTH: 230px; HEIGHT: 20px" readOnly type=text maxLength=50 size=33 
      name=txtLocationName 
      runat="server">&nbsp;&nbsp;&nbsp;&nbsp;<INPUT id=chkAllNonHO 
      onclick=chkAllNonHO_OnClock(); type=checkbox CHECKED name=chkAllNonHO 
       runat="server">&nbsp;ALL NON-HO Locations</TD></TR>
  <TR>
    <TD style="WIDTH: 125px; HEIGHT: 22px">Instruction</TD>
    <TD style="HEIGHT: 22px"><SELECT 
      id=lstInstructionCode style="WIDTH: 183px" name=lstInstructionCode 
       runat="server"> <OPTION selected 
        ></OPTION></SELECT></TD></TR>
  <TR>
    <TD style="WIDTH: 125px">Client Id From</TD>
    <TD><INPUT class=InputText id=txtFromClientDPID 
      style="WIDTH: 64px; HEIGHT: 20px" tabIndex=-1 readOnly maxLength=8 
      onchange=txtClientId_onChange() size=5 name=txtToClientDPID runat="server" Height="20px"> <INPUT class=inputtext 
      id=txtCliFrom style="WIDTH: 80px; HEIGHT: 20px" type=text maxLength=8 
      onchange="addZerosToLeft(this);CopyTo(this.value,'txtCliTo')" 
       runat="server">&nbsp;&nbsp;To &nbsp; <INPUT 
      class=InputText id=txtToClientDPID style="WIDTH: 64px; HEIGHT: 20px" 
      tabIndex=-1 readOnly maxLength=8 onchange=txtClientId_onChange() size=5 
      name=txtFromClientDPID runat="server" Height="20px"> 
      <INPUT class=inputtext id=txtCliTo style="WIDTH: 80px; HEIGHT: 20px" 
      type=text maxLength=8 runat="server"></TD></TR>
  <TR>
    <TD style="WIDTH: 125px; HEIGHT: 1px">Receipt Mode</TD>
    <TD style="HEIGHT: 1px"><SELECT id=lstInstRcptMode 
      onchange=lstInstRcptMode_onchange() name=lstInstRcptMode 
       runat="server"> <OPTION value=All selected 
        >All</OPTION> <OPTION value=0 
        >By Hand</OPTION> <OPTION value=1 
        >By 
      Fax</OPTION></SELECT>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 
      <input id=chkLateInst type=checkbox name=chkLateInst 
      runat="server">&nbsp; Late Instruction <INPUT id=chkavailable  type=checkbox name=chkavailable 
      runat="server">Available Slips only&nbsp;&nbsp;&nbsp; </TD></TR>
  <TR>
    <TD style="WIDTH: 125px; HEIGHT: 1px">Execution Date From</TD>
    <TD style="HEIGHT: 1px"><INPUT class=inputtext 
      id=txtExeFrom style="WIDTH: 80px; HEIGHT: 20px" type=text maxLength=10 
      value="dd/mm/yyyy" 
      runat="server">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;To <INPUT class=inputtext 
      id=txtExeTo style="WIDTH: 81px; HEIGHT: 20px" type=text maxLength=10 
      size=8 value="dd/mm/yyyy" runat="server"></TD></TR>
  <TR>
    <TD style="WIDTH: 125px; HEIGHT: 11px">Entry Date From</TD>
    <TD style="HEIGHT: 11px"><INPUT class=InputText 
      id=txtFromDate style="WIDTH: 80px; HEIGHT: 20px" type=text maxLength=10 
      size=8 value="dd/mm/yyyy" name=txtFromDate 
      runat="server">&nbsp;&nbsp;&nbsp;&nbsp; To <INPUT class=InputText 
      id=txtToDate style="WIDTH: 81px; HEIGHT: 20px" type=text maxLength=10 
      size=8 value="dd/mm/yyyy" name=txtToDate 
      runat="server">&nbsp; </TD></TR>
  <TR>
    <TD style="WIDTH: 125px; HEIGHT: 11px">Scan Status</TD>
    <TD style="HEIGHT: 11px"><SELECT id=lstScanStatus 
      style="WIDTH: 183px" name=lstScanStatus 
      runat="server"> <OPTION value=ALL selected 
        >ALL</OPTION> <OPTION value=NS 
        >Not Scanned</OPTION> <OPTION value=SN 
        >Scanned &amp; Not Authorised</OPTION> <OPTION 
        value=SA>Scanned &amp; Authorised</OPTION> <OPTION 
        value=""></OPTION></SELECT></TD></TR>
  <TR>
    <TD align=right colSpan=2><INPUT id=hdnTopMargin 
      style="WIDTH: 25px; HEIGHT: 19px" type=hidden maxLength=2 size=1 value=2 
      name=hdnTopMargin runat="server"> <INPUT 
      id=hdnCharsPerRow style="WIDTH: 27px; HEIGHT: 19px" type=hidden 
      maxLength=2 size=1 value=90 name=hdnCharsPerRow 
      runat="server"> <INPUT id=hdnLinesPerPage 
      style="WIDTH: 29px; HEIGHT: 19px" type=hidden maxLength=2 size=1 value=70 
      name=hdnLinesPerPage runat="server"> <INPUT 
      id=hdnPrintedStny style="WIDTH: 24px; HEIGHT: 19px" type=hidden 
      maxLength=2 size=1 value=Y name=hdnPrintedStny 
      runat="server"> <INPUT id=hdnLeftMargin style="WIDTH: 21px; HEIGHT: 19px" 
      type=hidden maxLength=2 size=1 value=0 name=hdnLeftMargin 
       runat="server"> <INPUT id=hdnBottomMargin 
      style="WIDTH: 20px; HEIGHT: 19px" type=hidden maxLength=2 size=1 value=0 
      name=hdnBottomMargin runat="server"> <INPUT 
      id=hdnRightMargin style="WIDTH: 20px; HEIGHT: 19px" type=hidden 
      maxLength=2 size=1 value=0 name=hdnRightMargin 
      runat="server"> <INPUT id=hdnFormFeed style="WIDTH: 20px; HEIGHT: 19px" 
      type=hidden maxLength=2 size=1 value=Y name=hdnFormFeed 
       runat="server"><INPUT id=DisplayType 
      style="WIDTH: 15px; HEIGHT: 19px" type=hidden maxLength=2 size=1 
      value=VIEW name=DisplayType runat="server">&nbsp; <asp:checkbox id=chkTextFile runat="server" Width="68px" Text="Text File" Checked="True" Enabled="False"></asp:checkbox>&nbsp; 
<asp:button id=cmdView accessKey=V runat="server" Width="80px" CssClass="inputbutton" Height="20px" Text="View Report"></asp:button>&nbsp;<INPUT class=inputButton id=cmdConfig style="WIDTH: 80px; HEIGHT: 20px" accessKey=f onclick=configOnclick() type=button value=Configure name=cmdConfig> 
      <IFRAME id=rptFrame style="DISPLAY: none; WIDTH: 300px; HEIGHT: 25px" 
      name=rptFrame>
							</IFRAME><INPUT class=inputButton id=cmdClear style="WIDTH: 80px; HEIGHT: 20px" accessKey=C onclick=cmdClear_onclick(); type=button value=Clear name=cmdClear></TD></TR></TABLE></FORM></DIV>
	</body>
</HTML>
