<%@ Page language="c#" Codebehind="BillSchemePeriodicDtls.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.BillSchemePeriodicDtls" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
  <HEAD>
		<title>BillSchemePeriodicDtls</title>
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<script>
		
		var retVal = new Object();
		var BizDate = null;


function lstProRataAcDateFixed_onchange(mVal)					
{
	if(mVal == "F")
	{
		document.all("txtPeriodProRataDate").disabled=false;
	}
	else	
	{
		document.all("txtPeriodProRataDate").value = "dd/mm/yyyy";
		document.all("txtPeriodProRataDate").disabled=true;
	}
}

function window_cancel() {

    window.returnValue = null;	
    return false;    
}
function validateProRataPeriodDate()
{
		var periodProRataDate = document.all("txtPeriodProRataDate").value;
		var periodProRataFixedFlag = document.all("lstProRataAcDateFixed").value;
		var slstFreqType  = document.all("lstFreqType").value;
		
		if(document.all("chkFreeAMC").checked)
		{
			if(document.all("txtNoOfMonths").value == "")
			{
				alert("Enter No. of months for which AMC to be waited off.");			
				return false;
			}
		}
		
		if(periodProRataFixedFlag == "F")
		{
			if(isDate(periodProRataDate,'dd/mm/yyyy')) 		
			{
				if(!compareDates(periodProRataDate,BizDate))
				{
					alert("Period prorata date must be smaller than From business date");			
					return false;
				}
				else
				{
				var daypart =  document.all("txtPeriodProRataDate").value.substring(0,2);
				var monthpart =  document.all("txtPeriodProRataDate").value.substring(3,5);
					if(daypart != "01")
					{
						alert("Day in Period prorata date must be first day of the month");
						return false;
					}
				
					if((monthpart != "01")&& (monthpart != "04")&& (monthpart != "07"))
					{
						alert("month in Period prorata date must be of January or April");
						return false;
					}
				
				}
			}
			else
			{
				alert("Invalid date");
				return false;
			}
			return true;
		}
		/*else
		{
			if(slstFreqType != 'N')
			{
				alert("If the Maintainance period is applicable from Account opening date then Charge frequency should be NA.");
				return false;
			}
		}*/
		return true;
	}


