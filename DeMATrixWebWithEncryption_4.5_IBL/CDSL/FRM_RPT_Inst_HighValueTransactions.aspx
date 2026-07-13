<%@ Page language="c#" Codebehind="FRM_RPT_Inst_HighValueTransactions.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.Help.FRM_RPT_Inst_HighValueTransactions" %>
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
		<SCRIPT language="Javascript" src="../Scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<script language="javascript">
		function cmdSearchBranch_onclick()
		{
		var oArg = null;
		var retVal = window.showModalDialog("FrameBranchHelpList.htm",oArg);			
		if (retVal != null)
			{				
				document.all("txtBranch").value =retVal.BranchCode;
			}
		}
		function cmdSearchClient_OnClick(Dest)
		{ 
			var oArg = new Object();
			retVal = window.showModalDialog("FrameBOClientHelpList.htm",oArg); 
			if (retVal != null && Dest == "FROM")
			{
				document.all("txtFromClient").value=retVal.ClientId.substring(8,16);
				document.all("txtToClient").value=retVal.ClientId.substring(8,16);
			}
			else if (retVal != null && Dest == "TO")
				document.all("txtToClient").value=retVal.ClientId.substring(8,16);
			return;
		}
		function cmdClear_onclick()
		{			
			document.all("lstInstructionCode").selectedIndex = 0;
			document.all("txtFromClient").value = "";
			document.all("txtToClient").value = "";
			document.all("txtBranch").value = "";	
			document.all("txtHighValueLimit").value = "";						
			document.all("txtInstFromDate").value = "dd/mm/yyyy";						
			document.all("txtInstToDate").value = "dd/mm/yyyy";	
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
				else if (e.name == "txtInstFromDate" || e.name == "txtInstToDate" || e.name == "txtExeDtFrom"|| e.name == "txtExeDtTo") 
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
			var FromDate = document.all("txtInstFromDate").value; 
			var ToDate = document.all("txtInstToDate").value;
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
					//var ClientIdFrom =  parseInt(trim(sFromCliId));
					//var ClientIdTo =  parseInt(trim(sToCliId));
					if(sFromCliId > sToCliId)
					{
						Errors =Errors +"Client Id From cannot be greater than Client To.\n";
						document.all("txtFromClient").focus();
					}
					 
				}
			
			if(!ValidateDate(FromDate))
				Errors = Errors + "\n Invalid Serach Filter From Date";
			if(FromDate != "dd/mm/yyyy" || ToDate != "dd/mm/yyyy")
			{
				if (FromDate == "dd/mm/yyyy")
				{
					alert("Enter valid Instruction From Date");
					return false;
				}
				if (ToDate == "dd/mm/yyyy")
				{
					alert("Enter valid Instruction To Date");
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
					alert("Error, Instruction Date From is greater than Instruction To Date.");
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
			if(!ValidateDate(ExeToDate))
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
				  alert("Enter either valid Client id or Execution Date or Instruction Entry Date.");
				  return false;
				 }
			if(Errors != "")
			{
				alert(Errors);
				return false;
			}
			
			var INST_CODE;
			var ClientIdFrom;
			var ClientIdTo;
			var FromDate;
			var ToDate;
			var FromExecDate;
			var ToExecDate;
			var BranchCode;
			var HighValueLimit;
			var ReportType;
			var Display;
			
			if(document.all("OPtSum").checked==true)
				ReportType = "S";
			else
				ReportType = "D";
			if(document.all("lstInstructionCode").value!="ALL")
				INST_CODE = document.all("lstInstructionCode").value;
			else
				INST_CODE="ALL";
			if(document.all("txtFromClient").value!="")
				ClientIdFrom= document.all("txtFromClientDPID").value+document.all("txtFromClient").value;
			else
				ClientIdFrom = null;
			if(document.all("txtToClient").value!="")
				ClientIdTo = document.all("txtToClientDPID").value+document.all("txtToClient").value;
			else
				ClientIdTo =null;
			if(document.all("txtInstFromDate").value!="dd/mm/yyyy")
				FromDate = document.all("txtInstFromDate").value;
			else
				FromDate=null;
			if(document.all("txtInstToDate").value!="dd/mm/yyyy")
				ToDate=document.all("txtInstToDate").value;
			else
				ToDate=null;
			if(document.all("txtBranch").value!="")
			BranchCode = document.all("txtBranch").value;
			else
			BranchCode=null;
			if(document.all("txtExeDtFrom").value!="dd/mm/yyyy")
			FromExecDate = document.all("txtExeDtFrom").value;
			else
			FromExecDate=null;
			if(document.all("txtExeDtTo").value!="dd/mm/yyyy")
			ToExecDate = document.all("txtExeDtTo").value;
			else
			ToExecDate=null;
			if(document.all("txtHighValueLimit").value!="")
			HighValueLimit = document.all("txtHighValueLimit").value;
			else
			HighValueLimit="0";
			Display=document.all("DisplayType").value;
			var ExpType=document.all("EXPORTTYPE").value;
			var xml1="";
		    xml1 += "<REQUEST>";
			xml1 += "<REPORT REPORTNAME=\"XYZ\" EXPORTTYPE=\"";
			xml1 +=ExpType;
			if(document.all("OPtDtl").checked)
				xml1 +="\" RPTNAME=\"RPT_HighValueTransactions(Detailed).rpt\">";
			else
				xml1 +="\" RPTNAME=\"RPT_HighValueTransactions(Summary).rpt\">";
			xml1 += "<PARAMETERS>";
		    xml1 += "<PARAM NAME=\"@INST_CODE\" VALUE=\"" + INST_CODE + "\" TYPE=\"STRING\" SIZE=\"3\" />";
		    xml1 += "<PARAM NAME=\"@FromClientId\" VALUE=\"" +ClientIdFrom + "\" TYPE=\"STRING\" SIZE=\"16\" />";
			xml1 += "<PARAM NAME=\"@ToClientId\" VALUE=\"" + ClientIdTo + "\" TYPE=\"STRING\" SIZE=\"16\" />";
		    xml1 += "<PARAM NAME=\"@BranchCode\" VALUE=\"" + BranchCode + "\" TYPE=\"CHAR\" SIZE=\"6\" />";
			xml1 += "<PARAM NAME=\"@businessDateFrom\" VALUE=\"" + FromExecDate + "\" TYPE=\"DATETIME\" SIZE=\"8\" />";
			xml1 += "<PARAM NAME=\"@businessDateTo\" VALUE=\"" + ToExecDate + "\" TYPE=\"DATETIME\" SIZE=\"8\" />";
			xml1 += "<PARAM NAME=\"@exeDateFrom\" VALUE=\"" + FromDate + "\" TYPE=\"DATETIME\" SIZE=\"8\" />";
			xml1 += "<PARAM NAME=\"@exeDateTo\" VALUE=\"" + ToDate + "\" TYPE=\"DATETIME\" SIZE=\"8\" />";
			xml1 += "<PARAM NAME=\"@TransAmount\" VALUE=\"" + HighValueLimit + "\" TYPE=\"NUMERIC\" SIZE=\"18\" />";
			xml1 += "<PARAM NAME=\"@Report_type\" VALUE=\"" + ReportType + "\" TYPE=\"CHAR\" SIZE=\"1\" />";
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
			//var businessDate = window.parent.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;
			//if(document.all("txtInstFromDate").value == "dd/mm/yyyy")
			//{
			//	document.all("txtInstFromDate").value =  businessDate;
			//	document.all("txtInstToDate").value= businessDate;
			//}
		}
		
		
		</script>
	</HEAD>
	<body onload="InitializeMenuArea();addhandlers(document.all);body_onload()">
		<DIV style="POSITION: absolute; WIDTH: 95%; VISIBILITY: visible; TOP: 5px; LEFT: 50px">
			<form id="FRM_RPT_Inst_HighValueTransactions" method="post" runat="server">
				<table>
					<TR>
						<TD style="HEIGHT: 20px" colSpan="3"><asp:label id="lblTitle" runat="server" CssClass="pagetitle" Width="264px">High Value Transactions Report</asp:label></TD>
					</TR>
					<TR>
						<TD style="HEIGHT: 20px" colSpan="3"><asp:label id="lblMessage" runat="server" CssClass="LabelError" Width="142px"></asp:label><INPUT style="WIDTH: 16px; HEIGHT: 20px" id="hdnSessionUserId" size="1" type="hidden" name="Hidden1"
								runat="server"></TD>
					</TR>
				</table>
				<TABLE style="BORDER-BOTTOM: 1px solid; BORDER-LEFT: 1px solid; WIDTH: 600px; HEIGHT: 145px; BORDER-TOP: 1px solid; BORDER-RIGHT: 1px solid"
					id="Table2" border="0" cellSpacing="0" cellPadding="1">
					<TR>
						<TD style="WIDTH: 130px; HEIGHT: 23px">Report Type</TD>
						<TD style="WIDTH: 309px; HEIGHT: 23px"><INPUT id="OPtSum" value="OPtSum" type="radio" name="OPtRpt" runat="server">Summary
							<INPUT id="OPtDtl" value="OPtDtl" CHECKED type="radio" name="OPtRpt" runat="server">&nbsp;Detail</TD>
					</TR>
					<TR>
						<TD style="HEIGHT: 17px">Instruction</TD>
						<TD style="HEIGHT: 17px"><SELECT style="WIDTH: 200px" id="lstInstructionCode" name="lstInstructionCode" runat="server">
								<OPTION selected></OPTION>
							</SELECT>
						</TD>
					</TR>
					<TR>
						<TD style="WIDTH: 130px; HEIGHT: 23px">Client Id</TD>
						<TD style="HEIGHT: 23px"><INPUT style="Z-INDEX: 0; WIDTH: 70px; HEIGHT: 20px" id="txtFromClientDPID" class="inputtext"
								readOnly maxLength="16" size="6" name="txtFromDPID" runat="server">&nbsp;<INPUT style="Z-INDEX: 0; WIDTH: 75px; HEIGHT: 20px" id="txtFromClient" class="inputtext"
								onchange="addZerosToLeft(this);CopyTo(this.value,'txtToClient');" maxLength="8" name="txtFromClient" runat="server">&nbsp;<INPUT style="Z-INDEX: 0; WIDTH: 20px; HEIGHT: 20px" id="cmdFromSearchClient" class="InputButton"
								onclick="cmdSearchClient_OnClick('FROM');" value="..." type="button" name="cmdFromSearchClient">&nbsp;To
							<INPUT style="Z-INDEX: 0; WIDTH: 70px; HEIGHT: 20px" id="txtToClientDPID" class="inputtext"
								readOnly maxLength="16" size="6" name="txtToClientDPID" runat="server"> <INPUT style="Z-INDEX: 0; WIDTH: 79px; HEIGHT: 20px" id="txtToClient" class="inputtext"
								onchange="addZerosToLeft(this);" maxLength="8" size="7" name="txtToClient" runat="server">&nbsp;<INPUT style="Z-INDEX: 0; WIDTH: 20px; HEIGHT: 20px" id="cmdToSearchClient" class="InputButton"
								onclick="cmdSearchClient_OnClick('TO');" value="..." type="button" name="cmdToSearchClient"></TD>
					</TR>
					<TR>
						<TD style="HEIGHT: 17px">Execution Date From</TD>
						<TD style="HEIGHT: 17px"><INPUT style="WIDTH: 77px; HEIGHT: 19px" id="txtExeDtFrom" class="inputtext" value="dd/mm/yyyy"
								maxLength="10" size="8" name="txtExeDtFrom" runat="server"> &nbsp;To <INPUT style="WIDTH: 77px; HEIGHT: 19px" id="txtExeDtTo" class="inputtext" value="dd/mm/yyyy"
								maxLength="10" size="8" name="txtExeDtTo" runat="server"></TD>
					</TR>
					<TR>
						<TD style="WIDTH: 130px; HEIGHT: 23px">Instruction Entry Date</TD>
						<TD style="WIDTH: 309px; HEIGHT: 23px"><INPUT style="Z-INDEX: 0; WIDTH: 77px; HEIGHT: 20px" id="txtInstFromDate" class="inputtext"
								value="dd/mm/yyyy" maxLength="10" size="7" name="txtFromDate" runat="server">&nbsp;To
							<INPUT style="Z-INDEX: 0; WIDTH: 77px; HEIGHT: 20px" id="txtInstToDate" class="InputText"
								value="dd/mm/yyyy" maxLength="10" size="7" name="txtToDate" runat="server"></TD>
					</TR>
					<TR>
						<TD style="WIDTH: 130px; HEIGHT: 3px">Branch</TD>
						<TD style="WIDTH: 309px; HEIGHT: 3px"><FONT color="#333333"><FONT color="#ff9966"><FONT color="#ff9966"><INPUT style="Z-INDEX: 0; WIDTH: 90px; HEIGHT: 20px" id="txtBranch" class="inputtext" maxLength="6"
											name="Text2" runat="server">&nbsp;<INPUT style="Z-INDEX: 0; WIDTH: 20px; HEIGHT: 20px" id="cmdSearchBranch" class="inputbutton"
											onclick="cmdSearchBranch_onclick();" value="..." type="button" name="cmdSearchBranch" runat="server"></FONT></FONT><FONT color="#ff9966"><FONT color="#ff9966"></FONT></FONT></FONT></TD>
					</TR>
					<TR>
						<TD style="WIDTH: 130px; HEIGHT: 3px">High Value limit</TD>
						<TD style="WIDTH: 309px; HEIGHT: 3px"><INPUT style="Z-INDEX: 0; WIDTH: 90px; HEIGHT: 20px" id="txtHighValueLimit" class="inputtext"
								value="7500000" maxLength="10" name="txtHighValueLimit" runat="server"><INPUT style="Z-INDEX: 0; WIDTH: 15px; HEIGHT: 19px" id="ExportType" maxLength="2" size="1"
								type="hidden" name="ExportType" runat="server" value="PDF"></TD>
					</TR>
					<TR>
						<TD style="WIDTH: 130px; HEIGHT: 3px"></TD>
						<TD style="WIDTH: 309px; HEIGHT: 3px"></TD>
					</TR>
					<TR>
					</TR>
					<TR>
						<TD colSpan="6" align="right"><INPUT style="Z-INDEX: 0; WIDTH: 32px; HEIGHT: 19px" id="RptXml" size="1" type="hidden"
								name="RptXml" runat="server"><INPUT style="WIDTH: 20px; HEIGHT: 19px" id="hdnBottomMargin" value="0" maxLength="2" size="1"
								type="hidden" name="hdnBottomMargin" runat="server"> <INPUT style="WIDTH: 20px; HEIGHT: 19px" id="hdnRightMargin" value="0" maxLength="2" size="1"
								type="hidden" name="hdnRightMargin" runat="server"> <INPUT style="WIDTH: 20px; HEIGHT: 19px" id="hdnFormFeed" value="Y" maxLength="2" size="1"
								type="hidden" name="hdnFormFeed" runat="server"> <INPUT style="WIDTH: 25px; HEIGHT: 19px" id="hdnTopMargin" value="0" maxLength="2" size="1"
								type="hidden" name="hdnTopMargin" runat="server"> <INPUT style="WIDTH: 27px; HEIGHT: 19px" id="hdnCharsPerRow" value="90" maxLength="2" size="1"
								type="hidden" name="hdnCharsPerRow" runat="server"> <INPUT style="WIDTH: 24px; HEIGHT: 19px" id="hdnPrintedStny" value="Y" maxLength="2" size="1"
								type="hidden" name="hdnPrintedStny" runat="server"> <INPUT style="WIDTH: 29px; HEIGHT: 19px" id="hdnLinesPerPage" value="70" maxLength="2"
								size="1" type="hidden" name="hdnLinesPerPage" runat="server"> <INPUT style="WIDTH: 21px; HEIGHT: 19px" id="hdnLeftMargin" value="0" maxLength="2" size="1"
								type="hidden" name="hdnLeftMargin" runat="server"><INPUT style="WIDTH: 15px; HEIGHT: 19px" id="DisplayType" value="VIEW" maxLength="2" size="1"
								type="hidden" name="DisplayType" runat="server">&nbsp;&nbsp;&nbsp;&nbsp; <INPUT accessKey="V" style="WIDTH: 88px; HEIGHT: 20px" id="cmdView" class="InputButton"
								tabIndex="0" onclick="return cmdView_onClick();" value="View Report" type="submit" name="cmdView" runat="server">
							<INPUT accessKey="f" style="WIDTH: 80px; HEIGHT: 20px" id="cmdConfig" class="inputButton"
								onclick="configOnclick()" value="Configure" type="button" name="cmdConfig"> <INPUT accessKey="C" style="WIDTH: 80px; HEIGHT: 20px" id="cmdClear" class="inputButton"
								onclick="cmdClear_onclick()" value="Clear" type="button" name="cmdClear"></TD>
					</TR>
				</TABLE>
			</form>
		</DIV>
	</body>
</HTML>
