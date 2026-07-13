<%@ Page language="c#" Codebehind="FRM_RPT_TransactionHolding.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.Reports.FRM_RPT_TransactionHolding" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>FRM_RPT_TransactionHolding</title>
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
		<script language="javascript">
	
	// Clear control values.
		function cmdClear_onClick()
		{
		 document.all("txtFromClientId").value="";
		 document.all("txtToClientId").value="";
		 document.all("chkSkipDemat").checked=false;		 
		 document.all("txtPAN").value="";
		 document.all("lstAcType").selectedIndex = 0		 
		 document.all("txtBranch").value="";
		 document.all("txtBranchName").value="";
		 document.all("txtGroupId").value="";
		 document.all("txtGroupName").value="";
		 document.all("txtIsinNo").value="";
		 document.all("txtZoneCode").value="";
		 document.all("txtZoneName").value="";
		 document.all("optZone").checked = true;
		 document.all("optClientsAll").checked = true;			 
		 
		}
	// Option ISIN 
		function optISIN_OnClick()
		{
			if(document.all("optISIN").checked == true)
			{					
				document.all("txtIsinNo").disabled = false;		
				document.all("cmdSearchISIN").disabled = false;	
			}
			else
			{
				document.all("txtIsinNo").disabled = true;		
				document.all("cmdSearchISIN").disabled = true;		
			}
			
		}
	// Option ISIN 
		function optZone_OnClick()
		{			
			if(document.all("optZone").checked == true)
			{	
				document.all("txtIsinNo").disabled = true;		
				document.all("cmdSearchISIN").disabled = true;						
			}
			else
			{
				document.all("txtIsinNo").disabled = false;		
				document.all("cmdSearchISIN").disabled = false;		
			}
		}
	// Configure Settings.		
		function configOnclick()
		{
			var oArg = new Object();
			var oArgType= new Object();	
			if(document.all("chkTextFile").checked)
			{	 				
				oArg.topMargin = document.all("hdnTopMargin").value 
				oArg.leftMargin = document.all("hdnLeftMargin").value  
				oArg.colPerLine = document.all("hdnCharsPerRow").value 
				oArg.linesPerPage  = document.all("hdnLinesPerPage").value  
				oArg.bottomMargin = document.all("hdnBottomMargin").value ;				
				oArg.RightMargin = document.all("hdnRightMargin").value ;
				oArg.formFeed = document.all("hdnFormFeed").value  ;								
				oArg.DisplayType= document.all("DisplayType").value;
				if (document.all("hdnPrintedStny").checked)
					oArg.printedStationary   =  "Y";
				else 
					oArg.printedStationary   =  "N";				
				oArg.topMarginMax  = 10;
				oArg.leftMarginMax = 10;			
				
				oArg.colPerLineMin = 85; 
				oArg.linesPerPageMin = 70 ;								
				oArg.topMarginMin  = 0;
				oArg.leftMarginMin = 0;							
				var oRetValue = window.showModalDialog("../core/POP_RPT_Config.aspx",oArg,"dialogWidth:400px;dialogHeight:300px");				
				document.all("DisplayType").value=oRetValue.DisplayType ;	
			}
			else
			{
				oArgType.ExportType=document.all("ExportType").value;
				var oReturnValue= window.showModalDialog("../nsdl/RPT_ExportType.aspx",oArgType,"dialogWidth:400px;dialogHeight:300px");
				SetReportConfig(oRetValue);
				document.all("ExportType").value= oReturnValue.ExportType;
				document.all("DisplayType").value= oReturnValue.Download;
			}								  								
		}
	// Validate Input Values txtBranch	 txtGroupId	 txtZoneCode
		function addhandlers(f)
		{
			for(var i = 0; i < f.length; i++)
			{
				var e = f[i];				      
				if (e.name == "txtFromClientId" 
					|| e.name == "txtToClientId" 
					|| e.name == "txtBranch"
					|| e.name == "txtGroupId"					
					)
				{   
					e.onkeypress = new Function ("eventHandler('NUMBER')");		
				}        
				else if (e.name == "txtHoldDate")
				{   
					e.onkeydown = new Function("date_onkeydown();");
				} 
				else if(e.name == "txtPAN")
				{
					e.onkeypress = new Function ("eventHandler('PAN','')") ;
				}  
				else if(e.name == "txtZoneCode")
				{
					var genericMask  = 	"`-_./!#$%^&*\\';:()~{}<>[]\\\\?+=|\"@";										   
					e.onkeypress = new Function ("eventHandler('STRING','" + genericMask + "')");		
				}     
			}
			return true;
		}
	// Search Client	
		function cmdSearchClient_OnClick(Dest,Type)
		{ 
			var retVal; 
			var oArg = new Object();
			if (Type != "CM") 
				Type = "NonCM";
			oArg.AcctType=Type;
			retVal = window.showModalDialog("FrameBOClientHelpList.htm",oArg); 
			if (retVal != null && Dest == "FROM")
				document.all("txtFromClientId").value=retVal.ClientId.substring(8,16);
			else if (retVal != null && Dest == "TO")
				document.all("txtToClientId").value=retVal.ClientId.substring(8,16);
			return;
		}
	// Search Branch 
		function cmdSearchBranch_onclick()
		{
		var oArg = null;
		var retVal = window.showModalDialog("./FrameBranchHelpList.htm",oArg);			
		if (retVal != null)
			{			
				document.all("txtBranch").value =retVal.BranchCode;
				document.all("txtBranchName").value =retVal.BranchName;
			}
		}
	// Search Group
		function cmdGroupIdSearch_onclick()
		{
			var oArg = null;
			var retVal = window.showModalDialog("./FrameGroupHelpList.htm",oArg);			
			if (retVal != null)
			{						
				document.all("txtGroupId").value = retVal.GroupId;
				document.all("txtGroupName").value = retVal.GroupName;		
			}
		}
	// Search ISIN
		function cmdSearchISIN_Onclick()
		{
			var retVal; 
			retVal = window.showModalDialog("./FrameISINHelpList.htm"); 
			if (retVal != null)
			{
				document.all("txtIsinNo").value=retVal.Isin;
			}
			return;
		}
	// Search Zone
		function cmdSearchZone_OnClick()
		{
			var oArg = null;
			var retVal = window.showModalDialog("./FrameZoneHelpList.htm",oArg);			
			if (retVal != null)
			{						
				document.all("txtZoneCode").value = retVal.ZoneId;
				document.all("txtZoneName").value = retVal.ZoneName;
			}
		}
	// Enable GroupId
		function enableGroupID()
		{
			var sReportFor;
			sReportFor = document.all("optClientsGrouped");
			sGroupCmd = document.all("cmdGroupIdSearch");
			sGroup = document.all("txtGroupId");
			if (sReportFor.checked == true)
			{
				sGroup.readOnly = false;
				sGroupCmd.disabled=false;
			}
			else
			{
				sGroup.readOnly = true;
				sGroupCmd.disabled=true;
				sGroup.value = "";
				document.all("txtGroupName").value="";
			}
				
		}		
	// On Body Load
		function body_onload()
		{
		    document.getElementById("chkExcel").checked = true;
			InitializeMenuArea();
			addhandlers(document.all);			
			var mDpId = window.parent.parent.frames("Header").document.all('lblCDSLDpId').innerText;
			document.all("txtDpId1").value = mDpId;
			document.all("txtDpId2").value = mDpId;
			optZone_OnClick();			
			document.all("optISIN").checked = false;			
			document.all("optZone").checked = true;
			document.all("chkSkipDemat").checked = false;
		}
		
		function validateInputs()
		{
			var sError		= "";
			var sFromClient = document.all("txtFromClientId").value;
			var sToClient = document.all("txtToClientId").value;			
			var sFromDate = document.all("txtHoldDate").value;
			
			var sDateInput;
			retVal = isDate(sFromDate,"dd/MM/yyyy") 
			if(sFromDate.length == 0) 
				sDateInput=false;
			else
				sDateInput=true;
				
			if (sDateInput)
			{
				if(!retVal) 
				{
					sError = sError + "Enter valid hold date.\n";					
				}
			}			
			
			if(document.all("optISIN").checked == true)
			{
				if(document.all("txtIsinNo").value =="")
				{
					sError = sError + "Invalid ISIN number, Enter valid ISIN.\n";
				}
			}	
			if (sFromClient * 1 > sToClient * 1)
			{
				sError = sError + "From Client ID cannot be greater than To Client ID.\n";				
			}		
			if(sError != "")
			{
				alert(sError);
				return false;				
			}
			else
				return true;
			
		}
	
	// Validate Page and get Report details.	  
	  function cmdView_onclick()
	  {	
			if(!validateInputs())
			{
				return false;
			}
			var sFromClient = document.all("txtFromClientId").value;
			var sToClient = document.all("txtToClientId").value;	
							
			var sReportFor	= "";
			var sReportType = "";
			var sSkipDemat	= "";
			var sGroupId	= "";	
			var sISIN		= "";
			var sZoneId		= "";
			var sAcctType	= "";

		// Input Details	
			var sHoldDate	= document.all("txtHoldDate").value;
			var sZoneId		= document.all("txtZoneCode").value;
			var sBranchId	= document.all("txtBranch").value;				
			var sPAN		= document.all("txtPAN").value;
			
			var sFromClient	= document.all("txtDpId1").value + document.all("txtFromClientId").value;
			var sToClient	= document.all("txtDpId2").value + document.all("txtToClientId").value;		
			
			// Formula Fields
				var sFClient = sFromClient;
				var sTClient = sToClient;
				var sFISIN	 = "";
				var ZoneName ="";
				var BranchName ="";
				var AcctTypeDesc ="";
				var PAN ="";
				var ReportFor ="";
				var Group ="";
				var SkipDemat="";
			
			if(document.all("txtFromClientId").value == "")
			{				
				sFromClient = "0";
				sToClient	= "9999999999999999";
				sFClient	= "ALL";
				sTClient	= "ALL";
			}
			if(document.all("optISIN").checked == true)
			{
				sReportType = "ISIN Wise Holding Valuation";
				sISIN		= document.all("txtIsinNo").value;
				sFISIN = sISIN;
				if(sISIN =="")
				{
					sISIN  = "ALL";
					sFISIN = "ALL";
				}
			}
			else
			{
				sReportType = "Zone Wise Holding Valuation";
				sISIN		= "NULL";
				sFISIN		= "ALL";
			}
			
			if(document.all("optClientsAll").checked == true)
			{
				sReportFor = "A";
				sGroupId   = "-1";
				ReportFor  = "ALL";
			}
			else if(document.all("optClientsGrouped").checked == true)
			{
				sReportFor = "G";
				sGroupId   = document.all("txtGroupId").value;
				ReportFor  = "Grouped";
			}
			else if(document.all("optClientsNonGrouped").checked == true)
			{
				sReportFor = "N";
				sGroupId   = "-1";
				ReportFor  = "Non Grouped";
			}

			if(document.all("chkSkipDemat").checked == true)
			{
				sSkipDemat = "1";
				SkipDemat  = "Yes";
			}
			else
			{
				sSkipDemat = "0";
				SkipDemat  = "No";
			}
			
			if(sZoneId =="")
			{
				sZoneId	 = "NULL";
				ZoneName ="ALL";
			}
			else
			{
				ZoneName = sZoneId + " " + document.all("txtZoneName").value ;
			}
			
			if(sBranchId =="")
			{
				sBranchId = "NULL";
				BranchName = "ALL";
			}
			else
			{
				BranchName = sBranchId + " " + document.all("txtBranchName").value ;
			}
			
			if(sGroupId =="")
			{
				sGroupId = "-1";
			}
			
			if(sPAN == "")
			{
				sPAN = "NULL";
				PAN  = "ALL";
			}
			else
			{
				PAN = sPAN;
			}	
					
			sAcctType = document.all("lstAcType").options[document.all("lstAcType").selectedIndex].value;
			AcctTypeDesc = document.all("lstAcType").options[document.all("lstAcType").selectedIndex].text;
		
			if(AcctTypeDesc =="--ALL--")
				AcctTypeDesc = "ALL";
			if(sGroupId != "-1")
				Group = sGroupId;
			else
				Group = "ALL";
		// Get DP Details.	
			Get_DP_Details();
			var ExpType = "";
			if (document.getElementById("chkExcel").checked)
			    ExpType = "EXCELRECORD";
            else
			ExpType="PDF";
		
			var xml1="";
			Display=document.all("DisplayType").value;

		// Generate XML
			xml1 += "<REQUEST>";
			xml1 += "<REPORT REPORTNAME=\"XYZ\" EXPORTTYPE=\"";
			xml1 +=ExpType;
		// Get Report type
			
			xml1 +="\" RPTNAME=\"RPT_Zonewise_Holding_valuation.rpt\">";
			
			// Set Values.
			xml1 += "<PARAMETERS>";
		  		xml1 += "<PARAM NAME=\"@HoldDate\" VALUE=\"" + sHoldDate + "\" TYPE=\"DATETIME\" SIZE=\"50\" />";			
				xml1 += "<PARAM NAME=\"@FromClient\" VALUE=\"" + sFromClient + "\" TYPE=\"STRING\" SIZE=\"16\" />";
				xml1 += "<PARAM NAME=\"@ToClient\" VALUE=\"" + sToClient + "\" TYPE=\"STRING\" SIZE=\"16\" />";
				xml1 += "<PARAM NAME=\"@GroupClient\" VALUE=\"" + sReportFor + "\" TYPE=\"STRING\" SIZE=\"1\" />";
				xml1 += "<PARAM NAME=\"@GroupID\" VALUE=\"" + sGroupId + "\" TYPE=\"INT\" SIZE=\"50\" />";
				xml1 += "<PARAM NAME=\"@ExcludeDemat\" VALUE=\"" + sSkipDemat + "\" TYPE=\"INT\" SIZE=\"50\" />";
				xml1 += "<PARAM NAME=\"@AcType\" VALUE=\"" + sAcctType + "\" TYPE=\"INT\" SIZE=\"50\" />";
				xml1 += "<PARAM NAME=\"@PanNo\" VALUE=\"" + sPAN + "\" TYPE=\"STRING\" SIZE=\"10\" />";
				xml1 += "<PARAM NAME=\"@BranchCode\" VALUE=\"" + sBranchId + "\" TYPE=\"STRING\" SIZE=\"50\" />";
				xml1 += "<PARAM NAME=\"@ZoneCode\" VALUE=\"" + sZoneId + "\" TYPE=\"STRING\" SIZE=\"50\" />";
				xml1 += "<PARAM NAME=\"@ISIN\" VALUE=\"" + sISIN + "\" TYPE=\"STRING\" SIZE=\"50\" />";			
			xml1 += "</PARAMETERS>";			
			xml1 += "<FORMULAFIELDS>";
				xml1 += "<FRMFLD NAME=\"a0\" VALUE=\""+address0+"\" />";
				xml1 += "<FRMFLD NAME=\"a1\" VALUE=\""+address1+"\" />";
				xml1 += "<FRMFLD NAME=\"a2\" VALUE=\""+address2+"\" />";
				xml1 += "<FRMFLD NAME=\"a3\" VALUE=\""+address3+"\" />";
				xml1 += "<FRMFLD NAME=\"ReportType\" VALUE=\""+ sReportType+"\" />";
				xml1 += "<FRMFLD NAME=\"FClient\" VALUE=\""+sFClient+"\" />";
				xml1 += "<FRMFLD NAME=\"TClient\" VALUE=\""+sTClient+"\" />";
				xml1 += "<FRMFLD NAME=\"FISIN\" VALUE=\"" +sFISIN +"\" />";
				xml1 += "<FRMFLD NAME=\"ZoneName\" VALUE=\"" +ZoneName +"\" />";
				xml1 += "<FRMFLD NAME=\"BranchName\" VALUE=\"" +BranchName +"\" />";
				xml1 += "<FRMFLD NAME=\"AcctType\" VALUE=\"" + AcctTypeDesc +"\" />";									
				xml1 += "<FRMFLD NAME=\"PAN\" VALUE=\"" + AcctTypeDesc +"\" />";
				xml1 += "<FRMFLD NAME=\"ReportFor\" VALUE=\"" + ReportFor +"\" />";
				xml1 += "<FRMFLD NAME=\"Group\" VALUE=\"" + Group + " " + document.all("txtGroupName").value +"\" />";
				xml1 += "<FRMFLD NAME=\"SkipDemat\" VALUE=\"" +SkipDemat +"\" />";				
			xml1 += "</FORMULAFIELDS>";
			xml1 += "<DISPLAYSETTING TYPE=\""+Display+"\" />";
			xml1 += "</REPORT>";
			xml1 += "</REQUEST>";
			//alert(xml1);
			document.all("Rptxml").value = escape(xml1);	
			if(sFromClient!="" && sToClient!="")
			{
				return ValidateClientId(sFromClient,sToClient);
			}		
			return true;
				
	  }
	  
		</script>
	    <style type="text/css">
            #chkExcel {
                width: 20px;
            }
        </style>
	</HEAD>
	<body language="javascript" onload="body_onload();">
		<DIV style="Z-INDEX: 1; LEFT: 50px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 5px">
			<form id="FRM_RPT_TRN_TransactionHolding" method="post" target="RptFrame" runat="server">
				<table width="100%">
					<TR>
						<TD><asp:label id="lblTitle" runat="server" BackColor="Transparent" CssClass="pagetitle" Width="264px">Holding Valuation Report</asp:label><INPUT id="hdnSessionUserId" style="WIDTH: 16px; HEIGHT: 20px" type="hidden" size="1" name="Hidden1"
								runat="server">
						</TD>
					</TR>
					<tr>
						<TD><asp:label id="lblMessage" runat="server" CssClass="LabelError" Width="448px"></asp:label></TD>
					</tr>
				</table>
				<TABLE id="Table1" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; BORDER-BOTTOM: 1px solid; HEIGHT: 115px"
					cellSpacing="0" cellPadding="0" width="65%" border="0">
					<TR>
						<TD>Report Type</TD>
						<TD><INPUT id="optZone" onclick="optZone_OnClick();" type="radio" CHECKED value="optClientsAll"
								name="optReportType" runat="server">&nbsp;Zone Wise <INPUT id="optISIN" onclick="optISIN_OnClick();" type="radio" value="optClientsAll" name="optReportType"
								runat="server">&nbsp;ISIN Wise</TD>
						<TD></TD>
						<TD colSpan="2"></TD>
						<TD></TD>
					</TR>
					<TR>
						<TD>Holding Date&nbsp;&nbsp;&nbsp;</TD>
						<TD><INPUT class="inputtext" id="txtHoldDate" style="WIDTH: 78px; HEIGHT: 20px" type="text"
								maxLength="10" size="7" value="dd/mm/yyyy" name="txtHoldDate" runat="server"></TD>
						<TD></TD>
						<TD colSpan="2"></TD>
						<TD></TD>
					</TR>
					<TR>
						<TD style="HEIGHT: 25px">Zone</TD>
						<TD style="HEIGHT: 25px" colSpan="5"><INPUT class="InputText" id="txtZoneCode" style="WIDTH: 70px; HEIGHT: 20px" type="text"
								maxLength="20" size="6" name="txtPAN" runat="server">&nbsp;<INPUT class="InputButton" id="cmdZoneIdSearch" style="WIDTH: 20px; HEIGHT: 20px" accessKey="cmdZoneIdSearch"
								onclick="cmdSearchZone_OnClick();" type="button" value="..." name="cmdZoneIdSearch">&nbsp;<INPUT class="InputText" id="txtZoneName" style="WIDTH: 232px; HEIGHT: 20px" type="text"
								maxLength="20" size="33" name="txtPAN" runat="server" readOnly></TD>
						<TD style="HEIGHT: 25px"></TD>
					</TR>
					<TR>
						<TD>Branch</TD>
						<TD colSpan="5"><INPUT class="inputtext" id="txtBranch" style="WIDTH: 70px; HEIGHT: 20px" type="text" maxLength="6"
								name="Text2" runat="server">&nbsp;<INPUT class="inputbutton" id="cmdSearchBranch" style="WIDTH: 20px; HEIGHT: 20px" accessKey="cmdSearchBranch"
								onclick="cmdSearchBranch_onclick();" type="button" value="..." name="cmdSearchBranch" runat="server">&nbsp;<INPUT class="InputText" id="txtBranchName" style="WIDTH: 232px; HEIGHT: 20px" type="text"
								maxLength="20" size="33" name="txtPAN" runat="server" readOnly></TD>
						<TD></TD>
					</TR>
					<TR>
						<TD>Report For</TD>
						<TD colSpan="4"><INPUT id="optClientsAll" onclick="enableGroupID();" type="radio" CHECKED value="optClientsAll"
								name="optClients" runat="server">
							<DIV style="DISPLAY: inline; WIDTH: 17px; HEIGHT: 15px" ms_positioning="FlowLayout">All</DIV>
							&nbsp;&nbsp;<INPUT id="optClientsGrouped" onclick="enableGroupID();" type="radio" value="optClientsGrouped"
								name="optClients" runat="server">
							<DIV style="DISPLAY: inline; WIDTH: 51px; HEIGHT: 15px" ms_positioning="FlowLayout">Grouped</DIV>
							&nbsp;<INPUT id="optClientsNonGrouped" dataSrc="optClientsNonGrouped" onclick="enableGroupID();"
								type="radio" value="optClientsNonGrouped" name="optClients" runat="server">
							<DIV style="DISPLAY: inline; WIDTH: 79px; HEIGHT: 17px" ms_positioning="FlowLayout">Non 
								Grouped</DIV>
						</TD>
						<TD></TD>
					</TR>
					<TR>
						<TD style="HEIGHT: 21px">Group&nbsp;ID</TD>
						<TD colSpan="4" style="HEIGHT: 21px"><INPUT class="inputtext" id="txtGroupId" style="WIDTH: 70px; HEIGHT: 20px" readOnly type="text"
								maxLength="4" size="7" name="txtGroupId" runat="server">&nbsp;<INPUT class="InputButton" id="cmdGroupIdSearch" style="WIDTH: 20px; HEIGHT: 20px" disabled
								onclick="cmdGroupIdSearch_onclick();" type="button" value="..." name="cmdGroupIdSearch" runat="server">&nbsp;<INPUT class="InputText" id="txtGroupName" style="WIDTH: 232px; HEIGHT: 20px" type="text"
								maxLength="20" size="24" name="txtPAN" runat="server" readOnly></TD>
						<TD style="HEIGHT: 21px"></TD>
					</TR>
					<TR>
						<TD>A/c Type</TD>
						<TD><SELECT id="lstAcType" style="WIDTH: 193px" name="lstAcType" runat="server">
								<OPTION selected></OPTION>
							</SELECT></TD>
						<TD>Skip Demat</TD>
						<TD colSpan="2"><INPUT id="chkSkipDemat" type="checkbox" name="chkSkipDemat" runat="server"></TD>
						<TD></TD>
					</TR>
					<TR>
						<TD>From&nbsp;Client&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</TD>
						<TD><INPUT class="InputText" id="txtDpId1" style="WIDTH: 62px; HEIGHT: 20px" readOnly type="text"
								maxLength="8" size="5" name="txtFromClientId" runat="server"><INPUT class="InputText" id="txtFromClientId" style="WIDTH: 62px; HEIGHT: 20px" type="text"
								maxLength="8" onchange="addZerosToLeft(this);CopyTo(this.value,'txtToClientId');" size="7" name="txtFromClientId" runat="server">&nbsp;<INPUT class="InputButton" id="cmdFromSearchClient" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchClient_OnClick('FROM');"
								type="button" value="..." name="Button1">&nbsp;&nbsp;&nbsp;&nbsp;
						</TD>
						<TD>To&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
						</TD>
						<TD colSpan="2"><INPUT class="InputText" id="txtDpId2" style="WIDTH: 62px; HEIGHT: 20px" readOnly type="text"
								maxLength="8" size="6" name="txtFromClientId" runat="server"><INPUT class="InputText" id="txtToClientId" style="WIDTH: 62px; HEIGHT: 20px" type="text"
								maxLength="8" onchange="addZerosToLeft(this)" name="txtToClientId" runat="server">&nbsp;<INPUT class="InputButton" id="cmdToSearchClient" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchClient_OnClick('TO');"
								type="button" value="..." name="Button2"></TD>
						<TD></TD>
					</TR>
					<tr>
						<td>PAN
						</td>
						<td><INPUT class="InputText" id="txtPAN" style="WIDTH: 96px; HEIGHT: 20px" type="text" maxLength="10"
								size="10" name="txtPAN" runat="server">
						</td>
						<TD colSpan="3">&nbsp;&nbsp;</TD>
					</tr>
					<TR id="trISINDtls" runat="server">
						<TD style="HEIGHT: 12px">ISIN</TD>
						<TD style="HEIGHT: 12px"><INPUT class="inputtext" id="txtIsinNo" style="WIDTH: 96px; HEIGHT: 20px" type="text" maxLength="12"
								size="9" name="txtIsinNo" runat="server">&nbsp;<INPUT class="inputbutton" id="cmdSearchISIN" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchISIN_Onclick();"
								type="button" value="..." name="cmdSearchISIN"></TD>
						<TD style="HEIGHT: 12px" colSpan="3"></TD>
					</TR>
					<TR>
						<TD></TD>
						<TD style="TEXT-ALIGN: right" colSpan="5"><INPUT id="chkExcel" type="checkbox">Excel File<INPUT id="hdnReportName" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" name="hdnBottomMargin" runat="server"><INPUT id="hdnCharsPerRow" style="WIDTH: 21px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="85" name="hdnCharsPerRow" runat="server"><INPUT id="hdnPrintedStny" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="N" name="hdnPrintedStny" runat="server"><INPUT id="hdnLeftMargin" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnLeftMargin" runat="server"><INPUT id="hdnLinesPerPage" style="WIDTH: 24px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="70" name="hdnLinesPerPage" runat="server"><INPUT id="Hidden1" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="Hidden1"
								runat="server"><INPUT id="hdnTopMargin" style="WIDTH: 17px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnTopMargin" runat="server"><INPUT id="hdnBottomMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnBottomMargin" runat="server"><INPUT id="hdnRightMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnRightMargin" runat="server"><INPUT id="hdnFormFeed" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="Y" name="hdnFormFeed" runat="server"><INPUT id="ExportType" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="PDF" name="ExportType" runat="server"><INPUT id="DisplayType" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="VIEW" name="DisplayType" runat="server"><INPUT id="RptXml" style="WIDTH: 32px; HEIGHT: 19px" type="hidden" size="1" name="RptXml"
								runat="server"><INPUT id="Hidden2" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="PDF" name="ExportType" runat="server"><INPUT id="Hidden3" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="Y" name="DisplayType" runat="server"><INPUT id="hdnBranchName" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" name="hdnBranchName" runat="server"> &nbsp;&nbsp; <INPUT id="chkTextFile" style="DISPLAY:none" type="checkbox" name="chkTextFile" runat="server">
							<DIV style="DISPLAY: none; WIDTH: 50px; HEIGHT: 15px" ms_positioning="FlowLayout">Text 
								File</DIV>
							<INPUT class="InputButton" id="cmdView" style="WIDTH: 75px; HEIGHT: 20px" accessKey="V"
								onclick="return cmdView_onclick();" type="submit" value="View Report" name="cmdView"
								runat="server">&nbsp;<INPUT class="inputButton" id="cmdConfig" style="WIDTH: 80px; HEIGHT: 20px" accessKey="F"
								onclick="configOnclick()" type="button" value="Configure" name="cmdConfig">&nbsp;
							<INPUT class="InputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="C"
								onclick="cmdClear_onClick()" type="button" value="Clear" name="cmdClear"></TD>
					</TR>
				</TABLE>
				&nbsp;</form>
		</DIV>
		<IFRAME style="DISPLAY: none; HEIGHT: 10px" name="RptFrame"></IFRAME>
	</body>
</HTML>
