<%@ Page language="c#" Codebehind="FRM_RPT_FA_debitCreditNotesForClient.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.FRM_RPT_FA_debitCreditNotesForClient" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
  <HEAD>
		<title>FRM_RPT_FA_debitCreditNotesForClient</title>
<meta content="Microsoft Visual Studio 7.0" name=GENERATOR>
<meta content=C# name=CODE_LANGUAGE>
<meta content=JavaScript name=vs_defaultClientScript>
<meta content=http://schemas.microsoft.com/intellisense/ie5 name=vs_targetSchema><LINK href="css/eDPBOSS.css" type=text/css rel=stylesheet ><LINK href="css/menu.css" type=text/css rel=stylesheet ><LINK href="css/tabsheet.css" type=text/css rel=stylesheet >
<SCRIPT language=Javascript src="../core/scripts/maskcontrols.js"></SCRIPT>

<SCRIPT language=Javascript src="../core/scripts/util.js"></SCRIPT>

<SCRIPT language=Javascript src="../core/scripts/menu.js"></SCRIPT>

<script language=javascript>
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
				oArg.charsPerRow = 90; 
				oArg.linesPerPageMax = 75;				
				oArg.topMarginMax  = 15;			
			
				
				oArg.leftMarginMax = 15;													
				oArg.bottomMarginMax = 11 ;
				oArg.RightMarginMax = 15;
				
			 //min value 
				oArg.charsPerRow = 1; 
				oArg.linesPerPageMin = 75;				
				oArg.topMarginMin  = 5;					 
			     //new 
				oArg.leftMarginMin = 5;													
				oArg.bottomMarginMin= 0 ;
				oArg.RightMarginMin = 0;				
				var oRetValue = window.showModalDialog("../core/POP_RPT_Config.aspx",oArg,"dialogWidth:400px;dialogHeight:300px");
				SetReportConfig(oRetValue);
			}
			else
			{
				var oReturnValue= window.showModalDialog("../nsdl/RPT_ExportType.aspx",oArgType,"dialogWidth:400px;dialogHeight:300px");
				SetReportConfig(oRetValue);
				//SetReportTypeConfig(oReturnValue);
				document.all("ExportType").value= oReturnValue.ExportType;
				document.all("DisplayType").value= oReturnValue.Download;
			}
		}
		
		function showNotesDialog()
		{
		
			var InputVal = new Object();
			InputVal.Note1 =document.all("txtNote1").value;
			InputVal.Note2 =document.all("txtNote2").value;
			InputVal.Note3 =document.all("txtNote3").value;
			InputVal.Note4 =document.all("txtNote4").value;
			
			var retVal = window.showModalDialog("FrameReportNotes.htm",InputVal);
			document.all("txtNote1").value=(retVal.Note1);
			document.all("txtNote2").value=(retVal.Note2);
			document.all("txtNote3").value=(retVal.Note3);
			document.all("txtNote4").value=(retVal.Note4);
		}
		
		function OptAccept_onclick()
		{
		//alert(document.all("optDebit").checked);
		 if (document.all("optDebit").checked)
		 {
		 document.all("optDebit").checked = true;
		 document.all("optCredit").checked = false;
		 }
		 else
		 {
		 document.all("optDebit").checked = false;
		 document.all("optCredit").checked = true;
		 }
		  return;
		}
		function ClearFilter()
		{
			document.all("txtFromClientId").value="";
			document.all("txtToClientId").value="";
			document.all("txtFromVoucher").value="";
			document.all("txtToVoucher").value="";
			document.all("txtFromDate").value="dd/mm/yyyy";
			document.all("txtToDate").value="dd/mm/yyyy";
		}
		function addhandlers(f)
		{
		for(var i = 0; i < f.length; i++){
         var e = f[i];      
         
        // Dates      
               if (e.name == "txtFromDate" ||  
				 e.name == "txtToDate") 
			{        
				//old event e.onkeypress = new Function ("eventHandler('DATE')") ;		
				e.onkeydown = new Function("date_onkeydown();");								
			}        
 		 else if (e.name == "txtFromClientId" ||
		 e.name == "txtToClientId" )
			{        
				e.onkeypress = new Function ("eventHandler('NUMBER')") ;
			}    
		}  
		 return true ;
	}
	
	function submitMe()
	{
	 var FClient_id ="";
	 var TClient_id ="";
	 var sError="";
	 
	 	var FromDate = document.all("txtFromDate").value;
		var ToDate = document.all("txtToDate").value;

		if(!ValidateDate(FromDate))
		{
			sError = sError +"Invalid Serach Filter From Date";
		}
		
		if(!ValidateDate(ToDate))
		{
			sError = sError +" Invalid Serach Filter To Date";
		}
		
		
		if(FromDate=="dd/mm/yyyy" && ToDate=="dd/mm/yyyy" )
		{
			sError = sError +"Enter Valid Date Range"+"\n";
		}
		if((FromDate=="dd/mm/yyyy" && ToDate!= "dd/mm/yyyy") || (ToDate=="dd/mm/yyyy" && FromDate!= "dd/mm/yyyy"))
		{
			sError = sError +"Enter Valid Date Range";
		}

		if((isDate(FromDate,'dd/mm/yyyy')) && isDate(ToDate,'dd/mm/yyyy'))		
		{
			if(!compareDates(FromDate,ToDate))
			{
			sError = sError +"To Date Must be Greater than From Date";
			
			}
		}
		FClient_id=document.all("txtFromClientId").value
		TClient_id=document.all("txtToClientId").value
		 
		if(FClient_id=="" && TClient_id=="")
			sError=sError+"Enter Client ID Range";
		else
		{
		 
			if(FClient_id!="" && TClient_id=="")
			sError+="Enter Valid To Client ID" + "\n";
			   
			if(FClient_id=="" && TClient_id!="")
			sError+="Enter Valid From Client ID" + "\n";
			   
			if(FClient_id > TClient_id)
				sError+="To Client ID Should Be Greater Than From Client ID" + "\n";
		}
			if(sError=="")
				return true;
			else
			{
			alert(sError);
			return false;
			}
	 
	}
	
	function bodyonload()
	{
		var businessdate = window.parent.frames("Header").document.all('lblCDSLBusinessDate').innerText;
		if(document.all("txtFromDate").value=="dd/mm/yyyy")
		{
			document.all("txtFromDate").value=businessdate;
			document.all("txtToDate").value=businessdate;
		}
		
		var sDPID = window.parent.frames("Header").document.all('lblCDSLDpId').innerText;
				if(sDPID=="12025100")
				{
					document.all("optFormat3").disabled = false;
					document.all("optFormat3").checked=true;
				}
				else
				{
					document.all("optFormat3").disabled = true;
					document.all("optFormat3").checked=false;
					document.all("optFormat1").checked=true;
				}
	}
		
		</script>
