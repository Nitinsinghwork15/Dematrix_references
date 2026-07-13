<%@ Page language="c#" Codebehind="FRM_RPT_BOAcctFreeze.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.FRM_RPT_BOAcctFreeze" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
  <HEAD>
		<title>FRM_RPT_BOAcctFreeze</title>
<meta name=GENERATOR content="Microsoft Visual Studio .NET 7.1">
<meta name=CODE_LANGUAGE content=C#>
<meta name=vs_defaultClientScript content=JavaScript>
<meta name=vs_targetSchema content=http://schemas.microsoft.com/intellisense/ie5><LINK rel=stylesheet type=text/css href="css/eDPBOSS.css" ><LINK rel=stylesheet type=text/css href="css/menu.css" ><LINK rel=stylesheet type=text/css href="css/tabsheet.css" >
<SCRIPT language=Javascript src="../core/scripts/maskcontrols.js"></SCRIPT>

<SCRIPT language=Javascript src="../core/scripts/util.js"></SCRIPT>

<SCRIPT language=Javascript src="../nsdl/scripts/util.js"></SCRIPT>

<SCRIPT language=Javascript src="../core/scripts/menu.js"></SCRIPT>

<SCRIPT language=Javascript src="scripts/util.js"></SCRIPT>

<script language=javascript>
		
		var selectedCC ;
		var selectedMarket ;
		var sError="";	
		/*function getSignatureClientId()
		{
			return document.all("TxtClientId").value;
		}*/
		
		function configOnclick() 
  		{
			var oArg = new Object();		
			var oArgType= new Object();	
			oArgType.ExportType=document.all("ExportType").value;
			var oReturnValue= window.showModalDialog("RPT_ExportType.aspx",oArgType,"dialogWidth:400px;dialogHeight:300px");
			document.all("ExportType").value= oReturnValue.ExportType;
			document.all("DisplayType").value= oReturnValue.Download;
		}
		
		function showNotesDialog()
		{
			var InputVal = new Object();
			InputVal.Note1 =document.all("txtNote1").value;
			InputVal.Note2 =document.all("txtNote2").value;
			InputVal.Note3 =document.all("txtNote3").value;
			InputVal.Note4 =document.all("txtNote4").value;
			
			var retVal = window.showModalDialog("ReportNotes.htm",InputVal);
			document.all("txtNote1").value=(retVal.Note1);
			document.all("txtNote2").value=(retVal.Note2);
			document.all("txtNote3").value=(retVal.Note3);
			document.all("txtNote4").value=(retVal.Note4);
		}
		
		function cmdGroupIdSearch_onclick()
		{
			var oArg = null;
			var retVal = window.showModalDialog("FrameGroupHelpList.htm",oArg);			
			if (retVal != null)
			{						
				document.all("txtGroupId").value = retVal.GroupId;		
			}
		}
		
		function cmdSearchScheme_onclick()
		{
		var oArg = null;
		var retVal = window.showModalDialog("FrameBillSchemeHelpList.htm",oArg);			
		if (retVal != null)
			{				
				document.all("txtScheme").value =retVal.SchemeCode;
			}
		}
		
		function cmdSearchISIN_Onclick()
		{
			var retVal; 
			retVal = window.showModalDialog("FrameISINHelpList.htm"); 
			if (retVal != null)
			{
				document.all("txtIsinNo").value=retVal.Isin;
			}
			return;
		}
				
		
		function addhandlers(f)
		{
			for(var i = 0; i < f.length; i++)
			{
				var e = f[i];      
				if (e.name == "TxtClientId" ||e.name == "TxtToClientId" )
				{   
					e.onkeypress = new Function ("eventHandler('NUMBER')");		
				}        
				else if (e.name == "TxtfromDate" || e.name == "TxtToDate" ) 
				{   
					e.onkeydown = new Function("date_onkeydown();");
				} 
				else
				{
					e.onkeypress = new Function ("eventHandler('STRING')");	
				} 
			}
			return true;
		}
		
		function cmdClear_onClick()
		{  
		    document.all("TxtClientId").value="";
		    document.all("TxtToClientId").value="";
		    document.all("TxtfromDate").value="dd/mm/yyyy";
			document.all("TxtToDate").value="dd/mm/yyyy";
			document.all("ddlFreezeStatus").selectedIndex = 0 ;
			document.all("lstSortLevel1").selectedIndex=0;
			document.all("lstSortLevel2").selectedIndex=0;
			document.all("lstSortLevel3").selectedIndex=0;
		}
		function submitMe()
		{
			
			var retVal = false;
			var sFromClient = document.all("TxtClientId").value;
			var sToClient = document.all("TxtToClientId").value;
			var sFromDate =document.all("TxtfromDate").value;
			var sToDate =document.all("TxtToDate").value;
			var sError = "";
		
			try
			{
				var retValCompare = false; 
				if(sFromDate != "dd/mm/yyyy" && sToClient != "dd/mm/yyyy")
				{
					retValCompare = compareDates(sFromDate,sToDate);
				
					if(!retValCompare)
					{
						sError = sError + "\nFrom Date cannot be greater than To Date.";
						sFromDate.value="dd/mm/yyyy";
						sToDate.value="dd/mm/yyyy";
					}
				}
			}
			catch(err)
			{
				alert("Invalid Date");
				return false;
			}
			
			
			
			return sError;
		}
		
		function cmdGenerate_onclick()
		{ 
			var sError = "";
			var sFromClient = document.all("TxtClientId").value;
			var sToClient = document.all("TxtToClientId").value;
			
			if(document.all("lstSortLevel2").value == "0" && document.all("lstSortLevel3").value != "0" )
			{
					sError = sError + "Invalid selection,Select Sort level 2.\n";
			}
			if((document.all("lstSortLevel1").value==document.all("lstSortLevel2").value) ||(document.all("lstSortLevel1").value==document.all("lstSortLevel3").value))
			{
				sError = sError + "Invalid selection,Two sort levels can not be same.\n";
			}
			if(document.all("lstSortLevel2").value !="0" &&document.all("lstSortLevel3").value != "0")
			{
				if((document.all("lstSortLevel2").value==document.all("lstSortLevel3").value))
				{
				 sError = sError + "Invalid selection,Two sort levels can not be same.\n";
				}
			}
			
			  if(sError != "")
			 {
				alert(sError);
				document.all("TxtClientId").focus();
				return false;
			 }
			
		
		    var sError = submitMe();
		   
		    if(sError != "")
			{
				alert(sError);
				return false;
			}	
			
			Get_DP_Details();
			var ExpType="";
			ExpType=document.all("ExportType").value;
			
			var xml1="";
			Display=document.all("DisplayType").value;
			var ClientId="";
			var ToClientId="";
			var FromDate="NULL";
			var ToDate="NULL";
			var FreezeStatus="NULL";
			
			var sSortBy1="";
			var sSortBy2="";
			var sSortBy3="";

			
			sSortBy1 = document.all("lstSortLevel1").value 				
			
			if(document.all("lstSortLevel2").value !="0") 
				sSortBy2 = document.all("lstSortLevel2").value 
			if(document.all("lstSortLevel2").value !="0") 
				sSortBy3 = document.all("lstSortLevel3").value 
			
			FreezeStatus=document.all("ddlFreezeStatus").value;
			if (FreezeStatus == 'All')
				FreezeStatus="NULL";
			
			if(document.all("TxtClientId").value=="")
				ClientId= "NULL";
			else
				ClientId = document.all("TxtClientId").value;
			
			if(document.all("TxtToClientId").value=="")
				ToClientId= "NULL";
			else
				ToClientId = document.all("TxtToClientId").value;
			
			if(document.all("TxtfromDate").value=="dd/mm/yyyy")
				FromDate= "NULL";
			else
				FromDate = document.all("TxtfromDate").value;//.substring(6,10) + "-" + document.all("TxtfromDate").value.substring(3,5) + "-" + document.all("TxtfromDate").value.substring(0,2); 
			
			if(document.all("TxtToDate").value=="dd/mm/yyyy")
				ToDate= "NULL";
			else
				ToDate = document.all("TxtToDate").value ;//document.all("TxtToDate").value.substring(6,10) + "-" + document.all("TxtToDate").value.substring(3,5) + "-" + document.all("TxtToDate").value.substring(0,2); 

			xml1 += "<REQUEST>";
			xml1 += "<REPORT REPORTNAME=\"XYZ\" EXPORTTYPE=\"";
			xml1 +=ExpType;
			xml1 +="\" RPTNAME=\"RPT_BOFREEZE_ClientDetails.rpt\">";
			xml1 += "<PARAMETERS>";
			xml1 += "<PARAM NAME=\"@FREEZE_STATUS\" VALUE=\"" + FreezeStatus + "\" TYPE=\"STRING\" SIZE=\"1\" />";
		    xml1 += "<PARAM NAME=\"@FROM_CLIENT_ID\" VALUE=\"" + ClientId + "\" TYPE=\"INT\" SIZE=\"7\" />";
			xml1 += "<PARAM NAME=\"@TO_CLIENT_ID\" VALUE=\"" + ToClientId + "\" TYPE=\"INT\" SIZE=\"1\" />";
			xml1 += "<PARAM NAME=\"@FREEZE_PERIOD_FROM\" VALUE=\"" + FromDate + "\" TYPE=\"DATETIME\" SIZE=\"10\" />";
			xml1 += "<PARAM NAME=\"@FREEZE_PERIOD_TO\" VALUE=\"" + ToDate + "\" TYPE=\"DATETIME\" SIZE=\"10\" />";
			xml1 += "<PARAM NAME=\"@SORT_ON1\" VALUE=\"" + sSortBy1 + "\" TYPE=\"STRING\" SIZE=\"30\" />";
			xml1 += "<PARAM NAME=\"@SORT_ON2\" VALUE=\"" + sSortBy2 + "\" TYPE=\"STRING\" SIZE=\"30\" />";
			xml1 += "<PARAM NAME=\"@SORT_ON3\" VALUE=\"" + sSortBy3 + "\" TYPE=\"STRING\" SIZE=\"30\" />";
			xml1 += "</PARAMETERS>";
			xml1 += "<DISPLAYSETTING TYPE=\""+Display+"\" />";
			xml1 += "</REPORT>";
			xml1 += "</REQUEST>";
			
			document.all("Rptxml").value = escape(xml1);
			return true;
		}
		
		function TxtClientId_onChange()
		{ 
			var sClient_ID = document.all("TxtClientId").value;
			if(sClient_ID!="")
				if(sClient_ID.length < 8 )
				{
					sError="Enter 8 digit Client ID";
					alert(sError);
					document.all("TxtClientId").value="";
					document.all("TxtClientId").focus();
					return false;
				}
				document.all("TxtToClientId").value=sClient_ID;
			
		}
		function TxtToClientId_onChange()
		{ 
			var sClient_ID = document.all("TxtToClientId").value;
			if(sClient_ID!="")
				if(sClient_ID.length < 8 )
				{
					sError="Enter 8 digit Client ID";
					alert(sError);
					document.all("TxtToClientId").value="";
					document.all("TxtToClientId").focus();
					return false;
				}
				
		}
		
		
		function cmdSearchBranch_onclick()
		{
		var oArg = null;
		var retVal = window.showModalDialog("../NSDL/FrameBranchHelpList.htm",oArg);			
		if (retVal != null)
			{				
				document.all("txtBranch").value =retVal.BranchCode;
			}
		}
		
		function cmdSearchSourceClient_Onclick()
		{
			var retVal; 
			var oArg = null;
			var oArg = new Object();
			
			oArg.AcctType="NonCM";
			retVal = window.showModalDialog("../NSDL/FrameBOClientHelpList.htm",oArg); 	
		
			if(retVal == null)
			{
				return;
			}	
			document.all("TxtClientId").value=retVal.ClientId;
		}
		function cmdSearchToClient_Onclick()
		{
			var retVal;
			var oArg = null;
			var oArg = new Object();
			oArg.AcctType="NonCM";
			retVal = window.showModalDialog("../NSDL/FrameBOClientHelpList.htm", oArg); 
			if(retVal == null)
			{
				return;
			}	
			document.all("TxtToClientId").value=retVal.ClientId;
		}
	
		
		
		</script>
