<%@ Page language="c#" Codebehind="RPT_CLI_NomineeRegister.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.Reports.RPT_CLI_NomineeRegister" %>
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
		<!-- <SCRIPT language="Javascript" src="../core/scripts/Masking.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../cdsl/scripts/menu.js"></SCRIPT>
		<script language="javascript">-->
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
		<script language="javascript">
		
		function cmdClear_onclick()
		{		
			document.all("txtFromBusinessDate").value  ="dd/mm/yyyy";
			document.all("txtToBusinessDate").value ="dd/mm/yyyy";
			document.all("txtFromClientId").value = "";
			document.all("txtToClientId").value= "";
			document.all("txtBranch").value= "";
		}
		function cmdSearchBranch_onclick() 
		{
			var sUserId; 
			sUserId = document.all("hdnSessionUserId").value; 
			var retVal;
			retVal = window.showModalDialog("../NSDL/FrameBranchHelpList.htm"); 
			
			if(retVal != null)
			{	document.all("txtBranch").value=retVal.BranchCode; 
			}
 		}
		
		function configOnclick()
		{
				var oArg = new Object();	
				var oArgType= new Object();	
			
			if(document.all("chkTextReport").checked)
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
				///oArg.printedStationaryMax = 'N' ;
				oArg.topMarginMax  = 10;
				oArg.leftMarginMax = 10;			
				
				oArg.colPerLineMin = 90; 
				oArg.linesPerPageMin = 70 ;				
				///oArg.printedStationaryMax = 'N' ;
				oArg.topMarginMin  = 0;
				oArg.leftMarginMin = 0;							
				var oRetValue = window.showModalDialog("../core/POP_RPT_Config.aspx",oArg,"dialogWidth:400px;dialogHeight:300px");
				SetReportConfig(oRetValue); 
				document.all("DisplayType").value=oRetValue.DisplayType;
			}
			else
			{
				oArgType.ExportType=document.all("ExportType").value;
				var oReturnValue= window.showModalDialog("../nsdl/RPT_ExportType.aspx",oArgType,"dialogWidth:400px;dialogHeight:300px");
				document.all("ExportType").value= oReturnValue.ExportType;
				document.all("DisplayType").value= oReturnValue.Download;
			}
		}
		
		function OpenPrintWin()
		{
			window.open("PrintFile.aspx");	
		}
		function submitMe()
		{
			var retVal = false;
			
			var sFromDate = document.all("txtFromBusinessDate").value;
			var sToDate = document.all("txtToBusinessDate").value;
			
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
		function addhandlers(f)
		{
			for(var i = 0; i < f.length; i++)
			{
				var e = f[i];      
				if (e.name == "txtFromClientId" 
					|| e.name == "txtToClientId" 
					|| e.name == "txtBranch" 
					)
				{   
					e.onkeypress = new Function ("eventHandler('NUMBER')");		
				}        
				else if (e.name == "txtFromBusinessDate"
						|| e.name == "txtToBusinessDate"
				) 
				{   
					e.onkeydown = new Function("date_onkeydown();");
				} 
				else
				{
					e.onkeypress = new Function ("eventHandler('STRING')");	
				} 
			}
			return true;
		}
		function chkIsNomineePresent_onClick()
		{
		  
		}

		function chkDisplayMinor_onClick()
		{ 
		  
		  
		}
		
		function cmdViewPDF_onclick()
	    {
		// Get DP Details.
		
			Get_DP_Details();
			var ExpType="";
			//ExpType="PDF";
			ExpType=document.all("ExportType").value;
			var xml1="";
			Display=document.all("DisplayType").value;
			var Branch ="";
			var RegFromDate="NULL";
			var RegToDate="NULL";
			var FClientId ="";
			var TClientId ="";
			var SortBy ="";
			var NominationType="";
			
			var sFromDate = document.all("txtFromBusinessDate").value;
			var sToDate = document.all("txtToBusinessDate").value;
			
			if((document.all("txtFromBusinessDate").value =="dd/mm/yyyy") && (document.all("txtToBusinessDate").value =="dd/mm/yyyy"))
			{
					alert("Enter valid date range.");
					return false;
			}
			if((document.all("txtFromBusinessDate").value !="dd/mm/yyyy") && (document.all("txtToBusinessDate").value =="dd/mm/yyyy"))
			{
					alert("Enter valid date range.");
					return false;
			}
			if((document.all("txtFromBusinessDate").value =="dd/mm/yyyy") && (document.all("txtToBusinessDate").value !="dd/mm/yyyy"))
			{
					alert("Enter valid date range.");
					return false;
			}
			if(isDate(sFromDate,"dd-MM-yyyy") && isDate(sToDate,"dd-MM-yyyy"))
			{
				var retValCompare = compareDates(sFromDate,sToDate);
				if(!retValCompare)
				{
				alert("Error, From Date is greater than To Date.");
				return false;
				}
			}
			else
			{
				return false;
			}
			
			if(document.all("txtBranch").value != "")
			{
			
				Branch = document.all("txtBranch").value;
			}
			else	
			{
			    Branch ="ALL";
			}
			if(document.all("txtFromBusinessDate").value=="dd/mm/yyyy")
			{
				RegFromDate= "NULL";
				//FromDateDesc="ALL";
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
				FClientId = document.all("txtFromClientId").value;
			}
			else
			{
				FClientId = "NULL";
			}
			if(document.all("txtToClientId").value !="")
			{
				TClientId = document.all("txtToClientId").value;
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
				SortBy="A";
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
				var retValComp = compareDates(document.all("txtFromBusinessDate").value,document.all("txtToBusinessDate").value);
			
				if(!retValComp)
				{
				alert("Error, From Date is greater than To Date.");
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
		    xml1 += "<PARAM NAME=\"@Branch_Code\" VALUE=\"" + Branch + "\" TYPE=\"STRING\" SIZE=\"6\" />";
			//xml1 += "<PARAM NAME=\"@Location\" VALUE=\"" + "NULL" + "\" TYPE=\"STRING\" SIZE=\"15\" />";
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
		function cmdSearchClient_OnClick(Dest,Type)
		{ 
			var retVal; 
			retVal = window.showModalDialog("FrameBOClientHelpList.htm"); 
			if (retVal != null && Dest == "FROM")
				document.all("txtFromClientId").value=retVal.ClientId;
			else if (retVal != null && Dest == "TO")
				document.all("txtToClientId").value=retVal.ClientId;
			return;
		}
		
		</script>
	</HEAD>
	<body topMargin="2" onload="addhandlers(document.all);chkTextReport_onClick();" ms_positioning="GridLayout">
		<DIV style="Z-INDEX: 101; POSITION: absolute; WIDTH: 82.4%; HEIGHT: 288px; VISIBILITY: visible; TOP: 2px; LEFT: 40px">
			<form id="FRM_RPT_INS_InstructionDetails" method="post" target="tmpFrame" runat="server">
				<table>
					<tr>
						<td><asp:label id="lblTitle" runat="server" Width="235px" CssClass="pagetitle"> Nominee Register Report</asp:label></td>
					</tr>
					<tr>
						<td>&nbsp;<asp:label id="lblMsg" runat="server" Width="265px" ForeColor="Black"></asp:label></td>
					</tr>
				</table>
				<table style="BORDER-BOTTOM: 1px solid; BORDER-LEFT: 1px solid; WIDTH: 463px; HEIGHT: 128px; BORDER-TOP: 1px solid; BORDER-RIGHT: 1px solid"
					width="463">
					<tr>
						<td width="30%"></td>
						<td width="32%"></td>
						<td width="4%"></td>
						<td></td>
					</tr>
					<TR>
						<TD>Branch&nbsp;&nbsp;</TD>
						<TD colSpan="3"><asp:textbox id="txtBranch" tabIndex="1" runat="server" Width="83px" CssClass="inputtext" MaxLength="6"
								Height="20px"></asp:textbox>&nbsp; <INPUT class="inputbutton" id="cmdSearchBranch" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchBranch_onclick();"
								type="button" value="..." name="Button1" runat="server"></TD>
					</TR>
					<tr>
						<td>Registration Date</td>
						<td><INPUT class="inputtext" id="txtFromBusinessDate" onkeydown="date_onkeydown()" style="WIDTH: 82px; HEIGHT: 20px"
								maxLength="10" size="8" value="dd/mm/yyyy" runat="server"></td>
						<td>To&nbsp;</td>
						<td><INPUT class="inputtext" id="txtToBusinessDate" onkeydown="date_onkeydown()" style="WIDTH: 78px; HEIGHT: 20px"
								maxLength="10" size="7" value="dd/mm/yyyy" runat="server">&nbsp;</td>
					</tr>
					<TR>
						<TD>Client Id
						</TD>
						<TD><INPUT class="InputText" id="txtFromClientId" style="WIDTH: 83px; HEIGHT: 20px" maxLength="8"
								onchange="CopyTo(this.value,'txtToClientId');" size="8" name="txtFromDate" runat="server">&nbsp;
							<INPUT style="Z-INDEX: 0; WIDTH: 20px; HEIGHT: 20px" id="cmdFromSearchClient" class="InputButton"
								onclick="cmdSearchClient_OnClick('FROM');" value="..." type="button" name="Button1"></TD>
						<TD>To</TD>
						<TD><INPUT class="InputText" id="txtToClientId" style="WIDTH: 78px; HEIGHT: 20px" maxLength="8"
								size="7" name="txtFromDate" runat="server">&nbsp; <INPUT style="Z-INDEX: 0; WIDTH: 20px; HEIGHT: 20px" id="cmdToSearchClient" class="InputButton"
								onclick="cmdSearchClient_OnClick('TO');" value="..." type="button" name="Button2"></TD>
					</TR>
					<TR>
						<TD style="HEIGHT: 11px">Sort By</TD>
						<td colSpan="5"><INPUT id="optNRN" type="radio" value="" name="SortBy" runat="server">Nominee 
							Reg No&nbsp;<INPUT id="optBranchwise" type="radio" CHECKED value="" name="SortBy" runat="server">Branch
						</td>
					</TR>
					<TR>
						<TD>Nomination Type</TD>
						<td colSpan="5"><INPUT id="optWithNomination" type="radio" CHECKED value="" name="NominationType" runat="server">With 
							Nomination&nbsp;&nbsp;<INPUT id="optWithoutNomination" type="radio" value="" name="NominationType" runat="server">Negative 
							Nomination&nbsp; <INPUT id="optBoth" type="radio" value="" name="NominationType" runat="server">Both&nbsp;
						</td>
					</TR>
					<TR>
						<TD style="HEIGHT: 11px"></TD>
						<td colSpan="5"><input id="chkDisplayMinor" onclick="chkDisplayMinor_onClick();" type="checkbox" name="chkDisplayMinor"
								runat="server">Is Minor</td>
					</TR>
					<TR>
						<TD style="HEIGHT: 11px">Text Report Format</TD>
						<TD colSpan="5"><INPUT id="rdbPldFormat" type="radio" CHECKED value="rdbPldFormat" name="Format" runat="server">Old 
							Format&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; <INPUT id="rdbNewFormat" type="radio" value="rdbNewFormat" name="Format" runat="server">New 
							Format</TD>
					</TR>
					<TR>
						<TD align="right" colSpan="4">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<INPUT id="chkTextReport" onclick="chkTextReport_onClick()" type="checkbox" CHECKED name="chkTextReport"
								runat="server">Text File&nbsp;<asp:button id="cmdView" accessKey="V" runat="server" Width="80px" CssClass="inputbutton" Height="20px"
								Text="View Report"></asp:button><INPUT class="inputButton" id="cmdViewPDF" style="WIDTH: 80px; HEIGHT: 20px" onclick="return cmdViewPDF_onclick();"
								type="submit" value="View Report" name="cmdViewPDF" runat="server" accessKey="v">
							<INPUT class="inputButton" id="cmdConfig" style="WIDTH: 80px; HEIGHT: 20px" accessKey="F"
								onclick="configOnclick()" type="button" value="Configure" name="cmdConfig"> <INPUT class="inputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="c"
								onclick="cmdClear_onclick()" type="button" value="Clear" name="cmdClear"></TD>
					</TR>
					<TR>
						<TD align="right" colSpan="4"><INPUT id="ExportType" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="PDF" name="ExportType" runat="server"> <INPUT id="hdnFormFeed" style="WIDTH: 14px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="Y" name="hdnFormFeed" runat="server"> <INPUT id="hdnRightMargin" style="WIDTH: 12px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnRightMargin" runat="server"> <INPUT id="hdnBottomMargin" style="WIDTH: 14px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnBottomMargin" runat="server"> <INPUT id="hdnSessionUserId" style="WIDTH: 21px; HEIGHT: 20px" type="hidden" size="1" name="Hidden1"
								runat="server"> <INPUT id="hdnLeftMargin" style="WIDTH: 21px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="2" name="hdnLeftMargin" runat="server"> <INPUT id="hdnLinesPerPage" style="WIDTH: 29px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="70" name="hdnLinesPerPage" runat="server"> <INPUT id="hdnPrintedStny" style="WIDTH: 24px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="N" name="hdnPrintedStny" runat="server"> <INPUT id="hdnCharsPerRow" style="WIDTH: 27px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="98" name="hdnCharsPerRow" runat="server"><INPUT id="hdnTopMargin" style="WIDTH: 25px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="2" name="hdnTopMargin" runat="server"><INPUT id="RptXml" style="WIDTH: 32px; HEIGHT: 19px" type="hidden" size="1" name="RptXml"
								runat="server"> <INPUT id="DisplayType" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="VIEW" name="DisplayType" runat="server"></TD>
					</TR>
				</table>
				&nbsp;
			</form>
			<DIV></DIV>
		</DIV>
		<IFRAME id="tmpFrame" style="Z-INDEX: 102; POSITION: absolute; WIDTH: 374px; DISPLAY: none; HEIGHT: 15px; TOP: 295px; LEFT: 27px"
			name="tmpFrame"></IFRAME>
	</body>
</HTML>
