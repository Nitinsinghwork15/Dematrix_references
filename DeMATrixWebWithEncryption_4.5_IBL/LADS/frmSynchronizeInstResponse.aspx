<%@ Page language="c#" Codebehind="frmSynchronizeInstResponse.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.LADS.frmSynchronizeInstResponse" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>frmSynchronizeInstResponse</title>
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
		function ValidateSearchFilter()
		{
			if(document.all("hdnLadsId").value=="")
			{
				alert("Select Record For Modification");
				return false;
			}
			return true;
			
		}
		function cmdSynchronize_click()
		{	
			var sError;
			sError="";
			var ReqValues = document.all("hdnReqDetails").value;
			//alert(ReqValues);
			if(document.all("RdSummary").checked==true)
			{
				if(document.all("chkPageSynchronizeAll").checked==false)
				{
					sError="please select Synchronize All Option. ";	
				}	
			}
			if(document.all("RdDetail").checked==true)
			{
				if(ReqValues=="")
				{
					sError="please select at least one Request.";	
				}	
			}
			if(sError=="")
			{
				return true;
			}	
			else
			{
				alert(sError);
				return false;
			}
		}
		function chkPageSynchronizeAll_Onclick(Status)
		{
			//alert(document.all("hdnReqDetails").value);
			document.all("hdnReqDetails").value="";
			for(var i=0;i<document.all.length;i++)
			{
				var ele=document.all(i);
				if(ele.name=="chkALLSynch")
				{
					ele.checked=Status;
					chkSynch_Onclick(ele.value, Status);
				}
			}
			document.all("chkSynchAll").checked=false;
			for(var i=0;i<document.all.length;i++)
			{
				var ele=document.all(i);
				if(ele.name=="chkSynch")
				{
					ele.checked=false;
				}
			}
			
			//alert(document.all("hdnReqDetails").value);
		}
		function chkSynchAll_Onclick(Status)
		{	
			//alert(document.all("hdnReqDetails").value);
			if(document.all("chkPageSynchronizeAll").checked==true)
			{
				alert("Please Uncheck the Synchronize All Option \nfirst for selecting individual Requests.");
				document.all("chkSynchAll").checked=false;
				return;
			}
			for(var i=0;i<document.all.length;i++)
			{
				var ele=document.all(i);
				if(ele.name=="chkSynch")
				{
					ele.checked=Status;
					chkSynch_Onclick(ele.value, Status);
				}
			}
			
			//alert(document.all("hdnReqDetails").value);
		}
		function chkSynchOnRow_Onclick(iReq,bchkFlag)
		{
			//alert(document.all("hdnReqDetails").value);
			if(document.all("chkPageSynchronizeAll").checked==true)
			{
				alert("Please Uncheck the Synchronize All Option \nfirst for selecting individual Requests.");
				var iReqStr=iReq;
				iReqStr=iReqStr.replace("|","");
				document.getElementById("chkSynch"+ iReqStr).checked=false;
				//for(var i=0;i<document.all.length;i++)
				//{
				//	var ele=document.all(i);
				//	if(ele.name=="chkSynch")
				//	{
				//		ele.checked=false;
				//	}
				//}
				return;
			}
			chkSynch_Onclick(iReq,bchkFlag);
			//alert(document.all("hdnReqDetails").value);
		}
		function chkSynch_Onclick(iReq,bchkFlag)
		{
			iReq=iReq + ',';
			var sReqValues = document.all("hdnReqDetails").value;
			sReqValues= sReqValues.replace(iReq,"");
			if(bchkFlag == true)
			{
				sReqValues=sReqValues+ iReq;
			}
			document.all("hdnReqDetails").value=sReqValues;
		}
		function cmdSearchBranch_onclick()
		{
			var oArg = null;
			var retVal = window.showModalDialog("../NSDL/FrameBranchHelpList.htm",oArg);			
			if (retVal != null)
			{				
				document.all("txtBranch").value =retVal.BranchCode;
			}
		}
		
		function addhandlers(f)
		{

			try{document.all("lstSearchInstType").focus();} 
			catch(e){}
			
			for(var i = 0; i < f.length; i++){
				var e = f[i];      
		         
			// numbers  
				if (e.name == "txtLADSBatchNo"|| 
							e.name == "txtDematrixBatchNo" ||
							e.name == "txtLoanReqFrom" ||
							e.name == "txtLoanReqTo" ||
							e.name == "txtLADSAcctIDTo" || 
							e.name == "txtLADSAcctIDFrom" || 
							e.name == "txtBranch" ||
							e.name == "txtClientID")
				{        
					e.onkeypress = new Function ("eventHandler('NUMBER')");		
				}
				else if (e.name == "txtEntryOnFromDate" || e.name == "txtEntryOnToDate")
				{        
					e.onkeydown = new Function("date_onkeydown();");								
				}         
				else if (
							e.name == "txtDPId" ||
							e.name == "txtSeq803From"|| 
							e.name == "txtSeq803To"|| 
							e.name == "txtLoanReqFrom"|| 
							e.name == "txtLoanReqTo"
						)
					{        
						e.onkeypress = new Function ("eventHandler('STRING')") ;
					} 
				}      
				return true ;
		}

		function body_onLoad()
		{	
			//txtSearchAcctName.disabled=false;
			
			BranchCode = window.parent.frames("Header").document.all('lblBranch').innerText
			var sBranchCode=BranchCode;
			var SearchLADSAcctIDFrom = "";
			var BranchCodeLen = BranchCode.length;
			BranchCode = BranchCode.substring(BranchCodeLen-3, BranchCodeLen );
			
			addhandlers(document.all);
			document.all("txtLoanReqSeqFrom").value="R803"+BranchCode;
			document.all("txtLoanReqSeqTo").value="R803"+BranchCode;
			//document.all("txtLoanReqSeqFrom").readOnly=true;
			//document.all("txtLoanReqSeqTo").readOnly=true;
			var businessdate=window.parent.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;
			//if(document.all("txtEntryOnFromDate").value=="dd/mm/yyyy" ||document.all("txtEntryOnFromDate").value=="")
			//{
			//	document.all("txtEntryOnFromDate").value=businessdate;
			//}
			//if(document.all("txtEntryOnToDate").value=="dd/mm/yyyy" ||document.all("txtEntryOnToDate").value=="")
			//{
			//	document.all("txtEntryOnToDate").value=businessdate;
			//}
			document.all("txtSeq803From").value="L801"+BranchCode;
			document.all("txtSeq803To").value="L801"+BranchCode;
			if(sBranchCode!="000000")
			{
				document.all("txtSeq803From").readOnly=true;
				document.all("txtSeq803To").readOnly=true;
			}
			//document.all("xmlSynchronizeALL").style.display ="none";
			lstRequestType_Change();
		}

		function lstRequestType_Change()
		{
			if(document.all("lstRequestType").value=="REQ")
			{
				document.all("txtLoanReqSeqFrom").value="R803"+BranchCode;
				document.all("txtLoanReqSeqTo").value="R803"+BranchCode;
				document.all("txtLoanReqSeqFrom").readOnly=false;
				document.all("txtLoanReqSeqTo").readOnly=false;
				document.all("txtLoanReqFrom").readOnly=false;
				document.all("txtLoanReqTo").readOnly=false;
			}
			if(document.all("lstRequestType").value=="LIQ")
			{
				document.all("txtLoanReqSeqFrom").value="R805"+BranchCode;
				document.all("txtLoanReqSeqTo").value="R805"+BranchCode;
				document.all("txtLoanReqSeqFrom").readOnly=false;
				document.all("txtLoanReqSeqTo").readOnly=false;
				document.all("txtLoanReqFrom").readOnly=false;
				document.all("txtLoanReqTo").readOnly=false;
			}
			if(document.all("lstRequestType").value=="ALL")
			{
				document.all("txtLoanReqSeqFrom").value="";
				document.all("txtLoanReqSeqTo").value="";
				document.all("txtLoanReqSeqFrom").readOnly=true;
				document.all("txtLoanReqSeqTo").readOnly=true;
				document.all("txtLoanReqFrom").value="";
				document.all("txtLoanReqTo").value="";
				document.all("txtLoanReqFrom").readOnly=true;
				document.all("txtLoanReqTo").readOnly=true;
			}	
		}
		
		function Clear_Click()
		{
			document.all("txtBranch").value="";
			document.all("txtDPId").value="";
			document.all("txtClientID").value="";
			document.all("RdSummary").selected=true;
			document.all("txtLADSBatchNo").value="";
			document.all("txtDematrixBatchNo").value="";
			document.all("txtEntryOnFromDate").value="dd/mm/yyyy";
			document.all("txtEntryOnToDate").value="dd/mm/yyyy";
			document.all("txtLoanReqFrom").value="";
			document.all("txtLoanReqTo").value="";
			document.all("txtLADSAcctIDFrom").value="";
			document.all("txtLADSAcctIDTo").value="";
			document.all("lstRequestType").value="ALL";
			document.all("lstDematrixStatus").value="0";
			document.all("lstLADSStatus").value="4";
		}
		function ValidateSearch_Filter()
		{
			var EntryOnFrom= document.all("txtEntryOnFromDate").value;
			var EntryOnTo= document.all("txtEntryOnToDate").value;
			
			var LADSAcctIDFrom= document.all("txtLADSAcctIDFrom").value;
			var LADSAcctIDTo= document.all("txtLADSAcctIDTo").value;
			var LoanReqFrom= document.all("txtLoanReqFrom").value;
			var LoanReqTo= document.all("txtLoanReqTo").value;
			
			var sErrors="";
			
			
			if((LADSAcctIDFrom!="" && LADSAcctIDTo=="")||(LADSAcctIDFrom=="" && LADSAcctIDTo!=""))
			{
				sErrors=sErrors+"Enter Valid LADS Acct ID Range"+"\n";
			}

			if(LADSAcctIDFrom!="" && LADSAcctIDTo!="")
			{
				if(LADSAcctIDFrom > LADSAcctIDTo)
				{
					sErrors=sErrors+"To LADS Acct ID Should Be Greater Than From LADS Acct ID"+"\n";
				}
			}			
			
			if((LoanReqFrom!="" && LoanReqTo=="")||(LoanReqFrom=="" && LoanReqTo!=""))
			{
				sErrors=sErrors+"Enter Valid LADS Request Range"+"\n";
			}

			if(LoanReqFrom!="" && LoanReqTo!="")
			{
				if(LoanReqFrom > LoanReqTo)
				{
					sErrors=sErrors+"To LADS Request Should Be Greater Than From LADS Request"+"\n";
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
			<form id="frmSynchronizeInstResponse" method="post" runat="server">
				<table id="outerframe" width="100%">
					<TR>
						<TD><asp:label id="lblTitle" runat="server" Font-Bold="True" Width="413px" Font-Size="X-Small"
								CssClass="pageTitle">LADS Request Synchronization</asp:label></TD>
					</TR>
					<TR>
						<TD style="HEIGHT: 24px"><asp:label id="lblMessage" runat="server" CssClass="cslmsg" ForeColor="#C00000" WIDTH="526px"
								EnableViewState="False"></asp:label><INPUT id="hdnTabNo" style="DISPLAY: none; WIDTH: 13px; HEIGHT: 19px" type="text" maxLength="2"
								size="1" value="1" name="hdnTabNo" runat="server"> <INPUT id="hdnReqDetails" style="WIDTH: 18px; HEIGHT: 19px" type="hidden" size="1" name="hdnReqDetails"
								runat="server"> <INPUT id="hdnAcctDeletionReason" style="WIDTH: 18px; HEIGHT: 19px" type="hidden" size="1"
								name="hdnVoucherDtlsValues" runat="server"><INPUT id="hdncurrenPG" style="WIDTH: 18px; HEIGHT: 19px" type="hidden" size="1" name="hdncurrenPG"
								runat="server"></TD>
					</TR>
					<tr>
						<td width="100%">
							<TABLE style="WIDTH: 100%">
								<TBODY>
									<TR>
										<TD>Transaction type
										</TD>
										<TD><SELECT id="lstRequestType" style="WIDTH: 144px; HEIGHT: 20px" onclick="lstRequestType_Change();"
												tabIndex="3" name="lstLoanType" runat="server">
												<OPTION value="ALL" selected>--- ALL ---</OPTION>
												<OPTION value="REQ">Request</OPTION>
												<OPTION value="LIQ">Liquidation</OPTION>
											</SELECT></TD>
										<TD>Summary / Detail</TD>
										<TD><INPUT id="RdSummary" type="radio" name="RdType" runat="server">&nbsp;Summary&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
											<INPUT id="RdDetail" type="radio" CHECKED name="RdType" runat="server">&nbsp; 
											Detail</TD>
									</TR>
									<TR>
										<TD>LADS Status</TD>
										<TD><SELECT id="lstLADSStatus" style="WIDTH: 144px; HEIGHT: 20px" name="lstClientType" runat="server"><OPTION value="4" selected>--- 
													ALL ---</OPTION>
												<OPTION value="0">Pending</OPTION>
												<OPTION value="1">Synchronized</OPTION>
												<OPTION value="2">Confirmation Pending</OPTION>
												<OPTION value="3">Confirmation Resp pending</OPTION>
											</SELECT></TD>
										<TD>Entry On From</TD>
										<TD><INPUT class="inputtext" style="WIDTH: 80px; HEIGHT: 20px" type="text" maxLength="10" size="8"
												name="txtEntryOnFromDate" runat="server" id="txtEntryOnFromDate" value="dd/mm/yyyy">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 
											&nbsp;&nbsp;&nbsp;To&nbsp;&nbsp;<INPUT class="inputtext" id="txtEntryOnToDate" style="WIDTH: 80px; HEIGHT: 20px" type="text"
												maxLength="10" size="8" name="txtEntryOnToDate" runat="server" value="dd/mm/yyyy"></TD>
									</TR>
									<TR>
										<TD>Dematrix Status</TD>
										<TD><SELECT id="lstDematrixStatus" style="WIDTH: 144px; HEIGHT: 20px" name="lstClientType" runat="server"><OPTION value="0" selected>--- 
													ALL ---</OPTION>
												<OPTION value="1">Released</OPTION>
												<OPTION value="2">Exported</OPTION>
												<OPTION value="3">Captured at DPM</OPTION>
												<OPTION value="4">Rejected at Import Export</OPTION>
											</SELECT></TD>
										<TD style="WIDTH: 112px; HEIGHT: 23px">Batch No</TD>
										<TD><INPUT class="inputtext" id="txtLADSBatchNo" style="WIDTH: 100px; HEIGHT: 20px" type="text"
												maxLength="8" size="18" name="Text2" runat="server"></TD>
									</TR>
									<TR>
										<TD>Branch</TD>
										<TD><INPUT class="inputtext" id="txtBranch" style="WIDTH: 100px; HEIGHT: 20px" type="text"
												maxLength="8" size="18" name="Text2" runat="server">&nbsp;<INPUT class="inputbutton" id="cmdSearchBranch" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchBranch_onclick();"
												type="button" value="..." name="cmdSearchBranch" runat="server"></TD>
										<TD>Dematrix Batch No</TD>
										<TD><INPUT class="inputtext" id="txtDematrixBatchNo" style="WIDTH: 100px; HEIGHT: 20px" type="text"
												maxLength="8" size="18" name="Text2" runat="server"></TD>
									</TR>
									<TR>
										<TD>DP ID</TD>
										<TD><INPUT class="inputtext" id="txtDPId" style="WIDTH: 100px; HEIGHT: 20px" type="text" maxLength="8"
												size="18" name="Text2" runat="server"></TD>
										<TD>LADS Req No&nbsp;From</TD>
										<TD><INPUT class="inputtext" id="txtLoanReqSeqFrom" style="WIDTH: 59px; HEIGHT: 20px" type="text"
												maxLength="7" size="4" name="txtLoanReqSeqFrom" runat="server">&nbsp;<INPUT class="inputtext" id="txtLoanReqFrom" style="WIDTH: 70px; HEIGHT: 20px" type="text"
												maxLength="5" onchange="addZerosToLeft(this);CopyTo(this.value,'txtSearchLoanReqTo');" size="6" name="txtSearchLoanReqFrom" runat="server">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 
											To &nbsp; <INPUT class="inputtext" id="txtLoanReqSeqTo" style="WIDTH: 56px; HEIGHT: 20px" type="text"
												maxLength="7" size="4" name="txtLoanReqSeqTo" runat="server">&nbsp;<INPUT class="inputtext" id="txtLoanReqTo" style="WIDTH: 72px; HEIGHT: 20px" type="text"
												maxLength="5" onchange="addZerosToLeft(this);" size="6" name="txtSearchLoanReqTo" runat="server"></TD>
									</TR>
									<TR>
										<TD>Client ID</TD>
										<TD><INPUT class="inputtext" id="txtClientID" style="WIDTH: 100px; HEIGHT: 20px" type="text"
												maxLength="8" size="18" name="Text2" runat="server">&nbsp;<INPUT class="inputbutton" id="cmdSearchClient" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchBranchLadsOutstanding_onclick();"
												type="button" value="..." name="cmdSearchBranchLadsOutstanding" runat="server"></TD>
										<TD>LADS Acct ID From</TD>
										<TD><INPUT class="inputtext" id="txtSeq803From" style="WIDTH: 59px; HEIGHT: 20px" type="text"
												maxLength="7" size="4" name="txtSeq803From" runat="server">&nbsp;<INPUT class="inputtext" id="txtLADSAcctIDFrom" style="WIDTH: 70px; HEIGHT: 20px" type="text"
												maxLength="7" onchange="addZerosToLeft(this);CopyTo(this.value,'txtSearchLADSAcctIDTo');" size="6" name="Text2" runat="server">&nbsp;<BUTTON class="InputButton" id="cmdSearchFAcctID" style="WIDTH: 20px; HEIGHT: 20px" onclick="ShowLadsAcctHelpList('txtSeq803From','txtLADSAcctIDFrom',null,null,null,null);"
												type="button" runat="server" value="Save">...</BUTTON>&nbsp; To &nbsp; <INPUT class="inputtext" id="txtSeq803To" style="WIDTH: 55px; HEIGHT: 20px" type="text"
												maxLength="7" size="3" name="txtSeq803To" runat="server">&nbsp;<INPUT class="inputtext" id="txtLADSAcctIDTo" style="WIDTH: 72px; HEIGHT: 20px" type="text"
												maxLength="7" onchange="addZerosToLeft(this);" size="6" name="Text2" runat="server">&nbsp;<BUTTON class="InputButton" id="cmdSearchTAcctID" style="WIDTH: 20px; HEIGHT: 20px" onclick="ShowLadsAcctHelpList('txtSeq803To','txtLADSAcctIDTo',null,null,null,null);"
												type="button" runat="server" value="Save">...</BUTTON></TD>
									</TR>
									<TR>
										<TD></TD>
										<TD></TD>
										<TD><INPUT id="hdnCurrentPage" style="WIDTH: 16px; HEIGHT: 15px" type="hidden" size="1" name="hdnCurrentPage"
												runat="server"><INPUT id="hdnTotalPage" style="WIDTH: 16px; HEIGHT: 12px" type="hidden" size="1" name="hdnTotalPage"
												runat="server"><INPUT id="hdnLastPage" style="WIDTH: 16px; HEIGHT: 8px" type="hidden" size="1" name="Hidden1"
												runat="server"><INPUT id="hdnLadsId" style="WIDTH: 16px; HEIGHT: 15px" type="hidden" size="1" name="hdnLadsId"
												runat="server"><INPUT id="hdnStatus" style="WIDTH: 16px; HEIGHT: 15px" type="hidden" size="1" name="hdnStatus"
												runat="server"><INPUT id="hdnUserID" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
												name="hdnUserID" runat="server"><INPUT id="hdnMode" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
												name="hdnMode" runat="server"></TD>
										<TD align="right"><INPUT class="inputbutton" id="cmdSearch" style="WIDTH: 80px; HEIGHT: 20px" accessKey="S"
												onclick="return ValidateSearch_Filter();" type="submit" value="Search" name="cmdSearch" runat="server">&nbsp;<INPUT class="inputbutton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="S"
												onclick="Clear_Click();" type="button" value="Clear" name="cmdClear">
										</TD>
									</TR>
								</TBODY>
							</TABLE>
							<INPUT class="inputbutton" id="cmdSynchronize" style="WIDTH: 96px; HEIGHT: 20px" accessKey="S"
								onclick="return cmdSynchronize_click();" type="submit" value="Synchronize" name="cmdSynchronize"
								runat="server">&nbsp;<INPUT class="inputbutton" id="cmdView" style="WIDTH: 96px; HEIGHT: 20px" accessKey="S"
								onclick="return ValidateSearchFilter();" type="submit" value="View" name="cmdSynchronize" runat="server">
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<INPUT id="chkPageSynchronizeAll" onclick="chkPageSynchronizeAll_Onclick(this.checked);"
								type="checkbox" runat="server">&nbsp;Synchronize 
							All&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<INPUT id="chkAutoGenerateConfirmation" type="checkbox" CHECKED name="Checkbox1" runat="server">&nbsp;Auto 
							Generate Confirmation
						</td>
					</tr>
					<TR>
						<TD><INPUT class="inputButton" id="cmdFirst" style="DISPLAY: none; WIDTH: 20px; HEIGHT: 20px"
								disabled type="button" value="<<" name="cmdFirst" runat="server">&nbsp;<INPUT class="inputButton" id="cmdPrev" style="DISPLAY: none; WIDTH: 20px; HEIGHT: 20px"
								disabled type="button" value="<" name="cmdFirst" runat="server">
							<asp:label id="lblPageDetails" runat="server" Width="124px"></asp:label>&nbsp;<INPUT class="inputButton" id="cmdNext" style="DISPLAY: none; WIDTH: 20px; HEIGHT: 20px"
								disabled type="button" value=">" name="cmdNext" runat="server">&nbsp;<INPUT class="inputButton" id="cmdLast" style="DISPLAY: none; WIDTH: 20px; HEIGHT: 20px"
								disabled type="button" value=">>" name="cmdLast" runat="server">
							<asp:label id="lblTotalRecords" runat="server" Width="164px"></asp:label></TD>
					</TR>
					<TR>
						<TD><asp:xml id="xmlSynchronizeDetails" runat="server" TransformSource="css/SynchronizationDetails.xslt"></asp:xml></TD>
					</TR>
					<tr>
						<td></td>
					</tr>
					<TR>
						<TD><asp:xml id="xmlSynchronizeSummary" runat="server" TransformSource="css/SynchronizationSummary.xslt"></asp:xml></TD>
					</TR>
					<tr>
						<td></td>
					</tr>
					<TR>
						<TD style="DISPLAY: none"><asp:xml id="xmlSynchronizeALL" runat="server" TransformSource="css/SynchronizationAllDetails.xslt"></asp:xml></TD>
					</TR>
				</table>
			</form>
		</DIV>
	</BODY>
</HTML>
