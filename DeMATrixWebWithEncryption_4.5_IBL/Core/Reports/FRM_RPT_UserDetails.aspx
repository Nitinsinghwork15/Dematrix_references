<%@ Page language="c#" Codebehind="FRM_RPT_UserDetails.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.Core.FRM_RPT_UserDetails" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<TITLE>FRM_RPT_USM_UserSecurity</TITLE>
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
		function cmdClear_onClick()
		{
			document.all("txtSearchUser").value = "";
			
			document.all("txtFromDate").value = "dd/mm/yyyy";
			document.all("txtToDate").value = "dd/mm/yyyy";
			document.all("txtNFromDate").value = "dd/mm/yyyy";
			document.all("txtNToDate").value = "dd/mm/yyyy";
			document.all("txtCFromDate").value = "dd/mm/yyyy";
			document.all("txtCToDate").value = "dd/mm/yyyy";
			
			document.all("txtCreatedBY").value = "";
			document.all("txtUName").value = "";
			document.all("txtUserId").value = "";
			document.all("txtLocationId").value = "";
			document.all("chkCDSL").checked=false;
			document.all("chkNCFM").checked=false;
			document.all("chkIP").checked =false;
		}
		
		function configOnclick()
		{
			var oArg = new Object();		 				
				/*oArg.colPerLine = 80; 
				oArg.linesPerPage = 70 ;				
				oArg.printedStationary = 'N' ;
				oArg.topMargin  = 2;
				oArg.leftMargin = 2;		
				*/				
				oArg.topMargin = document.all("hdnTopMargin").value 
				oArg.leftMargin = document.all("hdnLeftMargin").value  
				oArg.colPerLine = document.all("hdnCharsPerRow").value 
				oArg.linesPerPage  = document.all("hdnLinesPerPage").value  
				if (document.all("hdnPrintedStny").checked)
					oArg.printedStationary   =  "Y";
				else 
					oArg.printedStationary   =  "N";
												
				oArg.colPerLineMax = 100; 
				oArg.linesPerPageMax = 70 ;				
				///oArg.printedStationaryMax = 'N' ;
				oArg.topMarginMax  = 2;
				oArg.leftMarginMax = 2;			
				
				oArg.colPerLineMin = 85; 
				oArg.linesPerPageMin = 70 ;				
				///oArg.printedStationaryMax = 'N' ;
				oArg.topMarginMin  = 0;
				oArg.leftMarginMin = 0;							
							  								
							  								
							  								
				var oRetValue = window.showModalDialog("../POP_RPT_Config.aspx",oArg,"dialogWidth:400px;dialogHeight:300px");
				if(oRetValue == null)
				{							
					return ;
				}
				else 
				{					
				 	document.all("hdnTopMargin").value = oRetValue.topMargin ;
					document.all("hdnLeftMargin").value = oRetValue.leftMargin;
					document.all("hdnCharsPerRow").value = oRetValue.colPerLine;
					document.all("hdnLinesPerPage").value = oRetValue.linesPerPage;
					document.all("hdnPrintedStny").value = oRetValue.printedStationary;
					return ;
				}
		}
		
		function cmdSearchLocations_onclick()
		{
			var sUserId;
			sUserId = document.all("hdnUserId").value;
			var retVal;
			retVal = window.showModalDialog("../frameLocationHelpList.htm"); 
			if(retVal == null)
				return;
			document.all("txtLocationId").value=retVal.LocationId;
			//document.all("txtLocationName").value=retVal.LocationName;
		}

		function cmdSearchUsers_onclick()
		{
			var sUserId;
			sUserId = document.all("hdnUserId").value;
			var retVal;
			retVal = window.showModalDialog("../frameUserList.htm"); 
			
			if(retVal == null)
				return;
			
			document.all("txtUserId").value=retVal.UserId;
		}
		function body_onLoad()
		{ 
		if(document.all("cmbStatus").value=="A")
		 Select_Change();
		 
		}
		
		function chkNCFM_Click()
		{
			if(document.all("chkNCFM").checked==true)
			{
				document.all("txtNFromDate").disabled=false;
				document.all("txtNToDate").disabled=false;
			}
			
			if(document.all("chkNCFM").checked==false)
			{ 
				document.all("txtNFromDate").disabled=true;
				document.all("txtNToDate").disabled=true;
			}
		}
		
		function addhandlers(f)
		{
			for(var i = 0; i < f.length; i++)
			{
				var e = f[i];      
				if (e.name == "txtFromDate"
							|| e.name == "txtToDate"
							|| e.name == "txtNFromDate"
							|| e.name == "txtNToDate"
							|| e.name == "txtCFromDate"
							|| e.name == "txtCToDate") 
				{   
					e.onkeydown = new Function("date_onkeydown();");
				} 
			}
			return true;
		}
		
		function chkCDSL_Click()
		{
			if(document.all("chkCDSL").checked==true)
			{
				document.all("txtCFromDate").disabled=false;
				document.all("txtCToDate").disabled=false;
			}
			
			if(document.all("chkCDSL").checked==false)
			{ 
				document.all("txtCFromDate").disabled=true;
				document.all("txtCToDate").disabled=true;
			}
		}
		
		function Select_Change()
		{
		 document.all("hdnStatus").value=document.all("cmbStatus").value
		}
		function cmdViewReport_Click()
		{ 
		  var sFromDate = document.all("txtFromDate").value;
		  var sToDate = document.all("txtToDate").value;
		  var sNFromDate = document.all("txtNFromDate").value;
		  var sNToDate = document.all("txtNToDate").value;
		  var sCFromDate = document.all("txtCFromDate").value;
		  var sCToDate = document.all("txtCToDate").value;
		  var sErrors="";
		  
		 if(sFromDate !='dd/mm/yyyy' && sToDate!='dd/mm/yyyy')
		 {
		   if(! compareDates(sFromDate,sToDate))
				 sErrors =  sErrors + "To date must be greater than from date";
		 }
		 
		if(sCFromDate !='dd/mm/yyyy' && sCToDate!='dd/mm/yyyy')
		 {
		   if(! compareDates(sCFromDate,sCToDate))
				 sErrors =  sErrors + "CDSL Validity To date must be greater than from date";
		 }
		 
		if(sNFromDate !='dd/mm/yyyy' && sNToDate!='dd/mm/yyyy')
		 {
		   if(! compareDates(sNFromDate,sNToDate))
				 sErrors =  sErrors + "NCFM Validity To date must be greater than from date";
		 }		  

		if (sErrors == "")
		{
		            onViewReport();
		            return true;
	     }
		else
		{
		            alert(sErrors);
		            return false;
	    }
		  
		}
		function onViewReport()
		{
		    var xml1 = "";
            var ExpType = "";
            var sIPRestrict = "";
            var sNCFMCertified = "";
            var sCDSLCertified = "";

		    var sUserId = document.getElementById("txtUserId").value;
		    var sUserName = document.getElementById("txtUName").value;
		    var sLocationId = document.getElementById("txtLocationId").value;
		    var sCreatedBy = document.getElementById("txtCreatedBY").value;
		    if (document.getElementById("chkNCFM").checked == true)
                sNCFMCertified = "Y";
            else
                sNCFMCertified = "N";
		    //var sNCFMCertified = document.getElementById("chkNCFM").value;
            if (document.getElementById("chkCDSL").checked == true)
                sCDSLCertified = "Y";
            else
                sCDSLCertified = "N";
            //var sCDSLCertified = document.getElementById("chkCDSL").value;
            if (document.getElementById("chkIP").checked == true)
                sIPRestrict = "Y";
            else
                sIPRestrict = "N";
		    //var sIPRestrict = document.getElementById("chkIP").value;
		    var sStatus = document.getElementById("cmbStatus").value;
		    var Status = "";
		    if (sStatus == "A")
		        Status = "Active";
		    else if (sStatus == "C")
		        Status = "Closed";
		    else if (sStatus == "S")
		        Status = "Suspended";

		    
		    var sFromDate = document.getElementById("txtFromDate").value;
		    var sToDate = document.getElementById("txtToDate").value;
		    var sNFromDate = document.getElementById("txtNFromDate").value;
		    var sNToDate = document.getElementById("txtNToDate").value;
		    var sCFromDate = document.getElementById("txtCFromDate").value;
		    var sCToDate = document.getElementById("txtCToDate").value;

		    var NcfmValidityFrom;
		    var NcfmValidityTo;
		    var CdslValidityFrom;
		    var CdslValidityTo;

		    if (document.getElementById("txtFromDate").value != "dd/mm/yyyy")
		        sFromDate = document.getElementById("txtFromDate").value;
		    else
		        sFromDate = "";

		    if (document.getElementById("txtToDate").value != "dd/mm/yyyy")
		        sToDate = document.getElementById("txtToDate").value;
		    else
		        sToDate = "";

		    if (document.getElementById("txtNFromDate").value != "dd/mm/yyyy")
		        NcfmValidityFrom = document.getElementById("txtNFromDate").value;
		    else
		        NcfmValidityFrom = "";		    

		    if (document.getElementById("txtNToDate").value != "dd/mm/yyyy")
		        NcfmValidityTo = document.getElementById("txtNToDate").value;
		    else
		        NcfmValidityTo = "";

		  
		    if (document.getElementById("txtCFromDate").value != "dd/mm/yyyy")
		        CdslValidityFrom = document.getElementById("txtCFromDate").value;
		    else
		        CdslValidityFrom ="";

		    if (document.getElementById("txtCToDate").value != "dd/mm/yyyy")
		        CdslValidityTo = document.getElementById("txtCToDate").value;
		    else
		        CdslValidityTo = "";
            
		    ExpType = document.getElementById("ExportType").value;

		    xml1 += "<REQUEST>";
		    xml1 += "<REPORT REPORTNAME=\"XYZ\" EXPORTTYPE=\"";
		    xml1 += ExpType;
		    xml1 += "\" RPTNAME=\"RPT_User_Detailed.rpt\">";    
		    xml1 += "<PARAMETERS>";
		    xml1 += "<PARAM NAME=\"@USER_ID\" VALUE=\"" + sUserId + "\" TYPE=\"VARCHAR\" SIZE=\"8\" />";
		    xml1 += "<PARAM NAME=\"@NAME\" VALUE=\"" + sUserName + "\" TYPE=\"VARCHAR\" SIZE=\"50\" />";
		    xml1 += "<PARAM NAME=\"@LOCATION_ID\" VALUE=\"" + sLocationId + "\" TYPE=\"VARCHAR\" SIZE=\"50\" />";
		    xml1 += "<PARAM NAME=\"@CREATED_BY\" VALUE=\"" + sCreatedBy + "\" TYPE=\"VARCHAR\" SIZE=\"8\" />";
		    xml1 += "<PARAM NAME=\"@CREATED_ON_FROM\" VALUE=\"" + sFromDate + "\" TYPE=\"VARCHAR\" SIZE=\"10\" />";
		    xml1 += "<PARAM NAME=\"@CREATED_ON_TO\" VALUE=\"" + sToDate + "\" TYPE=\"VARCHAR\" SIZE=\"10\" />";
		    xml1 += "<PARAM NAME=\"@NCFM_VALIDITY_FROM\" VALUE=\"" + NcfmValidityFrom + "\" TYPE=\"VARCHAR\" SIZE=\"10\" />";
		    xml1 += "<PARAM NAME=\"@NCFM_VALIDITY_TO\" VALUE=\"" + NcfmValidityTo + "\" TYPE=\"VARCHAR\" SIZE=\"10\" />";
		    xml1 += "<PARAM NAME=\"@CDSL_VALIDITY_FROM\" VALUE=\"" + CdslValidityFrom + "\" TYPE=\"VARCHAR\" SIZE=\"10\" />";
		    xml1 += "<PARAM NAME=\"@CDSL_VALIDITY_TO\" VALUE=\"" + CdslValidityTo + "\" TYPE=\"VARCHAR\" SIZE=\"10\" />";
            xml1 += "<PARAM NAME=\"@IP_RESTRICT\" VALUE=\"" + sIPRestrict + "\" TYPE=\"CHAR\" SIZE=\"1\" />";
		    xml1 += "<PARAM NAME=\"@NCFM_CERTIFIED\" VALUE=\"" + sNCFMCertified + "\" TYPE=\"CHAR\" SIZE=\"1\" />";
		    xml1 += "<PARAM NAME=\"@CDSL_CERTIFIED\" VALUE=\"" + sCDSLCertified + "\" TYPE=\"CHAR\" SIZE=\"1\" />";
		    xml1 += "<PARAM NAME=\"@STATUS\" VALUE=\"" + sStatus + "\" TYPE=\"CHAR\" SIZE=\"1\" />";
		    xml1 += "</PARAMETERS>";

		    xml1 += "<FORMULAFIELDS>";
		    xml1 += "<FRMFLD NAME=\"User_id\" VALUE=\"" + sUserId + "\" />";
		    xml1 += "<FRMFLD NAME=\"Location_ID\" VALUE=\"" + sLocationId + "\" />";
		    xml1 += "<FRMFLD NAME=\"Created_By\" VALUE=\"" + sCreatedBy + "\" />";
		    xml1 += "<FRMFLD NAME=\"IP_restrict\" VALUE=\"" + sIPRestrict + "\" />";
		    xml1 += "<FRMFLD NAME=\"NCFM_Certified\" VALUE=\"" + sNCFMCertified + "\" />";
		    xml1 += "<FRMFLD NAME=\"CDSL_Certified\" VALUE=\"" + sCDSLCertified + "\" />";
		    xml1 += "<FRMFLD NAME=\"Status\" VALUE=\"" + Status + "\" />";
            xml1 += "<FRMFLD NAME=\"FromDate\" VALUE=\"" + NcfmValidityFrom + "\" />";
		    xml1 += "<FRMFLD NAME=\"ToDate\" VALUE=\"" + NcfmValidityTo + "\" />";
		    xml1 += "<FRMFLD NAME=\"From_DateCDSL\" VALUE=\"" + CdslValidityFrom + "\" />";
		    xml1 += "<FRMFLD NAME=\"To_DateCDSL\" VALUE=\"" + CdslValidityTo + "\" />";
		    xml1 += "</FORMULAFIELDS>";
		    xml1 += "</REPORT>";
		    xml1 += "</REQUEST>";
		    document.getElementById("Rptxml").value = escape(xml1);
		}
		
		</SCRIPT>
	</HEAD>
	<body onload="addhandlers(document.all);body_onLoad()">
		<form id="FRM_RPT_BILL_BrwisechrgSummary" method="post" target="RptFrame" runat="server">
			<asp:label id="lblTitle" runat="server" CssClass="pagetitle" Width="168px" Font-Bold="True"
				Font-Size="X-Small">User Detailed Report</asp:label></TD></TR>
			<tr>
				<td><asp:label id="lblMessage" runat="server" CssClass="LabelError" Width="131px"></asp:label></td>
			</tr>
			<TABLE id="Table1" style="BORDER-RIGHT: black 1px solid; BORDER-TOP: black 1px solid; Z-INDEX: 101; LEFT: 8px; BORDER-LEFT: black 1px solid; BORDER-BOTTOM: black 1px solid; TOP: 8px"
				cellPadding="0" border="0" width="80%">
				<TR>
					<TD style="WIDTH: 86px" colSpan="2">&nbsp;User ID</TD>
					<TD style="WIDTH: 187px"><INPUT class="InputText" id="txtUserId" style="WIDTH: 143px; HEIGHT: 20px" maxLength="8"
							size="18" name="txtUserId" runat="server" type="text">&nbsp;<BUTTON class="InputButton" id="txtSearchUser" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchUsers_onclick();"
							name="cmdSaveBtn" type="button">...</BUTTON></TD>
					<TD style="WIDTH: 91px" colSpan="2">User Name&nbsp;</TD>
					<td><INPUT class="InputText" id="txtUName" style="WIDTH: 143px; HEIGHT: 20px" maxLength="8"
							size="18" name="txtUName" runat="server" type="text"></td>
				</TR>
				<TR id="pnlLocID">
					<TD style="WIDTH: 86px; HEIGHT: 29px" colSpan="2">&nbsp;Location ID</TD>
					<TD style="WIDTH: 187px; HEIGHT: 29px"><INPUT class="InputText" type="text" id="txtLocationId" style="WIDTH: 143px; HEIGHT: 20px"
							maxLength="20" size="18" name="txtLocationId" runat="server">&nbsp;<BUTTON class="InputButton" id="cmdSearchLocations" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchLocations_onclick();"
							name="cmdSaveBtn" type="button">...</BUTTON></TD>
					<TD style="WIDTH: 91px; HEIGHT: 29px" colSpan="2">Status&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</TD>
					<TD style="HEIGHT: 29px"><SELECT id="cmbStatus" style="WIDTH: 92px" onchange="Select_Change();" name="cmbStatus"
							runat="server">
							<OPTION value="A" selected>Active</OPTION>
							<OPTION value="S">Suspended</OPTION>
							<OPTION value="C">Closed</OPTION>
						</SELECT></TD>
					<TD style="HEIGHT: 29px"></TD>
				</TR>
				<TR>
					<TD style="WIDTH: 86px; HEIGHT: 26px" colSpan="2">&nbsp;Created By</TD>
					<TD style="WIDTH: 187px; HEIGHT: 26px"><INPUT class="InputText" id="txtCreatedBY" style="WIDTH: 143px; HEIGHT: 20px" maxLength="8"
							size="18" name="txtCreatedBY" runat="server" type="text"></TD>
					<TD style="WIDTH: 90px; HEIGHT: 26px">Created On</TD>
					<TD style="HEIGHT: 26px" colSpan="3"><INPUT class="inputtext" id="txtFromDate" style="WIDTH: 82px; HEIGHT: 20px" type="text"
							maxLength="10" size="8" value="dd/mm/yyyy" name="txtFromDate" runat="server">&nbsp;To
						<INPUT class="inputtext" id="txtToDate" style="WIDTH: 82px; HEIGHT: 20px" type="text" maxLength="10"
							size="8" value="dd/mm/yyyy" name="txtToDate" runat="server"></TD>
				</TR>
				<TR id="pnlDPOp">
					<td style="WIDTH: 92px; HEIGHT: 24px">&nbsp;NCFM Certified
					</td>
					<td colSpan="2" style="HEIGHT: 24px"><INPUT id="chkNCFM" onclick="chkNCFM_Click();" type="checkbox" name="chkNCFM" runat="server"></td>
					<td style="HEIGHT: 24px">CDSL&nbsp;Certified&nbsp;</td>
					<td colSpan="2" style="HEIGHT: 24px"><INPUT id="chkCDSL" onclick="chkCDSL_Click();" type="checkbox" name="chkCDSL" runat="server"></td>
				</TR>
				<TR>
					<TD style="WIDTH: 92px; HEIGHT: 27px">&nbsp;NCFM Validity</TD>
					<td style="WIDTH: 188px; HEIGHT: 27px" colSpan="2"><INPUT class="inputtext" id="txtNFromDate" style="WIDTH: 82px; HEIGHT: 20px" type="text"
							maxLength="10" size="8" value="dd/mm/yyyy" name="txtNFromDate" runat="server" disabled>&nbsp;To
						<INPUT class="inputtext" id="txtNToDate" style="WIDTH: 82px; HEIGHT: 20px" type="text"
							maxLength="10" size="8" value="dd/mm/yyyy" name="txtNToDate" runat="server" disabled></td>
					<td style="WIDTH: 90px; HEIGHT: 27px">CDSL Validity</td>
					<td colSpan="2" style="HEIGHT: 27px"><INPUT class="inputtext" id="txtCFromDate" style="WIDTH: 82px; HEIGHT: 20px" type="text"
							maxLength="10" size="8" value="dd/mm/yyyy" name="txtCFromDate" runat="server" disabled>&nbsp;To
						<INPUT class="inputtext" id="txtCToDate" style="WIDTH: 82px; HEIGHT: 20px" type="text"
							maxLength="10" size="8" value="dd/mm/yyyy" name="txtCToDate" runat="server" disabled>
					</td>
				</TR>
				<TR>
					<TD style="WIDTH: 92px">&nbsp;IP Restrict&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
					</TD>
					<TD colSpan="6"><INPUT id="chkIP" type="checkbox" name="chkIP" runat="server"></TD>
				</TR>
				<TR>
					<TD style="WIDTH: 86px" colSpan="2">&nbsp;&nbsp;&nbsp;<INPUT id="hdnStatus" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
							value="PDF" name="hdnStatus" runat="server"><INPUT id="ExportType" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
							value="PDF" name="ExportType" runat="server"></TD>
					<TD align="right" colSpan="4"><INPUT id="hdnTopMargin" style="WIDTH: 23px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="0" name="hdnTopMargin" runat="server"> <INPUT id="hdnLeftMargin" style="WIDTH: 21px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="0" name="hdnLeftMargin" runat="server"> <INPUT id="hdnCharsPerRow" style="WIDTH: 25px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="85" name="hdnCharsPerRow" runat="server"><INPUT id="hdnLinesPerPage" style="WIDTH: 27px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="70" name="hdnLinesPerPage" runat="server"><INPUT id="hdnPrintedStny" style="WIDTH: 22px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="N" name="hdnPrintedStny" runat="server"><INPUT id="hdnSessionUserId" type="hidden" size="1" name="Hidden1" runat="server"><INPUT id="hdnUserId" style="WIDTH: 16px; HEIGHT: 22px" type="hidden" size="1" name="hdnUserId"
							runat="server"><INPUT id="chkTextFile" disabled type="checkbox" CHECKED name="chkTextFile" runat="server">
						&nbsp;Text&nbsp;File&nbsp;&nbsp;<INPUT class="inputButton" id="cmdViewReport" style="WIDTH: 80px; HEIGHT: 20px" onclick="return cmdViewReport_Click();"
							type="submit" value="View Report" name="cmdViewReport" runat="server">&nbsp;<INPUT class="inputButton" id="cmdConfig" style="WIDTH: 80px; HEIGHT: 20px" accessKey="F"
							onclick="configOnclick()" type="button" value="Configure" name="cmdConfig"> <INPUT class="InputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="C"
							onclick="cmdClear_onClick()" type="button" value="Clear" name="cmdClear">
                       
					</TD>
				</TR>
                <tr>
				    <td colSpan="4"><INPUT id="Hidden1" style="WIDTH: 19px; HEIGHT: 19px" type="hidden" size="1" value="PDF"
				name="ExportType" runat="server"> <INPUT id="RptXml" style="WIDTH: 32px; HEIGHT: 19px" type="hidden" size="1" name="RptXml"
				runat="server"> 
				    </td>
			    </tr>
			</TABLE>
			&nbsp;
		</form>
	</body>
</HTML>
