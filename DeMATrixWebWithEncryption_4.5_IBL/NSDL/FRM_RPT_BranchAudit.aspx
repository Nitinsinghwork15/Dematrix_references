<%@ Page language="c#" Codebehind="FRM_RPT_BranchAudit.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.FRM_RPT_BranchAudit" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>FRM_RPT_BranchAudit</title>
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
			document.all("txtSelBranch").value="";
			document.all("txtFromDate").value="dd/mm/yyyy";
			document.all("txtToDate").value="dd/mm/yyyy";
			document.all("optLocation").checked=false;
			document.all("hdnBranchList").value="";
			document.all("divBranchList").innerHTML="";
			document.all("optSummary").checked=true;
			document.all("optBranch").checked=true;
			EnablDisable();
		}
		
		
		
		function addhandlers(f)
		{
			for(var i = 0; i < f.length; i++)
			{
				var e = f[i]; 
 				
 				if (e.name == "txtFromDate" || e.name == "txtToDate")
				{        
					e.onkeydown = new Function("date_onkeydown();");								
				}
				else if(e.name == "txtSelBranch")
				{
					e.onkeypress = new Function ("eventHandler('STRING')");	
				}
				
			}  
			 return true ;
		}
	
	
	
	function cmdView_onClick()
	{
		var sError = "";
		
		if((document.all("txtFromDate").value =="dd/mm/yyyy") && (document.all("txtToDate").value =="dd/mm/yyyy"))
		{
				sError = sError + "Enter date range.\n";
		}
		
		if((document.all("txtFromDate").value !="dd/mm/yyyy") && (document.all("txtToDate").value !="dd/mm/yyyy"))
		{
		
			if((isDate(document.all("txtFromDate").value,'dd/mm/yyyy')) && isDate(document.all("txtToDate").value,'dd/mm/yyyy'))	
			{
				var retValCompare = compareDates(document.all("txtFromDate").value,document.all("txtToDate").value);
				if(!retValCompare)
				{
					sError = sError + "From Date is greater than To Date.\n";
				}
			}
		}
		
		if ((document.all("txtFromDate").value =="dd/mm/yyyy") && (document.all("txtToDate").value !="dd/mm/yyyy"))
		{
			sError = sError +"Enter valid date range.\n";
		}
		if ((document.all("txtFromDate").value !="dd/mm/yyyy") && (document.all("txtToDate").value =="dd/mm/yyyy"))
		{
			sError = sError +"Enter valid date range.\n";
		}
		
		if(document.all("optSummary").checked)
		{
			if(document.all("divBranchList").innerHTML=="")
			{
				sError = sError +"Enter Branch/Location.\n";
			}
		}
		if(sError != "")
		{
			alert(sError);
			return false;
		}
			Get_DP_Details();
			
			if(document.all("optSummary").checked || document.all("optMIS").checked)
			{
				var ExpType="";
				ExpType=document.all("ExportType").value;
				var xml1="";
				var ReportCriteria="";
				var ReportCriteriaDesc="";
				var FromDate="";
				var FromDateDesc="";
				var ToDate="";
				var ToDateDesc="";
				var BranchLocCSV="";
				var BranchLocCSVDesc="";
				var sDisplayType="";
				var ReportType="NULL";
				var ReportFlag="NULL";
				var CSV="NULL";
				
				Display=document.all("DisplayType").value;
				
				if(document.all("optBranch").checked)
				{
					ReportCriteria="B";
					ReportCriteriaDesc="Branch";
				}
				else if (document.all("optLocation").checked)
				{
					ReportCriteria="L";
					ReportCriteriaDesc="Location";
				}
				
				if(document.all("optSummary").ckecked)
				{
					sDisplayType="S";
				}
				else if(document.all("optGrid").ckecked)
				{
					sDisplayType="G";
				}
				else
				{
					sDisplayType="M";
				}
				BranchLocCSV=document.all("hdnBranchList").value;
				if(BranchLocCSV != "")
				BranchLocCSV=BranchLocCSV.substring(0,BranchLocCSV.length -1)
				else 
				BranchLocCSV="NULL";
				
				BranchLocCSVDesc=document.all("hdnBranchList").value;
				if(BranchLocCSVDesc != "")
				BranchLocCSVDesc=BranchLocCSVDesc.substring(0,BranchLocCSVDesc.length -1)
				
				if(document.all("txtFromDate").value =="dd/mm/yyyy")
				{
					FromDate="NULL";
					FromDateDesc="ALL";
				}
				else
				{
					FromDate=document.all("txtFromDate").value;
					FromDateDesc=document.all("txtFromDate").value;
				}
				if(document.all("txtToDate").value =="dd/mm/yyyy")
				{
					ToDate="NULL";
					ToDateDesc="ALL";
				}
				else
				{
					ToDate=document.all("txtToDate").value;
					ToDateDesc =document.all("txtToDate").value;
				}
				
					xml1 += "<REQUEST>";
					xml1 += "<REPORT REPORTNAME=\"XYZ\" EXPORTTYPE=\"";
					if(ExpType=="EXCEL")
					{
						ExpType="EXCELRECORD";
					}
					if(document.all("optSummary").checked)
					{
						xml1 +=ExpType;
						xml1 +="\" RPTNAME=\"RPT_BranchAudit.rpt\">";
						xml1 += "<PARAMETERS>";
						xml1 += "<PARAM NAME=\"@From_date\" VALUE=\"" + FromDate + "\" TYPE=\"DATETIME\" SIZE=\"8\" />";
						xml1 += "<PARAM NAME=\"@To_date\" VALUE=\"" + ToDate + "\" TYPE=\"DATETIME\" SIZE=\"8\" />";
						xml1 += "<PARAM NAME=\"@Flag\" VALUE=\"" + ReportCriteria + "\" TYPE=\"STRING\" SIZE=\"1\" />";
						xml1 += "<PARAM NAME=\"@Multiple_Location\" VALUE=\"" + BranchLocCSV + "\" TYPE=\"STRING\" SIZE=\"8000\" />";
						xml1 += "</PARAMETERS>";
						xml1 += "<FORMULAFIELDS>";
						xml1 += "<FRMFLD NAME=\"a0\" VALUE=\""+address0+"\" />";
						xml1 += "<FRMFLD NAME=\"a1\" VALUE=\""+address1+"\" />";
						xml1 += "<FRMFLD NAME=\"a2\" VALUE=\""+address2+"\" />";
						xml1 += "<FRMFLD NAME=\"a3\" VALUE=\""+address3+"\" />";
						xml1 += "<FRMFLD NAME=\"sReportCriteria\" VALUE=\""+ReportCriteriaDesc+"\" />";
						xml1 += "<FRMFLD NAME=\"sFromDate\" VALUE=\""+FromDateDesc+"\" />";
						xml1 += "<FRMFLD NAME=\"sToDate\" VALUE=\""+ToDateDesc+"\" />";
						xml1 += "<FRMFLD NAME=\"sCSV\" VALUE=\""+BranchLocCSVDesc+"\" />"; 
						
						xml1 += "</FORMULAFIELDS>";
						xml1 += "<DISPLAYSETTING TYPE=\""+Display+"\" />";
						xml1 += "</REPORT>";
						xml1 += "</REQUEST>";
						//alert(xml1);
						document.all("Rptxml").value = escape(xml1);
						return true	;
				}
				else
				{
						xml1 +=ExpType;
						
						xml1 +="\" RPTNAME=\"RPT_MIS_AuditDetails.rpt\">";
						
						xml1 += "<PARAMETERS>";
						xml1 += "<PARAM NAME=\"@From_date\" VALUE=\"" + FromDate + "\" TYPE=\"DATETIME\" SIZE=\"8\" />";
						xml1 += "<PARAM NAME=\"@To_date\" VALUE=\"" + ToDate + "\" TYPE=\"DATETIME\" SIZE=\"8\" />";
						xml1 += "<PARAM NAME=\"@Flag\" VALUE=\"" + ReportFlag + "\" TYPE=\"STRING\" SIZE=\"1\" />";
						xml1 += "<PARAM NAME=\"@csv_file\" VALUE=\"" + BranchLocCSV + "\" TYPE=\"STRING\" SIZE=\"1\" />";
						xml1 += "<PARAM NAME=\"@report_type\" VALUE=\"" + ReportType + "\" TYPE=\"STRING\" SIZE=\"1\" />";
						xml1 += "<PARAM NAME=\"@display_type\" VALUE=\"" + sDisplayType + "\" TYPE=\"STRING\" SIZE=\"8000\" />";
						//NSDL Snapshot
						xml1 += "<PARAM NAME=\"@from_dateSnapshot\" VALUE=\"" + FromDate + "\" TYPE=\"DATETIME\" SIZE=\"8\" />";
						xml1 += "<PARAM NAME=\"@to_dateSnapshot\" VALUE=\"" + ToDate + "\" TYPE=\"DATETIME\" SIZE=\"8\" />";
						xml1 += "<PARAM NAME=\"@csv_fileSnapshot\" VALUE=\"" + BranchLocCSV + "\" TYPE=\"STRING\" SIZE=\"1\" />";
						
						//zone wise ac open
						xml1 += "<PARAM NAME=\"@from_dateZActOpen\" VALUE=\"" + FromDate + "\" TYPE=\"DATETIME\" SIZE=\"8\" />";
						xml1 += "<PARAM NAME=\"@to_dateZActOpen\" VALUE=\"" + ToDate + "\" TYPE=\"DATETIME\" SIZE=\"8\" />";
						xml1 += "<PARAM NAME=\"@csv_fileZActOpen\" VALUE=\"" + BranchLocCSV + "\" TYPE=\"STRING\" SIZE=\"1\" />";
						//state wise ac open
						xml1 += "<PARAM NAME=\"@from_dateSActOpen\" VALUE=\"" + FromDate + "\" TYPE=\"DATETIME\" SIZE=\"8\" />";
						xml1 += "<PARAM NAME=\"@to_dateSActOpen\" VALUE=\"" + ToDate + "\" TYPE=\"DATETIME\" SIZE=\"8\" />";
						xml1 += "<PARAM NAME=\"@csv_fileSActOpen\" VALUE=\"" + BranchLocCSV + "\" TYPE=\"STRING\" SIZE=\"1\" />";
						//zone wise ac close
						xml1 += "<PARAM NAME=\"@from_dateZActClose\" VALUE=\"" + FromDate + "\" TYPE=\"DATETIME\" SIZE=\"8\" />";
						xml1 += "<PARAM NAME=\"@to_dateZActClose\" VALUE=\"" + ToDate + "\" TYPE=\"DATETIME\" SIZE=\"8\" />";
						xml1 += "<PARAM NAME=\"@csv_fileZActClose\" VALUE=\"" + BranchLocCSV + "\" TYPE=\"STRING\" SIZE=\"1\" />";
						
						//state wise ac close
						xml1 += "<PARAM NAME=\"@from_dateSActClose\" VALUE=\"" + FromDate + "\" TYPE=\"DATETIME\" SIZE=\"8\" />";
						xml1 += "<PARAM NAME=\"@to_dateSActClose\" VALUE=\"" + ToDate + "\" TYPE=\"DATETIME\" SIZE=\"8\" />";
						xml1 += "<PARAM NAME=\"@csv_fileSActClose\" VALUE=\"" + BranchLocCSV+ "\" TYPE=\"STRING\" SIZE=\"1\" />";
						
						//Zonewise Inst Volumn
						xml1 += "<PARAM NAME=\"@from_dateZInstVol\" VALUE=\"" + FromDate + "\" TYPE=\"DATETIME\" SIZE=\"8\" />";
						xml1 += "<PARAM NAME=\"@to_dateZInstVol\" VALUE=\"" + ToDate + "\" TYPE=\"DATETIME\" SIZE=\"8\" />";
						xml1 += "<PARAM NAME=\"@csv_fileZInstVol\" VALUE=\"" + BranchLocCSV + "\" TYPE=\"STRING\" SIZE=\"1\" />";
						
						
						//zone wise Inst
						xml1 += "<PARAM NAME=\"@from_dateZInst\" VALUE=\"" + FromDate + "\" TYPE=\"DATETIME\" SIZE=\"8\" />";
						xml1 += "<PARAM NAME=\"@to_dateZInst\" VALUE=\"" + ToDate + "\" TYPE=\"DATETIME\" SIZE=\"8\" />";
						xml1 += "<PARAM NAME=\"@csv_fileZInst\" VALUE=\"" + BranchLocCSV + "\" TYPE=\"STRING\" SIZE=\"1\" />";
						
						
						//DIS
						xml1 += "<PARAM NAME=\"@from_dateDIS\" VALUE=\"" + FromDate + "\" TYPE=\"DATETIME\" SIZE=\"8\" />";
						xml1 += "<PARAM NAME=\"@to_dateDIS\" VALUE=\"" + ToDate + "\" TYPE=\"DATETIME\" SIZE=\"8\" />";
						xml1 += "<PARAM NAME=\"@csv_fileDIS\" VALUE=\"" + BranchLocCSV + "\" TYPE=\"STRING\" SIZE=\"1\" />";
						
						//state wise Inst
						xml1 += "<PARAM NAME=\"@from_dateSInst\" VALUE=\"" + FromDate + "\" TYPE=\"DATETIME\" SIZE=\"8\" />";
						xml1 += "<PARAM NAME=\"@to_dateSInst\" VALUE=\"" + ToDate + "\" TYPE=\"DATETIME\" SIZE=\"8\" />";
						xml1 += "<PARAM NAME=\"@csv_fileSInst\" VALUE=\"" + BranchLocCSV + "\" TYPE=\"STRING\" SIZE=\"1\" />";
						
						
						
						
						
						xml1 += "</PARAMETERS>";
						xml1 += "<FORMULAFIELDS>";
						xml1 += "<FRMFLD NAME=\"sFromDate\" VALUE=\""+FromDateDesc+"\" />";
						xml1 += "<FRMFLD NAME=\"sToDate\" VALUE=\""+ToDateDesc+"\" />";
						xml1 += "</FORMULAFIELDS>";
						xml1 += "<DISPLAYSETTING TYPE=\""+Display+"\" />";
						xml1 += "</REPORT>";
						xml1 += "</REQUEST>";
						
						//alert(xml1);
						document.all("Rptxml").value = escape(xml1);
						return true	;
				}
			}
			
	}
	
	function AddBranchToList()
		{
			var SelBranch = document.all("txtSelBranch").value.toString() + '';
			if(document.all("optBranch").checked)
			{
				if (SelBranch.length != 6)
				{
				alert("Enter Valid Branch");
				return;
				}
			}
			
			document.all("hdnBranchList").value = document.all("hdnBranchList").value + SelBranch.toString() + '' + ',';
			var divHtml = document.all("divBranchList").innerHTML ;
		
			divHtml = divHtml+ "<input type='checkbox' onclick=RemoveBranchFromList('"+SelBranch +"',this.checked) checked>" +SelBranch;
			document.all("divBranchList").innerHTML =divHtml;
			document.all("txtSelBranch").value="";
			document.all("txtSelBranch").focus();
		}
		
		function RemoveBranchFromList(BranchLoc,chkFlag)
		{
			var SelectionList = document.all("hdnBranchList").value;
			if(chkFlag == true)
				SelectionList = SelectionList + BranchLoc + ',';
			else
				SelectionList = SelectionList.replace(BranchLoc + ',','');
			document.all("hdnBranchList").value = SelectionList; 
			
		}
	
		function EnablDisable()
		{
			if(document.all("optSummary").checked)
			{
				document.all("trBranch").style.display="inline";
				document.all("trBranchList").style.display="inline";
				document.all("cmdConfig").disabled=false;
				
			}
			else if(document.all("optGrid").checked)
			{
				document.all("trBranch").style.display="none";
				document.all("trBranchList").style.display="none";
				document.all("cmdConfig").disabled=true;
			}
			else
			{
				document.all("trBranch").style.display="none";
				document.all("trBranchList").style.display="inline";
				document.all("cmdConfig").disabled=false;
			}
		}
	
		</script>
	</HEAD>
	<body language="javascript" onload="InitializeMenuArea();addhandlers(document.all);EnablDisable();">
		<DIV style="LEFT: 50px; VISIBILITY: visible; WIDTH: 73.4%; POSITION: absolute; TOP: 5px; HEIGHT: 163px">
			<form id="FRM_RPT_BranchAudit" method="post" runat="server">
				<TABLE width="100%">
					<TR>
						<TD><asp:label id="lblTitle" runat="server" CssClass="pagetitle" Width="416px" BackColor="Transparent"> Branch Audit Report</asp:label></TD>
					</TR>
					<TR>
						<TD><asp:label id="lblMessage" runat="server" CssClass="LabelError" Width="131px"></asp:label></TD>
					</TR>
				</TABLE>
				<TABLE id="Table1" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; WIDTH: 600px; BORDER-BOTTOM: 1px solid; HEIGHT: 212px"
					cellSpacing="0" cellPadding="1" width="600" border="0">
					<TR>
						<TD style="WIDTH: 164px; HEIGHT: 23px">Report Type</TD>
						<TD colSpan="7"><INPUT id="optSummary" style="WIDTH: 16px; HEIGHT: 20px" onclick="EnablDisable();" tabIndex="1"
								type="radio" CHECKED value="optSummary" name="optReportType" runat="server">&nbsp;Summary
							<INPUT id="optGrid" style="WIDTH: 16px; HEIGHT: 20px" onclick="EnablDisable();" tabIndex="1"
								type="radio" value="optGrid" name="optReportType" runat="server">&nbsp;Grid&nbsp;
							<INPUT id="optMIS" style="WIDTH: 16px; HEIGHT: 20px" onclick="EnablDisable();" tabIndex="1"
								type="radio" value="optMIS" name="optReportType" runat="server">&nbsp;MIS</TD>
					</TR>
					<TR id="trBranch" runat="server">
						<TD style="WIDTH: 164px; HEIGHT: 24px">Flag</TD>
						<TD><INPUT id="optBranch" style="WIDTH: 16px; HEIGHT: 20px" tabIndex="1" type="radio" CHECKED
								value="optBranch" name="optAudit" runat="server">&nbsp;Branch&nbsp;</TD>
						<TD style="WIDTH: 310px; HEIGHT: 24px"><INPUT id="optLocation" style="WIDTH: 16px; HEIGHT: 20px" tabIndex="2" type="radio" value="optLocation"
								name="optAudit" runat="server">&nbsp;Location&nbsp;</TD>
						<TD id="txtAcctId" style="HEIGHT: 24px" colSpan="5">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</TD>
					</TR>
					<TR>
						<TD style="WIDTH: 164px; HEIGHT: 17px">From Date</TD>
						<TD style="WIDTH: 112px; HEIGHT: 17px"><INPUT class="inputtext" id="txtFromDate" style="WIDTH: 78px; HEIGHT: 20px" tabIndex="3"
								type="text" maxLength="10" value="dd/mm/yyyy" name="txtFromDate" runat="server"></TD>
						<TD style="WIDTH: 310px; HEIGHT: 17px">&nbsp;To&nbsp; <INPUT class="inputtext" id="txtToDate" style="WIDTH: 78px; HEIGHT: 20px" tabIndex="4"
								type="text" maxLength="10" value="dd/mm/yyyy" name="txtToDate" runat="server"><FONT color="red">*</FONT></TD>
						<TD style="WIDTH: 174px; HEIGHT: 17px"></TD>
					</TR>
					<TR id="trBranchList" runat="server">
						<TD style="WIDTH: 164px; HEIGHT: 23px" vAlign="top">Branches / Locations</TD>
						<TD style="WIDTH: 112px" vAlign="top">
							<DIV id="divBranchList" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; OVERFLOW: auto; BORDER-LEFT: 1px solid; WIDTH: 111px; BORDER-BOTTOM: 1px solid; HEIGHT: 100px"
								tabIndex="5" align="left"></DIV>
						</TD>
						<TD style="WIDTH: 310px" vAlign="top">
							<P><INPUT class="inputtext" id="txtSelBranch" style="WIDTH: 76px; HEIGHT: 20px" tabIndex="6"
									type="text" maxLength="10" size="7" name="txtSelBranch" runat="server">&nbsp;<INPUT class="InputButton" id="cmdAddClientList" style="HEIGHT: 20px" accessKey="a" onclick="AddBranchToList()"
									tabIndex="7" type="button" value="Add" name="cmdAddClientList"></P>
						</TD>
						<TD style="WIDTH: 174px"></TD>
					</TR>
					<TR>
						<TD align="right" colSpan="6"><INPUT id="hdnBranchList" style="DISPLAY: none" type="text" size="10" name="hdnBranchList"
								runat="server"><INPUT id="HdnDpId" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								name="HdnDpId" runat="server"><INPUT id="hdnReportName" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" name="hdnBottomMargin" runat="server"><INPUT id="RptXml" style="WIDTH: 32px; HEIGHT: 19px" type="hidden" size="1" name="RptXml"
								runat="server"><INPUT id="ExportType" style="WIDTH: 19px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="PDF" name="ExportType" runat="server"><INPUT id="DisplayType" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="Y" name="DisplayType" runat="server"> <INPUT class="InputButton" id="cmdView" style="WIDTH: 88px; HEIGHT: 20px" accessKey="v"
								onclick="return cmdView_onClick();" tabIndex="8" type="submit" value="View Report" name="cmdView" runat="server">&nbsp;<INPUT class="InputButton" id="cmdConfig" style="WIDTH: 80px; HEIGHT: 20px" accessKey="f"
								onclick="configOnclick();" tabIndex="9" type="button" value="Config" name="cmdConfig">&nbsp;<INPUT class="inputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="C"
								onclick="ClearFilter()" tabIndex="10" type="button" value="Clear" name="cmdClear">
						</TD>
					</TR>
				</TABLE>
			</form>
		</DIV>
	</body>
</HTML>
