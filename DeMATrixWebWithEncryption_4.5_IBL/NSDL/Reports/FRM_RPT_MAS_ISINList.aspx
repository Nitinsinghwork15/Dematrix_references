<%@ Page language="c#" Codebehind="FRM_RPT_MAS_ISINList.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.Reports.FRM_RPT_MAS_ISINList" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>FRM_RPT_MAS_ISINList</title>
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="../css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="../css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../../core/scripts/maskcontrols.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../../nsdl/scripts/util.js"></SCRIPT>
		<script language="javascript">
	function cmdClear_onClick()
	{
		document.all("txtISIN").value="";
		document.all("txtISINShortName").value=""; 
		document.all("cmbSecStatus").selectedIndex=0
		document.all("cmbSecType").selectedIndex = 0 
		document.all("txtToDate").value="dd/mm/yyyy";
		document.all("txtFromDate").value="dd/mm/yyyy";
		document.all("lstISINs").innerHTML="";
	}	
	function cmdAddOnClick()
	{
	
		var txtCopyClients ;
		txtSingleISIN = document.getElementById("txtISIN").value;
		var lstISINs = document.all("lstISINs");
		
		var newoption; 
		
		if (txtSingleISIN.length != 12)  
			{
				alert("Invalid ISIN.");
				document.all("txtISIN").focus();
				return;
			}
			
		var bISINExists;
				for(var i = lstISINs.length-1; i >= 0 ;--i)
				{
					if(lstISINs[i].text == txtSingleISIN)
					{
						bISINExists = true;						
					}				
				}
				if(lstISINs.length>=10)
				{
					alert("Only 10 ISIN is allowed to add")
					return;
				}
				if(!bISINExists)
				{
					newoption = document.createElement("OPTION");			
					newoption.text = txtSingleISIN;			
					lstISINs.add(newoption);
					document.all("txtISIN").value="";		
				}
				else
				{
					alert("This ISIN is already exist in list")
				}
	}
	function loadISINListOnAutoPostBack()
	{
		if(document.all("optISINSelected").checked==true)
		{
			if(document.all("hdnISINList").value!="")
			{	
				var lstISINs = document.all("lstISINs");
				var ISINs=document.all("hdnISINList").value;
				var ArrISIN=ISINs.split(',');
				for(var i = 0; i<ArrISIN.length ;i++)
				{
					newoption = document.createElement("OPTION");			
					newoption.text = ArrISIN[i];			
					lstISINs.add(newoption);
					document.all("txtISIN").value="";	
				}
			}
		}
		else
		{
			document.all("hdnISINList").value="";
		}
	}
	function cmdRemoveOnClick()
	{
			var lstISINs = document.all("lstISINs");			
			for(var i = lstISINs.length-1; i >= 0 ;--i)
			{			
				if(lstISINs[i].selected == true )
				{
					lstISINs.remove(i);				
				}							
			}		
	}
	
	function cmdRemoveAllOnClick()
	{
		document.all("lstISINs").innerHTML="";
	}
	function EnableDisable()
	{ 
		if(document.all("optAllISINs").checked==true)
		{
		document.all("txtISIN").disabled=true;
		document.all("cmdSearchISIN").disabled=true;
		document.all("btnAdd").disabled=true;
		document.all("lstISINs").disabled=true;
		document.all("btnRemove").disabled=true;
		document.all("btnRemoveAll").disabled=true;
		document.all("txtISIN").value="";
		document.all("lstISINs").innerHTML="";
		document.all("hdnISINList").value="";
		}
		else
		{
		document.all("txtISIN").disabled=false;
		document.all("cmdSearchISIN").disabled=false;
		document.all("btnAdd").disabled=false;
		document.all("lstISINs").disabled=false;
		document.all("btnRemove").disabled=false;
		document.all("btnRemoveAll").disabled=false;
		}
		 
	}		
	function cmdSearchISIN_Onclick()
	{
		var retVal; 
		retVal = window.showModalDialog("../FrameISINHelpList.htm"); 
		if (retVal != null)
		{

			document.all("txtISIN").value=retVal.Isin;
			//document.all("txtISINShortName").value = retVal.IsinShortName;
		}
		return;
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
				oArg.DisplayType= document.all("DisplayType").value;	
			  //max value 
			    
				oArg.colPerLineMax = 90; 
				oArg.linesPerPageMax = 75;				
				oArg.topMarginMax  = 15;			
				
				oArg.leftMarginMax = 15;													
				oArg.bottomMarginMax = 11 ;
				oArg.RightMarginMax = 15;
			
			 //min value 
				oArg.colPerLineMin = 80; 
				oArg.linesPerPageMin = 50;				
				oArg.topMarginMin  = 0;					 
			     //new 
				oArg.leftMarginMin = 0;													
				oArg.bottomMarginMin= 0 ;
				oArg.RightMarginMin = 0;	
							
				var oRetValue = window.showModalDialog("../../core/POP_RPT_Config.aspx",oArg,"dialogWidth:400px;dialogHeight:300px");		  								
				SetReportConfig(oRetValue);	
				document.all("DisplayType").value=oRetValue.DisplayType;
		}	
		
