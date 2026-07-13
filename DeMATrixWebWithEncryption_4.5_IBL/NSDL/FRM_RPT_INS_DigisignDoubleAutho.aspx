<%@ Page language="c#" Codebehind="FRM_RPT_INS_DigisignDoubleAutho.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.FRM_RPT_INS_DigisignDoubleAutho" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>FRM_RPT_INS_DPMInstruction</title>
		<meta name="GENERATOR" content="Microsoft Visual Studio .NET 7.1">
		<meta name="CODE_LANGUAGE" content="C#">
		<meta name="vs_defaultClientScript" content="JavaScript">
		<meta name="vs_targetSchema" content="http://schemas.microsoft.com/intellisense/ie5">
		<LINK rel="stylesheet" type="text/css" href="css/eDPBOSS.css">
		<LINK rel="stylesheet" type="text/css" href="css/menu.css">
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../nsdl/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<script language="javascript">
		
		function optReportType_Click()
		{
			var IsDisabled = document.getElementById("OPtSum").checked;
			document.all("txtFromClient").disabled=IsDisabled;
			document.all("txtToClient").disabled=IsDisabled;
			document.all("cmdFromSearchClient").disabled=IsDisabled;
			document.all("cmdToSearchClient").disabled=IsDisabled;
			document.all("lstExceptionType").disabled=IsDisabled;
		}
		function cmdSearchClient_OnClick(Dest)
		{ 
			var oArg = new Object();
			retVal = window.showModalDialog("FrameBOClientHelpList.htm",oArg); 
			if (retVal != null && Dest == "FROM")
			{
				document.all("txtFromClient").value=retVal.ClientId;
				document.all("txtToClient").value=retVal.ClientId;
			}
			else if (retVal != null && Dest == "TO")
				document.all("txtToClient").value=retVal.ClientId;
			return;
		}
		function cmdClear_onclick()
		{			
			document.all("lstExceptionType").selectedIndex = 0;
			document.all("txtFromClient").value = "";
			document.all("txtToClient").value = "";
			document.all("txtBusinessFromDate").value = "dd/mm/yyyy";						
			document.all("txtBusinessToDate").value = "dd/mm/yyyy";	
			document.all("txtExeDtFrom").value="dd/mm/yyyy";
			document.all("txtExeDtTo").value="dd/mm/yyyy";					
			return ;
		}
		function configOnclick() 
		{
			var oArg = new Object();
			var oArgType= new Object();	
			oArgType.ExportType=document.all("ExportType").value;
			var oReturnValue= window.showModalDialog("RPT_ExportType.aspx",oArgType,"dialogWidth:400px;dialogHeight:300px");
			SetReportConfig(oReturnValue);
			document.all("ExportType").value= oReturnValue.ExportType;
			document.all("DisplayType").value= oReturnValue.Download;
		}
		function addhandlers(f)
		{
			for(var i = 0; i < f.length; i++)
			{
				var e = f[i];      
				if (e.name == "txtBranch" || e.name == "txtFromClient" || e.name == "txtToClient" || e.name == "txtHighValueLimit")
				{   
					e.onkeypress = new Function ("eventHandler('NUMBER')");		
				}        
				else if (e.name == "txtBusinessFromDate" || e.name == "txtBusinessToDate" || e.name == "txtExeDtFrom"|| e.name == "txtExeDtTo") 
				{   
					e.onkeydown = new Function("date_onkeydown();");
				} 
			}
			return true;
		}
		function cmdView_onClick()
		{
			var Errors ="";
			var sFromCliId=document.all("txtFromClient").value ;
			var sToCliId = document.all("txtToClient").value ;
			var FromDate = document.all("txtBusinessFromDate").value; 
			var ToDate = document.all("txtBusinessToDate").value;
			var ExeFromDate = document.all("txtExeDtFrom").value; 
			var ExeToDate = document.all("txtExeDtTo").value;
			
			if(trim(sFromCliId) == "" && trim(sToCliId) != "")
				{
					Errors =Errors +"Invalid Client Id range.\n";
					document.all("txtFromClient").focus();
				}
			else if(trim(sFromCliId) != "" && trim(sToCliId) == "")
				{
					Errors =Errors +"Invalid Client Id range.\n";
					document.all("txtFromClient").focus();
					
				}						
			else if(trim(sFromCliId) != "" && trim(sToCliId) != "")
				{
					var ClientIdFrom =  parseInt(trim(sFromCliId));
					var ClientIdTo =  parseInt(trim(sToCliId));
					
					if(ClientIdFrom > ClientIdTo)
					{
						Errors =Errors +"Client Id From cannot be greater than Client To.\n";
						document.all("txtFromClient").focus();
					}
					 
				}
				
			if(FromDate != "dd/mm/yyyy"  && !ValidateDate(FromDate))
				Errors = Errors + "\n Invalid Serach Filter From Date";
			if(FromDate != "dd/mm/yyyy" || ToDate != "dd/mm/yyyy")
			{
				if (FromDate == "dd/mm/yyyy")
				{
					alert("Enter valid Business From Date");
					return false;
				}
				if (ToDate == "dd/mm/yyyy")
				{
					alert("Enter valid Business To Date");
					return false;
				}
			
			}
			
			if(ToDate != "dd/mm/yyyy" && !ValidateDate(ToDate))
				Errors = Errors + "\n Invalid Serach Filter Business To Date";			
				if((FromDate != "dd/mm/yyyy") || (ToDate != "dd/mm/yyyy"))
				{
			
					var retValCompare = compareDates(FromDate,ToDate);
					if(retValCompare==false)
					{
					alert("Error, Business From Date is greater than Business To Date.");
					return false;
					}	
				}
			if(ExeFromDate != "dd/mm/yyyy" || ExeToDate != "dd/mm/yyyy")
			{
				if (ExeFromDate == "dd/mm/yyyy")
				{
					alert("Enter valid From Execution Date");
					return false;
				}
				if (ExeToDate == "dd/mm/yyyy")
				{
					alert("Enter valid Execution To Date");
					return false;
				}
			
			}	
			
			if(ExeToDate != "dd/mm/yyyy" && !ValidateDate(ExeToDate))
				Errors = Errors + "\n Invalid Serach Filter To Date";			
				if((ExeFromDate != "dd/mm/yyyy") || (ExeToDate != "dd/mm/yyyy"))
				{
			
					var retValCompare = compareDates(ExeFromDate,ExeToDate);
					if(retValCompare==false)
					{
					alert("Error, Execution Date From is greater than Execution To Date.");
					return false;
					}
				}
			if(sToCliId == "" && sFromCliId == "" && ExeFromDate == "dd/mm/yyyy" && ExeToDate == "dd/mm/yyyy" && FromDate == "dd/mm/yyyy" && ToDate == "dd/mm/yyyy")
				 {
				  alert("Enter either valid Client id or Execution Date or Business Date.");
				  return false;
				 }
				
			if(Errors != "")
			{
				alert(Errors);
				return false;
			}
			
			var ExceptionType;
			var ClientIdFrom;
			var ClientIdTo;
			var FromDate;
			var ToDate;
			var FromExecDate;
			var ToExecDate;
			var Display;
			var ReportType;
			var ReportName;
			
			if(document.getElementById("OPtSum").checked)
			{
				ReportType = "S";
				ReportName = "Summary";
			}
			else if (document.getElementById("OPtDtl").checked)
			{
				ReportType = "D";
				ReportName = "Details";
			}
			if(document.all("lstExceptionType").value!="Both")
				ExceptionType = document.all("lstExceptionType").value;
			else
				ExceptionType="Both";
			
			if(document.all("txtFromClient").value!="")
				ClientIdFrom=document.all("txtFromClient").value;
			else
				ClientIdFrom = null;
			
			if(document.all("txtToClient").value!="")
				ClientIdTo = document.all("txtToClient").value;
			else
				ClientIdTo =null;
			
			if(document.all("txtBusinessFromDate").value!="dd/mm/yyyy")
				FromDate = document.all("txtBusinessFromDate").value;
			else
				FromDate=null;
			
			if(document.all("txtBusinessToDate").value!="dd/mm/yyyy")
				ToDate=document.all("txtBusinessToDate").value;
			else
				ToDate=null;
			
			if(document.all("txtExeDtFrom").value!="dd/mm/yyyy")
			FromExecDate = document.all("txtExeDtFrom").value;
			else
			FromExecDate=null;
			
			if(document.all("txtExeDtTo").value!="dd/mm/yyyy")
			ToExecDate = document.all("txtExeDtTo").value;
			else
			ToExecDate=null;
			
			Display=document.all("DisplayType").value;
			var ExpType=document.all("ExportType").value
			
			var xml1="";
		    xml1 += "<REQUEST>";
			xml1 += "<REPORT REPORTNAME=\"XYZ\" EXPORTTYPE=\"";
			xml1 +=ExpType;
			xml1 +="\" RPTNAME=\"RPT_INS_DigisignDoubleAutho("+ReportName+").rpt\">";
			xml1 += "<PARAMETERS>";
		    xml1 += "<PARAM NAME=\"@ReportType\" VALUE=\"" + ReportType + "\" TYPE=\"STRING\" SIZE=\"3\" />";
		    xml1 += "<PARAM NAME=\"@FromClientId\" VALUE=\"" + ClientIdFrom + "\" TYPE=\"INT\" />";
			xml1 += "<PARAM NAME=\"@ToClientId\" VALUE=\"" + ClientIdTo + "\" TYPE=\"INT\" />";
			xml1 += "<PARAM NAME=\"@FromBusinessDate\" VALUE=\"" + FromDate + "\" TYPE=\"DATETIME\" SIZE=\"8\" />";
			xml1 += "<PARAM NAME=\"@ToBusinessDate\" VALUE=\"" + ToDate + "\" TYPE=\"DATETIME\" SIZE=\"8\" />";
			xml1 += "<PARAM NAME=\"@FromExecDate\" VALUE=\"" +  FromExecDate + "\" TYPE=\"DATETIME\" SIZE=\"8\" />";
			xml1 += "<PARAM NAME=\"@ToExecDate\" VALUE=\"" + ToExecDate + "\" TYPE=\"DATETIME\" SIZE=\"8\" />";
			xml1 += "<PARAM NAME=\"@ExceptionType\" VALUE=\"" + ExceptionType + "\" TYPE=\"STRING\" SIZE=\"15\" />";
			xml1 += "</PARAMETERS>";
		    xml1 += "<DISPLAYSETTING TYPE=\""+Display+"\" />";
			xml1 += "</REPORT>";
			xml1 += "</REQUEST>";
			//alert(xml1);
			document.all("Rptxml").value = escape(xml1);
			return true	;
		}
		
		 
		function body_onload()
		{
			
			
		}
		
		
		</script>
	</HEAD>
	<body onload="InitializeMenuArea();addhandlers(document.all);body_onload()">
		<DIV style="POSITION: absolute; WIDTH: 95%; VISIBILITY: visible; TOP: 5px; LEFT: 50px">
			<form id="FRM_RPT_DigisignElectronicInstructions" method="post" runat="server">
				<table>
					<TR>
						<TD style="HEIGHT: 20px" colSpan="3"><asp:label id="lblTitle" runat="server" Width="296px" CssClass="pagetitle">Digisign Electronic Instructions Report</asp:label></TD>
					</TR>
					<TR>
						<TD style="HEIGHT: 20px" colSpan="3"><asp:label id="lblMessage" runat="server" Width="296px" CssClass="LabelError"></asp:label><INPUT style="WIDTH: 16px; HEIGHT: 20px" id="hdnSessionUserId" size="1" type="hidden" name="Hidden1"
								runat="server"></TD>
					</TR>
				</table>
				<TABLE style="BORDER-BOTTOM: 1px solid; BORDER-LEFT: 1px solid; WIDTH: 500px; HEIGHT: 145px; BORDER-TOP: 1px solid; BORDER-RIGHT: 1px solid"
					id="Table2" border="0" cellSpacing="0" cellPadding="1">
					<TR>
						<TD style="WIDTH: 169px; HEIGHT: 23px">Report Type</TD>
						<TD style="WIDTH: 309px; HEIGHT: 23px"><INPUT id="OPtSum" value="S" type="radio" name="OPtRpt" runat="server" onclick="optReportType_Click();">Summary
							<INPUT id="OPtDtl" value="D" CHECKED type="radio" name="OPtRpt" runat="server" onclick="optReportType_Click();">&nbsp;Detail</TD>
					</TR>
					<TR>
						<TD style="WIDTH: 169px; HEIGHT: 17px">Exception type</TD>
						<TD style="HEIGHT: 17px">
							<SELECT style="WIDTH: 200px" id="lstExceptionType" name="lstExceptionType" runat="server">
								<option selected value="">Both</option>
								<option value="77">Dormant client instruction</option>
								<option value="83">High value instruction</option>
							</SELECT>
						</TD>
					</TR>
					<TR>
						<TD style="WIDTH: 169px; HEIGHT: 23px">Client Id</TD>
						<TD style="WIDTH: 309px; HEIGHT: 23px"><INPUT style="Z-INDEX: 0; WIDTH: 75px; HEIGHT: 20px" id="txtFromClient" class="inputtext"
								onchange="CopyTo(this.value,'txtToClient');" maxLength="8" name="txtFromClient" runat="server">&nbsp;<INPUT style="Z-INDEX: 0; WIDTH: 20px; HEIGHT: 20px" id="cmdFromSearchClient" class="InputButton"
								onclick="cmdSearchClient_OnClick('FROM');" value="..." type="button" name="cmdFromSearchClient">&nbsp;To
							<INPUT style="Z-INDEX: 0; WIDTH: 79px; HEIGHT: 20px" id="txtToClient" class="inputtext"
								maxLength="8" size="7" name="txtToClient" runat="server">&nbsp;<INPUT style="Z-INDEX: 0; WIDTH: 20px; HEIGHT: 20px" id="cmdToSearchClient" class="InputButton"
								onclick="cmdSearchClient_OnClick('TO');" value="..." type="button" name="cmdToSearchClient"></TD>
					</TR>
					<TR>
						<TD style="WIDTH: 170px; HEIGHT: 17px">Execution Date From</TD>
						<TD style="HEIGHT: 17px"><INPUT style="WIDTH: 77px; HEIGHT: 19px" id="txtExeDtFrom" class="inputtext" value="dd/mm/yyyy"
								maxLength="10" size="8" name="txtExeDtFrom" runat="server"> To <INPUT style="WIDTH: 77px; HEIGHT: 19px" id="txtExeDtTo" class="inputtext" value="dd/mm/yyyy"
								maxLength="10" size="8" name="txtExeDtTo" runat="server"></TD>
					</TR>
					<TR>
						<TD style="WIDTH: 170px; HEIGHT: 23px">Business Date From</TD>
						<TD style="WIDTH: 309px; HEIGHT: 23px"><INPUT style="Z-INDEX: 0; WIDTH: 77px; HEIGHT: 20px" id="txtBusinessFromDate" class="inputtext"
								value="dd/mm/yyyy" maxLength="10" size="7" name="txtFromDate" runat="server">&nbsp;To
							<INPUT style="Z-INDEX: 0; WIDTH: 77px; HEIGHT: 20px" id="txtBusinessToDate" class="InputText"
								value="dd/mm/yyyy" maxLength="10" size="7" name="txtBusinessToDate" runat="server"></TD>
					</TR>
					<TR>
						<TD colSpan="6" align="right">
							<INPUT style="Z-INDEX: 0; WIDTH: 32px; HEIGHT: 19px" id="RptXml" size="1" type="hidden"
								name="RptXml" runat="server"> <INPUT style="Z-INDEX: 0; WIDTH: 15px; HEIGHT: 19px" id="ExportType" maxLength="2" size="1"
								type="hidden" name="ExportType" runat="server" value="PDF"> <INPUT style="WIDTH: 20px; HEIGHT: 19px" id="hdnBottomMargin" value="0" maxLength="2" size="1"
								type="hidden" name="hdnBottomMargin" runat="server"> <INPUT style="WIDTH: 20px; HEIGHT: 19px" id="hdnRightMargin" value="0" maxLength="2" size="1"
								type="hidden" name="hdnRightMargin" runat="server"> <INPUT style="WIDTH: 20px; HEIGHT: 19px" id="hdnFormFeed" value="Y" maxLength="2" size="1"
								type="hidden" name="hdnFormFeed" runat="server"> <INPUT style="WIDTH: 25px; HEIGHT: 19px" id="hdnTopMargin" value="0" maxLength="2" size="1"
								type="hidden" name="hdnTopMargin" runat="server"> <INPUT style="WIDTH: 27px; HEIGHT: 19px" id="hdnCharsPerRow" value="90" maxLength="2" size="1"
								type="hidden" name="hdnCharsPerRow" runat="server"> <INPUT style="WIDTH: 24px; HEIGHT: 19px" id="hdnPrintedStny" value="Y" maxLength="2" size="1"
								type="hidden" name="hdnPrintedStny" runat="server"> <INPUT style="WIDTH: 29px; HEIGHT: 19px" id="hdnLinesPerPage" value="70" maxLength="2"
								size="1" type="hidden" name="hdnLinesPerPage" runat="server"> <INPUT style="WIDTH: 21px; HEIGHT: 19px" id="hdnLeftMargin" value="0" maxLength="2" size="1"
								type="hidden" name="hdnLeftMargin" runat="server"><INPUT style="WIDTH: 15px; HEIGHT: 19px" id="DisplayType" value="VIEW" maxLength="2" size="1"
								type="hidden" name="DisplayType" runat="server">&nbsp;&nbsp;<INPUT accessKey="chkExcelRecordFile" style="Z-INDEX: 0" id="chkExcelRecordFile" type="checkbox" name="chkExcelRecordFile" runat="server">
							<DIV style="Z-INDEX: 0; WIDTH: 100px; DISPLAY: inline; HEIGHT: 15px" ms_positioning="FlowLayout">Excel 
								Record File</DIV>
							
							&nbsp;&nbsp; <INPUT accessKey="V" style="WIDTH: 88px; HEIGHT: 20px" id="cmdView" class="InputButton"
								tabIndex="0" onclick="return cmdView_onClick();" value="View Report" type="submit" name="cmdView"
								runat="server"> <INPUT accessKey="f" style="WIDTH: 80px; HEIGHT: 20px;display:none;" id="cmdConfig" class="inputButton"
								onclick="configOnclick()" value="Configure" type="button" name="cmdConfig"> <INPUT accessKey="C" style="WIDTH: 80px; HEIGHT: 20px" id="cmdClear" class="inputButton"
								onclick="cmdClear_onclick()" value="Clear" type="button" name="cmdClear"></TD>
					</TR>
				</TABLE>
			</form>
		</DIV>
	</body>
</HTML>
