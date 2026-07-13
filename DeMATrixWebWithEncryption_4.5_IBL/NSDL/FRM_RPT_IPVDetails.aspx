<%@ Page language="c#" Codebehind="FRM_RPT_IPVDetails.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.FRM_RPT_IPVDetails" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
  <HEAD>
		<title>FRM_RPT_IPVDetails</title>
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
			document.all("txtAccountId").value="";
			document.all("txtFromClientId").value="";
			document.all("txtToClientId").value="";
			document.all("txtPAN").value="";
			document.all("txtFromDate").value="dd/mm/yyyy";
			document.all("txtToDate").value="dd/mm/yyyy";
			document.all("lstIPVType").selectedIndex=0;
			//document.all("chkIPVPerformed").checked=false;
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
			var FClientDesc="";
			var TClientDesc="";
			var FClientId="";
			var TClientId="";
			var PAN="";
			var IPVPerformed="";
			var FromDate="";
			var DateFromDesc="";
			var DateToDesc="";
			var ToDate="";
			var IPVType="";
			var IPVTypeDesc="";
			var AcctId="";
			var PANDesc="";
			var AcctIdDesc="";
			
			Display=document.all("DisplayType").value;
			
			if(document.all("txtAccountId").value!="")
			{
				AcctId= document.all("txtAccountId").value;
				AcctIdDesc = document.all("txtAccountId").value;
			}
			else
			{
				AcctId="NULL";
				AcctIdDesc ="ALL";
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
			if(document.all("txtPAN").value =="")
			{
				PAN ="NULL";
				PANDesc="ALL";
			}
			else
			{
				PAN =document.all("txtPAN").value;
				PANDesc =document.all("txtPAN").value;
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
			
			if(document.all("lstIPVType").value=="ALL")
			{
				IPVType="NULL";
				IPVTypeDesc="ALL";
			}
			else
			{
				IPVType=document.all("lstIPVType").value;
				IPVTypeDesc=document.all("lstIPVType").options[document.all("lstIPVType").selectedIndex].text;
				
			}
			if(document.all("lstIPVPerfomed").value=="ALL")
			{
				IPVPerformed="NULL";
			}
			else
			{
				IPVPerformed=document.all("lstIPVPerfomed").value
			}
			
			
			xml1 += "<REQUEST>";
			xml1 += "<REPORT REPORTNAME=\"XYZ\" EXPORTTYPE=\"";
			if(ExpType=="EXCEL")
			{
				ExpType="EXCELRECORD";
			}
			xml1 +=ExpType;
			xml1 +="\" RPTNAME=\"Rpt_Cli_IPVDetails.rpt\">";
			xml1 += "<PARAMETERS>";
			xml1 += "<PARAM NAME=\"@ACCT_ID\" VALUE=\"" + AcctId + "\" TYPE=\"STRING\" SIZE=\"14\" />";
		    xml1 += "<PARAM NAME=\"@FROM_CLIENT_ID\" VALUE=\"" + FClientId + "\" TYPE=\"STRING\" SIZE=\"8\" />";
		    xml1 += "<PARAM NAME=\"@TO_CLIENT_ID\" VALUE=\"" + TClientId + "\" TYPE=\"STRING\" SIZE=\"8\" />";
			xml1 += "<PARAM NAME=\"@PAN\" VALUE=\"" + PAN + "\" TYPE=\"STRING\" SIZE=\"10\" />";
		    xml1 += "<PARAM NAME=\"@IPV_TYPE\" VALUE=\"" + IPVType + "\" TYPE=\"STRING\" SIZE=\"1\" />";
		    xml1 += "<PARAM NAME=\"@FROM_DATE\" VALUE=\"" + FromDate + "\" TYPE=\"DATETIME\" SIZE=\"8\" />";
			xml1 += "<PARAM NAME=\"@TO_DATE\" VALUE=\"" + ToDate + "\" TYPE=\"DATETIME\" SIZE=\"8\" />";
			xml1 += "<PARAM NAME=\"@IPV_PERFORMED\" VALUE=\"" + IPVPerformed + "\" TYPE=\"STRING\" SIZE=\"1\" />";
			xml1 += "</PARAMETERS>";
			xml1 += "<FORMULAFIELDS>";
			
		
			xml1 += "<FRMFLD NAME=\"a0\" VALUE=\""+address0+"\" />";
			xml1 += "<FRMFLD NAME=\"a1\" VALUE=\""+address1+"\" />";
			xml1 += "<FRMFLD NAME=\"a2\" VALUE=\""+address2+"\" />";
			xml1 += "<FRMFLD NAME=\"a3\" VALUE=\""+address3+"\" />";
			xml1 += "<FRMFLD NAME=\"sFClientId\" VALUE=\""+FClientDesc+"\" />";
			xml1 += "<FRMFLD NAME=\"sTClientId\" VALUE=\""+TClientDesc+"\" />";
			xml1 += "<FRMFLD NAME=\"sDateFrom\" VALUE=\""+DateFromDesc+"\" />";
			xml1 += "<FRMFLD NAME=\"sToDate\" VALUE=\""+DateToDesc+"\" />";
			xml1 += "<FRMFLD NAME=\"sIPVType\" VALUE=\""+IPVTypeDesc+"\" />";
			xml1 += "<FRMFLD NAME=\"sPAN\" VALUE=\""+PANDesc+"\" />"; 
			xml1 += "<FRMFLD NAME=\"sAcctId\" VALUE=\""+AcctIdDesc+"\" />"; 
			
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
			<form id="FRM_RPT_IPVDetails" method="post" runat="server">
				<TABLE width="100%">
					<TR>
						<TD><asp:label id="lblTitle" runat="server" BackColor="Transparent" Width="416px" CssClass="pagetitle"> In Person Verification Details</asp:label></TD>
					</TR>
					<TR>
						<TD><asp:label id="lblMessage" runat="server" Width="131px" CssClass="LabelError"></asp:label></TD>
					</TR>
				</TABLE>
				<TABLE id="Table1" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; WIDTH: 632px; BORDER-BOTTOM: 1px solid; HEIGHT: 114px"
					cellSpacing="0" cellPadding="1" width="632" border="0">
					<TR>
						<TD style="WIDTH: 99px; HEIGHT: 23px">Acct Id</TD>
						<TD id="txtAcctId" style="WIDTH: 125px; HEIGHT: 23px"><INPUT class="inputText" id="txtAccountId" style="WIDTH: 96px; HEIGHT: 20px" tabIndex="1"
								type="text" maxLength="10" size="10" name="txtAcctId" runat="server"></TD>
						<TD style="WIDTH: 30px; HEIGHT: 23px"></TD>
						<TD style="WIDTH: 165px; HEIGHT: 23px"></TD>
						<TD style="HEIGHT: 23px"></TD>
						<TD style="HEIGHT: 23px"></TD>
					</TR>
					<TR>
						<TD style="WIDTH: 99px; HEIGHT: 23px">Client Id From</TD>
						<TD style="WIDTH: 125px; HEIGHT: 23px"><INPUT class="inputText" id="txtFromClientId" style="WIDTH: 96px; HEIGHT: 20px" tabIndex="1"
								type="text" maxLength="8" onchange="CopyTo(this.value,'txtToClientId')" size="10" name="txtFromClientId" runat="server">&nbsp;<BUTTON class="InputButton" id="cmdClientIDFrom" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdClientIDFrom_Onclick();"
								tabIndex="2" name="cmdClientIDFrom" type="button" runat="server" value="...">...</BUTTON></TD>
						<TD style="WIDTH: 30px; HEIGHT: 23px">To</TD>
						<TD style="WIDTH: 165px; HEIGHT: 23px"><INPUT class="inputText" id="txtToClientId" style="WIDTH: 96px; HEIGHT: 20px" tabIndex="3"
								type="text" maxLength="8" size="8" name="txtToClientId" runat="server">&nbsp;<BUTTON class="InputButton" id="cmdClientIDTo" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdClientIDTo_Onclick();"
								tabIndex="4" name="cmd" type="button" runat="server" value="...">...</BUTTON></TD>
						<TD style="HEIGHT: 23px">&nbsp;
						</TD>
						<TD style="HEIGHT: 23px"></TD>
					</TR>
					<TR>
						<TD style="WIDTH: 99px; HEIGHT: 25px">PAN</TD>
						<TD style="WIDTH: 125px; HEIGHT: 25px"><INPUT class="InputText" id="txtPAN" style="WIDTH: 120px; HEIGHT: 20px" tabIndex="5" type="text"
								maxLength="10" size="14" name="txtPAN" runat="server" Height="20px" WIDTH="134px">&nbsp;</TD>
						<TD style="WIDTH: 30px; HEIGHT: 25px"></TD>
						<TD style="WIDTH: 165px; HEIGHT: 25px"></TD>
						<TD style="WIDTH: 118px; HEIGHT: 25px"></TD>
						<TD style="HEIGHT: 25px"></TD>
					</TR>
					<TR>
						<TD style="WIDTH: 99px; HEIGHT: 25px">IPV Type</TD>
						<TD style="WIDTH: 125px; HEIGHT: 25px"><SELECT id="lstIPVType" style="WIDTH: 120px; HEIGHT: 17px" tabIndex="6" name="lstIPVType"
								runat="server">
								<OPTION value="ALL" selected>All</OPTION>
								<OPTION value="A">Actual</OPTION>
								<OPTION value="W">Web-cam</OPTION>
							</SELECT></TD>
						<TD style="WIDTH: 30px; HEIGHT: 25px"></TD>
						<TD style="WIDTH: 165px; HEIGHT: 25px"></TD>
						<TD style="WIDTH: 118px; HEIGHT: 25px"></TD>
						<TD style="HEIGHT: 25px"></TD>
					</TR>
					<TR>
						<TD style="WIDTH: 99px; HEIGHT: 25px">From Date</TD>
						<TD style="WIDTH: 125px; HEIGHT: 25px"><INPUT class="inputtext" id="txtFromDate" style="WIDTH: 78px; HEIGHT: 20px" tabIndex="7"
								type="text" maxLength="10" value="dd/mm/yyyy" name="txtFromDate" runat="server"></TD>
						<TD style="WIDTH: 30px; HEIGHT: 25px">To</TD>
						<TD style="WIDTH: 165px; HEIGHT: 25px"><INPUT class="inputtext" id="txtToDate" style="WIDTH: 78px; HEIGHT: 20px" tabIndex="8"
								type="text" maxLength="10" value="dd/mm/yyyy" name="txtToDate" runat="server"></TD>
						<TD style="WIDTH: 118px; HEIGHT: 25px"></TD>
						<TD style="HEIGHT: 25px"></TD>
					</TR>
					<TR>
						<TD style="WIDTH: 99px; HEIGHT: 25px">IPV Performed</TD>
						<TD style="WIDTH: 125px; HEIGHT: 25px"><SELECT id="lstIPVPerfomed" style="WIDTH: 120px; HEIGHT: 17px" tabIndex="9" name="lstIPVPerfomed"
								runat="server">
								<OPTION value="ALL" selected>All</OPTION>
								<OPTION value="Y">IPV Performed</OPTION>
								<OPTION value="N">IPV Not Performed</OPTION>
							</SELECT></TD>
						<TD style="WIDTH: 30px; HEIGHT: 25px"></TD>
						<TD style="WIDTH: 165px; HEIGHT: 25px">&nbsp;</TD>
						<TD style="WIDTH: 118px; HEIGHT: 25px"></TD>
						<TD style="HEIGHT: 25px"></TD>
					</TR>
					<TR>
						<TD align="right" colSpan="6"><INPUT id="HdnDpId" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								name="HdnDpId" runat="server"><INPUT id="hdnReportName" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" name="hdnBottomMargin" runat="server"><INPUT id="RptXml" style="WIDTH: 32px; HEIGHT: 19px" type="hidden" size="1" name="RptXml"
								runat="server"><INPUT id="ExportType" style="WIDTH: 19px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="PDF" name="ExportType" runat="server"><INPUT id="DisplayType" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="Y" name="DisplayType" runat="server"> <INPUT class="InputButton" id="cmdView" style="WIDTH: 88px; HEIGHT: 20px" onclick="return cmdView_onClick();"
								tabIndex="10" type="submit" value="View Report" name="cmdView" runat="server">&nbsp;<INPUT class="InputButton" id="cmdConfig" style="WIDTH: 80px; HEIGHT: 20px" onclick="configOnclick();"
								tabIndex="11" type="button" value="Config" name="cmdConfig">&nbsp;<INPUT class="inputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="C"
								onclick="ClearFilter()" tabIndex="12" type="button" value="Clear" name="cmdClear">
						</TD>
					</TR>
				</TABLE>
			</form>
		</DIV>
	</body>
</HTML>
