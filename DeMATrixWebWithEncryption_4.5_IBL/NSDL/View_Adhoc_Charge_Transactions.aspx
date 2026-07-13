<%@ Page language="c#" Codebehind="View_Adhoc_Charge_Transactions.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.View_Adhoc_Charge_Transactions" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
  <HEAD>
		<title>View_Adhoc_Charge_Transactions</title>
<meta content="Microsoft Visual Studio .NET 7.1" name=GENERATOR>
<meta content=C# name=CODE_LANGUAGE>
<meta content=JavaScript name=vs_defaultClientScript>
<meta content=http://schemas.microsoft.com/intellisense/ie5 name=vs_targetSchema><LINK href="css/eDPBOSS.css" type=text/css rel=stylesheet ><LINK href="css/menu.css" type=text/css rel=stylesheet ><LINK href="css/tabsheet.css" type=text/css rel=stylesheet >
<SCRIPT language=Javascript src="../core/scripts/menu.js"></SCRIPT>

<SCRIPT language=Javascript src="scripts/util.js"></SCRIPT>

<SCRIPT language=Javascript src="../core/scripts/util.js"></SCRIPT>

<SCRIPT language=Javascript src="scripts/tabsheet.js"></SCRIPT>

<SCRIPT language=Javascript src="scripts/IndividualAccnt.js"></SCRIPT>

<SCRIPT language=Javascript src="../core/scripts/maskcontrols.js"></SCRIPT>

