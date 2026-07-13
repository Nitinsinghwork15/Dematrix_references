<%@ Page language="c#" Codebehind="SlipBookRequisition.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.SlipBookRequisition" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
  <HEAD>
		<title>Slip Book Requisition</title>
<meta content="Microsoft Visual Studio 7.0" name=GENERATOR>
<meta content=C# name=CODE_LANGUAGE>
<meta content=JavaScript name=vs_defaultClientScript>
<meta content=http://schemas.microsoft.com/intellisense/ie5 name=vs_targetSchema><LINK href="css/eDPBOSS.css" type=text/css rel=stylesheet ><LINK href="css/menu.css" type=text/css rel=stylesheet ><LINK href="css/tabsheet.css" type=text/css rel=stylesheet >
<SCRIPT language=Javascript src="../core/scripts/menu.js"></SCRIPT>

<SCRIPT language=Javascript src="scripts/util.js"></SCRIPT>

<SCRIPT language=Javascript src="../core/scripts/util.js"></SCRIPT>

<SCRIPT language=Javascript src="scripts/tabsheet.js"></SCRIPT>

<SCRIPT language=Javascript src="../core/scripts/maskcontrols.js"></SCRIPT>

<script>
		function cmdSearch_Click()
		{
			var retValCompare=true;
			var sFromDate = document.all("txtRecievedOnFrom").value;
			var sToDate = document.all("txtRecievedOnTo").value;
			
			if(sFromDate == "dd/mm/yyyy" && sToDate != "dd/mm/yyyy")
			{
				alert("Enter valid Date range.");
				return false;
			}
			if(sFromDate != "dd/mm/yyyy" && sToDate == "dd/mm/yyyy")
			{
				alert("Enter valid Date range.");
				return false;
			}
			
			if(sFromDate != "dd/mm/yyyy" && sToDate != "dd/mm/yyyy")
			{
				if(isDate(sFromDate,"dd/MM/yyyy") && isDate(sToDate,"dd/MM/yyyy"))
				{
				retValCompare = compareDates(sFromDate,sToDate);
				}
				else
				{
				return false;
				}
							
			}	
			if(!retValCompare)
			{
				alert("Entry on From Date is greater than entry To Date.");
				return false;	
			}
		
		}
		function optPOA_Click(bFlag)
		{
			document.all("txtRequesterId").onkeypress = new Function ("eventHandler('NUMBER')") ; 
			document.all("txtRequesterId").value = "";
			document.all("txtRequesterId").maxLength = 16;
			document.all("txtRequesterId").size=18;
			document.all("txtRequesterId").style.width = "160px";
			document.all("txtRequesterId").onblur="";
			document.all("txtDPId").style.display = "none";
		}
		function optClient_Click(bFlag)
		{
			document.all("txtRequesterId").onkeypress = new Function ("eventHandler('NUMBER')") ; 
			document.all("txtRequesterId").value = "";
			document.all("txtRequesterId").maxLength = 8;
			document.all("txtRequesterId").size="9";
			document.all("txtRequesterId").style.width = "88px";
			document.all("txtRequesterId").onblur= new Function ("addZerosToLeft(document.all('txtRequesterId'))") ;
			document.all("txtDPId").style.display = "inline";
			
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
			var businessdate = window.parent.frames("Header").document.all('lblCDSLBusinessDate').innerText;
			document.all("txtReceivedOn").value =  businessdate  + ' ' + document.all("txtReceivedOn").value;
			var txtSeries = document.all("txtSeries");
			var txtRecievedOnFrom = document.all("txtRecievedOnFrom");
			var txtRecievedOnTo = document.all("txtRecievedOnTo");
			
			if(document.all("optClient").checked )
				document.all("txtRequesterId").onblur= new Function ("addZerosToLeft(document.all('txtRequesterId'))") ;
			else
				document.all("txtRequesterId").onblur= "";
			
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
	    var BusinessDate = window.parent.frames("Header").document.all('lblCDSLBusinessDate').innerText;
	    var futureRecdOnErrFlag =0;
	    var sErrors="";
	   		
		if(document.all("optClient").checked)
		{	 		 
			if(trim(document.all("txtRequesterId").value)=="")
	 			 sErrors =  sErrors + "\nMissing Client Id";
	 	}
		if(document.all("optPOA").checked)
		{	 		 
			if(trim(document.all("txtRequesterId").value)=="")
	 			 sErrors =  sErrors + "\nMissing POA Id";
	 		if(trim(document.all("txtRequesterId").value).length < 16)
	 			sErrors =  sErrors + "\nInvalid POA Id. POA Id must be 16 digit long.";
	 		
	 		if(trim(document.all("txtRequesterId").value).substring(0,1) !=  "2" )
	 			sErrors =  sErrors + "\nInvalid POA Id. POA Id must start with 2.";
	 			
	 	}
	 
	var NoOfBooks =  document.all("txtNoOfBooks").value;		
		if(NoOfBooks=='')
			 sErrors =  sErrors + "\n" + "Missing No. Of Books";
			else
			{
				if(NoOfBooks <= 0 )
				sErrors =  sErrors + "\n" + "Invalid No. Of Books";
				
			}
			

	var BookSize =  document.all("txtBookSize").value;		
		if(BookSize=='')
			 sErrors =  sErrors + "\n" + "Missing Book Size";
		else
		{
			if(BookSize <= 0)
			sErrors =  sErrors + "\n" + "Invalid Book Size";
			/*if(BookSize > 20)
				sErrors =  sErrors + "\n" + "Enter book size less than or equal to 20.";
			*/
		}							
		var RecdDate = document.all("txtReceivedOn").value.substring(0,10);			 
	 	if(document.all("txtReceivedOn").value == "")
	 	{
	 		 sErrors = sErrors + "\n"  + "Invalid Received on Date";
	 		 futureRecdOnErrFlag =1;
	 	}
	 	else if(!isDate(RecdDate,"dd/MM/yyyy"))
		{
			 sErrors = sErrors + "\n"  + "Invalid Received on Date";
			 futureRecdOnErrFlag =1;
		}
	 	else
	 	{
 			if(!compareDates(RecdDate,BusinessDate))
 			{
 			sErrors = sErrors + "\n"  + "Invalid Received on Date, future date not allowed";
 			futureRecdOnErrFlag =1;
 			}
 		}
					
		if(sErrors == "")
		{
			return true;
		}		
		else
		{			
			alert(sErrors);
			if(futureRecdOnErrFlag == 1 && cmdFlag=="SAVE")
			{
			RecdOnDateTime = document.all("txtReceivedOn").value;
			RecdOnDateTime = RecdOnDateTime.replace(RecdOnDateTime.substring(0,11),'');
			document.all("txtReceivedOn").value =  BusinessDate  + ' ' + RecdOnDateTime;;
			}
			return false;
		}
	}
