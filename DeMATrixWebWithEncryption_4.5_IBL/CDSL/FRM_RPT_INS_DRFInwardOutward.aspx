<%@ Page language="c#" Codebehind="FRM_RPT_INS_DRFInwardOutward.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.FRM_RPT_INS_DRFInwardOutward" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
  <HEAD>
		<title>FRM_RPT_INS_StockLedger</title>
<meta content="Microsoft Visual Studio 7.0" name=GENERATOR>
<meta content=C# name=CODE_LANGUAGE>
<meta content=JavaScript name=vs_defaultClientScript>
<meta content=http://schemas.microsoft.com/intellisense/ie5 name=vs_targetSchema><LINK href="css/eDPBOSS.css" type=text/css rel=stylesheet ><LINK href="css/menu.css" type=text/css rel=stylesheet ><LINK href="css/tabsheet.css" type=text/css rel=stylesheet >
<SCRIPT language=Javascript src="../core/scripts/maskcontrols.js"></SCRIPT>

<SCRIPT language=Javascript src="../core/scripts/util.js"></SCRIPT>

<SCRIPT language=Javascript src="../core/scripts/menu.js"></SCRIPT>

<SCRIPT language=Javascript src="../scripts/util.js"></SCRIPT>

<script language=javascript>

function cmdSearchClient_OnClick(Dest,Type)
		{ 
			var retVal; 
			
			
			var oArg = new Object();
			if (Type != "CM") 
				Type = "NonCM";
			oArg.AcctType=Type;
			retVal = window.showModalDialog("FrameBOClientHelpList.htm",oArg); 
			if (retVal != null && Dest == "FROM")
				document.all("txtFromClientId").value=retVal.ClientId.substring(8,16);
			else if (retVal != null && Dest == "TO")
				document.all("txtToClientId").value=retVal.ClientId.substring(8,16);;
			return;
		}

		
		function ClearData()
		{
		 document.all("txtBranch").value = ""; 
		 //document.all("lstDPMStatus").value = ;
		 document.all("txtFromDate").value = "dd/mm/yyyy";
		 document.all("txtToDate").value = "dd/mm/yyyy";
		 document.all("txtFromClientId").value = "";
		 document.all("txtToClientId").value = "";
		 //document.all("lstStatus").selected = "ALL";
		 
		 document.all("txtRcvdAtHOFrom").value="dd/mm/yyyy";
		document.all("txtRcvdAtHOTo").value="dd/mm/yyyy";
		document.all("txtRejectionDateFrom").value="dd/mm/yyyy";
		document.all("txtRejectionDateTo").value="dd/mm/yyyy";
			
		document.all("optReport").checked=true;
		document.all("chkTextFile").checked=false;
		document.all("lstSortLevel1").selectedIndex=0;
		document.all("lstSortLevel2").selectedIndex=0;
		document.all("lstSortLevel3").selectedIndex=0;
		document.all("chkReqWithinMonthFromAcctOpening").checked=false;
		document.all("txtBranch").value="";
		EnableDisable();
		}
	function cmdSearchLocation_onclick()
	{
	var sUserId;
	sUserId = document.all("hdnUserId").value;
	var retVal;
	retVal = window.showModalDialog("../../Core/frameLocationHelpList.htm"); 
	if(retVal == null)
		return;
	document.all("txtLocationId").value=retVal.LocationId;
	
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
		
	function setStatusCombo()
		{
		
			if(document.getElementById("lstStatus")!=null)
			{
			if(document.getElementById("lstStatus").value !="")
			{
				document.all("lstDPMStatus").disabled=true;
				document.all("lstDPMStatus").value="0";
			}
			else
			{
				document.all("lstDPMStatus").disabled=false;
			}
			if(document.all("lstDPMStatus").value !="0")
			{
				document.getElementById("lstStatus").disabled = true;
				document.getElementById("lstStatus").value="";
			}
			else
			{
				document.getElementById("lstStatus").disabled = false;
			}

			if(document.all("lstDPMStatus").value =="0" && document.all("lstStatus").value =="")
			{
				document.all("lstDPMStatus").disabled=false;
				document.getElementById("lstStatus").disabled=false;
			}
			document.all("txthdnDpmStatus").value=document.all("lstDPMStatus").value;			
			}
		}
		
		function FillStatusCombo()
		{
			if(document.getElementById("lstStatus")!=null)
			{
				document.getElementById("lstStatus").disabled=false;
				//document.all("lstDPMStatus").disabled=false;
			}
			
			var selectedItem = 'A';
			var objTypesXMLDOM = new ActiveXObject("Microsoft.XMLDOM");	
			 
			if (document.getElementById("lstDPMStatus")!= null)
			{
				var OptionSize = document.getElementById("lstDPMStatus").options.length-1 ;
				
				// remove all items 
				for (var i= OptionSize; i>0; i--)		  
					document.getElementById("lstDPMStatus").remove(i);			
			}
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
		}
		
		function cmdSearchBranch_onclick()
		{
		var oArg = null;
		var retVal = window.showModalDialog("./FrameBranchHelpList.htm",oArg);			
		if (retVal != null)
			{				
				document.all("txtBranch").value =retVal.BranchCode;
			}
		}
		
		function ValidateInputs()
		{
		var Errors ="";
		var FromDate = document.all("txtFromDate").value; 
		var ToDate = document.all("txtToDate").value;
		
		var RejFromDate = document.all("txtRejectionDateFrom").value; 
		var RejToDate = document.all("txtRejectionDateTo").value;
		var RcvdFromDate = document.all("txtRcvdAtHOFrom").value; 
		var RcvdToDate = document.all("txtRcvdAtHOTo").value;
				
			if((FromDate == 'dd/mm/yyyy') || (ToDate == 'dd/mm/yyyy'))
			Errors = Errors + "\n Missing Search Filter  Date";

			if(!ValidateDate(FromDate))
				Errors = Errors + "\n Invalid Serach Filter From Date";
					
			if(!ValidateDate(ToDate))
				Errors = Errors + "\n Invalid Serach Filter To Date";	
				
				
				
				try{
				if((RcvdFromDate != "dd/mm/yyyy") || (RcvdToDate != "dd/mm/yyyy"))
				{
					var retValCompare = compareDates(RcvdFromDate,RcvdToDate);
					if(retValCompare==false)
					{
					alert("Error, HO received Date From is greater than HO received To Date.");
					return false;
					}
				}
				
				if((RejFromDate != "dd/mm/yyyy") || (RejToDate != "dd/mm/yyyy"))
				{
					var retValCompare = compareDates(RejFromDate,RejToDate);
					if(retValCompare==false)
					{
					alert("Error, Rejection Date From is greater than Rejection Date To.");
					return false;
					}
				}
				
				if(document.all("lstSortLevel2").value == "0" && document.all("lstSortLevel3").value != "0" )
				{
						alert("Invalid selection,Select Sort level 2.")
						return false;
				}
				if((document.all("lstSortLevel1").value==document.all("lstSortLevel2").value) ||(document.all("lstSortLevel1").value==document.all("lstSortLevel3").value))
				{
					alert("Invalid selection,Two sort levels can not be same.")
						return false;
				}
				if(document.all("lstSortLevel2").value !="0" &&document.all("lstSortLevel3").value != "0")
				{
					if((document.all("lstSortLevel2").value==document.all("lstSortLevel3").value))
					{
					alert("Invalid selection,Two sort levels can not be same.")
						return false;
					}
				}		
		
				}
					catch(err)
					{
						alert("Invalid Date");
						return false;
					}
			if(Errors != "")
			{
				alert(Errors);
				return false;
			}
			else
			{
			
			var ExpType="";
			ExpType=document.all("ExportType").value;
			var xml1="";
			
			var Branch="";
			var FromDate="";
			var DateFromDesc="";
			var DateToDesc="";
			var ToDate="";
			var RcvdFromDate="";
			var RcvdToDate="";
			var FromClientId="";
			var ToClientId="";
			var Status="";
			var RejReqOnly="";
			var SortBy="";
			var RejReqOnly="";
			var RejFromDate="";
			var RejToDate="";
			var ExeptionalDematCSV="";
			var sStatus="";
			var DPMStatus="";
			
					
			
			
			Display=document.all("DisplayType").value;
			
			/*if(document.all("chkRejectedReq").checked)
			{
				RejReqOnly=1;
			}
			else
			{
				RejReqOnly=0;
			}*/
		
			if(document.all("chkReqWithinMonthFromAcctOpening").checked)
			{
				ExeptionalDematCSV="A";
			}
			else
			{
				ExeptionalDematCSV="NULL";
			}
		
			if(document.all("txtFromClientId").value!="")
			{
				FromClientId=document.all("txtFromClientDPID").value +  document.all("txtFromClientId").value;
			}
			else
			{
				FromClientId="NULL";
				
			}
			
			if(document.all("txtToClientId").value!="")
			{
				ToClientId= document.all("txtToClientDPID").value + document.all("txtToClientId").value;
			}
			else
			{
				ToClientId="NULL";
			}
			
			if(document.all("txtBranch").value =="")
			{
				Branch ="NULL";
				
			}
			else
			{
				Branch =document.all("txtBranch").value;
			}
			
			if(document.all("txtFromDate").value =="dd/mm/yyyy")
			{
				FromDate="NULL";
				DateFromDesc="ALL";
			}
			else
			{
				FromDate=document.all("txtFromDate").value;
				DateFromDesc=document.all("txtFromDate").value;
			}
			if(document.all("txtToDate").value =="dd/mm/yyyy")
			{
				ToDate="NULL";
				DateToDesc="ALL";
			}
			else
			{
				ToDate=document.all("txtToDate").value;
				DateToDesc =document.all("txtToDate").value;
			}
			
			if(document.all("txtRcvdAtHOFrom").value =="dd/mm/yyyy")
			{
				RcvdFromDate="NULL";
			}
			else
			{
				RcvdFromDate=document.all("txtRcvdAtHOFrom").value;
			}
			
			if(document.all("txtRcvdAtHOTo").value =="dd/mm/yyyy")
			{
				RcvdToDate="NULL";
			}
			else
			{
				RcvdToDate=document.all("txtRcvdAtHOTo").value;
			}
			
			if(document.all("txtRejectionDateFrom").value =="dd/mm/yyyy")
			{
				RejFromDate="NULL";
			}
			else
			{
				RejFromDate=document.all("txtRejectionDateFrom").value;
			}
			if(document.all("txtRejectionDateTo").value =="dd/mm/yyyy")
			{
				RejToDate="NULL";
			}
			else
			{
				RejToDate=document.all("txtRejectionDateTo").value;
			}
			
			if(document.all("lstSortLevel2").value !="0" && document.all("lstSortLevel3").value =="0")
			{
				SortBy=document.all("lstSortLevel2").value +","+ document.all("lstSortLevel3").value;
			}
			else if(document.all("lstSortLevel2").value !="0" && document.all("lstSortLevel3").value !="0")
			{
				SortBy=document.all("lstSortLevel1").value +","+ document.all("lstSortLevel2").value +","+ document.all("lstSortLevel3").value;
			}
			else
			{
				SortBy=document.all("lstSortLevel1").value;
			}
			
			if(document.all("txthdnDpmStatus").value=="0" || document.all("txthdnDpmStatus").value=="")
						DPMStatus="-1";
					else
						DPMStatus=document.all("txthdnDpmStatus").value;
				
					if(DPMStatus == -1)
						sStatus = document.all("lstStatus").value ;  	
					else
						sStatus = DPMStatus;
					sStatus="NULL";	
						
			xml1 += "<REQUEST>";
			xml1 += "<REPORT REPORTNAME=\"XYZ\" EXPORTTYPE=\"";
			if(ExpType=="EXCEL")
			{
				ExpType="EXCELRECORD";
			}
			xml1 +=ExpType;
			xml1 +="\" RPTNAME=\"RPT_DTS_InwardOutward.rpt\">";
			xml1 += "<PARAMETERS>";
			xml1 += "<PARAM NAME=\"@BRANCH\" VALUE=\"" + Branch + "\" TYPE=\"STRING\" SIZE=\"6\" />";
			xml1 += "<PARAM NAME=\"@FROM_DATE\" VALUE=\"" + FromDate + "\" TYPE=\"DATETIME\" SIZE=\"8\" />";
		    xml1 += "<PARAM NAME=\"@TO_DATE\" VALUE=\"" + ToDate + "\" TYPE=\"DATETIME\" SIZE=\"8\" />";
		    xml1 += "<PARAM NAME=\"@FROM_CLIENT_ID\" VALUE=\"" + FromClientId + "\" TYPE=\"STRING\" SIZE=\"16\" />";
			xml1 += "<PARAM NAME=\"@TO_CLIENT_ID\" VALUE=\"" + ToClientId + "\" TYPE=\"STRING\" SIZE=\"16\" />";
			xml1 += "<PARAM NAME=\"@STATUS\" VALUE=\"" + sStatus + "\" TYPE=\"STRING\" SIZE=\"10\" />";
			xml1 += "<PARAM NAME=\"@RcvdAtHoFrom\" VALUE=\"" + RcvdFromDate + "\" TYPE=\"DATETIME\" SIZE=\"8\" />";
			xml1 += "<PARAM NAME=\"@RcvdAtHoTo\" VALUE=\"" + RcvdToDate + "\" TYPE=\"DATETIME\" SIZE=\"8\" />";
			//xml1 += "<PARAM NAME=\"@RejReqOnly\" VALUE=\"" + RejReqOnly + "\" TYPE=\"INT\" SIZE=\"4\" />";
			xml1 += "<PARAM NAME=\"@RejDateFrom\" VALUE=\"" + RejFromDate + "\" TYPE=\"DATETIME\" SIZE=\"8\" />";
			xml1 += "<PARAM NAME=\"@RejDateTo\" VALUE=\"" + RejToDate + "\" TYPE=\"DATETIME\" SIZE=\"8\" />";
			xml1 += "<PARAM NAME=\"@SortBy\" VALUE=\"" + SortBy + "\" TYPE=\"STRING\" SIZE=\"50\" />";
			xml1 += "<PARAM NAME=\"@ExceptionalDematReqCSV\" VALUE=\"" + ExeptionalDematCSV + "\" TYPE=\"STRING\" SIZE=\"8\" />";
		    
			xml1 += "</PARAMETERS>";
			xml1 += "<FORMULAFIELDS>";
			xml1 += "<FRMFLD NAME=\"sDateFrom\" VALUE=\""+DateFromDesc+"\" />";
			xml1 += "<FRMFLD NAME=\"sDateTo\" VALUE=\""+DateToDesc+"\" />";
			xml1 += "</FORMULAFIELDS>";
		    xml1 += "<DISPLAYSETTING TYPE=\""+Display+"\" />";
			xml1 += "</REPORT>";
			xml1 += "</REQUEST>";
			//alert(xml1);
			document.all("Rptxml").value = escape(xml1);
			return true	;
			}
		}
		function addhandlers(f)
		{
			for(var i = 0; i < f.length; i++)
			{
				var e = f[i];      
				if (e.name == "txtFromDate"
					|| e.name == "txtToDate" ||e.name == "txtRcvdAtHOFrom"  || e.name == "txtRcvdAtHOTo"
					 || e.name == "txtRejectionDateFrom"  || e.name == "txtRejectionDateTo") 
				{   
					e.onkeydown = new Function("date_onkeydown();");
				} 
				else if (e.name == "txtLocationID" )
				{
					e.onkeypress = new Function ("eventHandler('SLIP')");	
				}
				else
				{
					e.onkeypress = new Function ("eventHandler('STRING')");	
				} 
			}
			return true;
		}
		
		function Body_Onload()
		{		
				var businessdate = window.parent.frames("Header").document.all('lblCDSLBusinessDate').innerText;

				if(document.all("txtFromDate").value == "dd/mm/yyyy")
				document.all("txtFromDate").value = businessdate ;
				if(document.all("txtToDate").value == "dd/mm/yyyy")
				document.all("txtToDate").value =businessdate ;
				
				if(document.all("txtRcvdAtHOFrom").value == "dd/mm/yyyy")
				document.all("txtRcvdAtHOFrom").value = businessdate ;
				if(document.all("txtRcvdAtHOTo").value == "dd/mm/yyyy")
				document.all("txtRcvdAtHOTo").value =businessdate ;
				
				EnableDisable();
		}
		
		
			function EnableDisable()
		{
			if(document.all("optReport").checked)
			{
				document.all("chkTextFile").disabled =false;
				document.all("cmdConfig").disabled =false;
			}
			else
			{
				document.all("chkTextFile").checked=false;
				document.all("chkTextFile").disabled=true;
				document.all("cmdConfig").disabled=true;
			}
		}
		
		</script>
</HEAD>
<body language=javascript 
onload=InitializeMenuArea();addhandlers(document.all);FillStatusCombo();Body_Onload()>
<DIV 
style="Z-INDEX: 1; LEFT: 50px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 5px">
<form id=FRM_RPT_INS_DRFInwardOutward method=post 
runat="server">&nbsp; 
<TABLE id=Table2 
style="BORDER-RIGHT: white 1px solid; BORDER-TOP: white 1px solid; BORDER-LEFT: white 1px solid; BORDER-BOTTOM: white 1px solid" 
cellSpacing=0 cellPadding=0 width="80%" border=0>
  <TR>
    <TD colSpan=2><asp:label id=lblTitle runat="server" CssClass="pagetitle" Width="213px">DRF Inward Outward Report</asp:label></TD></TR>
  <TR>
    <TD colSpan=2><asp:label id=lblMessage runat="server" CssClass="LabelError" Width="131px"></asp:label></TD></TR>
					<!--
					<TR>
						<TD>Location</TD>
						<TD>
							<INPUT class="inputtext" id="txtLocationID" style="WIDTH: 142px; HEIGHT: 20px" type="text"
								maxLength="20" size="18" name="txtLocationID" runat="server">&nbsp; <INPUT class="inputbutton" id="Button1" style="WIDTH: 20px; HEIGHT: 20px" accessKey="cmdSearchLocation"
								onclick="cmdSearchLocation_onclick();" type="button" value="..." name="Button1" runat="server">&nbsp;
							<INPUT class="inputtext" id="Text1" style="WIDTH: 232px; HEIGHT: 20px" type="text" maxLength="15"
								size="33" name="txtLocationID" runat="server"></TD>
					</TR>
					-->
  <TR>
    <TD style="WIDTH: 98px"></TD>
    <TD></TD></TR>
  <TR>
    <TD style="WIDTH: 98px; HEIGHT: 15px"><asp:label id=Label1 runat="server">Transaction status</asp:label></TD>
    <TD style="HEIGHT: 15px"><asp:dropdownlist id=lstStatus runat="server" Width="153px" DataValueField="STATUS_CODE" DataTextField="DESCRIPTION" DataSource="<%# oDVTransactionStatus %>" Height="20px">
							</asp:dropdownlist></TD></TR>
  <TR>
    <TD style="WIDTH: 98px"><asp:label id=lblDpmStatus runat="server">CDAS Status</asp:label></TD>
    <TD><SELECT id=lstDPMStatus style="WIDTH: 153px" 
      onchange=setStatusCombo(); name=lstDPMStatus 
      runat="server"> <OPTION value=0 selected>--Select 
        CDAS Status--</OPTION></SELECT></TD></TR>
  <TR>
    <TD style="WIDTH: 98px">Branch</TD>
    <TD><INPUT class=inputtext id=txtBranch 
      style="WIDTH: 90px; HEIGHT: 20px" type=text maxLength=6 name=Text2 
       runat="server">&nbsp;<INPUT class=inputbutton id=cmdSearchBranch style="WIDTH: 20px; HEIGHT: 20px" onclick=cmdSearchBranch_onclick(); type=button value=... name=Button1 runat="server"></TD></TR>
  <TR>
    <TD style="WIDTH: 98px">From Client Id</TD>
    <TD><INPUT class=InputText id=txtFromClientDPID 
      style="WIDTH: 64px; HEIGHT: 20px" tabIndex=-1 readOnly maxLength=8 
      onchange=txtClientId_onChange() size=5 name=txtFromClientDPID 
       runat="server" Height="20px"> <INPUT class=inputtext 
      id=txtFromClientId style="WIDTH: 64px; HEIGHT: 20px" type=text maxLength=8 
      onchange="addZerosToLeft(this);CopyTo(this.value,'txtToClientId')" 
      name=txtFromClientId runat="server">&nbsp;<INPUT class=inputbutton id=cmdFromClientId style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchClient_OnClick('FROM','SM');" type=button value=... name=cmdFromClientId runat="server">&nbsp; 
      To&nbsp; <INPUT class=InputText id=txtToClientDPID 
      style="WIDTH: 64px; HEIGHT: 20px" tabIndex=-1 readOnly maxLength=8 
      onchange=txtClientId_onChange() size=5 name=txtToClientDPID 
       runat="server" Height="20px"> <INPUT class=inputtext 
      id=txtToClientId style="WIDTH: 64px; HEIGHT: 20px" type=text maxLength=8 
      name=Text1 runat="server">&nbsp;<INPUT class=inputbutton id=cmdToClientId style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchClient_OnClick('TO','SM');" type=button value=... name=cmdToClientId runat="server"></TD></TR>
  <TR>
    <TD>Received at HO Date From</TD>
    <TD><INPUT class=InputText id=txtRcvdAtHOFrom 
      style="HEIGHT: 20px" type=text maxLength=10 size=12 value="dd/mm/yyyy" 
      name=txtRcvdAtHOFrom runat="server">&nbsp;To <INPUT 
      class=InputText id=txtRcvdAtHOTo style="WIDTH: 85px; HEIGHT: 20px" 
      type=text maxLength=10 size=12 value="dd/mm/yyyy" name=txtRcvdAtHOTo 
       runat="server"></TD></TR>
  <TR>
    <TD style="WIDTH: 98px">Entry Date From</TD>
    <TD><INPUT class=InputText id=txtFromDate 
      style="HEIGHT: 20px" type=text maxLength=10 size=12 value="dd/mm/yyyy" 
      name=txtFromDate runat="server">&nbsp;To <INPUT 
      class=InputText id=txtToDate style="WIDTH: 85px; HEIGHT: 20px" type=text 
      maxLength=10 size=12 value="dd/mm/yyyy" name=txtToDate 
      runat="server">&nbsp;Rejection Date From <INPUT class=InputText 
      id=txtRejectionDateFrom style="HEIGHT: 20px" type=text maxLength=10 
      size=12 value="dd/mm/yyyy" name=txtRejectionDateFrom 
      runat="server">&nbsp;To <INPUT class=InputText id=txtRejectionDateTo 
      style="WIDTH: 85px; HEIGHT: 20px" type=text maxLength=10 size=12 
      value="dd/mm/yyyy" name=txtRejectionDateTo 
      runat="server"></TD></TR>
  <TR>
    <TD style="WIDTH: 98px; HEIGHT: 12px">Exceptional 
      Demat Requests</TD>
    <TD style="HEIGHT: 12px"><INPUT 
      id=chkReqWithinMonthFromAcctOpening type=checkbox 
      name=chkReqWithinMonthFromAcctOpening 
      runat="server">Demat Requests received within a month from account 
    opening</TD></TR>
  <TR>
    <TD style="WIDTH: 98px; HEIGHT: 12px">Report Type</TD>
    <TD style="HEIGHT: 12px"><INPUT id=optReport 
      onclick=EnableDisable(); type=radio CHECKED value=optReport 
      name=ReportType runat="server">Report <INPUT 
      id=optCSV onclick=EnableDisable(); type=radio value=optCSV name=ReportType 
       runat="server">&nbsp;CSV</TD></TR>
  <TR>
    <TD style="WIDTH: 98px">Sort Level 1</TD>
    <TD><SELECT id=lstSortLevel1 
      style="WIDTH: 120px; HEIGHT: 20px" name=lstSortLevel1 
      runat="server"> <OPTION value=BRANCH_CODE selected 
        >Branch wise</OPTION> <OPTION value=Client_ID 
        >Client Id wise</OPTION> <OPTION value=DRN 
        >DRN wise</OPTION> <OPTION value=DRH_ENTRY_ON 
        >Entry Date wise</OPTION> <OPTION 
        value=RCVD_AT_HO_ON>Receipt At HO date 
      wise</OPTION></SELECT>&nbsp;Sort Level 2 <SELECT id=lstSortLevel2 
      style="WIDTH: 120px; HEIGHT: 20px" name=lstSortLevel2 
      runat="server"> <OPTION value=0 selected 
        >All</OPTION> <OPTION value=BRANCH_CODE 
        >Branch wise</OPTION> <OPTION value=Client_ID 
        >Client Id wise</OPTION> <OPTION value=DRN 
        >DRN wise</OPTION> <OPTION value=DRH_ENTRY_ON 
        >Entry Date wise</OPTION> <OPTION 
        value=RCVD_AT_HO_ON>Receipt At HO date 
      wise</OPTION></SELECT>Sort Level 3 <SELECT id=lstSortLevel3 
      style="WIDTH: 120px; HEIGHT: 20px" name=lstSortLevel3 
      runat="server"> <OPTION value=0 selected 
        >All</OPTION> <OPTION value=BRANCH_CODE 
        >Branch wise</OPTION> <OPTION value=Client_ID 
        >Client Id wise</OPTION> <OPTION value=DRN 
        >DRN wise</OPTION> <OPTION value=DRH_ENTRY_ON 
        >Entry Date wise</OPTION> <OPTION 
        value=RCVD_AT_HO_ON>Receipt At HO date 
      wise</OPTION></SELECT></TD></TR>
  <TR>
    <TD style="WIDTH: 98px"><INPUT id=hdnSessionUserId 
      style="WIDTH: 16px; HEIGHT: 20px" type=hidden size=1 name=Hidden1 
       runat="server"><INPUT id=txthdnDpmStatus 
      style="DISPLAY: none; WIDTH: 10px; HEIGHT: 19px" type=text size=1 
      name=txthdnDpmStatus runat="server"><INPUT 
      id=ExportType style="WIDTH: 20px; HEIGHT: 19px" type=hidden maxLength=2 
      size=1 value=PDF name=ExportType 
      runat="server"><INPUT id=Hidden1 style="WIDTH: 15px; HEIGHT: 19px" 
      type=hidden maxLength=2 size=1 value=VIEW name=DisplayType 
       runat="server"><INPUT id=RptXml 
      style="WIDTH: 32px; HEIGHT: 19px" type=hidden size=1 name=RptXml 
       runat="server"></TD>
    <TD><INPUT id=DisplayType 
      style="WIDTH: 15px; HEIGHT: 19px" type=hidden maxLength=2 size=1 
      value=VIEW name=DisplayType runat="server"></TD></TR>
  <TR>
    <TD style="WIDTH: 98px"><asp:checkbox id=chkTextFile runat="server" Width="68px" Text="Text File" Checked="True"></asp:checkbox></TD>
    <TD align=right><INPUT id=hdnTopMargin 
      style="WIDTH: 25px; HEIGHT: 19px" type=hidden maxLength=2 size=1 value=2 
      name=hdnTopMargin runat="server"> <INPUT 
      id=hdnCharsPerRow style="WIDTH: 27px; HEIGHT: 19px" type=hidden 
      maxLength=2 size=1 value=125 name=hdnCharsPerRow 
      runat="server"> <INPUT id=hdnPrintedStny style="WIDTH: 24px; HEIGHT: 19px" 
      type=hidden maxLength=2 size=1 value=N name=hdnPrintedStny 
       runat="server"> <INPUT id=hdnLinesPerPage 
      style="WIDTH: 29px; HEIGHT: 19px" type=hidden maxLength=2 size=1 value=53 
      name=hdnLinesPerPage runat="server"> <INPUT 
      id=hdnLeftMargin style="WIDTH: 21px; HEIGHT: 19px" type=hidden maxLength=2 
      size=1 value=2 name=hdnLeftMargin 
      runat="server">&nbsp; <INPUT id=hdnFormFeed 
      style="WIDTH: 20px; HEIGHT: 19px" type=hidden maxLength=2 size=1 value=N 
      name=hdnFormFeed runat="server"> <INPUT 
      id=hdnRightMargin style="WIDTH: 20px; HEIGHT: 19px" type=hidden 
      maxLength=2 size=1 value=0 name=hdnRightMargin 
      runat="server"> <INPUT id=hdnBottomMargin 
      style="WIDTH: 20px; HEIGHT: 19px" type=hidden maxLength=2 size=1 value=0 
      name=hdnBottomMargin runat="server"> <INPUT class=inputbutton id=cmdView style="WIDTH: 80px; HEIGHT: 20px" accessKey=V onclick="return ValidateInputs();" type=submit value="View Report" runat="server">&nbsp;<INPUT class="inputbutton" id="cmdConfig" style="WIDTH: 80px; HEIGHT: 20px" onclick="configOnclick();"
								type="button" value="Configure" name="cmdConfig">&nbsp;<INPUT class="inputbutton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" onclick="ClearData();"
								type="button" value="Clear" name="cmdClear" accessKey="c"></TD></TR></TABLE></FORM></DIV>
	</body>
</HTML>
