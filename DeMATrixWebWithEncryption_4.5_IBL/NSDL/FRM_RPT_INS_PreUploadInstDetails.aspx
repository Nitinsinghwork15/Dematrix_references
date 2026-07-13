<%@ Page language="c#" Codebehind="FRM_RPT_INS_PreUploadInstDetails.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.FRM_RPT_INS_PreUploadInstDetails" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>FRM_RPT_INS_PreUploadInstDetails</title>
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
			document.all("txtBatchNoFrom").value="";
			document.all("txtBatchNoTo").value="";
			document.all("txtFromDate").value="dd/mm/yyyy";
			document.all("txtToDate").value="dd/mm/yyyy";
			document.all("optClientID").checked=true;
			document.all("optOldFormat").checked=true;
		
		}
		function addhandlers(f)
		{
			for(var i = 0; i < f.length; i++)
			{
				var e = f[i]; 
 				if (e.name == "txtBatchNoFrom" || e.name == "txtBatchNoTo")
				{        
					e.onkeypress = new Function ("eventHandler('NUMBER')") ;
				} 
				else  if (e.name == "txtFromDate" || e.name == "txtToDate")
				{        
					e.onkeydown = new Function("date_onkeydown();");								
				}
			}  
			 return true ;
		}
	
	
	
	function cmdView_onClick()
	{
		var sError = "";
		/*if((document.all("txtBatchNoFrom").value != "") && (document.all("txtBatchNoto").value != ""))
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
		}*/
			
		if((document.all("txtBatchNoFrom").value != "") && (document.all("txtBatchNoTo").value == ""))
		{
			sError = sError + "Enter valid Batch No. range.\n";
		}
		if((document.all("txtBatchNoFrom").value == "") && (document.all("txtBatchNoTo").value != ""))
		{
			sError = sError + "Enter valid Batch No. range.\n";
		}
		if((document.all("txtBatchNoFrom").value != "") && (document.all("txtBatchNoTo").value != ""))
		{
			if((document.all("txtBatchNoFrom").value) > (document.all("txtBatchNoTo").value))
			sError = sError + "From Batch No. can not be greater than to Batch No.\n";
		}
		
		if((document.all("txtFromDate").value =="dd/mm/yyyy") && (document.all("txtToDate").value =="dd/mm/yyyy"))
		{
			sError = sError + "Enter Date range.\n";
		}
		if((document.all("txtFromDate").value !="dd/mm/yyyy") && (document.all("txtToDate").value !="dd/mm/yyyy"))
		{
			var retValCompare = compareDates(document.all("txtFromDate").value,document.all("txtToDate").value);
			if(!retValCompare)
			{
				sError = sError + "From Date is greater than To Date.\n";
			}
		}
		
		if ((document.all("txtFromDate").value =="dd/mm/yyyy") && (document.all("txtToDate").value !="dd/mm/yyyy"))
		{
			sError = sError +"Enter valid Date range.\n";
		}
		if ((document.all("txtFromDate").value !="dd/mm/yyyy") && (document.all("txtToDate").value =="dd/mm/yyyy"))
		{
			sError = sError +"Enter valid Date range.\n";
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
			var FBatchNo="";
			var TBatchNo="";
			var FBatchNoDesc="";
			var TBatchNoDesc="";
			var FromDate="";
			var DateFromDesc="";
			var DateToDesc="";
			var ToDate="";
			var SortType="";
			var SortTypeDesc="";
			
			Display=document.all("DisplayType").value;
			
			if(document.all("txtBatchNoFrom").value!="")
			{
				FBatchNo= document.all("txtBatchNoFrom").value;
				FBatchNoDesc = document.all("txtBatchNoFrom").value;
			}
			else
			{
				FBatchNo="NULL";
				FBatchNoDesc ="ALL";
			}

			if(document.all("txtBatchNoTo").value!="")
			{
				TBatchNo= document.all("txtBatchNoTo").value;
				TBatchNoDesc = document.all("txtBatchNoTo").value;
			}
			else
			{
				TBatchNo="NULL";
				TBatchNoDesc ="ALL";
			}
			
			if(document.all("txtFromDate").value =="dd/mm/yyyy")
			{
				FromDate="NULL";
				DateFromDesc="ALL";
			}
			else
			{
				FromDate=document.all("txtFromDate").value;
				DateFromDesc=document.all("txtFromDate").value;
			}
			if(document.all("txtToDate").value =="dd/mm/yyyy")
			{
				ToDate="NULL";
				DateToDesc="ALL";
			}
			else
			{
				ToDate=document.all("txtToDate").value;
				DateToDesc =document.all("txtToDate").value;
			}
			if(document.all("optSlipNo").checked)
			{
				SortType = "S";
				SortTypeDesc= "Slip No";
			}
			else if(document.all("optInwardNo").checked)
			{
				SortType = "I";
				SortTypeDesc= "Inward No";
			}
			else 
			{
				SortType = "C";
				SortTypeDesc= "Client ID";
			}
				
			xml1 += "<REQUEST>";
			xml1 += "<REPORT REPORTNAME=\"XYZ\" EXPORTTYPE=\"";
			if(ExpType=="EXCEL")
			{
				ExpType="EXCELRECORD";
			}
			xml1 +=ExpType;
			if(document.all("optOldFormat").checked)
			{
				xml1 +="\" RPTNAME=\"RPT_INS_PreUploadingInstReport.rpt\">";
			}
			else
			{
				xml1 +="\" RPTNAME=\"RPT_INS_PreUploadingInstReportNew.rpt\">";
			}
			xml1 += "<PARAMETERS>";
			xml1 += "<PARAM NAME=\"@BatchNoFrom\" VALUE=\"" + FBatchNo + "\" TYPE=\"INT\" SIZE=\"4\" />";
		    xml1 += "<PARAM NAME=\"@BatchNoTo\" VALUE=\"" + TBatchNo + "\" TYPE=\"INT\" SIZE=\"4\" />";
		    xml1 += "<PARAM NAME=\"@SortBy\" VALUE=\"" + SortType + "\" TYPE=\"STRING\" SIZE=\"1\" />";
		    xml1 += "<PARAM NAME=\"@ExportDateFrom\" VALUE=\"" + FromDate + "\" TYPE=\"DATETIME\" SIZE=\"8\" />";
			xml1 += "<PARAM NAME=\"@ExportDateto\" VALUE=\"" + ToDate + "\" TYPE=\"DATETIME\" SIZE=\"8\" />";
		    xml1 += "</PARAMETERS>";
			xml1 += "<FORMULAFIELDS>";
			
		
			xml1 += "<FRMFLD NAME=\"a0\" VALUE=\""+address0+"\" />";
			xml1 += "<FRMFLD NAME=\"a1\" VALUE=\""+address1+"\" />";
			xml1 += "<FRMFLD NAME=\"a2\" VALUE=\""+address2+"\" />";
			xml1 += "<FRMFLD NAME=\"a3\" VALUE=\""+address3+"\" />";
			xml1 += "<FRMFLD NAME=\"sFBatchNoDesc\" VALUE=\""+FBatchNoDesc+"\" />";
			xml1 += "<FRMFLD NAME=\"sTBatchNoDesc\" VALUE=\""+TBatchNoDesc+"\" />";
			xml1 += "<FRMFLD NAME=\"sDateFromDesc\" VALUE=\""+DateFromDesc+"\" />";
			xml1 += "<FRMFLD NAME=\"sDateToDesc\" VALUE=\""+DateToDesc+"\" />";
			xml1 += "<FRMFLD NAME=\"sSortBy\" VALUE=\""+SortTypeDesc+"\" />";
			/*xml1 += "<FRMFLD NAME=\"sPAN\" VALUE=\""+PANDesc+"\" />"; 
			xml1 += "<FRMFLD NAME=\"sAcctId\" VALUE=\""+AcctIdDesc+"\" />"; 
			*/
			
			xml1 += "</FORMULAFIELDS>";
		    xml1 += "<DISPLAYSETTING TYPE=\""+Display+"\" />";
			xml1 += "</REPORT>";
			xml1 += "</REQUEST>";
			//alert(xml1);
			document.all("Rptxml").value = escape(xml1);
			return true	;
	}
	
		</script>
	</HEAD>
	<body language="javascript" onload="InitializeMenuArea();addhandlers(document.all)">
		<DIV style="LEFT: 50px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 5px">
			<form id="FRM_RPT_INS_PreUploadInstDetails" method="post" runat="server">
				<TABLE width="100%">
					<TR>
						<TD><asp:label id="lblTitle" runat="server" CssClass="pagetitle" Width="416px" BackColor="Transparent"> Pre-Uploading Intsruction Report</asp:label></TD>
					</TR>
					<TR>
						<TD><asp:label id="lblMessage" runat="server" CssClass="LabelError" Width="131px"></asp:label></TD>
					</TR>
				</TABLE>
				<TABLE id="Table1" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; WIDTH: 632px; BORDER-BOTTOM: 1px solid; HEIGHT: 80px"
					cellSpacing="0" cellPadding="1" width="632" border="0">
					<TR>
						<TD style="WIDTH: 117px; HEIGHT: 23px">Batch No From</TD>
						<TD id="txtAcctId" style="WIDTH: 125px; HEIGHT: 23px"><INPUT class="inputText" id="txtBatchNoFrom" style="WIDTH: 96px; HEIGHT: 20px" tabIndex="1"
								type="text" maxLength="10" onchange="CopyTo(this.value,'txtBatchNoTo')" size="10" name="txtBatchNoFrom" runat="server"></TD>
						<TD style="WIDTH: 30px; HEIGHT: 23px">To</TD>
						<TD style="WIDTH: 165px; HEIGHT: 23px"><INPUT class="inputText" id="txtBatchNoTo" style="WIDTH: 96px; HEIGHT: 20px" tabIndex="2"
								type="text" maxLength="10" size="10" name="txtBatchNoTo" runat="server"></TD>
						<TD style="HEIGHT: 23px"></TD>
						<TD style="HEIGHT: 23px"></TD>
					</TR>
					<TR>
						<TD style="WIDTH: 117px; HEIGHT: 25px">Export Date&nbsp;From</TD>
						<TD style="WIDTH: 125px; HEIGHT: 25px"><INPUT class="inputtext" id="txtFromDate" style="WIDTH: 78px; HEIGHT: 20px" tabIndex="3"
								type="text" maxLength="10" value="dd/mm/yyyy" name="txtFromDate" runat="server">&nbsp;<FONT color="red">*</FONT></TD>
						<TD style="WIDTH: 30px; HEIGHT: 25px">To</TD>
						<TD style="WIDTH: 165px; HEIGHT: 25px"><INPUT class="inputtext" id="txtToDate" style="WIDTH: 78px; HEIGHT: 20px" tabIndex="4"
								type="text" maxLength="10" value="dd/mm/yyyy" name="txtToDate" runat="server">&nbsp;<FONT color="red">*</FONT></TD>
						<TD style="WIDTH: 118px; HEIGHT: 25px"></TD>
						<TD style="HEIGHT: 25px"></TD>
					</TR>
					<TR>
						<TD style="WIDTH: 117px; HEIGHT: 25px">Sort By</TD>
						<TD colSpan="3"><INPUT id="optClientID" tabIndex="5" type="radio" CHECKED value="optClientID" name="SortOrder"
								runat="server">&nbsp;Client ID <INPUT id="optSlipNo" tabIndex="6" type="radio" value="optSlipNo" name="SortOrder" runat="server">&nbsp;Slip 
							No <INPUT id="optInwardNo" tabIndex="7" type="radio" value="optInwardNo" name="SortOrder"
								runat="server">&nbsp;Inward No</TD>
						<TD style="WIDTH: 118px; HEIGHT: 25px"></TD>
						<TD style="HEIGHT: 25px"></TD>
					</TR>
					<TR>
						<TD style="WIDTH: 117px; HEIGHT: 25px">Report Format</TD>
						<TD colSpan="3"><INPUT id="optOldFormat" tabIndex="7" type="radio" CHECKED value="optOldFormat" name="Format"
								runat="server">&nbsp;Old&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; <INPUT id="rdoNewFormat" tabIndex="7" type="radio" value="optNewFormat" name="Format" runat="server">&nbsp;New</TD>
						<TD style="WIDTH: 118px; HEIGHT: 25px"></TD>
						<TD style="HEIGHT: 25px"></TD>
					</TR>
					<TR>
						<TD align="right" colSpan="6"><INPUT id="HdnDpId" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								name="HdnDpId" runat="server"><INPUT id="hdnReportName" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" name="hdnBottomMargin" runat="server"><INPUT id="RptXml" style="WIDTH: 32px; HEIGHT: 19px" type="hidden" size="1" name="RptXml"
								runat="server"><INPUT id="ExportType" style="WIDTH: 19px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="PDF" name="ExportType" runat="server"><INPUT id="DisplayType" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="Y" name="DisplayType" runat="server"> <INPUT class="InputButton" id="cmdView" style="WIDTH: 88px; HEIGHT: 20px" onclick="return cmdView_onClick();"
								tabIndex="10" type="submit" value="View Report" name="cmdView" runat="server" accessKey="v">&nbsp;<INPUT class="InputButton" id="cmdConfig" style="WIDTH: 80px; HEIGHT: 20px" onclick="configOnclick();"
								tabIndex="11" type="button" value="Config" name="cmdConfig" accessKey="f">&nbsp;<INPUT class="inputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="C"
								onclick="ClearFilter()" tabIndex="12" type="button" value="Clear" name="cmdClear">
						</TD>
					</TR>
				</TABLE>
			</form>
		</DIV>
	</body>
</HTML>
