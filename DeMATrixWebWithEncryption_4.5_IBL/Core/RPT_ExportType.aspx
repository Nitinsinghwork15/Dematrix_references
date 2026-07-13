<%@ Page language="c#" Codebehind="RPT_ExportType.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.Core.RPT_ExportType" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>Export Type Configuration</title>
		<meta content="Microsoft Visual Studio .NET 7.1" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<script language="javascript">
		function cmdProceed_Onclick()
		{
		
			var oReturnValue = new Object();
			
			var ReturnValue= new Object();		
			if (document.all("optPDF").checked)			
			oReturnValue.ExportType = "PDF"
			else if(document.all("OptExcel").checked)			
			oReturnValue.ExportType = "EXCEL"
			else if(document.all("optRTF").checked)			
			oReturnValue.ExportType = "RTF"
			else if(document.all("optmsword").checked)			
			oReturnValue.ExportType = "Word"
			else if(document.all("optcsv").checked)			
			oReturnValue.ExportType = "CSV"
			else if(document.all("opthtml").checked)			
			oReturnValue.ExportType = "HTML"
			
			if(document.all("OptDownLoad").checked)	
			{
			 	ReturnValue.ExportType=oReturnValue.ExportType ;//+ "DOWNLOAD"
			 	ReturnValue.Download="DOWNLOAD" ;
			}
			else if(document.all("OptView").checked)
			{
			    ReturnValue.ExportType=oReturnValue.ExportType ;//+ "VIEW" 	
				ReturnValue.Download="VIEW" ;
			}
			else if(document.all("optEmail").checked)
			{
			    ReturnValue.ExportType=oReturnValue.ExportType ;//+ "EMAIL" 	
				ReturnValue.Download="EMAIL" ;
			}
			
			//alert(document.all("OptDownLoad").checked);
			window.returnValue = ReturnValue ;
			window.close(); 		
		}
		function Window_Close()
		{
			
			cmdProceed_Onclick();
		}
		function Body_Onload()
		{
			var oArgrequest = window.dialogArguments;
			try
			{
				
				if(oArgrequest.ShowEmailOption != null)
				{
					
					if(oArgrequest.ShowEmailOption == "Y")
					{
						document.all("optEmail").style.display = "inline" ;
						document.all("spnEmail").style.display = "inline" ;
						
					}
					else
					{
						document.all("optEmail").style.display = "none" ;
						document.all("spnEmail").style.display = "none" ;
						
					}
				
				}
				else
				{
					document.all("optEmail").style.display = "none" ;
					document.all("spnEmail").style.display = "none" ;
				}
			}
			catch(ex)
			{
				
				document.all("optEmail").style.display = "none" ;
				document.all("spnEmail").style.display = "none" ;
				
			}
			
			
		}
		</script>
	</HEAD>
	<body onload="Body_Onload()" onunload="Window_Close()">
		<DIV style="LEFT: 50px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 5px">
			<form id="RPT_ExportType" method="post" runat="server">
				<table>
					<TR>
						<TD style="HEIGHT: 17px"><asp:label id="lblTitle" runat="server" BackColor="Transparent" Width="264px" CssClass="pagetitle"> Export Type</asp:label></TD>
					</TR>
					<TR>
						<TD style="HEIGHT: 19px"><asp:label id="lblMessage" runat="server" Width="131px" CssClass="LabelError"></asp:label></TD>
					</TR>
					<TR>
						<TD style="HEIGHT: 24px"><input type="radio" tabindex="5" runat="server" id="OptView" name="OptDisplay" checked
								value="view">&nbsp; View &nbsp;<input type="radio" tabindex="5" id="OptDownLoad" name="OptDisplay" runat="server" value="download">&nbsp;DownLoad
							<INPUT id="optEmail" tabIndex="5" type="radio" value="download" name="OptDisplay" runat="server">&nbsp;<span id="spnEmail">Email</span>
						</TD>
					</TR>
					<TR>
						<TD style="HEIGHT: 23px" colSpan="3">
							<INPUT id="optPDF" tabIndex="6" type="radio" CHECKED value="PDF" name="optExportType" runat="server">
							&nbsp;PDF&nbsp;&nbsp; <INPUT id="OptExcel" tabIndex="6" type="radio" value="Excel" name="optExportType" runat="server">&nbsp;Excel
							<INPUT id="optRTF" tabIndex="6" type="radio" value="Word" name="optExportType" runat="server">&nbsp;RTF
							<INPUT id="ExportType" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								name="ExportType" runat="server">
						</TD>
					</TR>
					<TR>
						<TD style="HEIGHT: 11px" colSpan="3"><INPUT id="optmsword" tabIndex="6" type="radio" value="Radio1" name="optExportType" runat="server">
							&nbsp;Word <INPUT id="optcsv" tabIndex="6" type="radio" value="CSV" name="optExportType" runat="server"
								disabled>&nbsp;CSV &nbsp; <INPUT id="opthtml" tabIndex="6" type="radio" value="HTML" name="optExportType" runat="server">&nbsp;HTML
						</TD>
					</TR>
					<TR>
						<TD style="HEIGHT: 22px" align="right" colSpan="2"><INPUT class="inputButton" id="cmdProceed" style="WIDTH: 80px; HEIGHT: 20px" accessKey="C"
								onclick="cmdProceed_Onclick()" type="button" value="Set" name="cmdProceed">
						</TD>
					</TR>
				</table>
			</form>
		</DIV>
		<asp:Table id="Table1" runat="server" Width="320px" Height="96px" BorderWidth="1px" BorderStyle="Solid"></asp:Table>
	</body>
</HTML>
