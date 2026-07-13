<%@ Page language="c#" Codebehind="FRM_RPT_PreprintedSlipbookDetails.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.FRM_RPT_PreprintedSlipbookDetails" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>SlipRequisition</title>
		<meta content="False" name="vs_showGrid">
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/tabsheet.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
		<script>
		
	    //  Validation checks.
		function addhandlers(f)
		{
			for(var i = 0; i < f.length; i++)
			{
				var e = f[i];      
				if (e.name == "TxtFromBatchNo" ||e.name == "TxtToBatchNo" )
				{   
					e.onkeypress = new Function ("eventHandler('NUMBER')");
				}        
				else if (e.name == "TxtfromDate" || e.name == "TxtToDate" ) 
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
		// Set report configuration.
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
				oArg.colPerLineMax = 130; 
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
	  //  Clear control values.
	  function cmdClear_onClick()
	  {
	     document.all("TxtFromBatchNo").value=""; 
	     document.all("TxtToBatchNo").value=""; 
	     document.all("TxtfromDate").value="dd/mm/yyyy"; 
	     document.all("TxtToDate").value="dd/mm/yyyy"; 
	     document.all("CmbStatus").selectedIndex=0;
	     document.all("lstSearchInstType").selectedIndex=0;
	     
	  }
	  
	  function submitMe()
		{
			var retVal = false;
			var sFromBatch=document.all("TxtFromBatchNo").value;
			var sToBatch=document.all("TxtToBatchNo").value;
			var sFromDate = document.all("TxtfromDate").value;
			var sToDate = document.all("TxtToDate").value;
			var sError = "";
			try
			{								
				if(sFromBatch * 1 >  sToBatch * 1)
				{
					sError = sError + " From Batch cannot be greater than To Batch";
					return sError;
				}
			
				var retValCompare = false; 
				
					if(sFromDate != "dd/mm/yyyy" && sToDate != "dd/mm/yyyy")
					{
						retValCompare = compareDates(sFromDate,sToDate);
						if(!retValCompare)
						{
							sError = sError + "\nFrom Date cannot be greater than To Date.";
						  	return sError;
						}
					}
			}
			catch(err)
			{
				alert("Invalid Date");
			}
			
			return sError;			
			
		}
	// Validate Page and get Report details.	  
	  function cmdView_onclick()
	  {					
			var sError = "";
			var sFDate= document.all("TxtfromDate").value;
			var sTDate= document.all("TxtToDate").value;
			var sFBatch=document.all("TxtFromBatchNo").value;
			var sTBatch=document.all("TxtToBatchNo").value;
			var sInstType=document.all("lstSearchInstType");
						
			if(sFDate== "dd/mm/yyyy" && sTDate!= "dd/mm/yyyy" || sFDate!= "dd/mm/yyyy" && sTDate== "dd/mm/yyyy")
			   sError = "Enter Both Date From and Date To.";
			  
		    if(sFDate== "dd/mm/yyyy" && sTDate== "dd/mm/yyyy")
			   sError = "Enter Export Date";
			   
			if(sFBatch== "" && sTBatch!= "" || sFBatch!= "" && sTBatch== "")
			   sError = "Enter Both Batch No From and Batch No To.";
			
			  
			  if(sError == "")
			  {
				//return true;
			  }
			else
			 {
				alert(sError);
				//document.all("TxtClientId").focus();
				return false;
				
			 }
			 var sError = submitMe();
		   
		    if(sError == "")
			{
				//return true;
			}
			else
			{
				alert(sError);
				return false;
			}	
			
			// Get DP Details.
			Get_DP_Details();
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
			
			InstType=document.all("lstSearchInstType").value;
			
			if(document.all("CmbStatus").selectedIndex==0)
			{
				Status="ALL";
			}
			else
			{
			Status=document.all("CmbStatus").value;
			}
			
			if(document.all("TxtFromBatchNo").value=="")
			{
				FBatchNo= "NULL";
				FBatchNoDesc="ALL";
			}
			else
			{
				FBatchNo = document.all("TxtFromBatchNo").value;
				FBatchNoDesc= document.all("TxtFromBatchNo").value;
			}
			if(document.all("TxtToBatchNo").value=="")
			{
				TBatchNo= "NULL";
				TBatchNoDesc="ALL";
			}
			else
			{
				TBatchNo = document.all("TxtToBatchNo").value;
				TBatchNoDesc= document.all("TxtToBatchNo").value;
			}
			if(document.all("TxtfromDate").value=="dd/mm/yyyy")
			{
				FromDate= "NULL";
				FromDateDesc="ALL";
			}
			else
			{
				FromDate = document.all("TxtfromDate").value;
				FromDateDesc= document.all("TxtfromDate").value;
			}
			
			if(document.all("TxtToDate").value=="dd/mm/yyyy")
			{
				ToDate= "NULL";
				ToDateDesc="ALL";
			}
			else
			{
				ToDate = document.all("TxtToDate").value;
				ToDateDesc=document.all("TxtToDate").value;
			}
			// Get Instruction type and status.
			var InstTypeDesc="";
			var StatusDesc="";
			
			InstTypeDesc=document.all("lstSearchInstType").options[document.all("lstSearchInstType").selectedIndex].text;			
			StatusDesc=document.all("CmbStatus").options[document.all("CmbStatus").selectedIndex].text;
			// Generate XML
			xml1 += "<REQUEST>";
			xml1 += "<REPORT REPORTNAME=\"XYZ\" EXPORTTYPE=\"";
			xml1 +=ExpType;
			// Get Report type
			if(document.all("optSummary").checked==true)
			{
			RepType="S";
			RepTypeDesc="Summary";
			xml1 +="\" RPTNAME=\"PrePrinted_Sum.rpt\">";
			}
			else 
			{
			RepType="D";
			RepTypeDesc="Details"
			xml1 +="\" RPTNAME=\"PrePrinted_Det.rpt\">";
			}
			// Set Values.
			xml1 += "<PARAMETERS>";
		    xml1 += "<PARAM NAME=\"@REPORT_TYPE\" VALUE=\"" + RepType + "\" TYPE=\"STRING\" SIZE=\"1\" />";
			xml1 += "<PARAM NAME=\"@INST_TYPE\" VALUE=\"" + InstType + "\" TYPE=\"STRING\" SIZE=\"3\" />";
			xml1 += "<PARAM NAME=\"@FROM_EXPORT_DATE\" VALUE=\"" + FromDate + "\" TYPE=\"DATETIME\" SIZE=\"50\" />";
			xml1 += "<PARAM NAME=\"@TO_EXPORT_DATE\" VALUE=\"" + ToDate + "\" TYPE=\"DATETIME\" SIZE=\"50\" />";
			xml1 += "<PARAM NAME=\"@STATUS\" VALUE=\"" + Status + "\" TYPE=\"STRING\" SIZE=\"3\" />";
			xml1 += "<PARAM NAME=\"@FROM_BATCH_NO\" VALUE=\"" + FBatchNo + "\" TYPE=\"INT\" SIZE=\"50\" />";
			xml1 += "<PARAM NAME=\"@TO_BATCH_NO\" VALUE=\"" + TBatchNo + "\" TYPE=\"INT\" SIZE=\"50\" />";
			xml1 += "</PARAMETERS>";
			xml1 += "<FORMULAFIELDS>";
			xml1 += "<FRMFLD NAME=\"a0\" VALUE=\""+address0+"\" />";
			xml1 += "<FRMFLD NAME=\"a1\" VALUE=\""+address1+"\" />";
			xml1 += "<FRMFLD NAME=\"a2\" VALUE=\""+address2+"\" />";
			xml1 += "<FRMFLD NAME=\"a3\" VALUE=\""+address3+"\" />";
			xml1 += "<FRMFLD NAME=\"InstType\" VALUE=\""+InstTypeDesc+"\" />";
			xml1 += "<FRMFLD NAME=\"FBatchNo\" VALUE=\""+FBatchNoDesc+"\" />";
			xml1 += "<FRMFLD NAME=\"TBatchNo\" VALUE=\""+TBatchNo+"\" />";
			xml1 += "<FRMFLD NAME=\"FDate\" VALUE=\""+FromDateDesc+"\" />";
			xml1 += "<FRMFLD NAME=\"TDate\" VALUE=\""+ToDate+"\" />";
			xml1 += "<FRMFLD NAME=\"Status\" VALUE=\""+StatusDesc+"\" />";
			xml1 += "<FRMFLD NAME=\"Report\" VALUE=\""+RepTypeDesc+"\" />";
			xml1 += "</FORMULAFIELDS>";
			xml1 += "<DISPLAYSETTING TYPE=\""+Display+"\" />";
			xml1 += "</REPORT>";
			xml1 += "</REQUEST>";
			//alert(xml1);
			document.all("Rptxml").value = escape(xml1);			
			return true;		
	  }
	 
		</script>
	</HEAD>
	<body language="javascript" onload="InitializeMenuArea();addhandlers(document.all)">
		<form id="InwardSlips" method="post" runat="server">
			<DIV style="Z-INDEX: 1; LEFT: 40px; VISIBILITY: visible; WIDTH: 90%; POSITION: absolute; TOP: 10px">
				<table>
					<tr>
						<td><asp:label id="lblTitle" runat="server" BackColor="Transparent" CssClass="pagetitle" Width="296px">Pre-Printed Slip Book Details </asp:label><INPUT id="hdnSessionUserId" style="WIDTH: 16px; HEIGHT: 20px" type="hidden" size="1" name="Hidden1"
								runat="server">
						</td>
					</tr>
					<tr>
						<td><asp:label id="lblMessage" runat="server" CssClass="LabelError" Width="131px"></asp:label></td>
					</tr>
				</table>
				<TABLE id="Table1" cellSpacing="1" cellPadding="1" width="60%" border="1">
					<TR>
						<TD>Report Type</TD>
						<TD><INPUT id="optSummary" tabIndex="1" type="radio" value="SUMMARY" name="optRptType" runat="server">
							&nbsp; Summary&nbsp;&nbsp; <INPUT id="optDetails" tabIndex="2" type="radio" CHECKED value="DETAILS" name="optRptType"
								runat="server">&nbsp;Details</TD>
					</TR>
					<TR>
						<TD>Instruction Type</TD>
						<TD><SELECT id="lstSearchInstType" style="WIDTH: 229px" tabIndex="3" name="lstSearchInstType"
								runat="server"></SELECT></TD>
					</TR>
					<TR>
						<TD>Batch No From</TD>
						<TD><INPUT class="inputtext" id="TxtFromBatchNo" style="WIDTH: 104px; HEIGHT: 19px" tabIndex="4"
								type="text" maxLength="6" onchange="CopyTo(this.value,'TxtToBatchNo');" size="12" name="TxtfromInwardNo"
								runat="server">&nbsp;To <INPUT class="inputtext" id="TxtToBatchNo" style="WIDTH: 104px; HEIGHT: 19px" tabIndex="5"
								type="text" maxLength="6" size="12" name="TxtToInwardNo" runat="server"></TD>
					</TR>
					<TR>
						<TD>Export Date From</TD>
						<TD><INPUT class="inputtext" id="TxtfromDate" style="WIDTH: 80px; HEIGHT: 19px" tabIndex="6"
								type="text" maxLength="10" size="8" value="dd/mm/yyyy" name="TxtfromDate" runat="server">&nbsp;To
							<INPUT class="inputtext" id="TxtToDate" style="WIDTH: 80px; HEIGHT: 19px" tabIndex="7"
								type="text" maxLength="10" size="8" value="dd/mm/yyyy" name="TxtToDate" runat="server"></TD>
					</TR>
					<TR>
						<TD style="HEIGHT: 22px">Status</TD>
						<TD style="HEIGHT: 22px"><SELECT id="CmbStatus" style="WIDTH: 152px" tabIndex="8" name="CmbStatus" runat="server">
								<OPTION value="ALL" selected>ALL</OPTION>
								<OPTION value="E">EXPORTED</OPTION>
								<OPTION value="A">ACCEPTED</OPTION>
								<OPTION value="P">PENDING</OPTION>
							</SELECT></TD>
					</TR>
					<TR>
						<TD align="right" colSpan="3"><INPUT id="hdnReportName" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" name="hdnBottomMargin" runat="server"><INPUT id="hdnCharsPerRow" style="WIDTH: 21px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="85" name="hdnCharsPerRow" runat="server"><INPUT id="hdnPrintedStny" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="N" name="hdnPrintedStny" runat="server"><INPUT id="hdnLeftMargin" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnLeftMargin" runat="server"><INPUT id="hdnLinesPerPage" style="WIDTH: 24px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="70" name="hdnLinesPerPage" runat="server"><INPUT id="Hidden1" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="Hidden1"
								runat="server"><INPUT id="hdnTopMargin" style="WIDTH: 17px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnTopMargin" runat="server"><INPUT id="hdnBottomMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnBottomMargin" runat="server"><INPUT id="hdnRightMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnRightMargin" runat="server"><INPUT id="hdnFormFeed" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="Y" name="hdnFormFeed" runat="server"><INPUT id="ExportType" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="PDF" name="ExportType" runat="server"><INPUT id="DisplayType" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="VIEW" name="DisplayType" runat="server"><INPUT id="RptXml" style="WIDTH: 32px; HEIGHT: 19px" type="hidden" size="1" name="RptXml"
								runat="server"><INPUT id="Hidden2" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="PDF" name="ExportType" runat="server"><INPUT id="Hidden3" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="Y" name="DisplayType" runat="server">&nbsp;<INPUT id="hdnBranchName" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" name="hdnBranchName" runat="server">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<INPUT class="InputButton" id="cmdShow" style="WIDTH: 88px; HEIGHT: 20px" onclick="return cmdView_onclick();"
								tabIndex="9" type="submit" value="View Report" name="cmdView" runat="server">&nbsp;<INPUT class="InputButton" id="cmdConfig" style="WIDTH: 80px; HEIGHT: 20px" onclick="configOnclick();"
								tabIndex="10" type="button" value="Config" name="cmdConfig">&nbsp;<INPUT class="InputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" onclick="cmdClear_onClick()"
								tabIndex="11" type="button" value="Clear" name="cmdClear" runat="server"></TD>
					</TR>
				</TABLE>
			</DIV>
		</form>
	</body>
</HTML>