<script>
				
		function cmdSearchClientID_Onclick()
		{
			var retVal; 
			var oArg = new Object();
			oArg.AcctType="All";
			retVal = window.showModalDialog("FrameBOClientHelpList.htm",oArg); 
			if(retVal == null)
			{
				return;
			}	
			document.all("txtSrchCliID").value=retVal.ClientId;
		}
		
		function cmdClientID_Onclick()
		{
			var retVal; 
			var oArg = new Object();
			oArg.AcctType="All";
			retVal = window.showModalDialog("FrameBOClientHelpList.htm",oArg); 
			if(retVal == null)
			{
				return;
			}	
			document.all("txtClientID").value=retVal.ClientId;
			document.all("txtName").value=retVal.FirstHolderName;
		}
		
		function cmdAuthorise_OnClick()
		{			
			if(document.all("hdnEntryBy").value == document.all("hdnUserId").value)
			{
				alert("Maker and Checker are same. \nUser can't authorize the entry made by himself.");
				return false;
			}
			else
			   return true;			
		}
		
		function cmdDelete_OnClick()
		{
		 if(document.all("hdnRecord_ID").value=="")
		 {
		   alert("Please Select Record For Deletion");
		   return false;	
		 }
		}
		
		function cmdUpdate_OnClick()
		{
		if(document.all("hdnRecord_ID").value=="")
		{
		   alert("Please Select Record For Updation");	
		     return false;	
		 }
		 
		 var sErrors="";
		 var businessdate = window.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText; 
		 var bookingdate=document.all("txtBookingDate").value;
		 if(document.all("txtClientID").value=="")
		 {
		  sErrors+="Enter Valid Client ID"+"\n"; 
		 }
		if(bookingdate=="dd/mm/yyyy")
		 {
		  sErrors+="Enter Valid Booking Date."+"\n"; 
		 }
		
		if(bookingdate!="dd/mm/yyyy")
		 {
			if(!ValidateDate(bookingdate))
			{
  			sErrors+= "Invalid Bokking Date." +"\n";
			}		
			if(!compareDates(businessdate,bookingdate))
			{
			 //sErrors+= " Booking Date Must be Greater than Business Date" +"\n";			
			}
	     }
		 
		 
		 if(document.all("txtMktType").value=="")
		 {
		   //sErrors+="Enter Valid Market Type"+"\n"; 
		 }
		 
		 if(sErrors=="")
		  return true;
		 else
		 {
			alert(sErrors);
			return false;
		 }
		}
		
		function cmdSave_OnClick()
		{
		 var sErrors="";
		 var businessdate = window.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText; 
		 var bookingdate=document.all("txtBookingDate").value;
		 if(document.all("txtClientID").value=="")
		 {
		  sErrors+="Enter Valid Client ID"+"\n"; 
		 }
		 if(document.all("lstChargeInfo").value=="")
		 {
		  sErrors+="Charge Type should not be blank."+"\n"; 
		 }
		 if(document.all("txtsettFees").value=="")
		 {
		  sErrors+="Settlement Fees should not be blank."+"\n"; 
		 }
		/* if(document.all("txtISIN").value=="")
		 {
		  sErrors+="Enter Valid ISIN"+"\n"; 
		 }
		 
		 if(document.all("txtQuanity").value=="")
		 {
		  sErrors+="Enter Valid Quantity"+"\n"; 
		 }
		*/ 
		if(bookingdate=="dd/mm/yyyy")
		 {
		  sErrors+="Enter Valid Booking Date."+"\n"; 
		 }
		
		if(bookingdate!="dd/mm/yyyy")
		 {
			if(!ValidateDate(bookingdate))
			{
  			sErrors+= "Invalid Bokking Date." +"\n";
			}		
			if(!compareDates(businessdate,bookingdate))
			{
			 //sErrors+= " Booking Date Must be Greater than Business Date" +"\n";			
			}
	     }
		 
		 
		 if(document.all("txtMktType").value=="")
		 {
		  //sErrors+="Enter Valid Market Type"+"\n"; 
		 }
		 
		 if(sErrors=="")
		  return true;
		 else
		 {
			alert(sErrors);
			return false;
		 }
		  
		}
		
		function cmdNew_Click()
		{
			document.all("cmdUpdate").disabled=true;
			document.all("cmdDelete").disabled=true;
			document.all("cmdAuthorise").disabled=true;
			document.all("cmdSave").disabled=false;			
			document.all("lstChargeInfo").selectedIndex=0;
			document.all("txtClientID").value="";
			document.all("txtName").value="";
			document.all("txtISIN").value="";
			document.all("txtISINDesc").value="";
			document.all("txtQuanity").value="";
			document.all("txtBookingDate").value="dd/mm/yyyy";
			document.all("txtSettNo").value="";
			document.all("txtMktType").value="";
			document.all("txtsettFees").value="";
			//document.all("txtDesc").value="";	
			document.all("txtClientID").focus();
		}
		
		function txtClientId_onChange()
		{
			document.all("txtName").value="";
			GET_DECRIPTION_FOR_CODE('PledgeInit','HOLDER',document.all("txtClientID").value,'txtName,null,null')
	
		}
		
		function cmdSearchChargeType_Onclick()
		{
			//alert("Hi");		
		}
		
		
		function cmdClose_onclick()
		{
		document.all("lstSrchChargeType").selectedIndex=0;
		document.all("txtClientID").value="";
		document.all("txtName").value="";
		document.all("txtISIN").value="";
		document.all("txtISINDesc").value="";
		document.all("txtQuanity").value="";
		document.all("txtBookingDate").value="dd/mm/yyyy";
		document.all("txtSettNo").value="";
		document.all("txtMktType").value="";
		document.all("txtsettFees").value="";
		document.all("txtSrchCliID").value="";
		document.all("txtSrchFromDt").value="dd/mm/yyyy";
		document.all("txtSrchToDt").value="dd/mm/yyyy";	
		}
		
		function cmdSearchISIN_Onclick()
		{
			var retVal; 
			var oArg = new Object();	
			oArg.AcctType = 'ACTIVE';
			retVal = window.showModalDialog("FrameISINHelpList.htm",oArg); 
			if (retVal != null)
			{
				document.all("txtISIN").value=retVal.Isin;
				document.all("txtISINDesc").value = retVal.CompanyName+" ("+retVal.IsinShortName+")";
			}
			return;
		}
		
		function body_Onload()
		{			
			var windowName = window.name;
			//	if(windowName != "HoldingWindow") 
				InitializeMenuArea();	
				addhandlers(document.all);				
				
		}
		
	function cmdSearch()
	{
	  var sErrors="";
	  var sFromDate = document.all("txtSrchFromDt").value;
	  var sToDate = document.all("txtSrchToDt").value;
			
			if (sFromDate.length == 0)
			{
				sErrors+=" Enter valid From Date";
			}
			if (sToDate.length == 0)
			{
				sErrors+=" Enter valid To Date";
			}
			
			if(isDate(sFromDate,"dd-MM-yyyy") && isDate(sToDate,"dd-MM-yyyy"))
			{
			 if(!compareDates(sFromDate,sToDate))
			 {
			  sErrors+=" From Date is greater than To Date.";
			 }
			}
			if(sErrors=="")
			 return true;
			else
			{
			 alert(sErrors); 
			 return false;
			}
	
	}
	
	function addhandlers(f)
	{
	
      for(var i = 0; i < f.length; i++)
      {
			var e = f[i];      
       		if (e.name == "txtClientID" || e.name == "txtSrchCliID" || e.name == "txtSettNo" || e.name == "txtMktType")
			{        
				e.onkeypress = new Function ("eventHandler('NUMBER','')") ;				
			
			}
			else 
			if ( e.name == "txtName")
			{        
				e.onkeypress = new Function ("eventHandler('STRING')") ;	
			
			}
			else 
			if (e.name == "txtISIN" )
			{        
				e.onkeypress = new Function ("eventHandler('ISIN')") ;	
				
			} 
			else 
			if (e.name == "txtBookingDate" ||e.name == "txtSrchFromDt" || e.name == "txtSrchToDt")
			{        
				e.onkeydown = new Function("date_onkeydown();");			
				
			}    
			   
			else 
			if ( e.name == "txtQuanity" ||e.name == "txtsettFees")
			{    
				e.onkeypress = new Function ("eventHandler('QUANTITY','')") ;	
				
			} 
			
		}      
		 return true ;
		
	}

	function lstChargeInfo_onChange()
	{
	 document.all("hdnCharge").value=document.all("lstChargeInfo").value;
	}

	function lstSrchChargeType_OnChange()
	{
	 document.all("hdnSrchCharge").value=document.all("lstSrchChargeType").value;
	 
	}
	
	function txtISIN_onChange()
	{
		document.all("txtISINDesc").value="";	
		GET_DECRIPTION_FOR_CODE('PledgeInit','ISIN',document.all("txtISIN").value,'txtISINDesc,');
	}
		</script>
