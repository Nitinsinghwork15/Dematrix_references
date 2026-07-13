<%@ Page language="c#" Codebehind="RPT_CLI_POARegister.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.Reports.RPT_CLI_POARegister" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
  <HEAD>
		<title>FRM_RPT_INS_InstructionDetails</title>
<meta content="Microsoft Visual Studio 7.0" name=GENERATOR>
<meta content=C# name=CODE_LANGUAGE>
<meta content=JavaScript name=vs_defaultClientScript>
<meta content=http://schemas.microsoft.com/intellisense/ie5 name=vs_targetSchema><LINK href="css/eDPBOSS.css" type=text/css rel=stylesheet ><LINK href="css/menu.css" type=text/css rel=stylesheet ><LINK href="css/tabsheet.css" type=text/css rel=stylesheet >
<SCRIPT language=Javascript src="../core/scripts/menu.js"></SCRIPT>

<SCRIPT language=Javascript src="../core/scripts/util.js"></SCRIPT>

<SCRIPT language=Javascript src="../CDSL/scripts/util.js"></SCRIPT>

<SCRIPT language=Javascript src="scripts/tabsheet.js"></SCRIPT>

<SCRIPT language=Javascript src="../core/scripts/maskcontrols.js"></SCRIPT>

<SCRIPT language=Javascript src="scripts/CLI_SimpleAcct.js"></SCRIPT>

