<%@ Page language="c#" Codebehind="frmViewLoanRequests.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.LADS.frmViewLoanRequests" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>frmViewLoanRequests</title>
		<meta content="Microsoft Visual Studio .NET 7.1" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<!--<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>-->
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/tabsheet.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<script language="javascript">

		var BranchCode = "";
		function addhandlers(f)
		{

			try{document.all("lstSearchInstType").focus();} 
			catch(e){}
			
			for(var i = 0; i < f.length; i++){
				var e = f[i];      
		         
			// numbers  
				if (e.name == "txtSearchToPledgeNo"|| 
							e.name == "txtSearchFromPledgeNo" || 
							e.name == "txtSearchClientIDFrom" || 
							e.name == "txtSearchClientIDTo" || 
							e.name == "txtSearchBranch")
				{        
					e.onkeypress = new Function ("eventHandler('NUMBER')");		
				}
				else if (e.name == "txtSearchEntryOnFrom"|| 
							e.name == "txtSearchEntryOnTo")
					{        
						e.onkeydown = new Function("date_onkeydown();");								
					}          
				else if (e.name == "txtSearchIsin")
					{        
						e.onkeypress = new Function ("eventHandler('ISIN')");								
					} 
				else if (
							e.name == "txtSearchDPID" || 
							e.name == "txtSearchLADSAcctIDFrom" || 
							e.name == "txtSearchLADSAcctIDTo"|| 
							e.name == "txtSearchAcctName"|| 
							e.name == "txtSearchLoanReqFrom"|| 
							e.name == "txtSearchLoanReqTo"
						)
					{        
						e.onkeypress = new Function ("eventHandler('STRING')") ;
					} 
				}      
				return true ;
		}

		function ValidateSearchFilter(mode)
		{
			if(document.all("hdnLadsId").value=="")
			{
				if(mode=="MODIFY")
					alert("Select Record For Modification");
				if(mode=="VIEW")
					alert("Select Record For View");
				if(mode=="REJECT")
					alert("Select Record For Rejection");
					
				if(mode=="CANCEL")
					alert("Select Record For Cancellation");
				if(mode=="RELEASE")
					alert("Select Record For Release");										
				return false;
			}
			if (mode=="REJECT")
				cmdReject_click();
			
			return true;
			
		}

		function body_onLoad()
		{	
			//txtSearchAcctName.disabled=false;
			
			BranchCode = window.parent.frames("Header").document.all('lblBranch').innerText
			var SearchLADSAcctIDFrom = "";
			var BranchCodeLen = BranchCode.length;
			BranchCode = BranchCode.substring(BranchCodeLen-3, BranchCodeLen );
			
			addhandlers(document.all);
			document.all("txtLoanReqSeqFrom").value="R803"
			document.all("txtLoanReqSeqTo").value="R803"
			document.all("txtLoanReqSeqFrom").readOnly=true;
			document.all("txtLoanReqSeqTo").readOnly=true;
			var businessdate=window.parent.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;
			if(document.all("txtSearchEntryOnFrom").value=="dd/mm/yyyy" ||document.all("txtSearchEntryOnFrom").value=="")
			{
				document.all("txtSearchEntryOnFrom").value=businessdate;
			}
			if(document.all("txtSearchEntryOnTo").value=="dd/mm/yyyy" ||document.all("txtSearchEntryOnTo").value=="")
			{
				document.all("txtSearchEntryOnTo").value=businessdate;
			}
			document.all("txtSeq803From").value="L801"+BranchCode;
			document.all("txtSeq803To").value="L801"+BranchCode;
			document.all("txtSeq803From").readOnly=true;
			document.all("txtSeq803To").readOnly=true;
			 lstLoanType_Change();
			
		}

		function lstLoanType_Change()
		{
			

						
			if(document.all("lstLoanType").value=="REQ")
			{
				document.all("txtLoanReqSeqFrom").value="R803"+BranchCode;
				document.all("txtLoanReqSeqTo").value="R803"+BranchCode;
				document.all("txtLoanReqSeqFrom").readOnly=true;
				document.all("txtLoanReqSeqTo").readOnly=true;
			}
			if(document.all("lstLoanType").value=="LIQ")
			{
				document.all("txtLoanReqSeqFrom").value="R805"+BranchCode;
				document.all("txtLoanReqSeqTo").value="R805"+BranchCode;
				document.all("txtLoanReqSeqFrom").readOnly=true;
				document.all("txtLoanReqSeqTo").readOnly=true;
			}	
		}
		
		function Clear_Click()
		{
			document.all("txtSearchToPledgeNo").value="";
			document.all("txtSearchFromPledgeNo").value="";
			document.all("txtSearchClientIDFrom").value="";
			document.all("txtSearchClientIDTo").value="";
			document.all("txtSearchBranch").value="";
			document.all("txtSearchEntryOnFrom").value="dd/mm/yyyy";
			document.all("txtSearchEntryOnTo").value="dd/mm/yyyy";
			document.all("txtSearchIsin").value="";
			document.all("txtSearchDPID").value="";
			document.all("txtSearchLADSAcctIDFrom").value="";
			document.all("txtSearchLADSAcctIDTo").value="";
			document.all("txtSearchAcctName").value="";
			document.all("txtSearchLoanReqFrom").value="";
			document.all("txtSearchLoanReqTo").value="";
			document.all("lstLoanType").value="REQ";
			document.all("lstSearchStatus").value="ALL";
		}
		function ValidateSearch_Filter()
		{
			var ToPledgeNo= document.all("txtSearchToPledgeNo").value;
			var FromPledgeNo= document.all("txtSearchFromPledgeNo").value;
			var ClientIDFrom= document.all("txtSearchClientIDFrom").value;
			var ClientIDTo= document.all("txtSearchClientIDTo").value;
			var EntryOnFrom= document.all("txtSearchEntryOnFrom").value;
			var EntryOnTo= document.all("txtSearchEntryOnTo").value;
			var LADSAcctIDFrom= document.all("txtSearchLADSAcctIDFrom").value;
			var LADSAcctIDTo= document.all("txtSearchLADSAcctIDTo").value;
			var LoanReqFrom= document.all("txtSearchLoanReqFrom").value;
			var LoanReqTo= document.all("txtSearchLoanReqTo").value;
			var sErrors="";
			
			if((FromPledgeNo!="" && ToPledgeNo=="")||(FromPledgeNo=="" && ToPledgeNo!=""))
			{
				sErrors=sErrors+"Enter Valid Pledge No Range"+"\n";
			}

			if(FromPledgeNo!="" && ToPledgeNo!="")
			{
				if(FromPledgeNo > ToPledgeNo)
				{
					sErrors=sErrors+"To Pledge No Should Be Greater Than From Pledge No"+"\n";
				}
			}
			
			if((ClientIDFrom!="" && ClientIDTo=="")||(ClientIDFrom=="" && ClientIDTo!=""))
			{
				sErrors=sErrors+"Enter Valid Client ID Range"+"\n";
			}

			if(ClientIDFrom!="" && ClientIDTo!="")
			{
				if(ClientIDFrom > ClientIDTo)
				{
					sErrors=sErrors+"To Client ID Should Be Greater Than From Client ID"+"\n";
				}
			}	
			
			if((LADSAcctIDFrom!="" && LADSAcctIDTo=="")||(LADSAcctIDFrom=="" && LADSAcctIDTo!=""))
			{
				sErrors=sErrors+"Enter Valid Acct ID Range"+"\n";
			}

			if(LADSAcctIDFrom!="" && LADSAcctIDTo!="")
			{
				if(LADSAcctIDFrom > LADSAcctIDTo)
				{
					sErrors=sErrors+"To Acct ID Should Be Greater Than From Acct ID"+"\n";
				}
			}			
			
			if((LoanReqFrom!="" && LoanReqTo=="")||(LoanReqFrom=="" && LoanReqTo!=""))
			{
				sErrors=sErrors+"Enter Valid Loan Request Range"+"\n";
			}

			if(LoanReqFrom!="" && LoanReqTo!="")
			{
				if(LoanReqFrom > LoanReqTo)
				{
					sErrors=sErrors+"To Loan Request Should Be Greater Than From Loan Request"+"\n";
				}
			}
			
		if(!ValidateDate(EntryOnFrom))
		{
			sErrors = sErrors +"Invalid Serach Filter From Date"+"\n";
		}
		
		if(!ValidateDate(EntryOnTo))
		{
			sErrors = sErrors +" Invalid Serach Filter To Date"+"\n";
		}
		
		
		if((EntryOnFrom=="dd/mm/yyyy" && EntryOnTo!= "dd/mm/yyyy") || (EntryOnTo=="dd/mm/yyyy" && EntryOnFrom!= "dd/mm/yyyy"))
		{
			sErrors = sErrors +"Enter Valid Date Range"+"\n";
		}

		if((isDate(EntryOnFrom,'dd/mm/yyyy')) && isDate(EntryOnTo,'dd/mm/yyyy'))		
		{
			if(!compareDates(EntryOnFrom,EntryOnTo))
			{
			sErrors = sErrors +"To Date Must be Greater than From Date"+"\n";
			
			}
		}
			

		if(sErrors=="")
			return true;
		else
		{
			alert(sErrors);
			return false;
		}
			
		}
		function cmdReject_click()
		{
			var retVal;
			retVal=prompt("Do you really want to Reject the record, if yes the Enter Reason for Rejection else click on cancel","");
			document.all("HdnRejReason").value=retVal;
		}
		
		</script>
	</HEAD>
	<BODY onload="InitializeMenuArea();body_onLoad();">
		<DIV id="DivToggleErros" style="DISPLAY: none; Z-INDEX: 102; LEFT: 500px; COLOR: #ff0033; POSITION: absolute; TOP: 2px; BACKGROUND-COLOR: #ffffcc"
			runat="server"><SPAN id="s1" style="CURSOR: hand; BACKGROUND-COLOR: gainsboro" onclick="HideErrors();"
				runat="server">Hide Errors</SPAN>
		</DIV>
		<DIV id="divErrors" style="Z-INDEX: 103; LEFT: 500px; WIDTH: 35%; COLOR: #ff0000; POSITION: absolute; TOP: 18px; HEIGHT: 0%; BACKGROUND-COLOR: gainsboro"
			runat="server"></SPAN></DIV>
		<DIV style="Z-INDEX: 1; LEFT: 50px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 10px">
			<form id="frmViewLoanRequests" method="post" runat="server">
				<table id="outerframe" width="100%">
					<TR>
						<TD><asp:label id="lblTitle" runat="server" Font-Bold="True" Width="413px" Font-Size="X-Small"
								CssClass="pageTitle">LADS Request Management</asp:label></TD>
					</TR>
					<TR>
						<TD><asp:label id="lblMessage" runat="server" CssClass="cslmsg" ForeColor="#C00000" WIDTH="526px"
								EnableViewState="False"></asp:label><INPUT id="hdnTabNo" style="DISPLAY: none; WIDTH: 13px; HEIGHT: 19px" type="text" maxLength="2"
								size="1" value="1" name="hdnTabNo" runat="server"> <INPUT id="hdnVoucherDtlsValues" style="WIDTH: 18px; HEIGHT: 19px" type="hidden" size="1"
								name="hdnVoucherDtlsValues" runat="server"> <INPUT id="hdnAcctDeletionReason" style="WIDTH: 18px; HEIGHT: 19px" type="hidden" size="1"
								name="hdnVoucherDtlsValues" runat="server"><INPUT id="hdncurrenPG" style="WIDTH: 18px; HEIGHT: 19px" type="hidden" size="1" name="hdncurrenPG"
								runat="server"></TD>
					</TR>
					<tr>
						<td width="100%">
							<TABLE style="WIDTH: 100%">
								<TBODY>
									<TR>
										<TD>Request
										</TD>
										<TD style="WIDTH: 297px" colSpan="2"><SELECT id="lstLoanType" style="WIDTH: 118px; HEIGHT: 20px" onclick="lstLoanType_Change();"
												tabIndex="3" name="lstLoanType" runat="server">
												<OPTION value="REQ" selected>Request</OPTION>
												<OPTION value="LIQ">Liquidation</OPTION>
											</SELECT></TD>
										<TD></TD>
									</TR>
									<TR>
										<TD>Branch</TD>
										<TD><INPUT class="inputtext" id="txtSearchBranch" style="WIDTH: 100px; HEIGHT: 20px" type="text"
												maxLength="6" size="18" name="Text2" runat="server"></TD>
										<TD style="WIDTH: 150px">LADS Req No&nbsp;From</TD>
										<TD><INPUT class="inputtext" id="txtLoanReqSeqFrom" style="WIDTH: 59px; HEIGHT: 20px" type="text"
												maxLength="6" size="4" name="txtLoanReqSeqFrom" runat="server">&nbsp;<INPUT class="inputtext" id="txtSearchLoanReqFrom" style="WIDTH: 70px; HEIGHT: 20px" type="text"
												maxLength="5" onchange="addZerosToLeft(this);CopyTo(this.value,'txtSearchLoanReqTo');" size="6" name="txtSearchLoanReqFrom" runat="server">&nbsp;&nbsp;&nbsp;&nbsp; 
											&nbsp;To <INPUT class="inputtext" id="txtLoanReqSeqTo" style="WIDTH: 54px; HEIGHT: 20px" type="text"
												maxLength="6" size="3" name="txtLoanReqSeqTo" runat="server"> <INPUT class="inputtext" id="txtSearchLoanReqTo" style="WIDTH: 73px; HEIGHT: 20px" type="text"
												maxLength="5" onchange="addZerosToLeft(this);" size="6" name="txtSearchLoanReqTo" runat="server">&nbsp;</TD>
									</TR>
									<TR>
										<TD>DP ID</TD>
										<TD><INPUT class="inputtext" id="txtSearchDPID" style="WIDTH: 100px; HEIGHT: 20px" type="text"
												maxLength="8" size="18" name="Text2" runat="server"></TD>
										<TD style="WIDTH: 150px; HEIGHT: 23px">LADS Acct ID From</TD>
										<TD><INPUT class="inputtext" id="txtSeq803From" style="WIDTH: 57px; HEIGHT: 20px" type="text"
												maxLength="6" size="4" name="txtSeq803From" runat="server">&nbsp;<INPUT class="inputtext" id="txtSearchLADSAcctIDFrom" style="WIDTH: 70px; HEIGHT: 20px"
												type="text" maxLength="7" onchange="addZerosToLeft(this);CopyTo(this.value,'txtSearchLADSAcctIDTo');" size="6" name="Text2" runat="server">&nbsp;<BUTTON class="InputButton" id="cmdSearchFAcctID" style="WIDTH: 20px; HEIGHT: 20px" onclick="ShowLadsAcctHelpList('txtSeq803From','txtSearchLADSAcctIDFrom',null,null,null,null);"
												type="button" runat="server" value="Save">...</BUTTON>&nbsp;To <INPUT class="inputtext" id="txtSeq803To" style="WIDTH: 55px; HEIGHT: 20px" type="text"
												maxLength="6" size="3" name="txtSeq803To" runat="server"> <INPUT class="inputtext" id="txtSearchLADSAcctIDTo" style="WIDTH: 72px; HEIGHT: 20px" type="text"
												maxLength="7" onchange="addZerosToLeft(this);" size="6" name="Text2" runat="server">&nbsp;<BUTTON class="InputButton" id="cmdSearchTAcctID" style="WIDTH: 20px; HEIGHT: 20px" onclick="ShowLadsAcctHelpList('txtSeq803To','txtSearchLADSAcctIDTo',null,null,null,null);"
												type="button" runat="server" value="Save">...</BUTTON></TD>
									</TR>
									<TR>
										<TD>Account Name</TD>
										<TD><INPUT class="inputtext" id="txtSearchAcctName" style="WIDTH: 100px; HEIGHT: 20px" type="text"
												maxLength="8" size="18" name="Text2" runat="server"></TD>
										<TD style="WIDTH: 150px">Client ID From</TD>
										<TD><INPUT class="inputtext" id="txtSearchClientIDFrom" style="WIDTH: 100px; HEIGHT: 20px"
												type="text" maxLength="8" size="19" name="Text2" runat="server">&nbsp;&nbsp; 
											To &nbsp;<INPUT class="inputtext" id="txtSearchClientIDTo" style="WIDTH: 100px; HEIGHT: 20px" type="text"
												maxLength="8" size="18" name="Text2" runat="server"></TD>
									</TR>
									<TR>
										<TD>ISIN</TD>
										<TD><INPUT class="inputtext" id="txtSearchIsin" style="WIDTH: 100px; HEIGHT: 20px" type="text"
												maxLength="12" size="19" name="txtSearchIsin" runat="server"></TD>
										<TD style="WIDTH: 150px">Entry On From</TD>
										<TD><INPUT class="inputtext" id="txtSearchEntryOnFrom" style="WIDTH: 80px; HEIGHT: 20px" type="text"
												maxLength="10" size="8" value="dd/mm/yyyy" name="Text2" runat="server">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 
											To &nbsp;<INPUT class="inputtext" id="txtSearchEntryOnTo" style="WIDTH: 80px; HEIGHT: 20px" type="text"
												maxLength="10" size="18" value="dd/mm/yyyy" name="Text2" runat="server"></TD>
									</TR>
									<TR>
										<TD>Status
										</TD>
										<TD><SELECT id="lstSearchStatus" style="WIDTH: 144px; HEIGHT: 20px" name="lstClientType" runat="server"></SELECT></TD>
										<TD style="WIDTH: 150px">Pledge No. From</TD>
										<TD><INPUT class="inputtext" id="txtSearchFromPledgeNo" style="WIDTH: 100px; HEIGHT: 20px"
												type="text" maxLength="8" size="19" name="txtSearchFromPledgeNo" runat="server">&nbsp;&nbsp; 
											To &nbsp;<INPUT class="inputtext" id="txtSearchToPledgeNo" style="WIDTH: 100px; HEIGHT: 20px" type="text"
												maxLength="8" size="18" name="txtSearchToPledgeNo" runat="server"></TD>
									</TR>
									<TR>
										<TD></TD>
										<TD></TD>
										<TD style="WIDTH: 150px"><INPUT id="hdnCurrentPage" style="WIDTH: 16px; HEIGHT: 15px" type="hidden" size="1" name="hdnCurrentPage"
												runat="server"><INPUT id="hdnTotalPage" style="WIDTH: 16px; HEIGHT: 12px" type="hidden" size="1" name="hdnTotalPage"
												runat="server"><INPUT id="hdnLastPage" style="WIDTH: 16px; HEIGHT: 8px" type="hidden" size="1" name="Hidden1"
												runat="server"><INPUT id="hdnLadsId" style="WIDTH: 16px; HEIGHT: 15px" type="hidden" size="1" name="hdnLadsId"
												runat="server"><INPUT id="hdnStatus" style="WIDTH: 16px; HEIGHT: 15px" type="hidden" size="1" name="hdnStatus"
												runat="server"><INPUT id="hdnUserID" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
												name="hdnUserID" runat="server"><INPUT id="hdnMode" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
												name="hdnMode" runat="server"><INPUT id="HdnRejReason" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="50"
												size="1" name="hdnMode" runat="server"></TD>
										<TD align="right"><INPUT class="inputbutton" id="cmdSearch" style="WIDTH: 80px; HEIGHT: 20px" accessKey="S"
												onclick="return ValidateSearch_Filter();" type="submit" value="Search" name="cmdSearch" runat="server">&nbsp;<INPUT class="inputbutton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="S"
												onclick="Clear_Click();" type="button" value="Clear" name="cmdClear">
										</TD>
									</TR>
								</TBODY>
							</TABLE>
							<INPUT class="inputbutton" id="cmdModify" style="WIDTH: 80px; HEIGHT: 20px" disabled onclick="return ValidateSearchFilter('MODIFY');"
								type="submit" value="Modify" name="cmdModify" runat="server">&nbsp;<INPUT class="inputbutton" id="cmdView" style="WIDTH: 80px; HEIGHT: 20px" disabled accessKey="S"
								onclick="return ValidateSearchFilter('VIEW');" type="submit" value="View" name="cmdView" runat="server">&nbsp;<INPUT class="inputbutton" id="cmdReject" style="WIDTH: 80px; HEIGHT: 20px" disabled onclick="return ValidateSearchFilter('REJECT');"
								type="submit" value="Reject" name="cmdReject" runat="server">&nbsp;<INPUT class="inputbutton" id="cmdCancel" style="WIDTH: 80px; HEIGHT: 20px" disabled accessKey="S"
								onclick="return ValidateSearchFilter('CANCEL');" type="submit" value="Cancel" name="cmdCancel" runat="server">&nbsp;<INPUT class="inputbutton" id="cmdRelease" style="WIDTH: 80px; HEIGHT: 20px" disabled onclick="return ValidateSearchFilter('RELEASE');"
								type="submit" value="Release" name="cmdRelease" runat="server">
						</td>
					</tr>
					<tr>
						<td><INPUT class="inputButton" id="cmdFirst" style="DISPLAY: none; WIDTH: 20px; HEIGHT: 20px"
								disabled type="button" value="<<" name="cmdFirst" runat="server">&nbsp;<INPUT class="inputButton" id="cmdPrev" style="DISPLAY: none; WIDTH: 20px; HEIGHT: 20px"
								disabled type="button" value="<" name="cmdFirst" runat="server">
							<asp:label id="lblPageDetails" runat="server" Width="124px"></asp:label>&nbsp;<INPUT class="inputButton" id="cmdNext" style="DISPLAY: none; WIDTH: 20px; HEIGHT: 20px"
								disabled type="button" value=">" name="cmdNext" runat="server">&nbsp;<INPUT class="inputButton" id="cmdLast" style="DISPLAY: none; WIDTH: 20px; HEIGHT: 20px"
								disabled type="button" value=">>" name="cmdLast" runat="server">
							<asp:label id="lblTotalRecords" runat="server" Width="164px"></asp:label></td>
					</tr>
					<tr>
						<td><asp:xml id="xmlLoanDetails" runat="server" TransformSource="css/viewloandetails.xslt"></asp:xml></td>
					</tr>
				</table>
			</form>
		</DIV>
	</BODY>
</HTML>