</HEAD>
<body onload=body_Onload()>
<DIV></DIV>
<DIV 
style="Z-INDEX: 1; LEFT: 50px; VISIBILITY: visible; WIDTH: 90%; POSITION: absolute; TOP: 10px">
<form id=View_Adhoc_Charges method=post runat="server">
<table width="100%">
  <TR>
    <TD><asp:label id=lblTitle runat="server" Font-Bold="True" Font-Size="X-Small" Width="176px" Height="20px" CssClass="pageTitle">Ad-hoc Charge Details</asp:label>&nbsp;&nbsp; 
<asp:label id=lblMessage runat="server" CssClass="clsMsg" ForeColor="Red" WIDTH="526px"></asp:label></TD></TR>
  <TR>
    <TD></TD></TR></table>
<TABLE id=tblMainSecond style="HEIGHT: 211px" width="100%" 
  >
  <tr>
    <td vAlign=top align=left width="35%">
      <table id=tblViewAdhocDetails 
      style="BORDER-RIGHT: white 1px solid; BORDER-TOP: white 1px solid; BORDER-LEFT: white 1px solid; BORDER-BOTTOM: white 1px solid; HEIGHT: 112px" 
      cellSpacing=0 cellPadding=0 width="100%" border=0>
        <TR>
          <TD style="HEIGHT: 13px" vAlign=top>Charge 
          Type</TD>
          <TD style="HEIGHT: 13px" vAlign=top><SELECT 
            id=lstSrchChargeType style="WIDTH: 220px" 
            onchange=lstSrchChargeType_OnChange(); name=lstSrchChargeType 
             runat="server"></SELECT></TD></TR>
        <TR>
          <TD style="HEIGHT: 19px" vAlign=top>Date 