<script language=javascript>
			function cmdClear_onclick() 
			{
				document.all("txtBranchCode").value = "";
				document.all("lstPOAType").selectedIndex = 0;
				document.all("lstPOAStatus").selectedIndex = 0;
				document.all("txtPOAIdFrom").value = "";
				document.all("txtPOAIdTo").value = "";
				document.all("txtPOAName").value = "";
				document.all("txtFromClientId").value = "";
				document.all("txtToClientId").value = "";
				document.all("txtClientName").value = "";
				document.all("txtEffectiveDateFrom").value = "dd/mm/yyyy";
				document.all("txtEffectiveDateTo").value = "dd/mm/yyyy";
				document.all("txtRegistrationDateFrom").value = "dd/mm/yyyy";
				document.all("txtRegistrationDateTo").value = "dd/mm/yyyy";
				document.all("optPOAWise").checked = true;
			}
			function cmdSearchLocations_onclick() 
			{
				var sUserId; 
				sUserId = document.all("hdnSessionUserId").value; 
				var retVal;
				retVal = window.showModalDialog("../Core/frameLocationHelpList.htm"); 
				if(retVal != null)
				{	document.all("txtBranchCode").value=retVal.LocationId; 
				}
			}
			
			function cmdPOAIdHelpList_OnClick(DestCtrlName)
			{
				var retVal; 
				
				retVal = window.showModalDialog("FramePOAHelpList.htm"); 
				if(retVal == null)
					{
						return;
					}	
				if(DestCtrlName == "FROM")
					document.all("txtPOAIdFrom").value=retVal.SchemeCode;
				else
					document.all("txtPOAIdTo").value=retVal.SchemeCode;
					
				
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
		function cmdSearchBranch_onclick()
		{
			var oArg = null;
			var retVal = window.showModalDialog("FrameBranchHelpList.htm",oArg);			
			if (retVal != null)
				{				
					document.all("txtBranchCode").value =retVal.BranchCode;
				}
		}
		function submitMe()
		{
			
			return false;
		}
		function addhandlers(f)
		{
			for(var i = 0; i < f.length; i++)
			{
				var e = f[i];      
				if (e.name == "txtFromClientId" || e.name == "txtToClientId" || e.name == "txtPOAIdFrom" || e.name == "txtPOAIdTo"
						|| e.name == "txtBranchCode" ||  e.name == "txtDpId1" || e.name == "txtDpId2")
				{
					e.onkeypress = new Function ("eventHandler('NUMBER','')");		
					
				}
				else if (e.name == "txtEffectiveDateFrom"
					|| e.name == "txtEffectiveDateTo" || e.name == "txtRegistrationDateFrom" || e.name == "txtRegistrationDateTo") 
				{   
					//e.onkeypress = new Function ("eventHandler('DATE')");	
					e.onkeydown = new Function("date_onkeydown();");
				} 
				else if(e.name == "txtClientName" || e.name == "txtPOAName")				
				{
					e.onkeypress = new Function ("eventHandler('STRING')");		
					
				}
			}
		}
		function body_onload()
		{
			addhandlers(document.all);
			var CdslDpId = window.parent.parent.frames("Header").document.all('lblCDSLDpId').innerText;
			document.all("txtDpId1").value = CdslDpId;
			document.all("txtDpId2").value = CdslDpId;
			
			var businessDate = window.parent.parent.frames("Header").document.all('lblcdslBusinessDate').innerText;
			if(document.all("txtEffectiveDateFrom").value == "dd/mm/yyyy" && document.all("txtEffectiveDateTo").value == "dd/mm/yyyy")
			{
				document.all("txtEffectiveDateFrom").value =  businessDate;
				document.all("txtEffectiveDateTo").value= businessDate;
				
			}
			if(document.all("txtRegistrationDateFrom").value == "dd/mm/yyyy" && document.all("txtRegistrationDateTo").value == "dd/mm/yyyy")
			{
				document.all("txtRegistrationDateFrom").value= businessDate;
				document.all("txtRegistrationDateTo").value= businessDate;
			}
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
		function cmdViewPDF_onclick()
	    {
			
			Get_DP_Details();
			
			
			
			if(document.all("txtPOAIdFrom").value != "" && document.all("txtPOAIdTo").value == "")
			{
				alert("Invalid POA Id range. Enter POA Id To.");
				return false;
			}
			if(document.all("txtPOAIdFrom").value == "" && document.all("txtPOAIdTo").value != "")
			{
				alert("Invalid POA Id range. Enter POA Id From.");
				return false;
			}
			if(document.all("txtPOAIdFrom").value != "")
			{
				if(document.all("txtPOAIdFrom").value.length != 16)
				{
					alert("Invalid POA Id From. POA Id From must be 16 digit long.");
					return false;
				}
			}
			if(document.all("txtPOAIdTo").value != "")
			{
				if(document.all("txtPOAIdTo").value.length != 16)
				{
					alert("Invalid POA Id To. POA Id To must be 16 digit long.");
					return false;
				}
			}
			
			if(document.all("txtPOAIdFrom").value != "" && document.all("txtPOAIdTo").value != "")
			{
				var mPOAIdFrom = parseFloat(document.all("txtPOAIdFrom").value);
				var mPOAIdTo = parseFloat(document.all("txtPOAIdTo").value);
				if(mPOAIdFrom > mPOAIdTo)
				{
					alert("POA Id From cannot be greater than POA Id To")
					return false;
				}
			}
			
			
			
			if(document.all("txtFromClientId").value == "" && document.all("txtToClientId").value !="")
			{
				alert("Invalid client Id range. Enter Client Id From.");
				return false;
			}
			if(document.all("txtFromClientId").value != "" && document.all("txtToClientId").value =="")
			{
				alert("Invalid client Id range. Enter Client Id To.");
				return false;
			}
			if(document.all("txtFromClientId").value != "")
			{
				if(document.all("txtFromClientId").value.length != 8)
				{
					alert("Invalid Client Id From. Client Id From must be 16 digit long.");
					return false;
				}
			}
			if(document.all("txtToClientId").value != "")
			{
				if(document.all("txtToClientId").value.length != 8)
				{
					alert("Invalid Client Id To. Client Id To must be 16 digit long.");
					return false;
				}
			}
			if(document.all("txtFromClientId").value !="" && document.all("txtToClientId").value !="")
			{
				
				var mClientIdFrom = parseFloat(document.all("txtFromClientId").value);
				var mClientIdTo = parseFloat(document.all("txtToClientId").value);
				if(mClientIdFrom > mClientIdTo)
				{
					alert("Client Id From cannot be greater than Client Id To")
					return false;
				}
			}
			
			var sEffFromDate = document.all("txtEffectiveDateFrom").value;
			var sEffToDate = document.all("txtEffectiveDateTo").value;
			
			if(sEffFromDate != "dd/mm/yyyy" && sEffToDate == "dd/mm/yyyy")
			{
				alert("Invalid Effective Date range. Enter Effective Date To.");
				return false;
			}
			if(sEffFromDate == "dd/mm/yyyy" && sEffToDate != "dd/mm/yyyy")
			{
				alert("Invalid Effective Date range. Enter Effective Date From.");
				return false;
			}
			
			if(sEffFromDate != "dd/mm/yyyy" && sEffToDate != "dd/mm/yyyy")
			{
			
				if (sEffFromDate.length == 0)
				{
					alert("Enter valid Effective From Date")
					return false;
				}
				
				if (sEffToDate.length == 0)
				{
					alert("Enter valid Effective To Date")
					return false;
				}
				
				retVal = isDate(sEffFromDate,"dd-MM-yyyy") 
					&& isDate(sEffToDate,"dd-MM-yyyy");
				
				
				if((sEffFromDate.length == 0) && (sEffToDate.length == 0))
				{
					return true;
				}
				if(!retVal) 
				{
					alert("Enter valid Effective Date range")
				}
				
				if(retVal) 
				{
					var retValCompare = compareDates(sEffFromDate,sEffToDate);
					if(!retValCompare)
					{
						alert("Error, Effective From Date is greater than Effective To Date.");
						return false;
					}
				}
			}
			
			var sRegFromDate = document.all("txtRegistrationDateFrom").value;
			var sRegToDate = document.all("txtRegistrationDateTo").value;
			
			if(sRegFromDate != "dd/mm/yyyy" && sRegToDate == "dd/mm/yyyy")
			{
				alert("Invalid Registration Date range. Enter Registration Date To.");
				return false;
			}
			if(sRegFromDate == "dd/mm/yyyy" && sRegToDate != "dd/mm/yyyy")
			{
				alert("Invalid Registration Date range. Enter Registration Date From.");
				return false;
			}
			
			if(sRegFromDate != "dd/mm/yyyy" && sRegToDate != "dd/mm/yyyy")
			{
				if (sRegFromDate.length == 0)
				{
					alert("Enter valid Registration From Date")
					return false;
				}
				if (sRegToDate.length == 0)
				{
					alert("Enter valid Registration To Date")
					return false;
				}
				
				retVal = isDate(sRegFromDate,"dd-MM-yyyy") 
					&& isDate(sRegToDate,"dd-MM-yyyy");
				
				
				if((sRegFromDate.length == 0) && (sRegToDate.length == 0))
				{
					return true;
				}
				if(!retVal) 
				{
					alert("Enter valid Registration Date range")
				}
				
				if(retVal) 
				{
					var retValCompare = compareDates(sRegFromDate,sRegToDate);
					if(!retValCompare)
					{
						alert("Error, Registration From Date is greater than Registration To Date.");
						return false;
					}
				}
			}
			
			
			
			var ExpType="";
			ExpType="PDF";
		
			var xml1="";
			Display=document.all("DisplayType").value;
			
			var Branch ="";
			var POAType="";
			var POAStatus="";
			var POAIdFrom ="";
			var POAIdTo ="";
			var POAName="";
			
			var FClientId ="";
			var TClientId ="";
			var ClientName="";
			
			var EffFromDate="NULL";
			var EffToDate="NULL";
			
			var RegFromDate="NULL";
			var RegToDate="NULL";
			var ReportGrouping = "";
			
			
			
			if(document.all("txtBranchCode").value != "")
			{
				Branch = document.all("txtBranchCode").value;
			}
			else	
			{
			    Branch ="ALL";
			}
			
			POAType = document.all("lstPOAType").value;
			if(document.all("lstPOAStatus").value != "0")
				POAStatus = document.all("lstPOAStatus").value;
			else
				POAStatus = "NULL"
			
			
			if(document.all("txtPOAIdFrom").value != "")
				POAIdFrom = document.all("txtPOAIdFrom").value;
			else
				POAIdFrom = "NULL";
				
			if(document.all("txtPOAIdTo").value != "")
				POAIdTo = document.all("txtPOAIdTo").value;
			else
				POAIdTo = "NULL";
			
			if(document.all("txtPOAName").value != "")
				POAName = document.all("txtPOAName").value;
			else
				POAName = "NULL";
			
			if(document.all("txtFromClientId").value !="")
			{
				FClientId = document.all("txtDpId1").value + document.all("txtFromClientId").value;
			}
			else
			{
				FClientId = "NULL";
			}
			if(document.all("txtToClientId").value !="")
			{
				TClientId = document.all("txtDpId1").value + document.all("txtToClientId").value;
			}
			else
			{
				TClientId = "NULL";
			}
			if(document.all("txtClientName").value != "")
				ClientName = document.all("txtClientName").value;
			else
				ClientName = "NULL";
				
			if(document.all("txtEffectiveDateFrom").value=="dd/mm/yyyy")
				EffFromDate = "NULL";
			else
				EffFromDate = document.all("txtEffectiveDateFrom").value;
			
			if(document.all("txtEffectiveDateTo").value=="dd/mm/yyyy")
				EffToDate = "NULL";
			else
				EffToDate = document.all("txtEffectiveDateTo").value;
			
			if(document.all("txtRegistrationDateFrom").value=="dd/mm/yyyy")
				RegFromDate= "NULL";
			else
				RegFromDate = document.all("txtRegistrationDateFrom").value;
				
			if(document.all("txtRegistrationDateTo").value=="dd/mm/yyyy")
				RegToDate= "NULL";
			else
				RegToDate = document.all("txtRegistrationDateTo").value;
				
			if(document.all("optPOAWise").checked)
				ReportGrouping = "P";
			else
				ReportGrouping = "C";
			
			
			/*
			if(document.all("txtFromBusinessDate").value !="dd/mm/yyyy" && document.all("txtToBusinessDate").value !="dd/mm/yyyy" )
			{
				if(document.all("txtFromBusinessDate").value > document.all("txtToBusinessDate").value)
				{
					alert("From date can not be greater than to date.");
					return false;
				}
			}
			if(document.all("txtFromBusinessDate").value =="dd/mm/yyyy" && document.all("txtToBusinessDate").value !="dd/mm/yyyy" )
			{
				alert("Invalid date range.");
				return false;
			}
			if(document.all("txtFromBusinessDate").value !="dd/mm/yyyy" && document.all("txtToBusinessDate").value =="dd/mm/yyyy" )
			{
				alert("Invalid date range.");
				return false;
			}
			*/
			// Generate XML
			
			
			xml1 += "<REQUEST>";
			xml1 += "<REPORT REPORTNAME=\"XYZ\" EXPORTTYPE=\"";
			xml1 +=ExpType;
			
			if(ReportGrouping == "P")
				xml1 +="\" RPTNAME=\"RPT_CLI_POAwisePOARegister.rpt\">";
			else
				xml1 +="\" RPTNAME=\"RPT_CLI_ClientwisePOARegister.rpt\">";
			
			// Set Values.
			xml1 += "<PARAMETERS>";
			xml1 += "<PARAM NAME=\"@BRANCH\" VALUE=\"" + Branch + "\" TYPE=\"STRING\" SIZE=\"6\" />";
			xml1 += "<PARAM NAME=\"@POA_TYPE\" VALUE=\"" + POAType + "\" TYPE=\"STRING\" SIZE=\"1\" />";
			xml1 += "<PARAM NAME=\"@POA_STATUS\" VALUE=\"" + POAStatus + "\" TYPE=\"INT\" SIZE=\"4\" />";
			xml1 += "<PARAM NAME=\"@FROM_POA_ID\" VALUE=\"" + POAIdFrom + "\" TYPE=\"STRING\" SIZE=\"16\" />";
			xml1 += "<PARAM NAME=\"@TO_POA_ID\" VALUE=\"" + POAIdTo + "\" TYPE=\"STRING\" SIZE=\"16\" />";
			xml1 += "<PARAM NAME=\"@POA_NAME\" VALUE=\"" + POAName + "\" TYPE=\"STRING\" SIZE=\"140\" />";
			
			xml1 += "<PARAM NAME=\"@FROM_CLIENT_ID\" VALUE=\"" + FClientId + "\" TYPE=\"STRING\" SIZE=\"16\" />";
			xml1 += "<PARAM NAME=\"@TO_CLIENT_ID\" VALUE=\"" + TClientId + "\" TYPE=\"STRING\" SIZE=\"16\" />";
			xml1 += "<PARAM NAME=\"@CLIENT_NAME\" VALUE=\"" + ClientName + "\" TYPE=\"STRING\" SIZE=\"140\" />";
			xml1 += "<PARAM NAME=\"@EFFECTIVE_DATE_FROM\" VALUE=\"" + EffFromDate + "\" TYPE=\"DATETIME\" SIZE=\"8\" />";
			xml1 += "<PARAM NAME=\"@EFFECTIVE_DATE_TO\" VALUE=\"" + EffToDate + "\" TYPE=\"DATETIME\" SIZE=\"8\" />";
			xml1 += "<PARAM NAME=\"@REGISTRATION_DATE_FROM\" VALUE=\"" + RegFromDate + "\" TYPE=\"DATETIME\" SIZE=\"8\" />";
			xml1 += "<PARAM NAME=\"@REGISTRATION_DATE_TO\" VALUE=\"" + RegToDate + "\" TYPE=\"DATETIME\" SIZE=\"8\" />";
			xml1 += "<PARAM NAME=\"@REPORT_GROUPING\" VALUE=\"" + ReportGrouping + "\" TYPE=\"STRING\" SIZE=\"1\" />";
			
			xml1 += "</PARAMETERS>";
			xml1 += "<FORMULAFIELDS>";
			xml1 += "<FRMFLD NAME=\"a0\" VALUE=\""+address0+"\" />";
			xml1 += "<FRMFLD NAME=\"a1\" VALUE=\""+address1+"\" />";
			xml1 += "<FRMFLD NAME=\"a2\" VALUE=\""+address2+"\" />";
			xml1 += "<FRMFLD NAME=\"a3\" VALUE=\""+address3+"\" />";
			
			xml1 += "</FORMULAFIELDS>";
			xml1 += "<DISPLAYSETTING TYPE=\""+Display+"\" />";
			xml1 += "</REPORT>";
			xml1 += "</REQUEST>";
			//alert(xml1);
			document.all("Rptxml").value = escape(xml1);			
			return true;
		}
		
		
		</script>
</HEAD>
<body topMargin=2 onload="InitializeMenuArea(); body_onload();">
<DIV 
style="Z-INDEX: 101; LEFT: 40px; VISIBILITY: visible; WIDTH: 90%; POSITION: absolute; TOP: 10px">
<form id=POARegister method=post target=tmpFrame 
runat="server">
<TABLE id=Table1 cellSpacing=0 cellPadding=0 width="100%" border=0>
  <TR>
    <TD><asp:label id=lblTitle runat="server" CssClass="pagetitle" Width="235px"> POA Register Report</asp:label></TD></TR>
  <TR>
    <TD>
      <P><asp:label id=lblMsg runat="server" Width="265px" ForeColor="Black"></asp:label></P></TD></TR></TABLE>
<TABLE id=Table2 
style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; WIDTH: 832px; BORDER-BOTTOM: 1px solid; HEIGHT: 160px" 
cellSpacing=0 cellPadding=1 width=832 border=0>
  <tr>
    <td style="WIDTH: 119px"></td>
    <td style="WIDTH: 340px"></td>
    <td style="WIDTH: 137px"></td>
    <td></td></tr>
  <tr>
    <TD style="WIDTH: 119px; HEIGHT: 4px">Branch</TD>
    <td style="HEIGHT: 4px" colSpan=3><INPUT 
      class=InputText id=txtBranchCode style="WIDTH: 80px; HEIGHT: 20px" 
      tabIndex=0 readOnly type=text maxLength=6 size=8 name=txtFromDate 
       runat="server"> <INPUT class=inputbutton id=cmdSearchBranch style="WIDTH: 20px; HEIGHT: 20px; visible: False" onclick=cmdSearchBranch_onclick(); tabIndex=0 type=button value=... name=cmdSearchBranch runat="server"> 
    </td></tr>
  <tr>
    <td style="WIDTH: 119px">POA Type</td>
    <td style="WIDTH: 340px"><select id=lstPOAType 
      style="WIDTH: 103px" tabIndex=0 runat="server"> 
        <option value=A selected>All</option> <option 
        value=B>Bank</option> <option value=G 
        >General</option></select> </td>
    <td style="WIDTH: 137px">POA Status </td>
    <td><select id=lstPOAStatus style="WIDTH: 168px" 
      name=lstPOAStatus runat="server" tabIndex=0> <option value=0 
        selected>All</option></select> </td></tr>
  <tr>
    <td style="WIDTH: 119px">POA Id From </td>
    <td style="WIDTH: 340px"><INPUT class=InputText 
      id=txtPOAIdFrom onchange="CopyTo(this.value,'txtPOAIdTo');"  style="WIDTH: 128px; HEIGHT: 20px" tabIndex=0 type=text 
      maxLength=16 size=16 name=txtPOAIdFrom 
      runat="server"> <INPUT class=InputButton id=cmdFromPOAIdHelpList style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdPOAIdHelpList_OnClick('FROM');" tabIndex=0 type=button value=... name=cmdFromPOAIdHelpList>&nbsp; 
      To &nbsp; <INPUT class=InputText id=txtPOAIdTo 
      style="WIDTH: 128px; HEIGHT: 20px" tabIndex=0 type=text maxLength=16 
      size=16 name=txtPOAIdTo runat="server"> <INPUT class=InputButton id=cmdToPOAIdHelpList style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdPOAIdHelpList_OnClick('TO');" tabIndex=0 type=button value=... name=cmdToPOAIdHelpList></td>
    <td style="WIDTH: 137px">POA Name </td>
    <td><INPUT class=InputText id=txtPOAName 
      style="WIDTH: 225px; HEIGHT: 20px" tabIndex=0 type=text maxLength=140 
      size=32 name=txtPOAName runat="server"> </td></tr>
  <tr>
    <TD style="WIDTH: 119px">Client Id</TD>
    <TD style="WIDTH: 340px"><INPUT class=InputText 
      id=txtDpId1 style="WIDTH: 62px; HEIGHT: 20px" tabIndex=0 readOnly type=text maxLength=8 size=6 name=txtFromDate 
      runat="server"> <INPUT class=InputText id=txtFromClientId 
      style="WIDTH: 62px; HEIGHT: 20px" tabIndex=0 type=text maxLength=8 
      onchange="addZerosToLeft(this);CopyTo(this.value,'txtToClientId');CopyTo(this.value,'txtToClientId');" 
      size=6 name=txtFromClientId runat="server"> <INPUT class=InputButton id=cmdFromSearchClient style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchClient_OnClick('FROM');" tabIndex=0 type=button value=... name=Button1>&nbsp; 
      To &nbsp; <INPUT class=InputText id=txtDpId2 
      style="WIDTH: 62px; HEIGHT: 20px" tabIndex=0 readOnly type=text 
      maxLength=8 size=6 name=txtFromDate 
      runat="server">&nbsp;<INPUT class=InputText id=txtToClientId 
      style="WIDTH: 62px; HEIGHT: 20px" tabIndex=0 type=text maxLength=8 size=6 
      name=txtFromDate runat="server"> <INPUT class=InputButton id=Button1 style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchClient_OnClick('TO');" tabIndex=0 type=button value=... name=Button1> 
    </TD>
    <td style="WIDTH: 137px">Client Name </td>
    <td><INPUT class=InputText id=txtClientName 
      style="WIDTH: 225px; HEIGHT: 20px" tabIndex=0 type=text maxLength=140 
      size=32 name=txtClientName runat="server"> </td></tr>
  <TR>
    <TD style="WIDTH: 119px">Effective Date From</TD>
    <TD><INPUT class=inputtext id=txtEffectiveDateFrom 
      onkeydown=date_onkeydown() style="WIDTH: 82px; HEIGHT: 20px" tabIndex=0 
      type=text maxLength=10 size=8 value="dd/mm/yyyy" name=txtEffectiveDateFrom 
       runat="server">&nbsp; To &nbsp; <INPUT 
      class=inputtext id=txtEffectiveDateTo onkeydown=date_onkeydown() 
      style="WIDTH: 78px; HEIGHT: 20px" tabIndex=0 type=text maxLength=10 
      size=7 value="dd/mm/yyyy" name=txtEffectiveDateTo 
      runat="server"></TD>
    <TD style="WIDTH: 137px">Registration Date From</TD>
    <TD><INPUT class=inputtext id=txtRegistrationDateFrom 
      onkeydown=date_onkeydown() style="WIDTH: 82px; HEIGHT: 20px" tabIndex=0 
      type=text maxLength=10 size=8 value="dd/mm/yyyy"
      name=txtRegistrationDateFrom runat="server">&nbsp; To 
      &nbsp; <INPUT class=inputtext id=txtRegistrationDateTo 
      onkeydown=date_onkeydown() style="WIDTH: 78px; HEIGHT: 20px" tabIndex=0 
      type=text maxLength=10 size=7 value="dd/mm/yyyy" name=txtRegistrationDateTo 
       runat="server"></TD></TR>
  <tr>
    <td>Report Grouping </td>
    <td colSpan=3 tabIndex=-1><input id=optPOAWise tabIndex=0 
      type=radio CHECKED name=ReportGrouping 
      runat="server"> POAWise <input id=optClientWise tabIndex=0 type=radio 
      name=ReportGrouping runat="server"> ClientWise </td></tr>
  <TR>
    <TD style="WIDTH: 119px; HEIGHT: 11px" colSpan=1></TD>
    <TD align=right colSpan=3><INPUT id=chkTextReport 
      disabled onclick=chkTextReport_onClick() type=checkbox name=chkTextReport 
       runat="server"> Text&nbsp;File&nbsp; <INPUT class=inputButton id=cmdViewPDF style="WIDTH: 90px; HEIGHT: 20px" onclick="return cmdViewPDF_onclick();" tabIndex=0 type=submit value="View Report" name=cmdViewPDF runat="server">&nbsp; 
<INPUT class=inputButton id=cmdConfig style="WIDTH: 90px; HEIGHT: 20px" accessKey=f onclick=configOnclick() tabIndex=0 type=button value=Configure name=cmdConfig>&nbsp; 
<INPUT class=inputButton id=cmdClear style="WIDTH: 90px; HEIGHT: 20px" accessKey=c onclick=cmdClear_onclick() tabIndex=0 type=button value=Clear name=cmdClear></TD></TR>
  <TR>
    <TD align=right colSpan=4><INPUT id=RptXml 
      style="WIDTH: 32px; HEIGHT: 19px" type=hidden size=1 name=RptXml 
       runat="server"> <INPUT id=DisplayType 
      style="WIDTH: 15px; HEIGHT: 19px" type=hidden maxLength=2 size=1 
      value=VIEW name=DisplayType runat="server"> <INPUT 
      id=hdnFormFeed style="WIDTH: 20px; HEIGHT: 19px" type=hidden maxLength=2 
      size=1 value=Y name=hdnFormFeed runat="server"> 
      <INPUT id=hdnRightMargin style="WIDTH: 20px; HEIGHT: 19px" type=hidden 
      maxLength=2 size=1 value=0 name=hdnRightMargin 
      runat="server"> <INPUT id=hdnBottomMargin 
      style="WIDTH: 20px; HEIGHT: 19px" type=hidden maxLength=2 size=1 value=0 
      name=hdnBottomMargin runat="server"> <INPUT 
      id=hdnSessionUserId style="WIDTH: 21px; HEIGHT: 20px" type=hidden size=1 
      name=Hidden1 runat="server"> <INPUT id=hdnLeftMargin 
      style="WIDTH: 21px; HEIGHT: 19px" type=hidden maxLength=2 size=1 value=2 
      name=hdnLeftMargin runat="server"> <INPUT 
      id=hdnLinesPerPage style="WIDTH: 29px; HEIGHT: 19px" type=hidden 
      maxLength=2 size=1 value=70 name=hdnLinesPerPage 
      runat="server"> <INPUT id=hdnPrintedStny style="WIDTH: 24px; HEIGHT: 19px" 
      type=hidden maxLength=2 size=1 value=N name=hdnPrintedStny 
       runat="server"> <INPUT id=hdnCharsPerRow 
      style="WIDTH: 27px; HEIGHT: 19px" type=hidden maxLength=2 size=1 value=98 
      name=hdnCharsPerRow runat="server"> <INPUT 
      id=hdnTopMargin style="WIDTH: 25px; HEIGHT: 19px" type=hidden maxLength=2 
      size=1 value=2 name=hdnTopMargin 
      runat="server">&nbsp;&nbsp;</TD></TR></TABLE></form></DIV><IFRAME 
id=tmpFrame style="DISPLAY: none; WIDTH: 300px; HEIGHT: 11px" name=tmpFrame>
		</IFRAME>
	</body>
</HTML>
