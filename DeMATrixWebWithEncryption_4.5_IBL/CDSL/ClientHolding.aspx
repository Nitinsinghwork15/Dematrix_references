<%@ Page language="c#" Codebehind="ClientHolding.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.ClientHolding" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>ClientHolding</title>
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<script>
		function addhandlers(f)
		{
			for(var i = 0; i < f.length; i++)
			{
				var e = f[i];      
				if (e.name == "txtClientId")
				{   
					e.onkeypress = new Function ("eventHandler('NUMBER')");		
				}        
				else if (e.name == "txtDate")
				{   
					e.onkeydown = new Function("date_onkeydown();");
				} 
				else if (e.name == "txtIsinNo") 
				{
					e.onkeypress = new Function ("eventHandler('ISIN')");	
				}
			}
			return true;
		}
		function validateForm()
		{
			
			var sClient = document.all("txtClientId").value;	
			var sIsin = document.all("txtIsinNo").value;				
			var sDate = document.all("txtDate").value;												
			if (sClient.length == 0)
			{
				alert("Enter Client ID");
				return false;
			}
			
			
			if (sDate.length == 0)
			{
				alert("Enter Date");
				return false;
			}
			else if(!isDate(sDate,"dd/MM/yyyy"))
			{
			 alert("Invalid Holding Date");
			 return false;
			}
			return true;
		}
		function body_onload()
		{	
			addhandlers(document.all)
			if(document.all("hdnFrmSubOnload").value == "true")
			{
				var oArgrequest = window.dialogArguments;	
				if (oArgrequest != null && typeof(oArgrequest) != "undefined" && typeof(oArgrequest) != "unknown")
				{
					document.all("txtClientDPId").value=oArgrequest.clientid.substring(0,8);				
					document.all("txtClientId").value=oArgrequest.clientid.substring(8,16);				
					if(oArgrequest.isin != null)
						document.all("txtIsinNo").value=oArgrequest.isin;
					else
						document.all("txtIsinNo").value='';
					document.all("txtDate").value=oArgrequest.date;												
				}
				document.forms[0].submit(); 
			}
		}
		</script>
	</HEAD>
	<body id="viewHolding " onload="body_onload();" MS_POSITIONING="GridLayout">
		<form id="ClientHolding" method="post" target="viewHolding" runat="server">
			<TABLE id="Table1" cellSpacing="0" cellPadding="0" width="100%" border="1">
				<TR>
					<TD width="20%">Client Id</TD>
					<TD width="30%"><INPUT class="InputText" id="txtClientDPId" style="WIDTH: 75px; HEIGHT: 20px" readOnly type="text" maxLength="8" name="txtClientDPId" runat="server">&nbsp;
						<INPUT class="InputText" id="txtClientId" style="WIDTH: 75px; HEIGHT: 20px" type="text" maxLength="8" name="txtClientId" runat="server"></TD>
					<TD width="30%">ISIN&nbsp;No</TD>
					<TD width="20%"><INPUT class="InputText" id="txtIsinNo" style="WIDTH: 101px; HEIGHT: 20px" type="text" maxLength="12" size="11" name="txtIsinNo" runat="server"></TD>
				</TR>
				<TR>
					<TD>Date</TD>
					<TD style="WIDTH: 146px"><INPUT class="InputText" id="txtDate" style="WIDTH: 80px; HEIGHT: 20px" type="text" maxLength="10" value="dd/mm/yyyy" name="txtDate" runat="server"></TD>
					<TD colSpan="2"><INPUT id="chkAllCompISIN" type="checkbox" name="chkAllCompISIN" runat="server">&nbsp;All 
						ISIN in a Company</TD>
				</TR>
				<TR>
					<TD></TD>
					<TD style="WIDTH: 146px"></TD>
					<TD colSpan="2" align="right"><INPUT class="InputButton" id="CmdSearchClientHold" onclick="return(validateForm());" type="submit" value="View Holding" name="CmdSearchClientHold" runat="server"></TD>
				</TR>
			</TABLE>
			<TABLE id="Table2" cellSpacing="0" cellPadding="0" width="100%" border="0">
				<TR>
					<TD><asp:button id="cmdPrev" runat="server" Text="<" Visible="False" CssClass="InputButton"></asp:button><asp:button id="cmdNext" runat="server" Text=">" Visible="False" CssClass="InputButton"></asp:button><INPUT id="currentpg" style="WIDTH: 67px; HEIGHT: 14px" type="hidden" size="5" name="currentpg" runat="server"></TD>
				</TR>
				<TR>
					<TD></TD>
				</TR>
			</TABLE>
			<asp:xml id="XmlClientHolding" runat="server" TransformSource="css/ClientHolding.xslt"></asp:xml><input id="hdnFrmSubOnload" type="hidden" value="true" name="hdnFrmSubOnload" runat="server">
		</form>
	</body>
</HTML>