</HEAD>
<body language=javascript 
onload=InitializeMenuArea();bodyonload();addhandlers(document.all)>
<DIV 
style="LEFT: 50px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 5px">
<form id=FRM_RPT_FA_debitCreditNotesForClient method=post 
runat="server">
<table>
  <TR>
    <TD><asp:label id=lblTitle runat="server" BackColor="Transparent" Width="264px" CssClass="pagetitle"> Debit Credit Notes for Client</asp:label></TD></TR>
  <TR>
    <TD><asp:label id=lblMessage runat="server" Width="131px" CssClass="LabelError"></asp:label></TD></TR></TABLE>
<TABLE id=Table1 
style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; WIDTH: 504px; BORDER-BOTTOM: 1px solid; HEIGHT: 165px" 
cellSpacing=0 cellPadding=1 border=0>
  <TR>
    <TD style="HEIGHT: 22px" colSpan=2><INPUT id=optDebit 
      onclick=OptAccept_onclick() tabIndex=6 type=radio value=optDebit 
      name=optVoucher_Type runat="server">&nbsp;Debit 
      Notes&nbsp; <INPUT id=optCredit onclick=OptAccept_onclick() tabIndex=6 
      type=radio CHECKED value=optCredit name=optVoucher_Type 
       runat="server">&nbsp;Credit Notes </TD></TR>
  <TR>
    <TD style="HEIGHT: 22px" colSpan=2>Date 
      From&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 
      <INPUT class=InputText id=txtFromDate style="HEIGHT: 20px" type=text 
      maxLength=10 size=12 value="dd/mm/yyyy" name=txtFromDate 
       runat="server">&nbsp;<FONT color=red 
      >*</FONT>&nbsp;To <INPUT class=InputText id=txtToDate 
      style="WIDTH: 85px; HEIGHT: 20px" type=text maxLength=10 size=12 
      value="dd/mm/yyyy" name=txtToDate 
      runat="server">&nbsp;<FONT color=red>*</FONT> </TD></TR>
  <TR>
    <TD style="HEIGHT: 15px" colSpan=2>Client id 
      From&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; <INPUT class=inputText 
      id=txtFromDPId style="WIDTH: 72px; HEIGHT: 20px" readOnly type=text 
      maxLength=8 size=6 name=txtFromDPId 
      runat="server"><INPUT class=inputText id=txtFromClientId 
      style="WIDTH: 72px; HEIGHT: 20px" type=text maxLength=8 
      onchange="addZerosToLeft(this);CopyTo(this.value,'txtToClientId')" size=6 
      name=txtFromClientId runat="server"><FONT color=red 
      >*</FONT>&nbsp;To <INPUT class=inputText id=txtToDPId 
      style="WIDTH: 80px; HEIGHT: 20px" readOnly type=text maxLength=8 size=8 
      name=txtToDPId runat="server"><INPUT class=inputText 
      id=txtToClientId style="WIDTH: 80px; HEIGHT: 20px" type=text maxLength=8 
      onchange=addZerosToLeft(this); size=8 name=txtToClientId 
       runat="server"><FONT color=red 
      >*</FONT> 
    </TD>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 
    <TD style="HEIGHT: 15px"></TD></TR>
  <TR>
    <TD style="HEIGHT: 15px" colSpan=2>Voucher&nbsp;no 
      From&nbsp;&nbsp; <INPUT class=inputText id=txtFromVoucher 
      style="WIDTH: 87px; HEIGHT: 20px" type=text maxLength=8 
      onchange="CopyTo(this.value,'txtToVoucher')" size=9 name=txtFromVoucher 
       runat="server"> To <INPUT class=inputText 
      id=txtToVoucher style="WIDTH: 85px; HEIGHT: 20px" type=text maxLength=8 
      size=8 name=txtToVoucher runat="server"> </TD></TR>
  <TR>
    <TD style="HEIGHT: 20px">Report 
      Format&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; <INPUT id=optFormat1 
      onclick=OptAccept_onclick() tabIndex=9 type=radio CHECKED value=optFormat1 
      name=Format runat="server">Format 1 <INPUT 
      id=optFormat2 onclick=OptAccept_onclick() tabIndex=10 type=radio 
      value=optFormat2 name=Format runat="server">Format 
      2<INPUT id=optFormat3 onclick=OptAccept_onclick() tabIndex=11 type=radio 
      value=optFormat3 name=Format runat="server">Format 3 
    </TD></TR>
  <TR>
    <TD align=right colSpan=2><INPUT id=txtNote1 
      type=hidden size=1 name=txtNote1 runat="server"><INPUT id=txtNote4 
      type=hidden size=1 name=txtNote4 runat="server"><INPUT id=txtNote3 
      type=hidden size=1 name=txtNote3 runat="server"><INPUT id=txtNote2 
      type=hidden size=1 name=txtNote2 runat="server"><INPUT id=DisplayType 
      style="WIDTH: 20px; HEIGHT: 19px" type=hidden maxLength=2 size=1 value=Y 
      name=DisplayType runat="server"><INPUT id=ExportType 
      style="WIDTH: 19px; HEIGHT: 19px" type=hidden maxLength=2 size=1 value=PDF 
      name=ExportType runat="server"><INPUT 
      id=hdnLeftMargin style="WIDTH: 14px; HEIGHT: 19px" type=hidden maxLength=2 
      size=1 value=0 name=hdnLeftMargin runat="server"> 
      <INPUT id=hdnLinesPerPage style="WIDTH: 20px; HEIGHT: 19px" type=hidden 
      maxLength=2 size=1 value=75 name=hdnLinesPerPage 
      runat="server"> <INPUT id=hdnPrintedStny style="WIDTH: 16px; HEIGHT: 19px" 
      type=hidden maxLength=2 size=1 value=N name=hdnPrintedStny 
       runat="server"> <INPUT id=hdnCharsPerRow 
      style="WIDTH: 20px; HEIGHT: 19px" type=hidden maxLength=2 size=1 value=90 
      name=hdnCharsPerRow runat="server"> <INPUT 
      id=hdnTopMargin style="WIDTH: 15px; HEIGHT: 19px" type=hidden maxLength=2 
      size=1 value=2 name=hdnTopMargin runat="server"> 
      <INPUT id=hdnBottomMargin style="WIDTH: 20px; HEIGHT: 19px" type=hidden 
      maxLength=2 size=1 value=0 name=hdnBottomMargin 
      runat="server"> <INPUT id=hdnRightMargin style="WIDTH: 20px; HEIGHT: 19px" 
      type=hidden maxLength=2 size=1 value=0 name=hdnRightMargin 
       runat="server"> <INPUT id=hdnFormFeed 
      style="WIDTH: 20px; HEIGHT: 19px" type=hidden maxLength=2 size=1 value=Y 
      name=hdnFormFeed runat="server">&nbsp; <asp:checkbox id=chkTextFile runat="server" Width="68px" Text="Text File" Enabled="False"></asp:checkbox>&nbsp;<asp:button id=cmdView accessKey=V runat="server" Width="80px" CssClass="inputbutton" Text="View Report" Height="20px"></asp:button>&nbsp;<INPUT class=inputbutton id=cmdAddNotes style="WIDTH: 80px; HEIGHT: 20px" accessKey=A onclick=showNotesDialog(); tabIndex=0 type=button value="Add Notes" name=cmdAddNotes runat="server">&nbsp;<INPUT class=inputButton id=cmdConfig style="WIDTH: 80px; HEIGHT: 20px" accessKey=F onclick=configOnclick() type=button value=Configure name=cmdConfig>&nbsp;<INPUT class=inputButton id=cmdClear style="WIDTH: 80px; HEIGHT: 20px" accessKey=C onclick=ClearFilter() type=button value=Clear name=cmdClear></TD></TR></TABLE></FORM></DIV>
	</body>
</HTML>
