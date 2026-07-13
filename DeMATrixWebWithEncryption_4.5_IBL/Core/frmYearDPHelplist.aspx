<%@ Page language="c#" Codebehind="frmYearDPHelplist.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.Core.frmYearDPHelplist" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>Financial Year & DP Id Selection</title>
		<LINK rel="stylesheet" type="text/css" href="css/eDPBOSS.css">
		<LINK rel="stylesheet" type="text/css" href="css/menu.css">
		<script>
			var retVal = new Object();
			
			
			
			function ReturnYearValues()
			{				
				retVal.sYearDescription = document.getElementById("hdnYear").value;
				retVal.sNsdlDpId = document.getElementById("hdnNsdlDp").value;
				retVal.sCdslDpId = document.getElementById("hdnCdslDp").value;
				//return(document.getElementById("ddlDbYearList").value +"@"+ document.getElementById("ddlDbNSDLDpId").value +"@"+ document.getElementById("ddlDbCDSLDpId").value );
				window.returnValue = retVal;
			}
			
			function body_onload()
			{
				var oArgrequest = window.dialogArguments;
				
				var mFinYear;
				mFinYear = document.all(oArgrequest.FinYear);
				mFinYear.bgColor="buttonface";
				mFinYear.foreColor="";
				lastRowSelected1 = mFinYear;
			
				var mNSDLDPID;
				mNSDLDPID = document.all(oArgrequest.NSDLDPID);
				mNSDLDPID.bgColor="buttonface";
				mNSDLDPID.foreColor="";
				lastRowSelected2 = mNSDLDPID;
				
				var mCDSLDPID;
				mCDSLDPID = document.all(oArgrequest.CDSLDPID);
				mCDSLDPID.bgColor="buttonface";
				mCDSLDPID.foreColor="";
				lastRowSelected3 = mCDSLDPID;
				
				document.getElementById("hdnYear").value = mFinYear.innerText;
				document.getElementById("hdnNsdlDp").value = mNSDLDPID.innerText;
				document.getElementById("hdnCdslDp").value = mCDSLDPID.innerText;
				
				
			}
		</script>
		<meta name="GENERATOR" Content="Microsoft Visual Studio .NET 7.1">
		<meta name="CODE_LANGUAGE" Content="C#">
		<meta name="vs_defaultClientScript" content="JavaScript">
		<meta name="vs_targetSchema" content="http://schemas.microsoft.com/intellisense/ie5">
	</HEAD>
	<body onload="body_onload()" onunload="ReturnYearValues();">
		<form id="Form1" method="post" runat="server">
			<table align="center">
				<tr>
					<td>
						<asp:Xml id="XmlfrmYearDPHelplist" runat="server" TransformSource="css/YearDpSelection.xslt"
							DocumentSource="Resources/XML/DatabaseList.xml"></asp:Xml>
						<INPUT id="hdnYear" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="hdnYear"
							runat="server"> <INPUT id="hdnNsdlDp" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="hdnNsdlDp"
							runat="server"> <INPUT id="hdnCdslDp" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="hdnCdslDp"
							runat="server">
					</td>
				</tr>
				<TR>
					<TD align="center">
						<asp:Button id="cmdOk" runat="server" Text="OK" Width="78px" CssClass="inputButton"></asp:Button></TD>
				</TR>
			</table>
			<br>
			<br>
		</form>
	</body>
</HTML>