function window_onunload() {
		 if(!validateProRataPeriodDate())
			return;
		 
		 retVal.PeriodProRataDate = document.all("txtPeriodProRataDate").value;
		 retVal.EvtCode = document.all("txtEvtCode").value;
		 retVal.Descr = document.all("txtEvtDescr").value ;
		 retVal.FreqType = document.all("lstFreqType").value ;		
		 retVal.IsPeriodProRata = document.all("lstIsPeriodProRata").value ;
		 retVal.ProRataPeriod = document.all("lstProRataPeriod").value ;
		 retVal.ProRataAcDateFixed = document.all("lstProRataAcDateFixed").value ;
		 retVal.BillUpFrontEnd = document.all("lstBillUpFrontEnd").value ;		
		 window.returnValue = retVal;
		 window.close();
    return true;    
}
		
		function save()
		{
			if(!validateProRataPeriodDate())
			return;
				var objHTTP = new ActiveXObject("Microsoft.XMLHTTP")	
				
				var sFreeAMCFlag,strFreePeriodApplicationFlag;
				if(document.all("chkFreeAMC").checked)
				{
					sFreeAMCFlag="Y";
				}
				else
				{
					sFreeAMCFlag="N";
				}
				
				if(document.all("optAcctOpeingDate").checked)
				{
					strFreePeriodApplicationFlag="A";
				}
				else
				{
					strFreePeriodApplicationFlag="S";
				}
				
				var para="sBillSchemeCode=" + document.all("txtBillschemeCode").value + "&";
					para+="iEventCode=" + document.all("txtEvtCode").value  +"&";
					para+="sFrequencyCode=" + document.all("lstFreqType").value +"&";
					para+="sPeriodProrata=" + document.all("lstIsPeriodProRata").value +"&";
					para+="sPeriodacDateFixed=" + document.all("lstProRataAcDateFixed").value +"&";
					para+="sPeriodBillUpFrontEnd=" + document.all("lstBillUpFrontEnd").value +"&";
					para+="dtPeriodProrataDate=" + document.all("txtPeriodProRataDate").value +"&";
						para+="sProrataFreq=" + document.all("lstProRataPeriod").value +"&";
					para+="sIsFreeAMC=" + sFreeAMCFlag +"&";
					para+="sNoOfFreeMonths=" + document.all("txtNoOfMonths").value +"&";
					para+="sFreePeriodApplicationFlag=" + strFreePeriodApplicationFlag;
					
				var sURL = "BillSchemePeriodicDtls.aspx?MODE=Save&"+para;  
				objHTTP.Open('POST',sURL,false)
				
				objHTTP.Send()
				
				var szReply = objHTTP.ResponseText;	
				//alert(objHTTP.ResponseText);	
				if (objHTTP.status != 200)
				{
					//failure
					szReply = "";
					alert("Error in Processing Request. Status Code " + objHTTP.status);
					return null;
				}

				var objXmlDom = new ActiveXObject("Microsoft.XMLDOM");
				if (!objXmlDom.loadXML(szReply))
				{
					var sErr = "Response String is not valid" ;
					alert(sErr);		
					return null;
				}
					
			var node = objXmlDom.getElementsByTagName("RES/Result");
			if(node.item(0).text!="")
			{	
				//alert(node.item(0).text);
				window_onunload();
			}
			
		}
		function LoadDetails()		
		{
		
				var str="Search";
				var objHTTP = new ActiveXObject("Microsoft.XMLHTTP")	
				var sURL = "BillSchemePeriodicDtls.aspx?MODE=Load&BillShCode=" + document.all("txtBillschemeCode").value +"&EvntCode="+ document.all("txtEvtCode").value;  
				objHTTP.Open('POST',sURL,false)
				objHTTP.Send()
				
				var szReply = objHTTP.ResponseText;	
				//alert(objHTTP.ResponseText);	
				if (objHTTP.status != 200)
				{
					//failure
					szReply = "";
					alert("Error in Processing Request. Status Code " + objHTTP.status);
					return null;
				}

				var objXmlDom = new ActiveXObject("Microsoft.XMLDOM");
				if (!objXmlDom.loadXML(szReply))
				{
					var sErr = "Response String is not valid" ;
					alert(sErr);		
					return null;
				}
				
				var nodeFHolder = objXmlDom.getElementsByTagName("RES/BILL_SCHEME_CODE");
				if(nodeFHolder.item(0).text=="No Records Found")
				{ 
					//alert("No Records Found");
					return null;
				}
				
				var FreqType = objXmlDom.getElementsByTagName("RES/FREQUENCY_CODE");
				var IsPeriodProRata = objXmlDom.getElementsByTagName("RES/IS_PERIOD_PRORATA");
				var ProRataAcDateFixed = objXmlDom.getElementsByTagName("RES/PERIOD_AC_DATE_FIXED");
				var BillUpFrontEnd = objXmlDom.getElementsByTagName("RES/PERIOD_BILL_UPFRONT_END");
				var PRORATA_FREQ = objXmlDom.getElementsByTagName("RES/PRORATA_FREQ");
				var PERIOD_PRORATA_DATE = objXmlDom.getElementsByTagName("RES/PERIOD_PRORATA_DATE");
				
				var FREE_AMC_FLAG = objXmlDom.getElementsByTagName("RES/FREE_AMC_FLAG");
				var NO_OF_FREE_MONTHS = objXmlDom.getElementsByTagName("RES/AMC_FREE_PERIOD_IN_MONTHS");
				var FREE_AMC_APPLY_FLAG = objXmlDom.getElementsByTagName("RES/FREE_PERIOD_APPLICATION_FLAG");
				
				
				var ProRataFreq=PRORATA_FREQ.item(0).text;
				ProRataFreq = ProRataFreq.toString().substr(0,ProRataFreq.toString().indexOf("."))
				
				
				document.all("lstFreqType").value = FreqType.item(0).text; 
				document.all("lstIsPeriodProRata").value = IsPeriodProRata.item(0).text; 
				document.all("lstProRataAcDateFixed").value = ProRataAcDateFixed.item(0).text; 
				document.all("lstBillUpFrontEnd").value = BillUpFrontEnd.item(0).text; 				
				document.all("lstProRataPeriod").value = ProRataFreq; 	
				if(PERIOD_PRORATA_DATE.item(0).text=="")
					document.all("txtPeriodProRataDate").value="dd/mm/yyyy";			
				else
					document.all("txtPeriodProRataDate").value=PERIOD_PRORATA_DATE.item(0).text;	
					
				if(FREE_AMC_FLAG.item(0).text == "Y")
					document.all("chkFreeAMC").checked=true;
				else
					document.all("chkFreeAMC").checked=false;
					
				document.all("txtNoOfMonths").value = NO_OF_FREE_MONTHS.item(0).text; 
				
				if(FREE_AMC_APPLY_FLAG.item(0).text == "A")
					document.all("optAcctOpeingDate").checked=true;
				else
					document.all("optSchemeApplyDate").checked=true;		
		}
		function body_onload()
		{
		oArgrequest = window.dialogArguments;				
		BizDate = oArgrequest.BizDate ;
		if(oArgrequest.PeriodProRataDate != null)
			document.all("txtPeriodProRataDate").value = oArgrequest.PeriodProRataDate;
	
		document.all("txtBillschemeCode").value = oArgrequest.SchemeCode;
		document.all("txtEvtCode").value = oArgrequest.EvtCode;
		document.all("txtEvtDescr").value = oArgrequest.Descr;
		if(oArgrequest.FreqType != null)
			document.all("lstFreqType").value = oArgrequest.FreqType;		
		if(oArgrequest.IsPeriodProRata != null)
			document.all("lstIsPeriodProRata").value = oArgrequest.IsPeriodProRata;
		if(oArgrequest.ProRataPeriod != null)
			document.all("lstProRataPeriod").value = oArgrequest.ProRataPeriod ;
		if(oArgrequest.ProRataAcDateFixed != null)
			document.all("lstProRataAcDateFixed").value = oArgrequest.ProRataAcDateFixed;
		if(oArgrequest.BillUpFrontEnd != null)
			document.all("lstBillUpFrontEnd").value =  oArgrequest.BillUpFrontEnd ;		
		LoadDetails();
		lstProRataAcDateFixed_onchange(document.all("lstProRataAcDateFixed").value);
		//LoadDetails();
		}
		
		function EnableDisable()
		{
			if(document.all("chkFreeAMC").checked)
			{
				
				document.all("txtNoOfMonths").readOnly  = false;
				document.all("optAcctOpeingDate").disabled=false;
				document.all("optSchemeApplyDate").disabled=false;
			}
			else
			{
				document.all("txtNoOfMonths").value="";
				document.all("txtNoOfMonths").readOnly  = true;
				document.all("optAcctOpeingDate").disabled=true;
				document.all("optSchemeApplyDate").disabled=true;
			}
		}
		
		</script>
