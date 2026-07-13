<%@ Page language="c#" Codebehind="frmScanManageDocs.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.frmScanManageDocs" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>Manage Scanned Docs</title>
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/maskcontrols.js"></SCRIPT>
		<script>
		 var DocSrNO = "";
		 
		 function ViewDocs()
		 {		
			var retVal ; 
			var DocSrNO = document.all("hdnDocSrNo").value;
			var DPType  = document.all("lstDepository").value;
					
			var oArg = new Object();
			if(DocSrNO != "")
			{
				retVal = window.showModalDialog("../Core/frmScanViewDoc.aspx?DOC_SRNO="+ DocSrNO +"&DP_TYPE="+ DPType,oArg,"dialogWidth:800px;dialogHeight:620px");			
			}
			else
			{
				alert("Select record to view scanned document details.");
			}
			return false;
		 }
		 
		 function addhandlers(f)
		 {		
			for(var i = 0; i < f.length; i++)
			{
				var e = f[i];      		 
				if (e.name == "txtApplFormNo")
				{
					e.onkeypress = new Function ("eventHandler('STRING')") ;	
				}
				if (e.name == "txtClientIdFrom" || e.name == "txtClientIdTo" ||  
					e.name == "txtDocIdFrom" || e.name == "txtDocIdTo")
				{
					e.onkeypress = new Function ("eventHandler('NUMBER')") ;	
				}
				if ( e.name =="txtDateFrom" || e.name =="txtDateTo")
				{
					e.onkeydown = new Function("date_onkeydown();");	
				}  
			}      
			return true ;
		 }
		 
		 function Body_OnLoad()
		 {
			document.all("tblSearchDtls").style.display = "none";			
		 }			
		 function cmdClear_onclick()
		 {
			document.all("txtApplFormNo").value		= "";
			document.all("txtClientIdFrom").value	= "";
			document.all("txtClientIdTo").value		= "";
			document.all("txtDocIdFrom").value		= "";
			document.all("txtDocIdTo").value		= "";
			document.all("txtDateFrom").value		= "dd/mm/yyyy";
			document.all("txtDateTo").value			= "dd/mm/yyyy";
			document.all("lstDocumentType").value	= 0;
			document.all("lstStatus").value			= 0;
		 } 	
		 function Release_OnClick()
		 {			
			DocSrNO = document.all("hdnDocSrNo").value;			
			if(DocSrNO == "")			
			{
				alert("Select scanned document to be Release.");
				return false;
			}
			else
			{
				return true;
			}
		 }
		 function Reject_OnClick()
		 {			
			DocSrNO = document.all("hdnDocSrNo").value;			
			if(DocSrNO == "")			
			{				
				alert("Select scanned document for Rejection.");
				return false;
			}
			else
			{
				if(document.all("txtRejectionRemark").value == "")
				{
					alert("Enter Rejection remark.");
					document.all("txtRejectionRemark").focus();
					return false;
				}
				else
				{
					return true;
				}
			}
		 }
		 function lstDepository_OnChange(strMode)
		 {
			if(document.all("lstDepository").value == "NSDL")
			{
				document.all("txtDPIdFrom").style.display = "none";
				document.all("txtDPIdTo").style.display   = "none";
				document.all("txtClientIdFrom").style.width = "120px";
				document.all("txtClientIdTo").style.width   = "120px";
			}
			else
			{
				document.all("txtDPIdFrom").style.display = "inline";
				document.all("txtDPIdTo").style.display = "inline";
				
				document.all("txtClientIdFrom").style.width = "60px";
				document.all("txtClientIdTo").style.width   = "60px";
			}
			document.all("txtDPIdFrom").disabled = true;
			document.all("txtDPIdTo").disabled = true;
			if(strMode == "")
			{
				document.all("txtClientIdFrom").value = "";
				document.all("txtClientIdTo").value   = "";
			}
		 }
		 
		 function cmdSearch_onclick()
		 {
			var ClientIdFrom = document.all("txtClientIdFrom").value;			
			var ClientIdTo   = document.all("txtClientIdTo").value;			
			var DPID		 = document.all("txtDPIdFrom").value;
			
			if(ClientIdFrom != "")
			{
				if(ClientIdFrom.length != 8)
				{
					alert("Enter Valid Client Id From");
					return false;
				}
			}
			if(ClientIdTo != "")
			{
				if(ClientIdTo.length != 8)
				{
					alert("Enter Valid Client Id To");
					return false;
				}
			}								
			
			if(ClientIdFrom != "")
			{
				if(ClientIdTo != "")
				{		
					if(document.all("lstDepository").value == "NSDL")
					{				
						if(parseInt(ClientIdFrom) > parseInt(ClientIdTo))
						{
							alert("Enter Valid Client Id Range");
							return false;
						}
					}
					else
					{
						ClientIdFrom = document.all("txtDPIdFrom").value + ClientIdFrom;
						ClientIdTo   = document.all("txtDPIdTo").value + ClientIdTo;
						if(parseFloat(ClientIdFrom) > parseFloat(ClientIdTo))
						{
							alert("Enter Valid Client Id Range");
							return false;
						}
					}
				}
			}
			
		 }
		 		          
		</script>
	</HEAD>
	<body onload="InitializeMenuArea(); addhandlers(document.all);lstDepository_OnChange('BODY');">
		<DIV style="Z-INDEX: 1; LEFT: 48px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 5px">
			<form id="View_frmScanManageDocs" method="post" runat="server">
				<TABLE id="MainPanel" cellSpacing="0" cellPadding="0" width="100%" border="0">
					<TR>
						<TD colSpan="2"><asp:label id="lblTitle" runat="server" Height="20px" Width="328px" CssClass="pagetitle" Font-Size="X-Small"
								Font-Bold="True">Manage Scanned Documents</asp:label></TD>
					</TR>
					<TR>
						<TD colSpan="2"><asp:label id="lblMessage" runat="server" ForeColor="Red" WIDTH="526px"></asp:label></TD>
					</TR>
				</TABLE>
				<TABLE style="BORDER-RIGHT: white 1px solid; BORDER-TOP: white 1px solid; BORDER-LEFT: white 1px solid; BORDER-BOTTOM: white 1px solid"
					width="85%">
					<tr>
						<td width="14%">Document Type</td>
						<td width="30%"><asp:dropdownlist id=lstDocumentType runat="server" Height="20px" Width="222px" DataValueField="TYPE_CODE" DataTextField="DESCRIPTION" DataSource="<%# oDVDocType %>">
							</asp:dropdownlist></td>
						<td width="18%">Appl. Form No</td>
						<td><INPUT class="inputtext" id="txtApplFormNo" style="WIDTH: 120px; HEIGHT: 20px" type="text"
								maxLength="20" size="14" name="txtApplFormNo" runat="server"></td>
						<TD><INPUT id="hdnDocSrNo" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="hdnDocSrNo"
								runat="server"><INPUT id="hdnScannedBy" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="hdnScannedBy"
								runat="server"><INPUT id="hdnAuthorisedBy" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="hdnAuthorisedBy"
								runat="server"><INPUT id="hdnUserId" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="hdnUserId"
								runat="server"></TD>
					</tr>
					<TR>
						<TD width="14%">DP Type</TD>
						<TD><SELECT id="lstDepository" style="WIDTH: 102px" tabIndex="0" onchange="lstDepository_OnChange('');"
								name="lstDepository" runat="server">
								<OPTION value="NSDL" selected>NSDL</OPTION>
								<OPTION value="CDSL">CDSL</OPTION>
							</SELECT></TD>
						<TD></TD>
						<TD></TD>
						<TD></TD>
					</TR>
					<tr>
						<td width="14%">Doc Id</td>
						<td><INPUT class="inputtext" id="txtDocIdFrom" style="WIDTH: 100px; HEIGHT: 20px" type="text"
								maxLength="5" size="13" name="txtDocIdFrom" runat="server">&nbsp;To <INPUT class="inputtext" id="txtDocIdTo" style="WIDTH: 100px; HEIGHT: 20px" type="text"
								maxLength="5" size="13" name="txtDocIdTo" runat="server"></td>
						<td>Received&nbsp;Id From</td>
						<td><INPUT class="inputtext" id="txtDPIdFrom" style="WIDTH: 60px; HEIGHT: 20px" readOnly type="text"
								maxLength="8" size="13" name="txtDPIdFrom" runat="server"><INPUT class="inputtext" id="txtClientIdFrom" style="WIDTH: 60px; HEIGHT: 20px" type="text"
								maxLength="8" size="13" name="txtClientIdFrom" runat="server">&nbsp;&nbsp;&nbsp;&nbsp; 
							To</td>
						<TD><INPUT class="inputtext" id="txtDPIdTo" style="WIDTH: 60px; HEIGHT: 20px" readOnly type="text"
								maxLength="8" size="13" name="txtDPIdTo" runat="server"><INPUT class="inputtext" id="txtClientIdTo" style="WIDTH: 60px; HEIGHT: 20px" type="text"
								maxLength="8" size="13" name="txtClientIdTo" runat="server"></TD>
					</tr>
					<tr>
						<td width="14%">Date</td>
						<td><INPUT class="inputtext" id="txtDateFrom" style="WIDTH: 100px; HEIGHT: 20px" type="text"
								maxLength="10" size="13" value="dd/mm/yyyy" name="txtDateFrom" runat="server">&nbsp;To
							<INPUT class="inputtext" id="txtDateTo" style="WIDTH: 100px; HEIGHT: 20px" type="text"
								maxLength="10" size="13" value="dd/mm/yyyy" name="txtDateTo" runat="server"></td>
						<td>Status</td>
						<td><SELECT id="lstStatus" style="WIDTH: 122px" tabIndex="0" name="lstStatus" runat="server">
								<OPTION value="0" selected>ALL</OPTION>
								<OPTION value="1001">Captured</OPTION>
								<OPTION value="1002">Released</OPTION>
								<OPTION value="1003">Rejected</OPTION>
							</SELECT></td>
						<TD></TD>
					</tr>					
					<tr>
						<TD align="right" colSpan="5"><INPUT class="InputButton" id="cmdSearch" style="WIDTH: 85px; HEIGHT: 20px" accessKey="e"
								onclick="return cmdSearch_onclick();" type="submit" value="Search" name="cmdSearch" runat="server">&nbsp;<INPUT class="inputButton" id="cmdClear" style="WIDTH: 85px; HEIGHT: 20px" accessKey="c"
								onclick="cmdClear_onclick()" type="button" value="Clear" name="cmdClear" Height="20px" Width="90px">
						</TD>
					</tr>
				</TABLE>
				<TABLE id="tblSearchDtls" style="WIDTH: 90%" borderColor="gray" cellSpacing="0" cellPadding="0"
					border="1" runat="server">
					<TR>
						<TD style="HEIGHT: 23px"><asp:button id="cmdFirst" runat="server" Height="20px" Width="20px" CssClass="InputButton" Text="<<"
								Visible="False"></asp:button>&nbsp;<asp:button id="cmdPrev" runat="server" Height="20px" Width="20px" CssClass="inputButton" Text="<"
								Visible="False"></asp:button>&nbsp;Page
							<asp:label id="currentpg" runat="server" Width="16px">0</asp:label>Of&nbsp;&nbsp;<asp:label id="TotalPg" runat="server" Width="19px">0</asp:label>&nbsp;<asp:button id="cmdNext" runat="server" Height="20px" Width="20px" CssClass="inputButton" Text=">"
								Visible="False"></asp:button>&nbsp;<asp:button id="cmdLast" runat="server" Height="20px" Width="20px" CssClass="InputButton" Text=">>"
								Visible="False"></asp:button>&nbsp;<asp:label id="lblTotRecs" runat="server" Width="360px"></asp:label></TD>
					</TR>
					<TR>
						<TD align="right">&nbsp;<INPUT class="InputButton" id="cmdView" style="WIDTH: 85px; HEIGHT: 20px" accessKey="V"
								onclick="ViewDocs();" type="button" value="View" name="cmdView" runat="server">
							<INPUT class="InputButton" id="cmdAuthorise" style="WIDTH: 85px; HEIGHT: 20px" accessKey="l"
								onclick="return Release_OnClick();" type="submit" value="Release" name="cmdAuthorise"
								runat="server"> <INPUT class="InputButton" id="cmdReject" style="WIDTH: 85px; HEIGHT: 20px" accessKey="j"
								onclick="return Reject_OnClick();" type="submit" value="Reject" name="cmdReject" runat="server">
						</TD>
					</TR>
					<TR>
						<TD>
							<P><asp:xml id="XmlScannedDocs" runat="server" TransformSource="css/ScannedDocsDetails.xslt"></asp:xml></P>
						</TD>
					</TR>
					<TR>
						<TD align="left">Rejection Remark : &nbsp;<INPUT class="inputtext" id="txtRejectionRemark" style="WIDTH: 716px; HEIGHT: 20px" type="text"
								maxLength="255" size="108" name="txtRejectionRemark" runat="server"></TD>
					</TR>
				</TABLE>
			</form>
		</DIV>
	</body>
</HTML>
