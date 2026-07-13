<%@ Page language="c#" Codebehind="FRM_RPT_INS_PledgeConfirmations.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.FRM_RPT_INS_PledgeConfirmations" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>FRM_RPT_INS_PledgeConfirmations</title>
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
			document.all("txtISINNo").value="";
			document.all("txtDPId").value="";
			document.all("txtConfirmationDateFrom").value="dd/mm/yyyy";
			document.all("txtConfirmationDateTo").value="dd/mm/yyyy";
			document.all("txtFromReqDate").value="dd/mm/yyyy";
			document.all("txtReqDateTo").value="dd/mm/yyyy";
			document.all("lstStatus").selectedIndex=0;
			document.all("OptAll").checked=true;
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
				else  if (e.name == "txtFromReqDate" || e.name == "txtReqDateTo" || e.name =="txtConfirmationDateFrom" || e.name == "txtConfirmationDateTo")
				{        
					e.onkeydown = new Function("date_onkeydown();");								
				}
				else if(e.name == "txtISINNo")
				{
					e.onkeypress = new Function ("eventHandler('ISIN')");	
				}
				else if(e.name == "txtDPId")
				{
					e.onkeypress = new Function ("eventHandler('STRING')");	
				}
				
			}  
			 return true ;
		}
	function cmdSearchDPId_Onclick()
	{
		var retVal; 
		retVal = window.showModalDialog("FrameDPIdHelpList.htm"); 					
		if (retVal!=null)
		{
			document.all("txtDPId").value=retVal.DPId ;
		}
	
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
		if ((document.all("txtConfirmationDateFrom").value =="dd/mm/yyyy")  && (document.all("txtConfirmationDateTo").value =="dd/mm/yyyy"))
		{
			sError = sError + "Enter Confirmation Date range.\n";
		}
		if ((document.all("txtConfirmationDateFrom").value !="dd/mm/yyyy")  && (document.all("txtConfirmationDateTo").value !="dd/mm/yyyy"))
		{
			if(!compareDates(document.all("txtConfirmationDateFrom").value,document.all("txtConfirmationDateTo").value))
			{
				sError = sError +"To Confirmation Date Must be Greater than From Date \n";
			}
		}
		if ((document.all("txtFromReqDate").value !="dd/mm/yyyy") && (document.all("txtReqDateTo").value !="dd/mm/yyyy"))
		{
			if(!compareDates(document.all("txtFromReqDate").value,document.all("txtReqDateTo").value))
			{
				sError = sError +"To Request Date Must be Greater than From Date \n";
			}
		}
		if ((document.all("txtFromReqDate").value =="dd/mm/yyyy") && (document.all("txtReqDateTo").value !="dd/mm/yyyy"))
		{
			sError = sError +"Enter valid Request Date range.\n";
		}
		if ((document.all("txtFromReqDate").value !="dd/mm/yyyy") && (document.all("txtReqDateTo").value =="dd/mm/yyyy"))
		{
			sError = sError +"Enter valid Request Date range.\n";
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
			var TClientId="";
			var ISIN="";
			var ISINDesc="";
			var ReqDateFrom="";
			var ReqDateFromDesc="";
			var ReqDateToDesc="";
			var ReqDateTo="";
			var ConfirmationDateFrom="";
			var ConfirmationDateTo="";
			var ConfDateFromDesc="";
			var ConfDateToDesc="";
			var Status="";
			var FClientDesc="";
			var TClientDesc="";
			
			Display=document.all("DisplayType").value;
			//alert(document.all("HdnDpId").value);
			if(document.all("txtDPId").value!="")
			{
				DPID =document.all("txtDPId").value;
			}
			else
			{
				DPID ="NULL";
			}
			
			if(document.all("OptAll").checked==true)
			{
				Type="ALL";
				TypeDesc="ALL";
			}
			else if(document.all("OptPledgeInitiation").checked==true)
			{
				Type="INI";
				TypeDesc="Pledge Initiation Confirmation";
			}
			else
			{
				Type="CON";
				TypeDesc="Pledge Closure Confirmation";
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
			
			if(document.all("txtFromReqDate").value =="dd/mm/yyyy")
			{
				ReqDateFrom="NULL";
				ReqDateFromDesc="ALL";
			}
			else
			{
				ReqDateFrom=document.all("txtFromReqDate").value;
				ReqDateFromDesc=document.all("txtFromReqDate").value;
			}
			if(document.all("txtReqDateTo").value =="dd/mm/yyyy")
			{
				ReqDateTo="NULL";
				ReqDateToDesc="ALL";
			}
			else
			{
				ReqDateTo=document.all("txtReqDateTo").value;
				ReqDateToDesc =document.all("txtReqDateTo").value;
			}
			
			if(document.all("txtConfirmationDateFrom").value =="dd/mm/yyyy")
			{
				ConfirmationDateFrom="NULL";
				ConfDateFromDesc ="ALL";
			}
			else
			{
				ConfirmationDateFrom=document.all("txtConfirmationDateFrom").value;
				ConfDateFromDesc=document.all("txtConfirmationDateFrom").value;
			}
			
			if(document.all("txtConfirmationDateTo").value =="dd/mm/yyyy")
			{
				ConfirmationDateTo="NULL";
				ConfDateToDesc="ALL";
			}
			else
			{
				ConfirmationDateTo=document.all("txtConfirmationDateTo").value;
				ConfDateToDesc=document.all("txtConfirmationDateTo").value;
			}
			
			if(document.all("lstStatus").value=="A")
			{
				Status="NULL";
			}
			else
			{
				Status=document.all("lstStatus").value
			}
			
			
			xml1 += "<REQUEST>";
			xml1 += "<REPORT REPORTNAME=\"XYZ\" EXPORTTYPE=\"";
			if(ExpType=="EXCEL")
			{
				ExpType="EXCELRECORD";
			}
			xml1 +=ExpType;
			xml1 +="\" RPTNAME=\"Rpt_INS_Pledgeconfirmations.rpt\">";
			xml1 += "<PARAMETERS>";
		    xml1 += "<PARAM NAME=\"@TYPE\" VALUE=\"" + Type + "\" TYPE=\"STRING\" SIZE=\"3\" />";
		    xml1 += "<PARAM NAME=\"@DPID\" VALUE=\"" + DPID + "\" TYPE=\"STRING\" SIZE=\"8\" />";
			xml1 += "<PARAM NAME=\"@FROM_CLIENT_ID\" VALUE=\"" + FClientId + "\" TYPE=\"INT\" SIZE=\"50\" />";
		    xml1 += "<PARAM NAME=\"@TO_CLIENT_ID\" VALUE=\"" + TClientId + "\" TYPE=\"INT\" SIZE=\"50\" />";
		    xml1 += "<PARAM NAME=\"@ISIN\" VALUE=\"" + ISIN + "\" TYPE=\"STRING\" SIZE=\"12\" />";
		    xml1 += "<PARAM NAME=\"@REQ_FROM_DATE\" VALUE=\"" + ReqDateFrom + "\" TYPE=\"DATETIME\" SIZE=\"8\" />";
			xml1 += "<PARAM NAME=\"@REQ_TO_DATE\" VALUE=\"" + ReqDateTo + "\" TYPE=\"DATETIME\" SIZE=\"8\" />";
			xml1 += "<PARAM NAME=\"@CONF_FROM_DATE\" VALUE=\"" + ConfirmationDateFrom + "\" TYPE=\"DATETIME\" SIZE=\"8\" />";
			xml1 += "<PARAM NAME=\"@CONF_TO_DATE\" VALUE=\"" + ConfirmationDateTo + "\" TYPE=\"DATETIME\" SIZE=\"8\" />";
			xml1 += "<PARAM NAME=\"@STATUS\" VALUE=\"" + Status + "\" TYPE=\"STRING\" SIZE=\"3\" />";
			xml1 += "</PARAMETERS>";
			xml1 += "<FORMULAFIELDS>";
			xml1 += "<FRMFLD NAME=\"a0\" VALUE=\""+address0+"\" />";
			xml1 += "<FRMFLD NAME=\"a1\" VALUE=\""+address1+"\" />";
			xml1 += "<FRMFLD NAME=\"a2\" VALUE=\""+address2+"\" />";
			xml1 += "<FRMFLD NAME=\"a3\" VALUE=\""+address3+"\" />";
			xml1 += "<FRMFLD NAME=\"sFClientId\" VALUE=\""+FClientDesc+"\" />";
			xml1 += "<FRMFLD NAME=\"sTClientId\" VALUE=\""+TClientDesc+"\" />";
			xml1 += "<FRMFLD NAME=\"sISIN\" VALUE=\""+ISINDesc+"\" />";
			//xml1 += "<FRMFLD NAME=\"sReqDateFrom\" VALUE=\""+ReqDateFromDesc+"\" />";
			//xml1 += "<FRMFLD NAME=\"sReqDateTo\" VALUE=\""+ReqDateToDesc+"\" />";
			xml1 += "<FRMFLD NAME=\"sConfDateFrom\" VALUE=\""+ConfDateFromDesc+"\" />";
			xml1 += "<FRMFLD NAME=\"sConfDateTo\" VALUE=\""+ConfDateToDesc+"\" />";
			xml1 += "<FRMFLD NAME=\"sType\" VALUE=\""+TypeDesc+"\" />";
			xml1 += "</FORMULAFIELDS>";
		    xml1 += "<DISPLAYSETTING TYPE=\""+Display+"\" />";
			xml1 += "</REPORT>";
			xml1 += "</REQUEST>";
			//alert(xml1);
			document.all("Rptxml").value = escape(xml1);
			return true	;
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
	function BodyOnLoad()
	{
		document.all("trReqDate").style.display="none";
		document.all("trStatus").style.display="none";
		
	
	}
	
		</script>
	</HEAD>
	<body language="javascript" onload="InitializeMenuArea();addhandlers(document.all); BodyOnLoad();">
		<DIV style="LEFT: 50px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 5px">
			<form id="FRM_RPT_INS_PledgeConfirmations" method="post" runat="server">
				<TABLE width="100%">
					<TR>
						<TD><asp:label id="lblTitle" runat="server" CssClass="pagetitle" Width="416px" BackColor="Transparent"> Pledge Confirmations Requested from other DP</asp:label></TD>
					</TR>
					<TR>
						<TD><asp:label id="lblMessage" runat="server" CssClass="LabelError" Width="131px"></asp:label></TD>
					</TR>
				</TABLE>
				<TABLE id="Table1" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; WIDTH: 632px; BORDER-BOTTOM: 1px solid; HEIGHT: 114px"
					cellSpacing="0" cellPadding="1" width="632" border="0">
					<TR>
						<TD style="WIDTH: 143px; HEIGHT: 36px">Confirmation Type</TD>
						<TD colSpan="4"><INPUT id="OptAll" tabIndex="1" type="radio" CHECKED value="OptAll" name="OptDisplay" runat="server">All&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
							<INPUT id="OptPledgeInitiation" tabIndex="2" type="radio" value="OptPledgeInitiation" name="OptDisplay"
								runat="server"> Pledge Initiation confirmation&nbsp;<INPUT id="OptPledgeConfirmation" tabIndex="3" type="radio" value="OptPledgeConfirmation"
								name="OptDisplay" runat="server">Pledge Closure confirmation</TD>
					</TR>
					<TR>
						<TD style="WIDTH: 143px; HEIGHT: 23px">Client Id From</TD>
						<TD style="WIDTH: 129px; HEIGHT: 23px"><INPUT class="inputText" id="txtFromClientId" style="WIDTH: 96px; HEIGHT: 20px" tabIndex="4"
								type="text" maxLength="8" onchange="CopyTo(this.value,'txtToClientId')" size="10" name="txtFromClientId" runat="server">&nbsp;<BUTTON class="InputButton" id="cmdClientIDFrom" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdClientIDFrom_Onclick();"
								tabIndex="5" name="cmdClientIDFrom" type="button" runat="server" value="...">...</BUTTON></TD>
						<TD style="WIDTH: 30px; HEIGHT: 23px">To</TD>
						<TD style="WIDTH: 165px; HEIGHT: 23px"><INPUT class="inputText" id="txtToClientId" style="WIDTH: 96px; HEIGHT: 20px" tabIndex="6"
								type="text" maxLength="8" size="8" name="txtToClientId" runat="server">&nbsp;<BUTTON class="InputButton" id="cmdClientIDTo" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdClientIDTo_Onclick();"
								tabIndex="7" name="cmd" type="button" runat="server" value="...">...</BUTTON></TD>
						<TD style="HEIGHT: 23px">&nbsp;
						</TD>
						<TD style="HEIGHT: 23px"></TD>
					</TR>
					<TR>
						<TD style="WIDTH: 143px; HEIGHT: 25px">ISIN</TD>
						<TD style="WIDTH: 129px; HEIGHT: 25px"><INPUT class="InputText" id="txtISINNo" style="WIDTH: 96px; HEIGHT: 20px" tabIndex="8"
								type="text" maxLength="12" size="10" name="txtISINNo" runat="server" WIDTH="134px" Height="20px">&nbsp;<BUTTON class="InputButton" id="cmdSearchISIN" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchISIN_Onclick();"
								tabIndex="9" name="cmd" type="button" runat="server" value="...">...</BUTTON></TD>
						<TD style="WIDTH: 30px; HEIGHT: 25px"></TD>
						<TD style="WIDTH: 165px; HEIGHT: 25px"></TD>
						<TD style="WIDTH: 118px; HEIGHT: 25px"></TD>
						<TD style="HEIGHT: 25px"></TD>
					</TR>
					<TR>
						<TD style="WIDTH: 143px; HEIGHT: 25px">Other DP ID</TD>
						<TD style="WIDTH: 129px; HEIGHT: 25px"><INPUT class="InputText" id="txtDPId" style="WIDTH: 96px; HEIGHT: 20px" type="text" maxLength="8"
								size="10" name="txtDPId" runat="server" Height="20px" WIDTH="137" tabIndex="10">&nbsp;<BUTTON class="InputButton" id="cmdSearchDPId" style="WIDTH: 20px; HEIGHT: 20px" accessKey="S"
								onclick="cmdSearchDPId_Onclick();" type="button" runat="server" tabIndex="11">...</BUTTON></TD>
						<TD style="WIDTH: 30px; HEIGHT: 25px"></TD>
						<TD style="WIDTH: 165px; HEIGHT: 25px"></TD>
						<TD style="WIDTH: 118px; HEIGHT: 25px"></TD>
						<TD style="HEIGHT: 25px"></TD>
					</TR>
					<TR id="trReqDate">
						<TD style="WIDTH: 143px; HEIGHT: 25px">Request Date From</TD>
						<TD style="WIDTH: 129px; HEIGHT: 25px"><INPUT class="inputtext" id="txtFromReqDate" style="WIDTH: 78px; HEIGHT: 20px" tabIndex="12"
								type="text" maxLength="10" value="dd/mm/yyyy" name="txtFromReqDate" runat="server"></TD>
						<TD style="WIDTH: 30px; HEIGHT: 25px">To</TD>
						<TD style="WIDTH: 165px; HEIGHT: 25px"><INPUT class="inputtext" id="txtReqDateTo" style="WIDTH: 78px; HEIGHT: 20px" tabIndex="13"
								type="text" maxLength="10" value="dd/mm/yyyy" name="txtReqDateTo" runat="server"></TD>
						<TD style="WIDTH: 118px; HEIGHT: 25px"></TD>
						<TD style="HEIGHT: 25px"></TD>
					</TR>
					<TR>
						<TD style="WIDTH: 143px; HEIGHT: 25px">Confirmation Date From</TD>
						<TD style="WIDTH: 129px; HEIGHT: 25px"><INPUT class="inputtext" id="txtConfirmationDateFrom" style="WIDTH: 78px; HEIGHT: 20px"
								tabIndex="14" type="text" maxLength="10" value="dd/mm/yyyy" name="txtConfirmationDateFrom" runat="server">
							<asp:label id="Label2" runat="server" ForeColor="Red">*</asp:label></TD>
						<TD style="WIDTH: 30px; HEIGHT: 25px">To</TD>
						<TD style="WIDTH: 165px; HEIGHT: 25px"><INPUT class="inputtext" id="txtConfirmationDateTo" style="WIDTH: 78px; HEIGHT: 20px" tabIndex="15"
								type="text" maxLength="10" value="dd/mm/yyyy" name="txtConfirmationDateTo" runat="server">
							<asp:label id="Label1" runat="server" ForeColor="Red">*</asp:label></TD>
						<TD style="WIDTH: 118px; HEIGHT: 25px"></TD>
						<TD style="HEIGHT: 25px"></TD>
					</TR>
					<TR id="trStatus">
						<TD style="WIDTH: 143px; HEIGHT: 33px">Status</TD>
						<TD style="WIDTH: 129px; HEIGHT: 33px"><SELECT id="lstStatus" style="WIDTH: 112px; HEIGHT: 17px" tabIndex="16" name="cboActionStatus"
								runat="server">
								<OPTION value="A" selected>All</OPTION>
							</SELECT></TD>
						<TD style="WIDTH: 30px; HEIGHT: 33px"></TD>
						<TD style="WIDTH: 165px; HEIGHT: 33px"></TD>
						<TD style="WIDTH: 118px; HEIGHT: 33px"></TD>
						<TD style="HEIGHT: 32px"></TD>
					</TR>
					<TR>
						<TD align="right" colSpan="6"><INPUT id="HdnDpId" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								name="HdnDpId" runat="server"><INPUT id="hdnReportName" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" name="hdnBottomMargin" runat="server"><INPUT id="RptXml" style="WIDTH: 32px; HEIGHT: 19px" type="hidden" size="1" name="RptXml"
								runat="server"><INPUT id="ExportType" style="WIDTH: 19px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="PDF" name="ExportType" runat="server"><INPUT id="DisplayType" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="Y" name="DisplayType" runat="server"> <INPUT class="InputButton" id="cmdView" style="WIDTH: 88px; HEIGHT: 20px" onclick="return cmdView_onClick();"
								tabIndex="17" type="submit" value="View Report" name="cmdView" runat="server" accessKey="V">&nbsp;<INPUT class="InputButton" id="cmdConfig" style="WIDTH: 80px; HEIGHT: 20px" onclick="configOnclick();"
								tabIndex="18" type="button" value="Config" name="cmdConfig" accessKey="F">&nbsp;<INPUT class="inputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="C"
								onclick="ClearFilter()" tabIndex="19" type="button" value="Clear" name="cmdClear">
						</TD>
					</TR>
				</TABLE>
			</form>
		</DIV>
	</body>
</HTML>
