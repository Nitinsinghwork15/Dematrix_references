<%@ Page language="c#" Codebehind="frmBenfRejectionReason.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.frmKYCRejectionReason" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>Beneficiary Rejection Reason</title>
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.CSS" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../Core/Scripts/maskcontrols.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<script>
	var retVal = new Object();
	var falg="";
	function setReturnValue()
	{
			if(falg==1)
			{
				retVal.reason = document.getElementById("txtReason").value;
			}
			else
			{
				retVal.reason = '';
			}
        window.returnValue = retVal.reason;
			window.close();
	}
	
	function checkReson()
	{
	    if(document.getElementById("txtReason").value.length==0)
		{
			alert('Please Enter Rejection Reason.');
		}
		else
		{
			falg=1;
		    setReturnValue();
		}
	}
	function onCancelClick() 
	{
	    document.getElementById("txtReason").value='';
	    retVal.reason = document.getElementById("txtReason").value;
		window.returnValue = retVal;
		window.close();
	}
	function Body_OnLoad()
	{
		document.getElementById("txtReason").focus();
	}
        </script>
	</HEAD>
	<body onload="Body_OnLoad()" onunload="setReturnValue();">
		<form id="FormatIdHelpList">
			<asp:label id="Label1" runat="server" CssClass="pagetitle">Beneficiary Rejection/Cancelation Reason</asp:label><BR>
			<br>
			<TABLE id="Table3" style="BORDER-RIGHT: #000000 1px solid; BORDER-TOP: #000000 1px solid; BORDER-LEFT: #000000 1px solid; WIDTH: 100%; BORDER-BOTTOM: #000000 1px solid; HEIGHT: 80px"
				width="432" border="1">
				<TR>
					<TD>Reason</TD>
					<TD><input type="text" id="txtReason" name="txtReason" class="InputText" MaxLength="20"></TD>
				</TR>
				<TR>
					<TD style="WIDTH: 126px" align="right"></TD>
					<TD>
						<input class="InputButton" id="cmdOk" style="WIDTH: 80px; HEIGHT: 20px" onclick="checkReson()"
							type="button" value="Ok"> <input class="InputButton" id="cmdCancel" style="WIDTH: 80px; HEIGHT: 20px" onclick="onCancelClick()"
							type="button" value="Cancel"></TD>
				</TR>
			</TABLE>
			<BR>
		</form>
	</body>
</HTML>
