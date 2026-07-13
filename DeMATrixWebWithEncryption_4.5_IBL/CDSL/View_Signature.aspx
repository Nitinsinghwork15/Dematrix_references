<%@ Page language="c#" Codebehind="View_Signature.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.View_Signature" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
  <HEAD>
		<title>View_Signature</title>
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
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
		<script>
	

	function getSignatureClientId()
	{
		//return document.all("txtClientDPID").value + document.all("txtSearchClientId").value;
		return document.all("hdnClient").value;
	}
	
	function cmdClear_onclick()
	{
		document.all("txtSearchAcctId").value  = "";
		document.all("txtSearchClientId").value =  "";		
		document.all("txtSearchFirstName").value =  "";
		document.all("hdnAccountTypeChecks").value = "" ;			
		document.getElementById("lstBeneficiaryStatus").selectedIndex = 0;
	}	

	function addhandlers(f)
	{
	var  DpId = window.parent.frames("Header").document.all('lblCDSLDpId').innerText;
	//document.all("txtDPId").value=DpId;
	document.all("txtClientDPID").value=DpId;
	
		for(var i = 0; i < f.length; i++)
		{
			var e = f[i];      
			if (e.name == "txtSearchClientId")
			{   
				e.onkeypress = new Function ("eventHandler('NUMBER')");		
			}        
			else if (e.name == "txtSearchAcctId") 
			{
				e.onkeypress = new Function ("eventHandler('NUMBER_FILTER')");	
			}       			
			else if (e.name == "txtSearchFirstName") 			
			{ 				
				e.onkeypress = new Function ("eventHandler('FILTER')");	
			}       			
			else
			{
			//	e.onkeypress = new Function ("eventHandler('STRING')");	
			} 
		}
		return true;
	}
	
	function getClientSignature(AcctId,ClientId,SignatureNo)
	{					
		if(AcctId=='' && ClientId=='')
		{		
			return ;
		}		
			
			SignatureNo = 1;					
			//document.all("frmClientSignature").src="../CDSL/signature.aspx?reqId=GET&SIGTYPE=CLIENT&TYPE=TIFF&ACCT_ID="+AcctId +"&ClientId=" + ClientId+"&IMAGE_NO= "+SignatureNo;
			//document.all("frmClientSignature").src="../CDSL/Signature.aspx?SIGTYPE=CLIENT&ACCT_ID="+AcctId +"&ClientId=" + ClientId+"&IMAGE_NO= "+SignatureNo;
			document.all("frmClientSignature").src="../CDSL/SignatureMPOA.aspx?reqId=GET&SIGTYPE=CLIENT&TYPE=TIFF&ACCT_ID="+AcctId +"&ClientId=" + ClientId+"&IMAGE_NO= "+SignatureNo;
			//document.all("frmClientSignature").src="../CDSL/ViewScannedSignature.aspx?reqId=VIEW&SIGTYPE=CLIENT&ACCT_ID="+AcctId +"&ClientId=" + ClientId;
			document.all("optSignClient").checked = "checked";
	}
	function getPOASignature(AcctId,ClientId,SignatureNo)
	{
		if(AcctId=='' && ClientId=='')
		{
			alert('Either account id or client id is missing');
			return ;
		}				
		SignatureNo = 1;	
		//document.all("frmPOASignature").src="../CDSL/SignatureMPOA.aspx?SIGTYPE=POA&ACCT_ID="+AcctId +"&ClientId=" + ClientId +"&IMAGE_NO= "+SignatureNo;
		document.all("frmPOASignature").src="../CDSL/SignatureMPOA.aspx?reqId=GET&SIGTYPE=POA&TYPE=TIFF&ACCT_ID="+AcctId +"&ClientId=" + ClientId +"&IMAGE_NO= "+SignatureNo;
	}
	
	function showSignature(sigType)
	{		
		if(sigType == "POA")
		{
			document.all("rowPOASign").style.display = "inline";
			document.all("rowClientSign").style.display = "none";				
		}
		else
		{
			document.all("rowPOASign").style.display = "none";
			document.all("rowClientSign").style.display = "inline";			
		}
	}

		</script>
