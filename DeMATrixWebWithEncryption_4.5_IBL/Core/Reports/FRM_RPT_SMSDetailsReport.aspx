<%@ Page language="c#" Codebehind="FRM_RPT_SMSDetailsReport.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CORE.Reports.FRM_RPT_SMSDetailsReport" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>FRM_RPT_SMSDetailsReport</title>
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
			document.all("txtPeriodFrom").value  ="dd/mm/yyyy";
			document.all("txtPeriodTo").value  ="dd/mm/yyyy";
			document.all("txtFromClientId").value  ="";
			document.all("txtToClientId").value  ="";
			document.all("lstStatus").selectedIndex=0;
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
				if (e.name == "txtPeriodFrom" || e.name == "txtPeriodTo" ) 
				{   
					e.onkeydown = new Function("date_onkeydown();");
				}
				if (e.name == "txtFromClientId" || e.name == "txtToClientId")
				{        
					e.onkeypress = new Function ("eventHandler('NUMBER')") ;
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
		if((document.all("txtPeriodFrom").value !="dd/mm/yyyy") && (document.all("txtPeriodTo").value !="dd/mm/yyyy"))
		{
			var retValCompare = compareDates(document.all("txtPeriodFrom").value,document.all("txtPeriodTo").value);
			if(!retValCompare)
			{
				sError = sError + "Period From Date is greater than Period To Date.\n";
			}
		}
		
		if ((document.all("txtPeriodFrom").value =="dd/mm/yyyy") && (document.all("txtPeriodTo").value !="dd/mm/yyyy"))
		{
			sError = sError +"Enter valid Date range.\n";
		}
		if ((document.all("txtPeriodFrom").value !="dd/mm/yyyy") && (document.all("txtPeriodTo").value =="dd/mm/yyyy"))
		{
			sError = sError +"Enter valid Date range.\n";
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
			
			
			var sStatus="";
			var StatusDesc="";
			
			var FDate="";
			var FDateDesc="";
			var TDateDesc="";
			var TDate="";
			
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
			
			
			
				
			sStatus=document.all("lstStatus").value;
			if(sStatus == "ALL")
			{
				sStatus="NULL";
				StatusDesc="ALL";
			}
			/*if(sStatus == "1001")
				StatusDesc="Captured";
			if(sStatus == "1002")
				StatusDesc="Authorized";
			if(sStatus == "1003")
				StatusDesc="Rejected";
			if(sStatus == "1004")
				StatusDesc="Not Scanned";*/
			
			if(document.all("txtPeriodFrom").value =="dd/mm/yyyy")
			{
				FDate="NULL";
				FDateDesc="ALL";
			}
			else
			{
				FDate=document.all("txtPeriodFrom").value;
				FDateDesc=document.all("txtPeriodFrom").value;
			}
			if(document.all("txtPeriodTo").value =="dd/mm/yyyy")
			{
				TDate="NULL";
				TDateDesc="ALL";
			}
			else
			{
				TDate=document.all("txtPeriodTo").value;
				TDateDesc =document.all("txtPeriodTo").value;
			}
			
			
			xml1 += "<REQUEST>";
			xml1 += "<REPORT REPORTNAME=\"XYZ\" EXPORTTYPE=\"";
			if(ExpType=="EXCEL")
			{
				ExpType="EXCELRECORD";
			}
			xml1 +=ExpType;
			if(document.all("optSummary").checked)
			{
				xml1 +="\" RPTNAME=\"RPT_SMSDetailsReport_Summary.rpt\">";
			}
			else
			{
				xml1 +="\" RPTNAME=\"RPT_SMSDetailsReport.rpt\">";
			}
			xml1 += "<PARAMETERS>";
			xml1 += "<PARAM NAME=\"@PERIODFROM\" VALUE=\"" + FDate + "\" TYPE=\"DATETIME\" SIZE=\"8\" />";
			xml1 += "<PARAM NAME=\"@PERIODTO\" VALUE=\"" + TDate + "\" TYPE=\"DATETIME\" SIZE=\"8\" />";
			xml1 += "<PARAM NAME=\"@STATUS\" VALUE=\"" + sStatus + "\" TYPE=\"STRING\" SIZE=\"30\" />";
		    xml1 += "<PARAM NAME=\"@CLIENTIDFROM\" VALUE=\"" + FClientID + "\" TYPE=\"STRING\" SIZE=\"16\" />";
		    xml1 += "<PARAM NAME=\"@CLIENTIDTO\" VALUE=\"" + TClientID + "\" TYPE=\"STRING\" SIZE=\"16\" />";
			xml1 += "</PARAMETERS>";
			xml1 += "<FORMULAFIELDS>";
			
			
			/*xml1 += "<FRMFLD NAME=\"a0\" VALUE=\""+address0+"\" />";
			xml1 += "<FRMFLD NAME=\"a1\" VALUE=\""+address1+"\" />";
			xml1 += "<FRMFLD NAME=\"a2\" VALUE=\""+address2+"\" />";
			xml1 += "<FRMFLD NAME=\"a3\" VALUE=\""+address3+"\" />";*/
			
			xml1 += "<FRMFLD NAME=\"sStatus\" VALUE=\""+StatusDesc+"\" />";
			xml1 += "<FRMFLD NAME=\"sFClientID\" VALUE=\""+FClientIDDesc+"\" />";
			xml1 += "<FRMFLD NAME=\"sTClientID\" VALUE=\""+TClientIDDesc+"\" />";
			xml1 += "<FRMFLD NAME=\"sDateFrom\" VALUE=\""+FDateDesc+"\" />";
			xml1 += "<FRMFLD NAME=\"sDateTo\" VALUE=\""+TDateDesc+"\" />";
		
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
			<form id="FRM_RPT_SMSDetailsReport" method="post" runat="server">
				<TR>
					<TD style="HEIGHT: 20px" colSpan="3"><asp:label id="lblTitle" runat="server" CssClass="pagetitle" Width="264px">SMS Details Report</asp:label></TD>
				</TR>
				<TR>
					<TD style="HEIGHT: 20px" colSpan="3"><asp:label id="lblMessage" runat="server" CssClass="LabelError" Width="384px"></asp:label><INPUT id="hdnSessionUserId" style="WIDTH: 16px; HEIGHT: 20px" type="hidden" size="1" name="Hidden1"
							runat="server"></TD>
				</TR>
				<TABLE style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; WIDTH: 652px; BORDER-BOTTOM: 1px solid; HEIGHT: 120px"
					width="652">
					<TR>
						<TD style="WIDTH: 115px; HEIGHT: 25px">Report Type</TD>
						<TD style="WIDTH: 176px; HEIGHT: 25px" width="176" colSpan="2"><INPUT id="optSummary"  type="radio" CHECKED value="optSummary"
								name="optType" runat="server">&nbsp;Summary &nbsp;<INPUT id="optDetails"  type="radio" value="optDetails"
								name="optType" runat="server">&nbsp;Details</TD>
						<TD style="HEIGHT: 25px"></TD>
					</TR>
					<TR>
						<TD style="WIDTH: 115px; HEIGHT: 25px">Client ID From</TD>
						<TD style="WIDTH: 153px; HEIGHT: 25px" width="153" colSpan="1" rowSpan="1"><INPUT class="inputText" id="txtFromClientId" style="WIDTH: 144px; HEIGHT: 20px" tabIndex="4"
								type="text" maxLength="16" onchange="CopyTo(this.value,'txtToClientId')" size="18" name="txtFromClientId" runat="server">&nbsp;&nbsp;</TD>
						<td style="WIDTH: 21px; HEIGHT: 21px" width="21">To</td>
						<td style="HEIGHT: 25px"><INPUT class="inputText" id="txtToClientId" style="WIDTH: 144px; HEIGHT: 20px" tabIndex="5"
								type="text" maxLength="16" size="18" name="txtToClientId" runat="server"></td>
					</TR>
					<TR>
						<TD style="WIDTH: 115px; HEIGHT: 21px">Period From</TD>
						<TD style="WIDTH: 153px; HEIGHT: 21px"><INPUT class="inputtext" id="txtPeriodFrom" style="WIDTH: 78px; HEIGHT: 20px" tabIndex="6"
								type="text" maxLength="10" value="dd/mm/yyyy" name="txtPeriodFrom" runat="server"></TD>
						<TD style="WIDTH: 21px">To</TD>
						<TD style="HEIGHT: 21px"><INPUT class="inputtext" id="txtPeriodTo" style="WIDTH: 78px; HEIGHT: 20px" tabIndex="7"
								type="text" maxLength="10" value="dd/mm/yyyy" name="txtPeriodTo" runat="server"></TD>
					</TR>
					<TR>
						<TD style="WIDTH: 115px; HEIGHT: 21px">Status</TD>
						<TD style="WIDTH: 153px; HEIGHT: 21px"><SELECT id="lstStatus" style="WIDTH: 144px" tabIndex="3" name="lstStatus" runat="server">
								<OPTION value="ALL" selected>ALL</OPTION>
								<OPTION value="Status1">Status1</OPTION>
								<OPTION value="Status2">Status2</OPTION>
								<OPTION value="Status3">Status3</OPTION>
								<OPTION value="Status4">Status4</OPTION>
							</SELECT></TD>
						<TD style="WIDTH: 21px"></TD>
						<TD style="HEIGHT: 21px"></TD>
					</TR>
					<TR>
						<TD style="HEIGHT: 25px" align="right" colSpan="4">&nbsp;&nbsp; <INPUT class="InputButton" id="cmdView" style="WIDTH: 88px; HEIGHT: 20px" accessKey="v"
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
