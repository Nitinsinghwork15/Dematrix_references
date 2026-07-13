<%@ Page language="c#" Codebehind="FRM_RPT_INS_SlipConsumption.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.Reports.FRM_RPT_INS_SlipConsumption" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
  <HEAD>
		<title>FRM_RPT_INS_SlipConsumption</title>
<meta content="Microsoft Visual Studio 7.0" name=GENERATOR>
<meta content=C# name=CODE_LANGUAGE>
<meta content=JavaScript name=vs_defaultClientScript>
<meta content=http://schemas.microsoft.com/intellisense/ie5 name=vs_targetSchema><LINK href="css/eDPBOSS.css" type=text/css rel=stylesheet ><LINK href="css/menu.css" type=text/css rel=stylesheet ><LINK href="css/tabsheet.css" type=text/css rel=stylesheet >
<SCRIPT language=Javascript src="scripts/util.js"></SCRIPT>

<SCRIPT language=Javascript src="../core/scripts/menu.js"></SCRIPT>

<SCRIPT language=Javascript src="../core/scripts/util.js"></SCRIPT>

<SCRIPT language=Javascript src="../core/scripts/maskcontrols.js"></SCRIPT>

<script language=javascript>
		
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
		
	function ClearFilter()
	{
		document.all("txtFromClientId").value=""; 
		document.all("txtToClientId").value=""; 
		document.all("txtPOAId").value="";
		document.all("txtFromDate").value="dd/mm/yyyy"; 
		document.all("txtToDate").value="dd/mm/yyyy"; 
	}
	function cmdSearchLocation_onclick()
	{
		var sUserId;
		sUserId = document.all("hdnUserId").value;
		var retVal;
		retVal = window.showModalDialog("../Core/frameLocationHelpList.htm"); 
		if(retVal == null)
		return;
		document.all("txtLocationId").value=retVal.LocationId;
	}
		
		function OpenPrintWin()
		{
			window.open("PrintFile.aspx");	
		}

		function ValidateInputs()
		{
			var sError ="";
	 		var FromDate = document.all("txtFromDate").value;
			var ToDate = document.all("txtToDate").value;

			if(!ValidateDate(FromDate))
			{
				sError = sError +"Invalid Serach Filter From Date \n";
			}
			
			if(!ValidateDate(ToDate))
			{
				sError = sError +" Invalid Serach Filter To Date \n";
			}
			
			
			if(
					(FromDate=="dd/mm/yyyy" && ToDate!= "dd/mm/yyyy") || 
					(ToDate=="dd/mm/yyyy" && FromDate!= "dd/mm/yyyy") 
			  ) 
			{
				sError = sError +"Enter Valid Date Range \n";
			}
		
			if(FromDate!="dd/mm/yyyy" && ToDate!="dd/mm/yyyy")
			{
				if((isDate(FromDate,'dd/mm/yyyy')) && isDate(ToDate,'dd/mm/yyyy'))		
				{
					if(!compareDates(FromDate,ToDate))
					{
						sError = sError +"To Date Must be Greater than From Date \n";
					}
				}
			}
		if(document.all("optClient").checked==true)
		{
			var FClient_id=document.all("txtFromClientId").value
			var TClient_id=document.all("txtToClientId").value
		
			if(FClient_id!="")
			{
				//document.all("txtToClientId").value=FClient_id;
				FClient_id=document.all("txtFromClientId").value
			}
			if(FClient_id=="")
			{
				sError+="Enter Client ID\n";
			}
		
			/*if(FClient_id!="" && TClient_id!="")
			{
			if(FClient_id!="" && TClient_id=="")
			sError+="Enter Valid To Client ID \n";
			   
			if(FClient_id=="" && TClient_id!="")
			sError+="Enter Valid From Client ID \n";
			   
			if(FClient_id > TClient_id)
				sError+="To Client ID Should Be Greater Than From Client ID \n";
			}	*/
		}
		else if(document.all("optPOA").checked==true)
		{
			var POA_id=document.all("txtPOAId").value
			if(POA_id!="")
			{
				document.all("txtPOAId").value= POA_id;
			}
			if(POA_id=="")
			{
				sError+="Enter POA ID\n";
			}
		}
			if(sError != "")
			{
				alert(sError);
				return false;
			}
			else
			{
			return true;
			}
		}
		function addhandlers(f)
		{
			for(var i = 0; i < f.length; i++)
			{
				var e = f[i];      
				if (e.name == "txtFromDate"
					|| e.name == "txtToDate") 
				{   
					e.onkeydown = new Function("date_onkeydown();");
				} 
				else if (e.name == "txtFromClientId" || e.name == "txtToClientId")
				{
					e.onkeypress = new Function ("eventHandler('NUMBER')");	
				}
				else
				{
					e.onkeypress = new Function ("eventHandler('STRING')");	
				} 
			}
			return true;
		}
		function body_onload()
		{
		var CdslDpId = window.parent.parent.frames("Header").document.all('lblCDSLDpId').innerText;
		document.all("txtFromClientDPID").value = CdslDpId;
		document.all("txtToClientDPID").value = CdslDpId;
		//optPOA_Click();
		//optClient_Click();
		document.all("optClient").checked=true
		document.all("CLIENTID").style.display="inline";
		document.all("POAID").style.display="NONE";
		document.all("cmdPOAHelpList").disabled=false;
		}
		
		function cmdSearchClient_OnClick(Dest)
		{ 
			var retVal; 
			retVal = window.showModalDialog("FrameBOClientHelpList.htm"); 
			if (retVal != null && Dest == "FROM")
				document.all("txtFromClientId").value=retVal.ClientId.substring(8,16);
			else if (retVal != null && Dest == "TO")
				document.all("txtToClientId").value=retVal.ClientId.substring(8,16);
			return;
		}
		
		function optPOA_Click()
		{
			if(document.all("optPOA").checked==true)
			{	
				document.all("POAID").style.display="inline";
				document.all("CLIENTID").style.display="NONE";
				document.all("txtFromClientId").value="";
				document.all("txtFromClientId").maxLength=16;
				document.all("txtToClientId").value="";
				document.all("txtToClientId").maxLength=16;
				document.all("cmdPOAHelpList").disabled=false; 
				document.all("txtFromClientId").onkeypress = new Function ("eventHandler('SLIP')") ;	
			}
		}
	   function optClient_Click()
		{
			if(document.all("optClient").checked==true)
			 {	
				document.all("CLIENTID").style.display="inline";
				document.all("POAID").style.display="NONE";
				document.all("txtPOAId").value="";
				document.all("txtFromClientId").maxLength=8;
				//document.all("txtToClientId").maxLength=8;
				document.all("cmdFromSearchClient").disabled=false;
				document.all("txtFromClientId").onkeypress = new Function ("eventHandler('NUMBER')") ;	
			} 
		}
		
		function ShowPOAList()
		{ 
			/*var URL="../cdsl/POAHelpList.aspx?MODE=Show";
			var retVal =window.showModalDialog(URL);
			if (retVal != null)
			{				
				document.getElementById("txtPOAId").value =retVal.SchemeCode;
			}*/
			
			var retVal; 
			retVal = window.showModalDialog("FramePOAHelpList.htm"); 
			if(retVal == null)
				{
					return;
				}	 
			document.all("txtPOAId").value=retVal.SchemeCode;
		}
	
		</script>
