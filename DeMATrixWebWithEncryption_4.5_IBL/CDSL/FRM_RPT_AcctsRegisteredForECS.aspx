<%@ Page language="c#" Codebehind="FRM_RPT_AcctsRegisteredForECS.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.FRM_RPT_AcctsRegisteredForECS" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
  <HEAD>
		<title>FRM_RPT_AcctsRegisteredForECS</title>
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
			document.all("txtBankAccctNo").value="";
			document.all("txtBranchCode").value="";
			document.all("txtECSDate").value="dd/mm/yyyy";
			document.all("txtECSDateTo").value="dd/mm/yyyy";
			document.all("txtConsumerCode").value="";
			document.all("txtMICRCode").value="";
			document.all("txtClientName").value="";
			document.all("lstECSStatus").selectedIndex = 0;
		}
		function addhandlers(f)
		{
			for(var i = 0; i < f.length; i++)
			{
				var e = f[i]; 
 				if (e.name == "txtClientIdFrom" || e.name == "txtClientTo"  || e.name == "txtMICRCode")
				{        
					e.onkeypress = new Function ("eventHandler('NUMBER')") ;
				} 
				else  if (e.name == "txtECSDate" || e.name == "txtECSDateTo")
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
		if((document.all("txtMICRCode").value != ""))
		{
		   if((document.all("txtMICRCode").value.length < 9))
		   {
			sError = sError + "Enter Valid MICR Code.\n";
		   }
		   
		}
		if((document.all("txtECSDate").value !="dd/mm/yyyy") && (document.all("txtECSDateTo").value !="dd/mm/yyyy"))
		{
			var retValCompare = compareDates(document.all("txtECSDate").value,document.all("txtECSDateTo").value);
			if(!retValCompare)
			{
				sError = sError + "From Date is greater than To Date.\n";
			}
		}
		
		if ((document.all("txtECSDate").value =="dd/mm/yyyy") && (document.all("txtECSDateTo").value !="dd/mm/yyyy"))
		{
			sError = sError +"Enter valid ECS Date range.\n";
		}
		if ((document.all("txtECSDate").value !="dd/mm/yyyy") && (document.all("txtECSDateTo").value =="dd/mm/yyyy"))
		{
			sError = sError +"Enter valid ECS Date range.\n";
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
			var ClientName="";
			var BranchCode="";
			var MICRCode="";
			var BankAcctNo="";
			var ConsumerCode="";
			var ECSDate="";
			var ECSDateDesc="";
			var ECSDateTo="";
			var ECSDateToDesc="";
			var sStatus ="";
			var sStatusDesc ="";
			
			Display=document.all("DisplayType").value;
			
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
				ToClientId= document.all("txtToClientDPID").value + document.all("txtClientTo").value;
				ToClientIdDesc = document.all("txtToClientDPID").value + document.all("txtClientTo").value;
			}
			else
			{
				ToClientId="NULL";
				ToClientIdDesc ="ALL";
			}
			if(document.all("txtClientName").value =="")
			{
				ClientName ="NULL";
			}
			else
			{
				ClientName =document.all("txtClientName").value;
			}
			if(document.all("txtBranchCode").value =="")
			{
				BranchCode ="NULL";
			}
			else
			{
				BranchCode =document.all("txtBranchCode").value;
			}
			if(document.all("txtMICRCode").value =="")
			{
				MICRCode ="NULL";
			}
			else
			{
				MICRCode =document.all("txtMICRCode").value;
			}
			
			if(document.all("txtBankAccctNo").value =="")
			{
				BankAcctNo ="NULL";
			}
			else
			{
				BankAcctNo =document.all("txtBankAccctNo").value;
			}
			
			if(document.all("txtConsumerCode").value =="")
			{
				ConsumerCode ="NULL";
			}
			else
			{
				ConsumerCode =document.all("txtConsumerCode").value;
			}
			
			if(document.all("txtECSDate").value =="dd/mm/yyyy")
			{
				ECSDate="NULL";
				ECSDateDesc="ALL";
			}
			else
			{
				ECSDate=document.all("txtECSDate").value;
				ECSDateDesc=document.all("txtECSDate").value;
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
			
			if(document.all("lstECSStatus").value != 0)
			{
				sStatus=document.all("lstECSStatus").value;
				sStatusDesc=document.all("lstECSStatus").options[document.all("lstECSStatus").selectedIndex].text;
			}
			else
			{
				sStatus="NULL";
				sStatusDesc="ALL"
			}
			
			xml1 += "<REQUEST>";
			xml1 += "<REPORT REPORTNAME=\"XYZ\" EXPORTTYPE=\"";
			if(ExpType=="EXCEL")
			{
				ExpType="EXCELRECORD";
			}
			xml1 +=ExpType;
			
			if(ExpType== "EXCELRECORD")
			{
				xml1 +="\" RPTNAME=\"RPT_AcctsRegisteredForECS_Excel.rpt\">";
			}
			else
			{
				xml1 +="\" RPTNAME=\"RPT_AcctsRegisteredForECS.rpt\">";
			}
			
			xml1 += "<PARAMETERS>";
			xml1 += "<PARAM NAME=\"@BranchCode\" VALUE=\"" + BranchCode + "\" TYPE=\"STRING\" SIZE=\"6\" />";
		    xml1 += "<PARAM NAME=\"@MICRCode\" VALUE=\"" + MICRCode + "\" TYPE=\"STRING\" SIZE=\"9\" />";
		    xml1 += "<PARAM NAME=\"@ClientIdFrom\" VALUE=\"" + FromClientId + "\" TYPE=\"STRING\" SIZE=\"16\" />";
			xml1 += "<PARAM NAME=\"@ClientIdTo\" VALUE=\"" + ToClientId + "\" TYPE=\"STRING\" SIZE=\"16\" />";
		    xml1 += "<PARAM NAME=\"@BankAcctNo\" VALUE=\"" + BankAcctNo + "\" TYPE=\"STRING\" SIZE=\"8\" />";
		    xml1 += "<PARAM NAME=\"@ClientName\" VALUE=\"" + ClientName + "\" TYPE=\"STRING\" SIZE=\"135\" />";
			xml1 += "<PARAM NAME=\"@RegDateFrom\" VALUE=\"" + ECSDate + "\" TYPE=\"DATETIME\" SIZE=\"8\" />";
			xml1 += "<PARAM NAME=\"@RegDateTo\" VALUE=\"" + ECSDateTo + "\" TYPE=\"DATETIME\" SIZE=\"8\" />";
			xml1 += "<PARAM NAME=\"@Status\" VALUE=\"" + sStatus + "\" TYPE=\"INT\" SIZE=\"4\" />";
			xml1 += "</PARAMETERS>";
			
			if(ExpType== "EXCELRECORD")
			{
			xml1 += "<FORMULAFIELDS>";
			xml1 += "</FORMULAFIELDS>";
			}
			else
			{
			xml1 += "<FORMULAFIELDS>";
			xml1 += "<FRMFLD NAME=\"sFClientId\" VALUE=\""+FromClientDesc+"\" />";
			xml1 += "<FRMFLD NAME=\"sTClientId\" VALUE=\""+ToClientIdDesc+"\" />";
			xml1 += "<FRMFLD NAME=\"sFRegDate\" VALUE=\""+ECSDateDesc+"\" />";
			xml1 += "<FRMFLD NAME=\"sTRegDate\" VALUE=\""+ECSDateToDesc+"\" />";
			xml1 += "<FRMFLD NAME=\"sStatus\" VALUE=\""+sStatusDesc+"\" />";
			xml1 += "</FORMULAFIELDS>";
			}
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
		document.all("txtToClientDPID").value = CdslDpId;
	}
	
		</script>
</HEAD>
	<body language="javascript" onload="InitializeMenuArea();body_onload();addhandlers(document.all)">
		<DIV style="LEFT: 50px; VISIBILITY: visible; WIDTH: 41.22%; POSITION: absolute; TOP: 5px; HEIGHT: 205px">
			<form id="FRM_RPT_AcctsRegisteredForECS" method="post" runat="server">
				<TABLE width="100%">
					<TR>
						<TD><asp:label id="lblTitle" runat="server" BackColor="Transparent" Width="416px" CssClass="pagetitle"> Accounts Registered for ECS </asp:label></TD>
					</TR>
					<TR>
						<TD><asp:label id="lblMessage" runat="server" Width="131px" CssClass="LabelError"></asp:label></TD>
					</TR>
				</TABLE>
				<TABLE id="Table1" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; WIDTH: 616px; BORDER-BOTTOM: 1px solid; HEIGHT: 156px"
					cellSpacing="0" cellPadding="1" width="616" border="0">
					<TR>
						<TD style="WIDTH: 127px; HEIGHT: 21px">Client ID From</TD>
						<TD style="WIDTH: 168px"><INPUT class="inputtext" id="txtFromClientDPID" style="WIDTH: 63px; HEIGHT: 20px" disabled readOnly type="text" maxLength="16" size="5" name="txtFromDPID" runat="server"><INPUT class="inputtext" id="txtClientIdFrom" style="WIDTH: 75px; HEIGHT: 20px" tabIndex="1"
								type="text" maxLength="8" onchange="addZerosToLeft(this);CopyTo(this.value,'txtClientTo');" size="7" name="txtClientIdFrom" runat="server">&nbsp;<INPUT class="InputButton" id="cmdFromSearchClient" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchClient_OnClick()"
								tabIndex="2" type="button" value="..." name="cmdFromSearchClient">&nbsp;</TD>
						<TD colSpan="3">To&nbsp; <INPUT class="inputtext" id="txtToClientDPID" style="WIDTH: 62px; HEIGHT: 20px" disabled readOnly type="text" maxLength="16" size="5" name="txtFromDPID" runat="server"><INPUT class="inputtext" id="txtClientTo" style="WIDTH: 75px; HEIGHT: 20px" tabIndex="3"
								type="text" maxLength="8" size="7" onchange="addZerosToLeft(this);" name="txtClientTo" runat="server">&nbsp;<INPUT class="InputButton" id="cmdToSearchClient" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchClientTo_OnClick()"
								tabIndex="4" type="button" value="..." name="cmdToSearchClient"></TD>
					</TR>
					<TR>
						<TD style="WIDTH: 127px; HEIGHT: 23px">Client Name</TD>
						<TD style="WIDTH: 116px" colSpan="4"><INPUT class="InputText" id="txtClientName" style="WIDTH: 378px; HEIGHT: 20px" tabIndex="5"
								type="text" maxLength="255" size="53" name="txtClientName" runat="server" WIDTH="134px" Height="20px"></TD>
					</TR>
					<TR>
						<TD style="WIDTH: 127px; HEIGHT: 23px">Branch Code</TD>
						<TD style="WIDTH: 168px"><INPUT class="inputtext" id="txtBranchCode" style="WIDTH: 128px; HEIGHT: 20px" tabIndex="6"
								type="text" maxLength="6" size="16" name="txtBranchCode" runat="server"></TD>
						<TD style="WIDTH: 105px"></TD>
						<TD></TD>
						<TD style="HEIGHT: 23px"></TD>
					</TR>
					<TR>
						<TD style="WIDTH: 127px; HEIGHT: 23px">MICR&nbsp;Code</TD>
						<TD style="WIDTH: 168px"><INPUT class="inputtext" id="txtMICRCode" style="WIDTH: 128px; HEIGHT: 20px" tabIndex="7"
								type="text" maxLength="9" size="16" name="txtMICRCode" runat="server"></TD>
						<TD style="WIDTH: 105px"></TD>
						<TD></TD>
						<TD style="HEIGHT: 23px"></TD>
					</TR>
					<TR>
						<TD style="WIDTH: 127px">Bank Acct No.</TD>
						<TD style="WIDTH: 168px"><INPUT class="inputtext" id="txtBankAccctNo" style="WIDTH: 128px; HEIGHT: 20px" tabIndex="8"
								type="text" maxLength="20" size="16" name="txtBankAccctNo" runat="server"></TD>
						<TD style="WIDTH: 105px"></TD>
						<TD><INPUT class="inputtext" id="txtConsumerCode" style="DISPLAY: none; WIDTH: 130px; HEIGHT: 20px" tabIndex="9"
								type="text" maxLength="10" size="16" name="txtConsumerCode" runat="server"></TD>
						<TD style="HEIGHT: 23px"></TD>
					</TR>
					<TR>
						<TD style="WIDTH: 127px">ECS Reg. Date From</TD>
						<TD style="WIDTH: 168px"><INPUT class="InputText" id="txtECSDate" style="WIDTH: 81px; HEIGHT: 20px" tabIndex="10"
								type="text" maxLength="10" size="10" value="dd/mm/yyyy" name="txtECSDate" runat="server">&nbsp;</TD>
						<TD style="WIDTH: 105px" colSpan="2">To&nbsp; <INPUT class="InputText" id="txtECSDateTo" style="WIDTH: 81px; HEIGHT: 20px" tabIndex="11"
								type="text" maxLength="10" size="10" value="dd/mm/yyyy" name="txtECSDateTo" runat="server"></TD>
					</TR>
					<TR>
						<TD style="WIDTH: 127px">ECS Status</TD>
						<TD style="WIDTH: 168px"><SELECT id="lstECSStatus" style="WIDTH: 130px" tabIndex="12" name="lstInstructionCode" runat="server">
<OPTION value="0" selected>ALL</OPTION>
<OPTION value="1001">Captured At BO</OPTION>
<OPTION value="1002">Released At BO</OPTION>
<OPTION value="1003">Canceled</OPTION>
<OPTION value="1004">Exported</OPTION>
<OPTION value="1006">Rejected by TPSL</OPTION>
<OPTION value="1007">Registered</OPTION>
<OPTION value="9008">Modified at BO</OPTION>
<OPTION value="9009">Modified Released</OPTION>
<OPTION value="9010">Modified Export</OPTION>
<OPTION value="9013">Deactivated at BO</OPTION>
<OPTION value="9014">Deactivation Released</OPTION>
<OPTION value="9015">Deactivation Export</OPTION>
<OPTION value="1013">Deactivated at TPSL</OPTION>
							</SELECT></TD>
						<TD style="WIDTH: 105px"></TD>
						<TD></TD>
					</TR>
					<TR>
						<TD align="right" colSpan="6"><INPUT id="txthdnDpmStatus" style="DISPLAY: none; WIDTH: 10px; HEIGHT: 19px" type="text"
								size="1" name="txthdnDpmStatus" runat="server"><INPUT id="HdnDpId" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								name="HdnDpId" runat="server"><INPUT id="hdnReportName" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" name="hdnBottomMargin" runat="server"><INPUT id="RptXml" style="WIDTH: 32px; HEIGHT: 19px" type="hidden" size="1" name="RptXml"
								runat="server"><INPUT id="ExportType" style="WIDTH: 19px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="PDF" name="ExportType" runat="server"><INPUT id="DisplayType" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="Y" name="DisplayType" runat="server"> <INPUT class="InputButton" id="cmdView" style="WIDTH: 88px; HEIGHT: 20px" onclick="return cmdView_onClick();"
								tabIndex="13" type="submit" value="View Report" name="cmdView" runat="server" accessKey="V">&nbsp;<INPUT class="InputButton" id="cmdConfig" style="WIDTH: 80px; HEIGHT: 20px" onclick="configOnclick();"
								tabIndex="14" type="button" value="Config" name="cmdConfig" accessKey="F">&nbsp;<INPUT class="inputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="C"
								onclick="ClearFilter()" tabIndex="15" type="button" value="Clear" name="cmdClear">
						</TD>
					</TR>
				</TABLE>
			</form>
		</DIV>
	</body>
</HTML>
