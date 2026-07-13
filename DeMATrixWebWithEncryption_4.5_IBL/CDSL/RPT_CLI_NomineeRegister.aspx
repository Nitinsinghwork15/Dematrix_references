<%@ Page language="c#" Codebehind="RPT_CLI_NomineeRegister.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.Reports.RPT_CLI_NomineeRegister" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>FRM_RPT_INS_InstructionDetails</title>
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../core/scripts/Masking.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/tabsheet.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../cdsl/scripts/util.js"></SCRIPT>
		<script language="javascript">		
		function cmdClear_onclick() 
		{
			document.all("txtFromBusinessDate").value  ="dd/mm/yyyy";
			document.all("txtToBusinessDate").value ="dd/mm/yyyy";
			document.all("txtFromClientId").value = "";
			document.all("txtToClientId").value = "";
			document.all("txtBranch").value = "";
		}
		function cmdSearchLocations_onclick() 
		{
			var sUserId; 
			sUserId = document.all("hdnSessionUserId").value; 
			var retVal;
			retVal = window.showModalDialog("../Core/frameLocationHelpList.htm"); 
			if(retVal != null)
			{	document.all("txtLocation").value=retVal.LocationId; 
			}
 
		}
		function configOnclick() 
		{
				var oArg = new Object();		
			// default values  								
				oArg.topMargin   = document.all("hdnTopMargin").value ;
				oArg.leftMargin  = document.all("hdnLeftMargin").value  ;
				oArg.colPerLine  = document.all("hdnCharsPerRow").value ;
				oArg.linesPerPage= document.all("hdnLinesPerPage").value  ;																												
				oArg.bottomMargin = document.all("hdnBottomMargin").value ;				
				oArg.RightMargin = document.all("hdnRightMargin").value ;
				oArg.formFeed = document.all("hdnFormFeed").value  ;								
				oArg.printedStationary = document.all("hdnPrintedStny").value ;						

			  //max value 
				oArg.colPerLineMax = 90; 
				oArg.linesPerPageMax = 75;				
				oArg.topMarginMax  = 15;			
				
				oArg.leftMarginMax = 15;													
				oArg.bottomMarginMax = 11 ;
				oArg.RightMarginMax = 15;
			
			 //min value 
				oArg.colPerLineMin = 80; 
				oArg.linesPerPageMin = 75;				
				oArg.topMarginMin  = 0;					 
			     //new 
				oArg.leftMarginMin = 0;													
				oArg.bottomMarginMin= 0 ;
				oArg.RightMarginMin = 0;	
							
				var oRetValue = window.showModalDialog("../core/POP_RPT_Config.aspx",oArg,"dialogWidth:400px;dialogHeight:300px");		  								
				SetReportConfig(oRetValue);	
				document.all("DisplayType").value=oRetValue.DisplayType;
		}
		
		function cmdSearchLocations_onclick() 
		{
			var sUserId; 
			sUserId = document.all("hdnSessionUserId").value; 
			var retVal;
			retVal = window.showModalDialog("../Core/frameLocationHelpList.htm"); 
			if(retVal != null)
			{	document.all("txtLocation").value=retVal.LocationId; 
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
		
		function OpenPrintWin()
		{
			window.open("PrintFile.aspx");	
		}
		function submitMe()
		{
			var retVal = false;
			
			var sFromDate = document.all("txtFromDate").value;
			var sToDate = document.all("txtToDate").value;
			
			if (sFromDate.length == 0)
			{
				alert("Enter valid From Date")
				return retVal;
			}
			if (sToDate.length == 0)
			{
				alert("Enter valid To Date")
				return retVal;
			}
			retVal = isDate(sFromDate,"dd-MM-yyyy") 
				&& isDate(sToDate,"dd-MM-yyyy");
			
			if((sFromDate.length == 0) && (sToDate.length == 0))
			{
				return true;
			}
			if(!retVal) 
			{
				alert("Enter valid date range")
			}
			if(retVal) 
			{
			var retValCompare = compareDates(sFromDate,sToDate);
				if(!retValCompare)
				{
				alert("Error, From Date is greater than To Date.");
				return(retValCompare);
				}
			}
			
			return(retVal);
		}
		
		function body_onload()
		{
			var CdslDpId = window.parent.parent.frames("Header").document.all('lblCDSLDpId').innerText;
			document.all("txtDpId1").value = CdslDpId;
			document.all("txtDpId2").value = CdslDpId;
			
			var businessDate = window.parent.parent.frames("Header").document.all('lblcdslBusinessDate').innerText;
			if(document.all("txtFromBusinessDate").value == "dd/mm/yyyy")
			{
				document.all("txtFromBusinessDate").value =  businessDate;
				document.all("txtToBusinessDate").value= businessDate;
			}
		}
		
		function cmdSearchClient_OnClick(Dest)
		{ 
			var retVal; 
			retVal = window.showModalDialog("FrameBOClientHelpList.htm"); 
			if (retVal != null && Dest == "FROM")
				document.all("txtFromClientId").value=retVal.ClientId.substring(8,16);
			else if (retVal != null && Dest == "TO")
				document.all("txtToClientId").value=retVal.ClientId.substring(8,16);
			return;
		}
		function chkDisplayMinor_onClick()
		{ 
		}
		function cmdViewPDF_onclick()
	    {
		
			Get_DP_Details();
			var ExpType="";
			ExpType="PDF";
		
			var xml1="";
			Display=document.all("DisplayType").value;
			var Branch ="";
			var RegFromDate="NULL";
			var RegToDate="NULL";
			var FClientId ="";
			var TClientId ="";
			var SortBy ="";
			var NominationType="";
			
			if(document.all("txtBranch").value != "")
			{
				Branch = document.all("txtBranch").value
			}
			else	
			{
			    Branch ="ALL";
			}
			if(document.all("txtFromBusinessDate").value=="dd/mm/yyyy")
			{
				RegFromDate= "NULL";
				
			}
			else
			{
				RegFromDate = document.all("txtFromBusinessDate").value;
				
			}
			
			if(document.all("txtToBusinessDate").value=="dd/mm/yyyy")
			{
				RegToDate= "NULL";
				
			}
			else
			{
				RegToDate = document.all("txtToBusinessDate").value;
				
			}
			if(document.all("txtFromClientId").value !="")
			{
				FClientId = document.all("txtDpId1").value + document.all("txtFromClientId").value;
			}
			else
			{
				FClientId = "NULL";
			}
			if(document.all("txtToClientId").value !="")
			{
				TClientId = document.all("txtDpId1").value + document.all("txtToClientId").value;
			}
			else
			{
				TClientId = "NULL";
			}
			if(document.all("optWithNomination").checked==true)
			{
				NominationType="N";
			}
			else if(document.all("optWithoutNomination").checked==true)
			{
				NominationType="Y";
			}
			else
			{
				NominationType="B";
			}
			if(document.all("chkDisplayMinor").checked==true)
			{
				IsMinor="Y";
			}
			else
			{
				IsMinor="NULL";
			}
			if(document.all("optBranchwise").checked==true)
			{
				SortBy="B";
			}
			else
			{
				SortBy="N";
			}
			
			if(document.all("txtFromClientId").value !="" && document.all("txtToClientId").value !="")
			{
				if(document.all("txtFromClientId").value > document.all("txtToClientId").value)
				{
					alert("From client Id can not be greater than to client Id.");
					return false;
				}
			}
			if(document.all("txtFromClientId").value == "" && document.all("txtToClientId").value !="")
			{
				alert("Invalid client Id range.");
				return false;
			}
			if(document.all("txtFromClientId").value != "" && document.all("txtToClientId").value =="")
			{
				alert("Invalid client Id range.");
				return false;
			}
			if(document.all("txtFromBusinessDate").value !="dd/mm/yyyy" && document.all("txtToBusinessDate").value !="dd/mm/yyyy" )
			{
				/*if(document.all("txtFromBusinessDate").value > document.all("txtToBusinessDate").value)
				{
				alert("From date can not be greater than to date.");
				return false;
				}*/
				var retValCompare = compareDates(document.all("txtFromBusinessDate").value,document.all("txtToBusinessDate").value);
					if(!retValCompare)
					{
						alert("From date can not be greater than to date.");
						return false;
					}
			}
			if(document.all("txtFromBusinessDate").value =="dd/mm/yyyy" && document.all("txtToBusinessDate").value !="dd/mm/yyyy" )
			{
				alert("Invalid date range.");
				return false;
			}
			if(document.all("txtFromBusinessDate").value !="dd/mm/yyyy" && document.all("txtToBusinessDate").value =="dd/mm/yyyy" )
			{
				alert("Invalid date range.");
				return false;
			}
			
			// Generate XML
			xml1 += "<REQUEST>";
			xml1 += "<REPORT REPORTNAME=\"XYZ\" EXPORTTYPE=\"";
			xml1 +=ExpType;
			
			
			xml1 +="\" RPTNAME=\"Rpt_Cli_NomineeRegister.rpt\">";
			
			// Set Values.
			xml1 += "<PARAMETERS>";
		    xml1 += "<PARAM NAME=\"@BRANCH_CODE\" VALUE=\"" + Branch + "\" TYPE=\"STRING\" SIZE=\"6\" />";
			xml1 += "<PARAM NAME=\"@Location\" VALUE=\"" + "NULL" + "\" TYPE=\"STRING\" SIZE=\"15\" />";
			xml1 += "<PARAM NAME=\"@clientIdfrom\" VALUE=\"" + FClientId + "\" TYPE=\"STRING\" SIZE=\"16\" />";
			xml1 += "<PARAM NAME=\"@clientIdTo\" VALUE=\"" + TClientId + "\" TYPE=\"STRING\" SIZE=\"16\" />";
			xml1 += "<PARAM NAME=\"@businessDateFrom\" VALUE=\"" + RegFromDate + "\" TYPE=\"DATETIME\" SIZE=\"8\" />";
			xml1 += "<PARAM NAME=\"@businessDateTo\" VALUE=\"" + RegToDate + "\" TYPE=\"DATETIME\" SIZE=\"8\" />";
			xml1 += "<PARAM NAME=\"@IsMinor\" VALUE=\"" + IsMinor + "\" TYPE=\"STRING\" SIZE=\"1\" />";
			xml1 += "<PARAM NAME=\"@SortBy\" VALUE=\"" + SortBy + "\" TYPE=\"STRING\" SIZE=\"1\" />";
			xml1 += "<PARAM NAME=\"@NominationType\" VALUE=\"" + NominationType + "\" TYPE=\"STRING\" SIZE=\"1\" />";
			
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
			return true;
		}	
		
		function chkTextReport_onClick()
		{
			
			if(document.all("chkTextReport").checked==true)
			{
			
				document.getElementById("cmdView").style.display="inline";
				document.getElementById("cmdViewPDF").style.display="none";
			}
			else
			{
				document.getElementById("cmdView").style.display="none";
				document.getElementById("cmdViewPDF").style.display="inline";
			}
		
		}
		
		</script>
	</HEAD>
	<body topMargin="2" onload="InitializeMenuArea(); body_onload();chkTextReport_onClick();">
		<DIV style="Z-INDEX: 101; POSITION: absolute; WIDTH: 90%; VISIBILITY: visible; TOP: 10px; LEFT: 40px">
			<form id="FRM_RPT_INS_InstructionDetails" method="post" target="tmpFrame" runat="server">
				<TABLE id="Table1" cellSpacing="0" cellPadding="0" width="100%" border="0">
					<TR>
						<TD><asp:label id="lblTitle" runat="server" CssClass="pagetitle" Width="235px"> Nominee Register Report</asp:label></TD>
					</TR>
					<TR>
						<TD>
							<P><asp:label id="lblMsg" runat="server" Width="265px" ForeColor="Black"></asp:label></P>
						</TD>
					</TR>
				</TABLE>
				<TABLE id="Table2" style="BORDER-BOTTOM: 1px solid; BORDER-LEFT: 1px solid; WIDTH: 608px; HEIGHT: 292px; BORDER-TOP: 1px solid; BORDER-RIGHT: 1px solid"
					cellSpacing="0" cellPadding="1" width="608" border="0">
					<tr>
						<td style="WIDTH: 104px"></td>
						<td></td>
						<td></td>
						<td></td>
					</tr>
					<TR>
						<TD style="WIDTH: 104px; HEIGHT: 29px">Branch</TD>
						<TD style="HEIGHT: 29px" colSpan="3"><asp:textbox id="txtBranch" tabIndex="1" runat="server" CssClass="inputtext" Width="75px" MaxLength="6"
								Height="20px"></asp:textbox>&nbsp;<INPUT class="inputbutton" id="cmdSearchBranch" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchBranch_onclick();"
								type="button" value="..." name="cmdSearchBranch">
							<asp:textbox id="txtLocation" tabIndex="1" runat="server" CssClass="inputtext" Width="82px" MaxLength="6"
								Height="20px" Visible="False"></asp:textbox><INPUT class="inputbutton" id="cmdSearchLocation" style="WIDTH: 20px; HEIGHT: 20px; VISIBILITY: hidden; visible: False"
								onclick="cmdSearchLocations_onclick();" type="button" value="..." name="Button1" runat="server"></TD>
					</TR>
					<TR>
						<TD style="WIDTH: 104px">Registration Date</TD>
						<TD><INPUT class="inputtext" id="txtFromBusinessDate" onkeydown="date_onkeydown()" style="WIDTH: 82px; HEIGHT: 20px"
								maxLength="10" size="8" value="dd/mm/yyyy" runat="server">&nbsp;</TD>
						<TD>To <INPUT class="inputtext" id="txtToBusinessDate" onkeydown="date_onkeydown()" style="WIDTH: 78px; HEIGHT: 20px"
								maxLength="10" size="7" value="dd/mm/yyyy" runat="server"></TD>
						<TD>&nbsp;</TD>
					</TR>
					<TR>
						<TD style="WIDTH: 104px">Client Id</TD>
						<TD><INPUT class="InputText" id="txtDpId1" style="WIDTH: 62px; HEIGHT: 20px" tabIndex="-1"
								readOnly maxLength="8" size="6" name="txtFromDate" runat="server"><INPUT class="InputText" id="txtFromClientId" style="WIDTH: 62px; HEIGHT: 20px" maxLength="8"
								onchange="addZerosToLeft(this);CopyTo(this.value,'txtToClientId');CopyTo(this.value,'txtToClientId');" size="6" name="txtFromClientId" runat="server">
							<INPUT class="InputButton" id="cmdFromSearchClient" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchClient_OnClick('FROM');"
								type="button" value="..." name="Button1"></TD>
						<TD><INPUT class="InputText" id="txtDpId2" style="WIDTH: 62px; HEIGHT: 20px" tabIndex="-1"
								readOnly maxLength="8" size="6" name="txtFromDate" runat="server"><INPUT class="InputText" id="txtToClientId" style="WIDTH: 62px; HEIGHT: 20px" maxLength="8"
								size="6" name="txtFromDate" runat="server"> <INPUT class="InputButton" id="Button1" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchClient_OnClick('TO');"
								type="button" value="..." name="Button1"></TD>
					</TR>
					<TR>
						<TD style="WIDTH: 104px; HEIGHT: 11px">Sort By</TD>
						<td colSpan="5"><INPUT id="optNRN" type="radio" value="" name="SortBy" runat="server">Nominee 
							Reg No&nbsp;<INPUT id="optBranchwise" type="radio" value="" name="SortBy" runat="server" CHECKED>Branch</td>
					</TR>
					<TR>
						<TD style="WIDTH: 104px">Nomination Type</TD>
						<td COLSPAN="5"><INPUT id="optWithNomination" type="radio" CHECKED value="" name="NominationType" runat="server">With 
							Nomination&nbsp;&nbsp;<INPUT id="optWithoutNomination" type="radio" value="" name="NominationType" runat="server">Negative 
							Nomination&nbsp; <INPUT id="optBoth" type="radio" value="" name="NominationType" runat="server">Both&nbsp;
						</td>
					</TR>
					<TR>
						<TD style="WIDTH: 104px; HEIGHT: 11px"></TD>
						<td colSpan="5"><input id="chkDisplayMinor" onclick="chkDisplayMinor_onClick();" type="checkbox" name="chkDisplayMinor"
								runat="server">Is Minor</td>
					</TR>
					<TR>
						<TD style="WIDTH: 104px; HEIGHT: 11px">Text Report Format</TD>
						<TD colSpan="3"><INPUT id="rdbPldFormat" type="radio" CHECKED value="rdbPldFormat" name="Format" runat="server">Old 
							Format&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; <INPUT id="rdbNewFormat" type="radio" value="rdbNewFormat" name="Format" runat="server">New 
							Format</TD>
					</TR>
					<TR>
						<TD style="WIDTH: 104px; HEIGHT: 11px"></TD>
						<TD colSpan="3" align="left"><INPUT id="chkTextReport" onclick="chkTextReport_onClick()" type="checkbox" CHECKED name="chkTextReport"
								runat="server"> Text&nbsp;File&nbsp;
							<asp:button id="cmdView" accessKey="v" runat="server" Width="90px" CssClass="inputbutton" Height="20px"
								Text="View Report"></asp:button><INPUT class="inputButton" id="cmdViewPDF" style="WIDTH: 90px; HEIGHT: 20px" onclick="return cmdViewPDF_onclick();"
								type="submit" value="View Report" name="cmdViewPDF" runat="server">&nbsp;<INPUT class="inputButton" id="cmdConfig" style="WIDTH: 90px; HEIGHT: 20px" accessKey="f"
								onclick="configOnclick()" type="button" value="Configure" name="cmdConfig">&nbsp;<INPUT class="inputButton" id="cmdClear" style="WIDTH: 90px; HEIGHT: 20px" accessKey="c"
								onclick="cmdClear_onclick()" type="button" value="Clear" name="cmdClear"></TD>
					</TR>
					<TR>
						<TD colSpan="4"><b>Note: For Negative Nomination Account opening date will be 
								considered as Registration date</b></TD>
					</TR>
					<TR>
						<TD align="right" colSpan="4"><INPUT id="RptXml" style="WIDTH: 32px; HEIGHT: 19px" type="hidden" size="1" name="RptXml"
								runat="server"> <INPUT id="DisplayType" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="VIEW" name="DisplayType" runat="server"> <INPUT id="hdnFormFeed" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="Y" name="hdnFormFeed" runat="server"> <INPUT id="hdnRightMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnRightMargin" runat="server"> <INPUT id="hdnBottomMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnBottomMargin" runat="server"> <INPUT id="hdnSessionUserId" style="WIDTH: 21px; HEIGHT: 20px" type="hidden" size="1" name="Hidden1"
								runat="server"> <INPUT id="hdnLeftMargin" style="WIDTH: 21px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="2" name="hdnLeftMargin" runat="server"> <INPUT id="hdnLinesPerPage" style="WIDTH: 29px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="70" name="hdnLinesPerPage" runat="server"> <INPUT id="hdnPrintedStny" style="WIDTH: 24px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="N" name="hdnPrintedStny" runat="server"> <INPUT id="hdnCharsPerRow" style="WIDTH: 27px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="98" name="hdnCharsPerRow" runat="server"> <INPUT id="hdnTopMargin" style="WIDTH: 25px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="2" name="hdnTopMargin" runat="server">&nbsp;&nbsp;</TD>
					</TR>
				</TABLE>
			</form>
		</DIV>
		<IFRAME id="tmpFrame" style="WIDTH: 300px; DISPLAY: none; HEIGHT: 11px" name="tmpFrame">
		</IFRAME>
	</body>
</HTML>
