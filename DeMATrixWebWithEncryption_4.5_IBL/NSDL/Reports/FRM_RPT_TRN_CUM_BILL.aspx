<%@ Page language="c#" Codebehind="FRM_RPT_TRN_CUM_BILL.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.Reports.FRM_RPT_TRN_CUM_BILL" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>FRM_RPT_TRN_CUM_BILL</title>
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="../css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="../css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../../core/scripts/maskcontrols.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../../nsdl/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../../core/scripts/Report.js"></SCRIPT>
		<script language="javascript">
		function cmdClear_onClick()
		{
			document.all("txtBranch").value="";
			document.all("txtFromClient").value="";
			//document.all("txtFromDate").value="dd/mm/yyyy";
			document.all("txtGroupId").value="";
			document.all("txtIsinNo").value="";
			document.all("txtScheme").value="";
			document.all("txtToClient").value="";
			//document.all("txtToDate").value="dd/mm/yyyy";
			document.all("chkFrequency").checked=0;
			document.all("chkGroupWiseSort").checked=0;
			document.all("chkNoData").checked=0;
			document.all("chkPincodeWiseSort").checked=0;
			document.all("chkPrintHolder").checked=0;
			document.all("chkSkipClosed").checked=0;
			document.all("lstClientType").selectedIndex=0
			document.all("lstReportType").selectedIndex=0
			
			document.all("lstSortLevel1").selectedIndex=0
			document.all("lstSortLevel2").selectedIndex=0
			document.all("lstSortLevel3").selectedIndex=0
			
			document.all("ddlInvoiveMonth").selectedIndex=0
			document.all("txtFInvoiceNo").value="";
			document.all("txtTInvoiceNo").value="";

			document.all("chkFrequency").checked=false;
			document.all("chkGroupWiseSort").checked=false;
			document.all("chkNoData").checked=false;
			document.all("chkPrintMktRate").checked=false;
			document.all("chkPrintSeparateBill").checked=false;
			document.all("chkPrintSeparateHolding").checked=false;
			document.all("chkPrintSeparateTrans").checked=false;
			document.all("chkInvoiceLinking").checked=false;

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
				
				oArg.colPerLineMax = 110; 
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
								
				var oRetValue = window.showModalDialog("../../core/POP_RPT_Config.aspx",oArg,"dialogWidth:400px;dialogHeight:300px");
				document.all("DisplayType").value=oRetValue.DisplayType;
			}
			else
			{
				oArgType.ExportType=document.all("ExportType").value;
				var oReturnValue= window.showModalDialog("../../nsdl/RPT_ExportType.aspx",oArgType,"dialogWidth:400px;dialogHeight:300px");
				//SetReportConfig(oRetValue);
				//SetReportConfig(oReturnValue);
				//SetReportTypeConfig(oReturnValue);
				
				document.all("ExportType").value= oReturnValue.ExportType;
				document.all("DisplayType").value= oReturnValue.Download;
				
				
				//document.all("ExportType").value = "EXCEL";
				//alert(document.all("ExportType").value);	
			}
		}
		function lstSeperateCrDronchange_onclick()
		{
			

			if(document.all("lstSeperateCrDr").value="Y")
			{
				document.all("hdnCharsPerRow").value=90;
			}
			
			if(document.all("lstSeperateCrDr").selectedindex=0)
			{
				document.all("chkPrintMktRate").checked=0;
			}
			if(document.all("lstSeperateCrDr").selectedindex=1)
			{
				document.all("chkPrintMktRate").checked=1;
			}

		}

		function addhandlers(f)
		{
			for(var i = 0; i < f.length; i++)
			{
				var e = f[i];      
			/*	if (e.name == "txtBillDueDate") 
				{
					e.onkeydown = new Function("date_onkeydown();");
				}*/ 
				if (e.name == "txtFromClient" 
					|| e.name == "txtToClient" 
					|| e.name == "txtGroupId"
					|| e.name == "txtBranch" 
					)
				{   
					e.onkeypress = new Function ("eventHandler('NUMBER')");		
				}        
				else if (e.name == "txtFromDate"
					|| e.name == "txtToDate") 
				{   
					//e.onkeypress = new Function ("eventHandler('DATE')");	
					e.onkeydown = new Function("date_onkeydown();");
				} 
				else if (e.name == "txtScheme"
						)
				{
					e.onkeypress = new Function ("eventHandler('SLIP')");	
					
				}
				else if (e.name == "txtIsinNo")
				{
					e.onkeypress = new Function ("eventHandler('ISIN')");	
					
				}              
				else
				{
					e.onkeypress = new Function ("eventHandler('STRING')");	
				} 
			}
			return true;
		}
		function cmdSearchClient_OnClick(Dest,Type)
		{ 
			var retVal; 
			var oArg = new Object();
			if (Type != "CM") 
				Type = "NonCM";
			oArg.AcctType=Type;
			retVal = window.showModalDialog("../FrameBOClientHelpList.htm",oArg); 
			if (retVal != null && Dest == "FROM")
				document.all("txtFromClient").value=retVal.ClientId;
			else if (retVal != null && Dest == "TO")
				document.all("txtToClient").value=retVal.ClientId;
			return;
		}
		function cmdSearchISIN_Onclick()
		{
			var retVal; 
			retVal = window.showModalDialog("../FrameISINHelpList.htm"); 
			if (retVal != null)
			{
				document.all("txtIsinNo").value=retVal.Isin;
			}
			return;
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
		function cmdSearchScheme_onclick()
		{
		var oArg = null;
		var retVal = window.showModalDialog("../FrameBillSchemeHelpList.htm",oArg);			
		if (retVal != null)
			{				
				document.all("txtScheme").value =retVal.SchemeCode;
			}
		}
		function OpenPrintWin()
		{
			window.open("PrintFile.aspx");	
		}
		function submitMe()
		{
			var retVal = false;
			//var sBillDueDate = document.all("txtBillDuedate").value;
			var sFromClient = document.all("txtFromClient").value;
			var sToClient = document.all("txtToClient").value;
			var sGroupID  = document.all("txtGroupId").value;
			var sReportFor = document.all("optClientsGrouped");
			var sDateInput;
			var sError="";	
			
			 /*  retVal = isDate(sBillDueDate,"dd/MM/yyyy") 
				if(!retVal) 
				{
					alert("Enter valid date range")
					return(retVal)
				}*/
			if (sReportFor.checked != true)
			{
				if (((sFromClient.length != 0) && (sToClient.length == 0)) ||
					((sFromClient.length == 0) && (sToClient.length != 0)) ||
					((sFromClient.length == 0) && (sToClient.length == 0)))
				{
					//alert("Enter valid Client Id range")
					sError = sError + " Enter valid Client Id range ";
					return sError;
				}
			}
			if (sFromClient * 1 > sToClient * 1)
			{
				//alert("From Client ID cannot be greater than To Client ID")
				sError = sError + " From Client ID cannot be greater than To Client ID ";
				return sError;
			}
			//if (document.all("optClientsGrouped").checked == true && sGroupID.length ==0)
			//{
			//	alert("Enter Group ID");
			//	return false;
			//}
			
			if(document.all("lstSortLevel2").value == "0" && document.all("lstSortLevel3").value != "0" )
			{
					sError = sError + "Invalid selection,Select Sort level 2.";
					return sError;
			}
			if((document.all("lstSortLevel1").value==document.all("lstSortLevel2").value) ||(document.all("lstSortLevel1").value==document.all("lstSortLevel3").value))
			{
				sError = sError + "Invalid selection,Two sort levels can not be same."
					return sError;
			}
			if(document.all("lstSortLevel2").value !="0" &&document.all("lstSortLevel3").value != "0")
			{
				if((document.all("lstSortLevel2").value==document.all("lstSortLevel3").value))
				{
				 sError = sError + "Invalid selection,Two sort levels can not be same."
					return sError;
				}
			}
			retVal = true;
			return(sError);
			
		}
		function enableGroupID()
		{
			var sReportFor;
			var sGroupCmd;
			sReportFor = document.all("optClientsGrouped");
			sGroupCmd = document.all("cmdGroupIdSearch");
			sGroup = document.all("txtGroupId");
			if (sReportFor.checked == true)
			{
				sGroup.readOnly = false;
				sGroupCmd.disabled=false;
			}
			else
			{
				sGroup.readOnly = true;
				sGroupCmd.disabled=true;
				sGroup.value = "";
			}
				
		}
		function showNotesDialog()
		{
			/*alert();
			var retVal = window.showModalDialog("../ReportNotes.htm");
			alert(retVal);
			document.all("txtNote1").value=(retVal.Note1);
			document.all("txtNote2").value=(retVal.Note2);
			document.all("txtNote3").value=(retVal.Note3);
			document.all("txtNote4").value=(retVal.Note4);*/
			var retVal = new Object();	
			retVal.Note1 = document.all("txtNote1").value;
			retVal.Note2 = document.all("txtNote2").value;
			retVal.Note3 = document.all("txtNote3").value;
			retVal.Note4 = document.all("txtNote4").value;
			//retVal.BSDANOTE = document.all("txtBSDANOTE").value;
			var retVal = window.showModalDialog("../ReportNotes.htm",retVal);
			document.all("txtNote1").value=(retVal.Note1);
			document.all("txtNote2").value=(retVal.Note2);
			document.all("txtNote3").value=(retVal.Note3);
			document.all("txtNote4").value=(retVal.Note4);
			//document.all("txtBSDANOTE").value=(retVal.Note4); 
			
			
		}
		function cmdGroupIdSearch_onclick()
		{
			var oArg = null;
			var retVal = window.showModalDialog("../FrameGroupHelpList.htm",oArg);			
			if (retVal != null)
			{						
				document.all("txtGroupId").value = retVal.GroupId;		
			}
		}
		function SetBusinessDate()
		{	
		var businessdate=window.parent.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;
	/*	if(document.all("txtFromDate").value == "dd/mm/yyyy")
			document.all("txtFromDate").value = businessdate ;
		if(document.all("txtToDate").value == "dd/mm/yyyy")
			document.all("txtToDate").value =businessdate ;*/
		}
		
		function manageBSDAFlag()
		{
			if(document.all("chkTextFile").checked ==true)
			{
				document.all("chkBSDANote").checked =false
				document.all("chkBSDANote").style["display"]="none";
				document.all("lblBSDA").style["display"]="none";
			}
			else
			{
				document.all("chkBSDANote").style["display"]="inline";
				document.all("lblBSDA").style["display"]="inline";
			}
		}
		function cmdView_Click()
        {
            var Duedate="";
			var sFromClient = document.all("txtFromClient").value;
			var sToClient = document.all("txtToClient").value;
			var sError = submitMe();
		   
		    if(sError == "")
			{
				//return true;
			}
			else
			{
				alert(sError);
				return false;
			}	
			
		if(document.all("chkTextFile").checked !=true)
		{
			//alert(document.getElementById("lstReportType").value);
			//alert()
			Get_DP_DetailsForReport();
			var ExpType="";
			var BranchCode="";
			var InvoiceMonth="";
			var FClientId="";
			var TClientId="";
			var FInvoiceNo="";
			var TInvoiceNo="";
			var ClientType="";
			var PrintClosed="0";
			var GroupId="";
			var GroupClient="";
			var DPID="";
			var BSDA_NOTE_FLAG="N";
			
			ExpType=document.all("ExportType").value;
			var RPTName="";
			var xml1="";
			Display=document.all("DisplayType").value;
			DPID=document.all("hdnDPID").value;//"IN300314";
			
			if(document.all("txtBranch").value=="")
			{
				BranchCode="ALL";
			}
			else
			{
				BranchCode=document.all("txtBranch").value;
			}
			
			InvoiceMonth=document.getElementById("ddlInvoiveMonth").value;
			
			if(document.all("txtFromClient").value=="")
			{
				FClientId="NULL";
			}
			else
			{
				FClientId=document.all("txtFromClient").value;
			}
			
			if(document.all("txtToClient").value=="")
			{
				TClientId="NULL";
			}
			else
			{
				TClientId=document.all("txtToClient").value;
			}
			
			if(document.all("txtFInvoiceNo").value=="")
			{
				FInvoiceNo="NULL";
			}
			else
			{
				FInvoiceNo=document.all("txtFInvoiceNo").value;
			}
			
			if(document.all("txtTInvoiceNo").value=="")
			{
				TInvoiceNo="NULL";
			}
			else
			{
				TInvoiceNo=document.all("txtTInvoiceNo").value;
			}
			
			if(document.all("lstClientType").value=="1")
			{
				ClientType="SC";
			}
			if(document.all("lstClientType").value=="0")
			{
				ClientType="CM";
			}
			
			
			if(document.all("txtGroupId").value=="")
			{
				GroupId="NULL";
			}
			else
			{
				GroupId=document.all("txtGroupId").value;
			}
			
			if(document.all("optClientsAll").checked)
			{
				GroupClient="A";
			}
			if(document.all("optClientsGrouped").checked)
			{
				GroupClient="G";
			}
			if(document.all("optClientsNonGrouped").checked)
			{
				GroupClient="N";
			}
			if(document.all("chkBSDANote").checked)
			{
				BSDA_NOTE_FLAG="Y";
			}
			
			var sSortBy;
			var sPrintSeparateBill;
			var sPrintSeparateTrans;
			var sPrintSeparateHolding;
			if(document.all("lstSortLevel2").value != "0" && document.all("lstSortLevel3").value == "0" )
				{
					sSortBy=document.all("lstSortLevel1").value +','+ document.all("lstSortLevel2").value;
				}
				else if(document.all("lstSortLevel2").value != "0" && document.all("lstSortLevel3").value != "0")
				{
					sSortBy=document.all("lstSortLevel1").value +','+ document.all("lstSortLevel2").value +','+ document.all("lstSortLevel3").value;
				}
				else
				{
					sSortBy=document.all("lstSortLevel1").value;
				}
				if(document.all("chkPrintSeparateBill").checked)
				{
					sPrintSeparateBill="Y";
				}
				else
				{
					sPrintSeparateBill="N";
				}
				if(document.all("chkPrintSeparateTrans").checked)
				{
					sPrintSeparateTrans="Y";
				}
				else
				{
					sPrintSeparateTrans="N";
				}
				if(document.all("chkPrintSeparateHolding").checked)
				{
					sPrintSeparateHolding="Y";
				}
				else
				{
					sPrintSeparateHolding="N";
				}
				
			var note1,note2,note3,note4
			note1=document.all("txtNote1").value;
			note2=document.all("txtNote2").value;
			note3=document.all("txtNote3").value;
			note4=document.all("txtNote4").value;
			
				xml1 += "<REQUEST>";
				xml1 += "<REPORT REPORTNAME=\"XYZ\" EXPORTTYPE=\"";
				xml1 +=ExpType;
				if(DPID=="IN300159")
				{
					xml1 +="\" RPTNAME=\"RPT_TRN_BILL_CUM_Transaction_IN300159.rpt\">";
				}
				else if(DPID=="IN300314")
				{
					xml1 +="\" RPTNAME=\"RPT_TRN_BILL_CUM_Transaction_IN300314.rpt\">";
				}
				else
				{
					xml1 +="\" RPTNAME=\"RPT_TRN_BILL_CUM_Transaction_DpId.rpt\">";
				}
				
				xml1 += "<PARAMETERS>";
				xml1 += "<PARAM NAME=\"@FILESRNOCSV\" VALUE=\"" + "NULL" + "\" TYPE=\"STRING\" SIZE=\"600\" />";
				xml1 += "<PARAM NAME=\"@BRANCHCODE\" VALUE=\"" + BranchCode + "\" TYPE=\"STRING\" SIZE=\"6\" />";
				xml1 += "<PARAM NAME=\"@INVOICEMONTH\" VALUE=\"" + InvoiceMonth + "\" TYPE=\"STRING\" SIZE=\"6\" />";
				xml1 += "<PARAM NAME=\"@FCLIENT\" VALUE=\"" + FClientId + "\" TYPE=\"INT\" SIZE=\"50\" />";
				xml1 += "<PARAM NAME=\"@TCLIENT\" VALUE=\"" + TClientId + "\" TYPE=\"INT\" SIZE=\"50\" />";
				xml1 += "<PARAM NAME=\"@FINVOICE_NO\" VALUE=\"" + FInvoiceNo + "\" TYPE=\"STRING\" SIZE=\"14\" />";
				xml1 += "<PARAM NAME=\"@TINVOICE_NO\" VALUE=\"" + TInvoiceNo + "\" TYPE=\"STRING\" SIZE=\"14\" />";
				xml1 += "<PARAM NAME=\"@Client_Type\" VALUE=\"" + ClientType + "\" TYPE=\"STRING\" SIZE=\"2\" />";
				xml1 += "<PARAM NAME=\"@PrintClosed\" VALUE=\"" + PrintClosed + "\" TYPE=\"INT\" SIZE=\"50\" />";
				xml1 += "<PARAM NAME=\"@GROUPCLIENT\" VALUE=\"" + GroupClient + "\" TYPE=\"STRING\" SIZE=\"1\" />";
				xml1 += "<PARAM NAME=\"@GROUPID\" VALUE=\"" + GroupId + "\" TYPE=\"INT\" SIZE=\"50\" />";
				xml1 += "<PARAM NAME=\"@SORTBY\" VALUE=\"" + sSortBy + "\" TYPE=\"STRING\" SIZE=\"50\" />";
				xml1 += "</PARAMETERS>";
				xml1 += "<FORMULAFIELDS>";
				xml1 += "<FRMFLD NAME=\"sDPID\" VALUE=\""+DPID+"\" />";
				//xml1 += "<FRMFLD NAME=\"sDPName\" VALUE=\""+DPName+"\" />";
				xml1 += "<FRMFLD NAME=\"sDueDate\" VALUE=\""+Duedate+"\" />";
				xml1 += "<FRMFLD NAME=\"a0\" VALUE=\""+address0+"\" />";
				xml1 += "<FRMFLD NAME=\"a1\" VALUE=\""+address1+"\" />";
				xml1 += "<FRMFLD NAME=\"a2\" VALUE=\""+address2+"\" />";
				xml1 += "<FRMFLD NAME=\"a3\" VALUE=\""+address3+"\" />";
				xml1 += "<FRMFLD NAME=\"a4\" VALUE=\""+address4+"\" />";
				xml1 += "<FRMFLD NAME=\"a5\" VALUE=\""+address5+"\" />";
				xml1 += "<FRMFLD NAME=\"PrintSeparateBill\" VALUE=\""+sPrintSeparateBill+"\" />";
				xml1 += "<FRMFLD NAME=\"PrintSeparateTrans\" VALUE=\""+sPrintSeparateTrans+"\" />";
				xml1 += "<FRMFLD NAME=\"PrintSeparateHolding\" VALUE=\""+sPrintSeparateHolding+"\" />";
				xml1 += "<FRMFLD NAME=\"BSDA_NOTE_FLAG\" VALUE=\""+BSDA_NOTE_FLAG+"\" />";
				xml1 += "<FRMFLD NAME=\"Note1\" VALUE=\""+note1+"\" />";
				xml1 += "<FRMFLD NAME=\"Note2\" VALUE=\""+note2+"\" />";
				xml1 += "<FRMFLD NAME=\"Note3\" VALUE=\""+note3+"\" />";
				xml1 += "<FRMFLD NAME=\"Note4\" VALUE=\""+note4+"\" />";
				xml1 += "</FORMULAFIELDS>";
				xml1 += "<DISPLAYSETTING TYPE=\"" + Display + "\" />";
				xml1 += "</REPORT>";
				xml1 += "</REQUEST>";
				//alert(xml1);
				document.all("Rptxml").value = escape(xml1);
				if(sFromClient!="" && sToClient!="")
				{
					return ValidateClientId(sFromClient,sToClient);
				}
				return true;
			}
		
		  if(sFromClient!="" && sToClient!="")
			{
				return ValidateClientId(sFromClient,sToClient);
			}
		}

		function BodyOnload()
		{
			//lstClientType.remove( 
			/*var listsize = document.getElementById("ddlInvoiveMonth").options.length;
			
			
			for(var i = 0; i < listsize; i++)
			{
				document.getElementById("ddlInvoiveMonth").remove(0);
			}
			newoption = document.createElement("OPTION");
			newoption.value = "200904";
			newoption.text = "Apr-2009";
			document.getElementById("ddlInvoiveMonth").add(newoption);
			
			newoption = document.createElement("OPTION");
			newoption.value = "200905";
			newoption.text = "May-2009";
			document.getElementById("ddlInvoiveMonth").add(newoption);
			
			newoption = document.createElement("OPTION");
			newoption.value = "200906";
			newoption.text = "Jun-2009";
			document.getElementById("ddlInvoiveMonth").add(newoption);
			
			newoption = document.createElement("OPTION");
			newoption.value = "200907";
			newoption.text = "Jul-2009";
			document.getElementById("ddlInvoiveMonth").add(newoption);
			
			newoption = document.createElement("OPTION");
			newoption.value = "200908";
			newoption.text = "Aug-2009";
			document.getElementById("ddlInvoiveMonth").add(newoption);
			
			newoption = document.createElement("OPTION");
			newoption.value = "200909";
			newoption.text = "Sep-2009";
			document.getElementById("ddlInvoiveMonth").add(newoption);
			
			newoption = document.createElement("OPTION");
			newoption.value = "200910";
			newoption.text = "Oct-2009";
			document.getElementById("ddlInvoiveMonth").add(newoption);
			
			newoption = document.createElement("OPTION");
			newoption.value = "200911";
			newoption.text = "Nov-2009";
			document.getElementById("ddlInvoiveMonth").add(newoption);
			
			newoption = document.createElement("OPTION");
			newoption.value = "200912";
			newoption.text = "Dec-2009";
			document.getElementById("ddlInvoiveMonth").add(newoption);
			
			newoption = document.createElement("OPTION");
			newoption.value = "201001";
			newoption.text = "Jan-2010";
			document.getElementById("ddlInvoiveMonth").add(newoption);
			
			newoption = document.createElement("OPTION");
			newoption.value = "201002";
			newoption.text = "Feb-2010";
			document.getElementById("ddlInvoiveMonth").add(newoption);
			
			newoption = document.createElement("OPTION");
			newoption.value = "201003";
			newoption.text = "Mar-2010";
			document.getElementById("ddlInvoiveMonth").add(newoption);*/
			
		}
		</script>
	</HEAD>
	<body onload="addhandlers(document.all);SetBusinessDate();BodyOnload();">
		<form id="FRM_RPT_TRN_CUM_BILL" method="post" target="RptFrame" runat="server">
			<table style="Z-INDEX: 101">
				<TR>
					<TD colSpan="3"><asp:label id="lblTitle" runat="server" BackColor="Transparent" Width="294px" CssClass="pagetitle">Statement Transaction Cum Bill Report</asp:label></TD>
				</TR>
				<TR>
					<TD align="left" colSpan="3"><asp:label id="lblMessage" runat="server" Width="131px" CssClass="LabelError"></asp:label><INPUT id="hdnSessionUserId" style="WIDTH: 16px; HEIGHT: 11px" type="hidden" size="1" name="Hidden1"
							runat="server"></TD>
				</TR>
			</table>
			<TABLE id="Table1" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; Z-INDEX: 101; LEFT: 8px; BORDER-LEFT: 1px solid; WIDTH: 886px; BORDER-BOTTOM: 1px solid; HEIGHT: 279px"
				cellSpacing="0" cellPadding="1" width="886" border="0">
				<TR>
					<TD style="WIDTH: 137px">Branch:</TD>
					<TD style="WIDTH: 173px"><INPUT class="inputtext" id="txtBranch" style="WIDTH: 90px; HEIGHT: 20px" type="text" maxLength="6"
							name="Text2" runat="server">&nbsp;<INPUT class="inputbutton" id="Button1" style="WIDTH: 20px; HEIGHT: 20px" accessKey="cmdSearchBranch"
							onclick="cmdSearchBranch_onclick();" type="button" value="..." name="Button1" runat="server"></TD>
					<TD style="WIDTH: 90px">Report For:</TD>
					<TD style="WIDTH: 278px" colSpan="2"><INPUT id="optClientsAll" onclick="enableGroupID();" type="radio" CHECKED name="optClients"
							runat="server" VALUE="optClientsAll">
						<DIV style="DISPLAY: inline; WIDTH: 17px; HEIGHT: 15px" ms_positioning="FlowLayout">All</DIV>
						&nbsp; <INPUT id="optClientsGrouped" onclick="enableGroupID();" type="radio" value="" name="optClients"
							runat="server">
						<DIV style="DISPLAY: inline; WIDTH: 51px; HEIGHT: 15px" ms_positioning="FlowLayout">Grouped</DIV>
						&nbsp; <INPUT id="optClientsNonGrouped" dataSrc="optClientsNonGrouped" onclick="enableGroupID();"
							type="radio" value="" name="optClients" runat="server">
						<DIV style="DISPLAY: inline; WIDTH: 79px; HEIGHT: 17px" ms_positioning="FlowLayout">Non 
							Grouped</DIV>
					</TD>
					<TD><INPUT id="chkFrequency" type="checkbox" runat="server" NAME="chkFrequency">&nbsp;
						<DIV style="DISPLAY: inline; WIDTH: 70px; HEIGHT: 15px" ms_positioning="FlowLayout">Frequency</DIV>
					</TD>
				</TR>
				<TR>
					<TD style="WIDTH: 137px; HEIGHT: 19px">Scheme:</TD>
					<TD style="WIDTH: 173px; HEIGHT: 19px"><INPUT class="inputtext" id="txtScheme" style="WIDTH: 90px; HEIGHT: 20px" type="text" maxLength="2"
							size="9" name="Text1" runat="server">&nbsp;<INPUT class="inputbutton" id="cmdSearchScheme" style="WIDTH: 20px; HEIGHT: 20px" accessKey="cmdSearchScheme"
							onclick="cmdSearchScheme_onclick();" type="button" value="..." name="cmdSearchScheme" runat="server"></TD>
					<TD style="WIDTH: 90px; HEIGHT: 19px">Invoice Month</TD>
					<TD style="WIDTH: 130px; COLOR: red; HEIGHT: 19px">
						<P><asp:dropdownlist id="ddlInvoiveMonth" runat="server" Width="88px" AutoPostBack="true"></asp:dropdownlist>*</P>
					</TD>
					<TD style="WIDTH: 154px; HEIGHT: 19px"></TD>
					<TD style="HEIGHT: 19px"><INPUT id="chkNoData" type="checkbox" CHECKED name="chkNoData" runat="server">&nbsp;
						<DIV style="DISPLAY: inline; WIDTH: 99px; HEIGHT: 15px" ms_positioning="FlowLayout">No 
							Data to print</DIV>
					</TD>
				</TR>
				<TR>
					<TD style="WIDTH: 137px">ISIN:</TD>
					<TD style="WIDTH: 173px"><INPUT class="inputtext" id="txtIsinNo" style="WIDTH: 90px; HEIGHT: 20px" type="text" maxLength="12"
							size="9" name="txtIsinNo" runat="server">&nbsp;<INPUT class="inputbutton" id="cmdSearchISIN" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchISIN_Onclick();"
							type="button" value="..." name="cmdSearchISIN"></TD>
					<TD style="WIDTH: 90px">Client ID:</TD>
					<TD style="WIDTH: 130px"><INPUT class="inputtext" id="txtFromClient" onblur="CopyTo(this.value,'txtToClient');"
							style="WIDTH: 75px; HEIGHT: 20px" type="text" maxLength="8" name="txtFromClient" runat="server">
						<INPUT class="InputButton" id="cmdFromSearchClient" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchClient_OnClick('FROM',document.all('lstClientType').value);"
							type="button" value="...">
					</TD>
					<TD style="WIDTH: 154px">&nbsp;To <INPUT class="inputtext" id="txtToClient" style="WIDTH: 79px; HEIGHT: 20px" type="text"
							maxLength="8" size="7" name="txtToClient" runat="server"> <INPUT class="InputButton" id="cmdToSearchClient" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchClient_OnClick('TO',document.all('lstClientType').value);"
							type="button" value="...">
					</TD>
					<TD><INPUT id="chkPincodeWiseSort" type="checkbox" name="chkPincodeWiseSort" style="DISPLAY: none"
							runat="server">&nbsp;
						<DIV style="DISPLAY: none; WIDTH: 93px; HEIGHT: 15px" ms_positioning="FlowLayout">PinCode 
							- wise</DIV>
					</TD>
				</TR>
				<TR>
					<TD style="WIDTH: 137px">Print:</TD>
					<TD style="WIDTH: 173px"><SELECT id="lstReportType" style="WIDTH: 122px" name="lstReportType" runat="server"></SELECT></TD>
					<TD style="WIDTH: 90px">Group &nbsp;ID:</TD>
					<TD style="WIDTH: 130px"><INPUT class="inputtext" id="txtGroupId" style="WIDTH: 76px; HEIGHT: 20px" readOnly type="text"
							maxLength="7" size="7" name="txtGroupId" runat="server"> <INPUT class="InputButton" id="cmdGroupIdSearch" style="WIDTH: 20px; HEIGHT: 20px" disabled
							onclick="cmdGroupIdSearch_onclick();" type="button" value="..."></TD>
					<TD style="WIDTH: 154px">&nbsp;
					</TD>
					<TD><INPUT id="chkGroupWiseSort" type="checkbox" style="DISPLAY: none" runat="server" NAME="chkGroupWiseSort">&nbsp;
						<DIV style="DISPLAY: none; WIDTH: 95px; HEIGHT: 15px" ms_positioning="FlowLayout">Group 
							- wise</DIV>
					</TD>
				</TR>
				<TR>
					<TD style="WIDTH: 137px; HEIGHT: 4px">Client Type:</TD>
					<TD style="WIDTH: 173px; HEIGHT: 4px"><SELECT id="lstClientType" style="WIDTH: 120px; HEIGHT: 20px" name="lstClientType" runat="server"></SELECT></TD>
					<TD style="WIDTH: 90px; HEIGHT: 4px">Invoice No:</TD>
					<TD style="WIDTH: 130px; HEIGHT: 4px"><INPUT class="inputtext" id="txtFInvoiceNo" style="WIDTH: 100px; HEIGHT: 20px" type="text"
							maxLength="14" onchange="CopyTo(this.value,'txtTInvoiceNo');" name="txtFInvoiceNo" runat="server">
					</TD>
					<TD style="WIDTH: 154px; HEIGHT: 4px">&nbsp;To <INPUT class="inputtext" id="txtTInvoiceNo" style="WIDTH: 100px; HEIGHT: 20px" type="text"
							maxLength="14" name="txtTInvoiceNo" runat="server">
					</TD>
					<TD style="HEIGHT: 4px"><INPUT id="chkSkipClosed" type="checkbox" name="chkSkipClosed" runat="server">&nbsp;Skip 
						Closed Clients</TD>
				</TR>
				<TR>
					<TD style="WIDTH: 137px; HEIGHT: 4px">Sort Level 1</TD>
					<TD style="WIDTH: 173px; HEIGHT: 4px"><SELECT id="lstSortLevel1" style="WIDTH: 120px; HEIGHT: 20px" name="lstSortLevel1" runat="server">
							<OPTION value="Client_ID" selected>Client Id</OPTION>
							<OPTION value="FIRST_HOLDER_NAME">First Holder Name</OPTION>
							<OPTION value="BRANCH_CODE">Branch wise</OPTION>
							<OPTION value="CHARGE_BANK_ACCT_NO">Saving account wise</OPTION>
							<OPTION value="FIRST_HOLDER_PIN">Pin code wise</OPTION>
							<OPTION value="[GROUP]">Group wise</OPTION>
						</SELECT></TD>
					<TD style="WIDTH: 90px; HEIGHT: 4px">Sort Level 2</TD>
					<TD style="WIDTH: 130px; HEIGHT: 4px"><SELECT id="lstSortLevel2" style="WIDTH: 120px; HEIGHT: 20px" name="lstSortLevel2" runat="server">
							<OPTION value="0" selected>All</OPTION>
							<OPTION value="Client_ID">Client Id</OPTION>
							<OPTION value="FIRST_HOLDER_NAME">First Holder Name</OPTION>
							<OPTION value="BRANCH_CODE">Branch wise</OPTION>
							<OPTION value="CHARGE_BANK_ACCT_NO">Saving account wise</OPTION>
							<OPTION value="FIRST_HOLDER_PIN">Pin code wise</OPTION>
							<OPTION value="[GROUP]">Group wise</OPTION>
						</SELECT></TD>
					<TD style="WIDTH: 154px; HEIGHT: 4px">Sort Level 3</TD>
					<TD style="HEIGHT: 4px"><SELECT id="lstSortLevel3" style="WIDTH: 120px; HEIGHT: 20px" name="lstSortLevel3" runat="server">
							<OPTION value="0" selected>All</OPTION>
							<OPTION value="Client_ID">Client Id</OPTION>
							<OPTION value="FIRST_HOLDER_NAME">First Holder Name</OPTION>
							<OPTION value="BRANCH_CODE">Branch wise</OPTION>
							<OPTION value="CHARGE_BANK_ACCT_NO">Saving account wise</OPTION>
							<OPTION value="FIRST_HOLDER_PIN">Pin code wise</OPTION>
							<OPTION value="[GROUP]">Group wise</OPTION>
						</SELECT></TD>
				</TR>
				<TR>
					<TD style="WIDTH: 137px">Separate Cr/Dr:</TD>
					<TD style="WIDTH: 173px"><SELECT id="lstSeperateCrDr" style="WIDTH: 130px" onchange="lstSeperateCrDronchange_onclick();"
							name="lstReportType" runat="server"><OPTION value="N" selected>Single Cr/Dr Column</OPTION>
							<OPTION value="Y">Separate Cr/Dr Column</OPTION>
						</SELECT></TD>
					<TD style="WIDTH: 90px; TEXT-ALIGN: right"></TD>
					<TD style="WIDTH: 130px"><INPUT id="chkInvoiceLinking" type="checkbox" name="chkInvoiceLinking" runat="server">Link 
						with Invoice</TD>
					<TD style="WIDTH: 154px"><INPUT id="chkExcludeSpeedEClients" type="checkbox" CHECKED name="chkPrintHolder" runat="server">&nbsp;Exclude 
						SpeedE Client</TD>
					<TD><INPUT id="chkPrintHolder" type="checkbox" name="chkPrintHolder" runat="server">&nbsp;Print 
						All Holder</TD>
				</TR>
				<TR>
					<TD style="WIDTH: 137px; HEIGHT: 31px"><INPUT id="chkPrintSeparateBill" accessKey="chkPrintSeparateBill" type="checkbox" name="chkPrintSeparateBill"
							runat="server">Print bill on new page</TD>
					<TD style="WIDTH: 173px"><INPUT id="chkPrintSeparateTrans" accessKey="chkPrintSeparateTrans" type="checkbox" name="chkPrintSeparateTrans"
							runat="server">Print Transactions on new 
						page&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</TD>
					<TD vAlign="top" colSpan="2"><INPUT id="chkPrintSeparateHolding" accessKey="chkPrintSeparateHolding" type="checkbox"
							name="chkPrintSeparateHolding" runat="server">Print Holdings on new page</TD>
					<TD style="HEIGHT: 31px" vAlign="top"><INPUT id="chkPrintMktRate" type="checkbox" name="chkPrintHolder" runat="server">Print 
						Market Rate</TD>
					<TD style="HEIGHT: 31px" vAlign="top"><INPUT id="chkPrintRcpt" disabled type="checkbox" CHECKED name="chkPrintHolder" runat="server">&nbsp;Print 
						Bank Receipt</TD>
				</TR>
				<TR>
					<TD style="WIDTH: 137px"><INPUT id="chkBSDANote" type="checkbox" style="DISPLAY:none" name="chkBSDANote" runat="server">
						<asp:Label ID="lblBSDA" Runat="server" style="DISPLAY:none">Print BSDA Note</asp:Label>
					</TD>
					<TD style="WIDTH: 173px"><INPUT id="txtNote1" type="hidden" size="1" name="txtNote1" runat="server">
						<INPUT id="txtNote2" type="hidden" size="1" name="txtNote2" runat="server"> <INPUT id="txtNote3" type="hidden" size="1" name="txtNote3" runat="server">
						<INPUT id="txtNote4" type="hidden" size="1" name="txtNote4" runat="server"> <INPUT id="txtBSDANOTE" type="hidden" size="1" name="txtBSDANOTE" runat="server"></TD>
					<TD style="TEXT-ALIGN: right" colSpan="4"><INPUT id="chkTextFile" onclick="manageBSDAFlag();" accessKey="chkTextFile" type="checkbox"
							CHECKED name="chkTextFile" runat="server">
						<DIV style="DISPLAY: inline; WIDTH: 50px; HEIGHT: 15px" ms_positioning="FlowLayout">Text 
							File</DIV>
						&nbsp;&nbsp; <INPUT class="inputbutton" id="cmdAddNotes" style="WIDTH: 80px; HEIGHT: 20px" accessKey="A"
							onclick="showNotesDialog();" type="button" value="Add Notes" name="cmdAddNotes" runat="server">
						<INPUT class="InputButton" id="cmdView" style="WIDTH: 80px; HEIGHT: 20px" accessKey="V"
							onclick="return cmdView_Click()" type="submit" value="View Report" name="cmdView" runat="server">
						<INPUT class="inputButton" id="cmdConfig" style="WIDTH: 80px; HEIGHT: 20px" accessKey="F"
							onclick="configOnclick()" type="button" value="Configure" name="cmdConfig"> <INPUT class="InputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="C"
							onclick="cmdClear_onClick()" type="button" value="Clear" DESIGNTIMEDRAGDROP="100"></TD>
				</TR>
				<TR>
					<TD style="WIDTH: 137px"></TD>
					<TD style="WIDTH: 173px"><INPUT id="hdnTopMargin" style="WIDTH: 23px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="0" name="hdnTopMargin" runat="server"> <INPUT id="hdnLeftMargin" style="WIDTH: 21px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="0" name="hdnLeftMargin" runat="server"> <INPUT id="hdnCharsPerRow" style="WIDTH: 25px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="85" name="hdnCharsPerRow" runat="server"> <INPUT id="hdnLinesPerPage" style="WIDTH: 27px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="70" name="hdnLinesPerPage" runat="server"> <INPUT id="hdnPrintedStny" style="WIDTH: 22px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="N" name="hdnPrintedStny" runat="server"><INPUT id="DisplayType" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
							value="VIEW" name="DisplayType" runat="server"><INPUT id="ExportType" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
							value="PDF" name="ExportType" runat="server"></TD>
					<TD style="WIDTH: 89px"><INPUT id="hdnBottomMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="0" name="hdnBottomMargin" runat="server"> <INPUT id="hdnRightMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="0" name="hdnRightMargin" runat="server"> <INPUT id="hdnFormFeed" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
							value="Y" name="hdnFormFeed" runat="server"></TD>
					<TD style="WIDTH: 131px"><INPUT id="RptXml" style="WIDTH: 32px; HEIGHT: 19px" type="hidden" size="1" name="RptXml"
							runat="server"><INPUT id="hdnDPID" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
							name="hdnDPID" runat="server"></TD>
					<TD style="WIDTH: 154px"></TD>
					<TD>
					<asp:label id="lblMsg" text="" runat="server"></asp:label></form>
					</TD>
				</TR>
			</TABLE>
			&nbsp;
			</form>
	</body>
</HTML>

