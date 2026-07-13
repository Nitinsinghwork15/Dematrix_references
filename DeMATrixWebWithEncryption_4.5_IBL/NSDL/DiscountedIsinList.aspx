<%@ Page language="c#" Codebehind="DiscountedIsinList.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.DiscountedIsinList" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>FormatIdHelpList</title>
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<script>
	function body_onload()
	{
			var oArgrequest = window.dialogArguments;		
			if (oArgrequest != null && typeof(oArgrequest) != "undefined" && typeof(oArgrequest) != "unknown")	
			{
				if(document.all("txtIsinList").value == '' )
				{
					document.all("txtIsinList").value = oArgrequest.IsinList;
					
					document.all("txtBillSchemeCode").value = oArgrequest.SchemeCode;
					document.all("txtEventCode").value = oArgrequest.EvtCode;
					document.all("txtEvtDescr").value = oArgrequest.Descr;
				}
				if(document.all("txtIsinList").value == "null" )
				{
				document.all("txtIsinList").value = "";
				}
			}
			if(document.all("hdnFormReload").value == "TRUE")
			{
				document.forms[0].submit(); 				
			} 
	}
	
	function Save_ISIN_Details1() {
	
	
	var retVal;
	var oArg = new Object();
	var cISIn = document.all("txtIsinList").value;
	var cBillSchemeCode =document.all("txtBillSchemeCode").value;
	var cEvtCode = document.all("txtEventCode").value;
	var objHTTP = new ActiveXObject("Microsoft.XMLHTTP");
	
	var sURL = "DiscountedIsinList.aspx?MODE=Save&vISIN="+cISIn+"&vBillSchemeCode="+cBillSchemeCode+"&vEvtCode="+cEvtCode;  
	objHTTP.Open('POST',sURL,false);
	objHTTP.Send();
	var szReply = objHTTP.ResponseText;
	
	if (objHTTP.status != 200)
			{
				//failure
				szReply = "";
				alert("Error in Processing Request. Status Code " + objHTTP.status);
				return null;
			}
			var objXmlDom = new ActiveXObject("Microsoft.XMLDOM");
			if (!objXmlDom.loadXML(szReply))
			{
				var sErr = "Response String is not valid" ;
				alert(sErr);		
				return null;
			}

			var nodeResType = objXmlDom.getElementsByTagName("RES/RESULT");
			alert(nodeResType.item(0).text);
				
	}
	
		</script>
	</HEAD>
	<body onload="body_onload();">
		<form id="FormatIdHelpList" method="post" runat="server">
			<TABLE id="Table1" cellSpacing="0" cellPadding="0" width="100%" border="1">
				<TR>
					<TD colSpan="4"><asp:label id="Label1" runat="server" CssClass="pageTitle" Width="354px">Discounted Isin Help List</asp:label></TD>
				</TR>
				<TR>
					<TD>Scheme Code&nbsp;
					</TD>
					<TD colSpan="3">
						<P>
							<asp:textbox id="txtBillSchemeCode" runat="server" Width="40px" CssClass="InputText" Height="20px"
								ReadOnly="True"></asp:textbox>&nbsp;&nbsp;</P>
					</TD>
				</TR>
				<TR>
					<TD>Event Description</TD>
					<TD colSpan="3">
						<asp:textbox id="txtEventCode" runat="server" Width="40px" CssClass="InputText" Height="20px"
							ReadOnly="True"></asp:textbox>
						<asp:textbox id="txtEvtDescr" runat="server" Width="314px" CssClass="InputText" Height="20px"
							ReadOnly="True"></asp:textbox></TD>
				</TR>
				<TR>
					<TD>ISIN No.</TD>
					<TD><asp:textbox id="txtSearchIsinNo" runat="server" CssClass="InputText" Width="138px" Height="20px"></asp:textbox></TD>
					<TD>ISIN Short Name</TD>
					<TD><asp:textbox id="txtSearchIsinShortName" runat="server" CssClass="InputText" Width="147px" Height="20px"></asp:textbox></TD>
				</TR>
				<TR>
					<TD>Company Code</TD>
					<TD><asp:textbox id="txtSearchCompanyCode" runat="server" CssClass="InputText" Width="141px" Height="20px"></asp:textbox></TD>
					<TD>Company Name</TD>
					<TD><asp:textbox id="txtSearchCompanyName" runat="server" CssClass="InputText" Width="151px" Height="20px"></asp:textbox></TD>
				</TR>
				<TR>
					<TD align="right" colSpan="4">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
						<INPUT id="txtIsinList" style="DISPLAY: none; WIDTH: 104px; HEIGHT: 19px" type="text" size="12"
							runat="server">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
						<asp:checkbox id="chkViewSelections" runat="server" Text="View Selections"></asp:checkbox>&nbsp;&nbsp;
						<asp:button id="CmdSeachISIN" runat="server" CssClass="InputButton" Width="96px" Height="21px"
							Text="Search" Font-Size="X-Small"></asp:button></TD>
				</TR>
				<TR>
					<TD colSpan="4"></TD>
				</TR>
			</TABLE>
			<TABLE id="Table2" cellSpacing="0" cellPadding="0" width="100%" border="0">
				<TR>
					<TD><asp:button id="cmdPrev" runat="server" CssClass="InputButton" Visible="False" Text="<"></asp:button><asp:button id="cmdNext" runat="server" CssClass="InputButton" Visible="False" Text=">"></asp:button><INPUT id="currentpg" style="WIDTH: 67px; HEIGHT: 14px" type="hidden" size="5" runat="server"><INPUT id="hdnFormReload" style="WIDTH: 24px; HEIGHT: 14px" type="hidden" size="1" name="hdnFormReload"
							runat="server" value="TRUE">&nbsp;&nbsp;&nbsp;
					</TD>
				</TR>
				<TR>
					<TD><asp:xml id="XmlISINLookup" runat="server" TransformSource="css/DiscountedIsinList.xslt"></asp:xml></TD>
				</TR>
			</TABLE>
		</form>
	</body>
</HTML>