</HEAD>
	<body onload="InitializeMenuArea();addhandlers(document.all)">
		<DIV style="Z-INDEX: 1; LEFT: 35px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 5px">
			<form id="View_Signature" method="post" runat="server">
				<TABLE id="MainPanel" cellSpacing="0" cellPadding="0" width="100%" border="0">
					<TR>
						<TD vAlign="top" width="45%">
							<table width="100%">
								<TR>
									<TD><asp:label id="lblTitle" runat="server" Height="20px" Font-Size="X-Small" Font-Bold="True">View Signature</asp:label></TD>
								</TR>
								<tr>
									<TD align="left" width="50%"></TD>
									<td align="left" width="50%"><INPUT id="hdnAcctId" style="WIDTH: 19px; HEIGHT: 19px" type="hidden" size="1" name="hdnAcctId"
											runat="server"><INPUT id="hdnClient" style="WIDTH: 19px; HEIGHT: 19px" type="hidden" size="1" name="hdnClient"
											runat="server"></td>
								</tr>
								<TR>
									<TD colSpan="2"><asp:label id="lblMessage" runat="server" ForeColor="Red"></asp:label></TD>
								</TR>
								<tr id="rowClientSign">
									<td align="left" colSpan="2"><iframe id="frmClientSignature" style="WIDTH: 100%; HEIGHT: 375px"></iframe>
									</td>
								</tr>
								<tr id="rowPOASign" style="DISPLAY: none" align="left">
									<td colSpan="2"><iframe id="frmPOASignature" style="WIDTH: 100%; HEIGHT: 375px"></iframe>
									</td>
								</tr>
								<tr>
									<td colSpan="2">Signature Type : <INPUT id="optSignClient" onclick="showSignature(this.value);" type="radio" value="Client"
											name="optSign">&nbsp;Client&nbsp; <INPUT id="optSignPoa" onclick="showSignature(this.value);" type="radio" value="POA" name="optSign">&nbsp;POA
									</td>
								</tr>
							</table>
						</TD>
						<TD vAlign="top" width="55%">
							<TABLE id="Table2" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; BORDER-BOTTOM: 1px solid"
								cellSpacing="1" cellPadding="1" width="100%" border="0">
								<TR>
									<TD>Account Id</TD>
									<TD><asp:textbox id="txtSearchAcctId" runat="server" Height="20px" CssClass="InputText" Width="120px"
											MaxLength="14"></asp:textbox></TD>
									<TD>Client Id</TD>
									<TD><asp:textbox id="txtDPId" runat="server" Height="20px" CssClass="InputText" Width="62px" MaxLength="8"
											ReadOnly="True" EnableViewState="False" Visible="False"></asp:textbox><INPUT class="InputText" id="txtClientDPID" style="WIDTH: 62px; HEIGHT: 20px" tabIndex="-1"
											readOnly maxLength="8" onchange="txtClientId_onChange()" size="5" name="txtClientDPID" runat="server" Height="20px" Width="137">
										<INPUT class="InputText" id="txtSearchClientId" style="WIDTH: 62px; HEIGHT: 20px" tabIndex="0"
											maxLength="8" onchange="addZerosToLeft(this);" size="5" name="txtClientDPID" runat="server"
											Height="20px" Width="137"></TD>
								</TR>
								<TR>
									<TD>First&nbsp;Name</TD>
									<TD><asp:textbox id="txtSearchFirstName" runat="server" Height="20px" CssClass="InputText" Width="120px"
											MaxLength="100"></asp:textbox></TD>
									<TD>Status</TD>
									<TD><asp:dropdownlist id=lstBeneficiaryStatus runat="server" Width="127px" DataSource="<%# oDVBenificiaryStatus %>">
										</asp:dropdownlist><INPUT id="hdnAccountTypeChecks" style="WIDTH: 23px; HEIGHT: 19px" type="hidden" size="1"
											name="hdnAccountTypeChecks" runat="server"></TD>
								</TR>
								<TR>
									<TD colSpan="4"><asp:checkboxlist id="chkLstAcctType" runat="server" Width="100%" RepeatColumns="3" RepeatDirection="Horizontal"></asp:checkboxlist></TD>
								</TR>
								<TR>
									<TD align="right" colSpan="4"><asp:button id="cmdSearchBoClient" runat="server" AccessKey="E" Height="20px" CssClass="InputButton" Width="72px"
											Text="Search"></asp:button>&nbsp; <INPUT class="inputButton" id="cmdClear" style="WIDTH: 85px; HEIGHT: 20px" accessKey="c"
											onclick="cmdClear_onclick()" type="button" value="Clear" name="cmdClear" Height="20px" CssClass="inputButton" Width="90px"
											Text="Clear"></TD>
								</TR>
							</TABLE>
							<TABLE id="tblClients" style="WIDTH: 100%" borderColor="black" cellSpacing="1" cellPadding="1"
								width="488" border="1" runat="server">
								<TR>
									<TD style="HEIGHT: 6px" vAlign="top" colSpan="4"><asp:button id="cmdFirst" runat="server" AccessKey="[" CssClass="InputButton" Text="<<"></asp:button><asp:button id="cmdPrev" runat="server" CssClass="InputButton" AccessKey="," Width="21px" Text="<"></asp:button>&nbsp;page&nbsp;
										<asp:label id="currentpg" runat="server" Width="16px">1</asp:label>&nbsp;&nbsp; 
										of&nbsp;
										<asp:label id="TotalPg" runat="server" Width="19px">1</asp:label>&nbsp;&nbsp;
										<asp:button id="cmdNext" runat="server" AccessKey="." CssClass="InputButton" Width="21px" Text=">"></asp:button><asp:button id="cmdLast" runat="server" CssClass="InputButton" AccessKey="]" Width="21px" Text=">>"></asp:button>&nbsp;&nbsp;</TD>
								</TR>
								<TR>
									<TD colSpan="4"><asp:xml id="XmlBoClientLookup" runat="server" TransformSource="css/View_signature.xslt"></asp:xml></TD>
								</TR>
							</TABLE>
						</TD>
					</TR>
				</TABLE>
			</form>
		</DIV>
	</body>
</HTML>
