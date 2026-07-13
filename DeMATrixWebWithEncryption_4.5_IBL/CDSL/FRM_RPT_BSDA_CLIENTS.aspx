<%@ Page language="c#" Codebehind="FRM_RPT_BSDA_CLIENTS.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.FRM_RPT_BSDA_CLIENTS" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>BSDA CLIENT REPORT</title>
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
			document.all("txtBranch").value="";
			document.all("txtValuationDate").value="dd/mm/yyyy";
			document.all("txtExpiryFromDate").value="dd/mm/yyyy";
			document.all("txtExpiryToDate").value="dd/mm/yyyy";
			document.all("txtRegisteredOnForm").value="dd/mm/yyyy";
			document.all("txtRegisteredOnTo").value="dd/mm/yyyy";
			//document.all("optExpiredBSDAClient").checked=false;
			//document.all("optActiveBSDAClient").checked=false;
			//document.all("optActiveBSDAClientWithValuation").checked==false;
			document.all("txtClientIDFrom").value="";
			document.all("txtClientIDTo").value="";
 
		}
		function manageControls()
		{
			if(document.all("optBSDAEligibleClient").checked==true)
			{
				document.all("trValuationDate").style["display"]="inline";
				document.all("trRegistrationOn").style["display"]="none";
				document.all("trExpiryPeriod").style["display"]="none";
			}
			if(document.all("optExpiredBSDAClient").checked==true)
			{
				document.all("trValuationDate").style["display"]="none";
				document.all("trRegistrationOn").style["display"]="none";
				document.all("trExpiryPeriod").style["display"]="inline";
			}
			if(document.all("optActiveBSDAClient").checked==true)
			{
				document.all("trValuationDate").style["display"]="none";
				document.all("trRegistrationOn").style["display"]="inline";
				document.all("trExpiryPeriod").style["display"]="none";
			}
			if(document.all("optActiveBSDAClientWithValuation").checked==true)
			{
				document.all("trValuationDate").style["display"]="none";
				document.all("trRegistrationOn").style["display"]="inline";
				document.all("trExpiryPeriod").style["display"]="none";
			}
		}
		function cmdSearchBranch_onclick()
		{
		var oArg = null;
		var retVal = window.showModalDialog("FrameBranchHelpList.htm",oArg);			
		if (retVal != null)
			{				
				document.all("txtBranch").value =retVal.BranchCode;
			}
		}
		
		function addhandlers(f)
		{
			for(var i = 0; i < f.length; i++)
			{
				var e = f[i]; 
 				
 				if (e.name == "txtExpiryFromDate" || 
 				e.name == "txtExpiryToDate" || 
 				e.name == "txtRegisteredOnForm" || 
 				e.name == "txtRegisteredOnTo" || 
 				e.name == "txtValuationDate")
				{        
					e.onkeydown = new Function("date_onkeydown();");								
				}
				else if(e.name == "txtBranch")
				{
					e.onkeypress = new Function ("eventHandler('STRING')");	
				}
				else if(e.name == "txtClientIDFrom" || e.name == "txtClientIDTo" )
				{
					e.onkeypress = new Function ("eventHandler('NUMBER')");	
				}
				
			}  
			 return true ;
		}
	
	function searchFromClientID()
	{
		var retVal; 
		var oArg = null;
		retVal = window.showModalDialog("FrameBOClientHelpList.htm",oArg); 
		if(retVal != null)
		{
		 document.all("txtFromClientDPID").value=retVal.ClientId.substring(0,8);
		 document.all("txtClientIDFrom").value=retVal.ClientId.substring(8,16);
		}
	}
	function searchToClientID()
	{ 
		var retVal; 
		var oArg = null;
		retVal = window.showModalDialog("FrameBOClientHelpList.htm",oArg); 
		if(retVal != null)
		{
			document.all("txtToClientDPID").value=retVal.ClientId.substring(0,8);
			document.all("txtClientIDTo").value=retVal.ClientId.substring(8,16);
		}
	}
	
	function cmdView_onClick()
	{
		var sError = "";
		if((document.all("txtValuationDate").value =="dd/mm/yyyy") && (document.all("optBSDAEligibleClient").checked==true))
		{
				sError = sError + "Enter Valuation Date.\n";
		}
		
		if((document.all("txtExpiryFromDate").value =="dd/mm/yyyy") && (document.all("txtExpiryToDate").value =="dd/mm/yyyy") && (document.all("optExpiredBSDAClient").checked==true))
		{
				sError = sError + "Enter Expiry Date period.\n";
		}
		
		if((document.all("txtExpiryFromDate").value !="dd/mm/yyyy") && (document.all("txtExpiryToDate").value !="dd/mm/yyyy"))
		{
		
			if((isDate(document.all("txtExpiryFromDate").value,'dd/mm/yyyy')) && isDate(document.all("txtExpiryToDate").value,'dd/mm/yyyy'))	
			{
				var retValCompare = compareDates(document.all("txtExpiryFromDate").value,document.all("txtExpiryToDate").value);
				if(!retValCompare)
				{
					sError = sError + "From Expiry Date is greater than To Expiry Date.\n";
				}
			}
		}
		
		if ((document.all("txtExpiryFromDate").value =="dd/mm/yyyy") && (document.all("txtExpiryToDate").value !="dd/mm/yyyy"))
		{
			sError = sError +"Enter valid Expiry Date period range.\n";
		}
		if ((document.all("txtExpiryFromDate").value !="dd/mm/yyyy") && (document.all("txtExpiryToDate").value =="dd/mm/yyyy"))
		{
			sError = sError +"Enter valid Expiry Date period range.\n";
		}
		
		
		if((document.all("txtRegisteredOnTo").value =="dd/mm/yyyy") && (document.all("txtRegisteredOnTo").value =="dd/mm/yyyy") && (document.all("optActiveBSDAClient").checked==true))
		{
				sError = sError + "Enter Registered On Date period.\n";
		}
		
		if((document.all("txtRegisteredOnTo").value !="dd/mm/yyyy") && (document.all("txtRegisteredOnTo").value !="dd/mm/yyyy"))
		{
		
			if((isDate(document.all("txtRegisteredOnTo").value,'dd/mm/yyyy')) && isDate(document.all("txtRegisteredOnTo").value,'dd/mm/yyyy'))	
			{
				var retValCompare = compareDates(document.all("txtRegisteredOnTo").value,document.all("txtRegisteredOnTo").value);
				if(!retValCompare)
				{
					sError = sError + "From Registered On Date is greater than To Registered On Date.\n";
				}
			}
		}
		
		if ((document.all("txtRegisteredOnForm").value =="dd/mm/yyyy") && (document.all("txtRegisteredOnTo").value !="dd/mm/yyyy"))
		{
			sError = sError +"Enter valid Registered On range.\n";
		}
		if ((document.all("txtRegisteredOnForm").value !="dd/mm/yyyy") && (document.all("txtRegisteredOnTo").value =="dd/mm/yyyy"))
		{
			sError = sError +"Enter valid Registered On range.\n";
		}
		
		if (document.all("txtClientIDFrom").value=="" &&(document.all("optActiveBSDAClientWithValuation").checked==false))
		{
			sError = sError +"Enter From Client Id.\n";
		}
		if (document.all("txtClientIDTo").value =="" &&(document.all("optActiveBSDAClientWithValuation").checked==false))
		{
			sError = sError +"Enter To Client Id.\n";
		}
		if ((document.all("txtClientIDFrom").value !="") || (document.all("txtClientIDTo").value !=""))
		{
			if ((document.all("txtClientIDFrom").value*1 > document.all("txtClientIDTo").value*1))
				sError = sError +"From Client Id must not be greater than To Client Id.\n";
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
			var BSDAEligible="";
			var BSDAExpired="";
			var ValuationDate="";
			var FromDate="";
			var ToDate="";
			var Branch="";
			var FromClientID="";
			var ToClientID="";
			var ReportName="";
			var isExpiredBSDA="N"
						
			
			Display=document.all("DisplayType").value;
			
			if(document.all("txtValuationDate").value =="dd/mm/yyyy")
			{
				ValuationDate="NULL";
			}
			else
			{
				ValuationDate=document.all("txtValuationDate").value;
			}
			
			if(document.all("txtClientIDFrom").value =="" || document.all("txtClientIDTo").value =="")
			{
				FromClientID="NULL";
				ToClientID="NULL";
			}
			else
			{
				FromClientID=document.all("txtFromClientDPID").value + document.all("txtClientIDFrom").value;
				ToClientID=document.all("txtToClientDPID").value + document.all("txtClientIDTo").value;
			}
			if(document.all("optExpiredBSDAClient").checked)
			{
				if(document.all("txtExpiryFromDate").value =="dd/mm/yyyy" || document.all("txtExpiryToDate").value =="dd/mm/yyyy") 
				{  
					FromDate="NULL";
					ToDate="NULL";
				}
				else
				{ 
					FromDate=document.all("txtExpiryFromDate").value;
					ToDate=document.all("txtExpiryToDate").value;
				}
			}
			if(document.all("optActiveBSDAClient").checked  ||(document.all("optActiveBSDAClientWithValuation").checked==true))
			{
				if(document.all("txtRegisteredOnForm").value =="dd/mm/yyyy" || document.all("txtRegisteredOnTo").value =="dd/mm/yyyy")
				{
					FromDate="NULL";
					ToDate="NULL";
				}
				else
				{
					FromDate=document.all("txtRegisteredOnForm").value;
					ToDate=document.all("txtRegisteredOnTo").value;
				}
			}
			if(document.all("txtBranch").value =="")
			{
				Branch ="All";
			}
			else
			{
				Branch =document.all("txtBranch").value;
			}
			
			if(document.all("optBSDAEligibleClient").checked)
			{
				ReportName="RPT_BSDA_ELIGIBLE_CLIENTS.rpt";
			}
			else  //Same .Rpt is used for Expired BSDA Client and Active Bsda Client.
			{
				if(document.all("optExpiredBSDAClient").checked)
					isExpiredBSDA="Y";//For Expired BSDA Client
				else if(document.all("optActiveBSDAClient").checked)
					isExpiredBSDA="N";//For Active BSDA Client
				else if(document.all("optActiveBSDAClientWithValuation").checked)
					isExpiredBSDA="V";//For Active BSDA Client with Valuation between 50001 and 200000
					
				ReportName="RPT_EXPIRED_OR_ACTIVE_BSDA_CLIENTS.rpt";
			}
					
			xml1 += "<REQUEST>";
			xml1 += "<REPORT REPORTNAME=\"XYZ\" EXPORTTYPE=\"";
			if(ExpType=="EXCEL")
			{
				ExpType="EXCELRECORD";
			}
			xml1 +=ExpType;
			xml1 +="\" RPTNAME=\"" + ReportName +"\">";
			xml1 += "<PARAMETERS>";
			if(document.all("optBSDAEligibleClient").checked)
			{
				xml1 += "<PARAM NAME=\"@VALUATION_DATE\" VALUE=\"" + ValuationDate + "\" TYPE=\"DATETIME\" SIZE=\"8\" />";

			}
			else   
			{
				xml1 += "<PARAM NAME=\"@FROM_DATE\" VALUE=\"" + FromDate + "\" TYPE=\"DATETIME\" SIZE=\"8\" />";
				xml1 += "<PARAM NAME=\"@TO_DATE\" VALUE=\"" + ToDate + "\" TYPE=\"DATETIME\" SIZE=\"8\" />";
				xml1 += "<PARAM NAME=\"@EXPIRED_BSDA_CLIENTS\" VALUE=\"" + isExpiredBSDA + "\" TYPE=\"CHAR\" SIZE=\"1\" />";
			}
			//Common Parametors
			xml1 += "<PARAM NAME=\"@FROM_CLIENT_ID\" VALUE=\"" + FromClientID + "\" TYPE=\"DECIMAL\" SIZE=\"16\" />";
			xml1 += "<PARAM NAME=\"@TO_CLIENT_ID\" VALUE=\"" + ToClientID + "\" TYPE=\"DECIMAL\" SIZE=\"16\" />";
			xml1 += "<PARAM NAME=\"@BRANCH_CODE\" VALUE=\"" + Branch + "\" TYPE=\"VARCHAR\" SIZE=\"6\" />";
			xml1 += "</PARAMETERS>";
			
			xml1 += "<FORMULAFIELDS>";
			xml1 += "<FRMFLD NAME=\"a0\" VALUE=\""+address0+"\" />";
			xml1 += "<FRMFLD NAME=\"a1\" VALUE=\""+address1+"\" />";
			xml1 += "<FRMFLD NAME=\"a2\" VALUE=\""+address2+"\" />";
			xml1 += "<FRMFLD NAME=\"a3\" VALUE=\""+address3+"\" />";
			xml1 += "</FORMULAFIELDS>";
			
		    xml1 += "<DISPLAYSETTING TYPE=\""+Display+"\" />";
		    
			xml1 += "</REPORT>";
			xml1 += "</REQUEST>";
			//alert(xml1);
			document.all("Rptxml").value = escape(xml1);
			return true	;
	}
	function body_Load()
	{
		manageControls();
	}
	
		</script>
	</HEAD>
	<body language="javascript" onload="InitializeMenuArea();addhandlers(document.all);body_Load();">
		<DIV style="POSITION: absolute; WIDTH: 73.4%; HEIGHT: 163px; VISIBILITY: visible; TOP: 5px; LEFT: 50px">
			<form id="FRM_RPT_AMCRefund" method="post" runat="server">
				<TABLE width="100%">
					<TR>
						<TD><asp:label id="lblTitle" runat="server" CssClass="pagetitle" Width="416px" BackColor="Transparent"> BSDA Clients</asp:label></TD>
					</TR>
					<TR>
						<TD><asp:label id="lblMessage" runat="server" CssClass="LabelError" Width="690px"></asp:label></TD>
					</TR>
				</TABLE>
				<TABLE id="Table1" style="BORDER-BOTTOM: 1px solid; BORDER-LEFT: 1px solid; WIDTH: 776px; HEIGHT: 239px; BORDER-TOP: 1px solid; BORDER-RIGHT: 1px solid"
					cellSpacing="0" cellPadding="1" width="776" border="0">
					<TR>
						<TD width="100%" colSpan="5"><INPUT id="optBSDAEligibleClient" style="WIDTH: 16px; HEIGHT: 20px" onclick="manageControls();"
								tabIndex="1" type="radio" CHECKED value="optBSDAEligibleClient" name="optBSDA" runat="server">&nbsp;Clients 
							Eligible for BSDA i.e. whose valuation is less than Rs. 200000 but not yet 
							opted for BSDA</TD>
					</TR>
					<TR>
						<TD width="100%" colSpan="5"><INPUT id="optExpiredBSDAClient" style="WIDTH: 16px; HEIGHT: 20px" onclick="manageControls();"
								tabIndex="2" type="radio" value="optExpiredBSDAClient" name="optBSDA" runat="server">&nbsp;Expired 
							BSDA flag - BSDA clients whose valuation is above Rs. 200000</TD>
					</TR>
					<TR>
						<TD width="100%" colSpan="5"><INPUT id="optActiveBSDAClient" style="WIDTH: 16px; HEIGHT: 20px" onclick="manageControls();"
								tabIndex="3" type="radio" value="optActiveBSDAClient" name="optBSDA" runat="server">&nbsp;Clients 
							switched/Registered to BSDA</TD>
					</TR>
					<TR>
						</TD>
						<TD style="WIDTH: 100%; HEIGHT: 23px" colSpan="5"><INPUT id="optActiveBSDAClientWithValuation" style="WIDTH: 16px; HEIGHT: 20px" onclick="manageControls();"
								tabIndex="3" type="radio" value="optActiveBSDAClientWithValuation" name="optBSDA" runat="server">&nbsp;Clients 
							switched/Registered to BSDA with Valuation between Rs. 50001 and 200000</TD>
					</TR>
					<TR id="trValuationDate">
						<TD style="WIDTH: 96px; HEIGHT: 23px">Valuation Date</TD>
						<TD style="WIDTH: 194px"><INPUT class="inputtext" id="txtValuationDate" style="WIDTH: 78px; HEIGHT: 20px" tabIndex="4"
								maxLength="10" value="dd/mm/yyyy" name="txtValuationDate" runat="server"><FONT color="#ff0000">*</FONT></TD>
						<TD style="WIDTH: 18px"></TD>
						<TD style="WIDTH: 194px"><FONT color="red"></FONT></TD>
						<TD style="WIDTH: 223px"></TD>
					</TR>
					<TR id="trExpiryPeriod">
						<TD style="WIDTH: 96px; HEIGHT: 23px">Expiry Period From</TD>
						<TD style="WIDTH: 194px"><INPUT class="inputtext" id="txtExpiryFromDate" style="WIDTH: 78px; HEIGHT: 20px" tabIndex="4"
								maxLength="10" value="dd/mm/yyyy" name="txtExpiryFromDate" runat="server"></TD>
						<TD style="WIDTH: 19px">To</TD>
						<TD style="WIDTH: 194px"><INPUT class="inputtext" id="txtExpiryToDate" style="WIDTH: 78px; HEIGHT: 20px" tabIndex="5"
								maxLength="10" value="dd/mm/yyyy" name="txtExpiryToDate" runat="server"><FONT color="#ff0000">*</FONT></TD>
						<TD style="WIDTH: 223px"></TD>
					</TR>
					<TR id="trRegistrationOn">
						<TD style="WIDTH: 96px; HEIGHT: 23px">Registered On From</TD>
						<TD style="WIDTH: 194px"><INPUT class="inputtext" id="txtRegisteredOnForm" style="WIDTH: 78px; HEIGHT: 20px" tabIndex="4"
								maxLength="10" value="dd/mm/yyyy" name="txtRegisteredOnForm" runat="server"></TD>
						<TD style="WIDTH: 19px">To</TD>
						<TD style="WIDTH: 194px"><INPUT class="inputtext" id="txtRegisteredOnTo" style="WIDTH: 78px; HEIGHT: 20px" tabIndex="5"
								maxLength="10" value="dd/mm/yyyy" name="txtRegisteredOnTo" runat="server"><FONT color="#ff0000"></FONT></TD>
						<TD style="WIDTH: 223px"></TD>
					</TR>
					<TR>
						<TD style="WIDTH: 96px; HEIGHT: 23px">Client Id From</TD>
						<TD style="WIDTH: 194px"><INPUT class="inputtext" id="txtFromClientDPID" style="WIDTH: 79px; HEIGHT: 20px" readOnly
								maxLength="8" size="6" name="txtFromDPID" runat="server"><INPUT class="InputText" id="txtClientIDFrom" style="WIDTH: 78px; HEIGHT: 20px" tabIndex="6"
								maxLength="8" onchange="addZerosToLeft(this);CopyTo(this.value,'txtClientIDTo');" size="7" name="txtClientIDFrom" runat="server">&nbsp;<INPUT class="InputButton" id="cmdSearchFromClientID" style="WIDTH: 20px; HEIGHT: 20px"
								onclick="searchFromClientID();" tabIndex="7" type="button" value="..." name="cmdSearchFromClientID" runat="server"></TD>
						<TD style="WIDTH: 18px">To</TD>
						<TD style="WIDTH: 194px"><INPUT class="inputtext" id="txtToClientDPID" style="WIDTH: 79px; HEIGHT: 20px" readOnly
								maxLength="8" size="7" name="txtToClientDPID" runat="server"><INPUT class="InputText" id="txtClientIDTo" style="WIDTH: 78px; HEIGHT: 20px" tabIndex="6"
								maxLength="8" size="7" name="txtClientIDTo" runat="server">&nbsp;<INPUT class="InputButton" id="cmdSearchToClientID" style="WIDTH: 20px; HEIGHT: 20px" onclick="searchToClientID();"
								tabIndex="7" type="button" value="..." name="cmdSearchToClientID" runat="server"><FONT color="#ff0000"></FONT></TD>
						<TD style="WIDTH: 223px"></TD>
					</TR>
					<TR>
						<TD style="WIDTH: 96px; HEIGHT: 25px">Branch</TD>
						<TD style="WIDTH: 194px; HEIGHT: 25px"><INPUT class="InputText" id="txtBranch" style="WIDTH: 78px; HEIGHT: 20px" tabIndex="6"
								maxLength="6" size="7" name="txtBranch" runat="server">&nbsp;<INPUT class="InputButton" id="cmdSearchBranch" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchBranch_onclick();"
								tabIndex="7" type="button" value="..." name="cmdSearchBranch" runat="server"></TD>
						<TD style="WIDTH: 19px; HEIGHT: 25px"></TD>
						<TD style="WIDTH: 194px; HEIGHT: 25px">&nbsp;</TD>
						<TD style="WIDTH: 223px; HEIGHT: 25px"></TD>
					</TR>
					<TR>
						<TD style="WIDTH: 96px; HEIGHT: 28px"></TD>
						<TD style="WIDTH: 194px; HEIGHT: 28px"></TD>
						<TD style="WIDTH: 19px; HEIGHT: 28px"></TD>
						<TD style="WIDTH: 194px; HEIGHT: 28px"></TD>
						<TD style="HEIGHT: 28px"></TD>
					</TR>
					<TR>
						<TD style="WIDTH: 500px" align="right" colSpan="4"><INPUT id="DisplayType" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="Y" name="DisplayType" runat="server"><INPUT id="ExportType" style="WIDTH: 19px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="PDF" name="ExportType" runat="server"><INPUT id="RptXml" style="WIDTH: 32px; HEIGHT: 19px" type="hidden" size="1" name="RptXml"
								runat="server"><INPUT id="hdnReportName" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" name="hdnBottomMargin" runat="server"><INPUT id="HdnDpId" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								name="HdnDpId" runat="server">
						</TD>
						<TD align="right"><INPUT class="InputButton" id="cmdView" style="WIDTH: 88px; HEIGHT: 20px" accessKey="v"
								onclick="return cmdView_onClick();" tabIndex="12" type="submit" value="View Report" name="cmdView"
								runat="server"><INPUT class="InputButton" id="cmdConfig" style="WIDTH: 80px; HEIGHT: 20px" accessKey="f"
								onclick="configOnclick();" tabIndex="13" type="button" value="Config" name="cmdConfig"><INPUT class="inputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="C"
								onclick="ClearFilter()" tabIndex="14" type="button" value="Clear" name="cmdClear"></TD>
					</TR>
				</TABLE>
			</form>
		</DIV>
	</body>
</HTML>
