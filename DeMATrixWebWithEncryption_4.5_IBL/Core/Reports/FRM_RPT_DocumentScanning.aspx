<%@ Page language="c#" Codebehind="FRM_RPT_DocumentScanning.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CORE.Reports.FRM_RPT_DocumentScanning" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>FRM_RPT_DocumentScanning</title>
		<LINK href="../css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<SCRIPT language="Javascript" src="scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../../core/scripts/maskcontrols.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../../nsdl/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript">
		
		function cmdClearOnclick()
		{
			document.all("txtInwardFromDate").value  ="dd/mm/yyyy";
			document.all("txtInwardToDate").value  ="dd/mm/yyyy";
			document.all("txtScanningFromDate").value  ="dd/mm/yyyy";
			document.all("txtScanningToDate").value  ="dd/mm/yyyy";
			document.all("txtFromClientId").value  ="";
			document.all("txtToClientId").value  ="";
			document.all("txtScannedBy").value  ="";
			document.all("txtRejectedBy").value  ="";
			document.all("txtAuthBy").value  ="";
			document.all("lstScanningStatus").selectedIndex=0;
			document.all("lstDocumentType").selectedIndex=0;
			document.all("lstDPType").selectedIndex=0;
		}
		
		

		function configOnclick() 
		{
			var oArg = new Object();
			var oArgType= new Object();	
			oArgType.ExportType=document.all("ExportType").value;
			var oReturnValue= window.showModalDialog("RPT_ExportType.aspx",oArgType,"dialogWidth:400px;dialogHeight:300px");
			document.all("ExportType").value= oReturnValue.ExportType;
			document.all("DisplayType").value= oReturnValue.Download;
		}	
		
		function addhandlers(f)
		{
			for(var i = 0; i < f.length; i++)
			{
				var e = f[i];      
				if (e.name == "txtInwardFromDate" || e.name == "txtInwardToDate" || e.name == "txtScanningFromDate" 
				|| e.name == "txtScanningToDate") 
				{   
					e.onkeydown = new Function("date_onkeydown();");
				}
				if (e.name == "txtFromClientId" || e.name == "txtToClientId")
				{        
					e.onkeypress = new Function ("eventHandler('NUMBER')") ;
				}
				if (e.name == "txtScannedBy" || e.name == "txtAuthBy" || e.name == "txtRejectedBy")
				{        
					e.onkeypress = new Function ("eventHandler('STRING')") ;
				}
				
			}
			return true;
			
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
		
		
		if((document.all("txtFromClientId").value == "") && (document.all("txtToClientId").value != ""))
		{
			sError = sError + "Enter valid Client ID range.\n";
		}
		if((document.all("txtFromClientId").value != "") && (document.all("txtToClientId").value != ""))
		{
		  /*if((document.all("txtFromClientId").value.length < 8) || (document.all("txtToClientId").value.length < 8))
		   {
				sError = sError + "Enter 8 digits Client ID\n";
		   }*/
		   if(document.all("txtFromClientId").value > document.all("txtToClientId").value)
		   {
				sError = sError + "From Client ID should be less than To Client ID.\n";
		   }
		 }
		if((document.all("txtInwardFromDate").value !="dd/mm/yyyy") && (document.all("txtInwardToDate").value !="dd/mm/yyyy"))
		{
			var retValCompare = compareDates(document.all("txtInwardFromDate").value,document.all("txtInwardToDate").value);
			if(!retValCompare)
			{
				sError = sError + "Inward From Date is greater than To Date.\n";
			}
		}
		
		if ((document.all("txtInwardFromDate").value =="dd/mm/yyyy") && (document.all("txtInwardToDate").value !="dd/mm/yyyy"))
		{
			sError = sError +"Enter valid Inward Date range.\n";
		}
		if ((document.all("txtInwardFromDate").value !="dd/mm/yyyy") && (document.all("txtInwardToDate").value =="dd/mm/yyyy"))
		{
			sError = sError +"Enter valid Inward Date range.\n";
		}
		
		if((document.all("txtScanningFromDate").value !="dd/mm/yyyy") && (document.all("txtScanningToDate").value !="dd/mm/yyyy"))
		{
			var retValCompare = compareDates(document.all("txtScanningFromDate").value,document.all("txtScanningToDate").value);
			if(!retValCompare)
			{
				sError = sError + "Inward From Date is greater than To Date.\n";
			}
		}
		if ((document.all("txtScanningFromDate").value =="dd/mm/yyyy") && (document.all("txtScanningToDate").value !="dd/mm/yyyy"))
		{
			sError = sError +"Enter valid Scanning Date range.\n";
		}
		if ((document.all("txtScanningFromDate").value !="dd/mm/yyyy") && (document.all("txtScanningToDate").value =="dd/mm/yyyy"))
		{
			sError = sError +"Enter valid Scanning Date range.\n";
		}
		
		if(sError != "")
		{
			alert(sError);
			return false;
		}
			//Get_DP_Details();
			var ExpType="";
			ExpType=document.all("ExportType").value;
			var xml1="";
			
			var FClientID="";
			var TClientID="";
			var FClientIDDesc="";
			var TClientIDDesc="";
			
			var DocType="";
			var DocTypeDesc="";
			var sStatus="";
			var StatusDesc="";
			
			var InwardFDate="";
			var InwardFDateDesc="";
			var InwardTDateDesc="";
			var InwardTDate="";
			
			var ScanningFDate="";
			var ScanningFDateDesc="";
			var ScanningTDateDesc="";
			var ScanningTDate="";
			
			var ScannedBy="";
			var AuthBy="";
			var RejectedBy="";
			
			var sDPType="";
			
			Display=document.all("DisplayType").value;
			
			
			if(document.all("txtFromClientId").value!="")
			{
				FClientID= document.all("txtFromClientId").value;
				FClientIDDesc = document.all("txtFromClientId").value;
			}
			else
			{
				FClientID="NULL";
				FClientIDDesc ="ALL";
			}

			if(document.all("txtToClientId").value!="")
			{
				TClientID= document.all("txtToClientId").value;
				TClientIDDesc = document.all("txtToClientId").value;
			}
			else
			{
				TClientID="NULL";
				TClientIDDesc ="ALL";
			}
			
			DocType=document.all("lstDocumentType").value;
			
			
			if(DocType == "0")
			{
				DocType="NULL";
				DocTypeDesc="ALL";
			}
			if(DocType == "1")
				DocTypeDesc="Account Opening";
			if(DocType == "2")
				DocTypeDesc="Account Modification";
			if(DocType == "3")
				DocTypeDesc ="Account Closure";	
			
				
			sStatus=document.all("lstScanningStatus").value;
			if(sStatus == "ALL")
			{
				sStatus="NULL";
				StatusDesc="ALL";
			}
			if(sStatus == "1001")
				StatusDesc="Captured";
			if(sStatus == "1002")
				StatusDesc="Authorized";
			if(sStatus == "1003")
				StatusDesc="Rejected";
			if(sStatus == "1004")
				StatusDesc="Not Scanned";
			
			if(document.all("txtInwardFromDate").value =="dd/mm/yyyy")
			{
				InwardFDate="NULL";
				InwardFDateDesc="ALL";
			}
			else
			{
				InwardFDate=document.all("txtInwardFromDate").value;
				InwardFDateDesc=document.all("txtInwardFromDate").value;
			}
			if(document.all("txtInwardToDate").value =="dd/mm/yyyy")
			{
				InwardTDate="NULL";
				InwardTDateDesc="ALL";
			}
			else
			{
				InwardTDate=document.all("txtInwardToDate").value;
				InwardTDateDesc =document.all("txtInwardToDate").value;
			}
			
			if(document.all("txtScanningFromDate").value =="dd/mm/yyyy")
			{
				ScanningFDate="NULL";
				ScanningFDateDesc="ALL";
			}
			else
			{
				ScanningFDate=document.all("txtScanningFromDate").value;
				ScanningFDateDesc=document.all("txtScanningFromDate").value;
			}
			if(document.all("txtScanningToDate").value =="dd/mm/yyyy")
			{
				ScanningTDate="NULL";
				ScanningTDateDesc="ALL";
			}
			else
			{
				ScanningTDate=document.all("txtScanningToDate").value;
				ScanningTDateDesc =document.all("txtScanningToDate").value;
			}
			
			if(document.all("txtScannedBy").value!="")
			{
				ScannedBy=document.all("txtScannedBy").value;
			}
			else
			{
				ScannedBy="NULL";
			}
				
				
		   if(document.all("txtAuthBy").value!="")
			{
				AuthBy=document.all("txtAuthBy").value;
			}
			else
			{
				AuthBy="NULL";
			}
			
			if(document.all("txtRejectedBy").value!="")
			{
				RejectedBy=document.all("txtRejectedBy").value;
			}
			else
			{
				RejectedBy="NULL";
			}
		
			sDPType=document.all("lstDPType").value;
			
			xml1 += "<REQUEST>";
			xml1 += "<REPORT REPORTNAME=\"XYZ\" EXPORTTYPE=\"";
			if(ExpType=="EXCEL")
			{
				ExpType="EXCELRECORD";
			}
			xml1 +=ExpType;
			xml1 +="\" RPTNAME=\"RPT_DocumentScanning.rpt\">";
			xml1 += "<PARAMETERS>";
			xml1 += "<PARAM NAME=\"@DPType\" VALUE=\"" + sDPType + "\" TYPE=\"STRING\" SIZE=\"4\" />";
			xml1 += "<PARAM NAME=\"@ScanStatus\" VALUE=\"" + sStatus + "\" TYPE=\"INT\" SIZE=\"4\" />";
		    xml1 += "<PARAM NAME=\"@DocType\" VALUE=\"" + DocType + "\" TYPE=\"INT\" SIZE=\"4\" />";
		    xml1 += "<PARAM NAME=\"@ClientIdFrom\" VALUE=\"" + FClientID + "\" TYPE=\"STRING\" SIZE=\"16\" />";
		    xml1 += "<PARAM NAME=\"@ClientIdTo\" VALUE=\"" + TClientID + "\" TYPE=\"STRING\" SIZE=\"16\" />";
			xml1 += "<PARAM NAME=\"@InwardDateAtHoFrom\" VALUE=\"" + InwardFDate + "\" TYPE=\"DATETIME\" SIZE=\"8\" />";
			xml1 += "<PARAM NAME=\"@InwardDateAtHoTo\" VALUE=\"" + InwardTDate + "\" TYPE=\"DATETIME\" SIZE=\"8\" />";
			xml1 += "<PARAM NAME=\"@ScanningDateFrom\" VALUE=\"" + ScanningFDate + "\" TYPE=\"DATETIME\" SIZE=\"8\" />";
			xml1 += "<PARAM NAME=\"@ScanningDateTo\" VALUE=\"" + ScanningTDate + "\" TYPE=\"DATETIME\" SIZE=\"8\" />";
			xml1 += "<PARAM NAME=\"@ScannedBy\" VALUE=\"" + ScannedBy + "\" TYPE=\"STRING\" SIZE=\"6\" />";
			xml1 += "<PARAM NAME=\"@AuthorizedBy\" VALUE=\"" + AuthBy + "\" TYPE=\"STRING\" SIZE=\"6\" />";
			xml1 += "<PARAM NAME=\"@RejectedBy\" VALUE=\"" + RejectedBy + "\" TYPE=\"STRING\" SIZE=\"6\" />";
		    xml1 += "</PARAMETERS>";
			xml1 += "<FORMULAFIELDS>";
			
			
			/*xml1 += "<FRMFLD NAME=\"a0\" VALUE=\""+address0+"\" />";
			xml1 += "<FRMFLD NAME=\"a1\" VALUE=\""+address1+"\" />";
			xml1 += "<FRMFLD NAME=\"a2\" VALUE=\""+address2+"\" />";
			xml1 += "<FRMFLD NAME=\"a3\" VALUE=\""+address3+"\" />";*/
			xml1 += "<FRMFLD NAME=\"sDocType\" VALUE=\""+DocTypeDesc+"\" />";
			xml1 += "<FRMFLD NAME=\"sStatus\" VALUE=\""+StatusDesc+"\" />";
			xml1 += "<FRMFLD NAME=\"sFClientID\" VALUE=\""+FClientIDDesc+"\" />";
			xml1 += "<FRMFLD NAME=\"sTClientID\" VALUE=\""+TClientIDDesc+"\" />";
			xml1 += "<FRMFLD NAME=\"InwardDateFrom\" VALUE=\""+InwardFDateDesc+"\" />";
			xml1 += "<FRMFLD NAME=\"InwardDateTo\" VALUE=\""+InwardTDateDesc+"\" />";
			
			xml1 += "<FRMFLD NAME=\"ScanningDateFrom\" VALUE=\""+ScanningFDateDesc+"\" />";
			xml1 += "<FRMFLD NAME=\"ScanningDateTo\" VALUE=\""+ScanningTDateDesc+"\" />";
			xml1 += "<FRMFLD NAME=\"DPType\" VALUE=\""+sDPType+"\" />";
			
			xml1 += "</FORMULAFIELDS>";
		    xml1 += "<DISPLAYSETTING TYPE=\""+Display+"\" />";
			xml1 += "</REPORT>";
			xml1 += "</REQUEST>";
			//alert(xml1);
			document.all("Rptxml").value = escape(xml1);
			return true	;
	}
	
   
		</SCRIPT>
	</HEAD>
	<body language="javascript" onload="addhandlers(document.all);">
		<DIV style="Z-INDEX: 1; LEFT: 50px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 5px">
			<form id="FRM_RPT_DocumentScanning" method="post" runat="server">
				<TR>
					<TD style="HEIGHT: 20px" colSpan="3"><asp:label id="lblTitle" runat="server" Width="264px" CssClass="pagetitle"> Document Scanning Report</asp:label></TD>
				</TR>
				<TR>
					<TD style="HEIGHT: 20px" colSpan="3"><asp:label id="lblMessage" runat="server" Width="384px" CssClass="LabelError"></asp:label><INPUT id="hdnSessionUserId" style="WIDTH: 16px; HEIGHT: 20px" type="hidden" size="1" name="Hidden1"
							runat="server"></TD>
				</TR>
				<TABLE style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; BORDER-BOTTOM: 1px solid; HEIGHT: 136px"
					width="70%">
					<TR>
						<TD style="WIDTH: 115px">DP Type</TD>
						<TD style="WIDTH: 153px" width="153" colSpan="3"><SELECT id="lstDPType" style="WIDTH: 149px" tabIndex="1" name="lstDPType" runat="server">
								<OPTION value="NSDL" selected>NSDL</OPTION>
								<OPTION value="CDSL">CDSL</OPTION>
							</SELECT></TD>
					</TR>
					<TR>
						<TD style="WIDTH: 115px">Document Type</TD>
						<TD style="WIDTH: 153px" width="153"><asp:dropdownlist id=lstDocumentType tabIndex=2 runat="server" Width="149px" DataValueField="TYPE_CODE" DataTextField="DESCRIPTION" DataSource="<%# oDVDocType %>" Height="20px"></asp:dropdownlist></TD>
						<TD style="WIDTH: 112px" width="112">Scanning Status</TD>
						<TD><SELECT id="lstScanningStatus" style="WIDTH: 144px" tabIndex="3" name="lstScanningStatus"
								runat="server">
								<OPTION value="ALL" selected>ALL</OPTION>
								<OPTION value="1001">Captured</OPTION>
								<OPTION value="1002">Authorized</OPTION>
								<OPTION value="1003">Rejected</OPTION>
								<OPTION value="1004">Not Scanned</OPTION>
							</SELECT></TD>
					</TR>
					<TR>
						<TD style="WIDTH: 115px">Client ID From</TD>
						<TD style="WIDTH: 153px" width="153" colSpan="1" rowSpan="1"><INPUT class="inputText" id="txtFromClientId" style="WIDTH: 144px; HEIGHT: 20px" tabIndex="4"
								type="text" maxLength="16" onchange="CopyTo(this.value,'txtToClientId')" size="18" name="txtFromClientId" runat="server">&nbsp;&nbsp;</TD>
						<td style="WIDTH: 112px" width="112">To</td>
						<td><INPUT class="inputText" id="txtToClientId" style="WIDTH: 144px; HEIGHT: 20px" tabIndex="5"
								type="text" maxLength="16" size="18" name="txtToClientId" runat="server"></td>
					</TR>
					<TR>
						<TD style="WIDTH: 115px; HEIGHT: 21px">Inward Date at HO</TD>
						<TD style="WIDTH: 153px; HEIGHT: 21px"><INPUT class="inputtext" id="txtInwardFromDate" style="WIDTH: 78px; HEIGHT: 20px" tabIndex="6"
								type="text" maxLength="10" value="dd/mm/yyyy" name="txtInwardFromDate" runat="server"></TD>
						<TD style="WIDTH: 112px">To</TD>
						<TD style="HEIGHT: 21px"><INPUT class="inputtext" id="txtInwardToDate" style="WIDTH: 78px; HEIGHT: 20px" tabIndex="7"
								type="text" maxLength="10" value="dd/mm/yyyy" name="txtInwardToDate" runat="server"></TD>
					</TR>
					<TR>
						<TD style="WIDTH: 115px; HEIGHT: 21px">Scanning Date</TD>
						<TD style="WIDTH: 153px; HEIGHT: 21px"><INPUT class="inputtext" id="txtScanningFromDate" style="WIDTH: 78px; HEIGHT: 20px" tabIndex="8"
								type="text" maxLength="10" value="dd/mm/yyyy" name="txtScanningFromDate" runat="server"></TD>
						<TD style="WIDTH: 112px">To</TD>
						<TD style="HEIGHT: 21px"><INPUT class="inputtext" id="txtScanningToDate" style="WIDTH: 78px; HEIGHT: 20px" tabIndex="9"
								type="text" maxLength="10" value="dd/mm/yyyy" name="txtScanningToDate" runat="server"></TD>
					</TR>
					<TR>
						<TD style="WIDTH: 115px; HEIGHT: 21px">Scanned By</TD>
						<TD style="WIDTH: 153px; HEIGHT: 21px"><INPUT class="inputText" id="txtScannedBy" style="WIDTH: 96px; HEIGHT: 20px" tabIndex="10"
								type="text" maxLength="10" size="10" name="txtScannedBy" runat="server"></TD>
						<TD style="WIDTH: 112px">Authorized By</TD>
						<TD style="HEIGHT: 21px"><INPUT class="inputText" id="txtAuthBy" style="WIDTH: 96px; HEIGHT: 20px" tabIndex="11"
								type="text" maxLength="10" size="10" name="txtAuthBy" runat="server"></TD>
					</TR>
					<TR>
						<TD style="WIDTH: 115px; HEIGHT: 21px">Rejected By</TD>
						<TD style="WIDTH: 153px; HEIGHT: 21px"><INPUT class="inputText" id="txtRejectedBy" style="WIDTH: 96px; HEIGHT: 20px" tabIndex="12"
								type="text" maxLength="10" size="10" name="txtRejectedBy" runat="server"></TD>
						<TD style="WIDTH: 112px"></TD>
						<TD style="HEIGHT: 21px"></TD>
					</TR>
					<TR>
						<TD align="right" colSpan="4">&nbsp;&nbsp; <INPUT class="InputButton" id="cmdView" style="WIDTH: 88px; HEIGHT: 20px" accessKey="v"
								onclick="return cmdView_onClick();" tabIndex="13" type="submit" value="View Report" name="cmdView" runat="server">&nbsp;<INPUT class="inputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="C"
								onclick="cmdClearOnclick()" tabIndex="14" type="button" value="Clear" name="cmdClear"></TD>
					</TR>
					<TR>
						<TD align="right" colSpan="4"><INPUT id="RptXml" style="WIDTH: 32px; HEIGHT: 19px" type="hidden" size="1" name="RptXml"
								runat="server"><INPUT id="hdnLinesPerPage" style="WIDTH: 29px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="75" name="hdnLinesPerPage" runat="server"><INPUT id="hdnPrintedStny" style="WIDTH: 24px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="N" name="hdnPrintedStny" runat="server"> <INPUT id="hdnCharsPerRow" style="WIDTH: 27px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="80" name="hdnCharsPerRow" runat="server"> <INPUT id="hdnTopMargin" style="WIDTH: 25px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnTopMargin" runat="server"><INPUT id="ExportType" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="PDF" name="ExportType" runat="server"> <INPUT id="hdnBottomMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnBottomMargin" runat="server"><INPUT id="hdnRightMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnRightMargin" runat="server"><INPUT id="hdnFormFeed" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="Y" name="hdnFormFeed" runat="server"><INPUT id="DisplayType" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="VIEW" name="DisplayType" runat="server"><INPUT id="hdnLeftMargin" style="WIDTH: 21px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnLeftMargin" runat="server"></TD>
					</TR>
				</TABLE>
			</form>
		</DIV>
	</body>
</HTML>
