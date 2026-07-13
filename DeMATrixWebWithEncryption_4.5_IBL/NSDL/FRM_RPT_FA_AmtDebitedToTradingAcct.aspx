<%@ Page language="c#" Codebehind="FRM_RPT_FA_AmtDebitedToTradingAcct.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.FRM_RPT_FA_AmtDebitedToTradingAcct" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>FRM_RPT_FA_AmtDebitedToTradingAcct</title>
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
		
		function configOnclick() 
  		{
  			var oArg = new Object();
			var oArgType= new Object();	
			oArgType.ExportType=document.all("ExportType").value;
			var oReturnValue= window.showModalDialog("RPT_ExportType.aspx",oArgType,"dialogWidth:400px;dialogHeight:300px");
			document.all("ExportType").value= oReturnValue.ExportType;
			document.all("DisplayType").value= oReturnValue.Download;
			//alert(document.all("ExportType").value);
		}
		function cmdBranchSearch_onClick()
		{
			var oArg = null;
			var retVal = window.showModalDialog("FrameBranchHelpList.htm",oArg);			
			if (retVal != null)
			{				
				document.all("txtBranch").value =retVal.BranchCode;
			}
		}
		
		
		function ClearFilter()
		{
			document.all("txtFromClientId").value="";
			document.all("txtToClientId").value="";
			document.all("txtBranch").value="";
			document.all("txtClientName").value="";
			document.all("txtTradingAcctName").value="";
			document.all("txtTradingId").value="";
			document.all("txtFromDate").value="dd/mm/yyyy";
			document.all("txtToDate").value="dd/mm/yyyy";
		}
		function addhandlers(f)
		{
		
			for(var i = 0; i < f.length; i++){
			var e = f[i]; 
			// Dates      
            if (e.name == "txtFromDate" || e.name == "txtToDate") 
			{        
				//old event e.onkeypress = new Function ("eventHandler('DATE')") ;		
				e.onkeydown = new Function("date_onkeydown();");								
			}        
 			else if (e.name == "txtFromClientId" || e.name == "txtToClientId" || e.name == "txtBranch")
			{        
				e.onkeypress = new Function ("eventHandler('NUMBER')") ;
			}  
			else if (e.name == "txtClientName" || e.name == "txtTradingAcctName")
			{        
				e.onkeypress = new Function ("eventHandler('STRING')") ;
			}      
		} 
			var sTradingIdLen = getKeyValueSetting('TRADING_ID_LENGTH','NSDL') ;
			document.all("txtTradingId").maxLength=sTradingIdLen; 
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
		document.all("txtFromClientId").value=retVal.ClientId;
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
		document.all("txtToClientId").value=retVal.ClientId;
	}
	
	function cmdView_onClick()
	{
		var sError = "";
		if((document.all("txtFromClientId").value != "") && (document.all("txtToClientId").value != ""))
		{
		   if((document.all("txtFromClientId").value.length < 8) || (document.all("txtToClientId").value.length < 8))
		   {
				sError = sError + "Enter 8 digits Client ID\n";
				document.all("txtFromClientId").focus();
		   }
		   else if(document.all("txtFromClientId").value > document.all("txtToClientId").value)
		   {
				sError = sError + "From client Id should be less than To client id.\n";
				document.all("txtFromClientId").focus();
		   }
		}
		if((document.all("txtFromDate").value != "dd/mm/yyyy") && (document.all("txtToDate").value != "dd/mm/yyyy"))
		{
			var retValCompare = compareDates(document.all("txtFromDate").value,document.all("txtToDate").value);
			if(!retValCompare)
			{
				sError = sError + "From date should be less than To date.\n";
			}					
		}
		if((document.all("txtFromDate").value == "dd/mm/yyyy") || (document.all("txtToDate").value == "dd/mm/yyyy"))
		{
			sError = sError + "Enter Valid Date range.\n";
		}
		if((document.all("txtFromDate").value == "dd/mm/yyyy") && (document.all("txtToDate").value != "dd/mm/yyyy"))
		{
			sError = sError + "Enter Valid Date range.\n";
		}
				
		if((document.all("txtFromClientId").value != "") && (document.all("txtToClientId").value == ""))
		{
			sError = sError + "Enter Valid Client range.\n";
		}
		if((document.all("txtFromClientId").value == "") && (document.all("txtToClientId").value != ""))
		{
			sError = sError + "Enter Valid Client range.\n";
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
			var BranchCode="";
			var FClientId="";
			var TClientId="";
			var ClientName="";
			var TradingCode="";
			var TradingAcName="";
			var FDate="NULL";
			var TDate="NULL";
			var FClientDesc="";
			var TClientDesc="";
			var BranchDesc="";
			var FromDateDesc="NULL";
			var ToDateDesc="NULL";
			Display=document.all("DisplayType").value;
			
			if(document.all("txtBranch").value!="")
			{
				BranchCode=document.all("txtBranch").value;
				BranchDesc=document.all("txtBranch").value;
			}
			else
			{	
				BranchCode = "ALL";
				BranchDesc = "ALL";
			}
				
			if(document.all("txtFromClientId").value!="")
			{
				FClientId= document.all("txtFromClientId").value;
				FClientDesc=document.all("txtFromClientId").value;
			}
			else
			{
				FClientId="NULL";
				FClientDesc="ALL";
			}
			if(document.all("txtToClientId").value!="")
			{
				TClientId= document.all("txtToClientId").value;
				TClientDesc=document.all("txtToClientId").value;
			}
			else
			{
				TClientId="NULL";
				TClientDesc="ALL";
			}
			if(document.all("txtFromDate").value!="dd/mm/yyyy")
			{
				FDate=document.all("TxtfromDate").value;
				FromDateDesc=document.all("TxtfromDate").value;
			}
			else
			{
				FDate = "NULL";
				FromDateDesc="ALL";
			}
			
			if(document.all("TxtToDate").value!="dd/mm/yyyy")
			{
				TDate= document.all("TxtToDate").value;
				ToDateDesc= document.all("TxtToDate").value;
			}
			else
			{
				TDate = "NULL";
				ToDateDesc="ALL";
			}
			
			xml1 += "<REQUEST>";
			xml1 += "<REPORT REPORTNAME=\"XYZ\" EXPORTTYPE=\"";
			if(ExpType=="EXCEL")
			{
				ExpType="EXCELRECORD";
			}
			xml1 +=ExpType;
			xml1 +="\" RPTNAME=\"RPT_FA_AmountDebitedToTrading.rpt\">";
			xml1 += "<PARAMETERS>";
		    xml1 += "<PARAM NAME=\"@BranchCode\" VALUE=\"" + BranchCode + "\" TYPE=\"STRING\" SIZE=\"6\" />";
			xml1 += "<PARAM NAME=\"@FromClientId\" VALUE=\"" + FClientId + "\" TYPE=\"INT\" SIZE=\"50\" />";
			xml1 += "<PARAM NAME=\"@ToClientId\" VALUE=\"" + TClientId + "\" TYPE=\"INT\" SIZE=\"50\" />";
			xml1 += "<PARAM NAME=\"@ClientName\" VALUE=\"" + ClientName + "\" TYPE=\"STRING\" SIZE=\"135\" />";
			xml1 += "<PARAM NAME=\"@TradingCode\" VALUE=\"" + TradingCode + "\" TYPE=\"STRING\" SIZE=\"10\" />";
			xml1 += "<PARAM NAME=\"@TradingAcName\" VALUE=\"" + TradingAcName + "\" TYPE=\"STRING\" SIZE=\"50\" />";
			xml1 += "<PARAM NAME=\"@FromDate\" VALUE=\"" + FDate + "\" TYPE=\"DATETIME\" SIZE=\"50\" />";
			xml1 += "<PARAM NAME=\"@ToDate\" VALUE=\"" + TDate + "\" TYPE=\"DATETIME\" SIZE=\"50\" />";
			xml1 += "</PARAMETERS>";
			xml1 += "<FORMULAFIELDS>";
			xml1 += "<FRMFLD NAME=\"a0\" VALUE=\""+address0+"\" />";
			xml1 += "<FRMFLD NAME=\"a1\" VALUE=\""+address1+"\" />";
			xml1 += "<FRMFLD NAME=\"a2\" VALUE=\""+address2+"\" />";
			xml1 += "<FRMFLD NAME=\"a3\" VALUE=\""+address3+"\" />";
			xml1 += "<FRMFLD NAME=\"sFClientId\" VALUE=\""+FClientDesc+"\" />";
			xml1 += "<FRMFLD NAME=\"sTClientId\" VALUE=\""+TClientDesc+"\" />";
			xml1 += "<FRMFLD NAME=\"sBranch\" VALUE=\""+BranchDesc+"\" />";
			xml1 += "<FRMFLD NAME=\"FDate\" VALUE=\""+FromDateDesc+"\" />";
			xml1 += "<FRMFLD NAME=\"TDate\" VALUE=\""+ToDateDesc+"\" />";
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
	<body language="javascript" onload="InitializeMenuArea();addhandlers(document.all);">
		<DIV style="LEFT: 50px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 5px">
			<form id="FRM_RPT_FA_AmtDebitedToTradingAcct" method="post" runat="server">
				<TABLE width="100%">
					<TR>
						<TD><asp:label id="lblTitle" runat="server" CssClass="pagetitle" Width="560px" BackColor="Transparent"> Report on amounts debited to trading account</asp:label></TD>
					</TR>
					<TR>
						<TD><asp:label id="lblMessage" runat="server" CssClass="LabelError" Width="131px"></asp:label></TD>
					</TR>
				</TABLE>
				<TABLE id="Table1" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; WIDTH: 685px; BORDER-BOTTOM: 1px solid; HEIGHT: 112px"
					cellSpacing="0" cellPadding="1" width="685" border="0">
					<TR>
						<TD style="WIDTH: 88px">Client ID From</TD>
						<TD style="WIDTH: 308px"><INPUT class="inputText" id="txtFromClientId" style="WIDTH: 87px; HEIGHT: 20px" tabIndex="1"
								type="text" maxLength="8" onchange="CopyTo(this.value,'txtToClientId')" size="9" name="txtFromClientId"
								runat="server">&nbsp;<BUTTON class="InputButton" id="cmdClientIDFrom" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdClientIDFrom_Onclick();"
								tabIndex="2" name="cmdClientIDFrom" type="button" runat="server" value="...">...</BUTTON>&nbsp;&nbsp;To&nbsp;
							<INPUT class="inputText" id="txtToClientId" style="WIDTH: 85px; HEIGHT: 20px" tabIndex="3"
								type="text" maxLength="8" size="8" name="txtToClientId" runat="server">&nbsp;<BUTTON class="InputButton" id="cmdClientIDTo" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdClientIDTo_Onclick();"
								tabIndex="4" name="cmd" type="button" runat="server" value="...">...</BUTTON></TD>
						<TD style="WIDTH: 68px">Branch</TD>
						<TD><INPUT class="inputText" id="txtBranch" style="WIDTH: 88px; HEIGHT: 20px" tabIndex="5"
								type="text" maxLength="6" size="9" name="txtBranch" runat="server">&nbsp;<INPUT class="inputbutton" id="cmdSearchBranchCode" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdBranchSearch_onClick();"
								tabIndex="6" type="button" value="..." name="cmdSearchBranchCode">&nbsp;&nbsp;&nbsp;
						</TD>
					</TR>
					<TR>
						<TD>Client Name</TD>
						<TD><INPUT class="inputText" id="txtClientName" style="WIDTH: 208px; HEIGHT: 20px" tabIndex="7"
								type="text" maxLength="55" size="29" name="txtClientName" runat="server"></TD>
						<TD style="WIDTH: 68px">Trading &nbsp;ID</TD>
						<TD><INPUT class="inputText" id="txtTradingId" style="WIDTH: 88px; HEIGHT: 20px" tabIndex="8"
								type="text" maxLength="10" size="9" name="txtTradingId" runat="server"></TD>
					</TR>
					<TR>
						<TD>Date From</TD>
						<TD><INPUT class="InputText" id="txtFromDate" style="HEIGHT: 20px" tabIndex="9" type="text"
								maxLength="10" size="12" value="dd/mm/yyyy" name="txtFromDate" runat="server">&nbsp;<FONT color="#ff6666">*&nbsp;&nbsp;&nbsp;&nbsp;</FONT>
							To&nbsp; <INPUT class="InputText" id="txtToDate" style="WIDTH: 85px; HEIGHT: 20px" tabIndex="10"
								type="text" maxLength="10" size="12" value="dd/mm/yyyy" name="txtToDate" runat="server">&nbsp;<FONT color="#ff6666">*</FONT></TD>
						<TD style="WIDTH: 68px">Trading&nbsp;Account Name</TD>
						<TD><INPUT class="inputText" id="txtTradingAcctName" style="WIDTH: 184px; HEIGHT: 20px" tabIndex="11"
								type="text" maxLength="55" size="25" name="txtTradingAcctName" runat="server"></TD>
					</TR>
					<TR>
						<TD align="right" colSpan="4"><INPUT id="hdnReportName" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" name="hdnBottomMargin" runat="server"><INPUT id="RptXml" style="WIDTH: 32px; HEIGHT: 19px" type="hidden" size="1" name="RptXml"
								runat="server"><INPUT id="ExportType" style="WIDTH: 19px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="PDF" name="ExportType" runat="server"><INPUT id="hdnLeftMargin" style="WIDTH: 14px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnLeftMargin" runat="server"><INPUT id="hdnLinesPerPage" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="75" name="hdnLinesPerPage" runat="server"><INPUT id="hdnPrintedStny" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="N" name="hdnPrintedStny" runat="server"><INPUT id="hdnCharsPerRow" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="90" name="hdnCharsPerRow" runat="server"><INPUT id="hdnTopMargin" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="2" name="hdnTopMargin" runat="server"><INPUT id="hdnBottomMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnBottomMargin" runat="server"><INPUT id="hdnRightMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnRightMargin" runat="server"><INPUT id="hdnFormFeed" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="Y" name="hdnFormFeed" runat="server"><INPUT id="DisplayType" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="Y" name="DisplayType" runat="server"> <INPUT class="InputButton" id="cmdView" style="WIDTH: 88px; HEIGHT: 20px" onclick="return cmdView_onClick();"
								tabIndex="12" type="submit" value="View Report" name="cmdView" runat="server">&nbsp;<INPUT class="InputButton" id="cmdConfig" style="WIDTH: 80px; HEIGHT: 20px" onclick="configOnclick();"
								tabIndex="13" type="button" value="Config" name="cmdConfig">&nbsp;<INPUT class="inputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="C"
								onclick="ClearFilter()" tabIndex="14" type="button" value="Clear" name="cmdClear">
						</TD>
					</TR>
					<TR>
						<TD align="right" colSpan="4">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
						</TD>
					</TR>
				</TABLE>
			</form>
		</DIV>
	</body>
</HTML>
