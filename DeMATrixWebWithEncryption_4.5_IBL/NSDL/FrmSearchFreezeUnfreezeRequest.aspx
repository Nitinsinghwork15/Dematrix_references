<%@ Page language="c#" Codebehind="FrmSearchFreezeUnfreezeRequest.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.FrmSearchFreezeUnfreezeRequest" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>FrmSearchFreezeUnfreezeRequest</title>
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
		document.all("ddlFreezeStatus").value="All";
		document.all("ddlBoStatus").value="0";
		document.all("txtClientIdFrom").value="";
		document.all("txtClientIdTo").value="";
		document.all("txtFeezeActivationDateFrom").value="dd/mm/yyyy";
		document.all("txtFeezeActivationDateTo").value="dd/mm/yyyy";
		document.all("txtRemark").value="";
		document.all("txtEntryOnFrom").value="dd/mm/yyyy";
		document.all("txtEntryOnTo").value="dd/mm/yyyy";
		document.all("hdnLastPage").value = "";
		}
 
		function SelectAll(bChkFlag)
		{   
			for (var i=0;i<document.all.length;i++)
			{	
				var e=document.all(i);
				if (e.name =='chkRequest')
				{	
					e.checked= bChkFlag;
					if(bChkFlag == true)
						iSelectionCount = iSelectionCount + 1;	
					else
						iSelectionCount = iSelectionCount - 1;	
				}
			}
			if(iSelectionCount > 0)
			{
				document.all("cmdAuthorize").disabled = false;
				document.all("cmdReject").disabled = false;
				document.all("cmdSRR").disabled = false;
			}
			else
			{
				document.all("cmdAuthorize").disabled = true;
				document.all("cmdReject").disabled = true;
				document.all("cmdSRR").disabled = true;
			}
			
		}
		
		function chkRequest_Onclick(iRequestID,bchkFlag)
		{
				if(bchkFlag == true)
					iSelectionCount = iSelectionCount + 1;	
				else
					iSelectionCount = iSelectionCount - 1;	
				if(iSelectionCount > 0)
				{
					document.all("cmdAuthorize").disabled = false;
					document.all("cmdReject").disabled = false;
					document.all("cmdSRR").disabled = false;
				}
				else
				{
					document.all("cmdAuthorize").disabled = true;
					document.all("cmdReject").disabled = true;
					document.all("cmdSRR").disabled = true;
				}
					
		}
		function addhandlers(f)
		{
			for(var i = 0; i < f.length; i++)
			{
				var e = f[i];      
			// Dates      
				if (e.name == "txtEntryOnFrom" ||e.name == "txtEntryOnTo" 
					||e.name == "txtFeezeActivationDateFrom"					
					||e.name == "txtFeezeActivationDateTo"	) 
				{        
					e.onkeydown = new Function("date_onkeydown();");	
				}        
				else if (e.name == "txtClientIdFrom" || e.name == "txtClientIdTo" )
				{        
					e.onkeypress = new Function ("eventHandler('NUMBER')") ;	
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
		function cmdAuthorizeReject_Click()
		{
		if (iSelectionCount == 0)
		{
			alert("Please Select Atleast one Record for Processing");
			return false;	
		}
		return true;
		}
		
		function cmdReject_onclick()
		{
			if((document.all("hdnRejReasonCode").value.length==0) || (document.all("hdnRejReasonCode").value =="0"))
			{
				alert("Please select Reason for Rejection");
				return false;
			}
			return cmdAuthorizeReject_Click();
		}
		function cmdViewModify_Click()
		{
		
			if (document.all("hdnRequestId").value=="")
			{
				alert("Please Select Record for Processing");
				return false;	
			}
			return true;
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
		
		function validateSearchFilter()
		{
		var retValCompare ;	 
		var sErrors="";
		var EntryDateFrom = document.all("txtEntryOnFrom").value ;
		var EntryDateTo = document.all("txtEntryOnTo").value ;
		var ActivationDateFrom = document.all("txtFeezeActivationDateFrom").value ;
		var ActivationDateTo = document.all("txtFeezeActivationDateTo").value ;
		if(document.all("txtEntryOnFrom").value != "dd/mm/yyyy" && (document.all("txtEntryOnTo").value != "dd/mm/yyyy"))
			{
				retValCompare = compareDates(EntryDateFrom,EntryDateTo);					
				if(retValCompare == false)
				{
				sErrors = sErrors  + "Entry Date from Can Not Be greater Than Entry Date To.\n";	
				}
			}
			if(document.all("txtFeezeActivationDateFrom").value != "dd/mm/yyyy" && (document.all("txtFeezeActivationDateTo").value != "dd/mm/yyyy"))
			{
				retValCompare = compareDates(ActivationDateFrom,ActivationDateTo);					
				if(retValCompare == false)
				{
				sErrors = sErrors  + "Activation Date from Can Not Be greater Than Activation Date To.\n";	
				}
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
				alert(sErrors);			
				return false;			
			}
		}
		
		function body_onload()
		{
			if (document.all("hdnProcessMode").value == "R")
			{
				document.all("cmdReject").style.display="inline";//reject
				document.all("cmdSRR").style.display="inline";//Rejreson
				document.all("cmdAuthorize").style.display="none";//Autho
				document.all("cmdModify").style.display="none";//modify
			}
			if (document.all("hdnProcessMode").value == "A")
			{
				document.all("cmdReject").style.display="none";//reject
				document.all("cmdSRR").style.display="none";//Rejreson
				document.all("cmdAuthorize").style.display="inline";//Autho
				document.all("cmdModify").style.display="inline";//modify
			}		
			if (document.all("hdncanReject").value == "Y" && (document.all("hdnProcessMode").value == "R" || document.all("hdnProcessMode").value == "V") )
			{
				document.all("cmdReject").style.display="inline";//reject
				document.all("cmdSRR").style.display="inline";//Rejreson
			}
			else
			{
				document.all("cmdReject").style.display="none";//reject
				document.all("cmdSRR").style.display="none";//Rejreson
			}
			if (document.all("hdncanRelease").value == "Y" && (document.all("hdnProcessMode").value == "A" || document.all("hdnProcessMode").value == "V") )
			{
				document.all("cmdAuthorize").style.display="inline";//Autho
			}
			else
			{
				document.all("cmdAuthorize").style.display="none";//Autho
			}
			
			if(document.all("hdnLastPage").value * 1 > 0)
			{
				document.all("trAuthoRejectButtonRow").style.display="block";
				document.all("trPaginationButton").style.display="block";
			}
			else
			{
				document.all("trAuthoRejectButtonRow").style.display="none";
				document.all("trPaginationButton").style.display="none";
			}

			document.all("cmdAuthorize").disabled = true;
			document.all("cmdReject").disabled = true;
			document.all("cmdModify").disabled = true;
			document.all("cmdSRR").disabled = true;
			
			if(document.all("lblMessage").innerText != "No Records Found" && document.all("lblMessage").innerText != "")
			{
				alert(document.all("lblMessage").innerText);
				document.all("lblMessage").innerText = "";
			}

			if(document.all("hdnLastPage").value * 1 == 0 && document.all("hdnLastPage").value != "")
			{
			 document.all("lblMessage").innerText = "No Records Found";
			}
			else
			{
				if(document.all("lblMessage").innerText == "No Records Found")
					document.all("lblMessage").innerText = "";
			}
			
			
			
		}
		</script>
	</HEAD>
	<body language="javascript" onload="InitializeMenuArea();addhandlers(document.all);body_onload();">
		<DIV style="Z-INDEX: 1; LEFT: 35px; VISIBILITY: visible; WIDTH: 96%; POSITION: absolute; TOP: 5px">
			<form id="FrmSearchFreezeUnfreezeRequest" method="post" runat="server">
				<TABLE id="pnlMain" cellSpacing="0" cellPadding="0" width="100%" border="0">
					<TR>
						<TD><asp:label id="lblTitle" runat="server" Width="328px" CssClass="pageTitle"></asp:label></B></TD>
					</TR>
					<TR>
						<TD><asp:label id="lblMessage" runat="server" ForeColor="Red" Height="20px"></asp:label></TD>
					</TR>
					<TR vAlign="top">
						<TD>
							<table width="100%">
								<tr>
									<TD>
										<TABLE width="100%">
											<TR>
												<TD>Freeze Status
												</TD>
												<TD><SELECT id="ddlFreezeStatus" style="WIDTH: 160px" name="ddlFreezeStatus" runat="server">
														<OPTION value="All" selected>All</OPTION>
														<OPTION value="A">Active</OPTION>
														<OPTION value="C">Closed</OPTION>
													</SELECT><INPUT id="hdnRequestType" style="WIDTH: 24px; HEIGHT: 19px" type="hidden" size="1" name="hdnRequestType"
														runat="server"><INPUT id="hdnProcessMode" style="WIDTH: 24px; HEIGHT: 19px" type="hidden" size="1" name="hdnProcessMode"
														runat="server">&nbsp; <INPUT id="hdnRejReasonCode" style="WIDTH: 10px; HEIGHT: 19px" type="hidden" size="1" name="hdnRejReasonCode"
														runat="server"> <INPUT id="hdnRequestId" style="WIDTH: 24px; HEIGHT: 19px" type="hidden" size="1" name="hdnRequestId"
														runat="server"> <INPUT id="hdnCurrentPage" style="WIDTH: 24px; HEIGHT: 19px" type="hidden" size="1" value="1"
														name="hdnRequestId" runat="server"><INPUT id="hdnLastPage" style="WIDTH: 24px; HEIGHT: 19px" type="hidden" size="1" name="hdnRequestId"
														runat="server"> <INPUT id="hdncanRelease" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="hdncanRelease"
														runat="server"><INPUT id="hdncanReject" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="hdncanReject"
														runat="server">
												</TD>
												<TD>Client Id From
												</TD>
												<TD><INPUT id="txtClientIdFrom" style="WIDTH: 91px; HEIGHT: 20px" tabIndex="0" type="text"
														maxLength="8" name="txtClientIdFrom" runat="server" onblur="CopyTo(this.value,'txtClientIdTo')">&nbsp;To&nbsp;<INPUT id="txtClientIdTo" style="WIDTH: 91px; HEIGHT: 20px" tabIndex="0" type="text" maxLength="8"
														name="txtClientIdTo" runat="server">
												</TD>
											</TR>
											<TR>
												<TD style="HEIGHT: 23px">BO Status
												</TD>
												<TD style="HEIGHT: 23px">
													<SELECT id="ddlBoStatus" style="WIDTH: 160px" runat="server">
														<OPTION value="0" selected>All</OPTION>
														<OPTION value="1001">Captured at BO</OPTION>
														<OPTION value="1002">Released at BO</OPTION>
														<OPTION value="1013">Rejected at BO</OPTION>
													</SELECT></TD>
												<td style="HEIGHT: 23px">Entry On
												</td>
												<td style="HEIGHT: 23px">
													<INPUT class="inputtext" id="txtEntryOnFrom" style="WIDTH: 91px; HEIGHT: 20px" tabIndex="0"
														type="text" maxLength="10" value="dd/mm/yyyy" name="txtEntryOnFrom" runat="server">
													To&nbsp;<INPUT id="txtEntryOnTo" style="WIDTH: 91px; HEIGHT: 20px" tabIndex="0" type="text" maxLength="10"
														value="dd/mm/yyyy" name="txtEntryOnTo" runat="server">
												</td>
											</TR>
											<tr>
												<TD>Remark</TD>
												<TD><INPUT id="txtRemark" style="WIDTH: 260px; HEIGHT: 20px" tabIndex="0" type="text" name="txtRemark"
														runat="server"></TD>
												<td>Freeze Activation Date
												</td>
												<td><INPUT id="txtFeezeActivationDateFrom" style="WIDTH: 91px; HEIGHT: 20px" tabIndex="0" type="text"
														maxLength="10" value="dd/mm/yyyy" name="txtFeezeActivationDateFrom" runat="server">&nbsp;To
													<INPUT id="txtFeezeActivationDateTo" style="WIDTH: 91px; HEIGHT: 20px" tabIndex="0" type="text"
														maxLength="10" value="dd/mm/yyyy" name="txtFeezeActivationDateTo" runat="server">
												</td>
											</tr>
											<tr>
												<TD></TD>
												<TD></TD>
												<td align="right" colSpan="2"><INPUT class="inputButton" id="cmdSearch" style="WIDTH: 80px; HEIGHT: 20px" type="submit"
														onclick="return validateSearchFilter();" value="Search" name="cmdSearch" runat="server" accessKey="e">&nbsp;<INPUT class="inputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" onclick="ClearDetails();"
														type="button" value="Clear" name="cmdClear" accessKey="c"> &nbsp;<INPUT class="inputButton" id="cmdViewReport" style="WIDTH: 80px; HEIGHT: 20px" type="submit" value="View Report" name="cmdViewReport" runat="server" visible="False">
												</td>
												<td></td>
											</tr>
										</TABLE>
									</TD>
								</tr>
							</table>
						</TD>
					</TR>
					<TR id="trAuthoRejectButtonRow">
						<TD><INPUT class="inputButton" id="cmdView" style="WIDTH: 80px; HEIGHT: 20px" type="submit"
								value="View" name="cmdView" onclick="return cmdViewModify_Click();" runat="server"
								accessKey="v">&nbsp;<INPUT class="inputButton" id="cmdModify" style="WIDTH: 80px; HEIGHT: 20px" type="submit"
								value="Modify" name="cmdModify" runat="server" accessKey="m">&nbsp;<INPUT class="inputButton" id="cmdAuthorize" onclick="return cmdAuthorizeReject_Click();"
								style="DISPLAY: none; WIDTH: 80px; HEIGHT: 20px" type="submit" value="Authorize" name="cmdAuthorize" runat="server">&nbsp;<INPUT class="inputButton" id="cmdSRR" style="DISPLAY: none; WIDTH: 152px; HEIGHT: 20px"
								type="submit" onclick="return cmdSetRejectionReason_onclick();" value="Select Rejection Reason" name="cmdSRR">&nbsp;<INPUT class="inputButton" id="cmdReject" onclick="return cmdReject_onclick();"
								style="DISPLAY: none; WIDTH: 80px; HEIGHT: 20px" type="submit" value="Reject" name="cmdReject" runat="server"></TD>
					</TR>
					<TR id="trPaginationButton">
						<TD><INPUT class="inputButton" id="cmdFirst" style="WIDTH: 20px; HEIGHT: 20px" disabled type="button"
								value="<<" name="cmdFirst" runat="server"><INPUT class="inputButton" id="cmdPrev" style="WIDTH: 20px; HEIGHT: 20px" disabled type="button"
								value="<" name="cmdFirst" runat="server">
							<asp:label id="lblPageDetails" runat="server" Width="130px"></asp:label><INPUT class="inputButton" id="cmdNext" style="WIDTH: 20px; HEIGHT: 20px" disabled type="button"
								value=">" name="cmdNext" runat="server"><INPUT class="inputButton" id="cmdLast" style="WIDTH: 20px; HEIGHT: 20px" disabled type="button"
								value=">>" name="cmdLast" runat="server">&nbsp;
							<asp:label id="lblTotalRecords" runat="server" Width="144px"></asp:label></TD>
					</TR>
					<tr>
						<td><asp:xml id="XmlFreezeUnFreeze" Runat="server" TransformSource="css/FreezeUnfreeze.xslt"></asp:xml></td>
					</tr>
				</TABLE>
				</TD></TR></TABLE></form>
		</DIV>
		<div id="DivToggleErros" style="DISPLAY: none; Z-INDEX: 102; LEFT: 550px; COLOR: #ff0033; POSITION: absolute; TOP: 5px; BACKGROUND-COLOR: gainsboro"
			runat="server"><span id="s1" style="CURSOR: hand" onclick="HideErrors();" runat="server"><u>Hide 
					Messages</u></span>
		</div>
		<div id="divErrors" style="DISPLAY: none; Z-INDEX: 102; LEFT: 550px; COLOR: #ff0033; POSITION: absolute; TOP: 18px; BACKGROUND-COLOR: gainsboro"
			runat="server"></SPAN></div>
	</body>
</HTML>