function submitMe()
			{
			var sErrors = "";
			var sFromDate = document.all("txtFromDate").value;
			var sToDate = document.all("txtToDate").value;

			if (((sFromDate != "dd/mm/yyyy") && (sToDate == "dd/mm/yyyy")) ||  ((sFromDate == "dd/mm/yyyy") && (sToDate != "dd/mm/yyyy")))
			{
				sErrors+="Enter valid Date range"+"\n";
			}
			if((sFromDate != "dd/mm/yyyy") && (sToDate !="dd/mm/yyyy"))
			{
				if(isDate(sFromDate,"dd/mm/yyyy") && isDate(sToDate,"dd/mm/yyyy"))
				{
					var retValCompare = compareDates(sFromDate,sToDate);
					if(!retValCompare)
					{
					sErrors+="From Date is greater than To Date."+"\n";
					}
				}
				else
				{
					sErrors+="Invalid Date";
					return false;
				}
			}
			if((sFromDate != "dd/mm/yyyy") && (sToDate !="dd/mm/yyyy"))
			{
				if((sFromDate!=sToDate)&& document.all("optAllISINs").checked==true)
				{
					sErrors+="Please enter same valuation from and to date, if all ISIN is selected.";
				}
			}
			if((sFromDate == "dd/mm/yyyy") && (sToDate == "dd/mm/yyyy") && (document.all("optAllISINs").checked))
			{
			 sErrors+="Please enter valuation date range.";
			}
			var sISINList="";
			if(document.all("optISINSelected").checked)
			{
				for(var j=0; j<document.all("lstISINs").length; j++)
				{
					sISINList +=document.all("lstISINs")(j).text+",";
									
				}
				
				if(sISINList == "")
				{
					sErrors = sErrors +"Enter Selective ISINs.\n";
					document.all("hdnISINList").value="";
				}
				else
				{
					
					sISINList=sISINList.substring(0,sISINList.length -1);
					document.all("hdnISINList").value=sISINList;
				}
			}
			if(sErrors=="")
			{
				return true;
			}
			else
			{
				alert(sErrors);
				return false;
			}
		}
				

