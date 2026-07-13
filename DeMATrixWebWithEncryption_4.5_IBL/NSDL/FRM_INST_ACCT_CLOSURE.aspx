<%@ Page language="c#" Codebehind="FRM_INST_ACCT_CLOSURE.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.FRM_INST_ACCT_CLOSURE" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>FRM_INST_ACCT_CLOSURE</title>
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/tabsheet.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/IndividualAccnt.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<SCRIPT>
		
		function bodyonload()
		{
			
			var businessdate = window.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;
			document.all("txtBusinessDate").value = businessdate ;
			document.all("txtEntryOnFrm").value = businessdate ;
			document.all("txtEntryOnTo").value = businessdate ;
		}
		function clearSearch()
		{
			document.all("txtFromClientId").value="";
			document.all("txtToClientId").value="";
			document.all("txtInstIdFrom").value="";
			document.all("txtInstIdTo").value="";
			var businessdate = window.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;
			//document.all("lstSearchBOStatus").value="";
			//document.all("lstSearchBeneficiaryStatus").value="";
			document.all("txtEntryOnFrm").value=businessdate;
			document.all("txtEntryOnTo").value=businessdate;
			
		}
		function searchClient()
		{
			var retVal; 
			var oArg = null;
			//oArg.AcctType="CM";

			retVal = window.showModalDialog("FrameBOClientHelpList.htm",oArg); 
			if(retVal != null)
			{
				document.all("txtClientId").value=retVal.ClientId;
				document.all("txtClientName").value=retVal.FirstHolderName;;
			}
		}
		
		function cmdSearch_onClick()
		{
		
			if ((document.all("txtEntryOnFrm").value != "dd/mm/yyyy") && (document.all("txtEntryOnTo").value == "dd/mm/yyyy"))
			{
				alert("Please Enter To Date");
				return false;
			}
			
			if ((document.all("txtEntryOnFrm").value == "dd/mm/yyyy") && (document.all("txtEntryOnTo").value != "dd/mm/yyyy"))
			{
				alert("Please Enter From Date");
				return false;
			}
			
			if (document.all("txtFromClientId").value != "" && document.all("txtToClientId").value =="")
			{
			  alert("Please Enter To Client Id");
			  return false;
			}
			
			if (document.all("txtFromClientId").value == "" && document.all("txtToClientId").value !="")
			{
			  alert("Please Enter From Client Id");
			  return false;
			}
			
			if (document.all("txtInstIdFrom").value == "" && document.all("txtInstIdTo").value !="")
			{
			  alert("Please Enter From Closure ");
			  return false;
			}
			if (document.all("txtInstIdFrom").value != "" && document.all("txtInstIdTo").value =="")
			{
			  alert("Please Enter To Closure ");
			  return false;
			}
			return true;
		}
	
		function validateForm()
		{
		var sErrors="";
		if(document.all("txtClientId").value.length==0)
			sErrors = sErrors +"<LI>" + "Required : Client Id";
			
		if(document.all("txtClientId").value.length < 8)
			sErrors = sErrors +"<LI>" + "Client Id should not be less than 8 digit.";
 
		if(document.all("txtAcctClosureReason").value.length==0)
		sErrors = sErrors +"<LI>" + "Required : Account Closure Reason";
	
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
			document.all("divErrors").innerHTML = sErrors;
			document.all("divErrors").style.display="block";
			document.all("divErrors").style.visibility="visible";
			document.all("DivToggleErros").style.display="block";
			document.all("DivToggleErros").style.visibility="visible";		
			return false;			
		}	
	  }	
			function cmdSetRejectionReason_onclick()
		{	
		var rejectionReasonCode ; 		
		var retVal ; 				
		var currInstId =  document.all("txtInstId").value;
		//var instCode = currInstId.substring(0,1);
		//alert("Inst Code Is:"+instCode);
		
		var instCode ;
		if(document.all("optRemat").checked==true)
			instCode="B";
		else
			instCode="W";
		rejReasonCode  = document.all("hdnRejectionCode").value ;
		
		var oArg = new Object();		 
		oArg.rejReasonCode  = rejReasonCode ;				
		oArg.InstructionCode  = instCode;
		var retVal = window.showModalDialog("../nsdl/Frame_INST_RejectionReason.htm",oArg,"dialogWidth:450px;dialogHeight:400px");			
		if(retVal == null)
		{	
			if(document.all("hdnRejectionCode").length!=0)
				document.all("hdnRejectionCode").value ="0";
			return;
		}
		else 
		{
			document.all("hdnRejectionCode").value = retVal;									
			return ;
		}
	} 
		
		function clearDetails()
		{
			document.all("txtClientId").value="";
			document.all("txtClientName").value="";
			//document.all("lstBeneficiaryStatus").value="";
			document.all("txtAcctClosureReason").value="";
			document.all("txtUserRemark").value="";
			document.all("txtBOStatus").value="";
			document.all("txtBusinessDate").value= "dd/mm/yyyy";
		}
		function HideErrors()
		{
			if(document.all("divErrors").style.display=="block")
			{
			document.all("divErrors").style.display="none";
			document.all("divErrors").style.visibility="hidden";
			document.all("s1").innerText="Show Errors";
			}
			else
			{	
			document.all("divErrors").style.display="block";
			document.all("divErrors").style.visibility="visible";
			document.all("s1").innerText="Hide Errors ";
			}
		}	
		
		function CancelInst()
		{
		  		/*if(document.all("hdnRejectionCode").value == "0")
		  		 {
		  		  alert("Please select Rejection Reason");
		  		  return false
		  		 }
		  		 else */
		  		 return true;
		}
		
		function RejectInst()
		{
		  	/*	if(document.all("hdnRejectionCode").value == "0")
		  		 {
		  		  alert("Please select Rejection Reason");
		  		  return false;
		  		 }
		  		 else */
		  		  return true;
		}
		
		function addhandlers(f)
		{
			for(var i = 0; i < f.length; i++)
			{	
				var e = f[i];             
		
			 	if ((e.name == "txtBusinessDate")||
			 		(e.name == "txtEntryOnFrm")||
			 		(e.name == "txtEntryOnTo"))
				{        
					e.onkeydown = new Function("date_onkeydown();");
					continue;				
				}        
				// numbers         
				else if( (e.name == "txtClientId")||
				 (e.name == "txtFromClientId")||
				  (e.name == "txtToClientId") ||
				   (e.name == "txtInstIdFrom")||
				  (e.name == "txtInstIdTo") )
				{        
					e.onkeypress = new Function ("eventHandler('NUMBER','')") ;	
					continue;
				}   
				
			}
		}

		</SCRIPT>
	</HEAD>
	<body onload="InitializeMenuArea();bodyonload()">
		<DIV style="Z-INDEX: 101; LEFT: 50px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 10px">
			<form id="AccountClosure" method="post" runat="server">
				<asp:label id="lblTitle" runat="server" Width="413px" Height="20px" Font-Bold="True" Font-Size="X-Small"
					CssClass="pageTitle">Account Closure Instruction</asp:label><asp:label id="lblMessage" runat="server" Width="464px" ForeColor="Red"></asp:label>
				<table id="tblMain" width="100%">
					<tr>
						<td id="entryFlds" vAlign="top" width="50%">
							<table width="100%">
								<tr>
									<td width="100%">Closure Id</td>
									<td style="WIDTH: 294px" colSpan="2"><INPUT class="inputtext" id="txtInstId" style="WIDTH: 90px; HEIGHT: 20px" readOnly size="12"
											name="txtInstId" runat="server">&nbsp;</td>
								</tr>
								<TR>
									<TD width="100%">Businees Date</TD>
									<TD style="WIDTH: 294px" colSpan="2"><INPUT class="inputtext" id="txtBusinessDate" style="WIDTH: 91px; HEIGHT: 20px" readOnly
											maxLength="10" size="9" name="txtBusinessDate" runat="server"></TD>
								</TR>
								<tr>
									<td width="40%">Client Id</td>
									<td><INPUT class="InputText" id="txtClientId" style="WIDTH: 90px; HEIGHT: 20px" tabIndex="0"
											maxLength="8" size="9" name="txtClientId" runat="server" Width="137" Height="20px">&nbsp;<BUTTON class="InputButton" id="cmdSearchClient" style="WIDTH: 20px; HEIGHT: 20px" onclick="searchClient();"
											type="button" runat="server" value="Save">...</BUTTON></td>
									<td style="WIDTH: 177px"><INPUT class="InputText" id="txtClientName" style="WIDTH: 175px; HEIGHT: 20px" readOnly
											type="text" size="24" name="txtClientName" runat="server" Height="20px" WIDTH="271px"></td>
								</tr>
								<tr>
									<td style="HEIGHT: 11px">Benef. Status</td>
									<td style="WIDTH: 294px; HEIGHT: 11px" colSpan="2"><asp:dropdownlist id=lstBeneficiaryStatus runat="server" Width="149px" Height="20px" DataValueField="beneficiary_status_code" DataTextField="DESCRIPTION" DataSource="<%# oDVBeneficiaryStatus %>">
										</asp:dropdownlist></td>
								</tr>
								<tr>
									<td>Acct. Closure Reason</td>
									<td style="WIDTH: 294px" colSpan="2"><INPUT class="inputtext" id="txtAcctClosureReason" style="WIDTH: 225px; HEIGHT: 20px" maxLength="50"
											size="30" name="txtUserRemark" runat="server"></td>
								</tr>
								<tr>
									<td>User Remark</td>
									<td style="WIDTH: 294px" colSpan="2"><INPUT class="inputtext" id="txtUserRemark" style="WIDTH: 225px; HEIGHT: 20px" size="30"
											name="txtUserRemark" runat="server"></td>
								</tr>
								<TR>
									<TD>BO Status</TD>
									<TD style="WIDTH: 294px" colSpan="2"><INPUT class="inputtext" id="txtBOStatus" style="WIDTH: 225px; HEIGHT: 20px" readOnly maxLength="100"
											size="30" name="txtBOStatus" runat="server"></TD>
								</TR>
								<TR>
									<TD></TD>
									<TD style="WIDTH: 294px" colSpan="2"><INPUT id="hdnTotalPage" style="WIDTH: 16px; HEIGHT: 20px" type="hidden" size="1" name="hdnTotalPage"
											runat="server"><INPUT id="hdnCurrentPage" style="WIDTH: 16px; HEIGHT: 20px" type="hidden" size="1" name="hdnCurrentPage"
											runat="server"><INPUT id="hdnBoStatus" style="WIDTH: 18px; HEIGHT: 19px" type="hidden" size="1" name="hdnBoStatus"
											runat="server"><INPUT id="hdnBusinessDate" style="WIDTH: 18px; HEIGHT: 19px" type="hidden" size="1" name="hdnBusinessDate"
											runat="server"><INPUT id="hdnRejectionCode" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" value="0"
											name="hdnRejectionCode" runat="server"><INPUT id="hdnInstId" style="WIDTH: 18px; HEIGHT: 19px" type="hidden" size="1" name="hdnInstId"
											runat="server"><INPUT id="hdnSessionUserId" style="WIDTH: 18px; HEIGHT: 19px" type="hidden" size="1" name="Hidden1"
											runat="server"><INPUT id="hdnLastModifiedOn" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1"
											name="Hidden1" runat="server"><INPUT id="hdnLastPage" style="WIDTH: 16px; HEIGHT: 20px" type="hidden" size="1" name="Hidden1"
											runat="server"><INPUT id="hdnInstCode" style="DISPLAY: none; WIDTH: 10px; HEIGHT: 19px" type="text" size="1"
											name="hdnInstCode" runat="server"><INPUT id="hdnSelType" style="DISPLAY: none; WIDTH: 10px; HEIGHT: 19px" type="text" size="1"
											name="hdnSelType" runat="server"></TD>
								</TR>
								<tr>
									<td style="WIDTH: 349px" align="right" colSpan="3">
										<INPUT class="InputButton" id="cmdNew" style="WIDTH: 72px; HEIGHT: 20px" accessKey="N"
											onclick="clearDetails();" type="button" value="New" name="cmdNew" runat="server">
										<INPUT class="InputButton" id="cmdSave" style="WIDTH: 72px; HEIGHT: 20px" accessKey="S"
											onclick="return(validateForm());" tabIndex="0" type="submit" value="Save" name="cmdSave"
											runat="server"> <INPUT class="InputButton" id="cmdUpdate" style="WIDTH: 72px; HEIGHT: 20px" accessKey="U"
											onclick="return(validateForm());" tabIndex="0" type="submit" value="Update" name="cmdUpdate" runat="server">
										<INPUT class="InputButton" id="cmdRelease" style="WIDTH: 72px; HEIGHT: 20px" accessKey="S"
											onclick="return(validateForm());" tabIndex="0" type="submit" value="Release" name="cmdRelease"
											runat="server"> <INPUT class="InputButton" id="cmdReject" style="WIDTH: 72px; HEIGHT: 20px" accessKey="R"
											onclick="return(validateForm());" tabIndex="0" type="submit" value="Reject" name="cmdReject" runat="server">
										<INPUT class="InputButton" id="cmdRejReason" style="WIDTH: 72px; HEIGHT: 20px" onclick="return(validateForm());"
											tabIndex="0" type="submit" value="Set Reason" name="cmdRejReason" runat="server">
										<INPUT class="InputButton" id="cmdCancel" style="WIDTH: 72px; HEIGHT: 20px" accessKey="C"
											onclick="return(validateForm());" tabIndex="0" type="submit" value="Cancel" name="cmdCancel"
											runat="server"> <BUTTON class="InputButton" id="cmdClearDetails" style="WIDTH: 72px; HEIGHT: 20px" accessKey="C"
											onclick="clearDetails();" type="button" runat="server">Clear</BUTTON></td>
								</tr>
							</table>
						</td>
						<td id="searchFlds" vAlign="top" width="50%">
							<table width="100%" ="TBLSEARCH">
								<tr>
									<td vAlign="top" width="50%">Client Id</td>
									<td><INPUT class="inputtext" id="txtFromClientId" style="WIDTH: 100px; HEIGHT: 20px" maxLength="8"
											size="12" name="txtInstNo" runat="server"></td>
									<td>To</td>
									<td><INPUT class="inputtext" id="txtToClientId" style="WIDTH: 100px; HEIGHT: 20px" maxLength="8"
											size="12" name="txtClientIdTo" runat="server"></td>
								</tr>
								<tr>
									<td style="HEIGHT: 23px">Closure Id</td>
									<td style="HEIGHT: 23px"><INPUT class="inputtext" id="txtInstIdFrom" style="WIDTH: 100px; HEIGHT: 20px" maxLength="10"
											size="12" name="txtInstIdFrom" runat="server"></td>
									<td style="HEIGHT: 23px">To</td>
									<td style="HEIGHT: 23px"><INPUT class="inputtext" id="txtInstIdTo" style="WIDTH: 100px; HEIGHT: 20px" maxLength="10"
											size="12" name="txtInstIdTo" runat="server"></td>
								</tr>
								<tr>
									<td style="HEIGHT: 17px">Benef. Status</td>
									<td style="HEIGHT: 17px" colSpan="3"><asp:dropdownlist id=lstSearchBeneficiaryStatus runat="server" Width="225px" Height="20px" DataValueField="beneficiary_status_code" DataTextField="DESCRIPTION" DataSource="<%# oDVBeneficiaryStatus %>"></asp:dropdownlist></td>
								</tr>
								<TR>
									<TD style="HEIGHT: 12px">BO Status</TD>
									<TD style="HEIGHT: 12px" colSpan="3"><asp:dropdownlist id=lstSearchBOStatus runat="server" Width="225px" Height="20px" DataValueField="STATUS_CODE" DataTextField="DESCRIPTION" DataSource="<%# oDVTransactionStatus %>">
										</asp:dropdownlist></TD>
								</TR>
								<tr>
									<td>Closure Date</td>
									<td><INPUT class="inputText" id="txtEntryOnFrm" onkeydown="date_onkeydown()" style="WIDTH: 80px; HEIGHT: 20px"
											type="text" maxLength="10" onchange="return dateFromSearch_onChange();" size="11" value="dd/mm/yyyy"
											name="txtDateFrom" runat="server"></td>
									<td>To</td>
									<td><INPUT class="inputText" id="txtEntryOnTo" onkeydown="date_onkeydown()" style="WIDTH: 80px; HEIGHT: 20px"
											type="text" maxLength="10" size="11" value="dd/mm/yyyy" name="txtDateTo" runat="server"></td>
								</tr>
								<tr>
									<td align="right" colSpan="4" style="HEIGHT: 21px"><INPUT class="inputButton" id="cmdSearch" style="WIDTH: 80px; HEIGHT: 20px" accessKey="e"
											onclick="return cmdSearch_onClick();" type="submit" value="Search" name="cmdSearch" runat="server">&nbsp;<INPUT class="inputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="C"
											onclick="clearSearch();" type="submit" value="Clear" name="cmdClear" runat="server">
									</td>
								</tr>
								<TR>
									<TD align="left" colSpan="4"><INPUT class="inputButton" id="cmdFirst" style="DISPLAY: none; WIDTH: 20px; HEIGHT: 20px"
											disabled type="button" value="<<" name="cmdFirst" runat="server"><INPUT class="inputButton" id="cmdPrev" style="DISPLAY: none; WIDTH: 20px; HEIGHT: 20px"
											disabled type="button" value="<" name="cmdFirst" runat="server">&nbsp;
										<asp:label id="lblPageDetails" runat="server" Width="96px"></asp:label><INPUT class="inputButton" id="cmdNext" style="DISPLAY: none; WIDTH: 20px; HEIGHT: 20px"
											disabled type="button" value=">" name="cmdNext" runat="server"><INPUT class="inputButton" id="cmdLast" style="DISPLAY: none; WIDTH: 20px; HEIGHT: 20px"
											disabled type="button" value=">>" name="cmdLast" runat="server">&nbsp;
										<asp:label id="lblTotalRecords" runat="server" Width="106px"></asp:label></TD>
								</TR>
								<tr>
									<td colSpan="4"><asp:xml id="XmlAccountClosure" runat="server" TransformSource="css/AccountClosureRequest.xslt"></asp:xml></td>
								</tr>
							</table>
						</td>
					</tr>
				</table>
			</form>
		</DIV>
		<div id="DivToggleErros" style="DISPLAY: none; Z-INDEX: 102; LEFT: 500px; COLOR: #ff0033; POSITION: absolute; TOP: 5px; BACKGROUND-COLOR: #ffffcc"
			runat="server"><span id="s1" style="CURSOR: hand; BACKGROUND-COLOR: gainsboro" onclick="HideErrors();"
				runat="server">Hide Errors</span>
		</div>
		<div id="divErrors" style="Z-INDEX: 102; LEFT: 500px; WIDTH: 35%; COLOR: #ff0000; POSITION: absolute; TOP: 18px; HEIGHT: 0%; BACKGROUND-COLOR: gainsboro"
			runat="server"></SPAN></div>
	</body>
</HTML>
