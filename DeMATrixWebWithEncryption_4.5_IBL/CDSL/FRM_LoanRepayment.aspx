<%@ Page language="c#" Codebehind="FRM_LoanRepayment.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.FRM_LoanRepayment" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>FRM_LoanRepayment</title>
		<meta content="Microsoft Visual Studio .NET 7.1" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/tabsheet.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/IndividualAccnt.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<script>
		function body_onLoad()
		{
			var businessdate = window.parent.frames("Header").document.all('lblCDSLBusinessDate').innerText;
			document.all("txtRepaymentDate").value = businessdate ;
			document.all("txtChequeDate").value = businessdate ;
			document.all("hdnBusinessDate").value = businessdate ;
			
			//addhandlers(document.all);
			
		
		}
		function addhandlers(f)
		{
		
			for(var i = 0; i < f.length; i++)
			{	
				var e = f[i];             
			 
	 			if ((e.name == "txtRepaymentDate")
	 				||(e.name == "txtChequeDate")
	 			   )
				{        
					//e.onkeypress = new Function ("eventHandler('DATE','')") ;		
					e.onkeydown = new Function("date_onkeydown();");
					continue;				
				}        
				else if ( (e.name == "txtLoanRequestId")
						||(e.name == "txtClientId") 
						||(e.name == "txtLoanAccountNo") 
						||(e.name == "txtAmountRepayed") 
						||(e.name == "txtChequeNo") 
						||(e.name == "txtInterestAmountRepayed") 
						
						)		
						 
				{        
					
					e.onkeypress = new Function ("eventHandler('NUMBER','')") ;	
					continue;
				}  
			}
		}
		function clearDetails()
		{
			var businessdate = window.parent.frames("Header").document.all('lblCDSLBusinessDate').innerText;
			document.all("txtRepaymentDate").value = businessdate ;
			document.all("txtChequeDate").value = businessdate ;
			document.all("txtClientId").value = "" ;
			document.all("txtLoanRequestId").value = "" ;
			document.all("txtLoanAccountNo").value = "" ;
			document.all("txtAmountRepayed").value = "" ;
			document.all("txtChequeNo").value = "" ;
			document.all("txtInterestAmountRepayed").value = "" ;
			
		}
		function validateForm()
		{
			var sErrors="";
			var RepaymentDate = document.all("txtRepaymentDate").value;
			var ChequeDate = document.all("txtChequeDate").value;
			if(document.all("txtRepaymentDate").value.length==0)
			{
				sErrors = sErrors +"<LI>" + "Invalid Repayment Date";
			}
			/*if(document.all("txtChequeDate").value.length==0)
			{
				sErrors = sErrors +"<LI>" + "Invalid Cheque Date";
			}*/
			/*if(!(isDate(RepaymentDate,"dd-MM-yyyy"))
			{
				sErrors = sErrors +"<LI>" + "Invalid Repayment Date";
			}*/
			/*if(!(isDate(ChequeDate,"dd-MM-yyyy"))
			{
				sErrors = sErrors +"<LI>" + "Invalid Cheque Date";
			}*/
			
			if(document.all("txtClientId").value.length==0)
			sErrors = sErrors +"<LI>" + "Required : Client Id";
	 
			if(document.all("txtLoanRequestId").value.length==0)
			sErrors = sErrors +"<LI>" + "Required : Loan Request Id.";

			if(document.all("txtLoanAccountNo").value.length==0)
			{
				sErrors = sErrors +"<LI>" + "Required : Loan Account No.";
			}
			if(document.all("txtAmountRepayed").value.length==0)
			{
				sErrors = sErrors +"<LI>" + "Required :AmountRepayed.";
			}
			if(document.all("txtAmountRepayed").value=="0")
			{
				sErrors = sErrors +"<LI>" + "Required :AmountRepayed can not be zero.";
			}
			if(document.all("txtInterestAmountRepayed").value.length==0)
			{
				sErrors = sErrors +"<LI>" + "Required :InterestAmountRepayed.";
			}
			if(document.all("txtInterestAmountRepayed").value=="0")
			{
				sErrors = sErrors +"<LI>" + "Required :InterestAmountRepayed can not be zero.";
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
				document.all("divErrors").innerHTML = sErrors;
				document.all("divErrors").style.display="block";
				document.all("divErrors").style.visibility="visible";
				document.all("DivToggleErros").style.display="block";
				document.all("DivToggleErros").style.visibility="visible";		
				return false;			
			}	
		}	
		function searchClient()
		{
			var retVal; 
			var oArg = null;

			retVal = window.showModalDialog("FrameBOClientHelpList.htm",oArg); 
			if(retVal != null)
			{
				document.all("txtClientId").value=retVal.ClientId;
				//document.all("txtClientName").value=retVal.FirstHolderName;;
			}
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
		</script>
	</HEAD>
	<body onload="InitializeMenuArea();body_onLoad();">
		<DIV style="Z-INDEX: 101; LEFT: 50px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 10px">
			<form id="FRM_LoanRequest" method="post" runat="server">
				<table id="mainPanel" cellSpacing="0" cellPadding="0" width="100%" border="0">
					<TR>
						<TD colSpan="2"><asp:label id="lblTitle" runat="server" Height="20px" CssClass="pageTitle" Width="328px" Font-Size="X-Small"
								Font-Bold="True">Loan Repayment</asp:label></TD>
					</TR>
					<TR>
						<TD colSpan="2"><asp:label id="lblMessage" runat="server" CssClass="clsMsg" WIDTH="526px" ForeColor="Red"></asp:label></TD>
					</TR>
				</table>
				<table id="mainTbl" width="100%">
					<tr>
						<td width="23%"><asp:label id="lblLoanRepaymentId" runat="server" Width="120px">Loan Repayment Id</asp:label></td>
						<td colSpan="3"><INPUT class="InputText" id="txtLoanRepaymentId" style="WIDTH: 88px; HEIGHT: 20px" tabIndex="0"
								readOnly maxLength="8" size="13" name="txtLoanRepaymentId" runat="server" Height="20px" Width="137"></td>
					</tr>
					<tr>
						<td>Loan Request Id</td>
						<td rowSpan="1"><INPUT class="InputText" id="txtLoanRequestId" style="WIDTH: 88px; HEIGHT: 20px" tabIndex="0"
								maxLength="8" size="13" name="txtClientId" runat="server" Height="20px" Width="137"></td>
						<td width="25%"></td>
						<td>&nbsp;</td>
					</tr>
					<TR>
						<TD>Client Id</TD>
						<TD colSpan="3"><INPUT class="InputText" id="txtClientId" style="WIDTH: 120px; HEIGHT: 20px" tabIndex="0"
								maxLength="16" size="14" name="txtClientId" runat="server" Height="20px" Width="137">&nbsp;<BUTTON class="InputButton" id="cmdSearchClient" style="WIDTH: 20px; HEIGHT: 20px" onclick="searchClient();"
								type="button" runat="server" value="Save">...</BUTTON></TD>
					</TR>
					<tr>
						<td>Loan Account No</td>
						<td colSpan="3"><INPUT class="InputText" id="txtLoanAccountNo" style="WIDTH: 88px; HEIGHT: 20px" tabIndex="0"
								maxLength="8" size="9" name="txtClientId" runat="server" Height="20px" Width="137"></td>
					</tr>
					<tr>
						<td>Amount Repayed</td>
						<td colSpan="3"><INPUT class="InputText" id="txtAmountRepayed" style="WIDTH: 88px; HEIGHT: 20px" tabIndex="0"
								maxLength="8" size="9" name="txtAmountRepayed" runat="server" Height="20px" Width="137"></td>
					</tr>
					<tr>
						<td>Principal Replayed</td>
						<td><INPUT class="InputText" id="txtPrincipleAmountRepayed" style="WIDTH: 88px; HEIGHT: 20px"
								tabIndex="0" maxLength="15" size="9" name="txtPrincipleAmountRepayed" runat="server"
								Height="20px" Width="137"></td>
						<td>Interest Repayed</td>
						<td align="left"><INPUT class="InputText" id="txtInterestAmountRepayed" style="WIDTH: 80px; HEIGHT: 20px"
								tabIndex="0" maxLength="15" size="7" name="txtInterestAmountRepayed" runat="server" Height="20px"
								Width="137"></td>
					</tr>
					<tr>
						<td>Payment Mode</td>
						<td><SELECT id="lstPaymentMode" style="WIDTH: 88px">
								<OPTION value="CS" selected>Cash</OPTION>
								<OPTION value="CQ">Cheque</OPTION>
							</SELECT></td>
						<td>Repayed On</td>
						<td align="left"><INPUT class="inputText" id="txtRepaymentDate" onkeydown="date_onkeydown()" style="WIDTH: 80px; HEIGHT: 20px"
								type="text" maxLength="10" onchange="CopyTo(this.value,'txtEntryOnTo')" size="11" value="dd/mm/yyyy"
								name="txtRepaymentDate" runat="server"></td>
					</tr>
					<tr>
						<td>Cheque No</td>
						<td><INPUT class="InputText" id="txtChequeNo" style="WIDTH: 88px; HEIGHT: 20px" tabIndex="0"
								maxLength="8" size="9" name="txtChequeNo" runat="server" Height="20px" Width="137"></td>
						<td>Cheque Date</td>
						<td align="left"><INPUT class="inputText" id="txtChequeDate" onkeydown="date_onkeydown()" style="WIDTH: 80px; HEIGHT: 20px"
								type="text" maxLength="10" onchange="CopyTo(this.value,'txtEntryOnTo')" size="11" value="dd/mm/yyyy"
								name="txtChequeDate" runat="server"></td>
					</tr>
					<tr>
						<td>Bank Name</td>
						<td colSpan="3"><INPUT class="InputText" id="txtBankName" style="WIDTH: 280px; HEIGHT: 20px" tabIndex="0"
								maxLength="8" size="41" name="txtBankName" runat="server" Height="20px" Width="137"></td>
					</tr>
					<tr>
						<td align="right" colSpan="4"><INPUT class="InputButton" id="cmdSave" style="WIDTH: 80px; HEIGHT: 20px" accessKey="S"
								onclick="return validateForm();" tabIndex="0" type="submit" value="Save" name="cmdSave" runat="server">&nbsp;<INPUT class="InputButton" id="cmdUpdate" style="WIDTH: 80px; HEIGHT: 20px" onclick="return validateForm();"
								type="submit" value="Update" name="cmdUpdate" runat="server">&nbsp;<BUTTON class="InputButton" id="cmdClearDetails" style="WIDTH: 80px; HEIGHT: 20px" accessKey="C"
								onclick="clearDetails();" type="button" runat="server">Clear</BUTTON>&nbsp;<INPUT class="inputbutton" id="cmdRelease" style="WIDTH: 80px; HEIGHT: 20px" accessKey="x"
								type="submit" value="Release" name="cmdRelease" runat="server"></td>
					</tr>
					<TR>
						<TD colSpan="4"></TD>
					</TR>
					<tr>
						<td>Entry By</td>
						<td colSpan="3"><INPUT class="InputText" id="txtEntryByOn" style="WIDTH: 260px; HEIGHT: 20px" tabIndex="0"
								maxLength="8" size="41" name="txtEntryByOn" runat="server" Height="20px" Width="137" readOnly></td>
					</tr>
					<tr>
						<td>Authorised By</td>
						<td colSpan="3"><INPUT class="InputText" id="txtAuthoriseByOn" style="WIDTH: 260px; HEIGHT: 20px" tabIndex="0"
								maxLength="8" size="41" name="txtAuthoriseByOn" runat="server" Height="20px" Width="137" readOnly></td>
					</tr>
					<tr>
						<td>Last Modified By</td>
						<td colSpan="3"><INPUT class="InputText" id="txtLastModifiedByOn" style="WIDTH: 260px; HEIGHT: 20px" tabIndex="0"
								maxLength="8" size="41" name="txtLastModififedByOn" runat="server" Height="20px" Width="137" readOnly></td>
					</tr>
					<TR>
						<TD></TD>
						<TD colSpan="3"><INPUT id="hdnLastModifiedBy" style="WIDTH: 16px; HEIGHT: 20px" type="hidden" size="1"
								name="hdnLastModifiedBy" runat="server"><INPUT id="hdnAuthorisedOn" style="WIDTH: 16px; HEIGHT: 20px" type="hidden" size="1" name="hdnAuthorisedOn"
								runat="server"><INPUT id="hdnAuthorisedBy" style="WIDTH: 16px; HEIGHT: 20px" type="hidden" size="1" name="hdnAuthorisedBy"
								runat="server"><INPUT id="hdnEntryOn" style="WIDTH: 16px; HEIGHT: 20px" type="hidden" size="1" name="hdnEntryOn"
								runat="server"><INPUT id="hdnEntryBy" style="WIDTH: 16px; HEIGHT: 20px" type="hidden" size="1" name="hdnEntryBy"
								runat="server"><INPUT id="hdnLastPage" style="WIDTH: 16px; HEIGHT: 20px" type="hidden" size="1" name="Hidden1"
								runat="server"><INPUT id="hdnLastModifiedOn" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1"
								name="Hidden1" runat="server"><INPUT id="hdnSessionUserId" style="WIDTH: 18px; HEIGHT: 19px" type="hidden" size="1" name="Hidden1"
								runat="server"><INPUT id="hdnInstId" style="WIDTH: 18px; HEIGHT: 19px" type="hidden" size="1" name="hdnInstId"
								runat="server"><INPUT id="hdnRejectionCode" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" value="0"
								name="hdnRejectionCode" runat="server"><INPUT id="hdnBusinessDate" style="WIDTH: 18px; HEIGHT: 19px" type="hidden" size="1" name="hdnBusinessDate"
								runat="server"><INPUT id="hdnBoStatus" style="WIDTH: 18px; HEIGHT: 19px" type="hidden" size="1" name="hdnBoStatus"
								runat="server"><INPUT id="hdnCurrentPage" style="WIDTH: 16px; HEIGHT: 20px" type="hidden" size="1" name="hdnCurrentPage"
								runat="server"><INPUT id="hdnTotalPage" style="WIDTH: 16px; HEIGHT: 20px" type="hidden" size="1" name="hdnTotalPage"
								runat="server"><INPUT id="hdnClosureDate" style="WIDTH: 16px; HEIGHT: 20px" type="hidden" size="1" name="hdnFromDate"
								runat="server"></TD>
					</TR>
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
