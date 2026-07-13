<%@ Page language="c#" Codebehind="FRM_RPT_BILL_DPPSBillRecovery.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.FRM_RPT_BILL_DPPSBillRecovery" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>FRM_RPT_BILL_DPPSBillRecovery</title>
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
		<script language="javascript">
		
		function body_onload()
		{
			var CdslDpId = window.parent.frames("Header").document.all('lblCDSLDpId').innerText;
			document.all("txtFromClientDPID").value = CdslDpId;
			document.all("txtToClientDPID").value = CdslDpId;
		}
		
		function configOnclick() 
  		{
  			var oArg = new Object();
			var oArgType= new Object();	
			oArgType.ExportType=document.all("ExportType").value;
			var oReturnValue= window.showModalDialog("../NSDL/RPT_ExportType.aspx",oArgType,"dialogWidth:400px;dialogHeight:300px");
			document.all("ExportType").value= oReturnValue.ExportType;
			document.all("DisplayType").value= oReturnValue.Download;
		}
		
		function ClearFilter()
		{
			document.all("txtFromClientId").value="";
			document.all("txtToClientId").value="";
			document.all("txtFromDate").value="dd/mm/yyyy";
			document.all("txtToDate").value="dd/mm/yyyy";
			document.all("ddlInvoiveMonth").selectedIndex=0;
			document.all("chkCash").checked=true;
			document.all("chkCheque").checked=true;
			document.all("chkDirectDebit").checked=true;
			document.all("chkReceipt").checked=true;
			document.all("chkWaiver").checked=true;
			document.all("chkRefund").checked=true;
		}
		function addhandlers(f)
		{
			for(var i = 0; i < f.length; i++)
			{
				var e = f[i]; 
 				if (e.name == "txtFromClientId" || e.name == "txtToClientId" || e.name == "txtAccountId")
				{        
					e.onkeypress = new Function ("eventHandler('NUMBER')") ;
				} 
				else  if (e.name == "txtFromDate" || e.name == "txtToDate")
				{        
					e.onkeydown = new Function("date_onkeydown();");								
				}
				else if(e.name == "txtPAN")
				{
					e.onkeypress = new Function ("eventHandler('PAN')");	
				}
				
			}  
			 return true ;
		}
	
	function cmdClientIDFrom_Onclick()
	{	
		var retVal; 
		var oArg = new Object();
		oArg.AcctType="All";
		retVal = window.showModalDialog("FrameBOClientHelpList.htm",oArg); 
		if(retVal == null)
		{
			return;
		}	
		document.all("txtFromClientId").value=retVal.ClientId.substring(8,16);
	}
	
	function cmdClientIDTo_Onclick()
	{	
		var retVal; 
		var oArg = new Object();
		oArg.AcctType="All";
		retVal = window.showModalDialog("FrameBOClientHelpList.htm",oArg); 
		if(retVal == null)
		{
			return;
		}	
		document.all("txtToClientId").value=retVal.ClientId.substring(8,16);
	}
	
	function cmdView_onClick()
	{
		var sError = "";
		if((document.all("txtFromClientId").value != "") && (document.all("txtToClientId").value != ""))
		{
		   if((document.all("txtFromClientId").value.length < 8) || (document.all("txtToClientId").value.length < 8))
		   {
				sError = sError + "Enter 16 digits Client ID\n";
				document.all("txtFromClientId").focus();
		   }
		   else if(document.all("txtFromClientId").value > document.all("txtToClientId").value)
		   {
				sError = sError + "From client Id should be less than To client id.\n";
				document.all("txtFromClientId").focus();
		   }
		}
			
		if((document.all("txtFromClientId").value != "") && (document.all("txtToClientId").value == ""))
		{
			sError = sError + "Enter valid client range.\n";
		}
		if((document.all("txtFromClientId").value == "") && (document.all("txtToClientId").value != ""))
		{
			sError = sError + "Enter valid Client range.\n";
		}
		
		if((document.all("txtFromDate").value !="dd/mm/yyyy") && (document.all("txtToDate").value !="dd/mm/yyyy"))
		{
			var retValCompare = compareDates(document.all("txtFromDate").value,document.all("txtToDate").value);
			if(!retValCompare)
			{
				sError = sError + "From Date is greater than To Date.\n";
			}
		}
		
		if ((document.all("txtFromDate").value =="dd/mm/yyyy") && (document.all("txtToDate").value !="dd/mm/yyyy"))
		{
			sError = sError +"Enter valid Date range.\n";
		}
		if ((document.all("txtFromDate").value !="dd/mm/yyyy") && (document.all("txtToDate").value =="dd/mm/yyyy"))
		{
			sError = sError +"Enter valid Date range.\n";
		}
		
		
		if(sError != "")
		{
			alert(sError);
			return false;
		}
			Get_DP_Details();
			var ExpType="";
			ExpType=document.all("ExportType").value;
			var xml1="";
			var PeriodFrom="";
			var PeriodTo="";
			var PeriodFromDesc="";
			var PeriodToDesc="";
			
			var InvoiceMonth="";
			var InvoiceMonthDesc="";
			
			var FClientDesc="";
			var TClientDesc="";
			var FClientId="";
			var TClientId="";
			
			var TransTypeReceipt="";
			var TransTypeWaiver="";
			var TransTypeRefund="";
			var TransTypeSelDesc=""
			
			var PaymentModeCash="";
			var PaymentModeCheque="";
			var PaymentModeDebit="";
			var PaymentModeSelDesc="";
			
			var PeriodGroupCriteria="";
			var PeriodGroupDesc="";
			
			var RecordGroupCriteria="";
			var RecordGroupDesc="";
			
			var TransTypeGroupCriteria="";
			var TransTypeGroupDesc="";
			
			var PaymentModeCriteria="";
			var PaymentModeDesc="";
			
			Display=document.all("DisplayType").value;
			
			if(document.all("txtFromDate").value =="dd/mm/yyyy")
			{
				PeriodFrom="NULL";
				PeriodFromDesc="ALL";
			}
			else
			{
				PeriodFrom=document.all("txtFromDate").value;
				PeriodFromDesc=document.all("txtFromDate").value;
			}
			
			if(document.all("txtToDate").value =="dd/mm/yyyy")
			{
				PeriodTo="NULL";
				PeriodToDesc="ALL";
			}
			else
			{
				PeriodTo=document.all("txtToDate").value;
				PeriodToDesc =document.all("txtToDate").value;
			}
			
			if(document.all("ddlInvoiveMonth").value == "ALL")
			{
				InvoiceMonth="NULL";
				InvoiceMonthDesc="ALL";
			}
			else
			{
				InvoiceMonth =document.all("ddlInvoiveMonth").value;
				InvoiceMonthDesc =document.all("ddlInvoiveMonth").value;
			}
			
			if(document.all("txtFromClientId").value!="")
			{
				FClientId= document.all("txtFromClientDPID").value + document.all("txtFromClientId").value;
				FClientDesc= document.all("txtFromClientDPID").value + document.all("txtFromClientId").value;
			}
			else
			{
				FClientId="NULL";
				FClientDesc="ALL";
			}
			if(document.all("txtToClientId").value!="")
			{
				TClientId =document.all("txtToClientDPID").value + document.all("txtToClientId").value;
				TClientDesc =document.all("txtToClientDPID").value + document.all("txtToClientId").value;
			}
			else
			{
				TClientId ="NULL";
				TClientDesc ="ALL";
			}
			
			if(document.all("chkReceipt").checked)
			{
				TransTypeReceipt ="Y";
			}
			else
			{
				TransTypeReceipt ="N";
			}
			
			if(document.all("chkWaiver").checked)
			{
				TransTypeWaiver ="Y";
			}
			else
			{
				TransTypeWaiver ="N";
			}
			
			if(document.all("chkRefund").checked)
			{
				TransTypeRefund ="Y";
			}
			else
			{
				TransTypeRefund ="N";
			}
			
			if(document.all("chkReceipt").checked)
			{
				TransTypeSelDesc="Receipt";
			}
			if(document.all("chkWaiver").checked )
			{
				TransTypeSelDesc="Waiver";
			}
			if(document.all("chkRefund").checked )
			{
				TransTypeSelDesc="Refund";
			}
			if(document.all("chkReceipt").checked && document.all("chkWaiver").checked)
			{
				TransTypeSelDesc="Receipt,Waiver";
			}
			if(document.all("chkReceipt").checked && document.all("chkRefund").checked)
			{
				TransTypeSelDesc="Receipt,Refund";
			}
			if(document.all("chkWaiver").checked && document.all("chkRefund").checked)
			{
				TransTypeSelDesc="Waiver,Refund";
			}
			if(document.all("chkWaiver").checked && document.all("chkRefund").checked && document.all("chkReceipt").checked)
			{
				TransTypeSelDesc="ALL";
			}
			
			//Payment Mode
			if(document.all("chkCash").checked)
			{
				PaymentModeCash ="Y";
			}
			else
			{
				PaymentModeCash ="N";
			}
			
			if(document.all("chkCheque").checked)
			{
				PaymentModeCheque ="Y";
			}
			else
			{
				PaymentModeCheque ="N";
			}
			
			if(document.all("chkDirectDebit").checked)
			{
				PaymentModeDebit ="Y";
			}
			else
			{
				PaymentModeDebit ="N";
			}
			
			if(document.all("chkCash").checked)
			{
				PaymentModeSelDesc="Cash";
			}
			if(document.all("chkCheque").checked )
			{
				PaymentModeSelDesc="Cheque";
			}
			if(document.all("chkDirectDebit").checked )
			{
				PaymentModeSelDesc="Direct Debit";
			}
			if(document.all("chkCash").checked && document.all("chkCheque").checked)
			{
				PaymentModeSelDesc="Cash,Cheque";
			}
			if(document.all("chkCash").checked && document.all("chkCheque").checked)
			{
				PaymentModeSelDesc="Cash,Cheque";
			}
			if(document.all("chkCheque").checked && document.all("chkDirectDebit").checked)
			{
				PaymentModeSelDesc="Cheque,Direct Debit";
			}
			if(document.all("chkCheque").checked && document.all("chkDirectDebit").checked && document.all("chkCash").checked)
			{
				PaymentModeSelDesc="ALL";
			}
			
			//Period group
			if(document.all("rdoPGBillMonthwise").checked)
			{
				PeriodGroupCriteria="B";
				PeriodGroupDesc="Bill Monthwise";
			}
			if(document.all("rdoPGReceiptMonthwise").checked)
			{
				PeriodGroupCriteria="P";
				PeriodGroupDesc="Receipt Monthwise";
			}
			if(document.all("rdoPGClientwise").checked)
			{
				PeriodGroupCriteria="C";
				PeriodGroupDesc="Clientwise";
			}
			if(document.all("rdoPGBranchwise").checked)
			{
				PeriodGroupCriteria="BR";
				PeriodGroupDesc="Branchwise";
			}
			if(document.all("rdoPGCummulative").checked)
			{
				PeriodGroupCriteria="T";
				PeriodGroupDesc="Cummulative";
			}
			
			//Record Group
			if(document.all("rdoRGBranchwise").checked)
			{
				RecordGroupCriteria="BR";
				RecordGroupDesc="Branchwise";
			}
			else if(document.all("rdoRGBillwise").checked)
			{
				RecordGroupCriteria="B";
				RecordGroupDesc="Billwise";
			}
			else if(document.all("rdoRGClientwise").checked)
			{
				RecordGroupCriteria="C";
				RecordGroupDesc="Clientwise";
			}
			else
			{
				RecordGroupCriteria="T";
				RecordGroupDesc="Cummulative";
			}
			
			//Transaction Type Group
			if(document.all("rdoTGTransTypewise").checked)
			{
				TransTypeGroupCriteria="Y";
				TransTypeGroupDesc="Transaction Type wise";
			}
			else 
			{
				TransTypeGroupCriteria="A";
				TransTypeGroupDesc="ALL";
			}
			
			//Payment  mode Group
			if(document.all("rdoPMGPaymentModewise").checked)
			{
				PaymentModeCriteria="Y";
				PaymentModeDesc="Payment Mode wise";
			}
			else 
			{
				PaymentModeCriteria="A";
				PaymentModeDesc="ALL";
			}
			
			
			xml1 += "<REQUEST>";
			xml1 += "<REPORT REPORTNAME=\"XYZ\" EXPORTTYPE=\"";
			if(ExpType=="EXCEL")
			{
				ExpType="EXCELRECORD";
			}
			xml1 +=ExpType;
			xml1 +="\" RPTNAME=\"RPT_BILL_DPPSBillRecovery.rpt\">";
			xml1 += "<PARAMETERS>";
			xml1 += "<PARAM NAME=\"@PeriodFrom\" VALUE=\"" + PeriodFrom + "\" TYPE=\"DATETIME\" SIZE=\"8\" />";
		    xml1 += "<PARAM NAME=\"@PeriodTo\" VALUE=\"" + PeriodTo + "\" TYPE=\"DATETIME\" SIZE=\"8\" />";
		    xml1 += "<PARAM NAME=\"@InvoiceMonth\" VALUE=\"" + InvoiceMonth + "\" TYPE=\"STRING\" SIZE=\"6\" />";
			xml1 += "<PARAM NAME=\"@ClientIDFrom\" VALUE=\"" + FClientId + "\" TYPE=\"STRING\" SIZE=\"16\" />";
		    xml1 += "<PARAM NAME=\"@ClientIDTo\" VALUE=\"" + TClientId + "\" TYPE=\"STRING\" SIZE=\"16\" />";
		    xml1 += "<PARAM NAME=\"@TranTypeNew\" VALUE=\"" + TransTypeReceipt + "\" TYPE=\"STRING\" SIZE=\"1\" />";
			xml1 += "<PARAM NAME=\"@TranTypeWav\" VALUE=\"" + TransTypeWaiver + "\" TYPE=\"STRING\" SIZE=\"1\" />";
			xml1 += "<PARAM NAME=\"@TranTypeRec\" VALUE=\"" + TransTypeRefund + "\" TYPE=\"STRING\" SIZE=\"1\" />";
			
			xml1 += "<PARAM NAME=\"@PaymentModeCash\" VALUE=\"" + PaymentModeCash + "\" TYPE=\"STRING\" SIZE=\"2\" />";
			xml1 += "<PARAM NAME=\"@PaymentModeCheque\" VALUE=\"" + PaymentModeCheque + "\" TYPE=\"STRING\" SIZE=\"2\" />";
			xml1 += "<PARAM NAME=\"@PaymentModeDebit\" VALUE=\"" + PaymentModeDebit + "\" TYPE=\"STRING\" SIZE=\"2\" />";
			
			xml1 += "<PARAM NAME=\"@GroupCriteria\" VALUE=\"" + PeriodGroupCriteria + "\" TYPE=\"STRING\" SIZE=\"2\" />";
			xml1 += "<PARAM NAME=\"@RecordGrouping\" VALUE=\"" + RecordGroupCriteria + "\" TYPE=\"STRING\" SIZE=\"2\" />";
			xml1 += "<PARAM NAME=\"@GroupTranTypewise\" VALUE=\"" + TransTypeGroupCriteria + "\" TYPE=\"STRING\" SIZE=\"1\" />";
			xml1 += "<PARAM NAME=\"@GroupPaymentModewise\" VALUE=\"" + PaymentModeCriteria + "\" TYPE=\"STRING\" SIZE=\"1\" />";
			
			
			xml1 += "</PARAMETERS>";
			xml1 += "<FORMULAFIELDS>";
			
		
			xml1 += "<FRMFLD NAME=\"a0\" VALUE=\""+address0+"\" />";
			xml1 += "<FRMFLD NAME=\"a1\" VALUE=\""+address1+"\" />";
			xml1 += "<FRMFLD NAME=\"a2\" VALUE=\""+address2+"\" />";
			xml1 += "<FRMFLD NAME=\"a3\" VALUE=\""+address3+"\" />";
			
			xml1 += "<FRMFLD NAME=\"sBillPeriodFrom\" VALUE=\""+PeriodFromDesc+"\" />";
			xml1 += "<FRMFLD NAME=\"sBillPeriodTo\" VALUE=\""+PeriodToDesc+"\" />";
			xml1 += "<FRMFLD NAME=\"sClientIdFrom\" VALUE=\""+FClientDesc+"\" />";
			xml1 += "<FRMFLD NAME=\"sClientIdTo\" VALUE=\""+TClientDesc+"\" />";
			xml1 += "<FRMFLD NAME=\"sInvoiceMonth\" VALUE=\""+InvoiceMonthDesc+"\" />";
			xml1 += "<FRMFLD NAME=\"sTransTypeSel\" VALUE=\""+TransTypeSelDesc+"\" />";
			xml1 += "<FRMFLD NAME=\"sPaymentSel\" VALUE=\""+PaymentModeSelDesc+"\" />";
			xml1 += "<FRMFLD NAME=\"sPeriodGrp\" VALUE=\""+PeriodGroupDesc+"\" />"; 
			xml1 += "<FRMFLD NAME=\"sRecordGrp\" VALUE=\""+RecordGroupDesc+"\" />"; 
			xml1 += "<FRMFLD NAME=\"sTransTypeGrp\" VALUE=\""+TransTypeGroupDesc+"\" />";
			xml1 += "<FRMFLD NAME=\"sPaymentGrp\" VALUE=\""+PaymentModeDesc+"\" />";
			
			xml1 += "</FORMULAFIELDS>";
		    xml1 += "<DISPLAYSETTING TYPE=\""+Display+"\" />";
			xml1 += "</REPORT>";
			xml1 += "</REQUEST>";
			//alert(xml1);
			document.all("Rptxml").value = escape(xml1);
			return true	;
	}
	

	
	
		</script>
	</HEAD>
	<body language="javascript" onload="body_onload();InitializeMenuArea();addhandlers(document.all)">
		<DIV style="LEFT: 50px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 5px; HEIGHT: 288px">
			<form id="FRM_RPT_BILL_DPPSBillRecovery" method="post" runat="server">
				<TABLE width="100%">
					<TR>
						<TD><asp:label id="lblTitle" runat="server" CssClass="pagetitle" Width="416px" BackColor="Transparent"> DPPS Bill Recovery Summary Report</asp:label></TD>
					</TR>
					<TR>
						<TD><asp:label id="lblMessage" runat="server" CssClass="LabelError" Width="131px"></asp:label></TD>
					</TR>
				</TABLE>
				<TABLE id="Table1" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; WIDTH: 664px; BORDER-BOTTOM: 1px solid; HEIGHT: 248px"
					cellSpacing="0" cellPadding="1" width="664" border="0">
					<TR>
						<TD style="WIDTH: 125px; HEIGHT: 23px">Recovery&nbsp;Period</TD>
						<TD id="txtAcctId" style="WIDTH: 284px"><INPUT class="inputtext" id="txtFromDate" style="WIDTH: 78px; HEIGHT: 20px" tabIndex="1"
								type="text" maxLength="10" value="dd/mm/yyyy" name="txtFromDate" runat="server">&nbsp;&nbsp;To&nbsp;
							<INPUT class="inputtext" id="txtToDate" style="WIDTH: 78px; HEIGHT: 20px" tabIndex="2"
								type="text" maxLength="10" value="dd/mm/yyyy" name="txtToDate" runat="server"></TD>
						<TD></TD>
						<TD></TD>
						<TD style="HEIGHT: 23px"></TD>
						<TD style="HEIGHT: 23px"></TD>
					</TR>
					<TR>
						<TD style="WIDTH: 125px; HEIGHT: 23px">Invoice Month</TD>
						<TD style="WIDTH: 284px"><asp:dropdownlist id="ddlInvoiveMonth" tabIndex="3" runat="server" Width="88px"></asp:dropdownlist></TD>
						<TD></TD>
						<TD></TD>
						<TD style="HEIGHT: 23px"></TD>
						<TD style="HEIGHT: 23px"></TD>
					</TR>
					<TR>
						<TD style="WIDTH: 125px; HEIGHT: 23px">Client Id From</TD>
						<TD><INPUT class="inputtext" id="txtFromClientDPID" style="WIDTH: 63px; HEIGHT: 20px" disabled
								tabIndex="4" readOnly type="text" maxLength="16" size="5" name="txtFromDPID" runat="server"><INPUT class="inputText" id="txtFromClientId" style="WIDTH: 72px; HEIGHT: 20px" tabIndex="5"
								type="text" maxLength="8" onchange="addZerosToLeft(this);CopyTo(this.value,'txtToClientId')" size="6" name="txtFromClientId" runat="server">&nbsp;<BUTTON class="InputButton" id="cmdClientIDFrom" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdClientIDFrom_Onclick();"
								tabIndex="6" name="cmdClientIDFrom" type="button" runat="server" value="...">...</BUTTON>&nbsp;&nbsp; 
							To <INPUT class="inputtext" id="txtToClientDPID" style="WIDTH: 62px; HEIGHT: 20px" disabled
								tabIndex="7" readOnly type="text" maxLength="16" size="5" name="txtFromDPID" runat="server"><INPUT class="inputText" id="txtToClientId" style="WIDTH: 72px; HEIGHT: 20px" tabIndex="8"
								type="text"  onchange="addZerosToLeft(this);" maxLength="8" size="6" name="txtToClientId" runat="server">&nbsp;<BUTTON class="InputButton" id="cmdClientIDTo" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdClientIDTo_Onclick();"
								tabIndex="9" name="cmd" type="button" runat="server" value="...">...</BUTTON></TD>
						<TD style="WIDTH: 30px; HEIGHT: 23px"></TD>
						<TD>&nbsp;</TD>
						<TD style="HEIGHT: 23px">&nbsp;
						</TD>
						<TD style="HEIGHT: 23px"></TD>
					</TR>
					<TR>
						<TD style="WIDTH: 125px; HEIGHT: 25px">Transaction Type</TD>
						<TD colSpan="5"><INPUT id="chkReceipt" tabIndex="10" type="checkbox" CHECKED name="chkReceipt" runat="server">&nbsp;Receipt&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
							<INPUT id="chkWaiver" tabIndex="11" type="checkbox" CHECKED name="chkWaiver" runat="server">&nbsp;Waiver&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 
							&nbsp;<INPUT id="chkRefund" tabIndex="12" type="checkbox" CHECKED name="chkRefund" runat="server">&nbsp;Refund</TD>
					</TR>
					<TR>
						<TD style="WIDTH: 125px; HEIGHT: 25px">Payment Mode</TD>
						<TD colSpan="5"><INPUT id="chkCash" tabIndex="13" type="checkbox" CHECKED name="chkCash" runat="server">&nbsp;Cash&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
							<INPUT id="chkCheque" tabIndex="14" type="checkbox" CHECKED name="chkCheque" runat="server">&nbsp;Cheque&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
							<INPUT id="chkDirectDebit" tabIndex="15" type="checkbox" CHECKED name="chkDirectDebit"
								runat="server">&nbsp;Direct Debit</TD>
					</TR>
					<TR>
						<TD style="WIDTH: 125px; HEIGHT: 25px">Period Group&nbsp;</TD>
						<TD colSpan="5"><INPUT id="rdoPGBillMonthwise" tabIndex="16" type="radio" CHECKED value="rdoPGBillMonthwise"
								name="rdoPeriodGroup" runat="server">&nbsp;Bill Monthwise <INPUT id="rdoPGReceiptMonthwise" tabIndex="17" type="radio" value="rdoPGReceiptMonthwise"
								name="rdoPeriodGroup" runat="server">&nbsp;Receipt Monthwise <INPUT id="rdoPGCummulative" tabIndex="18" type="radio" value="rdoPGCummulative" name="rdoPeriodGroup"
								runat="server">&nbsp;Cummulative <INPUT id="rdoPGClientwise" tabIndex="19" type="radio" value="rdoPGClientwise" name="rdoPeriodGroup"
								runat="server">&nbsp;Clientwise <INPUT id="rdoPGBranchwise" tabIndex="20" type="radio" value="rdoPGBranchwise" name="rdoPeriodGroup"
								runat="server">&nbsp;Branchwise</TD>
					</TR>
					<TR>
						<TD style="WIDTH: 125px; HEIGHT: 25px">Record Group</TD>
						<TD colSpan="5"><INPUT id="rdoRGBranchwise" tabIndex="21" type="radio" CHECKED value="rdoRGBranchwise"
								name="rdoRecordGroup" runat="server">&nbsp;Branchwise&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<INPUT id="rdoRGCummulative" tabIndex="22" type="radio" value="rdoRGCummulative" name="rdoRecordGroup"
								runat="server">&nbsp;Cummulative&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; <INPUT id="rdoRGClientwise" tabIndex="23" type="radio" value="rdoRGClientwise" name="rdoRecordGroup"
								runat="server">&nbsp;Clientwise&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<INPUT id="rdoRGBillwise" tabIndex="24" type="radio" value="rdoRGBillwise" name="rdoRecordGroup"
								runat="server">&nbsp;Billwise</TD>
					</TR>
					<TR>
						<TD style="WIDTH: 125px; HEIGHT: 25px">Trans Type Group</TD>
						<TD colSpan="5"><INPUT id="rdoTGTransTypewise" tabIndex="25" type="radio" CHECKED value="rdoTGTransTypewise"
								name="rdoTransTypeGroup" runat="server">&nbsp;Transaction Type wise&nbsp; <INPUT id="rdoTGAll" tabIndex="26" type="radio" value="rdoTGAll" name="rdoTransTypeGroup"
								runat="server">&nbsp;ALL</TD>
					</TR>
					<TR>
						<TD style="WIDTH: 125px; HEIGHT: 25px">Payment Mode Group</TD>
						<TD colSpan="5"><INPUT id="rdoPMGPaymentModewise" tabIndex="27" type="radio" CHECKED value="rdoPMGPaymentModewise"
								name="rdoPaymentModeGroup" runat="server">&nbsp;Payment Mode 
							wise&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<INPUT id="rdoPMGAll" tabIndex="28" type="radio" value="rdoPMGAll" name="rdoPaymentModeGroup"
								runat="server"> ALL</TD>
					</TR>
					<TR>
						<TD align="right" colSpan="6"><INPUT id="HdnDpId" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								name="HdnDpId" runat="server"><INPUT id="hdnReportName" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" name="hdnBottomMargin" runat="server"><INPUT id="RptXml" style="WIDTH: 32px; HEIGHT: 19px" type="hidden" size="1" name="RptXml"
								runat="server"><INPUT id="ExportType" style="WIDTH: 19px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="PDF" name="ExportType" runat="server"><INPUT id="DisplayType" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="Y" name="DisplayType" runat="server"> <INPUT class="InputButton" id="cmdView" style="WIDTH: 88px; HEIGHT: 20px" onclick="return cmdView_onClick();"
								tabIndex="29" type="submit" value="View Report" name="cmdView" runat="server" accessKey="v">&nbsp;<INPUT class="InputButton" id="cmdConfig" style="WIDTH: 80px; HEIGHT: 20px" onclick="configOnclick();"
								tabIndex="30" type="button" value="Config" name="cmdConfig" accessKey="f">&nbsp;<INPUT class="inputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="C"
								onclick="ClearFilter()" tabIndex="31" type="button" value="Clear" name="cmdClear">
						</TD>
					</TR>
				</TABLE>
			</form>
		</DIV>
	</body>
</HTML>
