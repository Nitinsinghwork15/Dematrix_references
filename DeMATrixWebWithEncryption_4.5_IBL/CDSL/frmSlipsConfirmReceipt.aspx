<%@ Page language="c#" Codebehind="frmSlipsConfirmReceipt.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.frmSlipsConfirmReceipt" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>InwardSlips</title>
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/tabsheet.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<script>
		// Add Zeros to left
		function addZerosToLeft(ctrl)
		{
			if(ctrl.value.length==0)
			return;
			var ctrlValue = ctrl.value;
			var Zeros= '';
			for(var i=0;i < ctrl.maxLength - ctrlValue.length;i++)
			{
			Zeros=Zeros+'0';
			}
			ctrl.value= Zeros + ctrl.value;
		}
		// Client ID Helplist call.
		function cmdSearchClientID_Onclick()
		{
			var retVal; 
			var oArg = new Object();
			retVal = window.showModalDialog("FrameBOClientHelpList.htm",oArg); 
			if (retVal != null)
			{
				document.all("txtFromClientId").value=retVal.ClientId.substring(8,16);			
			}
			return;
		}
		// Client ID Helplist call.
		function cmdSearchClientIDTo_Onclick()
		{
			var retVal; 
			var oArg = new Object();
			retVal = window.showModalDialog("FrameBOClientHelpList.htm",oArg); 
			if (retVal != null)
			{
				document.all("txtToClientId").value=retVal.ClientId.substring(8,16);					
			}
			return;
		}
		// Clear fields on cancel click.
		function cmdCancel_OnClick()
		{
			document.all("txtFromClientId").value="";
			document.all("txtToClientId").value="";			
			document.all("txtBatchFrom").value="";
			document.all("txtBatchTo").value="";	
			document.all("txtSBFrom").value="";
			document.all("txtSBTo").value="";						
			document.all("pnlSearch").style["display"]="none"; 		
		}
		// Validation checks
		function addhandlers(f)
		{
			for(var i = 0; i < f.length; i++)
			{
				var e = f[i]; 			
				var genericMask  = "";				    		
				
				if(e.name =="txtFromClientId" || e.name =="txtToClientId" || e.name =="txtFromDPId" || 
					e.name =="txtToDPId" || e.name =="txtBatchFrom" || e.name =="txtBatchTo" || 
					e.name =="txtSBFrom" || e.name =="txtSBTo" ) 
				{											   
					e.onkeypress = new Function ("eventHandler('NUMBER')");		
				}		
			
			}
			return true;
		}
		// Search Onclick 
		function cmdSearch_OnClick()
		{						
			if((document.all("txtFromClientId").value != "") && (document.all("txtToClientId").value != ""))
				{
					if((document.all("txtFromClientId").value.trim().length < 8) || (document.all("txtToClientId").value.trim().length < 8))
						{
							alert("Enter 16 digits Client ID");
							return false;
						}
				}
				
			if(((document.all("txtFromClientId").value=="")&&(document.all("txtToClientId").value!=""))||((document.all("txtFromClientId").value!="")&&(document.all("txtToClientId").value=="")))
				{
					alert("From client id and To client id are mandatory fields.");
					document.all("pnlSearch").style["display"]="none"; 
					return false;							
				}	
			else if(document.all("txtFromClientId").value !="" && document.all("txtToClientId").value!="" )
			{						
				var sFromClientID = document.all("txtFromDPId").value +''+ document.all("txtFromClientId").value;
				var sToClientID = document.all("txtToDPId").value +''+document.all("txtToClientId").value ;
				if(sFromClientID >sToClientID)
				{			
					alert("From client Id should be less than To client id.");
					document.all("pnlSearch").style["display"]="none"; 
					return false;				
				}
			}							
			return true;	
			
		}
		// Select all clients for slip book confirmation.
		function SelectAll()
		{
			for (var i=0;i<document.all.length;i++)
			{
				var e=document.all(i);
				if (e.name == 'chkConfirmSlip')
				{	
					e.checked=document.all("chkAllSlip").checked;							
				}
			}
		}
		// Check client is selected or not to confirm book details from vendor.
		function IsSlipSelected()
		{
			var chkFlag = 0;
			for(var i = 0; i < document.getElementsByName("chkConfirmSlip").length; i++)
			{
				if(document.getElementsByName("chkConfirmSlip").item(i).checked)
				{
					chkFlag = 1;
					break;
				}		
		
			}
		
			if(chkFlag == 0)
			{
				alert("Please select Slip(s) to be Confirmed.");
				return false;	
			}
				return true;
		}
						
		</script>
	</HEAD>
	<body language="javascript" onload="InitializeMenuArea();addhandlers(document.all)">
		<DIV style="Z-INDEX: 1; LEFT: 40px; VISIBILITY: visible; WIDTH: 90%; POSITION: absolute; TOP: 10px">
			<form id="InwardSlips" method="post" runat="server">
				<table>
					<TR>
						<TD style="HEIGHT: 20px" colSpan="4"><asp:label id="lblTitle" runat="server" Width="413px" CssClass="pageTitle" Font-Bold="True"
								Font-Size="X-Small"> Confirm the Slip Inventory received from vendor</asp:label></TD>
					</TR>
				</table>
				<table id="Table1" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; BORDER-BOTTOM: 1px solid"
					borderColor="white" cellSpacing="0" cellPadding="0" width="100%" border="0">
					<TR>
						<TD style="HEIGHT: 13px" colSpan="4"><asp:label id="lblMessage" runat="server" ForeColor="Red" Width="368px">lblMessage</asp:label></TD>
						<TD style="HEIGHT: 13px"></TD>
					</TR>
					<tr>
						<td>Client Id From</td>
						<td><INPUT class="InputText" id="txtFromDPId" style="WIDTH: 96px; HEIGHT: 20px" tabIndex="3"
								type="text" maxLength="8" onchange="CopyTo(this.value,'txtToClientId');" size="10"
								name="txtFromDPId" runat="server" Height="20px" WIDTH="271px"> <INPUT class="InputText" id="txtFromClientId" style="WIDTH: 96px; HEIGHT: 20px" tabIndex="3"
								type="text" maxLength="8" onchange="addZerosToLeft(this); CopyTo(this.value,'txtToClientId');" size="10" name="txtFromClientId" runat="server" Height="20px"
								WIDTH="271px"><BUTTON class="InputButton" id="cmdClientID" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchClientID_Onclick();"
								tabIndex="4" name="cmd" type="button" runat="server" value="...">...</BUTTON></td>
						<td>&nbsp;To</td>
						<td align="left"><INPUT class="InputText" id="txtToDPId" style="WIDTH: 96px; HEIGHT: 20px" tabIndex="3"
								type="text" maxLength="8" onchange="CopyTo(this.value,'txtToClientId');" size="10" name="txtFromClientId"
								runat="server" Height="20px" WIDTH="271px"> <INPUT class="InputText" id="txtToClientId" style="WIDTH: 96px; HEIGHT: 20px" tabIndex="5"
								type="text" maxLength="8" size="10" name="txtToClientId" runat="server" Height="20px" WIDTH="271px"><BUTTON class="InputButton" id="cmdClientIDTo" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchClientIDTo_Onclick();"
								tabIndex="6" name="cmd" type="button" runat="server" value="...">...</BUTTON></td>
					</tr>
					<TR>
						<TD>Slip Book From
						</TD>
						<TD><INPUT class="InputText" id="txtSBFrom" style="WIDTH: 96px; HEIGHT: 20px" tabIndex="7"
								type="text" maxLength="10" size="8" name="txtFromDate" runat="server" Height="20px"
								WIDTH="271px">&nbsp;To <INPUT class="InputText" id="txtSBTo" style="WIDTH: 78px; HEIGHT: 20px" tabIndex="7" type="text"
								maxLength="10" size="8" name="txtFromDate" runat="server" Height="20px" WIDTH="271px"></TD>
						<TD>&nbsp;Instruction Type</TD>
						<TD><SELECT id="lstSearchInstType" style="WIDTH: 215px" tabIndex="9" align="left" name="cmbStatus"
								runat="server">
							</SELECT></TD>
					</TR>
					<tr>
						<td style="HEIGHT: 21px">Batch No.&nbsp;From</td>
						<td style="HEIGHT: 21px"><INPUT class="InputText" id="txtBatchFrom" style="WIDTH: 96px; HEIGHT: 20px" tabIndex="7"
								type="text" maxLength="10" size="8" name="txtFromDate" runat="server" Height="20px" WIDTH="271px">
							To <INPUT class="InputText" id="txtBatchTo" style="WIDTH: 78px; HEIGHT: 20px" tabIndex="8"
								type="text" maxLength="10" size="8" name="txtTodate" runat="server" Height="20px" WIDTH="271px">
						</td>
						<td style="HEIGHT: 21px">Status</td>
						<td style="HEIGHT: 21px"><SELECT id="lstStatus" style="WIDTH: 215px" tabIndex="9" align="left" name="lstStatus" runat="server">
								<option value="" selected>ALL</option>
								<option value="A">ACCEPTED</option>
								<option value="E">PENDING</option>
								<option value="R">REJECTED</option>
							</SELECT></td>
					</tr>
					<TR>
						<TD align="right" colSpan="4"><INPUT class="inputbutton" id="cmdSearch" style="WIDTH: 74px; HEIGHT: 20px" accessKey="S"
								onclick="return cmdSearch_OnClick();" tabIndex="14" type="submit" value="Search" name="cmdSearch" runat="server">&nbsp;<INPUT class="inputbutton" id="cmdCancel" style="WIDTH: 74px; HEIGHT: 20px" accessKey="S"
								onclick="cmdCancel_OnClick();" tabIndex="14" type="button" value="Cancel" name="cmdCancel" runat="server"></TD>
						<TD></TD>
					</TR>
				</table>
				<TABLE id="pnlSearch" style="BORDER-RIGHT: white 1px solid; BORDER-TOP: white 1px solid; BORDER-LEFT: white 1px solid; BORDER-BOTTOM: white 1px solid"
					bordercolor="white" cellSpacing="0" cellPadding="0" width="100%" border="0" runat="server">
					<TR>
						<TD style="HEIGHT: 21px"><asp:button id="cmdFirst" tabIndex="9" runat="server" Width="20px" CssClass="InputButton" Height="20px"
								Text="<<"></asp:button><asp:button id="CmdPrev" accessKey="," tabIndex="10" runat="server" Width="20px" CssClass="Inputbutton"
								Height="20px" Text="<" CausesValidation="False"></asp:button>&nbsp;Page
							<asp:label id="currentpg" runat="server" Width="21px">1</asp:label>of&nbsp;
							<asp:label id="TotalPg" runat="server" Width="23px">1</asp:label>&nbsp;
							<asp:button id="cmdNext" accessKey="." tabIndex="11" runat="server" Width="20px" CssClass="Inputbutton"
								Height="20px" Text=">" CausesValidation="False"></asp:button><asp:button id="cmdLast" accessKey="]" tabIndex="12" runat="server" Width="20px" CssClass="InputButton"
								Height="20px" Text=">>"></asp:button>&nbsp;
							<asp:label id="lblInstructionDetails" runat="server" Width="378px"></asp:label></TD>
					</TR>
					<TR>
						<TD><asp:xml id="XmlConfirmSlipInventory" runat="server" TransformSource="css/SlipConfirmReceipt.xslt"></asp:xml></TD>
					</TR>
					<tr>
						<td align="right"><INPUT class="inputbutton" id="cmdIssue" style="WIDTH: 74px; HEIGHT: 20px" accessKey="I"
								onclick="return IsSlipSelected();" tabIndex="14" type="submit" value="Confirm" name="cmdIssue" runat="server">
						</td>
					</tr>
				</TABLE>
			</form>
		</DIV>
	</body>
</HTML>