//////
 
	function cmdSearchClients_OnClick()
		{ 
			
			
			if(document.all("optClient").checked)
			{
				var oArg = new Object();
				oArg.AcctType = "All" ;
				var retVal; 
				retVal = window.showModalDialog("FrameBOClientHelpList.htm",oArg); 
				if(retVal != null)
				{
				//document.all("txtClientId").value=retVal.ClientId;
				document.all("txtRequesterId").value=retVal.ClientId.substring(8,16);
			//	document.all("txtClientDPID").value=retVal.ClientId.substring(0,8);

				}
			}
			else
			{
				/*var URL="../cdsl/POAHelpList.aspx?MODE=Show";
				var retVal =window.showModalDialog(URL);
				if (retVal != null)
				{				
					document.getElementById("txtRequesterId").value =retVal.SchemeCode;
				}
				*/
				
				var retVal; 
				retVal = window.showModalDialog("FramePOAHelpList.htm"); 
				if(retVal == null)
					{
						return;
					}	 
				document.all("txtRequesterId").value=retVal.SchemeCode;
			}
		} 

//////

function  cmdSearchClientsInSearch_OnClick()
{
			var oArg = new Object();
			oArg.AcctType = "All" ;
			var retVal; 
			retVal = window.showModalDialog("FrameBOClientHelpList.htm",oArg); 
			if(retVal != null)
			{			
			document.all("txtSearchRequesterId").value=retVal.ClientId.substring(8,16);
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
	document.all("ddlInstCode").selectedIndex=0;
	document.all("optClient").checked=true;
	//var businessdate = window.parent.frames("Header").document.all('lblCDSLBusinessDate').innerText;
	//document.all("txtReceivedOn").value =  businessdate  + ' ' + document.all("txtReceivedOn").value;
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
			e.name == "txtExecutionDate" ||
			e.name == "txtRecievedOnTo" )
			{   
			
				e.onkeydown = new Function("date_onkeydown();");			
			}        
        // numbers  
        
        else if (e.name == "txtNoOfBooks" || e.name == "txtBookSize" || e.name == "txtRequesterId" )
        {        
			e.onkeypress = new Function ("eventHandler('NUMBER')") ;	
        }
        else if(e.name == "txtLocation" || e.name == "txtSearchRequesterId")
		{
			e.onkeypress = new Function ("eventHandler('NUMBER')") ;	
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
	
			function cmdDelete_OnClick()
			{
				var RetVal = confirm("Are you sure, you want to delete an entry");
				//alert("RetVal: "+RetVal);
				//if(
				return RetVal;
			}
		</script>
</HEAD>
<body language=javascript 
onload=InitializeMenuArea();body_onload();addhandlers(document.all)>
<DIV 
style="Z-INDEX: 1; LEFT: 40px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 10px">
<form id=InwardSlips method=post runat="server">
<TABLE id=Table2 style="WIDTH: 100%" cellSpacing=0 cellPadding=0 align=center 
border=0>
  <TR>
    <TD align=left><asp:label id=lblTitle runat="server" CssClass="pageTitle" Font-Size="X-Small" Font-Bold="True" Width="413px"> Slip Book Requisition</asp:label></TD></TR>
  <TR>
    <TD align=left><asp:label id=lblMessage runat="server" Width="330px" ForeColor="Red">Label</asp:label></TD></TR>
  <TR>
    <td>
      <table 
      style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; WIDTH: 100%; BORDER-BOTTOM: 1px solid" 
      borderColor=black>
        <tr>
          <td>
            <TABLE id=Table4 
            style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; WIDTH: 100%; BORDER-BOTTOM: 1px solid" 
            cellSpacing=0 cellPadding=1 width="100%" border=1 
            >
              <TR>
                <TD style="HEIGHT: 23px">Issue Type</TD>
                <TD style="HEIGHT: 23px"><INPUT 
                  id=optClient onclick=optClient_Click(this.checked) type=radio 
                  CHECKED value=optClient name=optIssueType 
                  runat="server">&nbsp;Client&nbsp;&nbsp;&nbsp; <INPUT id=optPOA 
                  onclick=optPOA_Click(this.checked) type=radio value=optPOA 
                  name=optIssueType runat="server">POA</TD>
                <TD style="WIDTH: 94px; HEIGHT: 23px" 
                  >Client/POA ID</TD>
                <TD style="HEIGHT: 23px" colSpan=3><INPUT 
                  class=InputText id=txtDPId style="WIDTH: 88px; HEIGHT: 20px" 
                  readOnly type=text maxLength=8 size=9 name=txtDPId 
                   runat="server"><INPUT class=InputText 
                  id=txtRequesterId onblur=addZerosToLeft(this) 
                  style="WIDTH: 88px; HEIGHT: 20px" type=text maxLength=8 size=9 
                  name=txtRequesterId 
                  runat="server">&nbsp;<BUTTON class=InputButton 
                  id=cmdSearchClient style="WIDTH: 20px; HEIGHT: 20px" 
                  accessKey=S onclick="return cmdSearchClients_OnClick();" 
                  tabIndex=0 type=button runat="server" 
                  value="Save">...</BUTTON></TD></TR>
              <TR>
                <TD>Instruction Type&nbsp;</TD>
                <TD><INPUT class=InputText id=txtInstType 
                  style="DISPLAY: none; VISIBILITY: hidden; WIDTH: 182px; HEIGHT: 20px" 
                  readOnly type=text size=25 name=Text1 
                  runat="server"><SELECT id=ddlInstCode name=ddlInstCode 
                   runat="server"></SELECT></TD>
                <TD style="WIDTH: 94px">No. Of Books</TD>
                <TD style="WIDTH: 105px"><INPUT 
                  class=InputText id=txtNoOfBooks 
                  style="WIDTH: 84px; HEIGHT: 20px" type=text maxLength=5 size=8 
                  value=01 name=txtNoOfBooks runat="server" 
                  Width="70px"></TD>
                <TD>Book Size</TD>
                <TD><INPUT class=InputText id=txtBookSize 
                  style="WIDTH: 62px; HEIGHT: 20px" type=text maxLength=4 size=5 
                  name=txtNoOfBooks runat="server" 
                  Width="72px"></TD></TR>
              <TR>
                <TD>Received On</TD>
                <TD><INPUT class=InputText 
                  id=txtReceivedOn style="HEIGHT: 20px" type=text maxLength=19 
                  size=19 name=txtReceivedOn runat="server" 
                  Width="70px"></TD>
                <TD style="WIDTH: 94px"></TD>
                <TD colSpan=3></TD></TR>
              <TR>
                <TD></TD>
                <TD>&nbsp;&nbsp;</TD>
                <TD align=right colSpan=5><INPUT 
                  id=hdnRequestId style="WIDTH: 14px; HEIGHT: 19px" type=hidden 
                  size=1 name=Hidden1 runat="server">&nbsp; 
<INPUT class=inputbutton id=cmdNew style="WIDTH: 80px; HEIGHT: 20px" accessKey=N onclick=cmdNew_Click(); type=button value=New name=cmdNew runat="server"> 
<INPUT class=InputButton id=cmdSave style="WIDTH: 80px; HEIGHT: 20px" accessKey=S onclick="return validateEntry('SAVE');" type=submit value=Save name=cmdSave runat="server"> 
<INPUT class=inputbutton id=cmdUpdate style="WIDTH: 80px; HEIGHT: 20px" disabled accessKey=U onclick="return validateEntry('UPDATE')" type=submit value=Update name=Submit1 runat="server"> 
<INPUT class=inputbutton id=cmdDelete style="WIDTH: 80px; HEIGHT: 20px" disabled accessKey=D onclick="return cmdDelete_OnClick()" type=submit value=Delete name=cmdDelete runat="server"> 
                  <INPUT id=hdnTimeStamp style="WIDTH: 17px; HEIGHT: 19px" 
                  type=hidden size=1 name=hdnTimeStamp 
                  runat="server" 
      width="0px"></TD></TR></TABLE></TD></TR></TABLE><asp:label id=Label1 runat="server" CssClass="pageTitle" Font-Size="X-Small" Font-Bold="True" Width="413px">View  Slip  Book Requests</asp:label>
      <TABLE 
      style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; WIDTH: 100%; BORDER-BOTTOM: 1px solid; HEIGHT: 206px" 
      borderColor=black>
        <TR>
          <TD>
            <TABLE id=Table3 
            style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; WIDTH: 100%; BORDER-BOTTOM: 1px solid" 
            cellSpacing=0 cellPadding=0 width=604 border=1 
              >
              <TR>
                <TD style="WIDTH: 137px; HEIGHT: 22px" 
                  >Instruction&nbsp;Type&nbsp;&nbsp;&nbsp;&nbsp;</TD>
                <TD style="HEIGHT: 22px"><asp:dropdownlist id=ddlInstCodeSearch runat="server" Width="200px"></asp:dropdownlist></TD>
                <TD style="HEIGHT: 22px">Issue 
                  Type&nbsp;&nbsp;&nbsp;<INPUT id=rdClient type=radio CHECKED 
                  value=optClient name=optIssueType1 
                  runat="server">&nbsp;Client&nbsp;&nbsp;&nbsp;&nbsp; <INPUT 
                  id=rdPOA type=radio value=optPOA name=optIssueType1 
                   runat="server"> &nbsp;POA</TD></TR>
              <TR>
                <TD style="WIDTH: 137px; HEIGHT: 15px" 
                  >Requester&nbsp;ID&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</TD>
                <TD style="HEIGHT: 15px" align=left 
                  ><INPUT class=InputText id=txtSearchDPId 
                  style="WIDTH: 80px; HEIGHT: 20px" type=text maxLength=16 
                  size=8 name=txtSearchDPId 
                  runat="server">&nbsp;<INPUT class=InputText 
                  id=txtSearchRequesterId onblur=addZerosToLeft(this) 
                  style="WIDTH: 88px; HEIGHT: 20px" type=text maxLength=8 size=9 
                  name=txtSearchRequesterId 
                  runat="server">&nbsp;<BUTTON class=InputButton id=Button1 
                  style="WIDTH: 20px; HEIGHT: 20px" accessKey=S 
                  onclick=cmdSearchClientsInSearch_OnClick(); tabIndex=0 
                  type=button runat="server" 
                  value="Save">...</BUTTON></TD>
                <TD style="HEIGHT: 15px" align=left 
                  >Location &nbsp; <INPUT class=inputtext 
                  id=txtLocation style="WIDTH: 110px; HEIGHT: 20px" type=text 
                  maxLength=6 onchange="ClearDescription('txtLocationName');" 
                  size=13 name=txtLocation runat="server"> <INPUT class=inputbutton id=cmdSearchLocations style="WIDTH: 20px; HEIGHT: 20px" onclick=cmdSearchLocations_onclick() type=button value=... name=cmdSearchLocations runat="server"> 
                  <INPUT class=inputtext id=txtLocationName 
                  style="WIDTH: 124px; HEIGHT: 20px" readOnly type=text 
                  maxLength=15 size=15 name=txtLocationName 
                  runat="server">&nbsp;</TD></TR>
              <TR>
                <TD style="WIDTH: 137px; HEIGHT: 27px" 
                  >Received&nbsp;On 
                From&nbsp;&nbsp;&nbsp;&nbsp;</TD>
                <TD style="HEIGHT: 27px"><INPUT 
                  class=InputText id=txtRecievedOnFrom 
                  style="WIDTH: 81px; HEIGHT: 20px" type=text maxLength=10 
                  size=8 value="dd/mm/yyyy" name=Text1 
                  runat="server">&nbsp;To <INPUT class=InputText 
                  id=txtRecievedOnTo style="WIDTH: 82px; HEIGHT: 20px" type=text 
                  maxLength=10 size=8 value="dd/mm/yyyy" name=Text2 
                   runat="server"></TD>
                <td style="HEIGHT: 27px" 
                  >Status&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<SELECT 
                  id=lstsStatus style="WIDTH: 118px" tabIndex=12 name=lstStatus 
                   runat="server"> <OPTION value=ALL 
                    selected>ALL</OPTION> <OPTION value=Y 
                    >Issued</OPTION> <OPTION value=N 
                    >Pending</OPTION></SELECT></TD></TR>
              <TR>
                <TD style="WIDTH: 137px; HEIGHT: 15px"></TD>
                <TD style="HEIGHT: 15px" align=right></TD>
                <TD style="HEIGHT: 15px" align=right colSpan=2 
                ><INPUT class=InputButton id=cmdSearch style="WIDTH: 80px; HEIGHT: 20px" accessKey=S onclick="return cmdSearch_Click();" type=submit value=Search name=cmdSave runat="server"></TD></TR>
              <TR>
                <TD colSpan=2>
<asp:button id=cmdFirst accessKey={ designtimesp="10515" runat="server" CssClass="InputButton" Width="24px" Text="<<" Height="18px"></asp:button>&nbsp;<asp:button id=CmdPrev accessKey="<" runat="server" CssClass="Inputbutton" Width="24px" Text="<" Height="18px" CausesValidation="False"></asp:button>Page 
<asp:label id=currentpg runat="server" Width="21px">1</asp:label>&nbsp;of&nbsp; 
<asp:label id=TotalPg runat="server" Width="23px">1</asp:label>&nbsp;&nbsp; 
<asp:button id=cmdNext accessKey=">" runat="server" CssClass="Inputbutton" Width="26px" Text=">" Height="18px" CausesValidation="False"></asp:button>
<asp:button id=cmdLast accessKey=} designtimesp="10520" runat="server" CssClass="InputButton" Width="23px" Text=">>" Height="18px"></asp:button></TD>
                <TD></TD></TR>
              <TR>
                <TD colSpan=3>
<asp:xml id=xmlSlipBookRequisition runat="server" TransformSource="css/SlipBookRequests.xslt"></asp:xml></TD></TR>
              <TR>
                <TD align=right colSpan=2></TD>
                <TD align=right 
        ></TD></TR></TABLE></TD></TR></TABLE></TD></TR></TABLE></FORM></DIV>
	</body>
</HTML>
