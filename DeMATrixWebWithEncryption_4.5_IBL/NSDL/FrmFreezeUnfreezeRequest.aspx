<%@ Page language="c#" Codebehind="FrmFreezeUnfreezeRequest.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.FrmFreezeUnfreezeRequest" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
  <HEAD>
		<title>FrmFreezeUnfreezeRequest</title>
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<script language="Javascript">
		function ClearDetails()
		{
		document.all("hdnRequestId").value="";
		document.all("txtClientId").value="";
		document.all("txtFirstHolder").value="";
		document.all("txtSecondHolder").value="";
		document.all("txtThirdHolder").value="";
		document.all("txtFreezeRequestId").value="";
		document.all("txtFreezeActivationDate").value="dd/mm/yyyy";
		document.all("txtExpiryDate").value="dd/mm/yyyy";
		document.all("txtRemark").value="";
		document.all("txtFreezeStatus").value="";
		document.all("txtFreezeRequestStatus").value="";
		document.all("txtEntryByOn").value="";
		document.all("txtAuthoriseByOn").value="";
		document.all("txtUnFreezeRequestId").value="";
		document.all("txtUnfreezeActivationDate").value="dd/mm/yyyy";
		document.all("txtUnfreezeRemarks").value="";
		document.all("txtUnFreezeRequesStatus").value="";
		document.all("txtUnfreezeEntryByOn").value="";
		document.all("txtUnfreezeAuthoByOn").value="";
		}
		function addhandlers(f)
		{
			for(var i = 0; i < f.length; i++)
			{
				var e = f[i];      
			// Dates      
				if (e.name == "txtFreezeActivationDate" ||e.name == "txtExpiryDate" ||e.name == "txtUnfreezeActivationDate") 
				{        
					e.onkeydown = new Function("date_onkeydown();");	
				}        
				else if (e.name == "txtClientId" || e.name == "txtFreezeRequestId" || e.name == "txtUnFreezeRequestId" )
				{        
					e.onkeypress = new Function ("eventHandler('NUMBER')") ;	
				} 
				else 
				{        
					e.onkeypress = new Function ("eventHandler('STRING')") ;	
				}   	   
			}  
		 return true ;
		}
		function HideErrors()
		{
			if(document.all("divErrors").style.display=="block")
			{
			document.all("divErrors").style.display="none";
			document.all("divErrors").style.visibility="hidden";
			document.all("s1").innerText="Show Messages";
			
			}
			else
			{
			document.all("divErrors").style.display="block";
			document.all("divErrors").style.visibility="visible";
			document.all("s1").innerText="Hide Messages";
			}
		}
	
		function cmdClientSearch_onClick()
		{
			var retVal; 
			var oArg = new Object();

			retVal = window.showModalDialog("FrameBOClientHelpList.htm",oArg); 
			if(retVal != null)
			{
				document.all("txtClientId").value=retVal.ClientId;
				document.getElementById("txtFirstHolder").value  = retVal.FirstHolderName	;		
				document.getElementById("txtSecondHolder").value  = retVal.SecondHolderName	;
				document.getElementById("txtThirdHolder").value  = retVal.ThirdHolderName	;
			}
		}
		function cmdBulkUpload_onclick()
		{
		    var retVal;
		    var oArg = new Object();
		    retVal = window.showModalDialog("FrameBulkUpload.html", oArg, "dialogHeight:250px;dialogWidth:850px");
		    if (retVal != null)
		    {

		    }
		}
		function body_onload()
		{
		if(document.all("txtRejectionReason").value=="")
		    document.all("RejectionReason").style.display ="none";
		    if(document.all("txtRejectionReasonUnFreeze").value=="")
		    document.all("RejectionReasonUnFreeze").style.display ="none";
			var businessdate = window.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;
			document.all("cmdGetFreezeDetails").style.display="none";
			if (document.all("hdnRequestType").value == "F")
			{
				document.all("pnlUnFreezeDetails").style.display="none";
				document.getElementById("lblTitle").innerText = "Back Office Level Freeze Request";
				if(document.all("txtFreezeActivationDate").value == "dd/mm/yyyy")
						document.all("txtFreezeActivationDate").value = businessdate;
			}
			if (document.all("hdnRequestType").value == "U")
			{
				document.getElementById("lblTitle").innerText = "Back Office Level Unfreeze Request";
				document.all("pnlUnFreezeDetails").style.display="block";
				
				if(document.all("txtFreezeRequestId").value != "")
				{
					document.all("pnlFreezeDetails").style.display="block";
					document.all("pnlUnFreezeDetails").style.display="block";
					document.all("trCmdButtonRow").style.display="block";
					document.all("txtUnfreezeActivationDate").focus();  
					
					if(document.all("txtUnfreezeActivationDate").value == "dd/mm/yyyy")
						document.all("txtUnfreezeActivationDate").value = businessdate;
				}
				else
				{
					document.all("pnlFreezeDetails").style.display="none";
					document.all("pnlUnFreezeDetails").style.display="none";
					document.all("cmdGetFreezeDetails").style.display="inline";
					document.all("trCmdButtonRow").style.display="none";
				}
				
			}
			if (document.all("hdnProcessMode").value == "C")
			{
				if(document.all("hdnRequestId").value == "")
				{
				document.all("cmdSave").style.display="inline";//save
				}
				else
				{
				document.all("cmdUpdate").style.display="inline";//update
				}
			}
			if (document.all("hdnProcessMode").value == "M")
			{
				document.all("cmdSave").style.display="none";//save
				document.all("cmdUpdate").style.display="inline";//update
				document.all("cmdAuthorize").style.display="none";//back
				document.all("cmdReject").style.display="none";//reject
				document.all("cmdSRR").style.display="none";//Rejreson
				document.all("cmdBack").style.display="inline";//back
			}
			
			
			if(document.all("hdnNavigationMode").value == "Search") 
			{
				if (document.all("hdnProcessMode").value == "V")
				{
					document.all("cmdBack").style.display="inline";//back
					document.all("cmdNew").style.display="none";
				}
				if (document.all("hdncanReject").value == "Y" && document.all("hdnProcessMode").value != "M")
				{
					document.all("cmdBack").style.display="inline";//back
					document.all("cmdReject").style.display="inline";//reject
					document.all("cmdSRR").style.display="inline";//Rejreson
				}
				
				if (document.all("hdncanRelease").value == "Y" && document.all("hdnProcessMode").value != "M")
				{
					document.all("cmdBack").style.display="inline";//back
					document.all("cmdAuthorize").style.display="inline";//Autho
				}
				
				if(document.all("hdnBostatus").value != "1001")
				{
					document.all("cmdAuthorize").style.display="none";//back
					document.all("cmdReject").style.display="none";//reject
					document.all("cmdSRR").style.display="none";//Rejreson
				}
				
				if (document.all("hdnProcessMode").value == "V" || document.all("hdnBostatus").value != "1001")
				{
					document.all("txtClientId").readOnly= "readOnly";
					document.all("txtFreezeActivationDate").readOnly= "readOnly";
					document.all("txtExpiryDate").readOnly= "readOnly";
					document.all("txtRemark").readOnly= "readOnly";
					document.all("txtUnfreezeActivationDate").readOnly= "readOnly";
					document.all("txtUnfreezeRemarks").readOnly= "readOnly";
					document.all("cmdClientSearch").disabled = true; 
				}
				
			}
			if(document.all("lblMessage").innerText != "")
			{
					alert(document.all("lblMessage").innerText);
					document.all("lblMessage").innerText = "";
			}
		}
		
		function cmdSetRejectionReason_onclick()
		{	
				var rejectionReasonCode ; 		
				var retVal ; 				
				
				var instCode;
				if(document.all("hdnRequestType").value=="F")
					instCode="FR";
				else
					instCode="UF";
			
				rejReasonCode  = document.all("hdnRejReasonCode").value ;
				var oArg = new Object();		 
				oArg.rejReasonCode  = rejReasonCode ;				
				oArg.InstructionCode  = instCode;
				var retVal = window.showModalDialog("../nsdl/Frame_INST_RejectionReason.htm",oArg,			"dialogWidth:450px;dialogHeight:400px");			
				if(retVal == null)
				{	
					
					if(document.all("hdnRejReasonCode").length!=0)
						document.all("hdnRejReasonCode").value ="0";
					return false;
				}
				else 
				{
					document.all("hdnRejReasonCode").value = retVal;									
					return false;
				}
		} 
		
		function ValidateInputForm()
		{
			var sErrors="";
			
			var businessdate = window.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;
			
			if(document.all("txtClientId").value.length != 8 )
				sErrors = sErrors +"<LI>" + "Invalid Client Id, must be of 8 digit";
			if(document.all("hdnRequestType").value == "F")
			{ 
				if(document.all("txtFreezeActivationDate").value == "dd/mm/yyyy")
					sErrors = sErrors +"<LI>" + "Missing Field Freeze Activation Date";
					
				if(document.all("txtRemark").value.length == 0)
					sErrors = sErrors +"<LI>" + "Missing Field Freeze Remarks";
			}
			
			if(document.all("hdnRequestType").value == "U")
			{ 
				if(document.all("txtUnfreezeActivationDate").value == "dd/mm/yyyy")
					sErrors = sErrors +"<LI>" + "Missing Field Unfreeze Activation Date";
					
				if(document.all("txtUnfreezeRemarks").value.length == 0)
					sErrors = sErrors +"<LI>" + "Missing Field Unfreeze Remarks";
			}
			
			if(sErrors=="")
			{
				document.all("divErrors").innerHTML =  sErrors;
				document.all("divErrors").style.display="none";
				document.all("divErrors").style.visibility="hidden";
				
				document.all("DivToggleErros").style.display="none";
				document.all("DivToggleErros").style.visibility="hidden";
				return true;
			}
			else
			{
				document.all("divErrors").innerHTML =  sErrors;
				document.all("divErrors").style.display="block";
				document.all("divErrors").style.visibility="visible";
				
				document.all("DivToggleErros").style.display="block";
				document.all("DivToggleErros").style.visibility="visible";
				return false;			
			}	
		}
		
		</script>