From</TD>
          <TD style="HEIGHT: 19px" vAlign=top colSpan=4 
            ><INPUT class=InputText id=txtSrchFromDt 
            style="WIDTH: 76px; HEIGHT: 20px" type=text maxLength=10 size=7 
            value="dd/mm/yyyy" name=txtSrchFromDt 
            runat="server">&nbsp;To <INPUT class=InputText id=txtSrchToDt 
            style="WIDTH: 81px; HEIGHT: 20px" type=text maxLength=10 size=8 
            value="dd/mm/yyyy" name=txtSrchToDt 
            runat="server"></TD></TR>
        <TR>
          <TD style="HEIGHT: 24px" vAlign=top>Client 
ID</TD>
          <TD style="HEIGHT: 24px" vAlign=top><INPUT 
            class=inputtext id=txtSrchCliID style="WIDTH: 76px; HEIGHT: 20px" 
            type=text maxLength=8 onchange=addZerosToLeft(this); size=8 
            name=txtSrchCliID runat="server">&nbsp;<BUTTON 
            class=InputButton id=cmdSrchCliID style="WIDTH: 20px; HEIGHT: 20px" 
            onclick=cmdSearchClientID_Onclick(); name=cmdSrchCliID type=button 
             value="...">...</BUTTON></TD></TR>
        <TR>
          <TD style="HEIGHT: 24px">
          Status
          </TD>
           <TD style="HEIGHT: 13px" vAlign=top><SELECT 
            id="lstStatus" style="WIDTH: 150px" 
            name=lstStatus 
             runat="server">
             <option selected> All</option>
              <option> Capture</option>
               <option> Released</option>
            
             </SELECT></TD>            
         
         </TR>
          <TR>
          <TD style="HEIGHT: 16px"></TD>
          <TD style="HEIGHT: 16px"></TD></TR>
        <TR>        
          <TD style="HEIGHT: 21px"></TD>
          <TD style="HEIGHT: 21px" vAlign=top><INPUT class=Inputbutton id=cmdSearch1 style="WIDTH: 80px; HEIGHT: 20px" accessKey=E onclick="return cmdSearch();" type=submit value=Search name=cmdSearch runat="server">&nbsp;<INPUT class=Inputbutton id=cmdClose style="WIDTH: 80px; HEIGHT: 20px" accessKey=C onclick="return cmdClose_onclick();" type=button value=Clear name=cmdClose runat="server"></TD></TR></table></td>
    <td vAlign=top align=left>
      <TABLE id=tblNewAdhoc 
      style="BORDER-RIGHT: white 1px solid; BORDER-TOP: white 1px solid; BORDER-LEFT: white 1px solid; WIDTH: 545px; BORDER-BOTTOM: white 1px solid; HEIGHT: 176px" 
      width=545>
        <TR>
          <TD style="WIDTH: 102px; HEIGHT: 13px">Charge 
            Type</TD>
          <TD style="WIDTH: 128px; HEIGHT: 13px" colSpan=3 
            ><SELECT id=lstChargeInfo style="WIDTH: 220px" 
            onchange=lstChargeInfo_onChange(); name=lstChargeInfo 
             
            runat="server"></SELECT>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</TD></TR>
        <TR>
          <TD style="WIDTH: 102px; HEIGHT: 19px">Client 
          ID</TD>
          <TD style="WIDTH: 159px; HEIGHT: 19px"><INPUT 
            class=inputtext id=txtClientID style="WIDTH: 104px; HEIGHT: 20px" 
            type=text maxLength=8 
            onchange=txtClientId_onChange();addZerosToLeft(this); size=12 
            name=txtClientID runat="server">&nbsp;<BUTTON 
            class=InputButton id=cmdClientID style="WIDTH: 20px; HEIGHT: 20px" 
            onclick=cmdClientID_Onclick(); name=cmdClientID type=button 
             value="...">...</BUTTON></TD>
          <TD style="HEIGHT: 19px" colSpan=2><INPUT 
            class=InputText id=txtName style="WIDTH: 215px; HEIGHT: 20px" 
            tabIndex=-1 readOnly type=text size=30 name=txtName 
             runat="server" Height="20px"><FONT color=red 
            >*</FONT></TD></TR>
        <TR>
          <TD style="WIDTH: 102px; HEIGHT: 16px" 
            >Settlement Fees</TD>
          <TD style="WIDTH: 159px; HEIGHT: 16px"><INPUT 
            class=InputText id=txtsettFees style="WIDTH: 105px; HEIGHT: 20px" 
            type=text maxLength=9 size=10 name=txtsettFees 
            runat="server" Height="20px" WIDTH="80px"><FONT color=red 
            >*</FONT></TD>
          <TD style="HEIGHT: 16px" colSpan=2>Booking 
            Date&nbsp; <INPUT class=InputText id=txtBookingDate 
            style="WIDTH: 81px; HEIGHT: 20px" type=text maxLength=10 size=8 
            value="dd/mm/yyyy" name=txtBookingDate 
            runat="server"><FONT color=red>*</FONT></TD></TR>
        <TR>
          <TD style="WIDTH: 102px; HEIGHT: 12px">ISIN</TD>
          <TD style="WIDTH: 159px; HEIGHT: 12px" colSpan=1 
            ><INPUT class=InputText id=txtISIN 
            style="WIDTH: 105px; HEIGHT: 20px" type=text maxLength=12 size=10 
            name=txtISIN runat="server" Height="20px" 
            WIDTH="80px" onblur="txtISIN_onChange();">&nbsp;<BUTTON class=InputButton id=cmdISIN 
            style="WIDTH: 20px; HEIGHT: 20px" onclick=cmdSearchISIN_Onclick(); 
            name=cmd type=button value="...">...</BUTTON> 
          <TD style="HEIGHT: 12px" colSpan=2><INPUT 
            class=InputText id=txtISINDesc style="WIDTH: 215px; HEIGHT: 20px" 
            tabIndex=-1 readOnly type=text size=34 name=txtISINDesc 
             runat="server" Height="20px" 
        WIDTH="273px"></TD></TR>
        <TR>
          <TD style="WIDTH: 102px; HEIGHT: 17px" 
          >Quantity</TD>
          <TD style="WIDTH: 159px; HEIGHT: 17px"><INPUT 
            class=InputText id=txtQuanity style="WIDTH: 105px; HEIGHT: 20px" 
            type=text maxLength=9 size=10 name=txtQuanity 
            runat="server" Height="20px" WIDTH="80px"> 
          <TD style="HEIGHT: 17px" colSpan=2><INPUT 
            id=hdnRecord_ID style="WIDTH: 13px; HEIGHT: 16px" type=hidden size=1 
            name=hdnRecord_ID runat="server"><INPUT 
            id=hdnCharge style="WIDTH: 13px; HEIGHT: 16px" type=hidden size=1 
            value=ALL name=hdnCharge runat="server"><INPUT 
            id=hdnSrchCharge style="WIDTH: 13px; HEIGHT: 16px" type=hidden 
            size=1 name=hdnSrchCharge runat="server"> 
            <INPUT id=hdnUserId style="WIDTH: 13px; HEIGHT: 16px" type=hidden 
            size=1 name=hdnUserId runat="server"><INPUT 
            id=hdnEntryBy style="WIDTH: 13px; HEIGHT: 16px" type=hidden size=1 
            name=hdnEntryBy runat="server"> </TD></TR>
        <TR>
          <TD style="WIDTH: 102px; HEIGHT: 15px" 
            >Settlement No</TD>
          <TD style="WIDTH: 159px; HEIGHT: 15px"><INPUT 
            class=InputText id=txtSettNo style="WIDTH: 105px; HEIGHT: 20px" 
            type=text maxLength=7 size=10 name=txtSettNo 
            runat="server" Height="20px" WIDTH="80px"> 
          <TD style="HEIGHT: 15px" colSpan=2>Market 
            Type&nbsp;&nbsp; <INPUT class=InputText id=txtMktType 
            style="WIDTH: 105px; HEIGHT: 20px" type=text maxLength=2 size=12 
            name=txtMktType runat="server" Height="20px" 
            WIDTH="134px"></TD></TR>
        <TR>
          <TD style="WIDTH: 102px; HEIGHT: 2px" colSpan=4 
          ></TD></TR>
        <TR>
          <td></td>
          <TD align=left colSpan=3><INPUT class=inputbutton id=cmdNew style="WIDTH: 80px; HEIGHT: 20px" accessKey=N onclick=cmdNew_Click(); type=button value=New name=cmdNew runat="server">&nbsp;<INPUT class=InputButton id=cmdSave style="WIDTH: 80px; HEIGHT: 20px" accessKey=S onclick="return cmdSave_OnClick();" type=submit value=Save name=cmdSave runat="server">&nbsp;<INPUT class=inputbutton id=cmdUpdate style="WIDTH: 80px; HEIGHT: 20px" disabled accessKey=U onclick="return cmdUpdate_OnClick()" type=submit value=Update name=Submit1 runat="server">&nbsp;<INPUT class=inputbutton id=cmdDelete style="WIDTH: 80px; HEIGHT: 20px" disabled accessKey=D onclick="return cmdDelete_OnClick()" type=submit value=Delete name=cmdDelete runat="server">&nbsp;<INPUT class=inputbutton id=cmdAuthorise style="WIDTH: 80px; HEIGHT: 20px" disabled accessKey=A onclick="return cmdAuthorise_OnClick();" type=submit value=Authorise name=cmdAuthorise runat="server">&nbsp; </TD></TR></TABLE></td></tr></TABLE>