</HEAD>
<body 
onload=InitializeMenuArea();addhandlers(document.all);>
<DIV 
style="Z-INDEX: 1; POSITION: absolute; WIDTH: 95%; VISIBILITY: visible; TOP: 5px; LEFT: 50px">
<form id=FRM_RPT_BOAcctFreeze method=post runat="server">
<table width="100%">
  <TR>
    <TD><asp:label id=lblTitle runat="server" BackColor="Transparent" CssClass="pagetitle" Width="70%">Accounts Frozen At Backoffice</asp:label><INPUT 
      style="WIDTH: 16px" id=hdnSessionUserId size=1 type=hidden name=Hidden1 
       runat="server"> </TD></TR>
  <tr>
    <TD><asp:label id=lblMessage runat="server" CssClass="LabelError" Width="131px"></asp:label></TD></tr></table>
<TABLE id=Table1 border=1 cellSpacing=0 cellPadding=1 width="100%">
  <TR>
    <TD style="WIDTH: 10.84%; HEIGHT: 21px">Client Id</TD>
    <TD ><INPUT onblur="return TxtClientId_onChange();" style="Z-INDEX: 0; WIDTH: 104px; HEIGHT: 19px" id="TxtClientId" class="inputtext" tabIndex=1 maxLength=8 size=12 name="TxtClientId" runat="server">&nbsp;
       <BUTTON style="Z-INDEX: 0; WIDTH: 20px; HEIGHT: 20px" id=cmdSearchSourceClient 
      class="InputButton" tabIndex=2 onclick=cmdSearchSourceClient_Onclick(); 
       runat="server" value="Save">...</BUTTON>&nbsp;To 
      <INPUT onblur="return TxtToClientId_onChange();" 
      style="Z-INDEX: 0; WIDTH: 104px; HEIGHT: 19px" id=TxtToClientId 
      class=inputtext tabIndex=3 maxLength=8 size=12 name=TxtToClientId 
       runat="server">&nbsp;<BUTTON 
      style="Z-INDEX: 0; WIDTH: 20px; HEIGHT: 20px" id=cmdSearchToClient 
      class=InputButton tabIndex=4 onclick=cmdSearchToClient_Onclick(); 
       runat="server" value="Save">...</BUTTON></TD></TR>
  <TR>
    <TD style="WIDTH: 10.84%; HEIGHT: 21px">Freeze 
    Status</TD>
    <TD ><SELECT 
      style="Z-INDEX: 0; WIDTH: 160px" id=ddlFreezeStatus name=ddlFreezeStatus 
       runat="server"> <OPTION selected value=All 
        >All</OPTION> <OPTION value=A 
        >Active</OPTION> <OPTION value=C 
        >Close</OPTION></SELECT></TD></TR>
  <TR>
    <TD style="WIDTH: 10.84%; HEIGHT: 21px">Frozen&nbsp;Between</TD>
    <TD ><INPUT style="Z-INDEX: 0; WIDTH: 80px; HEIGHT: 20px" id="TxtfromDate" class="inputtext" tabIndex="8" onchange="CopyTo(this.value,'txtToDate');"     value="dd/mm/yyyy" maxLength="10" size="8" name="TxtfromDate"  runat="server">&nbsp;To 
    <INPUT style="Z-INDEX: 0; WIDTH: 79px; HEIGHT: 20px" id="TxtToDate" class="inputtext" tabIndex=9 value="dd/mm/yyyy" maxLength="10" size="8" name="TxtToDate" runat="server">
	</TD>
	</TR>
  <TR>
   &nbsp;




    <TD style="WIDTH: 210px">Sort Level 1</TD>
    <TD align=left><SELECT style="WIDTH: 150px; HEIGHT: 20px" id=lstSortLevel1 
      tabIndex=26 name=lstSortLevel1 runat="server"> <OPTION selected value="Client_ID">Client Id</OPTION> <OPTION value="FREEZE_ACTIVATION_DATE">Freeze Period Start Date</OPTION> 
        <OPTION value="FREEZE_ENTRY_ON">Freeze On Date</OPTION> 
        <OPTION value=UNFREEZE_ENTRY_ON>Unfreeze On Date</OPTION> 
       </SELECT>&nbsp;&nbsp;&nbsp; Sort Level&nbsp;2&nbsp; 
       <SELECT style="WIDTH: 150px; HEIGHT: 20px" id="lstSortLevel2" tabIndex=27 
      name="lstSortLevel2" runat="server"> 
      <OPTION selected value="0">All</OPTION> 
      <OPTION  
        value="Client_ID">Client Id</OPTION> <OPTION value="FREEZE_ACTIVATION_DATE">Freeze Period Start Date</OPTION> 
        <OPTION value="FREEZE_ENTRY_ON">Freeze On Date</OPTION> 
        <OPTION value=UNFREEZE_ENTRY_ON>Unfreeze On Date</OPTION> 
       </SELECT>
       &nbsp;&nbsp; Sort Level 3 <SELECT 
      style="WIDTH: 150px; HEIGHT: 20px" id=lstSortLevel3 tabIndex=28 
      name=lstSortLevel3 runat="server"> <OPTION selected value=0>All</OPTION> <OPTION 
        value="Client_ID">Client Id</OPTION> <OPTION value="FREEZE_ACTIVATION_DATE">Freeze Period Start Date</OPTION> 
        <OPTION value="FREEZE_ENTRY_ON">Freeze On Date</OPTION> 
        <OPTION value=UNFREEZE_ENTRY_ON>Unfreeze On Date</OPTION> 
       </SELECT></TD></TR>
  <TR>
    <TD style="WIDTH: 10.71%; HEIGHT: 20px" colSpan=2 align=right 
    >&nbsp;&nbsp;<INPUT style="HEIGHT: 20px" id=CmdGenerate class=inputButton tabIndex=37 onclick="return cmdGenerate_onclick();" value=Generate type=submit name=CmdGenerate runat="server">&nbsp;<INPUT accessKey=f style="WIDTH: 80px; DISPLAY: inline; HEIGHT: 20px" id=cmdConfig class=inputButton tabIndex=38 onclick=configOnclick() value=Configure type=button name=cmdConfig>&nbsp;<INPUT accessKey=C style="WIDTH: 88px; HEIGHT: 20px" id=CmdClear class=inputButton tabIndex=39 onclick=cmdClear_onClick(); value=Clear type=button name=CmdClear runat="server"></TD></TR>
  <TR>
    <TD style="HEIGHT: 22px" colSpan=2 align=left><INPUT 
      style="WIDTH: 21px; HEIGHT: 19px" id=hdnCharsPerRow value=85 maxLength=2 
      size=1 type=hidden name=hdnCharsPerRow 
      runat="server"><INPUT style="WIDTH: 16px; HEIGHT: 19px" id=hdnPrintedStny 
      value=N maxLength=2 size=1 type=hidden name=hdnPrintedStny 
       runat="server"><INPUT 
      style="WIDTH: 15px; HEIGHT: 19px" id=hdnLeftMargin value=0 maxLength=2 
      size=1 type=hidden name=hdnLeftMargin 
      runat="server"><INPUT style="WIDTH: 24px; HEIGHT: 19px" id=hdnLinesPerPage 
      value=70 maxLength=2 size=1 type=hidden name=hdnLinesPerPage 
       runat="server"><INPUT 
      style="WIDTH: 16px; HEIGHT: 19px" id=Hidden1 size=1 type=hidden 
      name=Hidden1 runat="server"><INPUT 
      style="WIDTH: 17px; HEIGHT: 19px" id=hdnTopMargin value=0 maxLength=2 
      size=1 type=hidden name=hdnTopMargin 
      runat="server"><INPUT style="WIDTH: 20px; HEIGHT: 19px" id=hdnBottomMargin 
      value=0 maxLength=2 size=1 type=hidden name=hdnBottomMargin 
       runat="server"><INPUT 
      style="WIDTH: 20px; HEIGHT: 19px" id=hdnRightMargin value=0 maxLength=2 
      size=1 type=hidden name=hdnRightMargin 
      runat="server"><INPUT style="WIDTH: 20px; HEIGHT: 19px" id=hdnFormFeed 
      value=Y maxLength=2 size=1 type=hidden name=hdnFormFeed 
       runat="server"><INPUT 
      style="WIDTH: 15px; HEIGHT: 19px" id=ExportType value=PDF maxLength=2 
      size=1 type=hidden name=ExportType 
      runat="server"><INPUT style="WIDTH: 15px; HEIGHT: 19px" id=DisplayType 
      value=VIEW maxLength=2 size=1 type=hidden name=DisplayType 
       runat="server"><INPUT 
      style="WIDTH: 32px; HEIGHT: 19px" id=RptXml size=1 type=hidden name=RptXml 
       runat="server"><INPUT 
      style="WIDTH: 15px; HEIGHT: 19px" id=Hidden2 value=PDF maxLength=2 size=1 
      type=hidden name=ExportType runat="server"><INPUT 
      style="WIDTH: 20px; HEIGHT: 19px" id=Hidden3 value=Y maxLength=2 size=1 
      type=hidden name=DisplayType runat="server"><INPUT 
      style="WIDTH: 20px; HEIGHT: 19px" id=hdnReportName maxLength=2 size=1 
      type=hidden name=hdnBottomMargin 
      runat="server"><INPUT style="WIDTH: 20px; HEIGHT: 19px" id=hdnUser 
      maxLength=2 size=1 type=hidden name=hdnBottomMargin 
      runat="server"></TD></TR></TABLE></form></DIV>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 
 
 

	</body>
</HTML>
