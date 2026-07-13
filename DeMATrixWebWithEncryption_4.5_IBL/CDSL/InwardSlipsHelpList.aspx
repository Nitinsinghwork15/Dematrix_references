<%@ Page language="c#" Codebehind="InwardSlipsHelpList.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.InwardSlipsHelpList" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>InwardSlipsHelpList</title>
		<meta name="GENERATOR" Content="Microsoft Visual Studio 7.0">
		<meta name="CODE_LANGUAGE" Content="C#">
		<meta name="vs_defaultClientScript" content="JavaScript">
		<meta name="vs_targetSchema" content="http://schemas.microsoft.com/intellisense/ie5">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/tabsheet.js"></SCRIPT>
		<script language="javascript">
		function addhandlers(f)
		{
			
			for(var i = 0; i < f.length; i++)
			{
				var e = f[i];      
				 if (e.name == "txtClientId" || e.name == "txtSlipNo")
				{        
					e.onkeypress = new Function ("eventHandler('NUMBER_FILTER')") ;	
				}       
				  else if (e.name == "txtSlipSeries" )
				{        
					e.onkeypress = new Function ("eventHandler('FILTER')") ;	
				}
				else if (e.name == "txtFromDate"
						|| e.name == "txtToDate") 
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
		function body_onload()
		{
		
			
			addhandlers(document.all);
			//var businessdate = window.parent.frames("Header").document.all('lblCDSLBusinessDate').innerText;
			//document.all("txtReceivedOn").value =  businessdate  + ' ' + document.all("txtReceivedOn").value;

			var oArgrequest = window.dialogArguments;	
			if (oArgrequest != null && typeof(oArgrequest) != "undefined" && typeof(oArgrequest) != "unknown")	
			{			
				var InstType=oArgrequest.InstType;
				
				for(i=0 ;i<document.all("ddlInstType").length;i++)
				{
					if(InstType == document.all("ddlInstType").item(i).value)
					{
					document.all("ddlInstType").selectedIndex = i;
					document.all("ddlInstType").disabled= "disabled";
					}
				}
				document.all("hdnInstType").value = InstType;
				
			}
			else
			{
			document.all("hdnInstType").value = "false";
			}
			
		}
		
	
		function cmdSearch_onClick()
		{
		var retVal = false;
				
				var sFromDate = document.all("txtFromDate").value;
				var sToDate = document.all("txtToDate").value;
				
				if((sFromDate == "dd/mm/yyyy") && (sToDate == "dd/mm/yyyy"))
				{
				return true;
				}
				retVal = isDate(sFromDate,"dd-MM-yyyy") 
					&& isDate(sToDate,"dd-MM-yyyy");
				if(!retVal) 
				{
					alert("Enter valid date range")
				}
				if(retVal) 
				{
				var retValCompare = compareDates(sFromDate,sToDate);
					if(!retValCompare)
					{
					alert("Error, From Date is greater than To Date.");
					return(retValCompare);
					}
				}
				
				return(retVal);
				
		}
		</script>
	</HEAD>
	<body onload="body_onload();">
		<form id="InwardSlipsHelpList" method="post" runat="server">
			<TABLE id="Table1" cellSpacing="1" cellPadding="1" width="100%" border="1" style="BORDER-RIGHT: #000000 1px solid; BORDER-TOP: #000000 1px solid; BORDER-LEFT: #000000 1px solid; BORDER-BOTTOM: #000000 1px solid">
				<TR>
					<TD colSpan="4">
						<asp:Label id="lblTitle" runat="server" Width="302px" CssClass="pageTitle">Inward Slips</asp:Label></TD>
				</TR>
				<TR>
					<TD width="10%">Slip No</TD>
					<TD colspan="2">
						<INPUT class="InputText" id="txtSlipSeries" style="WIDTH: 61px; HEIGHT: 20px" tabIndex="1"
							type="text" maxLength="8" size="4" name="txtSlipNo" runat="server"> <INPUT type="text" class="inputText" id="txtSlipNo" style="WIDTH: 110px; HEIGHT: 20px"
							runat="server" NAME="txtSlipNo" maxLength="16" size="13" tabIndex="2"></TD>
					<TD width="30%">&nbsp; <INPUT id="hdnInstType" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="hdnInstType"
							runat="server"></TD>
				</TR>
				<TR>
					<TD>Client Id.</TD>
					<TD>
						<INPUT class="inputText" id="txtDPId" style="WIDTH: 62px; HEIGHT: 22px" type="text" size="5"
							runat="server" NAME="txtDPId" disabled readOnly maxLength="8"> <INPUT class="inputText" id="txtClientId" style="WIDTH: 68px; HEIGHT: 22px" type="text"
							maxLength="8" size="6" name="txtClientId" runat="server" tabIndex="3"></TD>
					<TD>Instruction</TD>
					<TD><SELECT id="ddlInstType" style="WIDTH: 191px" runat="server" NAME="ddlInstType" tabIndex="4">
							<OPTION selected></OPTION>
						</SELECT></TD>
				</TR>
				<TR>
					<TD>From Date</TD>
					<TD>
						<INPUT class="inputText" id="txtFromDate" style="WIDTH: 85px; HEIGHT: 22px" type="text"
							size="12" name="Text1" runat="server" value="dd/mm/yyyy" maxLength="10" tabIndex="5"></TD>
					<TD>To Date</TD>
					<TD>
						<INPUT class="inputText" id="txtToDate" style="WIDTH: 85px; HEIGHT: 22px" type="text" size="12"
							name="Text2" runat="server" value="dd/mm/yyyy" maxLength="10" tabIndex="6"></TD>
				</TR>
				<TR>
					<TD align="right" colSpan="4">
						<INPUT id="chkavailable" type="checkbox" name="chkavailable" runat="server" CHECKED tabIndex="7">&nbsp;View 
						Available Slips Only &nbsp; <INPUT class="inputbutton" id="cmdSearch" style="WIDTH: 80px; HEIGHT: 20px" type="submit"
							value="Search" name="cmdSearch" runat="server" onclick="return cmdSearch_onClick();" accessKey="e" tabIndex="8"></TD>
				</TR>
			</TABLE>
			<TABLE id="Table2" cellSpacing="1" cellPadding="1" width="100%" border="1">
				<TR>
					<TD>
						<asp:button id="cmdFirst" accessKey="{" designtimesp="17351" runat="server" CssClass="InputButton"
							Width="20px" Text="<<" Height="20px"></asp:button>
						<asp:button id="CmdPrev" runat="server" CssClass="Inputbutton" Text="<" Width="20px" Height="20px"
							CausesValidation="False" accessKey="<"></asp:button>&nbsp;Page
						<asp:label id="currentpg" runat="server" Width="21px">1</asp:label>&nbsp;of
						<asp:label id="TotalPg" runat="server" Width="23px">1</asp:label>&nbsp;
						<asp:button id="cmdNext" runat="server" CssClass="Inputbutton" Text=">" Width="20px" Height="20px"
							CausesValidation="False" accessKey=">"></asp:button>
						<asp:button id="cmdLast" accessKey="}" designtimesp="17356" runat="server" CssClass="InputButton"
							Width="20px" Text=">>" Height="20px"></asp:button></TD>
				</TR>
				<TR>
					<TD>
						<asp:Xml id="XmlInwardSlipDetails" runat="server" TransformSource="css/InwardSlipHelpList.xslt"></asp:Xml></TD>
				</TR>
			</TABLE>
		</form>
	</body>
</HTML>
