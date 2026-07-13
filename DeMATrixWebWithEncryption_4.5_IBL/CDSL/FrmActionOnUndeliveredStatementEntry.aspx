<%@ Page language="c#" Codebehind="FrmActionOnUndeliveredStatementEntry.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.FrmActionOnUndeliveredStatementEntry" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>FrmActionOnUndeliveredStatementEntry</title>
		<meta content="Microsoft Visual Studio .NET 7.1" name="GENERATOR">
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
		<SCRIPT language="Javascript" src="scripts/IndividualAccnt.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<SCRIPT language="javascript">		
		
			var operation ;			
			function body_OnLoad()
			{				
				if(document.all("hdnFrmSubOnload").value == "true")
				{
					var oArgrequest = window.dialogArguments;
					if (oArgrequest != null && typeof(oArgrequest) != "undefined" && typeof(oArgrequest) != "unknown")	
					{					
						if(oArgrequest.ClientID !="" && oArgrequest.ViewMode !="")
						{	
							document.all("hdnClientId").value=oArgrequest.ClientID;							
							document.all("txtDPID").value	 =oArgrequest.ClientID.substring(0,8);
							document.all("txtClientID").value=oArgrequest.ClientID.substring(8,16);
							document.all("hdnViewMode").value=oArgrequest.ViewMode;								
							document.forms[0].submit();											
						}
					}
				}				
				document.all("optFollowUpDtlsEntry").checked = true;				
			
				document.all("cmdSaveDispatchDtls").disabled = true;
				document.all("cmdClearDispatchDtls").disabled = true;
				
				document.all("chkEmail").disabled = true;
				document.all("chkPhysical").disabled = true;
				document.getElementById("txtClientID").focus();											
				document.all("txtDPID").disabled = true;				
			}
			
			function addhandlers(f)
			{			
				for(var i = 0; i < f.length; i++)
				{
					var e = f[i];  
					if (e.name == "txtClientID")
					{   				
						e.onkeypress = new Function ("eventHandler('NUMBER')") ;	
					}
					else if (e.name == "txtFollowUpDate")
					{        
						e.onkeydown = new Function("date_onkeydown();");			
					}
					else
					{
					}																
				}      
				return true ;
			}			
			function cmdClear_OnClick()
			{
				document.all("txtClientID").value="";
				document.all("txtClientName").value="";
				document.all("trStmtHistoryDetails").style.display="none";
				document.all("trFollowUpDtls").style.display="none";
				document.all("txtFollowUpRemarks").value="";
				document.all("txtRefRejectionID").value="";				
				document.all("txtFollowUpDate").value= document.all("hdnFollowupDate").value;						
				document.getElementById("txtClientID").focus();
				document.all("txtFollowUpDate").readOnly = true;				
			}
			
			function cmdClearFollowupDtls_OnClick()
			{
				document.all("txtFollowUpRemarks").value="";
				if(document.all("hdnFollowupDate").value != "")
				{
					document.all("txtFollowUpDate").value= document.all("hdnFollowupDate").value;		
				}
				else
				{
					document.all("txtFollowUpDate").value= "dd/mm/yyyy";
				}
				document.all("cmdDelete").style.display = "none";
				document.all("cmdSaveFollowupDtls").value = "Save";
				document.all("hdnCommandType").value = "Save";
				document.all("txtFollowUpDate").readOnly = true;
			}
			
			function optFollowUpDtlsEntry_OnClick()
			{
				document.all("txtFollowUpRemarks").disabled = false;
				document.all("txtFollowUpDate").disabled = false;
					
				document.all("cmdSaveFollowupDtls").disabled = false;
				document.all("cmdClearFollowupDtls").disabled = false;	
				
				document.all("cmdDelete").disabled = false;	
										
				document.all("cmdSaveDispatchDtls").disabled = true;
				document.all("cmdClearDispatchDtls").disabled = true;
				
				document.all("chkEmail").disabled = true;
				document.all("chkPhysical").disabled = true;
			}
			
			function optStopDispatchOfStmt_OnClick()
			{
				document.getElementById("txtFollowUpRemarks").disabled = true;
				document.getElementById("txtFollowUpDate").disabled = true;
								
				document.all("cmdSaveFollowupDtls").disabled = true;
				document.all("cmdClearFollowupDtls").disabled = true;
				document.all("cmdDelete").disabled = true;				
					
				document.all("cmdSaveDispatchDtls").disabled = false;
				document.all("cmdClearDispatchDtls").disabled = false;
				
				document.all("chkEmail").disabled = false;
				document.all("chkPhysical").disabled = false;
				
			}
			
			function cmdViewDetails_OnClick()
			{
				var sError = "";
				if(document.all("txtClientID").value.trim()=="")
				{
					sError = sError + "Enter Client Id To View Details. \n";					
				}				
				if(sError !="")
				{
					alert(sError);
					return false;
				}
				else
				{
					return true;
				}							
			}
			function cmdDelete_OnClick()
			{
			
				var RetVal = confirm("Are you sure want to delete followup details record for Client:[" + document.all("txtDPID").value +""+ document.all("txtClientID").value + "] ,\nDo you want to continue ?");
				if(RetVal==false)
					return false;
			}
			function cmdSaveFollowupDtls_OnClick()
			{		
				var sError = "";		
				if(document.all("cmdSaveFollowupDtls").value == "Update")
				{
					if(document.all("trFollowUpDtls").style.display == "none")
					{
						alert("Followup details are not present for selected Client.");
						return false;
					}
					
				}
				else
				{
					if(document.all("txtClientID").value.trim()=="")
					{
						sError = sError + "Enter ClientId to enter Followup Details. \n";					
					}	
					//if(document.all("txtFollowUpRemarks").value.trim()=="")
					//{
					//	sError = sError + "Enter FollowUp Remark. \n";					
					//}					
					if(sError !="")
					{
						alert(sError);
						return false;
					}
					else
					{
						return true;
					}	
				}					
			}
			
			function cmdSaveDispatchDtls_OnClick()
			{		
				if(document.all("cmdSaveDispatchDtls").value == "Update")
				{
					if(document.all("txtClientID").value !="")
					{ 
						if(document.all("chkEmail").checked == false && document.all("chkPhysical").checked == false)
						{
							alert("Select statement type to stop disaptch. \n");	
							return false;				
						}
					}				
					else
					{
						alert("Enter ClientId and select dispatch type to stop disaptch of statement. \n");	
						return false;
					}	
				}	
				if(document.all("cmdSaveDispatchDtls").value == "Save")
				{
					if(document.all("txtClientID").value =="")
					{ 
						alert("Enter Client ID. \n");	
						return false;	
					}		
				}
			}
		</SCRIPT>
	</HEAD>
	<body onload="InitializeMenuArea(); addhandlers(document.all); body_OnLoad();">
		<DIV style="Z-INDEX: 1; LEFT: 50px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 10px;">
			<form id="FrmActionOnUndeliveredStatementEntry" method="post" runat="server">
				<table width="100%" border="0">
					<tr>
						<td width="100%" colSpan="2"><asp:label id="lblTitle" runat="server" Width="100%" CssClass="pagetitle">Action On Undelivered Statements</asp:label></td>
					</tr>
					<tr>
						<td colSpan="2"><asp:label id="lblMessage" tabIndex="100" runat="server" Width="100%" ForeColor="Red"></asp:label></td>
					</tr>
					<tr>
						<td colSpan="2">&nbsp; Client ID 
							<INPUT class="inputtext" id="txtDPID" style="WIDTH: 60px; HEIGHT: 20px" tabIndex="2" readOnly
								type="text" maxLength="8" size="5" name="txtDPID" runat="server"> 
							<input class="inputtext" id="txtClientID" style="WIDTH: 60px; HEIGHT: 20px" tabIndex="3"
								type="text" maxLength="8" size="9" runat="server">&nbsp;
							<input class="inputtext" id="txtClientName" style="WIDTH: 384px; HEIGHT: 20px" tabIndex="3"
								type="text" maxLength="135" size="58" runat="server">&nbsp; 
							<input class="inputbutton" id="cmdViewDetails" style="WIDTH: 88px; HEIGHT: 20px" onclick="return cmdViewDetails_OnClick();"
								tabIndex="4" type="submit" value="View Details" name="cmdViewDetails" runat="server">
							<input class="inputbutton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" onclick="cmdClear_OnClick();"
								tabIndex="5" type="button" value="Clear" name="cmdClear" accessKey="c">
						</td>
					</tr>
					<tr>
						<td colSpan="2"></td>
					</tr>
					<tr>
						<td width="50%">
							<fieldset id="Fieldset1" title="" style="HEIGHT: 105px" runat="server"><legend><input id="optFollowUpDtlsEntry" onclick="optFollowUpDtlsEntry_OnClick();" tabIndex="6"
										type="radio" value="optFollowUpDtlsEntry" name="RadioGroup" runat="server"> 
									Follow Up Details Entry</legend>
								<table id="tblFollowUpentry" width="100%">
									<tr>
										<td align="left">Follow Up Date</td>
										<td align="left"><INPUT class="inputtext" id="txtFollowUpDate" style="WIDTH: 80px; HEIGHT: 20px" tabIndex="7"
												type="text" maxLength="10" size="8" runat="server">&nbsp;Ref. Rejection 
											Id&nbsp;&nbsp; <INPUT class="inputtext" id="txtRefRejectionID" style="WIDTH: 74px; HEIGHT: 20px" tabIndex="8"
												readOnly type="text" maxLength="4" size="7" name="txtRefRejectionID" runat="server"></td>
									</tr>
									<tr>
										<td align="left">Follow Up Remarks</td>
										<td align="left"><textarea id="txtFollowUpRemarks" style="WIDTH: 266px; HEIGHT: 32px" tabIndex="9" rows="2"
												cols="30" runat="server"> </textarea></FONT>
										</td>
									</tr>
									<tr>
										<td>&nbsp;<INPUT id="hdnFollowupID" style="WIDTH: 8px; HEIGHT: 19px" type="hidden" size="1" runat="server"><INPUT id="hdnClientId" style="WIDTH: 8px; HEIGHT: 19px" type="hidden" size="1" name="Hidden1"
												runat="server"><INPUT id="hdnViewMode" style="WIDTH: 8px; HEIGHT: 19px" type="hidden" size="1" name="Hidden2"
												runat="server"><INPUT id="hdnLastModifiedOn" style="WIDTH: 8px; HEIGHT: 19px" type="hidden" size="1" name="Hidden2"
												runat="server"><INPUT id="hdnFrmSubOnload" style="WIDTH: 32px; HEIGHT: 19px" type="hidden" size="1" value="true"
												name="hdnFrmSubOnload" runat="server"><INPUT id="hdnCommandType" style="WIDTH: 32px; HEIGHT: 19px" type="hidden" size="1" value="Save"
												name="hdnFrmSubOnload" runat="server"></td>
										<td align="right"><INPUT id="hdnFollowupDate" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="hdnFollowupDate"
												runat="server"><INPUT class="inputbutton" id="cmdSaveFollowupDtls" style="WIDTH: 88px; HEIGHT: 20px" onclick="return cmdSaveFollowupDtls_OnClick();"
												tabIndex="10" type="submit" value="Save" name="cmdSaveFollowupDtls" runat="server">&nbsp;<INPUT class="inputbutton" id="cmdDelete" style="WIDTH: 88px; HEIGHT: 20px" onclick="return cmdDelete_OnClick();"
												tabIndex="11" type="submit" value="Delete" name="cmdDelete" runat="server">&nbsp;<INPUT class="inputbutton" id="cmdClearFollowupDtls" style="WIDTH: 88px; HEIGHT: 20px"
												onclick="return cmdClearFollowupDtls_OnClick();" tabIndex="12" type="button" value="New" name="Button1" runat="server" accessKey="n"></td>
									</tr>
								</table>
							</fieldset>
						</td>
						<td vAlign="top" align="left" width="45%">
							<fieldset id="fldsStopDispatchOfStmt" title="" style="HEIGHT: 105px" runat="server"><legend><input id="optStopDispatchOfStmt" onclick="optStopDispatchOfStmt_OnClick();" tabIndex="13"
										type="radio" name="RadioGroup" runat="server"> Stop Dispatch Of Statement</legend>
								<table id="tblStopDispatchOfStmt" width="100%">
									<tr>
										<td>Stop Dispatch Of Statement&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<INPUT id="chkPhysical" tabIndex="14" type="checkbox" name="chkPhysical" runat="server">
											Physaical&nbsp;&nbsp;&nbsp;<INPUT id="chkEmail" tabIndex="15" type="checkbox" name="chkEmail" runat="server">&nbsp;Email</td>
									</tr>
									<tr>
										<td align="right" height="35"></td>
									</tr>
									<tr>
										<td align="right"><INPUT class="inputbutton" id="cmdSaveDispatchDtls" style="WIDTH: 88px; HEIGHT: 20px" onclick="return cmdSaveDispatchDtls_OnClick();"
												tabIndex="16" type="submit" value="Save" name="cmdSaveDispatchDtls" runat="server">&nbsp;<INPUT class="inputbutton" id="cmdClearDispatchDtls" style="WIDTH: 88px; HEIGHT: 20px"
												onclick="" tabIndex="17" type="button" value="Clear" name="cmdClearDispatchDtls" runat="server">
										</td>
									</tr>
								</table>
							</fieldset>
						</td>
					</tr>
					<tr>
						<td align="right" colSpan="2"><INPUT class="inputbutton" id="cmdBack" style="WIDTH: 94px; HEIGHT: 20px" tabIndex="18"
								type="button" value="Back To Search" name="cmdBack" runat="server">&nbsp; 
							&nbsp;</td>
					<tr id="trStmtHistoryDetails" runat="server">
						<td colSpan="2"><asp:xml id="xmlUndeliveredStmtHistory" runat="server" TransformSource="css/UndeliveredStatementHistory.xslt"></asp:xml></td>
					</tr>
					<tr id="trFollowUpDtls" runat="server">
						<td colSpan="2"><asp:xml id="xmlFollowupDtls" runat="server" TransformSource="css/UndeliveredStmtFollowupDetails.xslt"></asp:xml></td>
					</tr>
				</table>
			</form>
		</DIV>
	</body>
</HTML>