function addhandlers(f)
{
      for(var i = 0; i < f.length; i++)
      {
         var e = f[i];      
        // Dates       
        if (e.name == "txtFromDate" || e.name == "txtToDate")
			{        
				e.onkeydown = new Function("date_onkeydown();");								
			} 
			else
			{
				e.onkeypress = new Function ("eventHandler('STRING')") ;
			}       
		}  
		 return true ;
}
 function cmdView_onclick()
	  {
	  if(submitMe())
		{
			Get_DP_DetailsForReport();
			var ExpType="";
			ExpType="PDF";
		
			var xml1="";
			Display=document.all("DisplayType").value;
			var FromDate="NULL";
			var ToDate="NULL";
			var FromDateDesc="NULL";
			var ToDateDesc="NULL";
			var RepType ="";
			var InstType ="";
			var Status ="";
			var FBatchNo="";
			var FBatchNoDesc="";
			var TBatchNo="";
			var RepTypeDesc="";
			var InstTypeAll="";
			
			var sISIN="";
			var sCompanyName="";
			var sSecurityType="";
			var sSecurityStatus="";
			var sSecuritySubStatus="";
			var security_type="";
			var security_status="";
			
			security_type=document.all("cmbSecType").all.item(document.all("cmbSecType").selectedIndex).text;
			security_status=document.all("cmbSecStatus").all.item(document.all("cmbSecStatus").selectedIndex).text;
			
			if(document.all("hdnISINList").value != "")
			{
				sISIN=document.all("hdnISINList").value;
			}
			else
			{
				sISIN="NULL";
			}
			if(document.all("txtISINShortName").value!=  "")
			{
				sCompanyName=document.all("txtISINShortName").value;
			}
			else
			{
				sCompanyName="NULL";
			}
				
			sSecurityType=document.all("cmbSecType").value;
			if(sSecurityType!="*1-*1")
			{
				var SecTypeLen = sSecurityType.length;
				var iIndex = sSecurityType.indexOf("-");
				var SecSubType = sSecurityType.substring(iIndex +1,SecTypeLen- iIndex +1);
				
				sSecuritySubStatus = SecSubType;
				sSecurityType = sSecurityType.substring(1,iIndex-1);
				
			}
	 
			if(sSecurityType=="")
			{
				sSecurityType=document.all("cmbSecType").value;
				var SecTypeLen = sSecurityType.length;
				var iIndex = sSecurityType.indexOf("-");
				var SecSubType = sSecurityType.substring(iIndex +2,SecTypeLen- iIndex +1);
				
				sSecuritySubStatus = SecSubType;
				sSecurityType = sSecurityType.substring(2,iIndex-2);
				
			}
			if(sSecurityType=="" || sSecurityType=="*1-*1")
			{
				sSecurityType="NULL";
				sSecuritySubStatus="NULL";
			}
			//sSecurityType=document.all("HdnSecType").value;
			//alert(sSecurityType);
			sSecurityStatus=document.all("cmbSecStatus").value;
			if(sSecurityStatus=="-1")
			{
				sSecurityStatus="null";
			}
			
			//sSecuritySubStatus=document.all("HdnSecSubType").value;
			//sSecurityStatus=document.all("cmbSecStatus").value;
			//sSecurityStatus="NULL";
			//alert(sSecurityStatus);
			//sSecuritySubStatus="NULL";
			
			if(document.all("txtFromDate").value != "dd/mm/yyyy")
				sFromDate=document.all("txtFromDate").value;
			else
				sFromDate="NULL";
				
			if(document.all("txtToDate").value != "dd/mm/yyyy")
				sToDate=document.all("txtToDate").value;
			else
				sToDate="NULL";
			
			xml1 += "<REQUEST>";
			xml1 += "<REPORT REPORTNAME=\"XYZ\" EXPORTTYPE=\"";
			xml1 +=ExpType;
			if(document.all("chkShowRate").checked == true)
			{
			xml1 +="\" RPTNAME=\"RPT_MAS_ISINListWithValRate.rpt\">";
			}
			else
			{
			xml1 +="\" RPTNAME=\"RPT_MAS_ISINList.rpt\">";
			}
			
			xml1 += "<PARAMETERS>";
		    xml1 += "<PARAM NAME=\"@CSVISIN\" VALUE=\"" + sISIN + "\" TYPE=\"STRING\" SIZE=\"12\" />";
			xml1 += "<PARAM NAME=\"@SECURITY_TYPE\" VALUE=\"" + sSecurityType + "\" TYPE=\"INT\" SIZE=\"3\" />";
			xml1 += "<PARAM NAME=\"@SECURITY_SUBTYPE\" VALUE=\"" + sSecuritySubStatus + "\" TYPE=\"INT\" SIZE=\"50\" />";
			xml1 += "<PARAM NAME=\"@COMPANY_NAME\" VALUE=\"" + sCompanyName + "\" TYPE=\"STRING\" SIZE=\"50\" />";
			xml1 += "<PARAM NAME=\"@SECURITY_STATUS\" VALUE=\"" + sSecurityStatus + "\" TYPE=\"STRING\" SIZE=\"1\" />";
			
			xml1 += "<PARAM NAME=\"@FromValDate\" VALUE=\"" + sFromDate + "\" TYPE=\"DATETIME\" SIZE=\"4\" />";
			xml1 += "<PARAM NAME=\"@ToValDate\" VALUE=\"" + sToDate + "\" TYPE=\"DATETIME\" SIZE=\"4\" />";
	
			xml1 += "</PARAMETERS>";
			xml1 += "<FORMULAFIELDS>";
			xml1 += "<FRMFLD NAME=\"a0\" VALUE=\""+address0+"\" />";
			xml1 += "<FRMFLD NAME=\"a1\" VALUE=\""+address1+"\" />";
			xml1 += "<FRMFLD NAME=\"a2\" VALUE=\""+address2+"\" />";
			xml1 += "<FRMFLD NAME=\"a3\" VALUE=\""+address3+"\" />";
			xml1 += "<FRMFLD NAME=\"security_type\" VALUE=\""+security_type+"\" />";
			xml1 += "<FRMFLD NAME=\"security_status\" VALUE=\""+security_status+"\" />";
			
			/*xml1 += "<FRMFLD NAME=\"InstType\" VALUE=\""+InstTypeDesc+"\" />";
			xml1 += "<FRMFLD NAME=\"FBatchNo\" VALUE=\""+FBatchNoDesc+"\" />";
			xml1 += "<FRMFLD NAME=\"TBatchNo\" VALUE=\""+TBatchNo+"\" />";
			xml1 += "<FRMFLD NAME=\"FDate\" VALUE=\""+FromDateDesc+"\" />";
			xml1 += "<FRMFLD NAME=\"TDate\" VALUE=\""+ToDate+"\" />";
			xml1 += "<FRMFLD NAME=\"Status\" VALUE=\""+StatusDesc+"\" />";
			xml1 += "<FRMFLD NAME=\"Report\" VALUE=\""+RepTypeDesc+"\" />";*/
			xml1 += "</FORMULAFIELDS>";
			xml1 += "<DISPLAYSETTING TYPE=\""+Display+"\" />";
			xml1 += "</REPORT>";
			xml1 += "</REQUEST>";
			//alert(xml1);
			document.all("Rptxml").value = escape(xml1);
			return true;	
		}
		else
		{
			return false;
		}
	}
	 
	 
		function body_onload()
		{
		
		}

		</script>
	</HEAD>
	<body onload="addhandlers(document.all);body_onload();EnableDisable();loadISINListOnAutoPostBack();">
		<form id="FRM_RPT_MAS_Settlement" method="post" runat="server">
			<table style="WIDTH: 480px; HEIGHT: 41px">
				<TR>
					<TD><asp:label id="lblTitle" runat="server" CssClass="pagetitle" BackColor="Transparent">ISIN List Report</asp:label><INPUT id="hdnSessionUserId" style="WIDTH: 16px" type="hidden" size="1" name="hdnSessionUserId"
							runat="server">
					</TD>
				</TR>
				<TR>
					<TD><asp:label id="lblMessage" runat="server" CssClass="LabelError" Width="131px"></asp:label></TD>
				</TR>
			</table>
			<TABLE id="Table1" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; WIDTH: 480px; BORDER-BOTTOM: 1px solid; HEIGHT: 135px"
				width="480">
				<TR>
					<TD width="27%">ISIN List</TD>
					<TD><INPUT id="optAllISINs" onclick="EnableDisable();" type="radio" CHECKED value="optAllISINs"
							name="optISINs" runat="server">All <INPUT id="optISINSelected" onclick="EnableDisable();" type="radio" value="optISINSelected"
							name="optISINs" runat="server">Selected</TD>
				</TR>
				<TR>
					<TD width="27%"></TD>
					<TD><INPUT class="inputtext" id="txtISIN" style="WIDTH: 90px; HEIGHT: 20px" type="text" maxLength="12"
							size="9" name="txtISIN" runat="server">&nbsp; <INPUT class="inputbutton" id="cmdSearchISIN" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchISIN_Onclick()"
							type="button" value="..." name="cmdSearchISIN" runat="server">&nbsp;<INPUT class="InputButton" id="btnAdd" style="WIDTH: 60px; HEIGHT: 20px" onclick="cmdAddOnClick();"
							type="button" value="Add" name="btnAdd">
					</TD>
				</TR>
				<TR>
					<TD width="27%"></TD>
					<TD>
						<TABLE id="Table2" cellSpacing="0" cellPadding="0" width="300">
							<TR>
								<TD style="WIDTH: 88px; HEIGHT: 24px" rowSpan="6"><SELECT id="lstISINs" style="WIDTH: 128px; HEIGHT: 112px" multiple size="10" name="lstISINs"
										runat="server"></SELECT></TD>
								<TD style="HEIGHT: 24px">&nbsp;<INPUT class="InputButton" id="btnRemove" style="WIDTH: 60px; HEIGHT: 20px" onclick="cmdRemoveOnClick();"
										type="button" value="Remove" name="btnRemove"></TD>
							</TR>
							<TR>
								<TD>&nbsp;<INPUT class="InputButton" id="btnRemoveAll" style="WIDTH: 80px; HEIGHT: 20px" onclick="cmdRemoveAllOnClick();"
										type="button" value="Remove All" name="btnRemoveAll"></TD>
							</TR>
							<TR>
								<TD>&nbsp;</TD>
							</TR>
							<TR>
								<TD>&nbsp;</TD>
							</TR>
							<TR>
								<TD>&nbsp;</TD>
							</TR>
							<TR>
								<TD>&nbsp;</TD>
							</TR>
						</TABLE>
					</TD>
				</TR>
				<TR>
					<TD width="27%">Company Name
					</TD>
					<TD><INPUT class="InputText" id="txtISINShortName" style="WIDTH: 302px; HEIGHT: 20px" tabIndex="0"
							type="text" maxLength="49" size="45" name="txtISINShortName" runat="server"></TD>
				</TR>
				<TR>
					<TD width="27%">Security Type</TD>
					<TD><SELECT id="cmbSecType" style="WIDTH: 242px" name="cmbSecType" runat="server">
							<OPTION selected></OPTION>
						</SELECT></TD>
				</TR>
				<TR>
					<TD width="27%">Security Status&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</TD>
					<TD><SELECT id="cmbSecStatus" style="WIDTH: 243px" name="cmbSecStatus" runat="server">
							<OPTION selected></OPTION>
						</SELECT></TD>
				</TR>
				<TR>
					<TD width="27%">Valuation Date From</TD>
					<TD><INPUT class="InputText" id="txtFromDate" style="WIDTH: 90px; HEIGHT: 20px" type="text"
							maxLength="10" size="8" value="dd/mm/yyyy" name="txtFromDate" runat="server">
						To <INPUT class="InputText" id="txtToDate" style="WIDTH: 90px; HEIGHT: 20px" type="text" maxLength="10"
							size="8" value="dd/mm/yyyy" name="txtToDate" runat="server"></TD>
				</TR>
				<TR>
					<TD width="27%"></TD>
					<TD>
						<asp:checkbox id="chkShowRate" runat="server" Width="232px" Height="16px" Checked="True" Text="Print Valuation Rates"></asp:checkbox></TD>
				</TR>
				<TR>
					<TD align="right" colSpan="2"><INPUT id="hdnISINList" style="DISPLAY: none; WIDTH: 10px" type="text" size="1" name="hdnISINList"
							runat="server"><INPUT id="HdnSecSubType" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" name="hdnBottomMargin" runat="server"><INPUT id="HdnSecType" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
							name="hdnBottomMargin" runat="server"><INPUT id="hdnReportName" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" name="hdnBottomMargin" runat="server"><INPUT id="ExportType" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
							value="PDF" name="ExportType" runat="server"><INPUT id="Hidden1" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
							value="VIEW" name="DisplayType" runat="server"><INPUT id="RptXml" style="WIDTH: 32px; HEIGHT: 19px" type="hidden" size="1" name="RptXml"
							runat="server"> <INPUT id="hdnLeftMargin" style="WIDTH: 21px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="0" name="hdnLeftMargin" runat="server"> <INPUT id="hdnLinesPerPage" style="WIDTH: 27px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="70" name="hdnLinesPerPage" runat="server"> <INPUT id="hdnCharsPerRow" style="WIDTH: 25px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="90" name="hdnCharsPerRow" runat="server"> <INPUT id="hdnPrintedStny" style="WIDTH: 22px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="N" name="hdnPrintedStny" runat="server"> <INPUT id="hdnTopMargin" style="WIDTH: 23px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="0" name="hdnTopMargin" runat="server"> <INPUT id="hdnBottomMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="0" name="hdnBottomMargin" runat="server"> <INPUT id="hdnRightMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="0" name="hdnRightMargin" runat="server"> <INPUT id="hdnFormFeed" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
							value="Y" name="hdnFormFeed" runat="server"> <INPUT id="DisplayType" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
							value="VIEW" name="DisplayType" runat="server">
						<asp:checkbox id="chkTextFile" runat="server" Width="78px" Text="Text File" Checked="True" Height="16px"></asp:checkbox><INPUT class="InputButton" id="cmdView" style="WIDTH: 88px; HEIGHT: 20px" onclick="return cmdView_onclick();"
							tabIndex="0" type="submit" value="View Report" name="cmdView" runat="server" accessKey="v">
						<INPUT class="inputButton" id="cmdConfig" style="WIDTH: 80px; HEIGHT: 20px" accessKey="F"
							onclick="configOnclick()" type="button" value="Configure" name="cmdConfig"> <INPUT class="InputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="C"
							onclick="cmdClear_onClick()" type="button" value="Clear"></TD>
				</TR>
			</TABLE>
		</form>
	</body>
</HTML>
