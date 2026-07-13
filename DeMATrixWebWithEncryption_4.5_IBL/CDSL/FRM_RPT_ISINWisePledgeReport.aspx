<%@ Page language="c#" Codebehind="FRM_RPT_ISINWisePledgeReport.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.FRM_RPT_ISINWisePledgeReport" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>FRM_RPT_ISINWisePledgeReport</title>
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
			document.all("txtISIN").value = "";
			document.all("txtHoldDate").value = "dd/mm/yyyy";
			document.all("txtISIN").focus();
		}
		function addhandlers(f)
		{
			for(var i = 0; i < f.length; i++)
			{
				var e = f[i]; 
 				if (e.name == "txtHoldDate")
				{        
					e.onkeydown = new Function("date_onkeydown();");								
				}
				else if(e.name == "txtISIN")
				{
					e.onkeypress = new Function ("eventHandler('ISIN')");	
				}
				
			}  
			 return true ;
		}
	
		function cmdSearchISIN_Onclick()
		{
			var retVal; 
			retVal = window.showModalDialog("FrameISINHelpList.htm"); 
			if(retVal != null)
			{
				document.all("txtISIN").value=retVal.Isin;		
			}
			return;
		}
		function cmdView_onClick()
		{
			var sError = "";
				
			if (document.all("txtISIN").value != "")
			{
				if (document.all("txtISIN").value.length != 12)
				{
					sError = sError +"Enter valid ISIN.\n";
				}			
			}
			if (document.all("txtHoldDate").value =="dd/mm/yyyy")
			{
				sError = sError +"Enter valid Holding Date.\n";
			}
					
			if(sError != "")
			{
				alert(sError);
				return false;
			}
				
				var ExpType="";
				ExpType=document.all("ExportType").value;
				var xml1="";
				var strISIN="";			
				var strHoldDate="";
				
				
				Display=document.all("DisplayType").value;
				
				if(document.all("txtISIN").value!="")
				{
					strISIN = document.all("txtISIN").value;				
				}
				else
				{
					strISIN ="NULL";				
				}
						
				if(document.all("txtHoldDate").value =="dd/mm/yyyy")
				{
					strHoldDate="NULL";				
				}
				else
				{
					strHoldDate =document.all("txtHoldDate").value;				
				}
				
				xml1 += "<REQUEST>";
				xml1 += "<REPORT REPORTNAME=\"XYZ\" EXPORTTYPE=\"";
				if(ExpType=="EXCEL")
				{
					ExpType="EXCELRECORD";
				}
				xml1 +=ExpType;
				xml1 +="\" RPTNAME=\"RPT_ISINwisePledgeReport.rpt\">";
				xml1 += "<PARAMETERS>";
				xml1 += "<PARAM NAME=\"@ISIN\" VALUE=\"" + strISIN + "\" TYPE=\"STRING\" SIZE=\"12\" />";		 
				xml1 += "<PARAM NAME=\"@Hold_Date\" VALUE=\"" + strHoldDate + "\" TYPE=\"DATETIME\" SIZE=\"8\" />";			
				xml1 += "</PARAMETERS>";			
				xml1 += "<FORMULAFIELDS>";														
				xml1 += "</FORMULAFIELDS>";		    
				xml1 += "<DISPLAYSETTING TYPE=\""+Display+"\" />";
				xml1 += "</REPORT>";
				xml1 += "</REQUEST>";			
				document.all("Rptxml").value = escape(xml1);
				return true	;
		}	
	
		</script>
	</HEAD>
	<body language="javascript" onload="InitializeMenuArea();addhandlers(document.all)">
		<DIV style="LEFT: 50px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 5px">
			<form id="FRM_RPT_ISINWisePledgeReport" method="post" runat="server">
				<TABLE width="100%">
					<TR>
						<TD><asp:label id="lblTitle" runat="server" CssClass="pagetitle" Width="416px" BackColor="Transparent"> ISIN wise Pledge Report</asp:label></TD>
					</TR>
					<TR>
						<TD><asp:label id="lblMessage" runat="server" CssClass="LabelError" Width="131px"></asp:label></TD>
					</TR>
				</TABLE>
				<TABLE id="Table1" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; WIDTH: 300px; BORDER-BOTTOM: 1px solid; HEIGHT: 114px"
					cellSpacing="0" cellPadding="1" width="300" border="0">
					<TR>
						<TD>ISIN</TD>
						<TD><INPUT class="inputText" id="txtISIN" style="WIDTH: 100px; HEIGHT: 20px" tabIndex="1" type="text"
								maxLength="12" size="16" name="txtISIN" runat="server">&nbsp;<BUTTON class="InputButton" id="cmdSearchISIN" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchISIN_Onclick();"
								tabIndex="2" name="cmd" type="button" runat="server" value="...">...</BUTTON></TD>
					</TR>
					<TR>
						<TD>Holding&nbsp;Date</TD>
						<TD><INPUT class="inputtext" id="txtHoldDate" style="WIDTH: 80px; HEIGHT: 20px" tabIndex="3"
								type="text" maxLength="10" size="8" value="dd/mm/yyyy" name="txtHoldDate" runat="server"><FONT color="red">*</FONT></TD>
					</TR>
					<TR>
						<TD></TD>
						<TD><INPUT id="HdnDpId" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								name="HdnDpId" runat="server"><INPUT id="hdnReportName" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" name="hdnBottomMargin" runat="server"><INPUT id="RptXml" style="WIDTH: 32px; HEIGHT: 19px" type="hidden" size="1" name="RptXml"
								runat="server"><INPUT id="ExportType" style="WIDTH: 19px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="PDF" name="ExportType" runat="server"><INPUT id="DisplayType" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="Y" name="DisplayType" runat="server"></TD>
					</TR>
					<TR>
						<TD></TD>
						<TD colSpan="2"><INPUT class="InputButton" id="cmdView" style="WIDTH: 88px; HEIGHT: 20px" onclick="return cmdView_onClick();"
								tabIndex="4" type="submit" value="View Report" name="cmdView" runat="server">&nbsp;<INPUT class="InputButton" id="cmdConfig" style="WIDTH: 80px; HEIGHT: 20px" onclick="configOnclick();"
								tabIndex="5" type="button" value="Config" name="cmdConfig">&nbsp;<INPUT class="inputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="C"
								onclick="ClearFilter()" tabIndex="6" type="button" value="Clear" name="cmdClear"></TD>
					</TR>
					<TR>
						<TD align="right" colSpan="6">&nbsp;&nbsp;&nbsp;
						</TD>
					</TR>
				</TABLE>
			</form>
		</DIV>
	</body>
</HTML>