<TABLE id=MainPanel cellSpacing=1 cellPadding=1 width="100%" border=0 runat="server">
  <TR>
    <TD width="100%"><asp:button id=cmdFirst accessKey=[ runat="server" Width="20px" Height="20px" CssClass="InputButton" Text="<<"></asp:button>&nbsp; 
<asp:button id=cmdPrev accessKey=, runat="server" Width="20px" Height="20px" CssClass="InputButton" Text="<"></asp:button>&nbsp;Page 
<asp:label id=currentpg runat="server" Width="16px">1</asp:label>&nbsp;of&nbsp; 
<asp:label id=TotalPg runat="server" Width="19px">1</asp:label><asp:button id=cmdNext accessKey=. runat="server" Width="20px" Height="20px" CssClass="InputButton" Text=">"></asp:button>&nbsp; 
<asp:button id=cmdLast accessKey=] runat="server" Width="20px" Height="20px" CssClass="InputButton" Text=">>"></asp:button>&nbsp;</TD></TR>
  <TR>
    <TD>
      <DIV id=divResult style="OVERFLOW: auto; WIDTH: 100%; HEIGHT: 200px" 
      ><asp:xml id=XmlViewAdhocCharges runat="server" TransformSource="css/View_Adhoc_Charges_Transactions.xslt"></asp:xml></DIV></TD></TR></TABLE></form></DIV>
	</body>
</HTML>
