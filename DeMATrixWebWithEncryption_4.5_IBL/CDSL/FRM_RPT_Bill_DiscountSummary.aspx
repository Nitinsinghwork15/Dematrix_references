<%@ Page language="c#" Codebehind="FRM_RPT_Bill_DiscountSummary.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.FRM_RPT_Bill_DiscountSummary" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>FRM_RPT_Bill_DiscountSummary</title>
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
  			/*var oArg = new Object();
			var oArgType= new Object();	
			oArgType.ExportType=document.all("ExportType").value;
			var oReturnValue= window.showModalDialog("RPT_ExportType.aspx",oArgType,"dialogWidth:400px;dialogHeight:300px");
			document.all("ExportType").value= oReturnValue.ExportType;
			document.all("DisplayType").value= oReturnValue.Download;*/
		}
		
		function ClearFilter()
		{
			document.all("txtBranch").value="";
			document.all("txtFromClientId").value="";
			document.all("txtToClientId").value="";
			document.all("txtSchemeCode").value="";
			document.all("txtFromDate").value="dd/mm/yyyy";
			document.all("txtToDate").value="dd/mm/yyyy";
			document.all("cmbBillType").selectedIndex=0;
			document.all("optBranch").checked=true;
		}
		function addhandlers(f)
		{
			for(var i = 0; i < f.length; i++)
			{
				var e = f[i]; 
 				if (e.name == "txtFromClientId" || e.name == "txtToClientId" || e.name == "txtBranch" )
				{        
					e.onkeypress = new Function ("eventHandler('NUMBER')") ;
				} 
				else if (e.name == "txtFromDate" || e.name == "txtToDate")
				{        
					e.onkeydown = new Function("date_onkeydown();");								
				}
				else if (e.name == "txtSchemeCode" )
				{        
					e.onkeypress = new Function ("eventHandler('STRING')") ;
				} 
				
			}  
			 return true ;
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
		document.all("txtFromClientId").value=retVal.ClientId.substring(8,16);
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
		document.all("txtToClientId").value=retVal.ClientId.substring(8,16);
	}
	
	function cmdView_onClick()
	{
		var sError = "";
		if((document.all("txtFromClientId").value != "") && (document.all("txtToClientId").value != ""))
		{
		   if((document.all("txtFromClientId").value.length < 8) || (document.all("txtToClientId").value.length < 8))
		   {
				sError = sError + "Enter 16 digits Client ID\n";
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
		if ((document.all("txtFromDate").value =="dd/mm/yyyy") && (document.all("txtToDate").value =="dd/mm/yyyy"))
		{
			sError = sError + "Enter Bill Period.\n";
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
			
			var BillType="";
			var BillTypeDesc="";
			var BillPeriodFrom="";
			var BillPeriodFromDesc="";
			var BillPeriodToDesc="";
			var BillPeriodTo="";
			var Group="";
			var Branch="";
			var BranchDesc="";
			var Scheme="";
			var SchemeDesc="";
			var FClientDesc="";
			var TClientDesc="";
			var FClientId="";
			var TClientId="";
			
			Display=document.all("DisplayType").value;
			
			BillType = document.all("cmbBillType").value;
			BillTypeDesc=document.all("cmbBillType").text;
			
			if(document.all("txtFromDate").value =="dd/mm/yyyy")
			{
				BillPeriodFrom ="NULL";
				BillPeriodFromDesc ="ALL";
			}
			else
			{
				BillPeriodFrom=document.all("txtFromDate").value;
				BillPeriodFromDesc =document.all("txtFromDate").value;
			}
			if(document.all("txtToDate").value =="dd/mm/yyyy")
			{
				BillPeriodTo ="NULL";
				BillPeriodToDesc="ALL";
			}
			else
			{
				BillPeriodTo =document.all("txtToDate").value;
				BillPeriodToDesc =document.all("txtToDate").value;
			}
			
			if(document.all("optBranch").checked == true)
			{
				Group ="BW";
			}
			else if(document.all("optScheme").checked ==true)
			{
				Group ="SW";
			}
			else if(document.all("optHeadwise").checked ==true)
			{
				Group ="HW";
			}
			else
			{
				Group ="CW";
			}
			
			if(document.all("txtBranch").value!="")
			{
				Branch = document.all("txtBranch").value;
				BranchDesc = document.all("txtBranch").value;
			}
			else
			{
				Branch="NULL";
				BranchDesc = "ALL";
			}
			if(document.all("txtSchemeCode").value!="")
			{
				Scheme = document.all("txtSchemeCode").value;
				SchemeDesc = document.all("txtSchemeCode").value;
			}
			else
			{
				Scheme="NULL";
				SchemeDesc="ALL";
			}
			if(document.all("txtFromClientId").value!="")
			{
				FClientId = document.all("txtFromClientDPID").value + document.all("txtFromClientId").value;
				FClientDesc =document.all("txtToClientDPID").value + document.all("txtFromClientId").value;
			}
			else
			{
				FClientId="NULL";
				FClientDesc="ALL";
			}
			if(document.all("txtToClientId").value!="")
			{
				TClientId= document.all("txtToClientDPID").value + document.all("txtToClientId").value;
				TClientDesc= document.all("txtToClientDPID").value + document.all("txtToClientId").value;
			}
			else
			{
				TClientId="NULL";
				TClientDesc="ALL";
			}
			
			
			xml1 += "<REQUEST>";
			xml1 += "<REPORT REPORTNAME=\"XYZ\" EXPORTTYPE=\"";
			if(ExpType=="EXCEL")
			{
				ExpType="EXCELRECORD";
			}
			xml1 +=ExpType;
			xml1 +="\" RPTNAME=\"RPT_BIL_DiscountSummary.rpt\">";
			xml1 += "<PARAMETERS>";
			xml1 += "<PARAM NAME=\"@BillType\" VALUE=\"" + BillType + "\" TYPE=\"STRING\" SIZE=\"2\" />";
		    xml1 += "<PARAM NAME=\"@BillPeriodFrom\" VALUE=\"" + BillPeriodFrom + "\" TYPE=\"DATETIME\" SIZE=\"8\" />";
		    xml1 += "<PARAM NAME=\"@BillPeriodTo\" VALUE=\"" + BillPeriodTo + "\" TYPE=\"DATETIME\" SIZE=\"8\" />";
			xml1 += "<PARAM NAME=\"@Group\" VALUE=\"" + Group + "\" TYPE=\"STRING\" SIZE=\"2\" />";
		    xml1 += "<PARAM NAME=\"@Branch\" VALUE=\"" + Branch + "\" TYPE=\"STRING\" SIZE=\"6\" />";
		    xml1 += "<PARAM NAME=\"@Scheme\" VALUE=\"" + Scheme + "\" TYPE=\"INT\" SIZE=\"4\" />";
			xml1 += "<PARAM NAME=\"@FromClientId\" VALUE=\"" + FClientId + "\" TYPE=\"STRING\" SIZE=\"16\" />";
			xml1 += "<PARAM NAME=\"@ToClientId\" VALUE=\"" + TClientId + "\" TYPE=\"STRING\" SIZE=\"16\" />";
			xml1 += "</PARAMETERS>";
			xml1 += "<FORMULAFIELDS>";
			xml1 += "<FRMFLD NAME=\"a0\" VALUE=\""+address0+"\" />";
			xml1 += "<FRMFLD NAME=\"a1\" VALUE=\""+address1+"\" />";
			xml1 += "<FRMFLD NAME=\"a2\" VALUE=\""+address2+"\" />";
			xml1 += "<FRMFLD NAME=\"a3\" VALUE=\""+address3+"\" />";
			/*xml1 += "<FRMFLD NAME=\"sFClientId\" VALUE=\""+FClientDesc+"\" />";
			xml1 += "<FRMFLD NAME=\"sTClientId\" VALUE=\""+TClientDesc+"\" />";
			xml1 += "<FRMFLD NAME=\"sDateFrom\" VALUE=\""+DateFromDesc+"\" />";
			xml1 += "<FRMFLD NAME=\"sToDate\" VALUE=\""+DateToDesc+"\" />";
			xml1 += "<FRMFLD NAME=\"sIPVType\" VALUE=\""+IPVTypeDesc+"\" />";
			xml1 += "<FRMFLD NAME=\"sPAN\" VALUE=\""+ PANDesc +"\" />";*/
			//xml1 += "<FRMFLD NAME=\"sType\" VALUE=\""+TypeDesc+"\" />";
			xml1 += "</FORMULAFIELDS>";
		    xml1 += "<DISPLAYSETTING TYPE=\""+Display+"\" />";
			xml1 += "</REPORT>";
			xml1 += "</REQUEST>";
			//alert(xml1);
			document.all("Rptxml").value = escape(xml1);
			return true;
	}
	
	function body_onload()
	{
		var CdslDpId = window.parent.frames("Header").document.all('lblCDSLDpId').innerText;
		document.all("txtFromClientDPID").value = CdslDpId;
		document.all("txtToClientDPID").value = CdslDpId;
	}
	function cmdBranchSearch_onClick()
	{	
		var oArg = null;		
		var retVal = window.showModalDialog("FrameBranchHelpList.htm",oArg);			
		if (retVal != null)
		{
			document.getElementById("txtBranch").value = retVal.BranchCode ;
		}			
	}	
	function cmdSchemeSearch_onclick()
		{
			var oArg = null;
			var retVal = window.showModalDialog("FrameBillSchemeHelpList.htm",oArg);			
			if (retVal != null)
			{				
				document.all("txtSchemeCode").value =retVal.SchemeCode;
			}
		}
		</script>
	</HEAD>
	<body language="javascript" onload="body_onload();InitializeMenuArea();addhandlers(document.all)">
		<DIV style="LEFT: 50px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 5px; HEIGHT: 58px">
			<form id="FRM_RPT_Bill_DiscountSummary" method="post" runat="server">
				<TABLE width="100%">
					<TR>
						<TD><asp:label id="lblTitle" runat="server" BackColor="Transparent" Width="416px" CssClass="pagetitle"> Discount Summary Report</asp:label></TD>
					</TR>
					<TR>
						<TD><asp:label id="lblMessage" runat="server" Width="131px" CssClass="LabelError"></asp:label></TD>
					</TR>
				</TABLE>
				<TABLE id="Table1" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; WIDTH: 632px; BORDER-BOTTOM: 1px solid; HEIGHT: 114px"
					cellSpacing="0" cellPadding="1" width="632" border="0">
					<TR>
						<TD style="WIDTH: 99px; HEIGHT: 23px">Group</TD>
						<TD colSpan="4"><INPUT id="optBranch" type="radio" CHECKED value="optBranch" name="optRpt" runat="server"
								tabIndex="1">Branch&nbsp;&nbsp; &nbsp; <INPUT id="optScheme" type="radio" value="optScheme" name="optRpt" runat="server" tabIndex="2">Scheme&nbsp; 
							&nbsp; <INPUT id="optHeadwise" type="radio" value="optHeadwise" name="optRpt" runat="server" tabIndex="3">Head-wise&nbsp; 
							&nbsp; <INPUT id="Radio1" type="radio" value="optHeadwise" name="optRpt" runat="server" tabIndex="4">Client-wise</TD>
						<TD style="WIDTH: 30px; HEIGHT: 23px"></TD>
					</TR>
					<TR>
						<TD style="WIDTH: 99px; HEIGHT: 23px">Bill Type</TD>
						<TD id="txtAcctId" style="WIDTH: 179px"><SELECT id="cmbBillType" style="WIDTH: 96px" name="cmbBillType" runat="server" tabIndex="5">
								
								<OPTION value="CD">CDSL Bills</OPTION>
							</SELECT></TD>
						<TD style="WIDTH: 30px; HEIGHT: 23px"></TD>
						<TD style="WIDTH: 185px; HEIGHT: 23px"></TD>
						<TD style="HEIGHT: 23px"></TD>
						<TD style="HEIGHT: 23px"></TD>
					</TR>
					<TR>
						<TD style="WIDTH: 99px; HEIGHT: 22px">Branch</TD>
						<TD style="WIDTH: 179px; HEIGHT: 22px"><INPUT class="inputText" id="txtBranch" style="WIDTH: 93px; HEIGHT: 20px" tabIndex="6"
								type="text" maxLength="6" size="10" name="txtBranch" runat="server">&nbsp;<INPUT class="inputbutton" id="cmdSearchBranchCode" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdBranchSearch_onClick();"
								type="button" value="..." name="cmdSearchBranchCode" runat="server" tabIndex="7"></TD>
						<TD style="WIDTH: 30px; HEIGHT: 22px">Scheme</TD>
						<TD style="WIDTH: 185px; HEIGHT: 22px"><INPUT class="InputText" id="txtSchemeCode" style="WIDTH: 93px; HEIGHT: 20px" type="text"
								maxLength="2" size="10" name="txtSchemeCode" runat="server" tabIndex="8">&nbsp;<INPUT class="InputButton" id="cmdSchemeSearch" style="HEIGHT: 20px" onclick="cmdSchemeSearch_onclick()"
								type="button" value="..." name="cmdSchemeSearch" tabIndex="9"></TD>
						<TD style="HEIGHT: 22px"></TD>
						<TD style="HEIGHT: 22px"></TD>
					</TR>
					<TR>
						<TD style="WIDTH: 99px; HEIGHT: 23px">Client ID From</TD>
						<TD style="WIDTH: 179px"><INPUT class="inputtext" id="txtFromClientDPID" style="WIDTH: 63px; HEIGHT: 20px" disabled
								readOnly type="text" maxLength="16" size="5" name="txtFromDPID" runat="server" tabIndex="10"><INPUT class="inputText" id="txtFromClientId" style="WIDTH: 63px; HEIGHT: 20px" tabIndex="11"
								type="text" maxLength="8" onchange="addZerosToLeft(this);CopyTo(this.value,'txtToClientId')" size="10" name="txtFromClientId" runat="server">&nbsp;<BUTTON class="InputButton" id="cmdClientIDFrom" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdClientIDFrom_Onclick();"
								tabIndex="12" name="cmdClientIDFrom" type="button" runat="server" value="...">...</BUTTON></TD>
						<TD style="WIDTH: 30px; HEIGHT: 23px">To</TD>
						<TD style="WIDTH: 185px; HEIGHT: 23px"><INPUT class="inputtext" id="txtToClientDPID" style="WIDTH: 62px; HEIGHT: 20px" disabled
								readOnly type="text" maxLength="16" size="5" name="txtFromDPID" runat="server" tabIndex="13"><INPUT class="inputText" id="txtToClientId" style="WIDTH: 63px; HEIGHT: 20px" tabIndex="14"
								type="text" maxLength="8" size="8" name="txtToClientId" runat="server">&nbsp;<BUTTON class="InputButton" id="cmdClientIDTo" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdClientIDTo_Onclick();"
								tabIndex="15" name="cmd" type="button" runat="server" value="...">...</BUTTON></TD>
						<TD style="HEIGHT: 23px"></TD>
						<TD style="HEIGHT: 23px"></TD>
					</TR>
					<TR>
						<TD style="WIDTH: 99px">Bill Period&nbsp;From</TD>
						<TD style="WIDTH: 179px"><INPUT class="inputtext" id="txtFromDate" style="WIDTH: 78px; HEIGHT: 20px" tabIndex="16"
								type="text" maxLength="10" value="dd/mm/yyyy" name="txtFromDate" runat="server"><FONT color="red">*</FONT></TD>
						<TD style="WIDTH: 30px; HEIGHT: 23px">To</TD>
						<TD><INPUT class="inputtext" id="txtToDate" style="WIDTH: 78px; HEIGHT: 20px" tabIndex="17"
								type="text" maxLength="10" value="dd/mm/yyyy" name="txtToDate" runat="server"><FONT color="red">*</FONT></TD>
						<TD style="HEIGHT: 23px"></TD>
						<TD style="HEIGHT: 23px"></TD>
					</TR>
					<TR>
						<TD align="right" colSpan="6"><INPUT id="hdnReportName" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" name="hdnBottomMargin" runat="server"> <INPUT id="RptXml" style="WIDTH: 32px; HEIGHT: 19px" type="hidden" size="1" name="RptXml"
								runat="server"><INPUT id="ExportType" style="WIDTH: 19px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="PDF" name="ExportType" runat="server"> <INPUT id="DisplayType" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="Y" name="DisplayType" runat="server"><INPUT class="InputButton" id="cmdViewReport" style="WIDTH: 80px; HEIGHT: 20px" onclick="return cmdView_onClick();"
								tabIndex="11" type="submit" value="View Report" name="cmdViewReport" runat="server">&nbsp;<INPUT class="inputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="C"
								onclick="ClearFilter()" tabIndex="12" type="button" value="Clear" name="cmdClear">
						</TD>
					</TR>
				</TABLE>
			</form>
		</DIV>
	</body>
</HTML>
