<%@ Page language="c#" Codebehind="FRM_RPT_Bill_NSDLWaiver.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.FRM_RPT_Bill_NSDLWaiver" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>FRM_RPT_Bill_NSDLWaiver</title>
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
		}
		
		function ClearFilter()
		{
			document.all("txtFromClientId").value="";
			document.all("txtToClientId").value="";
			document.all("txtFromDate").value="dd/mm/yyyy";
			document.all("txtToDate").value="dd/mm/yyyy";
			document.all("lstWaiverType").selectedIndex=0;
			document.all("lstInstType").selectedIndex=0;
		
		}
		function addhandlers(f)
		{
			for(var i = 0; i < f.length; i++)
			{
				var e = f[i]; 
 				if (e.name == "txtFromClientId" || e.name == "txtToClientId")
				{        
					e.onkeypress = new Function ("eventHandler('NUMBER')") ;
				} 
				else  if (e.name == "txtFromDate" || e.name == "txtToDate")
				{        
					e.onkeydown = new Function("date_onkeydown();");								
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
		
		if((document.all("txtFromClientId").value != "") && (document.all("txtToClientId").value == ""))
		{
			sError = sError + "Enter valid Client ID range.\n";
		}
		if((document.all("txtFromClientId").value == "") && (document.all("txtToClientId").value != ""))
		{
			sError = sError + "Enter valid Client ID range.\n";
		}
		if((document.all("txtFromClientId").value != "") && (document.all("txtToClientId").value != ""))
		{
		  if((document.all("txtFromClientId").value.length < 8) || (document.all("txtToClientId").value.length < 8))
		   {
				sError = sError + "Enter 8 digits Client ID\n";
		   }
		   else if(document.all("txtFromClientId").value > document.all("txtToClientId").value)
		   {
				sError = sError + "From Client ID should be less than To Client ID.\n";
		   }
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
			
			var WaiverType="";
			var WaiverTypeDesc="";
			var InstType="";
			var InstTypeDesc="";
			var FClientID="";
			var TClientID="";
			var FClientIDDesc="";
			var TClientIDDesc="";
			var FromDate="";
			var DateFromDesc="";
			var DateToDesc="";
			var ToDate="";
			
			
			Display=document.all("DisplayType").value;
			
			WaiverType=document.all("lstWaiverType").value;
			
			
			if(WaiverType == "ALL")
			{
				WaiverTypeDesc="All";
				WaiverType="NULL";
			}
			if(WaiverType == "AC")
				WaiverTypeDesc="Account Closure and Transfer";
			if(WaiverType == "TS")
				WaiverTypeDesc="Transmission – To Survivor(s)";
			if(WaiverType == "TN")
				WaiverTypeDesc="Transmission – To Nominee";	
			if(WaiverType == "TC")
				WaiverTypeDesc="Transmission – Court Order / Legal Heir(s)";
				
			InstType=document.all("lstInstType").value;
			if(InstType == "ALL")
			{
				InstType="NULL";
				InstTypeDesc="ALL";
			}
			if(InstType == "E")
				InstTypeDesc="Intra Transfer";
			if(InstType == "D")
				InstTypeDesc="Inter Depository";
			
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
		
				
			xml1 += "<REQUEST>";
			xml1 += "<REPORT REPORTNAME=\"XYZ\" EXPORTTYPE=\"";
			if(ExpType=="EXCEL")
			{
				ExpType="EXCELRECORD";
			}
			xml1 +=ExpType;
			if(ExpType=="EXCELRECORD")
			{
				xml1 +="\" RPTNAME=\"RPT_Bill_NSDLWaiverExcel.rpt\">";
			}
			else
			{
				xml1 +="\" RPTNAME=\"RPT_Bill_NSDLWaiver.rpt\">";
			}
			
			xml1 += "<PARAMETERS>";
			xml1 += "<PARAM NAME=\"@WaiverType\" VALUE=\"" + WaiverType + "\" TYPE=\"STRING\" SIZE=\"3\" />";
		    xml1 += "<PARAM NAME=\"@InstType\" VALUE=\"" + InstType + "\" TYPE=\"STRING\" SIZE=\"3\" />";
		    xml1 += "<PARAM NAME=\"@ClientIdFrom\" VALUE=\"" + FClientID + "\" TYPE=\"INT\" SIZE=\"4\" />";
		    xml1 += "<PARAM NAME=\"@ClientIdTo\" VALUE=\"" + TClientID + "\" TYPE=\"INT\" SIZE=\"4\" />";
			xml1 += "<PARAM NAME=\"@ExecDtFrm\" VALUE=\"" + FromDate + "\" TYPE=\"DATETIME\" SIZE=\"8\" />";
			xml1 += "<PARAM NAME=\"@ExecDtTo\" VALUE=\"" + ToDate + "\" TYPE=\"DATETIME\" SIZE=\"8\" />";
		    xml1 += "</PARAMETERS>";
			xml1 += "<FORMULAFIELDS>";
			
			if(ExpType!="EXCELRECORD")
			{
			xml1 += "<FRMFLD NAME=\"a0\" VALUE=\""+address0+"\" />";
			xml1 += "<FRMFLD NAME=\"a1\" VALUE=\""+address1+"\" />";
			xml1 += "<FRMFLD NAME=\"a2\" VALUE=\""+address2+"\" />";
			xml1 += "<FRMFLD NAME=\"a3\" VALUE=\""+address3+"\" />";
			xml1 += "<FRMFLD NAME=\"sWaiver\" VALUE=\""+WaiverTypeDesc+"\" />";
			xml1 += "<FRMFLD NAME=\"sTransType\" VALUE=\""+InstTypeDesc+"\" />";
			xml1 += "<FRMFLD NAME=\"sFClientID\" VALUE=\""+FClientIDDesc+"\" />";
			xml1 += "<FRMFLD NAME=\"sTClientID\" VALUE=\""+TClientIDDesc+"\" />";
			xml1 += "<FRMFLD NAME=\"DateFrom\" VALUE=\""+DateFromDesc+"\" />";
			xml1 += "<FRMFLD NAME=\"DateTo\" VALUE=\""+DateToDesc+"\" />";
			}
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
	<body language="javascript" onload="InitializeMenuArea();addhandlers(document.all)">
		<DIV style="LEFT: 50px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 5px">
			<form id="FRM_RPT_Bill_NSDLWaiver" method="post" runat="server">
				<TABLE width="100%">
					<TR>
						<TD><asp:label id="lblTitle" runat="server" BackColor="Transparent" Width="416px" CssClass="pagetitle">NSDL Waiver</asp:label></TD>
					</TR>
					<TR>
						<TD><asp:label id="lblMessage" runat="server" Width="131px" CssClass="LabelError"></asp:label></TD>
					</TR>
				</TABLE>
				<TABLE id="Table1" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; WIDTH: 592px; BORDER-BOTTOM: 1px solid; HEIGHT: 127px"
					cellSpacing="0" cellPadding="1" width="592" border="0">
					<TR>
						<TD style="WIDTH: 103px; HEIGHT: 23px">Waiver Type</TD>
						<TD style="WIDTH: 177px; HEIGHT: 23px"><SELECT id="lstWaiverType" style="WIDTH: 234px" tabIndex="1" name="lstWaiverType" runat="server">
								<OPTION value="ALL" selected>---All---</OPTION>
								<OPTION value="AC" >Account Closure and Transfer</OPTION>
								<OPTION value="TS">Transmission – To Survivor(s)</OPTION>
								<OPTION value="TN">Transmission – To Nominee</OPTION>
								<OPTION value="TC">Transmission – Court Order / Legal Heir(s)</OPTION>
							</SELECT></TD>
						<TD style="WIDTH: 89px; HEIGHT: 23px"></TD>
						<TD style="WIDTH: 165px; HEIGHT: 23px"></TD>
						<TD style="HEIGHT: 23px"></TD>
						<TD style="HEIGHT: 23px"></TD>
					</TR>
					<TR>
						<TD style="WIDTH: 103px; HEIGHT: 23px">Transcation&nbsp;Type</TD>
						<TD style="WIDTH: 177px; HEIGHT: 23px"><SELECT id="lstInstType" style="WIDTH: 234px" tabIndex="2" name="lstInstType" runat="server">
								<OPTION value="ALL" selected>ALL</OPTION>
								<OPTION value="E">Intra Depository</OPTION>
								<OPTION value="D">Inter Depository</OPTION>
							</SELECT></TD>
						<TD style="WIDTH: 89px; HEIGHT: 23px"></TD>
						<TD style="WIDTH: 165px; HEIGHT: 23px"></TD>
						<TD style="HEIGHT: 23px"></TD>
						<TD style="HEIGHT: 23px"></TD>
					</TR>
					<TR>
						<TD style="WIDTH: 103px; HEIGHT: 23px">Client ID From</TD>
						<TD colSpan="2"><INPUT class="inputText" id="txtFromClientId" style="WIDTH: 96px; HEIGHT: 20px" tabIndex="3"
								type="text" maxLength="8" onchange="CopyTo(this.value,'txtToClientId')" size="10" name="txtFromClientId"
								runat="server">&nbsp;<BUTTON class="InputButton" id="cmdClientIDFrom" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdClientIDFrom_Onclick();"
								tabIndex="4" name="cmdClientIDFrom" type="button" runat="server" value="...">...</BUTTON>&nbsp;To&nbsp;
							<INPUT class="inputText" id="txtToClientId" style="WIDTH: 96px; HEIGHT: 20px" tabIndex="5"
								type="text" maxLength="8" size="8" name="txtToClientId" runat="server">&nbsp;<BUTTON class="InputButton" id="cmdClientIDTo" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdClientIDTo_Onclick();"
								tabIndex="6" name="cmd" type="button" runat="server" value="...">...</BUTTON></TD>
						<TD style="WIDTH: 89px; HEIGHT: 23px"></TD>
						<TD style="WIDTH: 165px; HEIGHT: 23px">&nbsp;</TD>
						<TD style="HEIGHT: 23px"></TD>
					</TR>
					<TR>
						<TD style="WIDTH: 103px; HEIGHT: 25px">Exec&nbsp;Date&nbsp;From</TD>
						<TD colSpan="2"><INPUT class="inputtext" id="txtFromDate" style="WIDTH: 78px; HEIGHT: 20px" tabIndex="7"
								type="text" maxLength="10" value="dd/mm/yyyy" name="txtFromDate" runat="server">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;To&nbsp;&nbsp;
							<INPUT class="inputtext" id="txtToDate" style="WIDTH: 78px; HEIGHT: 20px" tabIndex="8"
								type="text" maxLength="10" value="dd/mm/yyyy" name="txtToDate" runat="server"></TD>
						<TD style="WIDTH: 89px; HEIGHT: 25px"></TD>
						<TD style="WIDTH: 165px; HEIGHT: 25px">&nbsp;</TD>
						<TD style="HEIGHT: 25px"></TD>
					</TR>
					<TR>
						<TD align="right" colSpan="6"><INPUT id="HdnDpId" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								name="HdnDpId" runat="server"><INPUT id="hdnReportName" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" name="hdnBottomMargin" runat="server"><INPUT id="RptXml" style="WIDTH: 32px; HEIGHT: 19px" type="hidden" size="1" name="RptXml"
								runat="server"><INPUT id="ExportType" style="WIDTH: 19px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="PDF" name="ExportType" runat="server"><INPUT id="DisplayType" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="Y" name="DisplayType" runat="server"> <INPUT class="InputButton" id="cmdView" style="WIDTH: 88px; HEIGHT: 20px" onclick="return cmdView_onClick();"
								tabIndex="9" type="submit" value="View Report" name="cmdView" runat="server">&nbsp;<INPUT class="InputButton" id="cmdConfig" style="WIDTH: 80px; HEIGHT: 20px" onclick="configOnclick();"
								tabIndex="10" type="button" value="Config" name="cmdConfig">&nbsp;<INPUT class="inputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="C"
								onclick="ClearFilter()" tabIndex="11" type="button" value="Clear" name="cmdClear">
						</TD>
					</TR>
				</TABLE>
			</form>
		</DIV>
	</body>
</HTML>
