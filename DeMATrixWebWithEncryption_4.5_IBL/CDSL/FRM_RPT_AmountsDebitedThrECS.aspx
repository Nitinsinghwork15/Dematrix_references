<%@ Page language="c#" Codebehind="FRM_RPT_AmountsDebitedThrECS.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.FRM_RPT_AmountsDebitedThrECS" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>FRM_RPT_AmountsDebitedThrECS</title>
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
			var oReturnValue= window.showModalDialog("../nsdl/RPT_ExportType.aspx",oArgType,"dialogWidth:400px;dialogHeight:300px");
			document.all("ExportType").value= oReturnValue.ExportType;
			document.all("DisplayType").value= oReturnValue.Download;
		}
		
		function ClearFilter()
		{
			document.all("txtClientIdFrom").value="";
			document.all("txtClientTo").value="";
			document.all("txtBatchNoFrom").value="";
			document.all("txtBatchNoTo").value="";
			document.all("txtECSDateFrom").value="dd/mm/yyyy";
			document.all("txtECSDateTo").value="dd/mm/yyyy";
			document.all("optSummary").checked=true;
			document.all("OptDetails").checked=false;
		}
		
		function addhandlers(f)
		{
			for(var i = 0; i < f.length; i++)
			{
				var e = f[i]; 
 				if (e.name == "txtClientIdFrom" || e.name == "txtClientTo"  || e.name == "txtBatchNoFrom" || e.name == "txtBatchNoTo")
				{        
					e.onkeypress = new Function ("eventHandler('NUMBER')") ;
				} 
				else  if (e.name == "txtECSDateFrom" || e.name == "txtECSDateTo")
				{        
					e.onkeydown = new Function("date_onkeydown();");								
				}
				else
				{
					e.onkeypress = new Function ("eventHandler('STRING')");	
				}
				
			}  
			 return true ;
		}
	
	
	function cmdSearchClient_OnClick()
	{	
		var retVal; 
		var oArg = new Object();
		oArg.AcctType="All";
		retVal = window.showModalDialog("FrameBOClientHelpList.htm",oArg); 
		if(retVal == null)
		{
			return;
		}	
		document.all("txtClientIdFrom").value=retVal.ClientId.substring(8,16);
	}
	
	
	function cmdSearchClientTo_OnClick()
	{	
		var retVal; 
		var oArg = new Object();
		oArg.AcctType="All";
		retVal = window.showModalDialog("FrameBOClientHelpList.htm",oArg); 
		if(retVal == null)
		{
			return;
		}	
		document.all("txtClientTo").value=retVal.ClientId.substring(8,16);
	}
	
	function cmdView_onClick()
	{
		var sError = "";
		
		if((document.all("txtClientIdFrom").value != "") && (document.all("txtClientTo").value != ""))
		{
		   if((document.all("txtClientIdFrom").value.length < 8) || (document.all("txtClientTo").value.length < 8))
		   {
				sError = sError + "Enter 8 digits Client ID.\n";
			}
		   else if(document.all("txtClientIdFrom").value > document.all("txtClientTo").value)
		   {
				sError = sError + "From Client ID should be less than To Client ID.\n";
			}
		}
		if((document.all("txtClientIdFrom").value != "") && (document.all("txtClientTo").value == ""))
		{
			sError = sError + "Enter valid Client range.\n";
		}
		if((document.all("txtClientIdFrom").value == "") && (document.all("txtClientTo").value != ""))
		{
			sError = sError + "Enter valid Client range.\n";
		}
		
		if((document.all("txtBatchNoFrom").value != "") && (document.all("txtBatchNoTo").value != ""))
		{
		  if(document.all("txtBatchNoFrom").value > document.all("txtBatchNoTo").value)
		   {
				sError = sError + "From Batch Number should be less than To Batch Number.\n";
			}
		}
		if((document.all("txtBatchNoFrom").value != "") && (document.all("txtBatchNoTo").value == ""))
		{
			sError = sError + "Enter valid Batch Number range.\n";
		}
		if((document.all("txtBatchNoFrom").value == "") && (document.all("txtBatchNoTo").value != ""))
		{
			sError = sError + "Enter valid Batch Number range.\n";
		}
		
		if((document.all("txtECSDateFrom").value !="dd/mm/yyyy") && (document.all("txtECSDateTo").value !="dd/mm/yyyy"))
		{
			var retValCompare = compareDates(document.all("txtECSDateFrom").value,document.all("txtECSDateTo").value);
			if(!retValCompare)
			{
				sError = sError + "From ECS Transaction Date should be less than To ECS Transaction Date.\n";
			}
		}
		
		if ((document.all("txtECSDateFrom").value =="dd/mm/yyyy") && (document.all("txtECSDateTo").value !="dd/mm/yyyy"))
		{
			sError = sError +"Enter valid ECS Transaction Date range.\n";
		}
		if ((document.all("txtECSDateFrom").value !="dd/mm/yyyy") && (document.all("txtECSDateTo").value =="dd/mm/yyyy"))
		{
			sError = sError +"Enter valid ECS Transaction Date range.\n";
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
			
			var FromClientId="";
			var FromClientDesc="";
			var ToClientId="";
			var ToClientIdDesc="";
			var BatchNoFrom="";
			var BatchNoFromDesc="";
			var BatchNoTo="";
			var BatchNoToDesc="";
			var ECSDateFrom="";
			var ECSDateFromDesc="";
			var ECSDateTo="";
			var ECSDateToDesc="";
			var ReportType="";
			var ReportTypeDesc="";
			
			Display=document.all("DisplayType").value;
			
			if(document.all("optSummary").checked)
			{
				ReportType="S"
				ReportTypeDesc="Summary";
			}
			else
			{	
				ReportType="D"
				ReportTypeDesc="Details";
			}
			
			if(document.all("txtClientIdFrom").value!="")
			{
				FromClientId= document.all("txtFromClientDPID").value + document.all("txtClientIdFrom").value;
				FromClientDesc = document.all("txtFromClientDPID").value + document.all("txtClientIdFrom").value;
			}
			else
			{
				FromClientId="NULL";
				FromClientDesc ="ALL";
			}
			if(document.all("txtClientTo").value!="")
			{
				ToClientId= document.all("txtToClientDPID").value + document.all("txtClientTo").value ;
				ToClientIdDesc =document.all("txtToClientDPID").value + document.all("txtClientTo").value;
			}
			else
			{
				ToClientId="NULL";
				ToClientIdDesc ="ALL";
			}
			
			
			if(document.all("txtBatchNoFrom").value =="")
			{
				BatchNoFrom ="NULL";
				BatchNoFromDesc="ALL";
			}
			else
			{
				BatchNoFrom = document.all("txtBatchNoFrom").value;
				BatchNoFromDesc= document.all("txtBatchNoFrom").value;
			}
			
			if(document.all("txtBatchNoTo").value =="")
			{
				BatchNoTo ="NULL";
				BatchNoToDesc ="ALL";
			}
			else
			{
				BatchNoTo =document.all("txtBatchNoTo").value;
				BatchNoToDesc =document.all("txtBatchNoTo").value;
			}
			
			if(document.all("txtECSDateFrom").value =="dd/mm/yyyy")
			{
				ECSDateFrom="NULL";
				ECSDateFromDesc="ALL";
			}
			else
			{
				ECSDateFrom=document.all("txtECSDateFrom").value;
				ECSDateFromDesc=document.all("txtECSDateFrom").value;
			}
			if(document.all("txtECSDateTo").value =="dd/mm/yyyy")
			{
				ECSDateTo="NULL";
				ECSDateToDesc="ALL";
			}
			else
			{
				ECSDateTo=document.all("txtECSDateTo").value;
				ECSDateToDesc=document.all("txtECSDateTo").value;
			}
			
			if(document.all("optSummary").checked)
			{
				xml1 += "<REQUEST>";
				xml1 += "<REPORT REPORTNAME=\"XYZ\" EXPORTTYPE=\"";
				if(ExpType=="EXCEL")
				{
					ExpType="EXCELRECORD";
				}
				xml1 +=ExpType;
				if(ExpType == "EXCELRECORD")
				{
					xml1 +="\" RPTNAME=\"RPT_AmountsDebitedThrECS_Sum_Excel.rpt\">";
				}
				else
				{
					xml1 +="\" RPTNAME=\"RPT_AmountsDebitedThrECS_Sum.rpt\">";
				}
				xml1 += "<PARAMETERS>";
				xml1 += "<PARAM NAME=\"@ReportType\" VALUE=\"" + ReportType + "\" TYPE=\"STRING\" SIZE=\"1\" />";
				xml1 += "<PARAM NAME=\"@BatchNoFrom\" VALUE=\"" + BatchNoFrom + "\" TYPE=\"INT\" SIZE=\"4\" />";
				xml1 += "<PARAM NAME=\"@BatchNoTo\" VALUE=\"" + BatchNoTo + "\" TYPE=\"INT\" SIZE=\"4\" />";
				xml1 += "<PARAM NAME=\"@ClientIdFrom\" VALUE=\"" + FromClientId + "\" TYPE=\"STRING\" SIZE=\"16\" />";
				xml1 += "<PARAM NAME=\"@ClientIdTo\" VALUE=\"" + ToClientId + "\" TYPE=\"STRING\" SIZE=\"16\" />";
				xml1 += "<PARAM NAME=\"@ECSDebitDateFrom\" VALUE=\"" + ECSDateFrom + "\" TYPE=\"DATETIME\" SIZE=\"8\" />";
				xml1 += "<PARAM NAME=\"@ECSDebitDateTo\" VALUE=\"" + ECSDateTo + "\" TYPE=\"DATETIME\" SIZE=\"8\" />";
				xml1 += "</PARAMETERS>";
				if(ExpType == "EXCELRECORD")
				{
					xml1 += "<FORMULAFIELDS>";
					xml1 += "</FORMULAFIELDS>";
				}
				else
				{
					xml1 += "<FORMULAFIELDS>";
					xml1 += "<FRMFLD NAME=\"sReportType\" VALUE=\""+ReportTypeDesc+"\" />";
					xml1 += "<FRMFLD NAME=\"sFClientId\" VALUE=\""+FromClientDesc+"\" />";
					xml1 += "<FRMFLD NAME=\"sTClientId\" VALUE=\""+ToClientIdDesc+"\" />";
					xml1 += "<FRMFLD NAME=\"sFBatchNo\" VALUE=\""+BatchNoFromDesc+"\" />";
					xml1 += "<FRMFLD NAME=\"sTBatchNo\" VALUE=\""+BatchNoToDesc+"\" />"; 
					xml1 += "<FRMFLD NAME=\"sFECSDate\" VALUE=\""+ECSDateFromDesc+"\" />"; 
					xml1 += "<FRMFLD NAME=\"sTECSDate\" VALUE=\""+ECSDateToDesc+"\" />"; 
					xml1 += "</FORMULAFIELDS>";
				}
				xml1 += "<DISPLAYSETTING TYPE=\""+Display+"\" />";
				xml1 += "</REPORT>";
				xml1 += "</REQUEST>";
				//alert(xml1);
				document.all("Rptxml").value = escape(xml1);
				return true	;
			}
			if(document.all("OptDetails").checked)
			{
				xml1 += "<REQUEST>";
				xml1 += "<REPORT REPORTNAME=\"XYZ\" EXPORTTYPE=\"";
				if(ExpType=="EXCEL")
				{
					ExpType="EXCELRECORD";
				}
				xml1 +=ExpType;
				if(ExpType == "EXCELRECORD")
				{
					xml1 +="\" RPTNAME=\"RPT_AmountsDebitedThrECS_Details_Excel.rpt\">";
				}
				else
				{	
					xml1 +="\" RPTNAME=\"RPT_AmountsDebitedThrECS_Details.rpt\">";
				}
				xml1 += "<PARAMETERS>";
				xml1 += "<PARAM NAME=\"@ReportType\" VALUE=\"" + ReportType + "\" TYPE=\"STRING\" SIZE=\"1\" />";
				xml1 += "<PARAM NAME=\"@BatchNoFrom\" VALUE=\"" + BatchNoFrom + "\" TYPE=\"INT\" SIZE=\"4\" />";
				xml1 += "<PARAM NAME=\"@BatchNoTo\" VALUE=\"" + BatchNoTo + "\" TYPE=\"INT\" SIZE=\"4\" />";
				xml1 += "<PARAM NAME=\"@ClientIdFrom\" VALUE=\"" + FromClientId + "\" TYPE=\"STRING\" SIZE=\"16\" />";
				xml1 += "<PARAM NAME=\"@ClientIdTo\" VALUE=\"" + ToClientId + "\" TYPE=\"STRING\" SIZE=\"16\" />";
				xml1 += "<PARAM NAME=\"@ECSDebitDateFrom\" VALUE=\"" + ECSDateFrom + "\" TYPE=\"DATETIME\" SIZE=\"8\" />";
				xml1 += "<PARAM NAME=\"@ECSDebitDateTo\" VALUE=\"" + ECSDateTo + "\" TYPE=\"DATETIME\" SIZE=\"8\" />";
				xml1 += "</PARAMETERS>";
				if(ExpType == "EXCELRECORD")
				{
					xml1 += "<FORMULAFIELDS>";
					xml1 += "</FORMULAFIELDS>";
				}
				else
				{
					xml1 += "<FORMULAFIELDS>";
					xml1 += "<FRMFLD NAME=\"sReportType\" VALUE=\""+ReportTypeDesc+"\" />";
					xml1 += "<FRMFLD NAME=\"sFClientId\" VALUE=\""+FromClientDesc+"\" />";
					xml1 += "<FRMFLD NAME=\"sTClientId\" VALUE=\""+ToClientIdDesc+"\" />";
					xml1 += "<FRMFLD NAME=\"sFBatchNo\" VALUE=\""+BatchNoFromDesc+"\" />";
					xml1 += "<FRMFLD NAME=\"sTBatchNo\" VALUE=\""+BatchNoToDesc+"\" />"; 
					xml1 += "<FRMFLD NAME=\"sFECSDate\" VALUE=\""+ECSDateFromDesc+"\" />"; 
					xml1 += "<FRMFLD NAME=\"sTECSDate\" VALUE=\""+ECSDateToDesc+"\" />"; 
					xml1 += "</FORMULAFIELDS>";
				}
				xml1 += "<DISPLAYSETTING TYPE=\""+Display+"\" />";
				xml1 += "</REPORT>";
				xml1 += "</REQUEST>";
				//alert(xml1);
				document.all("Rptxml").value = escape(xml1);
				return true	;
			
			}
	}
	
	function body_onload()
	{
		var CdslDpId = window.parent.frames("Header").document.all('lblCDSLDpId').innerText;
		document.all("txtFromClientDPID").value = CdslDpId;
		document.all("txtToClientDPID").value = CdslDpId;
	}
	
		</script>
	</HEAD>
	<body language="javascript" onload="InitializeMenuArea();body_onload();addhandlers(document.all)">
		<DIV style="LEFT: 50px; VISIBILITY: visible; WIDTH: 36.48%; POSITION: absolute; TOP: 5px; HEIGHT: 161px">
			<form id="FRM_RPT_AmountsDebitedThrECS" method="post" runat="server">
				<TABLE width="100%">
					<TR>
						<TD><asp:label id="lblTitle" runat="server" BackColor="Transparent" Width="416px" CssClass="pagetitle"> Amounts Debited Through ECS </asp:label></TD>
					</TR>
					<TR>
						<TD><asp:label id="lblMessage" runat="server" Width="131px" CssClass="LabelError"></asp:label></TD>
					</TR>
				</TABLE>
				<TABLE id="Table1" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; WIDTH: 552px; BORDER-BOTTOM: 1px solid; HEIGHT: 128px"
					cellSpacing="0" cellPadding="1" width="552" border="0">
					<TR>
						<TD style="WIDTH: 126px; HEIGHT: 22px">Report Type</TD>
						<TD style="WIDTH: 164px; HEIGHT: 22px"><INPUT id="optSummary" style="WIDTH: 16px; HEIGHT: 20px" tabIndex="1" type="radio" CHECKED
								value="optSummary" name="optECS" runat="server">&nbsp;Summary&nbsp;&nbsp;&nbsp;
							<INPUT id="OptDetails" style="WIDTH: 16px; HEIGHT: 20px" tabIndex="2" type="radio" value="OptDetails"
								name="optECS" runat="server"> Details</TD>
						<TD style="HEIGHT: 22px"></TD>
						<TD style="HEIGHT: 22px"></TD>
						<TD style="HEIGHT: 22px"></TD>
					</TR>
					<TR>
						<TD style="WIDTH: 126px">Batch No From</TD>
						<TD style="WIDTH: 164px"><INPUT class="inputtext" id="txtBatchNoFrom" style="WIDTH: 98px; HEIGHT: 20px" tabIndex="3"
								type="text" maxLength="10" onchange="CopyTo(this.value,'txtBatchNoTo');" size="10" name="txtBatchNoFrom"
								runat="server"></TD>
						<TD>To</TD>
						<TD><INPUT class="inputtext" id="txtBatchNoTo" style="WIDTH: 98px; HEIGHT: 20px" tabIndex="4"
								type="text" maxLength="10" size="10" name="txtBatchNoTo" runat="server"></TD>
						<TD></TD>
					</TR>
					<TR>
						<TD style="WIDTH: 126px">Client ID From</TD>
						<TD style="WIDTH: 164px"><INPUT class="inputtext" id="txtFromClientDPID" style="WIDTH: 63px; HEIGHT: 20px" disabled
								readOnly type="text" maxLength="16" size="5" name="txtFromDPID" runat="server"><INPUT class="inputtext" id="txtClientIdFrom" style="WIDTH: 75px; HEIGHT: 20px" tabIndex="5"
								type="text" maxLength="8" onchange="addZerosToLeft(this);CopyTo(this.value,'txtClientTo');" size="7" name="txtClientIdFrom" runat="server">&nbsp;<INPUT class="InputButton" id="cmdFromSearchClient" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchClient_OnClick()"
								tabIndex="6" type="button" value="..." name="cmdFromSearchClient"></TD>
						<TD>To</TD>
						<TD><INPUT class="inputtext" id="txtToClientDPID" style="WIDTH: 62px; HEIGHT: 20px" disabled
								readOnly type="text" maxLength="16" size="5" name="txtFromDPID" runat="server"><INPUT class="inputtext" id="txtClientTo" style="WIDTH: 75px; HEIGHT: 20px" tabIndex="7"
								type="text" onchange="addZerosToLeft(this);" maxLength="8" size="7" name="txtClientTo" runat="server">&nbsp;<INPUT class="InputButton" id="cmdToSearchClient" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchClientTo_OnClick()"
								tabIndex="8" type="button" value="..." name="cmdToSearchClient"></TD>
						<TD></TD>
					</TR>
					<TR>
						<TD style="WIDTH: 126px; HEIGHT: 28px">ECS Trans Date From</TD>
						<TD style="WIDTH: 164px; HEIGHT: 28px"><INPUT class="InputText" id="txtECSDateFrom" style="WIDTH: 81px; HEIGHT: 20px" tabIndex="9"
								type="text" maxLength="10" size="10" value="dd/mm/yyyy" name="txtECSDateFrom" runat="server">&nbsp;</TD>
						<TD style="HEIGHT: 28px">To</TD>
						<TD style="HEIGHT: 28px"><INPUT class="InputText" id="txtECSDateTo" style="WIDTH: 81px; HEIGHT: 20px" tabIndex="10"
								type="text" maxLength="10" size="10" value="dd/mm/yyyy" name="txtECSDateTo" runat="server"></TD>
					</TR>
					<TR>
						<TD align="right" colSpan="6"><INPUT id="txthdnDpmStatus" style="DISPLAY: none; WIDTH: 10px; HEIGHT: 19px" type="text"
								size="1" name="txthdnDpmStatus" runat="server"><INPUT id="HdnDpId" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								name="HdnDpId" runat="server"><INPUT id="hdnReportName" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" name="hdnBottomMargin" runat="server"><INPUT id="RptXml" style="WIDTH: 32px; HEIGHT: 19px" type="hidden" size="1" name="RptXml"
								runat="server"><INPUT id="ExportType" style="WIDTH: 19px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="PDF" name="ExportType" runat="server"><INPUT id="DisplayType" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="Y" name="DisplayType" runat="server"> <INPUT class="InputButton" id="cmdView" style="WIDTH: 88px; HEIGHT: 20px" onclick="return cmdView_onClick();"
								tabIndex="11" type="submit" value="View Report" name="cmdView" runat="server" accessKey="V">&nbsp;<INPUT class="InputButton" id="cmdConfig" style="WIDTH: 80px; HEIGHT: 20px" onclick="configOnclick();"
								tabIndex="12" type="button" value="Config" name="cmdConfig" accessKey="F">&nbsp;<INPUT class="inputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="C"
								onclick="ClearFilter()" tabIndex="13" type="button" value="Clear" name="cmdClear">
						</TD>
					</TR>
				</TABLE>
			</form>
		</DIV>
	</body>
</HTML>