</HEAD>
<body language=javascript 
onload=InitializeMenuArea();addhandlers(document.all);body_onload()>
<DIV 
style="Z-INDEX: 1; LEFT: 50px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 5px">
<form id=FRM_RPT_INS_SlipConsumption method=post target=framex runat="server">&nbsp; 
<table width="100%">
  <TR>
    <TD><asp:label id=lblTitle runat="server" Width="213px" CssClass="pagetitle">Slip Consumption Report</asp:label></TD></TR>
  <TR>
    <TD><asp:label id=lblMessage runat="server" Width="131px" CssClass="LabelError"></asp:label></TD></TR></table>
<TABLE id=Table2 cellSpacing=0 cellPadding=1 width="85%" border=0>
  <TR>
    <TD style="WIDTH: 96px">Instruction Type</TD>
    <TD align=left colSpan=3><asp:dropdownlist id=ddlInstCodeSearch runat="server" Width="209px" Height="20px"></asp:dropdownlist></TD></TR>
  <TR>
    <TD style="WIDTH: 96px"></TD>
    <TD style="WIDTH: 258px" align=left><INPUT 
      id=optClient onclick=optClient_Click(); type=radio CHECKED value=optClient 
      name=optIssueType runat="server">Client Id&nbsp; <INPUT id=optPOA 
      onclick=optPOA_Click(); type=radio value=optPOA name=optIssueType 
       runat="server">&nbsp;POA</TD>
    <TD style="WIDTH: 16px"></TD>
    <TD></TD></TR>
  <TR id=CLIENTID>
    <TD style="WIDTH: 96px"></TD>
    <TD style="WIDTH: 258px" align=left><INPUT 
      class=inputtext id=txtFromClientDPID style="WIDTH: 63px; HEIGHT: 20px" 
      readOnly type=text maxLength=16 size=5 name=txtFromDPID 
       runat="server"><INPUT class=inputtext 
      id=txtFromClientId style="WIDTH: 62px; HEIGHT: 20px" type=text maxLength=8 
      onchange="addZerosToLeft(this);CopyTo(this.value,'txtToClientId');" size=8 
      name=txtFromClientId runat="server">&nbsp; 
      <DIV style="DISPLAY: inline; WIDTH: 11px; COLOR: red; HEIGHT: 15px" 
       ms_positioning="FlowLayout">*</DIV><INPUT class=InputButton id=cmdFromSearchClient style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchClient_OnClick('FROM');" type=button value=... name=Button1>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</TD>
    <TD style="WIDTH: 16px"></TD>
    <TD align=left><INPUT class=inputtext 
      id=txtToClientDPID style="DISPLAY: none; WIDTH: 62px; HEIGHT: 20px" 
      readOnly type=text maxLength=16 size=5 name=txtFromDPID 
       runat="server"><INPUT class=inputtext 
      id=txtToClientId style="DISPLAY: none; WIDTH: 62px; HEIGHT: 20px" 
      type=text maxLength=8 onchange=addZerosToLeft(this); size=9 
      name=txtToClientId runat="server">&nbsp; <INPUT class=InputButton id=Button1 style="DISPLAY: none; WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchClient_OnClick('TO');" type=button value=... name=Button1>&nbsp;</TD></TR>
  <TR id=POAID>
    <TD style="WIDTH: 96px"></TD>
    <TD style="WIDTH: 258px" align=left><INPUT 
      class=InputText id=txtPOAId onblur=addZerosToLeft(this) 
      style="WIDTH: 128px; HEIGHT: 20px" type=text maxLength=16 size=16 
      name=txtPOAId runat="server" Width="113px" 
      Height="18px">&nbsp; 
      <DIV style="DISPLAY: inline; WIDTH: 11px; COLOR: red; HEIGHT: 15px" 
       ms_positioning="FlowLayout">*</DIV><BUTTON 
      class=InputButton id=cmdPOAHelpList style="WIDTH: 20px; HEIGHT: 20px" 
      onclick=ShowPOAList(); name=cmdPOAHelpList type=button 
      >...</BUTTON></TD>
    <TD style="WIDTH: 16px"></TD>
    <TD></TD></TR>
  <TR>
    <TD style="WIDTH: 96px">Date From</TD>
    <TD style="WIDTH: 258px" align=left><INPUT 
      class=InputText id=txtFromDate style="HEIGHT: 20px" type=text maxLength=10 
      size=12 value="dd/mm/yyyy" name=txtFromDate 
      runat="server">&nbsp;&nbsp;&nbsp;To&nbsp;&nbsp;&nbsp;<INPUT 
      class=InputText id=txtToDate style="HEIGHT: 20px" type=text maxLength=10 
      size=12 value="dd/mm/yyyy" name=txtToDate 
      runat="server"></TD>
    <TD style="WIDTH: 16px"></TD>
    <TD align=left>&nbsp; </TD></TR>
  <TR height=10>
    <TD align=right colSpan=4><INPUT id=hdnSessionUserId 
      style="WIDTH: 16px; HEIGHT: 20px" type=hidden size=1 name=Hidden1 
       runat="server"> <INPUT id=hdnPrintedStny 
      style="WIDTH: 18px; HEIGHT: 19px" type=hidden maxLength=2 size=1 value=N 
      name=hdnPrintedStny runat="server"> <INPUT 
      id=hdnLinesPerPage style="WIDTH: 19px; HEIGHT: 19px" type=hidden 
      maxLength=2 size=1 value=70 name=hdnLinesPerPage 
      runat="server"> <INPUT id=hdnCharsPerRow style="WIDTH: 18px; HEIGHT: 19px" 
      type=hidden maxLength=2 size=1 value=80 name=hdnCharsPerRow 
       runat="server"> <INPUT id=hdnLeftMargin 
      style="WIDTH: 15px; HEIGHT: 19px" type=hidden maxLength=2 size=1 value=2 
      name=hdnLeftMargin runat="server"> <INPUT 
      id=hdnTopMargin style="WIDTH: 15px; HEIGHT: 19px" type=hidden maxLength=2 
      size=1 value=2 name=hdnTopMargin 
      runat="server">&nbsp; <INPUT id=hdnBottomMargin 
      style="WIDTH: 20px; HEIGHT: 19px" type=hidden maxLength=2 size=1 value=0 
      name=hdnBottomMargin runat="server"> <INPUT 
      id=hdnRightMargin style="WIDTH: 20px; HEIGHT: 19px" type=hidden 
      maxLength=2 size=1 value=0 name=hdnRightMargin 
      runat="server"> <INPUT id=hdnFormFeed style="WIDTH: 20px; HEIGHT: 19px" 
      type=hidden maxLength=2 size=1 value=Y name=hdnFormFeed 
       runat="server"><INPUT id=DisplayType 
      style="WIDTH: 15px; HEIGHT: 19px" type=hidden maxLength=2 size=1 
      value=VIEW name=DisplayType runat="server"> <asp:checkbox id=chkTextFile runat="server" Width="68px" Checked="True" Enabled="False" Text="Text File"></asp:checkbox><INPUT class=inputbutton id=cmdView style="WIDTH: 80px; HEIGHT: 20px" accessKey=v onclick="return ValidateInputs();" type=submit value="View Report" name=cmdView runat="server"> 
<INPUT class=inputButton id=cmdConfig style="WIDTH: 80px; HEIGHT: 20px" accessKey=f onclick=configOnclick() type=button value=Configure name=cmdConfig> 
<INPUT class=inputButton id=cmdClear style="WIDTH: 80px; HEIGHT: 20px" accessKey=C onclick=ClearFilter(); type=button value=Clear name=cmdClear></TD></TR></TABLE></form></DIV><iframe 
style="DISPLAY: none; HEIGHT: 10px" name=framex></iframe>
	</body>
</HTML>
