<%@ Page language="c#" Codebehind="FRM_RPT_INS_EleInstBatchDetails.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.FRM_RPT_INS_EleInstBatchDetails" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>FRM_RPT_INS_EleInstBatchDetails</title>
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
			document.all("txtClientId").value="";
			document.all("txtSlipNo").value="";
			document.all("txtSlipSeries").value="";
			document.all("txtProcessFromDate").value="dd/mm/yyyy";
			document.all("txtProcessToDate").value="dd/mm/yyyy";
			document.all("txtFromDate").value="dd/mm/yyyy";
			document.all("txtToDate").value="dd/mm/yyyy";
			
		}
		function addhandlers(f)
		{
			for(var i = 0; i < f.length; i++)
			{
				var e = f[i]; 
 				if (e.name == "txtClientId" || e.name == "txtSlipNo" )
				{        
					e.onkeypress = new Function ("eventHandler('NUMBER')") ;
				} 
				else  if (e.name == "txtFromDate" || e.name == "txtToDate" || e.name == "txtProcessFromDate" || e.name == "txtProcessToDate")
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
		document.all("txtClientId").value=retVal.ClientId.substring(8,16);
	}
	
	function cmdView_onClick()
	{
		var sError = "";
		
		if(document.all("txtClientId").value == "")
		{
			if((document.all("txtFromDate").value =="dd/mm/yyyy") && (document.all("txtToDate").value =="dd/mm/yyyy"))
			{
				if((document.all("txtProcessFromDate").value =="dd/mm/yyyy") && (document.all("txtProcessToDate").value =="dd/mm/yyyy"))
				{
					sError = sError +"Enter atleast Client Id,Execution Date or Process Date.\n";
				}
			}
		}
		
		if(document.all("txtClientId").value != "")
		{
			if(document.all("txtClientId").value.length != 8)
			{
				sError = sError +"Please Enter 8 digit Client Id.\n";
			}
		}
		
		if((document.all("txtFromDate").value !="dd/mm/yyyy") && (document.all("txtToDate").value !="dd/mm/yyyy"))
		{
			var retValCompare = compareDates(document.all("txtFromDate").value,document.all("txtToDate").value);
			if(!retValCompare)
			{
				sError = sError + "From Execution Date is greater than To Execution Date.\n";
			}
		}
		
		if ((document.all("txtFromDate").value =="dd/mm/yyyy") && (document.all("txtToDate").value !="dd/mm/yyyy"))
		{
			sError = sError +"Enter valid Execution Date range.\n";
		}
		if ((document.all("txtFromDate").value !="dd/mm/yyyy") && (document.all("txtToDate").value =="dd/mm/yyyy"))
		{
			sError = sError +"Enter valid Execution Date range.\n";
		}
		
		if((document.all("txtProcessFromDate").value !="dd/mm/yyyy") && (document.all("txtProcessToDate").value !="dd/mm/yyyy"))
		{
			var retValCompare = compareDates(document.all("txtProcessFromDate").value,document.all("txtProcessToDate").value);
			if(!retValCompare)
			{
				sError = sError + "From Process Date is greater than To Execution Date.\n";
			}
		}
		
		if ((document.all("txtProcessFromDate").value =="dd/mm/yyyy") && (document.all("txtProcessToDate").value !="dd/mm/yyyy"))
		{
			sError = sError +"Enter valid Process Date range.\n";
		}
		if ((document.all("txtProcessFromDate").value !="dd/mm/yyyy") && (document.all("txtProcessToDate").value =="dd/mm/yyyy"))
		{
			sError = sError +"Enter valid Process Date range.\n";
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
			
			var ClientId="";
			var ClientDesc="";
			var SlipSeries="";
			var SlipSeriesDesc="";
			var SlipNo="";
			var SlipNoDesc="";
			var FromDate="";
			var DateFromDesc="";
			var DateToDesc="";
			var ToDate="";
			var ProcessFromDate="";
			var ProcessFromDateDesc="";
			var ProcessToDate="";
			var ProcessToDateDesc="";
			
			Display=document.all("DisplayType").value;
			
			if(document.all("txtClientId").value!="")
			{
				ClientId= document.all("txtFromClientDPID").value + document.all("txtClientId").value;
				ClientDesc =document.all("txtFromClientDPID").value + document.all("txtClientId").value;
			}
			else
			{
				ClientId="NULL";
				ClientDesc ="ALL";
			}
			
			if(document.all("txtSlipSeries").value =="")
			{
				SlipSeries ="NULL";
				SlipSeriesDesc="ALL";
			}
			else
			{
				SlipSeries =document.all("txtSlipSeries").value;
				SlipSeriesDesc =document.all("txtSlipSeries").value;
			}
			if(document.all("txtSlipNo").value =="")
			{
				SlipNo ="NULL";
				SlipNoDesc ="ALL";
			}
			else
			{
				SlipNo =document.all("txtSlipNo").value;
				SlipNoDesc =document.all("txtSlipNo").value;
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
			
			if(document.all("txtProcessFromDate").value =="dd/mm/yyyy")
			{
				ProcessFromDate="NULL";
				ProcessFromDateDesc="ALL";
			}
			else
			{
				ProcessFromDate=document.all("txtProcessFromDate").value;
				ProcessFromDateDesc=document.all("txtProcessFromDate").value;
			}
			if(document.all("txtProcessToDate").value =="dd/mm/yyyy")
			{
				ProcessToDate="NULL";
				ProcessToDateDesc="ALL";
			}
			else
			{
				ProcessToDate=document.all("txtProcessToDate").value;
				ProcessToDateDesc =document.all("txtProcessToDate").value;
			}
			
			xml1 += "<REQUEST>";
			xml1 += "<REPORT REPORTNAME=\"XYZ\" EXPORTTYPE=\"";
			if(ExpType=="EXCEL")
			{
				ExpType="EXCELRECORD";
			}
			xml1 +=ExpType;
			xml1 +="\" RPTNAME=\"Rpt_INS_EleInstBatchDetails.rpt\">";
			xml1 += "<PARAMETERS>";
			xml1 += "<PARAM NAME=\"@FromExecDate\" VALUE=\"" + FromDate + "\" TYPE=\"DATETIME\" SIZE=\"8\" />";
		    xml1 += "<PARAM NAME=\"@ToExecDate\" VALUE=\"" + ToDate + "\" TYPE=\"DATETIME\" SIZE=\"8\" />";
		    xml1 += "<PARAM NAME=\"@FromProcessDate\" VALUE=\"" + ProcessFromDate + "\" TYPE=\"DATETIME\" SIZE=\"8\" />";
			xml1 += "<PARAM NAME=\"@ToProcessDate\" VALUE=\"" + ProcessToDate + "\" TYPE=\"DATETIME\" SIZE=\"8\" />";
		    xml1 += "<PARAM NAME=\"@ClientID\" VALUE=\"" + ClientId + "\" TYPE=\"STRING\" SIZE=\"8\" />";
		    xml1 += "<PARAM NAME=\"@SlipSeries\" VALUE=\"" + SlipSeries + "\" TYPE=\"STRING\" SIZE=\"8\" />";
			xml1 += "<PARAM NAME=\"@SlipNo\" VALUE=\"" + SlipNo + "\" TYPE=\"INT\" SIZE=\"4\" />";
			xml1 += "</PARAMETERS>";
			xml1 += "<FORMULAFIELDS>";
			
		
			xml1 += "<FRMFLD NAME=\"sClientId\" VALUE=\""+ClientDesc+"\" />";
			xml1 += "<FRMFLD NAME=\"sSlipSeries\" VALUE=\""+SlipSeriesDesc+"\" />";
			xml1 += "<FRMFLD NAME=\"sSlipNo\" VALUE=\""+SlipNoDesc+"\" />";
			xml1 += "<FRMFLD NAME=\"FExecDate\" VALUE=\""+DateFromDesc+"\" />"; 
			xml1 += "<FRMFLD NAME=\"TExecDate\" VALUE=\""+DateToDesc+"\" />"; 
			xml1 += "<FRMFLD NAME=\"FProcessDate\" VALUE=\""+ProcessFromDateDesc+"\" />"; 
			xml1 += "<FRMFLD NAME=\"TProcessDate\" VALUE=\""+ProcessToDateDesc+"\" />"; 
			
			xml1 += "</FORMULAFIELDS>";
		    xml1 += "<DISPLAYSETTING TYPE=\""+Display+"\" />";
			xml1 += "</REPORT>";
			xml1 += "</REQUEST>";
			//alert(xml1);
			document.all("Rptxml").value = escape(xml1);
			return true	;
	}
	
	function body_onload()
	{
		var CdslDpId = window.parent.frames("Header").document.all('lblCDSLDpId').innerText;
		document.all("txtFromClientDPID").value = CdslDpId;
		
	}
	
	
		</script>
	</HEAD>
	<body language="javascript" onload="body_onload();InitializeMenuArea();addhandlers(document.all)">
		<DIV style="LEFT: 50px; VISIBILITY: visible; WIDTH: 91.28%; POSITION: absolute; TOP: 5px; HEIGHT: 128px">
			<form id="FRM_RPT_INS_EleInstBatchDetails" method="post" runat="server">
				<TABLE width="100%">
					<TR>
						<TD><asp:label id="lblTitle" runat="server" BackColor="Transparent" Width="416px" CssClass="pagetitle"> Electronic Instructions Batch Details </asp:label></TD>
					</TR>
					<TR>
						<TD><asp:label id="lblMessage" runat="server" Width="131px" CssClass="LabelError"></asp:label></TD>
					</TR>
				</TABLE>
				<TABLE id="Table1" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; WIDTH: 672px; BORDER-BOTTOM: 1px solid; HEIGHT: 80px"
					cellSpacing="0" cellPadding="1" width="672" border="0">
					<TR>
						<TD style="WIDTH: 104px; HEIGHT: 21px">Client Id</TD>
						<TD style="WIDTH: 198px" colSpan="2"><INPUT class="inputtext" id="txtFromClientDPID" style="WIDTH: 63px; HEIGHT: 20px" type="text"
								maxLength="16" size="5" name="txtFromDPID" runat="server" tabIndex="1"><INPUT class="inputtext" id="txtClientId" style="WIDTH: 75px; HEIGHT: 20px" tabIndex="2"
								onchange="addZerosToLeft(this)" type="text" maxLength="8" size="7" name="txtClientId" runat="server">&nbsp;<INPUT class="InputButton" id="cmdFromSearchClient" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchClient_OnClick()"
								tabIndex="3" type="button" value="..." name="cmdFromSearchClient"></TD>
						<TD style="WIDTH: 120px; HEIGHT: 21px">Exec Date&nbsp;From</TD>
						<TD style="HEIGHT: 21px" colSpan="2"><INPUT class="InputText" id="txtFromDate" style="WIDTH: 81px; HEIGHT: 20px" tabIndex="4"
								type="text" maxLength="10" size="10" value="dd/mm/yyyy" name="txtFromDate" runat="server">
							&nbsp;To <INPUT class="InputText" id="txtToDate" style="WIDTH: 81px; HEIGHT: 20px" tabIndex="5"
								type="text" maxLength="10" size="10" value="dd/mm/yyyy" name="txtToDate" runat="server"></TD>
						<TD style="HEIGHT: 21px"></TD>
					</TR>
					<TR>
						<TD style="WIDTH: 104px; HEIGHT: 23px">Slip Series/No</TD>
						<TD style="WIDTH: 198px" colSpan="2"><INPUT class="InputText" id="txtSlipSeries" style="WIDTH: 64px; HEIGHT: 20px" tabIndex="6"
								type="text" maxLength="8" size="5" name="txtSlipSeries" runat="server" WIDTH="134px" Height="20px"><INPUT class="InputText" id="txtSlipNo" style="WIDTH: 72px; HEIGHT: 20px" tabIndex="7"
								type="text" maxLength="8" size="6" name="txtSlipNo" runat="server" WIDTH="134px" Height="20px"></TD>
						<TD style="WIDTH: 120px">Process Date&nbsp;From</TD>
						<TD colSpan="2"><INPUT class="InputText" id="txtProcessFromDate" style="WIDTH: 81px; HEIGHT: 20px" tabIndex="8"
								type="text" maxLength="10" size="10" value="dd/mm/yyyy" name="txtProcessFromDate" runat="server">&nbsp;To&nbsp;
							<INPUT class="InputText" id="txtProcessToDate" style="WIDTH: 81px; HEIGHT: 20px" tabIndex="9"
								type="text" maxLength="10" size="10" value="dd/mm/yyyy" name="txtProcessToDate" runat="server"></TD>
						<TD style="HEIGHT: 23px"></TD>
					</TR>
					<TR>
						<TD align="right" colSpan="6"><INPUT id="txthdnDpmStatus" style="DISPLAY: none; WIDTH: 10px; HEIGHT: 19px" type="text"
								size="1" name="txthdnDpmStatus" runat="server"><INPUT id="HdnDpId" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								name="HdnDpId" runat="server"><INPUT id="hdnReportName" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" name="hdnBottomMargin" runat="server"><INPUT id="RptXml" style="WIDTH: 32px; HEIGHT: 19px" type="hidden" size="1" name="RptXml"
								runat="server"><INPUT id="ExportType" style="WIDTH: 19px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="PDF" name="ExportType" runat="server"><INPUT id="DisplayType" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="Y" name="DisplayType" runat="server"> <INPUT class="InputButton" id="cmdView" style="WIDTH: 88px; HEIGHT: 20px" onclick="return cmdView_onClick();"
								tabIndex="10" type="submit" value="View Report" name="cmdView" runat="server" accessKey="v">&nbsp;<INPUT class="InputButton" id="cmdConfig" style="WIDTH: 80px; HEIGHT: 20px" onclick="configOnclick();"
								tabIndex="11" type="button" value="Config" name="cmdConfig" accessKey="f">&nbsp;<INPUT class="inputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="C"
								onclick="ClearFilter()" tabIndex="12" type="button" value="Clear" name="cmdClear">
						</TD>
					</TR>
				</TABLE>
			</form>
		</DIV>
	</body>
</HTML>
