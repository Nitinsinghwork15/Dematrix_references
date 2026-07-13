<%@ Page language="c#" Codebehind="FRM_RPT_CLI_ClientRejectionMemo.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.Reports.FRM_RPT_CLI_ClientRejectionMemo" %>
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
		<SCRIPT language="Javascript" src="../../nsdl/scripts/util.js"></SCRIPT>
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
			document.all("txtBranch").value = "" ;
			document.all("txtFromAcctId").value = "" ;
			document.all("txtToAcctId").value = "" ;
			document.all("txtFromDate").value = "dd/mm/yyyy" ;
			document.all("txtToDate").value = "dd/mm/yyyy" ;
			document.all("txtDispatchSrNoFrom").value = "";
			document.all("txtDispatchSrNoTo").value = "";	
		}
		
		function optMemo_onClick()
		{
			document.all("chkTextFile").checked =true;
			document.all("chkTextFile").disabled =false;
			document.all("txtDispatchSrNoFrom").style.display="block";	
			document.all("txtDispatchSrNoTo").style.display="block";	
			document.all("lblDispFrom").style.display="block";	
			document.all("lblDispTo").style.display="block";
		}
		function optReport_onClick()
		{
			document.all("chkTextFile").checked =true;
			document.all("chkTextFile").disabled =false;
			document.all("txtDispatchSrNoFrom").style.display="none";	
			document.all("txtDispatchSrNoTo").style.display="none";	
			document.all("lblDispFrom").style.display="none";	
			document.all("lblDispTo").style.display="none";	
			document.all("txtDispatchSrNoFrom").value = "";
			document.all("txtDispatchSrNoTo").value = "";	
		}
		
		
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
			else
			{
				oArgType.ExportType=document.all("ExportType").value;
				var oReturnValue= window.showModalDialog("../../nsdl/RPT_ExportType.aspx",oArgType,"dialogWidth:400px;dialogHeight:300px");
				//SetReportConfig(oRetValue);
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
				else if (e.name == "txtDispatchSrNoFrom"
						|| e.name == "txtDispatchSrNoTo")
				{
					e.onkeypress = new Function ("eventHandler('NUMBER')");	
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
			}
		}
		
		function OpenPrintWin()
		{
			window.open("PrintFile.aspx");	
		}
		
		function submitMe()
		{
			var retVal = false;
			var sFromDate = document.all("txtFromDate").value;
			var sToDate = document.all("txtToDate").value;	
			var sFromAcctId = document.all("txtFromAcctId").value;
			var sToAcctId = document.all("txtToAcctId").value;
			if(sFromAcctId > sToAcctId)
			{
				alert("From Acct Id can not be greater than To Acct Id.");
				return false;
			}
			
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
			
			var iAcctIdFrom = document.all("txtFromAcctId").value;
			var iAcctIdTo = document.all("txtToAcctId").value;
			if (iAcctIdFrom > iAcctIdTo)
			{
				alert("Error, From Acct ID is greater than To Acct ID.");
				return false;
			}
			
			return true;
		}
		
		function cmdView_onclick()
		{
			if(submitMe()!=true)
			{
			return false;
			}
			else
			{
				Get_DP_DetailsForReport();
				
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
	<body onload="addhandlers(document.all);optMemo_onClick();" MS_POSITIONING="GridLayout">
		<form id="FRM_RPT_CLI_ClientRejectionMemo" method="post" target="framex" runat="server">
			<table>
				<TR>
					<TD><asp:label id="lblTitle" runat="server" CssClass="pagetitle" Width="192px">Client Rejection Memo</asp:label></TD>
				</TR>
				<TR>
					<TD><asp:label id="lblMessage" runat="server" Width="73px"></asp:label></TD>
				</TR>
			</table>
			<TABLE id="Table1" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; BORDER-BOTTOM: 1px solid">
				<TR>
					<TD style="WIDTH: 112px"></TD>
					<TD style="WIDTH: 59px"></TD>
					<TD style="WIDTH: 17px"></TD>
					<TD style="WIDTH: 150px"></TD>
				</TR>
				<TR>
					<TD style="WIDTH: 112px"></TD>
					<TD colSpan="3"><INPUT id="optMemo" onclick="optMemo_onClick()" tabIndex="6" type="radio" CHECKED value="MEMO"
							name="optRptType" runat="server"> &nbsp; Memo&nbsp;&nbsp; <INPUT id="optReport" onclick="optReport_onClick()" tabIndex="6" type="radio" value="REPORT"
							name="optRptType" runat="server">&nbsp;Report</TD>
				<TR>
					<TD style="WIDTH: 112px">Branch</TD>
					<TD colSpan="3"><asp:textbox id="txtBranch" tabIndex="1" runat="server" CssClass="inputtext" Width="87px" Height="20px"
							MaxLength="6"></asp:textbox>&nbsp;<INPUT class="inputbutton" id="cmdSearchBranch" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchBranch_onclick();"
							type="button" value="...">
					</TD>
				</TR>
				<TR>
					<TD style="WIDTH: 112px">Acct Id</TD>
					<TD style="WIDTH: 59px"><INPUT class="inputtext" id="txtFromAcctId" style="WIDTH: 107px; HEIGHT: 20px" type="text"
							maxLength="14" onchange="CopyTo(this.value,'txtToAcctId');" size="12" name="txtFromAcctId" runat="server"></TD>
					<TD style="WIDTH: 17px">To</TD>
					<TD><INPUT class="inputtext" id="txtToAcctId" style="WIDTH: 107px; HEIGHT: 20px" type="text"
							maxLength="14" size="11" name="txtToAcctId" runat="server">
					</TD>
				</TR>
				<TR>
					<TD style="WIDTH: 112px">Last modified Date</TD>
					<TD style="WIDTH: 59px"><INPUT class="inputtext" id="txtFromDate" style="WIDTH: 107px; HEIGHT: 23px" type="text"
							maxLength="10" size="7" value="dd/mm/yyyy" name="txtFromDate" runat="server"></TD>
					<TD style="WIDTH: 17px">To</TD>
					<TD><INPUT class="inputtext" id="txtToDate" style="WIDTH: 107px; HEIGHT: 23px" type="text"
							maxLength="10" size="7" value="dd/mm/yyyy" name="txtToDate" runat="server"></TD>
				</TR>
				<TR>
					<TD id="a" style="WIDTH: 112px"><asp:label id="lblDispFrom" runat="server" Width="112px">Dispatch Serial No</asp:label></TD>
					<TD style="WIDTH: 59px"><INPUT class="inputtext" id="txtDispatchSrNoFrom" style="WIDTH: 107px; HEIGHT: 20px" type="text"
							maxLength="14" onchange="CopyTo(this.value,'txtDispatchSrNoTo');" size="12" name="txtFromAcctId" runat="server"></TD>
					<TD style="WIDTH: 17px"><asp:label id="lblDispTo" runat="server" Width="21px">To</asp:label></TD>
					<TD><INPUT class="inputtext" id="txtDispatchSrNoTo" style="WIDTH: 107px; HEIGHT: 20px" type="text"
							maxLength="14" size="12" name="txtFromAcctId" runat="server"></TD>
				</TR>
				<TR>
					<TD align="right" colSpan="4">
						<P><asp:checkbox id="chkTextFile" runat="server" Width="68px" Checked="True" Text="Text File"></asp:checkbox><INPUT id="hdnLeftMargin" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="2" name="hdnLeftMargin" runat="server"> <INPUT id="hdnLinesPerPage" style="WIDTH: 19px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="75" name="hdnLinesPerPage" runat="server"> <INPUT id="hdnPrintedStny" style="WIDTH: 17px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="N" name="hdnPrintedStny" runat="server"> <INPUT id="hdnCharsPerRow" style="WIDTH: 21px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="90" name="hdnCharsPerRow" runat="server"> <INPUT id="hdnTopMargin" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="2" name="hdnTopMargin" runat="server"><INPUT id="hdnSessionUserId" style="WIDTH: 17px; HEIGHT: 19px" type="hidden" size="1" name="hdnSessionUserId"
								runat="server"> <INPUT id="hdnBottomMargin" style="WIDTH: 14px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnBottomMargin" runat="server"><INPUT id="RptXml" style="WIDTH: 32px; HEIGHT: 19px" type="hidden" size="1" name="RptXml"
								runat="server"> <INPUT id="hdnRightMargin" style="WIDTH: 12px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnRightMargin" runat="server"> <INPUT id="hdnFormFeed" style="WIDTH: 14px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="Y" name="hdnFormFeed" runat="server"> <INPUT id="ExportType" style="WIDTH: 25px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="PDF" name="ExportType" runat="server"><INPUT id="DisplayType" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								name="DisplayType" runat="server" value="VIEW"><INPUT id="hdnReportName" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" name="hdnBottomMargin" runat="server"> <INPUT class="inputbutton" id="cmdView" style="WIDTH: 80px; HEIGHT: 20px" onclick="return cmdView_onclick();"
								accessKey="V" type="submit" value="View Report" name="cmdView" runat="server">
							<INPUT class="inputButton" id="cmdConfig" style="WIDTH: 80px; HEIGHT: 20px" accessKey="f"
								onclick="configOnclick()" type="button" value="Configure" name="cmdConfig"> <INPUT class="inputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="C"
								onclick="cmdClear_onclick()" type="button" value="Clear" name="cmdClear"></P>
					</TD>
				</TR>
			</TABLE>
		</form>
	</body>
</HTML>
