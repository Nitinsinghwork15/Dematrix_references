<%@ Page language="c#" Codebehind="FRM_RPT_INS_PledgeInvocations.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.FRM_RPT_INS_PledgeInvocations" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>FRM_RPT_INS_PledgeInvocations</title>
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
			document.all("txtISINNo").value="";
			document.all("txtFromExecDate").value="dd/mm/yyyy";
			document.all("txtExecDateTo").value="dd/mm/yyyy";
			document.all("OptAll").checked=true;
		}
		function addhandlers(f)
		{
			for(var i = 0; i < f.length; i++)
			{
				var e = f[i]; 
 				if (e.name == "txtClientId")
				{        
					e.onkeypress = new Function ("eventHandler('NUMBER')") ;
				} 
				else  if (e.name == "txtFromExecDate" || e.name == "txtExecDateTo" )
				{        
					e.onkeydown = new Function("date_onkeydown();");								
				}
				else if(e.name == "txtISINNo")
				{
					e.onkeypress = new Function ("eventHandler('ISIN')");	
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
		document.all("txtClientId").value=retVal.ClientId;
	}
	
	
	
	function cmdView_onClick()
	{
		var sError = "";
		if(document.all("txtClientId").value != "")
		{
		   if(document.all("txtClientId").value.length < 8)
		   {
				sError = sError + "Enter 8 digits Client ID\n";
				document.all("txtClientId").focus();
		   }
		   
		}
		
		if ((document.all("txtFromExecDate").value =="dd/mm/yyyy") && (document.all("txtExecDateTo").value =="dd/mm/yyyy"))
		{
			sError = sError +"Enter Execution Date Range.\n";
		}
			
		if ((document.all("txtFromExecDate").value !="dd/mm/yyyy") && (document.all("txtExecDateTo").value !="dd/mm/yyyy"))
		{
			if(!compareDates(document.all("txtFromExecDate").value,document.all("txtExecDateTo").value))
			{
				sError = sError +"To Execution Date Must be Greater than From Date \n";
			}
		}
		if ((document.all("txtFromExecDate").value =="dd/mm/yyyy") && (document.all("txtExecDateTo").value !="dd/mm/yyyy"))
		{
			sError = sError +"Enter valid Execution Date range.\n";
		}
		if ((document.all("txtFromExecDate").value !="dd/mm/yyyy") && (document.all("txtExecDateTo").value =="dd/mm/yyyy"))
		{
			sError = sError +"Enter valid Execution Date range.\n";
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
			var DPID="";
			var Type="";
			var TypeDesc="";
			var FClientId="";
			var ISIN="";
			var ISINDesc="";
			var ExecDateFrom="";
			var ExecDateFromDesc="";
			var ExecDateToDesc="";
			var ExecDateTo="";
			var FClientDesc="";
			
			Display=document.all("DisplayType").value;
			DPID = document.all("HdnDpId").value;
			
			if(document.all("OptAll").checked==true)
			{
				Type="ALL";
				TypeDesc="ALL";
			}
			else if(document.all("OptPledgeInitiation").checked==true)
			{
				Type="INI";
				TypeDesc="Pledge Initiation";
			}
			else
			{
				Type="INV";
				TypeDesc="Pledge Invocation";
			}
			
			if(document.all("txtClientId").value!="")
			{
				FClientId= document.all("txtClientId").value;
				FClientDesc=document.all("txtClientId").value;
			}
			else
			{
				FClientId="NULL";
				FClientDesc="ALL";
			}
			
			if(document.all("txtISINNo").value =="")
			{
				ISIN ="NULL";
				ISINDesc="ALL";
			}
			else
			{
				ISIN =document.all("txtISINNo").value;
				ISINDesc =document.all("txtISINNo").value;
			}
			
			if(document.all("txtFromExecDate").value =="dd/mm/yyyy")
			{
				ExecDateFrom="NULL";
				ExecDateFromDesc="ALL";
			}
			else
			{
				ExecDateFrom=document.all("txtFromExecDate").value;
				ExecDateFromDesc=document.all("txtFromExecDate").value;
			}
			if(document.all("txtExecDateTo").value =="dd/mm/yyyy")
			{
				ExecDateTo="NULL";
				ExecDateToDesc="ALL";
			}
			else
			{
				ExecDateTo=document.all("txtExecDateTo").value;
				ExecDateToDesc =document.all("txtExecDateTo").value;
			}
			
		
			xml1 += "<REQUEST>";
			xml1 += "<REPORT REPORTNAME=\"XYZ\" EXPORTTYPE=\"";
			if(ExpType=="EXCEL")
			{
				ExpType="EXCELRECORD";
			}
			xml1 +=ExpType;
			xml1 +="\" RPTNAME=\"Rpt_INS_PledgeInvocations.rpt\">";
			xml1 += "<PARAMETERS>";
		    xml1 += "<PARAM NAME=\"@TYPE\" VALUE=\"" + Type + "\" TYPE=\"STRING\" SIZE=\"3\" />";
		    //xml1 += "<PARAM NAME=\"@DPID\" VALUE=\"" + DPID + "\" TYPE=\"STRING\" SIZE=\"8\" />";
			xml1 += "<PARAM NAME=\"@INHOUSE_CLIENT_ID\" VALUE=\"" + FClientId + "\" TYPE=\"INT\" SIZE=\"50\" />";
		    xml1 += "<PARAM NAME=\"@ISIN\" VALUE=\"" + ISIN + "\" TYPE=\"STRING\" SIZE=\"12\" />";
		    xml1 += "<PARAM NAME=\"@EXEC_FROM_DATE\" VALUE=\"" + ExecDateFrom + "\" TYPE=\"DATETIME\" SIZE=\"8\" />";
			xml1 += "<PARAM NAME=\"@EXEC_TO_DATE\" VALUE=\"" + ExecDateTo + "\" TYPE=\"DATETIME\" SIZE=\"8\" />";
			
			xml1 += "</PARAMETERS>";
			xml1 += "<FORMULAFIELDS>";
			xml1 += "<FRMFLD NAME=\"a0\" VALUE=\""+address0+"\" />";
			xml1 += "<FRMFLD NAME=\"a1\" VALUE=\""+address1+"\" />";
			xml1 += "<FRMFLD NAME=\"a2\" VALUE=\""+address2+"\" />";
			xml1 += "<FRMFLD NAME=\"a3\" VALUE=\""+address3+"\" />";
			xml1 += "<FRMFLD NAME=\"sFClientId\" VALUE=\""+FClientDesc+"\" />";
			xml1 += "<FRMFLD NAME=\"sISIN\" VALUE=\""+ISINDesc+"\" />";
			xml1 += "<FRMFLD NAME=\"sExecDateFrom\" VALUE=\""+ExecDateFromDesc+"\" />";
			xml1 += "<FRMFLD NAME=\"sExecDateTo\" VALUE=\""+ExecDateToDesc+"\" />";
			xml1 += "<FRMFLD NAME=\"sType\" VALUE=\""+TypeDesc+"\" />";
			
			xml1 += "</FORMULAFIELDS>";
		    xml1 += "<DISPLAYSETTING TYPE=\""+Display+"\" />";
			xml1 += "</REPORT>";
			xml1 += "</REQUEST>";
			//alert(xml1);
			document.all("Rptxml").value = escape(xml1);
			return true;
	}
	
	function cmdSearchISIN_Onclick()
	{
		var retVal; 
		retVal = window.showModalDialog("FrameISINHelpList.htm"); 
		if(retVal != null)
		{
		document.all("txtISINNo").value=retVal.Isin;
		//document.all("txtISINShortName").value = retVal.CompanyName +"[" + retVal.IsinShortName +"]";
		}
		return;
	}
	
		</script>
	</HEAD>
	<body language="javascript" onload="InitializeMenuArea();addhandlers(document.all);">
		<DIV style="LEFT: 50px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 5px">
			<form id="FRM_RPT_INS_PledgeInvocations" method="post" runat="server">
				<TABLE width="100%">
					<TR>
						<TD><asp:label id="lblTitle" runat="server" CssClass="pagetitle" Width="416px" BackColor="Transparent"> Pledge Initiations and Invocations</asp:label></TD>
					</TR>
					<TR>
						<TD><asp:label id="lblMessage" runat="server" CssClass="LabelError" Width="131px"></asp:label></TD>
					</TR>
				</TABLE>
				<TABLE id="Table1" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; WIDTH: 632px; BORDER-BOTTOM: 1px solid; HEIGHT: 114px"
					cellSpacing="0" cellPadding="1" width="632" border="0">
					<TR>
						<TD style="WIDTH: 143px; HEIGHT: 24px">Type</TD>
						<TD style="WIDTH: 366px; HEIGHT: 24px" colSpan="3"><INPUT id="OptAll" tabIndex="1" type="radio" CHECKED value="OptAll" name="OptDisplay" runat="server">All&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
							<INPUT id="OptPledgeInitiation" tabIndex="2" type="radio" value="OptPledgeInitiation" name="OptDisplay"
								runat="server"> Pledge Initiation&nbsp;<INPUT id="OptPledgeInvocation" tabIndex="3" type="radio" value="OptPledgeInvocation" name="OptDisplay"
								runat="server">Pledge Invocation</TD>
						<TD style="HEIGHT: 24px"></TD>
					</TR>
					<TR>
						<TD style="WIDTH: 143px; HEIGHT: 23px">Client Id</TD>
						<TD style="WIDTH: 121px; HEIGHT: 23px"><INPUT class="inputText" id="txtClientId" style="WIDTH: 96px; HEIGHT: 20px" tabIndex="4"
								type="text" maxLength="8" size="10" name="txtClientId" runat="server">&nbsp;<BUTTON class="InputButton" id="cmdClientIDFrom" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdClientIDFrom_Onclick();"
								tabIndex="5" name="cmdClientIDFrom" type="button" runat="server" value="...">...</BUTTON></TD>
						<TD style="WIDTH: 104px; HEIGHT: 23px"></TD>
						<TD style="WIDTH: 165px; HEIGHT: 23px">&nbsp;</TD>
						<TD style="HEIGHT: 23px">&nbsp;
						</TD>
						<TD style="HEIGHT: 23px"></TD>
					</TR>
					<TR>
						<TD style="WIDTH: 143px; HEIGHT: 25px">ISIN</TD>
						<TD style="WIDTH: 121px; HEIGHT: 25px"><INPUT class="InputText" id="txtISINNo" style="WIDTH: 96px; HEIGHT: 20px" tabIndex="8"
								type="text" maxLength="12" size="10" name="txtISINNo" runat="server" WIDTH="134px" Height="20px">&nbsp;<BUTTON class="InputButton" id="cmdSearchISIN" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchISIN_Onclick();"
								tabIndex="9" name="cmd" type="button" runat="server" value="...">...</BUTTON></TD>
						<TD style="WIDTH: 104px; HEIGHT: 25px"></TD>
						<TD style="WIDTH: 165px; HEIGHT: 25px"></TD>
						<TD style="WIDTH: 118px; HEIGHT: 25px"></TD>
						<TD style="HEIGHT: 25px"></TD>
					</TR>
					<TR>
						<TD style="WIDTH: 143px; HEIGHT: 25px">Execution&nbsp;Date From</TD>
						<TD style="WIDTH: 121px; HEIGHT: 25px"><INPUT class="inputtext" id="txtFromExecDate" style="WIDTH: 78px; HEIGHT: 20px" tabIndex="10"
								type="text" maxLength="10" value="dd/mm/yyyy" name="txtFromExecDate" runat="server">
							<asp:label id="Label2" runat="server" ForeColor="Red">*</asp:label>&nbsp;&nbsp;&nbsp; 
							To</TD>
						<TD style="WIDTH: 104px; HEIGHT: 25px" colSpan="1">&nbsp;&nbsp; <INPUT class="inputtext" id="txtExecDateTo" style="WIDTH: 78px; HEIGHT: 20px" tabIndex="11"
								type="text" maxLength="10" value="dd/mm/yyyy" name="txtExecDateTo" runat="server">&nbsp;<asp:label id="Label1" runat="server" ForeColor="Red">*</asp:label></TD>
						<TD style="HEIGHT: 25px"></TD>
					</TR>
					<TR>
						<TD align="right" colSpan="6"><INPUT id="HdnDpId" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								name="HdnDpId" runat="server"><INPUT id="hdnReportName" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" name="hdnBottomMargin" runat="server"><INPUT id="RptXml" style="WIDTH: 32px; HEIGHT: 19px" type="hidden" size="1" name="RptXml"
								runat="server"><INPUT id="ExportType" style="WIDTH: 19px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="PDF" name="ExportType" runat="server"><INPUT id="DisplayType" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="Y" name="DisplayType" runat="server"> <INPUT class="InputButton" id="cmdView" style="WIDTH: 88px; HEIGHT: 20px" onclick="return cmdView_onClick();"
								tabIndex="15" type="submit" value="View Report" name="cmdView" runat="server">&nbsp;<INPUT class="InputButton" id="cmdConfig" style="WIDTH: 80px; HEIGHT: 20px" onclick="configOnclick();"
								tabIndex="16" type="button" value="Config" name="cmdConfig">&nbsp;<INPUT class="inputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="C"
								onclick="ClearFilter()" tabIndex="17" type="button" value="Clear" name="cmdClear">
						</TD>
					</TR>
				</TABLE>
			</form>
		</DIV>
	</body>
</HTML>
