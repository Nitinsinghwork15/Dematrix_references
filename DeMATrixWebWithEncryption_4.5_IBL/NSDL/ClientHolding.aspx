<%@ Page language="c#" Codebehind="ClientHolding.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.Scripts.ClientHolding" %>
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
					e.onkeypress = new Function ("eventHandler('FILTER')");	
				}
			}
			return true;
		}
		function openHoldingDataPage()
		{ 
			window.showModalDialog("FrameHoldingDataDates.htm","","dialogWidth:325px;dialogHeight:400px"); 
			return;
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
			if(document.all("chkAllCompISIN").checked)
			{
				if (sIsin.length != 12)
				{
				alert("Enter Valid Isin");
				return false;
				}
			}
			if (sDate == "dd/mm/yyyy")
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
				//if (oArgrequest != null && typeof(oArgrequest) != "undefined" && typeof(oArgrequest) != "unknown")	
				
				
					
					document.all("txtClientId").value=oArgrequest.clientid;				
					document.all("txtIsinNo").value=oArgrequest.isin;				
					//document.all("txtDate").value=oArgrequest.date;		
					
				
				document.forms[0].submit(); 
			}
		}
		 
		</script>
	</HEAD>
	<body id="viewHolding " onload="body_onload();" MS_POSITIONING="GridLayout">
		<form id="ClientHolding" method="post" target="viewHolding" runat="server">
			<TABLE id="Table1" cellSpacing="0" cellPadding="0" width="100%" border="1">
				<TR>
					<TD width="20%" colSpan="4"><asp:label id="Label1" runat="server" CssClass="pagetitle" Height="12px" Width="396px">Client Holdings</asp:label></TD>
				</TR>
				<TR>
					<TD width="20%">Client Id</TD>
					<TD width="30%"><asp:textbox id="txtClientId" runat="server" CssClass="InputText" Height="20px" Width="90px"
							MaxLength="8"></asp:textbox></TD>
					<TD width="30%">ISIN&nbsp;No</TD>
					<TD width="20%"><asp:textbox id="txtIsinNo" runat="server" CssClass="InputText" Height="20px" Width="100px" MaxLength="12"></asp:textbox></TD>
				</TR>
				<TR>
					<TD>Date</TD>
					<TD style="WIDTH: 146px"><INPUT class="InputText" id="txtDate" style="WIDTH: 80px; HEIGHT: 20px" type="text" maxLength="10"
							value="dd/mm/yyyy" name="txtDate" runat="server"></TD>
					<TD colSpan="2"><INPUT id="chkAllCompISIN" type="checkbox" name="chkAllCompISIN" runat="server">&nbsp;All 
						ISIN in a Company</TD>
				</TR>
				<TR>
					<TD></TD>
					<TD style="WIDTH: 146px"></TD>
					<TD align="right" colSpan="2"><INPUT class="InputButton" id="CmdSearchClientHold" style="WIDTH: 80px; HEIGHT: 20px" accessKey="v"
							onclick="return(validateForm());" type="submit" value="View Holding" runat="server"></TD>
				</TR>
				<TR>
					<TD align="right" colSpan="4">&nbsp;</TD>
				</TR>
				<TR>
					<TD align="left" colSpan="4">Note :<br>
						<br>
						Holding data for in between dates will not be available.
						<br>
						The data will be available for.<br>
						a) 14 <SUP>th</SUP> day of month if it’s a working day otherwise its previous 
						working day.<br>
						b) As well for last working day of the month.<br>
						<SPAN id="SpanHoldingData" style="FONT-SIZE: 12px; CURSOR: hand; COLOR: #993333; FONT-FAMILY: Sans-Serif"
							onclick="openHoldingDataPage();" runat="server"><U>Holding Data Dates…</U></SPAN>
					</TD>
				</TR>
			</TABLE>
			<TABLE id="Table2" cellSpacing="0" cellPadding="0" width="100%" border="0">
				<TR>
					<TD><asp:button id="cmdPrev" runat="server" CssClass="InputButton" Height="20px" Width="17px" Visible="False"
							Text="<"></asp:button><asp:button id="cmdNext" runat="server" CssClass="InputButton" Width="16px" Visible="False"
							Text=">"></asp:button><INPUT id="currentpg" style="WIDTH: 67px; HEIGHT: 14px" type="hidden" size="5" name="currentpg"
							runat="server"></TD>
				</TR>
				<TR>
					<TD><asp:label id="lblMsg" runat="server" Width="406px" Font-Size="X-Small" ForeColor="Red"></asp:label></TD>
					<td><input id="hdnFirstLoad" type="hidden" size="1" value="Y" name="hdnFirstLoad" runat="server">
					</td>
				</TR>
			</TABLE>
			<asp:xml id="XmlClientHolding" runat="server" TransformSource="css/ClientHolding.xslt"></asp:xml><input id="hdnFrmSubOnload" type="hidden" value="true" name="hdnFrmSubOnload" runat="server">
		</form>
	</body>
</HTML>