</HEAD>
	<body language="javascript" onload="InitializeMenuArea();addhandlers(document.all);body_onload()">
		<DIV style="Z-INDEX: 101; LEFT: 50px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 10px">
			<form id="FrmFreezeUnfreezeRequest" method="post" runat="server">
				<TABLE id="pnlMain" cellSpacing="0" cellPadding="0" width="100%" border="0">
					<TR>
						<TD><asp:label id="lblTitle" runat="server" CssClass="pageTitle" Width="328px"></asp:label></B></TD>
					</TR>
					<TR>
						<TD><asp:label id="lblMessage" runat="server" ForeColor="Red" Height="20px"></asp:label></TD>
					</TR>
					<TR vAlign="top">
						<TD>
							<table width="100%">
								<tr>
									<td>
										<table id="pnlClientDetails" width="100%">
											<tr>
												<td width="18%">Client Id</td>
												<TD width="40%"><INPUT class="inputtext" id="txtClientId" style="WIDTH: 91px; HEIGHT: 20px" tabIndex="0"
														type="text" maxLength="8" name="txtClientId" runat="server">&nbsp;<BUTTON class="inputbutton" id="cmdClientSearch" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdClientSearch_onClick();"
														type="button" runat="server" value="Save">...</BUTTON>&nbsp;<span style="COLOR: red">*</span>&nbsp;<INPUT class="inputButton" id="cmdGetFreezeDetails" style="WIDTH: 144px; HEIGHT: 20px"
														accessKey="g" type="submit" value="Get Freeze Details" name="cmdGetFreezeDetails" runat="server" >&nbsp;<INPUT class="inputButton" id="cmdBulkUpload" style="WIDTH: 144px; HEIGHT: 20px"
													type="submit" name="cmdBulkUpload" runat="server" value="Bulk Upload" onclick="cmdBulkUpload_onclick();" ></TD>
												<td></td>
												<td></td>
											</tr>
											<tr>
												<td>First Holder Name</td>
												<td><INPUT class="inputtext" id="txtFirstHolder" style="WIDTH: 344px; HEIGHT: 20px" tabIndex="0"
														readOnly type="text" size="52" name="txtFirstHolder" runat="server"><INPUT id="hdnRejReasonCode" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" size="1" name="Hidden1"
														runat="server"><INPUT id="hdnRequestType" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" runat="server"><INPUT id="hdnProcessMode" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" runat="server"><INPUT id="hdnRequestId" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" runat="server"><INPUT id="hdncanRelease" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="hdncanRelease"
														runat="server"><INPUT id="hdncanReject" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="hdncanReject"
														runat="server"><INPUT id="hdnNavigationMode" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1"
														name="hdnNavigationMode" runat="server"><INPUT id="hdnBostatus" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="hdnBostatus"
														runat="server"></td>
												<td></td>
												<td></td>
											</tr>
											<tr>
												<td style=" HEIGHT: 23px">Second Holder Name</td>
												<td style="HEIGHT: 23px"><INPUT class="inputtext" id="txtSecondHolder" style="WIDTH: 344px; HEIGHT: 20px" tabIndex="0"
														readOnly type="text" size="52" name="txtSecondHolder" runat="server"></td>
												<td style="HEIGHT: 23px"></td>
												<td style="HEIGHT: 23px"></td>
											</tr>
											<TR>
												<TD>Third Holder Name</TD>
												<TD><INPUT class="inputtext" id="txtThirdHolder" style="WIDTH: 344px; HEIGHT: 20px" tabIndex="0"
														readOnly type="text" size="52" name="txtThirdHolder" runat="server"></TD>
												<TD></TD>
												<TD></TD>
											</TR>
										</table>
									</td>
								</tr>
								<tr>
									<td>
										<table id="pnlFreezeDetails" width="100%">
											<tr>
												<td colSpan="4"><asp:label id="Label1" runat="server" CssClass="pageTitle" Width="413px" Font-Bold="True" Font-Size="X-Small">Freeze Details</asp:label></td>
											</tr>
											<TR>
												<TD width="18%">Freeze Request ID</TD>
												<TD width="40%"><INPUT class="inputtext" id="txtFreezeRequestId" style="WIDTH: 91px; HEIGHT: 20px" readOnly type="text" maxLength="8" size="9" name="txtEntryByOn" runat="server" Height="20px" WIDTH="271px"></TD>
												<TD width="18%">Freeze Status</TD>
												<TD><INPUT class="InputText" id="txtFreezeStatus" style="WIDTH: 91px; HEIGHT: 20px" readOnly type="text" name="txtFreezeStatus" runat="server" Height="20px" WIDTH="271px"></TD>
											</TR>
											<tr>
												<td>Freeze Activation Date</td>
												<td><INPUT class="inputtext" id="txtFreezeActivationDate" style="WIDTH: 91px; HEIGHT: 20px"
														tabIndex="1" type="text" maxLength="10" value="dd/mm/yyyy" name="txtFreezeActivationDate"
														runat="server"> <span style="COLOR: red">*</span></td>
												<TD widht="20%">Request Status</TD>
												<td><INPUT class="inputtext" id="txtFreezeRequestStatus" style="WIDTH: 192px; HEIGHT: 20px"
														readOnly type="text" size="26" name="txtEntryByOn" runat="server" Height="20px" WIDTH="271px"></td>
											</tr>
											<TR>
												<TD>Freeze Expiry Date</TD>
												<TD><INPUT class="inputtext" id="txtExpiryDate" style="WIDTH: 91px; HEIGHT: 20px" tabIndex="1"
														type="text" maxLength="10" name="txtExpiryDate" runat="server" value="dd/mm/yyyy"></TD>
												<TD>Entry By/On</TD>
												<TD><INPUT class="inputtext" id="txtEntryByOn" style="WIDTH: 192px; HEIGHT: 20px" readOnly type="text" name="txtEntryByOn" runat="server" Height="20px" WIDTH="271px"></TD>
											</TR>
											<tr>
												<td>Remark</td>
												<td><INPUT class="InputText" id="txtRemark" style="WIDTH: 344px; HEIGHT: 20px" tabIndex="3"
														type="text" size="54" name="txtRemark" runat="server" Height="20px" WIDTH="271px"><span style="COLOR: red">*</span></td>
												<td>Authorize By/On</td>
												<td><INPUT class="InputText" id="txtAuthoriseByOn" style="WIDTH: 192px; HEIGHT: 20px" readOnly type="text" name="txtAuthoriseByOn" runat="server" Height="20px" WIDTH="271px"></td>
											</tr>
											<tr id="RejectionReason">
												<td>Rejection Reason</td>
												<td><INPUT class="InputText" id="txtRejectionReason" style="WIDTH: 344px; HEIGHT: 20px" tabIndex="3"
														readOnly type="text" size="54" name="txtRemark" runat="server" Height="20px" WIDTH="271px"></td>
												<td></td>
												<td></td>
											</tr>
											<TR>
												<TD></TD>
												<TD></TD>
												<TD></TD>
												<TD></TD>
											</TR>
										</table>
									</td>
								</tr>
								<TR>
									<TD>
										<TABLE id="pnlUnFreezeDetails" width="100%">
											<tr>
												<td colSpan="4"><asp:label id="Label2" runat="server" CssClass="pageTitle" Width="413px" Font-Bold="True" Font-Size="X-Small"> Unfreeze Details</asp:label></td>
											</tr>
											<TR>
												<TD width="18%">Unfreeze Request ID</TD>
												<TD width="40%"><INPUT class="inputtext" id="txtUnFreezeRequestId" style="WIDTH: 91px; HEIGHT: 20px" readOnly type="text" name="txtEntryByOn" runat="server" Height="20px" WIDTH="271px"></TD>
												<TD width="18%">Unfreeze Request Status</TD>
												<TD><INPUT class="inputtext" id="txtUnFreezeRequesStatus" style="WIDTH: 192px; HEIGHT: 20px"
														readOnly type="text" name="txtEntryByOn" runat="server" Height="20px" WIDTH="271px"></TD>
											</TR>
											<TR>
												<TD>Unfreeze Activation Date</TD>
												<TD><INPUT class="inputtext" id="txtUnfreezeActivationDate" style="WIDTH: 91px; HEIGHT: 20px"
														tabIndex="0" type="text" maxLength="10" value="dd/mm/yyyy" name="txtUnfreezeActivationDate"
														runat="server"></TD>
												<TD>Entry By/On</TD>
												<TD><INPUT class="inputtext" id="txtUnfreezeEntryByOn" style="WIDTH: 192px; HEIGHT: 20px" readOnly type="text" name="txtEntryByOn" runat="server" Height="20px" WIDTH="271px"></TD>
											</TR>
											<TR>
												<TD>Unfreeze Remarks</TD>
												<TD><INPUT class="inputtext" id="txtUnfreezeRemarks" style="WIDTH: 344px; HEIGHT: 20px" type="text"
														name="txtUnfreezeRemarks" runat="server" Height="20px" WIDTH="271px"> <span style="COLOR: red">
														*</span></TD>
												<TD>Authorize By/On</TD>
												<TD><INPUT class="InputText" id="txtUnfreezeAuthoByOn" style="WIDTH: 192px; HEIGHT: 20px" readOnly type="text" name="txtAuthoriseByOn" runat="server" Height="20px" WIDTH="271px"></TD>
											</TR>
              <TR id="RejectionReasonUnFreeze">
                <TD>Rejection Reason</TD>
                <TD><INPUT class=InputText id=txtRejectionReasonUnFreeze 
                  style="WIDTH: 344px; HEIGHT: 20px" tabIndex=3 readOnly 
                  type=text size=54 name=txtRemark runat="server" Height="20px" 
                  WIDTH="271px"></TD>
                <TD></TD>
                <TD></TD></TR>
											<TR>
												<TD></TD>
												<TD></TD>
												<TD></TD>
												<TD></TD>
											</TR>
										</TABLE>
									</TD>
								</TR>
								<tr>
									<td id="trCmdButtonRow" align="right"><INPUT class="inputButton" id="cmdSave" style="DISPLAY: none; WIDTH: 80px; HEIGHT: 20px"
											accessKey="s" onclick="return ValidateInputForm();" type="submit" value="Save" name="cmdSave" runat="server"><INPUT class="inputButton" id="cmdUpdate" style="DISPLAY: none; WIDTH: 80px; HEIGHT: 20px"
											accessKey="u" onclick="return ValidateInputForm();" type="submit" value="Update" name="cmdUpdate" runat="server">&nbsp;<INPUT class="inputButton" id="cmdAuthorize" style="DISPLAY: none; WIDTH: 80px; HEIGHT: 20px"
											type="submit" value="Authorize" name="cmdAuthorize" runat="server">&nbsp;<INPUT class="inputButton" id="cmdSRR" onclick="return cmdSetRejectionReason_onclick();"
											style="DISPLAY: none; WIDTH: 152px; HEIGHT: 20px" type="button" value="Select Rejection Reason" name="cmdSRR">&nbsp;<INPUT class="inputButton" id="cmdReject" style="DISPLAY: none; WIDTH: 80px; HEIGHT: 20px"
											type="submit" value="Reject" name="cmdReject" runat="server"><INPUT class="inputButton" id="cmdNew" style="WIDTH: 80px; HEIGHT: 20px" accessKey="n"
											onclick="ClearDetails();" type="submit" value="New" name="cmdNew"><INPUT class="inputButton" id="cmdBack" style="DISPLAY: none; WIDTH: 80px; HEIGHT: 20px"
											accessKey="b" type="submit" value="Back" name="cmdBack" runat="server"></td>
								</tr>
							</table>
						</TD>
					</TR>
				</TABLE>
			</form>
		</DIV>
		<div id="DivToggleErros" style="DISPLAY: none; Z-INDEX: 102; LEFT: 550px; COLOR: #ff0033; POSITION: absolute; TOP: 5px; BACKGROUND-COLOR: gainsboro"
			runat="server"><span id="s1" style="CURSOR: hand" onclick="HideErrors();" runat="server"><u>Hide 
					Messages</u></span>
		</div>
		<div id="divErrors" style="DISPLAY: none; Z-INDEX: 102; LEFT: 550px; COLOR: #ff0033; POSITION: absolute; TOP: 18px; BACKGROUND-COLOR: gainsboro"
			runat="server"></SPAN></div>
	</body>
</HTML>
