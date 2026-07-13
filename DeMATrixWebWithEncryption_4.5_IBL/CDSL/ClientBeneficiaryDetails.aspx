<%@ Page language="c#" Codebehind="ClientBeneficiaryDetails.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.ClientBeneficiaryDetails" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>POASignatoryAccounts</title>
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<!--<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		--><LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet"><LINK href="css/menu.css" type="text/css" rel="stylesheet"><LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../NSDL/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/tabsheet.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		
		<script> 
		var accntType = ""; 
		var accntSubType = ""; 
	
		function body_onload()
		{
		}
		function cmdViewClick()
		{
			if(document.all ("htxtSelectedItem").value == "")
			{
				alert("Please Select Record To View");
				return false;	
			}
			else
				return true;
		}	

	function DisplayOperationResult(sTableContent)
		{
			sContent = "Operation completed successfully, Following are the details<BR>";
			sTableContent = "<Table border=1>" + sTableContent + "</Table>";
			sContent = sContent + sTableContent;
			
			 var oMsgData = new Object();
			 oMsgData.MsgHeader="";
			 oMsgData.MsgDetails=sContent;
			 var retVal = window.showModalDialog("frmMessage.htm",oMsgData,"dialogWidth:450px;dialogHeight:200px"); 
		}
		
	function cmdStatistics_onclick()
	{
		window.open("../NSDL/frmAccountStatistics.aspx","AccountStatistics","resizable=yes,scrollbars=no,titlebar=yes,height=300,width=700,left=0");
	}
			
	function cmdClear_onClick()
	{
        document.all("txtEntryOnFrm").value = "dd/mm/yyyy";
        document.all("txtEntryOnTo").value = "dd/mm/yyyy";
        document.all("txtFromClientId").value = "";
        document.all("txtToClientId").value = "";
		document.all("lstStatus").value = "0";
		//document.all("txtPAN").value = "";
	}
	function cmdSetRejectionReason_onclick()
	{	
		var rejectionReasonCode ; 		
		var retVal ; 				
		rejReasonCode  = document.all("hdnRejectionCode").value ;
		var oArg = new Object();		  
		oArg.rejReasonCode  = rejReasonCode ;		
		/*var retVal = window.showModalDialog("../nsdl/Frame_RejectionReason.htm",oArg,"dialogWidth:450px;dialogHeight:400px");			*/
        var retVal = window.showModalDialog("../nsdl/frameBenfRejectionReason.htm", oArg, "dialogWidth:450px;dialogHeight:400px");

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
	chkCollection = document.getElementsByName("chkReject")   ;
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
	else 
		{			
			if(document.all("hdnRejectionCode").value == "0" || document.all("hdnRejectionCode").value == "" )
			{
				alert ("Please select rejection reason ");		 
				return false ;
			}	
			else 
			return true ;
		}	
		
	}
			
	function cmdAuthorise_onClientClick()
	{
		var numOfElements ;  
		var count ;
						
		if(trim(document.all("hdnCurrentUserId").value) == trim(document.all("hdnEntryBy").value) )
		{
			alert ("Maker and Checker cannot be same.");		 
			return false ;
		}
		var retVal;
		
		i
	
		chkCollection = document.getElementsByName("chkStatus")   ;
		count  = chkCollection.length;				
		for (i=0 ; i < count ; i ++)	
		{
		if (chkCollection.item(i).checked)  	
		return true ;
		
		}
		alert ("Please select record(s) to release ");		 
		return false ;
	}			
	
	
	function cmdSearchClientAcct_onClick()
	{
        var sRetValue = true
        var FromDate = document.all("txtEntryOnFrm").value;
        var ToDate = document.all("txtEntryOnTo").value;
        var sError = "";

        if (!ValidateDate(FromDate)) {
            sError = sError + "Invalid Serach Filter From Date";
        }

        if (!ValidateDate(ToDate)) {
            sError = sError + " Invalid Serach Filter To Date";
        }


        if ((FromDate == "dd/mm/yyyy" && ToDate != "dd/mm/yyyy") || (ToDate == "dd/mm/yyyy" && FromDate != "dd/mm/yyyy")) {
            sError = sError + "Enter Valid Date Range";
        }

        if ((isDate(FromDate, 'dd/mm/yyyy')) && isDate(ToDate, 'dd/mm/yyyy')) {
            if (!compareDates(FromDate, ToDate)) {
                sError = sError + "To Date Must be Greater than From Date";

            }
        }

	
	var sError="" ;
	
		if(sError!="")
		{
			alert(sError);
			return false;
		}
		else
			return true;
	}
		
	function onClick_cmdToggleFilerView()
	{
 	var fltrDlg ;
 	fltrDlg = document.all("pnlPOASignatoryAccountsearch") 	
	if (fltrDlg.style.display == "none")	
	{
		fltrDlg.style.display = "inline";
		document.all("cmdToggleFilerView").innerHTML = "-" ;
		document.all("hdnPanelDisplay").value = "inline";
	}
		
	else
	{		
		fltrDlg.style.display = "none";	
		document.all("cmdToggleFilerView").innerHTML = "+" ;
		document.all("hdnPanelDisplay").value = "none";
	}
		
	return ;
	}
	
	function addhandlers(f)
{
      for(var i = 0; i < f.length; i++){
         var e = f[i];      
         
        // Dates        
        if (e.name == "txtExecutionDate")
			{        
				//old event e.onkeypress = new Function ("eventHandler('DATE')") ;		
				e.onkeydown = new Function("date_onkeydown();");						
			}
		
		if (e.name == "txtAcctId")
			{        
				e.onkeypress = new Function ("eventHandler('NUMBER','')") ;		
			}
		if (e.name == "txtClientId")
			{        
				e.onkeypress = new Function ("eventHandler('NUMBER_FILTER')") ;		
			}
		else if(e.name == "txtLocation")
		{
			e.onkeypress = new Function ("eventHandler('FILTER')") ;	
		} 
		else if(e.name == "txtPAN")
			{
				e.onkeypress = new Function ("eventHandler('PAN','')") ;
		  }
         

	}
	InitializeMenuArea();    
	return true ;					
}
function cmdView_Onclick()
{
	var ExpType="";
	ExpType="PDF";
				
	var xml1="";
	//Display=document.all("DisplayType").value;
	var ClientId="";
	var ClientIdDesc="";
	var ClientName="";
	if(document.all("hdnClientId").value !="")
	{
		ClientId=document.all("hdnClientId").value;
		ClientIdDesc=document.all("hdnClientId").value;
	}
	else
	{
		ClientId="";
		ClientIdDesc="";
	}
	if(document.all("hdnClientName").value !="")
	{
		ClientName=document.all("hdnClientName").value;
	}
	else
	{
		ClientName="";
	}
			
			xml1 += "<REQUEST>";
			xml1 += "<REPORT REPORTNAME=\"XYZ\" EXPORTTYPE=\"";
			xml1 +=ExpType;
			xml1 +="\" RPTNAME=\"RPT_ClientModifedDetails.rpt\">";
			xml1 += "<PARAMETERS>";
		    xml1 += "<PARAM NAME=\"@CLIENT_ID\" VALUE=\"" + ClientId + "\" TYPE=\"STRING\" SIZE=\"1\" />";
			xml1 += "</PARAMETERS>";
			xml1 += "<FORMULAFIELDS>";
			xml1 += "<FRMFLD NAME=\"sClientId\" VALUE=\""+ClientId+"\" />";
			xml1 += "<FRMFLD NAME=\"sClientName\" VALUE=\""+ClientName+"\" />";
			xml1 += "</FORMULAFIELDS>";
			xml1 += "<DISPLAYSETTING TYPE=\""+ "VIEW" +"\" />";
			xml1 += "</REPORT>";
			xml1 += "</REQUEST>";
			//alert(xml1);
			document.all("RptXml").value = escape(xml1);
			return true;
	}
			function ValidateName()
			{				
			return true;
			}	
        </script>
	    <style type="text/css">
            .auto-style1 {
                height: 20px;
            }
            .auto-style2 {
                width: 118px;
                height: 20px;
            }
        </style>
	</HEAD>
	<body onload="addhandlers(document.all);body_onload();">
		<DIV style="Z-INDEX: 1; LEFT: 50px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 10px">
			<FORM id="POASignatoryAccounts" method="post" runat="server">
				<TABLE id="pnlClientAcounts" cellSpacing="0" cellPadding="0" width="100%" align="left"
					border="0">
					<TR>
						<TD vAlign="top" align="left"><button class="inputButton" style="WIDTH: 20px; HEIGHT: 20px" onclick="onClick_cmdToggleFilerView()"
								name="cmdToggleFilerView" type="button">-</button>&nbsp; <INPUT id="hdnHelpFileName" style="WIDTH: 105px; HEIGHT: 19px" type="hidden" size="12"
								value="../NSDL/Help/1033/help_AccountSearch.htm" name="hdnHelpFileName">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
							<INPUT id="hdnPanelDisplay" type="hidden" size="5" name="Hidden1" runat="server">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
							<asp:label id="lblTitle" runat="server" Font-Bold="True" Font-Size="Small" Width="507px" CssClass="PageTitle">Client Beneficiary Details Search</asp:label></TD>
					</TR>
					<TR>
						<TD vAlign="top">
							<TABLE style="WIDTH: 100%" cellSpacing="1" cellPadding="1" width="695" border="0">
								<TBODY>
									<TR>
										<TD>
											<TABLE id="TABLE_1" cellSpacing="0" cellPadding="0" width="100%" border="1">
												<tr>
													<td>
														<!--- filter Table -->
														<TABLE id="pnlPOASignatoryAccountsearch" cellSpacing="0" cellPadding="0" width="100%" border="0"
															runat="server" DESIGNTIMEDRAGDROP="270">
															<TBODY>
																<TR>
																	
																	<TD vAlign="top" align="left" style="WIDTH: 150px;">Source Client Id From</TD>
						<TD style="WIDTH: 50px" vAlign="top" align="left"><INPUT class="inputText" id="txtFromClientId" style="WIDTH: 149px; HEIGHT: 20px" maxLength="16"
								onchange="CopyTo(this.value,'txtToClientId')" name="txtFromClientId" runat="server"></TD>
						<TD vAlign="top" align="left">To</TD>
						<TD vAlign="top" align="left"><INPUT class="inputText" id="txtToClientId" style="WIDTH: 149px; HEIGHT: 20px" maxLength="16"
								name="txtToClientId" runat="server">
							<INPUT id="hdnRejectionCode" style="WIDTH: 24px; HEIGHT: 19px" type="hidden" size="1" value="0"
																			name="hdnRejectionCode" runat="server"><INPUT id="hdnBoStatus" style="WIDTH: 24px; HEIGHT: 19px" type="hidden" size="1" name="hdnBoStatus"
																			runat="server">
						</TD>
						<TD vAlign="top" align="right"></TD>
																</TR>
													<tr>
														<TD vAlign="top" align="left" class="auto-style1">Entry On&nbsp;From</TD>
						<TD vAlign="top" align="left" class="auto-style2"><INPUT class="inputText" id="txtEntryOnFrm" onkeydown="date_onkeydown()" style="WIDTH: 80px; HEIGHT: 20px"
								maxLength="10" onchange="CopyTo(this.value,'txtEntryOnTo')" size="11" value="dd/mm/yyyy" name="txtEntryOnFrm" runat="server">&nbsp;
						</TD>
						<TD vAlign="top" align="left" class="auto-style1">To</TD>
						<TD vAlign="top" align="left" class="auto-style1"><INPUT class="inputText" id="txtEntryOnTo" onkeydown="date_onkeydown()" style="WIDTH: 80px; HEIGHT: 20px"
								maxLength="10" value="dd/mm/yyyy" name="txtEntryOnTo" runat="server">&nbsp;
						</TD>
						<TD vAlign="top" align="right" class="auto-style1"></TD>
													</tr>
														<tr>
														<TD class="auto-style3"><asp:label id="lblStatus" runat="server" Width="45px">Status</asp:label></TD>
																	<TD class="auto-style4"><asp:dropdownlist id=lstStatus runat="server" Width="149px" Height="20px" DataValueField="STATUS_CODE" DataTextField="DESCRIPTION" DataSource="<%# oDVTransactionStatus %>">
																		</asp:dropdownlist></TD>
													</tr>
																<TR>
																	<TD style="WIDTH: 553px" colSpan="2"></TD>
																	<TD align="right" colSpan="3">&nbsp;<INPUT class="inputButton" id="cmdSearchClientAcct" style="WIDTH: 90px; HEIGHT: 20px" accessKey="e"
																			onclick="return cmdSearchClientAcct_onClick()" type="submit" value="Search" name="Submit1" runat="server">
																		<input type="button" class="inputButton" id="cmdExportToExcel" value="Export Excel" name="Export Excel" style="width: 95px; height: 20px" runat="server" />
                                                                        <INPUT class="inputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="c"
																			onclick="return cmdClear_onClick()" type="button" value="Clear" name="cmdClear"></TD>
																</TR>
															</TBODY>
														</TABLE>
													</td>
												</tr>
											</TABLE>
											<TABLE id="Table4" style="WIDTH: 100%" cellSpacing="0" cellPadding="0" border="1">
												<TR>
													<TD style="HEIGHT: 43px"><asp:button id="cmdModify" accessKey="m" runat="server" Width="80px" CssClass="inputButton"
															Height="20px" Text="Modify"></asp:button>&nbsp;<asp:button id="cmdView" accessKey="v" runat="server" Width="80px" CssClass="inputButton" Height="20px"
															Text="View"></asp:button>&nbsp;<asp:button id="cmdAuthorise" accessKey="l" runat="server" Width="80px" CssClass="inputButton"
															Height="20px" Text="Release"></asp:button>&nbsp;<asp:button id="cmdReject" accessKey="j" runat="server" Width="80px" CssClass="inputButton"
															Height="20px" Text="Reject"></asp:button>&nbsp;<asp:button id="cmdCancel" accessKey="x" runat="server" Width="80px" CssClass="inputButton"
															Height="20px" Text="Cancel"></asp:button><INPUT class="inputButton" id="cmdSetRejectionReason" style="WIDTH: 150px; HEIGHT: 20px"
															accessKey="o" onclick="cmdSetRejectionReason_onclick()" type="button" value="Set Rejection Reason" runat="server">&nbsp;<INPUT class="InputButton" id="cmdViewreport" style="WIDTH: 110px; HEIGHT: 20px" onclick="return cmdView_Onclick();"
															tabIndex="22" type="submit" value="Modified Details" name="cmdViewreport" runat="server" visible="False">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
														<INPUT id="htxtSelectedItem" style="WIDTH: 35px" type="hidden" size="1" name="htxtSelectedItem"
															runat="server">&nbsp;&nbsp; <INPUT id="htxtCommand" style="WIDTH: 30px" type="hidden" size="1" name="htxtCommand" runat="server">&nbsp;&nbsp;&nbsp;&nbsp;
														<INPUT id="htxtLastModifiedOn" style="WIDTH: 32px" type="hidden" size="1" runat="server">&nbsp;&nbsp;&nbsp;&nbsp;
														<INPUT id="hdnBDOPId" style="WIDTH: 30px" type="hidden" size="1" name="hdnBDOPId" runat="server">&nbsp;
														<INPUT id="hdnNumberOfRecords" style="WIDTH: 34px; HEIGHT: 19px" type="hidden" size="1"
															name="hdnNumberOfRecords" runat="server"> <INPUT id="htxtAcctType" style="WIDTH: 24px; HEIGHT: 19px" type="hidden" size="1" runat="server">
														<INPUT id="hdnCurrentPage" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" runat="server">&nbsp;<INPUT id="hdbBillRateCode" style="WIDTH: 24px; HEIGHT: 16px" type="hidden" size="1" name="hdbBillRateCode"
															runat="server"><INPUT id="hdnAcctType" style="WIDTH: 24px; HEIGHT: 16px" type="hidden" size="1" name="hdnAcctType"
															runat="server">&nbsp;<INPUT id="hdnCurrentUserId" style="WIDTH: 24px; HEIGHT: 16px" type="hidden" size="1" name="hdnCurrentUserId"
															runat="server"><INPUT id="hdnEntryBy" style="WIDTH: 24px; HEIGHT: 16px" type="hidden" size="1" name="hdnEntryBy"
															runat="server"><INPUT id="hdnLastPage" style="WIDTH: 24px; HEIGHT: 16px" type="hidden" size="1" name="hdnLastPage"
															runat="server"><INPUT id="RptXml" style="WIDTH: 32px; HEIGHT: 19px" type="hidden" size="1" name="RptXml"
															runat="server"><INPUT id="ExportType" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
															value="PDF" name="ExportType" runat="server"><INPUT id="hdnClientId" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
															name="hdnClientId" runat="server"><INPUT id="hdnClientName" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" maxLength="2"
															size="1" name="hdnClientName" runat="server"><INPUT id="hdnPANNameChkMsg" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="hdnPANNameChkMsg"
															runat="server"><INPUT id="hdnIPVChkMsg" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="hdnIPVChkMsg"
															runat="server"><INPUT id="HdnAcctSubType" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="HdnAcctSubType"
															runat="server"><INPUT id="HdnAcctTypeValue" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="HdnAcctTypeValue"
															runat="server"><INPUT id="HdnAcctSubTypeValue" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1"
															name="HdnAcctSubTypeValue" runat="server"></TD>
												</TR>
												<tr>
													<td style="HEIGHT: 22px">
														<asp:button id="cmdFirst" accessKey="[" runat="server" CssClass="InputButton" Width="20px" Height="20px"
															Text="<<" Visible="False"></asp:button>&nbsp;<asp:button id="cmdPrev" runat="server" Width="20px" CssClass="inputButton" Height="20px" Text="<"
															Visible="False" accessKey=","></asp:button>&nbsp;
														<asp:label id="currentpg" runat="server" Width="16px" Visible="False">0</asp:label><asp:label id="TotalPg" runat="server" Width="19px" Visible="False">0</asp:label>&nbsp;<asp:label id="lblPageDetails" runat="server" Width="144px"></asp:label><asp:button id="cmdNext" runat="server" Width="20px" CssClass="inputButton" Height="20px" Text=">"
															Visible="False" accessKey="."></asp:button>
														<asp:button id="cmdLast" accessKey="]" runat="server" CssClass="InputButton" Width="20px" Height="20px"
															Text=">>" Visible="False"></asp:button><asp:label id="lblTotRecs" runat="server" Width="360px"></asp:label></td>
												</tr>
												<TR>
													<TD>
														<P><asp:xml id="XmlClientAccountLookup" runat="server" TransformSource="css/ClientAccountHelpList.xslt"></asp:xml></P>
													</TD>
												</TR>
												<TR>
													<TD><asp:label id="lblMsg" runat="server" Width="476px" CssClass="clsmsg" ForeColor="Red"></asp:label></TD>
												</TR>
												<TR>
													<TD>
														<DIV><asp:button id="cmdForceRelease" runat="server" Width="80px" CssClass="inputbutton" Height="20px"
																Text="Force Release" Visible="False"></asp:button></DIV>
													</TD>
												</TR>
											</TABLE>
											<P>&nbsp;</P>
										</TD>
									</TR>
								</TBODY>
							</TABLE>
							<DIV>&nbsp;</DIV>
						</TD>
					</TR>
				</TABLE>
			</FORM>
		</DIV>
	</body>
</HTML>
