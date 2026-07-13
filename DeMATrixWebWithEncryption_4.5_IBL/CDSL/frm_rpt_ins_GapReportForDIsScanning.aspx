<%@ Page language="c#" Codebehind="frm_rpt_ins_GapReportForDIsScanning.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.frm_rpt_ins_GapReportForDIsScanning" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>frm_rpt_ins_GapReportForDIsScanning</title>
		<meta name="GENERATOR" Content="Microsoft Visual Studio .NET 7.1">
		<meta name="CODE_LANGUAGE" Content="C#">
		<meta name="vs_defaultClientScript" content="JavaScript">
		<meta name="vs_targetSchema" content="http://schemas.microsoft.com/intellisense/ie5">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../core/scripts/Masking.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../cdsl/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<script language="javascript">
		function addhandlers(f)
		{  
			
			for(var i = 0; i < f.length; i++)
			{
				var e = f[i];      
				if (e.name == "txtExeDtFrom"|| e.name == "txtExeDtTo" || e.name == "txtInwardDtFrom" || e.name == "txtInwardDtTo") 
				{   
					e.onkeydown = new Function("date_onkeydown();");
				}
				if(e.name == "txtLocation")
				{
				e.onkeypress = new Function ("eventHandler('FILTER')") ;	
				}  
				if(e.name == "txtLocation" || e.name == "txtSlipNo" || e.name == "txtBranch")
				{
				e.onkeypress = new Function ("eventHandler('NUMBER', '')") ;	
				}  
			}
			 
			return true;
		}
		function cmdSearchLocations_onclick() 
		{
			var sUserId; 
			//sUserId = document.all("hdnSessionUserId").value; 
			var retVal;
			retVal = window.showModalDialog("../Core/frameLocationHelpList.htm"); 
			if(retVal != null)
			{	
			document.all("txtLocation").value=retVal.LocationId; 
			//document.all("txtLocationName").value=retVal.LocationName; 
			}
 
        }
        function cmdSearchBranch_onclick()
		{
		var oArg = null;
		var retVal = window.showModalDialog("../CDSL/FrameBranchHelpList.htm",oArg);			
		if (retVal != null)
			{				
				document.all("txtBranch").value =retVal.BranchCode;
			}
		}
		
		function cmdView_onClick()
		{
			var Errors ="";
			var FromDate = document.all("txtExeDtFrom").value; 
			var ToDate = document.all("txtExeDtTo").value;
			var InwardFromDate = document.all("txtInwardDtFrom").value; 
			var InwardToDate = document.all("txtInwardDtTo").value;
			if(!ValidateDate(FromDate))
				Errors = Errors + "\n Invalid Serach Filter From Date";
			if(FromDate != "dd/mm/yyyy" || ToDate != "dd/mm/yyyy")
			{
				if (FromDate == "dd/mm/yyyy")
				{
					alert("Enter valid From Execution Date")
					return false;
				}
				if (ToDate == "dd/mm/yyyy")
				{
					alert("Enter valid Execution To Date")
					return false;
				}
			
			}
			if(InwardFromDate != "dd/mm/yyyy" || InwardToDate != "dd/mm/yyyy")
			{
				if (InwardFromDate == "dd/mm/yyyy")
				{
					alert("Enter valid From Inward Date")
					return false;
				}
				if (InwardToDate == "dd/mm/yyyy")
				{
					alert("Enter valid Inward To Date")
					return false;
				}
			
			}				
			if(!ValidateDate(ToDate))
				Errors = Errors + "\n Invalid Serach Filter To Date";			
				if((FromDate != "dd/mm/yyyy") || (ToDate != "dd/mm/yyyy"))
				{
					var retValCompare = compareDates(FromDate,ToDate);
					if(retValCompare==false)
					{
					alert("Error, Execution Date From is greater than Execution To Date.");
					return false;
					}
				}
			if(!ValidateDate(InwardFromDate))
				Errors = Errors + "\n Invalid Serach Filter From Date";
					
			if(!ValidateDate(InwardToDate))
				Errors = Errors + "\n Invalid Serach Filter To Date";			
				if((InwardFromDate != "dd/mm/yyyy") || (InwardToDate != "dd/mm/yyyy"))
				{
					var retValCompare = compareDates(InwardFromDate,InwardToDate);
					if(retValCompare==false)
					{
					alert("Error, Inward Date From is greater than Inward To Date.");
					return false;
					}
				}
			if(Errors != "")
			{
				alert(Errors);
				return false;
			}
			
			var ScanType;
			var SlipSeries;
			var SlipNo;
			var INST_CODE;
			var StatusScan;
			var SlipWithAnnx;
			var SlipWithReason;
			var SlipWithoutReason;
			var BranchCode;
			var LocationID;
			var FromExecDate;
			var ToExecDate;
			var InwardMode;
			var InwardFromExecDat;
			var InwardToExecDate;
			var Display;
			
		    if(document.getElementById("optPendingSlips").checked)
				ScanType="Pending";
			else if(document.all("optUploadSlips").checked)
				ScanType = "Uploaded";
			else
				ScanType="ALL"
			if(document.all("txtSlipSeries").value!="")
			{
				SlipSeries=document.all("txtSlipSeries").value;
			}
			else
				SlipSeries = null;
		    if(document.all("txtSlipSeries").value!="")
		    {
			 SlipSeries=document.all("txtSlipSeries").value;
		    }
		    else
			SlipSeries = null;
			if(document.all("txtSlipNo").value!="")
			{
			 SlipNo = document.all("txtSlipNo").value;
			}
			else
			 SlipNo =null;
			 if(document.all("lstInstructionType").value!="ALL")
			INST_CODE = document.all("lstInstructionType").value;
			else
			INST_CODE="ALL";
			if(document.all("lstStatusScan").value!="ALL")
				StatusScan=document.all("lstStatusScan").value;
			else
				StatusScan="ALL";
			if(document.all("chkAnnexure").checked)
				SlipWithAnnx="Y"
			else
				SlipWithAnnx="N";
			if(document.all("chkSlipWithoutReason").checked)
				SlipWithoutReason="Y"
			else
				SlipWithoutReason="N";
			if(document.all("chkSlipWithReason").checked)
				SlipWithReason="Y"
			else
				SlipWithReason="N";
			if(document.all("txtBranch").value!="")
			BranchCode = document.all("txtBranch").value;
			else
			BranchCode=null;
			if(document.all("txtLocation").value!="")
			LocationID = document.all("txtLocation").value;
			else
			LocationID=null;
			if(document.all("txtExeDtFrom").value!="dd/mm/yyyy")
			FromExecDate = document.all("txtExeDtFrom").value;
			else
			FromExecDate=null;
			if(document.all("txtExeDtTo").value!="dd/mm/yyyy")
			ToExecDate = document.all("txtExeDtTo").value;
			else
			ToExecDate=null;
			if(document.all("lstInwardMode").value!="ALL")
			InwardMode = document.all("lstInwardMode").value;
			else
			InwardMode="ALL";
			if(document.all("txtInwardDtFrom").value!="dd/mm/yyyy")
			InwardFromExecDat = document.all("txtInwardDtFrom").value;
			else
			InwardFromExecDat=null;
			if(document.all("txtInwardDtTo").value!="dd/mm/yyyy")
			InwardToExecDate = document.all("txtInwardDtTo").value;
			else
			InwardToExecDate=null;
			Display=document.all("DisplayType").value;
			var ExpType="PDF";
			var xml1="";
		    xml1 += "<REQUEST>";
			xml1 += "<REPORT REPORTNAME=\"XYZ\" EXPORTTYPE=\"";
			xml1 +=ExpType;
			xml1 +="\" RPTNAME=\"RPT_INS_GapReportForDIsScanning.rpt\">";
			xml1 += "<PARAMETERS>";
			xml1 += "<PARAM NAME=\"@ScanType\" VALUE=\"" + ScanType + "\" TYPE=\"STRING\" SIZE=\"30\" />";
			xml1 += "<PARAM NAME=\"@SlipSeries\" VALUE=\"" + SlipSeries + "\" TYPE=\"STRING\" SIZE=\"12\" />";
			xml1 += "<PARAM NAME=\"@SlipNo\" VALUE=\"" + SlipNo + "\" TYPE=\"NUMERIC\" SIZE=\"2\" />";
		    xml1 += "<PARAM NAME=\"@INST_CODE\" VALUE=\"" + INST_CODE + "\" TYPE=\"STRING\" SIZE=\"2\" />";
		    xml1 += "<PARAM NAME=\"@ScanStatus\" VALUE=\"" + StatusScan + "\" TYPE=\"STRING\" SIZE=\"30\" />";
			xml1 += "<PARAM NAME=\"@SlipWithAnnx\" VALUE=\"" + SlipWithAnnx + "\" TYPE=\"STRING\" SIZE=\"1\" />";
			xml1 += "<PARAM NAME=\"@SlipWithReason\" VALUE=\"" + SlipWithReason + "\" TYPE=\"STRING\" SIZE=\"1\" />";
			xml1 += "<PARAM NAME=\"@SlipWithoutReason\" VALUE=\"" + SlipWithoutReason + "\" TYPE=\"STRING\" SIZE=\"1\" />";
		    xml1 += "<PARAM NAME=\"@BranchCode\" VALUE=\"" + BranchCode + "\" TYPE=\"CHAR\" SIZE=\"6\" />";
			xml1 += "<PARAM NAME=\"@LocationID\" VALUE=\"" + LocationID + "\" TYPE=\"STRING\" SIZE=\"15\" />";
			xml1 += "<PARAM NAME=\"@FromExecDate\" VALUE=\"" + FromExecDate + "\" TYPE=\"DATETIME\" SIZE=\"8\" />";
			xml1 += "<PARAM NAME=\"@ToExecDate\" VALUE=\"" + ToExecDate + "\" TYPE=\"DATETIME\" SIZE=\"8\" />";
			xml1 += "<PARAM NAME=\"@InwardMode\" VALUE=\"" + InwardMode + "\" TYPE=\"STRING\" SIZE=\"10\" />";
			xml1 += "<PARAM NAME=\"@InwardFromExecDate\" VALUE=\"" + InwardFromExecDat + "\" TYPE=\"DATETIME\" SIZE=\"8\" />";
			xml1 += "<PARAM NAME=\"@InwardToExecDate\" VALUE=\"" + InwardToExecDate + "\" TYPE=\"DATETIME\" SIZE=\"8\" />";
					    
			xml1 += "</PARAMETERS>";
			//xml1 += "<FORMULAFIELDS>";
			//xml1 += "<FRMFLD NAME=\"sDateFrom\" VALUE=\""+DateFromDesc+"\" />";
			//xml1 += "<FRMFLD NAME=\"sDateTo\" VALUE=\""+DateToDesc+"\" />";
			//xml1 += "</FORMULAFIELDS>";
		    xml1 += "<DISPLAYSETTING TYPE=\""+Display+"\" />";
			xml1 += "</REPORT>";
			xml1 += "</REQUEST>";
			//alert(xml1);
			document.all("Rptxml").value = escape(xml1);
			return true	;
		}
		function configOnclick()
		{
			var oArgType= new Object();	
			var oArg = new Object();	
			{
				var oReturnValue= window.showModalDialog("../CDSL/RPT_ExportType.aspx",oArgType,"dialogWidth:400px;dialogHeight:300px");
				SetReportConfig(oRetValue);
				//SetReportTypeConfig(oReturnValue);
				document.all("ExportType").value= oReturnValue.ExportType;
				document.all("DisplayType").value= oReturnValue.Download;
			}	
		}
		function ClearFilter()
		{
		 document.all("txtSlipSeries").value="";
		 document.all("txtSlipNo").value="";
		 document.all("txtBranch").value="";
		 document.all("txtLocation").value="";
		 document.all("txtExeDtFrom").value="dd/mm/yyyy";
		 document.all("txtExeDtTo").value="dd/mm/yyyy";
		 document.all("lstInstructionType").value="ALL";
		 document.getElementById("optPendingSlips").checked=true;
		 document.all("optUploadSlips").checked=false;
		 document.all("optBoth").checked=false;
		 document.all("lstStatusScan").value="ALL";
		 document.all("txtInwardDtFrom").value="dd/mm/yyyy";
		 document.all("txtInwardDtTo").value="dd/mm/yyyy";
		 document.all("lstInwardMode").value="ALL";
		 document.all("chkAnnexure").checked=false;
		 document.all("chkSlipWithoutReason").checked=false;
		 document.all("chkSlipWithReason").checked=false;
		}
		function chkSlipWithoutReason_click()
		{
		 if(document.all("chkSlipWithReason").checked)
		 {
		  alert("You can not check if Display Slips with Revision Reason is checked.");
		  return false;
		 }
		}
		function chkSlipWithReason_click()
		{
		 if(document.all("chkSlipWithoutReason").checked)
		 {
		  alert("You can not check if Display Slips with No Revision is checked.");
		  return false;
		 }
		}
		</script>
	</HEAD>
	<body onload="InitializeMenuArea();addhandlers(document.all)" MS_POSITIONING="GridLayout">
		<DIV style="POSITION: absolute; WIDTH: 95%; VISIBILITY: visible; TOP: 5px; LEFT: 50px">
			<form id="frm_rpt_ins_GapReportForDIsScanning" method="post" runat="server">
				<table>
					<tr>
						<td><asp:label id="lblTitle" runat="server" BackColor="Transparent" CssClass="pagetitle" Width="233px">DIS Image Status Report</asp:label></td>
					</tr>
					<tr>
						<td><asp:label id="lblMessage" runat="server" Width="131px"></asp:label></td>
					</tr>
				</table>
				<TABLE style="BORDER-BOTTOM: 1px solid; BORDER-LEFT: 1px solid; WIDTH: 517px; HEIGHT: 174px; BORDER-TOP: 1px solid; BORDER-RIGHT: 1px solid"
					id="Table1" border="0" cellSpacing="0" cellPadding="1" width="517">
					<TR>
						<TD style="HEIGHT: 17px">Report For</TD>
						<TD style="HEIGHT: 17px">
							<INPUT id="optPendingSlips" CHECKED type="radio" name="optPendingSlips" runat="server">Pending 
							Slips <INPUT id="optUploadSlips" type="radio" name="optPendingSlips" runat="server">Uploaded 
							Slips <INPUT id="optBoth" type="radio" name="optPendingSlips" runat="server">Both
						</TD>
					</TR>
					<TR>
						<td>
							<P>Status Scan</P>
						</td>
						<td style="WIDTH: 220px; HEIGHT: 17px"><SELECT style="WIDTH: 220px; HEIGHT: 20px" id="lstStatusScan" name="lstStatusScan" runat="server">
								<OPTION selected value="ALL">ALL</OPTION>
								<OPTION value="NS">Not Scanned</OPTION>
								<OPTION value="SN">Scanned &amp; Not Authorised</OPTION>
								<OPTION value="SA">Scanned &amp; Authorised</OPTION>
							</SELECT>
						</td>
					</TR>
					<TR>
						<td>
							<P>Slip Number</P>
						</td>
						<td style="WIDTH: 220px; HEIGHT: 17px"><INPUT style="WIDTH: 70px; HEIGHT: 20px" id="txtSlipSeries" class="InputText" tabIndex="0"
								maxLength="8" size="6" name="txtSlipSeries" runat="server"><INPUT style="WIDTH: 121px; HEIGHT: 20px" id="txtSlipNo" class="InputText" tabIndex="0"
								maxLength="10" size="17" name="txtSlipNo" runat="server">&nbsp;</td>
					</TR>
					<TR>
						<td style="WIDTH: 120px; HEIGHT: 17px">Branch</td>
						<td style="WIDTH: 215px; HEIGHT: 17px"><asp:textbox onblur="addZerosToLeft(this)" style="Z-INDEX: 0" id="txtBranch" runat="server" CssClass="inputtext"
								Width="84px" MaxLength="6" Height="20px"></asp:textbox>&nbsp;<INPUT style="Z-INDEX: 0; WIDTH: 20px; HEIGHT: 20px" id="cmdSearchBranch" class="inputbutton"
								onclick="cmdSearchBranch_onclick();" value="..." type="button" name="cmdSearchBranch"></td>
					</TR>
					<TR>
						<td style="HEIGHT: 17px">Location</td>
						<td style="WIDTH: 215px; HEIGHT: 17px"><asp:textbox onblur="addZerosToLeft(this)" id="txtLocation" runat="server" CssClass="inputtext"
								Width="84px" MaxLength="6" Height="20px"></asp:textbox>&nbsp;<BUTTON style="Z-INDEX: 0; WIDTH: 20px; HEIGHT: 20px" id="cmdSearchLocations" class="InputButton"
								onclick="cmdSearchLocations_onclick();" name="cmdSaveBtn" runat="server">...</BUTTON></td>
						<td style="HEIGHT: 24px"></td>
					</TR>
					<TR>
						<TD style="HEIGHT: 17px">Instruction</TD>
						<TD style="HEIGHT: 17px"><SELECT style="WIDTH: 220px; HEIGHT: 20px" id="lstInstructionType" name="lstInstructionType"
								runat="server"></SELECT>
							&nbsp;&nbsp;&nbsp;</TD>
					</TR>
					<TR>
						<TD style="HEIGHT: 17px">Execution Date From</TD>
						<TD style="HEIGHT: 17px"><INPUT style="WIDTH: 81px; HEIGHT: 19px" id="txtExeDtFrom" class="inputtext" value="dd/mm/yyyy"
								maxLength="10" size="8" name="txtExeDtFrom" runat="server">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 
							To <INPUT style="WIDTH: 80px; HEIGHT: 19px" id="txtExeDtTo" class="inputtext" value="dd/mm/yyyy"
								maxLength="10" size="8" name="txtExeDtTo" runat="server"></TD>
					</TR>
					<TR>
						<TD style="HEIGHT: 17px">Inward Date Range</TD>
						<TD style="HEIGHT: 17px"><INPUT style="WIDTH: 81px; HEIGHT: 19px" id="txtInwardDtFrom" class="inputtext" value="dd/mm/yyyy"
								maxLength="10" size="8" name="txtInwardDtFrom" runat="server">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 
							To <INPUT style="WIDTH: 80px; HEIGHT: 19px" id="txtInwardDtTo" class="inputtext" value="dd/mm/yyyy"
								maxLength="10" size="8" name="txtInwardDtTo" runat="server"></TD>
					</TR>
					<TR>
						<TD style="HEIGHT: 17px">Inward Mode</TD>
						<TD style="HEIGHT: 17px"><SELECT style="WIDTH: 220px; HEIGHT: 20px" id="lstInwardMode" name="lstInwardMode" runat="server">
								<OPTION selected value="ALL">ALL</OPTION>
								<OPTION value="0">By Hand</OPTION>
								<OPTION value="1">By Fax</OPTION>
								<OPTION value="E">By Electronic</OPTION>
							</SELECT>
						</TD>
					</TR>
					<TR>
						<TD style="HEIGHT: 17px"></TD>
						<TD style="HEIGHT: 17px"><INPUT id="chkAnnexure" type="checkbox" runat="server" name="chkAnnexure">Display 
							only Slips Annexure
						</TD>
					</TR>
					<TR>
						<TD style="HEIGHT: 17px"></TD>
						<TD style="HEIGHT: 17px">
							<INPUT id="chkSlipWithoutReason" type="checkbox" runat="server" name="chkNoRevision" onclick="return chkSlipWithoutReason_click();">Display 
							Slips with No Revision
						</TD>
					</TR>
					<TR>
						<TD style="HEIGHT: 17px"></TD>
						<TD style="HEIGHT: 17px"><INPUT id="chkSlipWithReason" runat="server" type="checkbox" name="chkRevision" onclick="return chkSlipWithReason_click();">Display 
							Slips with Revisions
						</TD>
					</TR>
					<TR>
						<td style="HEIGHT: 17px"></td>
						<TD style="HEIGHT: 17px" colSpan="2" align="right"><INPUT style="Z-INDEX: 0; WIDTH: 15px; HEIGHT: 19px" id="DisplayType" value="VIEW" maxLength="2"
								size="1" type="hidden" name="DisplayType" runat="server"><INPUT style="Z-INDEX: 0; WIDTH: 20px; HEIGHT: 19px" id="ExportType" value="PDF" maxLength="2"
								size="1" type="hidden" name="ExportType" runat="server"><INPUT style="Z-INDEX: 0; WIDTH: 32px; HEIGHT: 19px" id="RptXml" size="1" type="hidden"
								name="RptXml" runat="server"><INPUT style="WIDTH: 88px; HEIGHT: 20px" id="cmdView" class="InputButton" tabIndex="0"
								onclick="return cmdView_onClick();" value="View Report" type="submit" name="cmdView" runat="server" accessKey="V">&nbsp;
							<INPUT accessKey="F" style="WIDTH: 80px; DISPLAY: none; HEIGHT: 20px" id="cmdConfig" class="inputButton"
								onclick="configOnclick()" value="Configure" type="button" name="cmdConfig"> <INPUT accessKey="C" style="WIDTH: 80px; HEIGHT: 20px" id="cmdClear" class="inputButton"
								onclick="ClearFilter()" value="Clear" type="button" name="cmdClear"></TD>
					</TR>
				</TABLE>
			</form>
		</DIV>
	</body>
</HTML>
