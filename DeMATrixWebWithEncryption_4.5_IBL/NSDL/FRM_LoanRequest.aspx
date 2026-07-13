<%@ Page language="c#" Codebehind="FRM_LoanRequest.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.FRM_LoanRequest" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>FRM_LoanRequest</title>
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
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/tabsheet.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/IndividualAccnt.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<script>
		function body_onLoad()
		{
			var businessdate = window.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;
			
			document.all("txtStartDate").value = businessdate ;
			document.all("txtEndDate").value = businessdate ;
			document.all("hdnBusinessDate").value = businessdate ;
			
			addhandlers(document.all);
			
			var TabNo = document.all("hdnTabNo").value;
			fnTabClick(TabNo);
		}
		function cmdSearchSlipNo_Onclick()		
		{
			var retVal;
			var oArg = new Object();	
			oArg.InstType = 'F';
			retVal = window.showModalDialog("../NSDL/FrameInwardSlipsHelpList.htm",oArg); 
					
			if (retVal != null)
			{			
				oRemark = document.all("txtRemarks") ; 		
				// undo comments when remark required flag is enabled 
				if (remarkRequiredFlag == "Y" && oRemark.value  == "" )				
				oRemark.value  = retVal.SlipSeries +  retVal.SlipNo;
				document.all("txtExecutionDate").value=retVal.ExecutionDate;
				document.all("txtSlipSeries").value=retVal.SlipSeries;
				if(retVal.InstCount!=retVal.ActualInst)
					document.all("txtSlipSrNo").value=(retVal.ActualInst * 1) + 1;
				//document.all("hdnInstCount").value=retVal.InstCount;
				//document.all("hdnInstPunched").value=retVal.ActualInst;
				document.all("txtSlipNo").value=retVal.SlipNo;
				document.all("txtClientId").value=retVal.ClientId;
				//document.getElementById("txtClientName").value  = retVal.ShortName			
				if(retVal.FaxIndemnity=="N")
					document.all("chkFax").checked=false;
				else
					document.all("chkFax").checked=true;
			}
			return;
		}
		function ValidateSearch()
		{
			if((document.all("txtClientId").value.length >0)
			&& (document.all("txtClientId").value.length <8 ))
			{
				alert("Enter Valid ClientId.");
				return false;
			}
			if((document.all("txtClientId").value == "")
			|| (document.all("txtClientId").value.length == 0 ))
			{
				alert("Enter ClientId.");
				return false;
			}
		}
		function fnTabClick(TabNo)
		{
			document.all("Td1").className="clsTab";
			document.all("Td2").className="clsTab";
			document.all("Td3").className="clsTab";
			document.all("hdnTabNo").value = TabNo;
			if(TabNo == 1)
			{
			document.all("mainTbl").style.display="inline";
			document.all("tblAddition").style.display="none";
			document.all("tblWithdrawal").style.display="none";
			document.all("Td1").className="clsTabSelected1";
			}
			if(TabNo == 2)
			{
			document.all("mainTbl").style.display="none";
			document.all("tblAddition").style.display="inline";
			document.all("tblWithdrawal").style.display="none";
			document.all("Td2").className="clsTabSelected1";
			}
			if(TabNo == 3)
			{
			document.all("mainTbl").style.display="none";
			document.all("tblAddition").style.display="none";
			document.all("tblWithdrawal").style.display="inline";
			document.all("Td3").className="clsTabSelected1";
			}
		}
		function cmdSearchISIN1_onclick()
		{
			var oArg = new Object();	
			oArg.AcctType = 'ACTIVE';
			var retVal = window.showModalDialog("FrameISINHelpList.htm",oArg); 
			if (retVal != null)
			{								
				document.getElementById("txtIsin").value = retVal.Isin;	
					
			} 			
		}
		function cmdSearchIsin_onclick()
		{
			var oArg = new Object();	
			oArg.AcctType = 'ACTIVE';
			var retVal = window.showModalDialog("FrameISINHelpList.htm",oArg); 
			if (retVal != null)
			{								
				document.getElementById("txtWithdrawIsin").value = retVal.Isin;	
					
			} 			
		}	
		function addhandlers(f)
		{
		
			for(var i = 0; i < f.length; i++)
			{	
				var e = f[i];             
			 
	 			if ((e.name == "txtStartDate")
	 				||(e.name == "txtEndDate")
	 				||(e.name == "txtDepositeDate")
	 				||(e.name == "txtWExecutionDate")
	 				||(e.name == "txtWClosureDate")
	 				||(e.name == "txtExecutionDate")
	 				||(e.name == "txtClosureDate")
	 			
	 				)
				{        
					//e.onkeypress = new Function ("eventHandler('DATE','')") ;		
					e.onkeydown = new Function("date_onkeydown();");
					continue;				
				}        
				// numbers         
				else if ((e.name == "txtIsin") 
						||(e.name == "txtWithdrawIsin"))
				{        
					
					e.onkeypress = new Function ("eventHandler('ISIN','')") ;	
					continue;
				}
				else if	(e.name == "txtAdditionalQty") 
				{
					e.onkeypress = new Function ("eventHandler('QUANTITY','')") ;	
					continue;
				}
				else if ( (e.name == "txtLoanPrincipleAmount")
						||(e.name == "txtLoanInterestAmount") 
						||(e.name == "txtLoanPrincipleRepay") 
						||(e.name == "txtLoanInterestRepay") 
						||(e.name == "txtTotalValuationAtBeginning") 
						||(e.name == "txtTotalLoanAmount") 
						
						||(e.name == "txtClientId") 
						||(e.name == "txtWPledgeeClientId") 
						||(e.name == "txtClientId") 
						||(e.name == "txtPledgeeClientId") 
						
						)		
						 
				{        
					
					e.onkeypress = new Function ("eventHandler('NUMBER','')") ;	
					continue;
				}  
				  	
				 
			}

		}
		function clearDetails()
		{
			var businessdate = window.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;
			
			document.all("txtStartDate").value = businessdate ;
			document.all("txtEndDate").value = businessdate ;
			
			document.all("cmdUpdate").Style["display"]= "none";
			document.all("cmdRelease").Style["display"]= "none";
			document.all("cmdSave").Style["display"]= "inline";
			
			document.all("txtLoanRequestId").value = "" ;
			document.all("txtClientId").value = "" ;
			document.all("txtClientName").value = "" ;
			document.all("txtBankAccountNo").value = "" ;
			document.all("txtLoanAccountNo").value = "" ;
			document.all("txtBankBranchCode").value = "" ;
			document.all("txtBankBranchName").value = "" ;
			document.all("txtBankCode").value = "" ;
			document.all("txtBankName").value = "" ;
			document.all("txtLoanBankBranchCode").value = "" ;
			document.all("txtLoanBankBranchName").value = "" ;
			document.all("txtLoanBankCode").value = "" ;
			document.all("txtLoanBankName").value = "" ;
			document.all("txtLoanPrincipleAmount").value = "" ;
			document.all("txtLoanInterestAmount").value = "" ;
			document.all("txtLoanPrincipleRepay").value = "" ;
			document.all("txtLoanInterestRepay").value = "" ;
			document.all("txtTotalLoanAmount").value = "" ;
			
			document.all("txtTotalValuationAtBeginning").value = "" ;
			document.all("txtStatus").value = "" ;
			document.all("txtEntryByOn").value = "" ;
			document.all("txtAuthoriseByOn").value = "" ;
			document.all("txtLastModifiedByOn").value = "" ;
			
		}
		function ValidateForm()
		{
		}
		
		function cmdSearchBankBranch_onclick()
		{
		
			var oArg = null;
			var oldCId
			var retVal = window.showModalDialog("../NSDL/FrameBranchHelpList.htm",oArg);			
			if (retVal != null)
			{
				document.all("txtBankBranchCode").value =retVal.BranchCode;
				document.all("txtBankBranchName").value =retVal.BranchName;
			}
		}
		function cmdSearchLoanBranch_onclick()
		{
		
			var oArg = null;
			var oldCId
			var retVal = window.showModalDialog("../NSDL/FrameBranchHelpList.htm",oArg);			
			if (retVal != null)
			{
				document.all("txtLoanBankBranchCode").value =retVal.BranchCode;
				document.all("txtLoanBankBranchName").value =retVal.BranchName;
			}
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
	<body onload="InitializeMenuArea();body_onLoad()">
		<DIV style="Z-INDEX: 101; LEFT: 50px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 10px">
			<form id="FRM_LoanRequest" method="post" runat="server">
				<table id="mainPanel" cellSpacing="0" cellPadding="0" width="100%" border="0">
					<TR>
						<TD colSpan="2"><asp:label id="lblTitle" runat="server" Font-Bold="True" Font-Size="X-Small" Width="328px"
								CssClass="pageTitle" Height="20px">Loan Request</asp:label><INPUT id="hdnTabNo" style="DISPLAY: none; WIDTH: 13px; HEIGHT: 19px" type="text" maxLength="2"
								size="1" value="1" name="hdnTabNo" runat="server"></TD>
					</TR>
					<TR>
						<TD colSpan="2"><asp:label id="lblMessage" runat="server" CssClass="clsMsg" ForeColor="Red" WIDTH="526px"></asp:label></TD>
					</TR>
				</table>
				<table width="100%">
					<tr class="clsTab" height="2">
						<td colSpan="3"></td>
					</tr>
					<tr>
						<td class="clsTab" id="Td1" style="CURSOR: hand" onclick="fnTabClick(1)" width="33%"><b>Loan 
								Request Entry</b>
						</td>
						<td class="clsTab" id="Td2" style="CURSOR: hand" onclick="fnTabClick(2)" width="33%"><b>Add 
								Quantity</b>
						</td>
						<td class="clsTab" id="Td3" style="CURSOR: hand" onclick="fnTabClick(3)" width="33%"><b>Withdraw 
								Quantity</b>
						</td>
					</tr>
				</table>
				<table id="mainTbl" width="100%" border="1" bordercolor="#ffffff">
					<tr>
						<td style="HEIGHT: 10px"><asp:label id="lblLoanRequestId" runat="server" Width="120px">Loan request ID</asp:label></td>
						<td style="HEIGHT: 10px" colSpan="3"><INPUT class="InputText" id="txtLoanRequestId" style="WIDTH: 112px; HEIGHT: 20px" tabIndex="0"
								readOnly maxLength="8" size="13" name="txtClientId" runat="server" Width="137" Height="20px">&nbsp;&nbsp;
						</td>
					</tr>
					<tr>
						<td style="HEIGHT: 4px">Client ID</td>
						<td style="HEIGHT: 4px"><INPUT class="InputText" id="txtClientId" style="WIDTH: 88px; HEIGHT: 20px" tabIndex="0"
								maxLength="8" size="9" name="txtClientId" runat="server" Width="137" Height="20px">&nbsp;<BUTTON class="InputButton" id="cmdSearchClient" style="WIDTH: 20px; HEIGHT: 20px" onclick="searchClient();"
								type="button" runat="server" value="Save">...</BUTTON>&nbsp;&nbsp;</td>
						<td style="HEIGHT: 4px" colSpan="2"><INPUT class="InputText" id="txtClientName" style="WIDTH: 233px; HEIGHT: 20px" readOnly
								type="text" size="33" name="txtClientName" runat="server" Height="20px" WIDTH="271px"></td>
					</tr>
					<tr>
						<td>Bank Account No.</td>
						<td><INPUT class="InputText" id="txtBankAccountNo" style="WIDTH: 88px; HEIGHT: 20px" tabIndex="0"
								maxLength="8" size="9" name="txtBankAccountNo" runat="server" Width="137" Height="20px"></td>
						<td width="20%">Loan Account No.</td>
						<td><INPUT class="InputText" id="txtLoanAccountNo" style="WIDTH: 88px; HEIGHT: 20px" tabIndex="0"
								maxLength="8" size="9" name="txtClientId" runat="server" Width="137" Height="20px"></td>
					</tr>
					<tr>
						<td>Bank Branch Code</td>
						<td><INPUT class="InputText" id="txtBankBranchCode" style="WIDTH: 88px; HEIGHT: 20px" tabIndex="0"
								maxLength="6" size="9" name="txtBankBranchCode" runat="server" Width="137" Height="20px">&nbsp;<BUTTON class="InputButton" id="cmdBranchSearch" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchBankBranch_onclick();"
								name="cmdBranchSearch" type="button" runat="server" value="Save">...</BUTTON></td>
						<td colSpan="2"><INPUT class="InputText" id="txtBankBranchName" style="WIDTH: 233px; HEIGHT: 20px" tabIndex="0"
								readOnly maxLength="8" size="33" name="txtClientId" runat="server" Width="137" Height="20px"></td>
					</tr>
					<tr>
						<td>Bank Code</td>
						<td><INPUT class="InputText" id="txtBankCode" style="WIDTH: 88px; HEIGHT: 20px" tabIndex="0"
								maxLength="6" size="9" name="txtClientId" runat="server" Width="137" Height="20px">&nbsp;<BUTTON class="InputButton" id="cmdSearchBankCode" style="WIDTH: 20px; HEIGHT: 20px" onclick="searchClient();"
								type="button" runat="server" value="Save">...</BUTTON></td>
						<td colSpan="2"><INPUT class="InputText" id="txtBankName" style="WIDTH: 233px; HEIGHT: 20px" tabIndex="0"
								readOnly maxLength="8" size="33" name="txtClientId" runat="server" Width="137" Height="20px"></td>
					</tr>
					<tr>
						<td>Loan Bank Branch Code</td>
						<td><INPUT class="InputText" id="txtLoanBankBranchCode" style="WIDTH: 88px; HEIGHT: 20px" tabIndex="0"
								maxLength="6" size="9" name="txtClientId" runat="server" Width="137" Height="20px">&nbsp;<BUTTON class="InputButton" id="cmdSearchLoanBranchCode" style="WIDTH: 20px; HEIGHT: 20px"
								onclick="cmdSearchLoanBranch_onclick();" type="button" runat="server" value="Save">...</BUTTON></td>
						<td colSpan="2"><INPUT class="InputText" id="txtLoanBankBranchName" style="WIDTH: 233px; HEIGHT: 20px"
								tabIndex="0" readOnly maxLength="8" size="33" name="txtClientId" runat="server" Width="137" Height="20px"></td>
					</tr>
					<tr>
						<td>Loan Bank Code</td>
						<td><INPUT class="InputText" id="txtLoanBankCode" style="WIDTH: 88px; HEIGHT: 20px" tabIndex="0"
								maxLength="6" size="9" name="txtClientId" runat="server" Width="137" Height="20px">&nbsp;<BUTTON class="InputButton" id="cmdSearchLoanBankCode" style="WIDTH: 20px; HEIGHT: 20px"
								onclick="searchClient();" type="button" runat="server" value="Save">...</BUTTON></td>
						<td colSpan="2"><INPUT class="InputText" id="txtLoanBankName" style="WIDTH: 233px; HEIGHT: 20px" tabIndex="0"
								readOnly maxLength="8" size="33" name="txtClientId" runat="server" Width="137" Height="20px"></td>
					</tr>
					<tr>
						<td>Total Loan Amount</td>
						<td><INPUT class="InputText" id="txtTotalLoanAmount" style="WIDTH: 88px; HEIGHT: 20px" tabIndex="0"
								maxLength="8" size="9" name="txtClientId" runat="server" Width="137" Height="20px"></td>
						<td>Total Valuation At Beginning</td>
						<td colSpan="3"><INPUT class="InputText" id="txtTotalValuationAtBeginning" style="WIDTH: 88px; HEIGHT: 20px"
								tabIndex="0" maxLength="15" size="9" name="txtClientId" runat="server" Width="137" Height="20px"></td>
					</tr>
					<tr>
						<td>Loan Principle Amount</td>
						<td><INPUT class="InputText" id="txtLoanPrincipleAmount" style="WIDTH: 88px; HEIGHT: 20px"
								tabIndex="0" maxLength="15" size="9" name="txtClientId" runat="server" Width="137"
								Height="20px"></td>
						<td width="23%">Loan Interest Amount</td>
						<td><INPUT class="InputText" id="txtLoanInterestAmount" style="WIDTH: 90px; HEIGHT: 20px" tabIndex="0"
								maxLength="15" size="9" name="txtClientId" runat="server" Width="137" Height="20px"></td>
					</tr>
					<tr>
						<td>Loan Principle Repay</td>
						<td><INPUT class="InputText" id="txtLoanPrincipleRepay" style="WIDTH: 88px; HEIGHT: 20px" tabIndex="0"
								maxLength="15" size="9" name="txtClientId" runat="server" Width="137" Height="20px"></td>
						<td width="23%">Loan Interest Replay</td>
						<td><INPUT class="InputText" id="txtLoanInterestRepay" style="WIDTH: 90px; HEIGHT: 20px" tabIndex="0"
								maxLength="15" size="9" name="txtClientId" runat="server" Width="137" Height="20px"></td>
					</tr>
					<tr>
						<td style="HEIGHT: 23px">Loan Period Start Date</td>
						<td style="HEIGHT: 23px"><INPUT class="inputText" id="txtStartDate" onkeydown="date_onkeydown()" style="WIDTH: 80px; HEIGHT: 20px"
								type="text" maxLength="10" onchange="CopyTo(this.value,'txtEntryOnTo')" size="11" value="dd/mm/yyyy" name="txtEntryOnFrm"
								runat="server"></td>
						<td style="HEIGHT: 23px" width="23%">End Date</td>
						<td style="HEIGHT: 23px"><INPUT class="inputText" id="txtEndDate" onkeydown="date_onkeydown()" style="WIDTH: 80px; HEIGHT: 20px"
								type="text" maxLength="10" onchange="CopyTo(this.value,'txtEntryOnTo')" size="11" value="dd/mm/yyyy" name="txtEntryOnFrm"
								runat="server"></td>
					</tr>
					<tr>
						<td>BO Status</td>
						<td colSpan="3"><INPUT class="inputtext" id="txtStatus" style="WIDTH: 260px; HEIGHT: 20px" size="41" name="txtStatus"
								runat="server"></td>
					</tr>
					<tr>
						<td align="right" colSpan="4"><INPUT class="InputButton" id="cmdSave" style="WIDTH: 80px; HEIGHT: 20px" accessKey="S"
								onclick="return validateForm();" tabIndex="0" type="submit" value="Save" name="cmdSave" runat="server">&nbsp;<INPUT class="InputButton" id="cmdUpdate" style="WIDTH: 80px; HEIGHT: 20px" onclick="return validateForm();"
								type="submit" value="Update" name="cmdUpdate" runat="server">&nbsp;<BUTTON class="InputButton" id="cmdClearDetails" style="WIDTH: 80px; HEIGHT: 20px" accessKey="C"
								onclick="clearDetails();" type="button" runat="server">Clear</BUTTON>&nbsp;<INPUT class="inputbutton" id="cmdRelease" style="WIDTH: 80px; HEIGHT: 20px" accessKey="x"
								type="submit" value="Release" name="cmdRelease" runat="server">&nbsp;<INPUT class="InputButton" id="cmdSearch" style="WIDTH: 80px; HEIGHT: 20px" onclick="return ValidateSearch();"
								type="submit" value="Search" name="cmdSearch" runat="server"></td>
					</tr>
					<TR>
						<TD align="right" colSpan="4"></TD>
					</TR>
					<tr>
						<td>Entry By</td>
						<td colSpan="3"><INPUT class="InputText" id="txtEntryByOn" style="WIDTH: 260px; HEIGHT: 20px" tabIndex="0"
								maxLength="8" size="41" name="txtEntryByOn" runat="server" Width="137" Height="20px" DESIGNTIMEDRAGDROP="3894"></td>
					</tr>
					<tr>
						<td>Authorised By</td>
						<td colSpan="3"><INPUT class="InputText" id="txtAuthoriseByOn" style="WIDTH: 260px; HEIGHT: 20px" tabIndex="0"
								maxLength="8" size="41" name="txtAuthoriseByOn" runat="server" Width="137" Height="20px"></td>
					</tr>
					<tr>
						<td>Last Modified By</td>
						<td colSpan="3"><INPUT class="InputText" id="txtLastModifiedByOn" style="WIDTH: 260px; HEIGHT: 20px" tabIndex="0"
								maxLength="8" size="41" name="txtLastModififedByOn" runat="server" Width="137" Height="20px"></td>
					</tr>
					<TR>
						<TD></TD>
						<TD colSpan="3"><INPUT id="hdnClosureDate" style="WIDTH: 16px; HEIGHT: 20px" type="hidden" size="1" name="hdnFromDate"
								runat="server"><INPUT id="hdnTotalPage" style="WIDTH: 16px; HEIGHT: 20px" type="hidden" size="1" name="hdnTotalPage"
								runat="server"><INPUT id="hdnCurrentPage" style="WIDTH: 16px; HEIGHT: 20px" type="hidden" size="1" name="hdnCurrentPage"
								runat="server"><INPUT id="hdnBoStatus" style="WIDTH: 18px; HEIGHT: 19px" type="hidden" size="1" name="hdnBoStatus"
								runat="server"><INPUT id="hdnBusinessDate" style="WIDTH: 18px; HEIGHT: 19px" type="hidden" size="1" name="hdnBusinessDate"
								runat="server"><INPUT id="hdnRejectionCode" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" value="0"
								name="hdnRejectionCode" runat="server"><INPUT id="hdnInstId" style="WIDTH: 18px; HEIGHT: 19px" type="hidden" size="1" name="hdnInstId"
								runat="server"><INPUT id="hdnSessionUserId" style="WIDTH: 18px; HEIGHT: 19px" type="hidden" size="1" name="Hidden1"
								runat="server"><INPUT id="hdnLastModifiedOn" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1"
								name="Hidden1" runat="server"><INPUT id="hdnLastPage" style="WIDTH: 16px; HEIGHT: 20px" type="hidden" size="1" name="Hidden1"
								runat="server"><INPUT id="hdnEntryBy" style="WIDTH: 16px; HEIGHT: 20px" type="hidden" size="1" name="hdnEntryBy"
								runat="server"><INPUT id="hdnEntryOn" style="WIDTH: 16px; HEIGHT: 20px" type="hidden" size="1" name="hdnEntryOn"
								runat="server"><INPUT id="hdnAuthorisedBy" style="WIDTH: 16px; HEIGHT: 20px" type="hidden" size="1" name="hdnAuthorisedBy"
								runat="server"><INPUT id="hdnAuthorisedOn" style="WIDTH: 16px; HEIGHT: 20px" type="hidden" size="1" name="hdnAuthorisedOn"
								runat="server"><INPUT id="hdnLastModifiedBy" style="WIDTH: 16px; HEIGHT: 20px" type="hidden" size="1"
								name="hdnLastModifiedBy" runat="server"></TD>
					</TR>
				</table>
				<table id="tblAddition" width="100%" border="1" bordercolor="#ffffff">
					<tr>
						<td>Slip No.</td>
						<td>Sr No.</td>
						<td>ISIN</td>
						<td>Add. Qty</td>
						<td>Exec Date</td>
						<td>Closure Date</td>
						<td></td>
					</tr>
					<tr>
						<td align="left"><INPUT class="InputText" id="txtSlipSeries" style="WIDTH: 46px; HEIGHT: 20px" tabIndex="1"
								type="text" maxLength="8" size="6" name="txtSlipSeries" runat="server"><INPUT class="InputText" id="txtSlipNo" style="WIDTH: 91px; HEIGHT: 20px" tabIndex="1"
								type="text" maxLength="16" size="17" name="txtSlipNo" runat="server"><BUTTON class="InputButton" id="cmdSearchSlipNo" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchSlipNo_Onclick();"
								tabIndex="1" type="button" runat="server" value="Save">...</BUTTON></td>
						<td><INPUT class="InputText" id="txtSlipSrNo" style="WIDTH: 40px; HEIGHT: 20px" tabIndex="2"
								type="text" size="1" name="txtSlipSrNo" runat="server"></td>
						<td><INPUT class="InputText" id="txtIsin" style="WIDTH: 80px; HEIGHT: 20px" tabIndex="0" maxLength="12"
								size="8" name="txtClientId" runat="server" Width="137" Height="20px"><BUTTON class="InputButton" id="cmdSearchISIN1" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchISIN1_onclick()"
								tabIndex="0" name="cmd" type="button" runat="server" value="...">...</BUTTON></td>
						<td><INPUT class="InputText" id="txtAdditionalQty" style="WIDTH: 104px; HEIGHT: 20px" tabIndex="0"
								maxLength="12" size="12" name="txtAddQty" runat="server" Width="137" Height="20px"></td>
						<td><INPUT class="InputText" id="txtExecutionDate" style="WIDTH: 80px; HEIGHT: 20px" tabIndex="13"
								type="text" maxLength="10" size="8" value="dd/mm/yyyy" name="txtExecutionDate" runat="server"></td>
						<td><INPUT class="InputText" id="txtClosureDate" style="WIDTH: 80px; HEIGHT: 20px" tabIndex="14"
								type="text" maxLength="10" size="8" value="dd/mm/yyyy" name="txtClosureDate" runat="server"></td>
						<td></td>
					</tr>
					<tr>
						<td>Pledgee DP ID</td>
						<td>Pledgee Client ID</td>
						<td>Aggrement No.</td>
						<td>Deposite Date</td>
						<td>Add Req ID</td>
						<td></td>
						<td></td>
					</tr>
					<tr>
						<td><INPUT class="InputText" id="txtPledgeeDPId" style="WIDTH: 68px; HEIGHT: 20px" tabIndex="0"
								maxLength="8" size="6" name="txtAdditionalRequestId" runat="server" Width="137" Height="20px"></td>
						<td><INPUT class="InputText" id="txtPledgeeClientId" style="WIDTH: 68px; HEIGHT: 20px" tabIndex="0"
								maxLength="8" size="6" name="txtAdditionalRequestId" runat="server" Width="137" Height="20px"></td>
						<td><INPUT class="InputText" id="txtAgreementNo" style="WIDTH: 80px; HEIGHT: 20px" tabIndex="15"
								maxLength="12" size="7" name="txtAgreementNo" runat="server" Width="134px" Height="20px"></td>
						<td><INPUT class="inputText" id="txtDepositeDate" onkeydown="date_onkeydown()" style="WIDTH: 80px; HEIGHT: 20px"
								type="text" maxLength="10" onchange="CopyTo(this.value,'txtEntryOnTo')" size="11" value="dd/mm/yyyy"
								name="txtDepositeDate" runat="server"></td>
						<td><INPUT class="InputText" id="txtAdditionalRequestId" style="WIDTH: 68px; HEIGHT: 20px"
								tabIndex="0" maxLength="8" size="6" name="txtAdditionalRequestId" runat="server" Width="137"
								Height="20px"></td>
						<td></td>
						<td></td>
					</tr>
					<tr>
						<td></td>
						<td></td>
						<td><INPUT id="hdnFlag" style="WIDTH: 16px; HEIGHT: 20px" type="hidden" size="1" name="hdnLastModifiedBy"
								runat="server"></td>
						<td align="right"><INPUT class="InputButton" id="cmdAdd" style="WIDTH: 60px; HEIGHT: 20px" type="submit"
								value="Add" runat="server"></td>
						<td align="right"><INPUT class="InputButton" id="cmdEdit" style="WIDTH: 60px; HEIGHT: 20px" type="submit"
								value="Modify" name="cmdEdit" runat="server">&nbsp;<INPUT class="InputButton" id="cmdModify" style="WIDTH: 60px; HEIGHT: 20px" type="submit"
								value="Update" name="cmdModify" runat="server"></td>
						<td align="right"><INPUT class="InputButton" id="cmdDelete" style="WIDTH: 60px; HEIGHT: 20px" type="submit"
								value="Delete" name="cmdDelete" runat="server"></td>
					</tr>
					<TR>
						<TD></TD>
						<TD></TD>
						<TD></TD>
						<TD></TD>
						<TD></TD>
						<TD></TD>
					</TR>
					<tr>
						<td colSpan="7"><asp:datagrid id="DGClientLoanDtls" runat="server" Width="100%" AllowPaging="True" AutoGenerateColumns="False">
								<SelectedItemStyle BackColor="LightGray"></SelectedItemStyle>
								<ItemStyle Font-Size="Smaller" Width="10%" BackColor="#AABBCC"></ItemStyle>
								<HeaderStyle Font-Bold="True" BackColor="Silver"></HeaderStyle>
								<Columns>
									<asp:TemplateColumn HeaderText="RELEASE">
										<ItemTemplate>
											<asp:CheckBox ID="chkRelease" Runat="server" />
										</ItemTemplate>
									</asp:TemplateColumn>
									<asp:ButtonColumn DataTextField="ADDITION_REQUEST_ID" HeaderText="REQUEST ID" CommandName="AddToTextField"></asp:ButtonColumn>
									<asp:BoundColumn DataField="PLEDGE_INSTID" HeaderText="INST ID"></asp:BoundColumn>
									<asp:BoundColumn DataField="ISIN" HeaderText="ISIN"></asp:BoundColumn>
									<asp:BoundColumn DataField="ISIN_NAME" HeaderText="ISIN NAME"></asp:BoundColumn>
									<asp:BoundColumn DataField="ADDITIONAL_QTY" HeaderText="ADDED QTY"></asp:BoundColumn>
									<asp:BoundColumn DataField="DATE_OF_DEPOSIT" HeaderText="DEPOSITE DATE"></asp:BoundColumn>
									<asp:BoundColumn DataField="PLEDGE_STATUS" HeaderText="PLEDGE STATUS"></asp:BoundColumn>
									<asp:BoundColumn DataField="PLEDGED_QTY" HeaderText="PLEDGE QTY"></asp:BoundColumn>
									<asp:BoundColumn DataField="BO_STATUS_DESC" HeaderText="BO STATUS"></asp:BoundColumn>
									<asp:BoundColumn></asp:BoundColumn>
								</Columns>
								<PagerStyle NextPageText="Next &amp;gt;" PrevPageText="&amp;lt; Previous "></PagerStyle>
							</asp:datagrid></td>
					</tr>
					<TR>
						<td align="right" colSpan="7">
							<asp:Label id="lblQty" runat="server" Width="46px"></asp:Label>
							<asp:Label id="lblDepositeDate" runat="server" Width="55px"></asp:Label>
							<asp:Label id="lblISINs" runat="server" Width="56px"></asp:Label>
							<asp:label id="lblAddPledgeInstId" runat="server" Width="121px"></asp:label><asp:label id="lblRelease" runat="server" Width="121px"></asp:label>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<INPUT class="InputButton" id="cmdReleaseAdditionalEntry" type="submit" value="Release"
								runat="server"></td>
					<tr>
					</tr>
				</table>
				<table id="tblWithdrawal" width="100%" border="1" bordercolor="#ffffff">
					<tr>
						<td style="WIDTH: 165px">Slip No.</td>
						<td>Sr No.</td>
						<td>ISIN</td>
						<td>Withdraw Qty</td>
						<td>Exec Date</td>
						<td>Closure Date</td>
						<TD></TD>
					</tr>
					<tr>
						<td style="WIDTH: 165px" align="left"><INPUT class="InputText" id="txtWSlipSeries" style="WIDTH: 46px; HEIGHT: 20px" tabIndex="1"
								type="text" maxLength="8" size="6" name="txtSlipSeries" runat="server"><INPUT class="InputText" id="txtWSlipNo" style="WIDTH: 91px; HEIGHT: 20px" tabIndex="1"
								type="text" maxLength="16" size="17" name="txtSlipNo" runat="server"><BUTTON class="InputButton" id="Button1" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchSlipNo_Onclick();"
								tabIndex="1" type="button" runat="server" value="Save">...</BUTTON></td>
						<TD><INPUT class="InputText" id="txtWSlipSrNo" style="WIDTH: 40px; HEIGHT: 20px" tabIndex="2"
								type="text" size="1" name="txtSlipSrNo" runat="server"></TD>
						<td><INPUT class="InputText" id="txtWithdrawIsin" style="WIDTH: 80px; HEIGHT: 20px" tabIndex="0"
								maxLength="12" size="12" name="txtWithdrawIsin" runat="server" Width="137" Height="20px">&nbsp;<BUTTON class="InputButton" id="cmdSearchIsin" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchIsin_onclick()"
								tabIndex="0" name="cmd" type="button" runat="server" value="...">...</BUTTON></td>
						<td><INPUT class="InputText" id="txtWithdawQty" style="WIDTH: 104px; HEIGHT: 20px" tabIndex="0"
								maxLength="12" size="12" name="txtAddQty" runat="server" Width="137" Height="20px"></td>
						<td><INPUT class="InputText" id="txtWExecutionDate" style="WIDTH: 80px; HEIGHT: 20px" tabIndex="13"
								type="text" maxLength="10" size="8" value="dd/mm/yyyy" name="txtExecutionDate" runat="server"></td>
						<td><INPUT class="InputText" id="txtWClosureDate" style="WIDTH: 80px; HEIGHT: 20px" tabIndex="14"
								type="text" maxLength="10" size="8" value="dd/mm/yyyy" name="txtClosureDate" runat="server"></td>
						<td></td>
					</tr>
					<TR>
						<TD style="WIDTH: 165px" align="left">Pledgee DP ID</TD>
						<TD>Pledgee Client ID</TD>
						<TD>Agreement No.</TD>
						<TD>&nbsp;Withdrawal Date</TD>
						<TD>Withdraw Req ID</TD>
						<TD></TD>
						<TD></TD>
					</TR>
					<TR>
						<TD style="WIDTH: 165px" align="left"><INPUT class="InputText" id="txtWPledgeeDPId" style="WIDTH: 96px; HEIGHT: 20px" tabIndex="0"
								maxLength="8" size="10" name="txtAdditionalRequestId" runat="server" Width="137" Height="20px"></TD>
						<TD><INPUT class="InputText" id="txtWPledgeeClientId" style="WIDTH: 68px; HEIGHT: 20px" tabIndex="0"
								maxLength="8" size="6" name="txtAdditionalRequestId" runat="server" Width="137" Height="20px"></TD>
						<TD><INPUT class="InputText" id="txtWAgreementNo" style="WIDTH: 80px; HEIGHT: 20px" tabIndex="15"
								maxLength="12" size="7" name="txtAgreementNo" runat="server" Width="134px" Height="20px"></TD>
						<TD><INPUT class="inputText" id="txtWithdrawalDate" onkeydown="date_onkeydown()" style="WIDTH: 80px; HEIGHT: 20px"
								type="text" maxLength="10" onchange="CopyTo(this.value,'txtEntryOnTo')" size="11" value="dd/mm/yyyy"
								name="txtDepositeDate" runat="server"></TD>
						<TD><INPUT class="InputText" id="txtWithdrawReqId" style="WIDTH: 68px; HEIGHT: 20px" tabIndex="0"
								maxLength="8" size="6" name="txtWithdrawReqId" runat="server" Width="137" Height="20px"></TD>
						<TD></TD>
						<TD></TD>
					</TR>
					<tr>
						<td style="WIDTH: 165px"></td>
						<TD></TD>
						<td><INPUT id="hdnWFlag" style="WIDTH: 16px; HEIGHT: 20px" type="hidden" size="1" name="hdnWFlag"
								runat="server"></td>
						<td align="right"><INPUT class="InputButton" id="cmdAddWithdrawal" style="WIDTH: 60px; HEIGHT: 20px" type="submit"
								value="Add" name="cmdAddWithdrawal" runat="server"></td>
						<td align="right"><INPUT class="InputButton" id="cmdEditWithdraw" style="WIDTH: 60px; HEIGHT: 20px" type="submit"
								value="Modify" name="cmdEditWithdraw" runat="server"><INPUT class="InputButton" id="cmdModifyWithdrawal" style="WIDTH: 60px; HEIGHT: 20px" type="submit"
								value="Update" name="cmdModifyWithdrawal" runat="server"></td>
						<td align="right"><INPUT class="InputButton" id="cmdDeleteWithdrawal" style="WIDTH: 60px; HEIGHT: 20px" type="submit"
								value="Delete" name="cmdDeleteWithdrawal" runat="server"></td>
					</tr>
					<TR>
						<TD style="WIDTH: 165px"></TD>
						<TD></TD>
						<TD></TD>
						<TD align="right"></TD>
						<TD align="right"></TD>
						<TD align="right"></TD>
					</TR>
					<TR>
						<td colSpan="7"><asp:datagrid id="DGWithdrawal" runat="server" Width="100%" AllowPaging="True" OnItemCommand="DGWithdrawal_Command"
								AutoGenerateColumns="False">
								<SelectedItemStyle BackColor="LightGray"></SelectedItemStyle>
								<ItemStyle Font-Size="Smaller" Width="10%" BackColor="#AABBCC"></ItemStyle>
								<HeaderStyle Font-Bold="True" BackColor="Silver"></HeaderStyle>
								<Columns>
									<asp:TemplateColumn HeaderText="RELEASE">
										<ItemTemplate>
											<asp:CheckBox ID="chkReleaseWithdrawalRequest" Runat="server" />
										</ItemTemplate>
									</asp:TemplateColumn>
									<asp:ButtonColumn DataTextField="WITHDRAW_REQUEST_ID" HeaderText="REQUEST ID" CommandName="AddToTextField"></asp:ButtonColumn>
									<asp:BoundColumn DataField="UNPLEDGE_INSTID" HeaderText="INST ID"></asp:BoundColumn>
									<asp:BoundColumn DataField="ISIN" HeaderText="ISIN"></asp:BoundColumn>
									<asp:BoundColumn DataField="ISIN_NAME" HeaderText="ISIN NAME"></asp:BoundColumn>
									<asp:BoundColumn DataField="WITHDRAWAL_QTY" HeaderText="WITHDRAW QTY"></asp:BoundColumn>
									<asp:BoundColumn DataField="DATE_OF_WITHDRAW" HeaderText="WITHDRAW DATE"></asp:BoundColumn>
									<asp:BoundColumn DataField="UNPLEDGE_STATUS" HeaderText="UNPLEDGE STATUS"></asp:BoundColumn>
									<asp:BoundColumn DataField="UNPLEDGED_QTY" HeaderText="UNPLEDGE QTY"></asp:BoundColumn>
									<asp:BoundColumn DataField="BO_STATUS_DESC" HeaderText="BO STATUS"></asp:BoundColumn>
									<asp:BoundColumn></asp:BoundColumn>
								</Columns>
								<PagerStyle NextPageText="Next &amp;gt;" PrevPageText="&amp;lt; Previous "></PagerStyle>
							</asp:datagrid></td>
					</TR>
					<tr>
						<td align="right" colSpan="7"><INPUT class="inputbutton" id="cmdReleaseWithdrawalRequest" accessKey="x" type="submit"
								value="Release" name="cmdRelease" runat="server"></td>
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