</HEAD>
	<body onload="body_onload();EnableDisable()">
		<form id="BillSchemePeriodicDtls" method="post" runat="server">
			<DIV class="pagetitle" style="DISPLAY: inline; WIDTH: 271px; HEIGHT: 15px" ms_positioning="FlowLayout">Periodic 
				Details</DIV>
			<DIV><asp:label id="lblMessage" runat="server" Width="440px" Height="16px"></asp:label></DIV>
			<TABLE id="Table2" style="WIDTH: 448px; HEIGHT: 147px" cellSpacing="1" cellPadding="1"
				width="448" border="1">
				<TR>
					<TD>Scheme</TD>
					<TD colSpan="2"><INPUT id="txtBillschemeCode" style="WIDTH: 72px; HEIGHT: 22px" type="text" size="6" name="txtBillschemeCode"
							runat="server" readOnly>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; Event&nbsp; <INPUT id="txtEvtCode" style="WIDTH: 51px; HEIGHT: 22px" readOnly type="text" size="3"
							name="txtEvtCode" runat="server"><INPUT id="txtEvtDescr" style="WIDTH: 178px; HEIGHT: 22px" readOnly type="text" size="24"
							name="txtEvtDescr" runat="server">
					</TD>
				</TR>
				<TR>
					<TD>Charge :</TD>
					<TD><SELECT id="lstFreqType" name="lstFreqType" runat="server">
							<OPTION value="B" selected>Bi-Yearly</OPTION>
							<OPTION value="F">Fortnightly</OPTION>
							<OPTION value="M">Monthly</OPTION>
							<OPTION value="N">NA</OPTION>
							<OPTION value="Q">Quarterly</OPTION>
							<OPTION value="W">Weekly</OPTION>
							<OPTION value="Y">Yearly</OPTION>
						</SELECT></TD>
					<TD></TD>
				</TR>
				<TR>
					<TD></TD>
					<TD colSpan="2"><SELECT id="lstIsPeriodProRata" name="lstIsPeriodProRata" runat="server">
							<OPTION value="Y" selected>Charge</OPTION>
							<OPTION value="N">Don't Charge</OPTION>
						</SELECT>prorata for&nbsp; first year on
						<SELECT id="lstProRataPeriod" name="lstProRataPeriod" runat="server">
							<OPTION value="1" selected>Monthly</OPTION>
							<OPTION value="2">Bi Monthly</OPTION>
							<OPTION value="3">Quarterly</OPTION>
							<OPTION value="6">Half Yearly</OPTION>
							<OPTION value="12">Yearly</OPTION>
						</SELECT>basis</TD>
				</TR>
				<TR>
					<TD>Period is</TD>
					<TD><SELECT id="lstProRataAcDateFixed" onchange="lstProRataAcDateFixed_onchange(this.value)"
							name="lstProRataAcDateFixed" runat="server">
							<OPTION value="F" selected>Fixed</OPTION>
							<OPTION value="A">From A/C open date</OPTION>
						</SELECT></TD>
					<TD>From Date&nbsp;&nbsp;&nbsp; <INPUT class="inputtext" id="txtPeriodProRataDate" onkeydown="date_onkeydown();" style="WIDTH: 80px; HEIGHT: 20px"
							type="text" maxLength="10" value="dd/mm/yyyy" name="txtPeriodProRataDate" runat="server"></TD>
				</TR>
				<TR>
					<TD>Charge at</TD>
					<TD><SELECT id="lstBillUpFrontEnd" name="lstBillUpFrontEnd" runat="server">
							<OPTION value="U" selected>Start</OPTION>
							<OPTION value="E">End</OPTION>
						</SELECT>of period
					</TD>
					<TD></TD>
				</TR>
				<TR>
					<TD colSpan="3"><INPUT id="chkFreeAMC" onclick="EnableDisable();" tabIndex="16" type="checkbox" CHECKED name="chkFreeAMC" runat="server"><B>Free Maintenance Period</B></TD>
				</TR>
				<TR>
					<TD colSpan="3">No. of Months for which AMC to be waited off <INPUT id="txtNoOfMonths" style="WIDTH: 48px; HEIGHT: 22px" type="text" maxLength="4" size="2"
							name="txtNoOfMonths" runat="server"></TD>
				</TR>
				<TR>
					<TD colSpan="2">Free Period Applicable From</TD>
					<TD></TD>
				</TR>
				<TR>
					<TD colSpan="3"><INPUT id="optAcctOpeingDate" type="radio" CHECKED value="optAcctOpeingDate" name="RadioGroup"
							runat="server">Account Opening Date <INPUT id="optSchemeApplyDate" type="radio" value="optSchemeApplyDate" name="RadioGroup"
							runat="server">Scheme Apply Date</TD>
				</TR>
				<TR>
					<TD></TD>
					<TD></TD>
					<TD><INPUT class="inputButton" id="cmdOK" onclick="return save();" type="button" value="   OK    "
							name="cmdOK">&nbsp;<INPUT class="inputButton" onclick="window_cancel();window.close()" type="button" value=" Cancel  "></TD>
				</TR>
				<TR>
					<TD></TD>
					<TD></TD>
					<!--<TD>
						<input type="button" value="   OK    " class="inputButton" onclick="window_onunload()">&nbsp;
						<input type="button" value=" Cancel  " class="inputButton" onclick="window_cancel();window.close()"></TD>--></TR>
			</TABLE>
		</form>
	</body>
</HTML>
