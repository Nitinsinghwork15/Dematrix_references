<%@ Page language="c#" Codebehind="POA_Search.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.POA_Search" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>ClientAccounts</title>
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/tabsheet.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/CLI_SimpleAcct.js"></SCRIPT>
		<script> 	
		function body_onLoad()
		{
			//docuemnt.all("cmdToggleFilerView");
			//alert(document.all("cmdToggleFilerView").innerHTML );//= "-" ;
			//alert(document.all("hdnToggleFilterFlag").value );
			if(document.all("hdnToggleFilterFlag").value != '')
			{
				document.all("cmdToggleFilerView").innerHTML =document.all("hdnToggleFilterFlag").value;
				onClick_cmdToggleFilerView();
			}
			
		}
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
		function cmdSearchClient_OnClick()
		{ 
			var retVal; 
			var oArg = new Object();
			//oArg.AcctType="ALL";
			
			//retVal = window.showModalDialog("FrameBOClientHelpList.htm",oArg); 
			retVal = window.showModalDialog("FramePOAHelpList.htm",oArg); 
			if (retVal != null)
			{
				document.all("txtClientId").value=retVal.SchemeCode;				
			}			
			return;
		}
	function cmdClear_onClick()
	{
		document.all("txtClientName").value = "";
		document.all("txtShortName").value = "";
		document.all("txtBranchName").value = "";
		document.all("txtFromDate").value = "dd/mm/yyyy";
		document.all("txtToDate").value = "dd/mm/yyyy";
		document.all("txtBranchCode").value = "";
		document.all("txtAcctId").value = "";
		document.all("txtLocation").value = "";
		document.all("txtBankAcctNo").value = "";
		document.all("txtLocationName").value = "";
		document.getElementById("txtClientId").value = "";
		if (document.all("lstStatus")!= null)
		{
			document.all("lstStatus").selectedIndex  = 0;	
		}		
		if (document.all("lstBeneficiaryStatus")!= null)
		{
			document.all("lstBeneficiaryStatus").selectedIndex  = 0;	
		}		
	}
	function addhandlers(f)
	{
		for(var i = 0; i < f.length; i++)
		{
			var e = f[i];      
			if(e.name == "txtPAN")
			{
				e.onkeypress = new Function ("eventHandler('PAN','')") ;
			} 
			var genericMask  = "";
			switch(e.name)
			{       		
				case "txtClientName" :																							   
						e.onkeypress = new Function ("eventHandler('STRING')");		
						break;						
				case "txtShortName" :											   
						e.onkeypress = new Function ("eventHandler('STRING')");		
						break;	 
				case "txtClientId" :											   
						e.onkeypress = new Function ("eventHandler('NUMBER')");		
						break;				
				case "txtAcctId" :	
						e.onkeypress = new Function ("eventHandler('NUMBER')");		
						break;					
				case "txtBranchCode" :	
						var genericMask  = 	"`-_/!#$%^&*\\';:()~{}<>[]\\\\?+=|\"@";										   
						e.onkeypress = new Function ("eventHandler('STRING','" + genericMask + "')");		
						break;					
				case "txtBankAcctNo" :
						var genericMask  = 	"`-_/!#$%^&*\\';:()~{}<>[]\\\\?+=|\"@";											   
						e.onkeypress = new Function ("eventHandler('STRING','" + genericMask + "')");		
						break;	        
				case "txtDpId" :											   
						e.onkeypress = new Function ("eventHandler('NUMBER')");		
						break;							
			
			}// end switch
			
			
			
		}
		return true;
	}
	function cmdSearchLocations_onclick() 
		{
			var retVal;
			retVal = window.showModalDialog("../Core/frameLocationHelpList.htm"); 
			if(retVal != null)
			{	
			document.all("txtLocation").value=retVal.LocationId; 
			document.all("txtLocationName").value=retVal.LocationName; 
			}
 
        }
	function cmdSetRejectionReason_onclick()
	{	
		var rejectionReasonCode ; 		
		var retVal ; 				
		rejReasonCode  = document.all("hdnRejectionCode").value ;
		var oArg = new Object();		  
		oArg.rejReasonCode  = rejReasonCode ;		
		var retVal = window.showModalDialog("../cdsl/Frame_RejectionReason.htm",oArg,"dialogWidth:450px;dialogHeight:400px");			
		if(retVal == null)
		{			
			return;
		}
		else 
		{
			document.all("hdnRejectionCode").value = retVal;						
			return 
		}
	}
	function cmdCancel_onClientClick()
	{
	var numOfElements ;  
	var count ;
	
	chkCollection = document.getElementsByName("chkCancel")   ;
	count  = chkCollection.length;		
	for (i=0 ; i < count ; i ++)	
	{
	if (chkCollection.item(i).checked)  	
	return true ;
	
	}
	alert ("Please select record(s) to Cancel ");		 
	return false ;
	}
   
   function cmdReject_onClientClick()	
	{
	var numOfElements ;  
	var count ;
	var bRetValue ; 
	bRetValue = false ;
	chkCollection = document.getElementsByName("chkReject");
	count  = chkCollection.length;			
	for (i=0 ; i < count ; i ++)	
	{
		if (chkCollection.item(i).checked)  	
		bRetValue = true ;	
	}
	if (!bRetValue)
		{
			alert ("Please select record(s) to Reject");		 
			return false ;
		}	
	
	if(document.all("hdnRejectionCode").value == "0" ||
		document.all("hdnRejectionCode").value =="" )
			{
				alert ("Please select rejection reason ");		 
				return false ;
			}	
	else 
		return true ;			
	}
		
	function cmdAuthorise_onClientClick()
	{
		var numOfElements ;  
		var count ;
		
		if(document.all("hdnCurrentUserId").value.trim() == document.all("hdnEntryBy").value.trim() )
		{
			alert ("Maker and Checker cannot be same.");		 
			return false ;
		}
	
		var retVal;
		if(document.all("hdnAcctType").value == "02")
		{
			if(document.all("hdbBillRateCode").value.trim().length == 0 )
			{
				retVal = confirm("No Bill Scheme is selected for the current client, do you want to continue ?");		        
			
				if (!retVal)
				{
					return false;
				}
			}	
		}	
		chkCollection = document.getElementsByName("chkStatus")   ;
		count  = chkCollection.length;		
		var selectedRecordCount = 0;
		for (i=0 ; i < count ; i ++)	
		{
			if (chkCollection.item(i).checked)  	
			{
				selectedRecordCount = selectedRecordCount + 1;
			}
		}
		document.all("hdnSelectedRecordCount").value = selectedRecordCount; 
		if(selectedRecordCount > 0 )
		{
			return true;
		}
		else
		{	
			alert ("Please select record(s) to release ");		 
			return false ;
		}
   }
	
	function cmdBranchSearch_onClick()
		{	var oArg = null;		
			var retVal = window.showModalDialog("FrameBranchHelpList.htm",oArg);			
			if (retVal != null)
			{
				document.getElementById("txtBranchCode").value = retVal.BranchCode ;
				document.getElementById("txtBranchName").value = retVal.BranchName;
				
			}			
		}	
	
	function cmdSearchClientAcct_onClick()
	{
		var sRetValue = true 
		var fromDate = document.all("txtFromDate").value ;
		var toDate  = document.all("txtToDate").value ;
		var errMessage ;	
		if (fromDate.toString()!= "dd/mm/yyyy" )
		{		
			if (isDate(fromDate)!=1 )		
			{
			alert("Incorrect from date ");
			return (false);
			}
		}
		
		if (toDate.toString()!= "dd/mm/yyyy" )
		{		
			if (isDate(toDate)!=1)		
			{
			alert("Incorrect to date");
			return (false);	
			}
		}
		if((fromDate=="dd/mm/yyyy" && toDate!= "dd/mm/yyyy") || (toDate=="dd/mm/yyyy" && fromDate!= "dd/mm/yyyy"))
		{
			alert ("Enter Valid Date Range");
			return (false);	
		}
		if(fromDate.toString()!= "dd/mm/yyyy" && toDate.toString()!= "dd/mm/yyyy")		
		{
			if(!compareDates(fromDate,toDate))
			{
				alert ("To Date Must be Greater than From Date");	
				return (false);			
			}
		}
		return(true);
	
	}
		
	function onClick_cmdToggleFilerView()
	{
 	var fltrDlg ;
 	fltrDlg = document.all("pnlClientAccountSearch") 	
	if (fltrDlg.style.display == "none")	
	{
		fltrDlg.style.display = "block";
		document.all("cmdToggleFilerView").innerHTML = "-" ;
		}
		
	else
	{		
		fltrDlg.style.display = "none";	
		document.all("cmdToggleFilerView").innerHTML = "+" ;
		}
		
	return ;
	}
	
	function txtBranchName_onblur()
	{
	var BranchName =  document.getElementById("txtBranchName");
	if(BranchName.value.toString()=="")
	document.all ("txtBranchCode").value = "";	
	
	
	} 
	
	function cmdModify_Click()
	{
		if(document.all ("htxtSelectedItem").value == "")
		{
			alert("Please Select Record To Modify");
			return false;	
		}
		else
			return true;
	}

	function cmdView_Click()
	{
		if(document.all ("htxtSelectedItem").value == "")
		{
			alert("Please Select Record To View");
			return false;	
		}
		else
			return true;
	}
		
	
		</script>
	</HEAD>
	<body onload="InitializeMenuArea();addhandlers(document.all);body_onLoad();">
		<DIV style="Z-INDEX: 1; LEFT: 34px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 10px">
			<form id="POA_Search" method="post" runat="server">
				<TABLE id="pnlClientAcounts" cellSpacing="0" cellPadding="0" width="100%" align="left"
					border="0">
					<TBODY>
						<TR>
							<TD style="HEIGHT: 14px" vAlign="top" align="left">&nbsp;&nbsp;&nbsp;&nbsp;<button class="inputButton" id="cmdToggleFilerView" style="WIDTH: 20px; HEIGHT: 20px" onclick="onClick_cmdToggleFilerView()"
									name="cmdToggleFilerView" type="button" runat="server">-</button>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<INPUT id="hdnHelpFileName" style="WIDTH: 105px; HEIGHT: 19px" type="hidden" size="12"
									value="../CDSL/Help/1033/help_AccountSearch.htm" name="hdnHelpFileName">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
								<asp:label id="lblTitle" runat="server" CssClass="pageTitle" Width="352px"></asp:label>&nbsp;&nbsp;
							</TD>
						</TR>
						<TR>
							<TD vAlign="top">
								<TABLE style="WIDTH: 695px" cellSpacing="1" cellPadding="1" width="695" border="0">
									<TBODY>
										<TR>
											<TD>
												<TABLE id="TABLE_1" cellSpacing="0" cellPadding="0" border="1">
													<tr>
														<td>
															<!--- filter Table -->
															<TABLE id="pnlClientAccountSearch" style="BORDER-RIGHT: #000000 1px solid; BORDER-TOP: #000000 1px solid; BORDER-LEFT: #000000 1px solid; BORDER-BOTTOM: #000000 1px solid"
																cellSpacing="0" cellPadding="0" width="684" border="0" DESIGNTIMEDRAGDROP="270">
																<TBODY>
																	<TR>
																		<TD>POA&nbsp;Name</TD>
																		<TD><asp:textbox id="txtClientName" runat="server" Width="186px" MaxLength="100" Height="20px" CssClass="inputText"></asp:textbox></TD>
																		<TD>POA ID</TD>
																		<TD><INPUT class="inputtext" id="txtDpId" style="WIDTH: 66px; HEIGHT: 19px" type="text" maxLength="8"
																				size="5" name="txtDpId" runat="server"> <INPUT class="inputtext" id="txtClientId" style="WIDTH: 66px; HEIGHT: 19px" type="text"
																				maxLength="8" onchange="addZerosToLeft(this)" size="5" name="txtClientId" runat="server">&nbsp;<BUTTON class="InputButton" id="cmdSearchClientId" style="DISPLAY:none; WIDTH:20px; HEIGHT:20px"
																				accessKey="S" onclick="cmdSearchClient_OnClick();" tabIndex="2" type="button" runat="server" value="Save">...</BUTTON>
																		<TD></TD>
																	</TR>
																	<TR>
																		<TD>Search/Last Name</TD>
																		<TD><asp:textbox id="txtShortName" runat="server" Width="184px" MaxLength="20" Height="20px" CssClass="inputText"></asp:textbox></TD>
																		<TD>POA Account Id</TD>
																		<TD><asp:textbox id="txtAcctId" runat="server" Width="142px" MaxLength="14" Height="20px" CssClass="inputText"></asp:textbox></TD>
																		<TD></TD>
																	</TR>
																	<TR>
																		<TD>Branch&nbsp;</TD>
																		<TD><INPUT class="inputText" id="txtBranchCode" style="WIDTH: 43px; HEIGHT: 20px" type="text"
																				maxLength="6" size="1" name="txtBranchCode" runat="server">&nbsp;<INPUT class="inputText" id="txtBranchName" onblur="txtBranchName_onblur()" style="WIDTH: 173px; HEIGHT: 20px"
																				readOnly type="text" size="23" name="txtBranchName" runat="server">&nbsp; <INPUT class="inputButton" id="cmdBranchSearch" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdBranchSearch_onClick()"
																				type="button" value="..." name="cmdBranchSearch">&nbsp; <INPUT id="hdnRejectionCode" style="WIDTH: 24px; HEIGHT: 19px" type="hidden" size="1" value="0"
																				name="Hidden1" runat="server"></TD>
																		<TD><asp:label id="lblStatus" runat="server" Width="45px">Status</asp:label></TD>
																		<TD><asp:dropdownlist id=lstStatus runat="server" Width="149px" Height="20px" DataValueField="STATUS_CODE" DataTextField="DESCRIPTION" DataSource="<%# oDVTransactionStatus %>">
																			</asp:dropdownlist></TD>
																		<TD></TD>
																	</TR>
																	<TR>
																		<TD>Entry From</TD>
																		<TD><asp:textbox id="txtFromDate" runat="server" Width="75px" MaxLength="10" Height="20px" CssClass="inputText"
																				Columns="10">dd/mm/yyyy</asp:textbox>&nbsp;To
																			<asp:textbox id="txtToDate" runat="server" Width="75px" MaxLength="10" Height="20px" CssClass="inputText"
																				Columns="10">dd/mm/yyyy</asp:textbox></TD>
																		<TD>
																			<asp:label id="lblBenefStatus" runat="server" Width="82px">Benef. Status</asp:label></TD>
																		<TD><asp:dropdownlist id=lstBeneficiaryStatus runat="server" Width="143px" DataValueField="beneficiary_status_code" DataTextField="Description" DataSource="<%# oDVBeneficiaryStatus %>">
																			</asp:dropdownlist></TD>
																		<TD></TD>
																	</TR>
																	<TR>
																		<TD>Location&nbsp;
																		</TD>
																		<TD><INPUT class="inputtext" id="txtLocation" style="WIDTH: 110px; HEIGHT: 20px" type="text"
																				maxLength="15" onchange="ClearDescription('txtLocationName');" size="13" name="txtLocation"
																				runat="server"> <INPUT class="inputbutton" id="cmdSearchLocations" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchLocations_onclick()"
																				type="button" value="..." name="cmdSearchLocations" runat="server"> <INPUT class="inputtext" id="txtLocationName" style="WIDTH: 124px; HEIGHT: 20px" readOnly
																				type="text" maxLength="15" size="15" name="txtLocationName" runat="server"></TD>
																		<TD></TD>
																		<TD><INPUT class="inputtext" id="txtBankAcctNo" style="DISPLAY: none; WIDTH: 110px; HEIGHT: 20px"
																				type="text" maxLength="15" onchange="ClearDescription('txtLocationName');" size="13"
																				name="txtBankAcctNo" runat="server"></TD>
																		<TD></TD>
																	</TR>
																	<TR>
																		<TD>
																			PAN</TD>
																		<TD colspan="3">
																			<INPUT class="inputtext" id="txtPAN" style="WIDTH: 110px; HEIGHT: 20px" type="text" maxLength="10"
																				size="13" name="txtPAN" runat="server"></TD>
																	<TR>
																	</TR>
																	<TR>
																		<TD colSpan="2"><asp:checkboxlist id="chkLstAcctType" runat="server" Width="100%" Height="21px" RepeatColumns="3"
																				RepeatDirection="Horizontal"></asp:checkboxlist></TD>
																		<TD></TD>
																		<TD><INPUT class="inputButton" id="cmdSearchClientAcct" style="WIDTH: 80px; HEIGHT: 20px" accessKey="e"
																				onclick="return cmdSearchClientAcct_onClick()" type="submit" value="Search" name="Submit1"
																				runat="server">&nbsp; <INPUT class="inputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="c"
																				onclick="return cmdClear_onClick()" type="button" value="Clear" name="cmdClear"></TD>
																		<TD></TD>
																	</TR>
																</TBODY>
															</TABLE>
														</td>
													</tr>
												</TABLE>
												<TABLE id="Table4" style="WIDTH: 100%; HEIGHT: 123px" cellSpacing="0" cellPadding="0" border="0">
													<TR>
														<TD><asp:button id="cmdModify" accessKey="M" runat="server" Width="80px" Height="20px" CssClass="inputButton"
																Text="Modify"></asp:button><asp:button id="cmdView" accessKey="v" runat="server" Width="80px" Height="20px" CssClass="inputButton"
																Text="View"></asp:button><asp:button id="cmdAuthorise" accessKey="l" runat="server" Width="80px" Height="20px" CssClass="inputButton"
																Text="Release"></asp:button><asp:button id="cmdReject" accessKey="j" runat="server" Width="80px" Height="20px" CssClass="inputButton"
																Text="Reject"></asp:button><asp:button id="cmdCancel" accessKey="x" runat="server" Width="80px" Height="20px" CssClass="inputButton"
																Text="Cancel"></asp:button><INPUT class="inputButton" id="cmdSetRejectionReason" style="WIDTH: 150px; HEIGHT: 20px"
																accessKey="r" onclick="cmdSetRejectionReason_onclick()" type="button" value="Set Rejection Reason" runat="server">&nbsp;
															<INPUT id="htxtSelectedItem" style="WIDTH: 35px" type="hidden" size="1" name="htxtSelectedItem"
																runat="server"> <INPUT id="htxtCommand" style="WIDTH: 30px" type="hidden" size="1" name="htxtCommand" runat="server">
															<INPUT id="htxtLastModifiedOn" style="WIDTH: 32px" type="hidden" size="1" name="htxtLastModifiedOn"
																runat="server"><INPUT id="hdnCurrentUserId" style="WIDTH: 24px; HEIGHT: 16px" type="hidden" size="1" name="hdnCurrentUserId"
																runat="server"><INPUT id="hdnEntryBy" style="WIDTH: 24px; HEIGHT: 16px" type="hidden" size="1" name="hdnEntryBy"
																runat="server"> <INPUT id="hdnBDOPId" style="WIDTH: 32px" type="hidden" size="1" name="hdnBDOPId" runat="server">
															<asp:label id="Label1" runat="server" Width="96px"></asp:label><INPUT id="hdnToggleFilterFlag" style="WIDTH: 16px; HEIGHT: 16px" type="hidden" size="1"
																name="hdnToggleFilterFlag" runat="server"><INPUT id="hdnSelectedRecordCount" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1"
																name="hdnSelectedRecordCount" runat="server"></TD>
													</TR>
													<tr>
														<td>&nbsp;
															<asp:button id="cmdFirst" accessKey="[" runat="server" Width="20px" Height="20px" CssClass="InputButton"
																Text="<<" Visible="False"></asp:button>&nbsp;<asp:button id="cmdPrev" accessKey="," runat="server" Width="20px" DESIGNTIMEDRAGDROP="84" Height="20px"
																CssClass="inputButton" Text="<" Visible="False"></asp:button>&nbsp;<asp:label id="lblPageDetails" runat="server" Width="208px"></asp:label><asp:button id="cmdNext" accessKey="." runat="server" Width="20px" Height="20px" CssClass="inputButton"
																Text=">" Visible="False"></asp:button>&nbsp;
															<asp:button id="cmdLast" accessKey="]" runat="server" Width="20px" Height="20px" CssClass="InputButton"
																Text=">>" Visible="False"></asp:button><asp:label id="lblTotRecs" runat="server" Width="168px"></asp:label>&nbsp;<INPUT id="hdnCurrentPage" style="WIDTH: 32px; HEIGHT: 19px" type="hidden" size="1" name="hdnCurrentPage"
																runat="server"> <INPUT id="htxtAcctType" style="WIDTH: 32px; HEIGHT: 19px" type="hidden" size="1" name="htxtAcctType"
																runat="server"> <INPUT id="hdnNumberOfRecords" style="WIDTH: 24px; HEIGHT: 19px" type="hidden" size="1"
																name="hdnNumberOfRecords" runat="server">&nbsp; <INPUT id="hdnLastPage" style="WIDTH: 24px; HEIGHT: 16px" type="hidden" size="1" name="currentpg"
																runat="server">&nbsp;<INPUT id="hdbBillRateCode" style="WIDTH: 24px; HEIGHT: 16px" type="hidden" size="1" name="hdbBillRateCode"
																runat="server"><INPUT id="hdnAcctType" style="WIDTH: 24px; HEIGHT: 16px" type="hidden" size="1" name="hdnAcctType"
																runat="server"></td>
													</tr>
													<TR>
														<TD>
															<P><asp:xml id="XmlClientAccountLookup" runat="server" TransformSource="css/ClientAccountHelpList.xslt"></asp:xml></P>
														</TD>
													</TR>
													<TR>
														<TD><asp:label id="lblMsg" runat="server" Width="476px" ForeColor="Red"></asp:label></TD>
													</TR>
													<TR>
														<TD>
															<DIV><asp:button id="cmdForceRelease" runat="server" Width="89px" Height="20px" CssClass="inputbutton"
																	Text="Force Release" Visible="False"></asp:button></DIV>
														</TD>
													</TR>
												</TABLE>
											</TD>
										</TR>
									</TBODY>
								</TABLE>
							</TD>
						</TR>
					</TBODY>
				</TABLE>
			</form>
		</DIV>
	</body>
</HTML>
