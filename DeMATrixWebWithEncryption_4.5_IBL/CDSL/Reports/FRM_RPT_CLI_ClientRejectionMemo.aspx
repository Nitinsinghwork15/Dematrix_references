<%@ Page language="c#" Codebehind="FRM_RPT_CLI_ClientRejectionMemo.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.Reports.FRM_RPT_CLI_ClientRejectionMemo" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>FRM_RPT_CLI_ClientRejectionMemo</title>
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="../css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="../css/menu.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../../core/scripts/maskcontrols.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../../cdsl/scripts/util.js"></SCRIPT>
		<script language="javascript">	
		
		
		var address0="";
		var address1="";
		var address2="";
		var address3="";
		var address4="";
		var address5="";
		var MISFlag="";
	
	 function cmdClear_onclick() 
	 	{
	 		document.all("txtBranch").value = "";
			document.all("txtFromAcctId").value = "";
			document.all("txtToAcctId").value = "";
			document.all("txtFromDate").value = "dd/mm/yyyy" ;
			document.all("txtToDate").value = "dd/mm/yyyy" ;			
	  }			
	  
	/*function cmdClear_onclick()
		{				
		document.all("txtBranch").value = "";
		document.all("txtFromDate").value = "dd/mm/yyyy";
		document.all("txtToDate").value = "dd/mm/yyyy";
		document.all("txtFromAcctId").value = "";
		document.all("txtToAcctId").value = "";
		return ;
		}*/
	
	function configOnclick() 
	{
				var oArg = new Object();
			var oArgType= new Object();	
			if(document.all("chkTextFile").checked)
			{	 		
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
							
				var oRetValue = window.showModalDialog("../../core/POP_RPT_Config.aspx",oArg,"dialogWidth:400px;dialogHeight:300px");		  								
				SetReportConfig(oRetValue);	
				document.all("DisplayType").value=oRetValue.DisplayType ;	
			}
			else
			{
				oArgType.ExportType=document.all("ExportType").value;
				var oReturnValue= window.showModalDialog("../../nsdl/RPT_ExportType.aspx",oArgType,"dialogWidth:400px;dialogHeight:300px");
				SetReportConfig(oRetValue);
				//SetReportConfig(oReturnValue);
				//SetReportTypeConfig(oReturnValue);
				document.all("ExportType").value= oReturnValue.ExportType;
				document.all("DisplayType").value= oReturnValue.Download;
				//document.all("ExportType").value = "EXCEL";
				//alert(document.all("ExportType").value);	
			}
		}
		function addhandlers(f)
		{
			for(var i = 0; i < f.length; i++)
			{
				var e = f[i];      
				if (e.name == "txtFromDate"
						|| e.name == "txtToDate"
						) 
				{   
					e.onkeydown = new Function("date_onkeydown();");	
				} 
				else if (e.name == "txtBranch"
						|| e.name == "txtFromAcctId"
						|| e.name == "txtToAcctId")
				{
					e.onkeypress = new Function ("eventHandler('SLIP')");	
				}       
				else
				{
					e.onkeypress = new Function ("eventHandler('STRING')");	
				} 
			}
			return true;
		}
		
		function cmdSearchBranch_onclick()
		{
		var oArg = null;
		var retVal = window.showModalDialog("../FrameBranchHelpList.htm",oArg);			
		if (retVal != null)
			{				
				document.all("txtBranch").value =retVal.BranchCode;
				document.all("txtBranchName").value =retVal.BranchName;
			}
		}
		/*function OnChangeRadio()
		{
		if(document.all("radiomemo").checked=true)
		document.all("chkTextFile").disabled=true;
		else
		document.all("chkTextFile").disabled=false;		
		}
		*/
		function optMemo_onClick()
		{
			document.all("chkTextFile").checked =true;
			document.all("chkTextFile").disabled=false;
			
		}
		function optReport_onClick()
		{
			document.all("chkTextFile").checked =false;
			document.all("chkTextFile").disabled=false;
		}
		
		function submitMe()
		{
				
			var retVal = false;
			var sFromDate = document.all("txtFromDate").value;
			var sToDate = document.all("txtToDate").value;
			var sFClient = document.all("txtFromAcctId").value; 
			var sTClient = document.all("txtToAcctId").value; 
			
			if(sFromDate != "dd/mm/yyyy" || sToDate != "dd/mm/yyyy")
			{
				retVal = isDate(sFromDate,"dd/MM/yyyy") 
					&& isDate(sToDate,"dd/MM/yyyy");
				if(!retVal) 
				{
					alert("Enter valid date range")
					return false;
				}
				if(retVal) 
				{
					var	retValCompare = compareDates(sFromDate,sToDate);
					if(!retValCompare)
					{
					alert("Error, From Date is greater than To Date.");
					return(retValCompare);
					}
				}							
				
			}
			
			if(sFClient.length==0 && sTClient.length==0 && sFromDate == "dd/mm/yyyy")
			{
				alert("Enter atleast one input from Client and Date")
				return false;
			}
			if((sFClient.length!=0 && sTClient.length==0) || (sFClient.length==0 && sTClient.length!=0))
			{
				alert("Enter valid client id range")
				return false;
			}
			if(sFClient * 1 > sTClient * 1)
			{
				alert("From Client ID cannot be less than To Client ID")
				return false;
			}
			return true;
		}
		
		function body_onload()
		{
			var businessDate = window.parent.parent.frames("Header").document.all('lblcdslBusinessDate').innerText;
			if(document.all("txtFromDate").value == "dd/mm/yyyy")
			{
				//document.all("txtFromDate").value =  businessDate;
				//document.all("txtToDate").value= businessDate;
			}
		}
		
		function cmdView_onclick()
		{
			if(submitMe()!=true)
			{
			return false;
			}
			else
			{
			
				if(Get_DP_DetailsForReport()!=true)
				{
					return false;
				}
				var ExpType="";
				ExpType="PDF";
				//alert(ExpType);
				var xml1="";
				
				//added new
				
				var Branch="";
				var AcctIDFrom="";
				var AcctIDTo="";
				var DisaptchSerialNoFrom="";
				var DisaptchSerialNoTo="";
				var RPTName="";
				var LastModifiedFromDate="NULL";
				var LastModifiedToDate="NULL";
				var Display ="DOWNLOAD";
				
				
				if(document.all("txtBranch").value=="")
				{
					Branch= "ALL";
				}
				else
				{
					Branch = document.all("txtBranch").value;
				}
				if(document.all("txtFromAcctId").value=="")
				{
					AcctIDFrom= "NULL";
				}
				else
				{
					AcctIDFrom= document.all("txtFromAcctId").value;
				}
				if(document.all("txtToAcctId").value=="")
				{
					AcctIDTo= "NULL";
				}
				else
				{
					AcctIDTo= document.all("txtToAcctId").value;
				}
				/*
				if(document.all("txtDispatchSrNoFrom").value=="")
				{
					DisaptchSerialNoFrom= "NULL";
				}
				else
				{
					DisaptchSerialNoFrom= document.all("txtDispatchSrNoFrom").value;
				}
				if(document.all("txtDispatchSrNoTo").value=="")
				{
					DisaptchSerialNoTo= "NULL";
				}
				else
				{
					DisaptchSerialNoTo= document.all("txtDispatchSrNoTo").value;
				}
				*/
				DisaptchSerialNoFrom= "NULL";
				DisaptchSerialNoTo= "NULL";
				if(document.all("txtFromDate").value=="dd/mm/yyyy")
				{
					LastModifiedFromDate= "null";
				}
				else
				{
					LastModifiedFromDate = document.all("txtFromDate").value;
				}
				
				if(document.all("txtToDate").value=="dd/mm/yyyy")
				{
					LastModifiedToDate= "null";
				}
				else
				{
					LastModifiedToDate = document.all("txtToDate").value;
				}
				
				if (document.all("optReport").checked==true)
				{
					RPTName="RPT_CLI_ClientRejection.rpt";
				}
				else
				{
					RPTName="RPT_CLI_ClientRejectionMemo.rpt";
				}
				
				Display=document.all("DisplayType").value;
			
				xml1 += "<REQUEST>";
				//xml1 += "<REPORT REPORTNAME=\"XYZ\" USER_ID = \"winsa\" EXPORTTYPE=\"";
				xml1 += "<REPORT REPORTNAME=\"XYZ\" EXPORTTYPE=\"";
				xml1 +=ExpType;
				xml1 +="\" RPTNAME=\"";
				xml1 +=RPTName;
				xml1 +="\">";
				xml1 += "<PARAMETERS>";
				xml1 += "<PARAM NAME=\"@Branch\" VALUE=\"" +Branch+ "\" TYPE=\"STRING\" SIZE=\"6\" />";
				xml1 += "<PARAM NAME=\"@FAcctId\" VALUE=\"" +AcctIDFrom+ "\" TYPE=\"STRING\" SIZE=\"40\" />";
				xml1 += "<PARAM NAME=\"@TAcctId\" VALUE=\"" +AcctIDTo+ "\" TYPE=\"STRING\" SIZE=\"50\" />";
				xml1 += "<PARAM NAME=\"@FromDispSrNo\" VALUE=\"" +DisaptchSerialNoFrom+ "\" TYPE=\"INT\" SIZE=\"40\" />";
				xml1 += "<PARAM NAME=\"@ToDispSrNo\" VALUE=\"" +DisaptchSerialNoTo+ "\" TYPE=\"INT\" SIZE=\"50\" />";
				xml1 += "<PARAM NAME=\"@FromDate\" VALUE=\"" +LastModifiedFromDate+ "\" TYPE=\"DATETIMECHAR\" SIZE=\"2\" />";
				xml1 += "<PARAM NAME=\"@ToDate\" VALUE=\"" +LastModifiedToDate+ "\" TYPE=\"DATETIMECHAR\" SIZE=\"0\" />";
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
			
			
				//ended
				
				
				
				
			
				//alert(xml1);
				document.all("Rptxml").value = escape(xml1);
				//alert(document.all("Rptxml").value);
				return true;
			}	
		}
		
		
		
		</script>
	</HEAD>
	<body onload="addhandlers(document.all);body_onload()" ms_positioning="GridLayout">
		<form id="FRM_RPT_CLI_ClientRejectionMemo" method="post" runat="server">
			<table>
				<tr>
					<td><asp:label id="lblTitle" runat="server" CssClass="pagetitle" Width="192px">Account Rejection Memo</asp:label></td>
				</tr>
				<tr>
					<td><asp:label id="lblMessage" runat="server" Width="203px"></asp:label></td>
				</tr>
			</table>
			<table style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; BORDER-BOTTOM: 1px solid"
				width="70%">
				<tr>
					<td colspan="4"></td>
				</tr>
				<tr>
					<TD style="HEIGHT: 21px" colSpan="4"><INPUT id="optMemo" onclick="optMemo_onClick()" tabIndex="6" type="radio" value="MEMO"
							name="optRptType" runat="server"> &nbsp; Memo&nbsp;&nbsp; <INPUT id="optReport" onclick="optReport_onClick()" tabIndex="6" type="radio" CHECKED value="REPORT"
							name="optRptType" runat="server">&nbsp;Report</TD>
				</tr>
				<tr>
					<td>Branch</td>
					<td colSpan="3"><asp:textbox id="txtBranch" runat="server" CssClass="inputtext" Width="48px" onchange="ClearDescription('txtBranchName')"
							Height="20px" MaxLength="6"></asp:textbox>&nbsp; <INPUT class="inputbutton" id="cmdSearchBranch" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchBranch_onclick();"
							type="button" value="...">&nbsp;
						<asp:textbox id="txtBranchName" tabIndex="-1" runat="server" CssClass="inputtext" Width="263px"
							Height="20px" MaxLength="2" ReadOnly="True"></asp:textbox></td>
				</tr>
				<TR id="row">
					<TD width="15%">Acct Id</TD>
					<TD><INPUT class="inputtext" id="txtFromAcctId" style="WIDTH: 107px; HEIGHT: 20px" type="text"
							maxLength="14" onchange="CopyTo(this.value,'txtToAcctId');" size="12" name="txtFromAcctId"
							runat="server"></TD>
					<TD width="5%">To</TD>
					<TD width="20%"><INPUT class="inputtext" id="txtToAcctId" style="WIDTH: 101px; HEIGHT: 20px" type="text"
							maxLength="14" size="11" name="txtToAcctId" runat="server"></TD>
				</TR>
				<TR>
					<TD>Last Modified Date</TD>
					<TD width="20%"><INPUT class="inputtext" id="txtFromDate" style="WIDTH: 79px; HEIGHT: 20px" type="text"
							maxLength="10" size="7" value="dd/mm/yyyy" name="txtFromDate" runat="server">&nbsp;
						<DIV style="DISPLAY: inline; WIDTH: 10px; COLOR: red; HEIGHT: 15px" ms_positioning="FlowLayout">*</DIV>
					</TD>
					<TD>To</TD>
					<TD><INPUT class="inputtext" id="txtToDate" style="WIDTH: 77px; HEIGHT: 20px" type="text" maxLength="10"
							size="7" value="dd/mm/yyyy" name="txtToDate" runat="server">&nbsp;
						<DIV style="DISPLAY: inline; WIDTH: 10px; COLOR: red; HEIGHT: 15px" ms_positioning="FlowLayout">*</DIV>
					</TD>
				</TR>
				<TR>
					<TD align="right" colSpan="4"><INPUT id="hdnSessionUserId" type="hidden" size="1" name="hdnSessionUserId" runat="server">
						<INPUT id="hdnTopMargin" type="hidden" maxLength="2" size="1" value="2" name="hdnTopMargin"
							runat="server"><INPUT id="hdnLeftMargin" style="WIDTH: 21px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="2" name="hdnLeftMargin" runat="server"><INPUT id="hdnCharsPerRow" type="hidden" maxLength="2" size="1" value="80" name="hdnCharsPerRow"
							runat="server"><INPUT id="hdnLinesPerPage" type="hidden" maxLength="2" size="1" value="70" name="hdnLinesPerPage"
							runat="server"><INPUT id="hdnPrintedStny" type="hidden" maxLength="2" size="1" value="Y" name="hdnPrintedStny"
							runat="server"><INPUT id="hdnRightMargin" type="hidden" maxLength="2" size="1" value="0" name="hdnRightMargin"
							runat="server"><INPUT id="hdnBottomMargin" type="hidden" maxLength="2" size="1" value="0" name="hdnBottomMargin"
							runat="server"><INPUT id="hdnFormFeed" type="hidden" maxLength="2" size="1" value="Y" name="hdnFormFeed"
							runat="server"><INPUT id="RptXml" type="hidden" size="1" name="RptXml" runat="server"><INPUT id="hdnReportName" type="hidden" maxLength="2" size="1" name="hdnBottomMargin" runat="server">
						<INPUT id="DisplayType" type="hidden" maxLength="2" size="1" value="VIEW" name="DisplayType"
							runat="server"> <INPUT id="ExportType" type="hidden" maxLength="2" size="1" value="PDF" name="ExportType"
							runat="server"><asp:checkbox id="chkTextFile" runat="server" Width="68px" Text="Text File"></asp:checkbox>
						<INPUT class="inputbutton" id="cmdView" style="WIDTH: 90px; HEIGHT: 20px" accessKey="V"
							onclick="return cmdView_onclick();" type="submit" value="View Report" name="cmdView"
							runat="server"> <INPUT class="inputButton" id="cmdConfig" style="WIDTH: 90px; HEIGHT: 20px" accessKey="F"
							onclick="configOnclick()" type="button" value="Configure" name="cmdConfig"> <INPUT class="inputButton" id="cmdClear" style="WIDTH: 90px; HEIGHT: 20px" accessKey="C"
							onclick="cmdClear_onclick()" type="button" value="Clear" name="cmdClear"></TD>
				</TR>
			</table>
			<P>&nbsp;</P>
			<P>&nbsp;</P>
			<P>&nbsp;</P>
		</form>
	</body>
</HTML>
