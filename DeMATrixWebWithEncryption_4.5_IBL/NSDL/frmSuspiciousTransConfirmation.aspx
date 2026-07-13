<%@ Page language="c#" Codebehind="frmSuspiciousTransConfirmation.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.frmSuspiciousTransConfirmation" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>Suspicious Transactions</title>
		<base target="_self">
		<meta name="GENERATOR" content="Microsoft Visual Studio 7.0">
		<meta name="CODE_LANGUAGE" content="C#">
		<meta name="vs_defaultClientScript" content="JavaScript">
		<meta name="vs_targetSchema" content="http://schemas.microsoft.com/intellisense/ie5">
		<LINK rel="stylesheet" type="text/css" href="css/eDPBOSS.css">
		<LINK rel="stylesheet" type="text/css" href="css/menu.css">
		<SCRIPT language="Javascript" src="scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<script>
						
		function addhandlers(f)
		{		
			for(var i = 0; i < f.length; i++)
			{
				var e = f[i];      		 
				if (e.name == "txtTemplateName")
				{
							e.onkeypress = new Function ("eventHandler('STRING')") ;	
				}
			}      
			return true ;
		}
			
		function ClearGOSDetails()
		{		
			document.all("txtGroundsOfSuspicious").value = "";
			document.all("cmdAdd").value = "Add";	
			document.all("hdnAddValue").value = "Add";		
		}
		function ClearActionDetails()
		{		
			document.all("txtAction").value = "";			
			document.all("cmdAddActionDtls").value = "Add";
			document.all("hdnAddActionValue").value = "Add";
		}
		function cmdSetRejectionReason_onclick()
		{			
			var retVal ; 				
			var rejectionReasonCode  = document.all("hdnRejectionReasonCode").value ;
			var oArg = new Object();		  
			oArg.rejReasonCode  = rejectionReasonCode ;		
			
			var retObj = window.showModalDialog("../core/Frame_PMLA_RejectionReasons.htm",oArg,"dialogWidth:450px;dialogHeight:400px");			
			if(retObj && retObj.retValue && retObj.retValue!="")
			{		
				document.all("hdnRejectionReasonCode").value = retObj.retValue;
				document.all("lblRejectionReason").innerHTML = retObj.retDescription;
				document.all("divRejectionReason").style.display = "inline";						
				return;
			}
			else
			{
				document.all("divRejectionReason").style.display = "none";
			}
		}
		function ValidateEntry(strMode)
		{
			var sErrors="";
			if(strMode == "GROUNDS" || strMode == "ACCEPT")
			{
				if(document.all("txtGroundsOfSuspicious").value == "")
				{
					sErrors += "Enter Grounds of Suspicious details.\n";
				}
			}	
			if(strMode == "ACTION" || strMode == "ACCEPT") //|| strMode == "REJECT" //skipped validation while rejection.
			{
				if(document.all("txtAction").value == "")
				{
					sErrors += "Enter Action Remark details.\n";
				}
			}	
			
			var chkFlag = 0;
			for(var i = 0; i < document.getElementsByName("chksend").length; i++)
			{
				if(document.getElementsByName("chksend").item(i).checked)
				{
					chkFlag = 1;
					break;
				}		
			
			}					
			if(strMode == "ACCEPT")
			{	
				document.getElementById("hdnRejectionReasonCode").value="";
				document.getElementById("lblRejectionReason").innerHTML="";						
				if(chkFlag == 0)
				{
					sErrors += "Select Suspicious Transaction details to be Comfirm.\n";					
				}				
			}	
			if(strMode == "REJECT")
			{							
				if(chkFlag == 0)
				{
					sErrors += "Select Suspicious Transaction details to be Reject.\n";					
				}		
			}
			
			if(sErrors.length!=0)
			{
				alert(sErrors);
				return false;
			}
				
		}
		function BodyOnLoad()
		{				
			if(document.getElementById("chksend")!=null)
			{
				document.getElementById("chksend").checked=true;
				document.getElementById("chksend").onclick();
			}					
			if(document.all("hdnStatus").value != "1001" && document.all("hdnStatus").value != "" )
			{
				document.all("cmdAdd").style.display = "inline";
				document.all("cmdAddActionDtls").style.display = "inline";
				document.all("txtAction").readonly = false;
				document.all("txtGroundsOfSuspicious").readonly = false;
			}
			else
			{
				document.all("cmdAdd").style.display = "none";
				document.all("cmdAddActionDtls").style.display = "none";
				document.all("txtAction").readonly = true;
				document.all("txtGroundsOfSuspicious").readonly = true;
			}
		}		
		</script>
	</HEAD>
	<body onload="InitializeMenuArea();addhandlers(document.all);BodyOnLoad();">
		<DIV style="Z-INDEX: 1; POSITION: absolute; WIDTH: 95%; VISIBILITY: visible; TOP: 5px; LEFT: 40px">
			<form id="View_Courier_master" method="post" runat="server">
				<TABLE id="MainPanel" border="0" cellSpacing="0" cellPadding="0" width="100%">
					<TR>
						<TD><asp:label id="lblTitle" runat="server" Height="20px" Width="328px" CssClass="pagetitle" Font-Size="X-Small"
								Font-Bold="True">Confirm Suspicious Transactions</asp:label></TD>
					</TR>
					<TR>
						<TD><asp:label id="lblMessage" runat="server" ForeColor="Red" WIDTH="526px"></asp:label></TD>
					</TR>
				</TABLE>
				<div align="left">
					<div><asp:xml id="XmlSuspTransConfirmation" runat="server" TransformSource="css/PMLA_SuspTransDtlsForConfirmation.xslt"></asp:xml></div>
					<br>
					<div><asp:xml id="XmlSuspTransClientDtls" runat="server" TransformSource="css/PMLA_SuspTransDtlsForConfirmationClientsDtls.xslt"></asp:xml></div>
					<br>
					
					
					
					<TABLE style="BORDER-BOTTOM: 1px solid; BORDER-LEFT: 1px solid; WIDTH: 100%; HEIGHT: 52px; BORDER-TOP: 1px solid; BORDER-RIGHT: 1px solid"
						id="tblSearchDtls" border="1" cellSpacing="1" cellPadding="1" width="100%">
						<TR>
							<TD colSpan="2" align="left"><B>Grounds Of Suspicious Details</B>
							</TD>
							<TD colSpan="2" align="left"><B>Action Details</B>
							</TD>
						</TR>
						<tr>
							<td colSpan="2"><textarea style="WIDTH: 450px; HEIGHT: 43px" id="txtGroundsOfSuspicious" class="InputText"
									cols="31" name="txtGroundsOfSuspicious" runat="server"></textarea>
							</td>
							<td colSpan="2"><textarea style="WIDTH: 450px; HEIGHT: 43px" id="txtAction" class="InputText" cols="31" name="txtAction"
									runat="server"></textarea>
							</td>
						</tr>
						<tr>
							<td colSpan="2" align="right"><INPUT accessKey="s" style="WIDTH: 80px; HEIGHT: 20px" id="cmdAdd" class="inputbutton"
									onclick="return ValidateEntry('GROUNDS');" value="Add" type="submit" name="cmdAdd" runat="server">
								<INPUT accessKey="n" style="WIDTH: 80px; HEIGHT: 20px" id="cmdClear" class="inputbutton"
									onclick="ClearGOSDetails()" value="Clear" type="button" name="cmdClear">
							</td>
							<td colSpan="2" align="right"><INPUT accessKey="s" style="WIDTH: 80px; HEIGHT: 20px" id="cmdAddActionDtls" class="inputbutton"
									onclick="return ValidateEntry('ACTION');" value="Add" type="submit" name="cmdAddActionDtls" runat="server">
								<INPUT accessKey="n" style="WIDTH: 80px; HEIGHT: 20px" id="cmdClearAction" class="inputbutton"
									onclick="ClearActionDetails();" value="Clear" type="button" name="cmdClearAction">
								<INPUT accessKey="o" style="WIDTH: 150px; HEIGHT: 20px" id="cmdSetRejectionReason" class="inputButton"
									onclick="cmdSetRejectionReason_onclick()" value="Set Rejection Reason" type="button"
									name="cmdSetRejectionReason" runat="server">
							</td>
						</tr>
					</TABLE>
					<div>
						<asp:xml id="XmlGOSDtls" runat="server" TransformSource="css/PMLA_GroundOfSuspicious.xslt"></asp:xml>
					</div>
					<br>
					<div>
						<asp:xml id="XmlActionDtls" runat="server" TransformSource="css/PMLA_ActionRemarks.xslt"></asp:xml>
					</div>
					<div id="divRejectionReason">
						<b>Rejection Reasons</b> <label id="lblRejectionReason" runat="server"></label>
					</div>
					<div align="right">
						<input id="hdnRejectionReasonCode" type="hidden" runat="server" NAME="hdnRejectionReasonCode">
						<input id="hdnTransIdCSV" type="hidden" runat="server" NAME="hdnTransIdCSV"> <INPUT style="WIDTH: 24px; HEIGHT: 19px" id="hdnInstCode" size="1" type="hidden" name="hdnInstCode"
							runat="server"> <INPUT style="WIDTH: 24px; HEIGHT: 19px" id="hdnClientId" size="1" type="hidden" name="hdnClientId"
							runat="server"> <INPUT style="WIDTH: 24px; HEIGHT: 19px" id="hdnStatus" size="1" type="hidden" name="hdnStatus"
							runat="server"> <INPUT style="WIDTH: 24px; HEIGHT: 19px" id="hdnGroundSrNo" size="1" type="hidden" name="hdnGroundSrNo"
							runat="server"> <INPUT style="WIDTH: 24px; HEIGHT: 19px" id="hdnActionSrNo" size="1" type="hidden" name="hdnActionSrNo"
							runat="server"> <INPUT style="WIDTH: 24px; HEIGHT: 19px" id="hdnAddValue" value="Add" size="1" type="hidden"
							name="hdnAddValue" runat="server"> <INPUT style="WIDTH: 24px; HEIGHT: 19px" id="hdnAddActionValue" value="Add" size="1" type="hidden"
							name="hdnAddActionValue" runat="server"> <INPUT style="WIDTH: 24px; HEIGHT: 19px" id="hdnSelectedTransNo" size="1" type="hidden"
							name="hdnSelectedTransNo" runat="server"> <INPUT style="WIDTH: 24px; HEIGHT: 19px" id="hdnGOS" size="1" type="hidden" name="hdnGOS"
							runat="server"> <INPUT style="WIDTH: 24px; HEIGHT: 19px" id="hdnActionTaken" size="1" type="hidden" name="hdnActionTaken"
							runat="server"> <INPUT style="WIDTH: 24px; HEIGHT: 19px" id="hdnTransNo" size="1" type="hidden" name="hdnTransNo"
							runat="server"> <INPUT accessKey="p" style="WIDTH: 80px; HEIGHT: 20px" id="cmdPrev" class="inputbutton"
							value="Previous" type="submit" name="cmdPrev" runat="server"> <INPUT accessKey="n" style="WIDTH: 80px; HEIGHT: 20px" id="cmdNext" class="inputbutton"
							value="Next" type="submit" name="cmdNext" runat="server"> <INPUT accessKey="a" style="WIDTH: 80px; HEIGHT: 20px" id="cmdAccept" class="inputbutton"
							onclick="return ValidateEntry('ACCEPT');" value="Accept" type="submit" name="cmdAccept" runat="server">
						<INPUT accessKey="r" style="WIDTH: 80px; HEIGHT: 20px" id="cmdReject" class="inputbutton"
							onclick="return ValidateEntry('REJECT');" value="Reject" type="submit" name="cmdReject"
							runat="server"> <INPUT accessKey="b" style="WIDTH: 80px; HEIGHT: 20px" id="cmdBack" class="inputbutton"
							value="Back" type="submit" name="cmdBack" runat="server">
					</div>
				</div>
			</form>
		</DIV>
	</body>
</HTML>
