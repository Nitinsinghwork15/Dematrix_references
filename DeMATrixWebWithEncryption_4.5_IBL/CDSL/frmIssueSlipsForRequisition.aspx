<%@ Page language="c#" Codebehind="frmIssueSlipsForRequisition.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.frmIssueSlipsForRequisition" %>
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
		// Branch Code Helplist call.		
		function cmdSearchBranchCode_Onclick()
		{
			var oArg = null;		
			var retVal = window.showModalDialog("FrameBranchHelpList.htm",oArg);			
			if (retVal != null)
			{		
				document.getElementById("txtBranchCode").value = retVal.BranchCode ;				
			}	
		
		}
		function cmdSetRejectionReason_onclick()
		{
			//var instCode =document.all("hdnInstCode").value;
			var instCode  = "X";//Insted of 'A' now pass 'X' for slip requisition
			var rejReasonCode=document.all("TxtRejCode").value; 
			var oArg = new Object();
			oArg.rejReasonCode  = rejReasonCode ;
			oArg.InstructionCode  = instCode;
			var retVal = window.showModalDialog("../cdsl/Frame_INST_RejectionReason.htm",oArg,"dialogWidth:450px;dialogHeight:400px");			
			if(retVal == null)
			{				
				return;
			}
			else 
			{	
				document.all("TxtRejCode").value = retVal;												
				return ;
			}
			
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
			document.all("TxtRejCode").value="";
			document.all("txtFromClientId").value="";
			document.all("txtToClientId").value="";
			document.all("txtBranchCode").value="";
			document.all("txtRequisitionNoFrom").value="";
			document.all("txtRequisitionNoTo").value="";			
			document.all("txtFromDate").value="dd/mm/yyyy";
			document.all("txtTodate").value="dd/mm/yyyy";	
			document.all("pnlSearch").style["display"]="none"; 		
		}
		// Validation checks
		function addhandlers(f)
		{
			for(var i = 0; i < f.length; i++)
			{
				var e = f[i]; 			
				var genericMask  = "";
				switch(e.name)
				{       		
					
					case "txtFromClientId" :											   
							e.onkeypress = new Function ("eventHandler('NUMBER')");		
							break;	
					case "txtToClientId" :											   
							e.onkeypress = new Function ("eventHandler('NUMBER')");		
							break;										
					case "txtBranchCode" :	
							var genericMask  = 	"`-_/!#$%^&*\\';:()~{}<>[]\\\\?+=|\"@";										   
							e.onkeypress = new Function ("eventHandler('STRING','" + genericMask + "')");		
							break;										        
					case "txtFromDPId" :											   
							e.onkeypress = new Function ("eventHandler('NUMBER')");		
							break;	
					case "txtToDPId" :											   
							e.onkeypress = new Function ("eventHandler('NUMBER')");		
							break;
					case "txtRequisitionNoFrom" :											   
							e.onkeypress = new Function ("eventHandler('NUMBER')");		
							break;	
					case "txtRequisitionNoTo" :											   
							e.onkeypress = new Function ("eventHandler('NUMBER')");		
							break;	
					case "txtFromDate" :											   
							e.onkeydown = new Function("date_onkeydown();");		
							break;
					case "txtTodate" :											   
							e.onkeydown = new Function("date_onkeydown();");		
							break;			
				
				}
			}
			return true;
		}
		
		// Body Onload function.
		function body_onload()
		{
			
		}
		// CmdSearch Onclick 
		function cmdSearch_OnClick()
		{	
			var retValCompare;
			document.all("TxtRejCode").value="";
			if((document.all("txtFromClientId").value != "") && (document.all("txtToClientId").value != ""))
				{
					if((document.all("txtFromClientId").value.trim().length < 8) || (document.all("txtToClientId").value.trim().length < 8))
						{
							alert("Client ID must be of 16 digits.");
							return false;
						}
				}
				
			if((document.all("txtRequisitionNoFrom").value != "") && (document.all("txtRequisitionNoTo").value != ""))
			{
				if(document.all("txtRequisitionNoFrom").value >document.all("txtRequisitionNoTo").value)
				{			
					alert("From Requisition Number should be less than To Requisition Number.");
					document.all("pnlSearch").style["display"]="none"; 
					return false;				
				}
			}
			
			if((document.all("txtRequisitionNoFrom").value == "") && (document.all("txtRequisitionNoTo").value != ""))
			{
			alert("Enter Valid Requisition Number range.");
					document.all("pnlSearch").style["display"]="none"; 
					return false;	
			}
			
			if((document.all("txtRequisitionNoFrom").value != "") && (document.all("txtRequisitionNoTo").value == ""))
			{
			alert("Enter Valid Requisition Number range.");
					document.all("pnlSearch").style["display"]="none"; 
					return false;	
			}
			if(((document.all("txtFromClientId").value=="")&&(document.all("txtToClientId").value!=""))||((document.all("txtFromClientId").value!="")&&(document.all("txtToClientId").value=="")))
				{
					alert("From client id and To client id are mandatory fields.");
					document.all("pnlSearch").style["display"]="none"; 
					return false;							
				}	
			else if(((document.all("txtFromDate").value=="dd/mm/yyyy")&&(document.all("txtTodate").value!="dd/mm/yyyy"))||((document.all("txtFromDate").value!="dd/mm/yyyy")&&(document.all("txtTodate").value=="dd/mm/yyyy")))
				{
					alert("Requisition From date and To date are mandatory fields.");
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
			if(document.all("txtFromDate").value !="dd/mm/yyyy" && 	document.all("txtTodate").value !="dd/mm/yyyy")			{
				if(isDate(document.all("txtFromDate").value,'dd/mm/yyyy') && isDate(document.all("txtTodate").value,'dd/mm/yyyy'))
				{
				retValCompare = compareDates(document.all("txtFromDate").value,document.all("txtTodate").value);
				}
				else
				{
				return false;
				}
			}
			else
			{
				retValCompare = true;
			}
			
			
			if(!retValCompare)
			{
				alert("Invalid Date.");
				document.all("pnlSearch").style["display"]="none";
				return false;
			}
			else
			{					
				return true;	
			}
		}
		// Check is client selected to issue slip book.
		function IsSlipSelected()
		{
			var chkFlag = 0;
			for(var i = 0; i < document.getElementsByName("chkIssueSlip").length; i++)
			{
				if(document.getElementsByName("chkIssueSlip").item(i).checked)
				{
					chkFlag = 1;
					break;
				}		
			
			}
			
			if(chkFlag == 0)
			{
				alert("Please select Client(s) to be slip book Issued.");
				return false;	
			}
			return true;
		}
		function IsSlipSelected_Reject()
		{
			var chkFlag = 0;
			for(var i = 0; i < document.getElementsByName("chkIssueSlip").length; i++)
			{
				if(document.getElementsByName("chkIssueSlip").item(i).checked)
				{
					chkFlag = 1;
					break;
				}		
			
			}
			
			if(chkFlag == 0)
			{
				alert("Please select Client(s) to be slip book Reject.");
				return false;	
			}			
			var rejReasonCode=document.all("TxtRejCode").value;		
			if( rejReasonCode=="")
			{
				alert("Please select Rejection Reason to  slip book Reject.");
				return false;
			}
			return true;
		}
		function SelectAll()
		{			
			for (var i=0;i<document.all.length;i++)
			{	
				var e=document.all(i);
				if (e.name =='chkIssueSlip')
				{	
					e.checked=document.all("chkSelectAll").checked;						
				}
			}
		}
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
		</script>
	</HEAD>
	<body language="javascript" onload="InitializeMenuArea();body_onload();addhandlers(document.all)">
		<DIV style="Z-INDEX: 1; LEFT: 40px; VISIBILITY: visible; WIDTH: 90%; POSITION: absolute; TOP: 10px">
			<form id="InwardSlips" method="post" runat="server">
				<table>
					<TR>
						<TD style="HEIGHT: 20px" colSpan="4"><asp:label id="lblTitle" runat="server" Font-Size="X-Small" Font-Bold="True" CssClass="pageTitle"
								Width="413px"> Issue Slip Book For Requisition</asp:label></TD>
					</TR>
				</table>
				<table id="Table1" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; BORDER-BOTTOM: 1px solid"
					borderColor="white" cellSpacing="0" cellPadding="0" width="100%" border="0">
					<TR>
						<TD style="HEIGHT: 13px" colSpan="3"><asp:label id="lblMessage" runat="server" Width="368px" ForeColor="Red">lblMessage</asp:label></TD>
						<TD style="HEIGHT: 13px"></TD>
					</TR>
					<tr>
						<td>Branch Code</td>
						<td><INPUT class="InputText" id="txtBranchCode" style="WIDTH: 76px; HEIGHT: 20px" tabIndex="1"
								type="text" maxLength="6" size="8" name="txtBranchCode" runat="server" WIDTH="271px"
								Height="20px">&nbsp;<INPUT class="inputbutton" id="cmdSearchBranchCode" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchBranchCode_Onclick();"
								tabIndex="2" type="button" value="..." name="cmdSearchBranchCode" runat="server"></td>
						<td></td>
						<td></td>
					</tr>
					<tr>
						<td>Client Id From</td>
						<td><INPUT class="InputText" id="txtFromDPId" style="WIDTH: 76px; HEIGHT: 20px" tabIndex="3"
								type="text" maxLength="8" onchange="CopyTo(this.value,'txtToClientId');" size="10"
								name="txtFromClientId" runat="server" WIDTH="271px" Height="20px"> <INPUT class="InputText" id="txtFromClientId" style="WIDTH: 76px; HEIGHT: 20px" tabIndex="4"
								type="text" maxLength="8" onchange="addZerosToLeft(this); CopyTo(this.value,'txtToClientId');" size="8" name="txtFromClientId" runat="server" WIDTH="271px"
								Height="20px">&nbsp;<BUTTON class="InputButton" id="cmdClientID" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchClientID_Onclick();"
								tabIndex="5" name="cmd" type="button" runat="server" value="...">...</BUTTON></td>
						<td>&nbsp;To</td>
						<td align="left"><INPUT class="InputText" id="txtToDPId" style="WIDTH: 76px; HEIGHT: 20px" tabIndex="6"
								type="text" maxLength="8" onchange="CopyTo(this.value,'txtToClientId');" size="10" name="txtFromClientId"
								runat="server" WIDTH="271px" Height="20px"> <INPUT class="InputText" id="txtToClientId" style="WIDTH: 76px; HEIGHT: 20px" tabIndex="7"
								type="text" maxLength="8" size="10" name="txtToClientId" runat="server" WIDTH="271px" Height="20px">&nbsp;<BUTTON class="InputButton" id="cmdClientIDTo" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchClientIDTo_Onclick();"
								tabIndex="8" name="cmd" type="button" runat="server" value="...">...</BUTTON></td>
					</tr>
					<tr>
						<td>Requisition&nbsp;Date From</td>
						<td><INPUT class="InputText" id="txtFromDate" style="WIDTH: 78px; HEIGHT: 20px" tabIndex="9"
								type="text" maxLength="10" size="8" value="dd/mm/yyyy" name="txtFromDate" runat="server"
								WIDTH="271px" Height="20px"> To <INPUT class="InputText" id="txtTodate" style="WIDTH: 78px; HEIGHT: 20px" tabIndex="10"
								type="text" maxLength="10" size="8" value="dd/mm/yyyy" name="txtTodate" runat="server" WIDTH="271px" Height="20px">
						</td>
						<td>&nbsp;Status</td>
						<td><SELECT id="cmbStatus" style="WIDTH: 215px" tabIndex="11" align="left" name="cmbStatus"
								runat="server">
								<OPTION value="" selected>--ALL--</OPTION>
								<OPTION value="W">Without Slip Books</OPTION>
								<OPTION value="A">Assigned</OPTION>
								<OPTION value="I">Issued</OPTION>
								<OPTION value="R">Rejected</OPTION>
							</SELECT></td>
					</tr>
					<TR>
						<TD>Requisition No. From
						</TD>
						<TD><INPUT class="InputText" id="txtRequisitionNoFrom" style="WIDTH: 78px; HEIGHT: 20px" tabIndex="12"
								type="text" maxLength="10" size="8" name="txtFromDate" runat="server" WIDTH="271px"
								Height="20px">&nbsp;To <INPUT class="InputText" id="txtRequisitionNoTo" style="WIDTH: 78px; HEIGHT: 20px" tabIndex="13"
								type="text" maxLength="10" size="8" name="txtFromDate" runat="server" WIDTH="271px" Height="20px"></TD>
						<TD>&nbsp;Instruction Type</TD>
						<TD><SELECT id="lstSearchInstType" style="WIDTH: 215px" tabIndex="14" align="left" name="cmbStatus"
								runat="server"></SELECT></TD>
					</TR>
					<TR>
						<TD><input id="hdnInstCode" type="hidden" name="hdnInstCode" runat="server"> <input id="hdnRejectionCode" type="hidden" name="hdnRejectionCode" runat="server">
						</TD>
						<TD></TD>
						<TD></TD>
						<TD align="right"><INPUT class="inputbutton" id="cmdSearch" style="WIDTH: 74px; HEIGHT: 20px" accessKey="E"
								onclick="return cmdSearch_OnClick();" tabIndex="16" type="submit" value="Search" name="cmdSearch"
								runat="server">&nbsp;<INPUT class="inputbutton" id="cmdCancel" style="WIDTH: 74px; HEIGHT: 20px" accessKey="C"
								onclick="cmdCancel_OnClick();" tabIndex="17" type="button" value="Cancel" name="cmdCancel" runat="server"></TD>
					</TR>
				</table>
				<TABLE id="pnlSearch" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; BORDER-BOTTOM: 1px solid"
					borderColor="white" cellSpacing="0" cellPadding="0" width="100%" border="0" runat="server">
					<TR>
						<TD style="HEIGHT: 21px" align="left">
							<asp:button id="cmdFirst" tabIndex="18" runat="server" CssClass="InputButton" Width="20px" Height="20px"
								Text="<<"></asp:button><asp:button id="CmdPrev" accessKey="," tabIndex="19" runat="server" CssClass="Inputbutton" Width="20px"
								Height="20px" Text="<" CausesValidation="False"></asp:button>&nbsp;Page
							<asp:label id="currentpg" runat="server" Width="21px">1</asp:label>of&nbsp;
							<asp:label id="TotalPg" runat="server" Width="23px">1</asp:label>&nbsp;
							<asp:button id="cmdNext" accessKey="." tabIndex="20" runat="server" CssClass="Inputbutton" Width="20px"
								Height="20px" Text=">" CausesValidation="False"></asp:button><asp:button id="cmdLast" accessKey="]" tabIndex="21" runat="server" CssClass="InputButton" Width="20px"
								Height="20px" Text=">>"></asp:button>&nbsp;
							<asp:label id="lblInstructionDetails" runat="server" Width="250px"></asp:label>
						</TD>
						<td align="right">
							<label id="lblRejReason">Rejection Reason</label> <INPUT class="InputText" id="TxtRejCode" style="WIDTH: 74px; HEIGHT: 20px" tabIndex="0"
								readOnly type="text" maxLength="8" size="7" name="TxtRejCode" runat="server">&nbsp;<INPUT class="inputButton" id="cmdSetRejectionReason" style="WIDTH: 74px; HEIGHT: 20px"
								onclick="return cmdSetRejectionReason_onclick();" tabIndex="22" type="button" value="Set Reason" name="cmdSetRejectionReason" runat="server"></td>
					</TR>
					<TR>
						<TD colspan="2"><asp:xml id="XmlIssueSlipsforRequisition" runat="server" TransformSource="css/SlipsIssueForRequisition.xslt"></asp:xml></TD>
					</TR>
					<tr>
						<td align="right" colspan="2"><INPUT class="inputbutton" id="CmdReject" style="WIDTH: 74px; HEIGHT: 20px" onclick="return IsSlipSelected_Reject();"
								tabIndex="23" type="submit" value="Reject" name="CmdReject" runat="server"> <INPUT class="inputbutton" id="cmdIssue" style="WIDTH: 74px; HEIGHT: 20px" accessKey="I"
								onclick="return IsSlipSelected();" tabIndex="24" type="submit" value="Issue" name="cmdIssue" runat="server">
						</td>
					</tr>
				</TABLE>
			</form>
		</DIV>
	</body>
</HTML>
