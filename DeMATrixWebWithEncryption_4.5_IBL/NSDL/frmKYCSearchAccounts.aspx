<%@ Page language="c#" Codebehind="frmKYCSearchAccounts.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.frmKYCSearchAccounts" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
  <HEAD>
		<title>frmKYCSearchAccounts</title>
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/tabsheet.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/IndividualAccnt.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<script> 
		var accntType = ""; 
		var accntSubType = ""; 
		
		function getSignatureClientId()
		{
			return document.all("hdnClientId").value;
		}
	
		function body_onload()
		{
			//populatelstAccntType();
			//lstAcctSubType_onchange();
			//if(document.all("HdnAcctTypeValue").value != "")
			//document.all("lstAccntType").value=document.all("HdnAcctTypeValue").value;
			//lstAccntType_onchange();
			//if(document.all("HdnAcctSubTypeValue").value != "")
			//document.all("lstAcctSubType").value =document.all("HdnAcctSubTypeValue").value ; 
			//var sTradingIdLen = getKeyValueSetting('TRADING_ID_LENGTH','NSDL') ;
			//document.all("txtTradingID").maxLength=sTradingIdLen;
			
			if(document.all("hdnKRAType").value == "NDML")
			{
				loadjscssfile("../NSDL/css/eDPBOSS.css", "css") ;
				loadjscssfile("../NSDL/css/tabsheet.css", "css") ;
				loadjscssfile("../NSDL/css/menu.css", "css") ;
			}
			else
			{
				loadjscssfile("../CDSL/css/eDPBOSS.css", "css");
				loadjscssfile("../CDSL/css/tabsheet.css", "css") ;
				loadjscssfile("../CDSL/css/menu.css", "css") ;
			}
		}
		
		function loadjscssfile(filename, filetype)
		{
		if (filetype=="js")
		{ //if filename is a external JavaScript file
			var fileref=document.createElement('script');
			fileref.setAttribute("type","text/javascript");
			fileref.setAttribute("src", filename);
		}
		else if (filetype=="css")
		{ //if filename is an external CSS file
			var fileref=document.createElement("link");
			fileref.setAttribute("rel", "stylesheet");
			fileref.setAttribute("type", "text/css");
			fileref.setAttribute("href", filename);
		}
		if (typeof fileref!="undefined")
			document.getElementsByTagName("head")[0].appendChild(fileref);
		}
		
		function populatelstAccntType()
		{			
		
			var objTypesXMLDOM = new ActiveXObject("Microsoft.XMLDOM");		
			if(!objTypesXMLDOM.loadXML(XMLAccntTypesDetails.xml))
			{		
			var Err = "XML string incorrect " ;
			alert(Err);		
			}
			else
			{
				var OptionSizelstAccntType = document.getElementById("lstAccntType").options.length-1 ;
				// remove all items 
				for (var i= OptionSizelstAccntType; i>=0; i--)		  
				document.getElementById("lstAccntType").remove(i);	
				
				var nodes = objTypesXMLDOM.getElementsByTagName("beneficiary_type_master");						
				for(var i=0 ; i < nodes.length ; i++)
				{					
				newoption = document.createElement("OPTION");
				newoption.text = nodes.item(i).childNodes.item(1).text  ;
				newoption.value = nodes.item(i).childNodes.item(0).text ;
				if (accntType != null &&   newoption.value == accntType )	
				{								
					newoption.selected = true ;		
				}
				document.getElementById("lstAccntType").add(newoption);											
				}				
				lstAccntType_onchange();
			}		 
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
		
	
			
	function cmdClear_onClick()
	{	
	document.all("txtClientId").value = "" ;
	document.all("txtPAN").value = "" ;
	document.all("txtAcctId").value = "" ;
	document.all("txtKRAHolder").value = "" ;
	document.all("txtIntRefNo").value = "" ;
	document.all("txtFromEntryDate").value = "dd/mm/yyyy" ;	
	document.all("txtToEntryDate").value = "dd/mm/yyyy" ;
	//document.all("txtFromClientId").value = "" ;	
	//document.all("txtToClientId").value = "" ;	
	//document.all("optAny").checked = true ;	
		if (document.getElementById("lstStatus") != null)	
		{
			document.getElementById("lstStatus").selectedIndex = 0  ;	
		}
		
	/*	var chkBoxListSimple = document.getElementById("chkLstAcctType");
							
		var chkInputSimple = chkBoxListSimple.getElementsByTagName("input");
							
		for(var i=0; i < chkInputSimple.length; i++)
			chkInputSimple[i].checked = false;
	*/
						
	}
	
	function cmdView_onClick(sMode)
	{
		if(document.all("HdnBoRefNo").value =="")
		{
			if(sMode == "VIEW")
			{
				alert("Select record to view.");
				return false;
			}
			
			else if(sMode == "RELEASE")
			{
				alert("Select record to release.");
				return false;
			}
			
			else if(sMode == "CANCLE")
			{
				alert("Select record to cancel.");
				return false;
			}
			
			else if(sMode == "MODIFY")
			{
				alert("Select record to modify.");
				return false;
			}
			else
			{
				alert("Select record to reject.");
				return false
			}
			
			
		}
		return true;
	}
	
	function cmdSearchClientAcct_onClick()
	{
	var sRetValue = true 
	var FromDate = document.all("txtFromEntryDate").value ;
	var ToDate  = document.all("txtToEntryDate").value ;
	var sError="" ;
	
	
	if(!ValidateDate(FromDate))
		{
			sError = sError +"Invalid serach filter from date";
			return false;
		}
		
		if(!ValidateDate(ToDate))
		{
			sError = sError +" Invalid serach filter to date";
			return false;
		}
		
		
		if((FromDate=="dd/mm/yyyy" && ToDate!= "dd/mm/yyyy") || (ToDate=="dd/mm/yyyy" && FromDate!= "dd/mm/yyyy"))
		{
			sError = sError +"Enter valid date range";
		}

		if((isDate(FromDate,'dd/mm/yyyy')) && isDate(ToDate,'dd/mm/yyyy'))		
		{
			if(!compareDates(FromDate,ToDate))
			{
			sError = sError +"To date must be greater than from date";
			
			}
		}
			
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
 	fltrDlg = document.all("pnlClientAccountSearch") 	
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
	
	function txtBranchName_onblur()
	{
	var BranchName =  document.getElementById("txtBranchName");
	if(BranchName.value.toString()=="")
	document.all ("txtBranchCode").value = "";	
	
	
	}
	function addhandlers(f)
	{
		for(var i = 0; i < f.length; i++){
			var e = f[i];      
	         
			// Dates        
			if (e.name == "txtFromEntryDate" || e.name == "txtToEntryDate")
				{        
					//old event e.onkeypress = new Function ("eventHandler('DATE')") ;		
					e.onkeydown = new Function("date_onkeydown();");						
				}
			else if (e.name == "txtClientId")
					{   
						e.onkeypress = new Function ("eventHandler('NUMBER')");		
					}  
			else if (e.name == "txtPAN")
					{   
						e.onkeypress = new Function ("eventHandler('PAN')");		
					}  
			else
			{
			e.onkeypress = new Function ("eventHandler('STRING')") ;
			}
		

		}
	InitializeMenuArea();    
	return true ;					
}

			function ValidateName()
			{				
				var AcctID = document.all("hdnAcctType").value;
				if(AcctID == "")
				{
					AcctID = document.all("htxtSelectedItem").value;
				}
				if(AcctID != "")
				{					
					if(ValidateDebarredPAN_Name(AcctID))
					{
						return true;
					}
					else
					{
						return false;
					}
				}
			}
			function ValidateDebarredPAN_Name(AcctId)
			{					
				var strBankAcctCSV	 = AcctId + ",,,";	
				var PANNo			 = "" + ",,";
				var strHolderNameCSV = "RELEASE" + ",,,";

				GET_DECRIPTION_FOR_CODE('','VALIDATEBANKACCTNO',strBankAcctCSV + ","+ PANNo + ","+ strHolderNameCSV ,'hdnPANNameChkMsg');	
			
				var	sMsg =  document.all("hdnPANNameChkMsg").value;	
				if(sMsg != "")
				{ 		
					var bConfirm = confirm(sMsg);						
					if(!bConfirm)
					{						
						return false;																
					}
					else
					{
						return true;
					}					
				}
				else
				{
					return true;
				}
			}	
		</script>
</HEAD>
	<body onload="addhandlers(document.all);body_onload();">
		<DIV style="Z-INDEX: 1; LEFT: 50px; VISIBILITY: visible; WIDTH: 58.18%; POSITION: absolute; TOP: 10px; HEIGHT: 408px">
			<FORM id="frmKYCSearchAccounts" method="post" runat="server">
				<TABLE id="pnlClientAcounts" style="WIDTH: 938px; HEIGHT: 360px" cellSpacing="0" cellPadding="0"
					width="938" align="left" border="0">
					<TR>
						<TD vAlign="top" align="left"><button class="inputButton" style="WIDTH: 20px; HEIGHT: 20px" onclick="onClick_cmdToggleFilerView()"
								name="cmdToggleFilerView" type="button">-</button>&nbsp; <INPUT id="hdnHelpFileName" style="WIDTH: 105px; HEIGHT: 19px" type="hidden" size="12"
								value="../NSDL/Help/1033/help_AccountSearch.htm" name="hdnHelpFileName">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
							<INPUT id="hdnPanelDisplay" type="hidden" size="5" name="Hidden1" runat="server">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
							<asp:label id="lblTitle" runat="server" Font-Bold="True" Font-Size="Small" Width="360px" CssClass="PageTitle">KYC Account Search</asp:label></TD>
					</TR>
					<TR>
						<TD vAlign="top">
							<TABLE style="WIDTH: 937px; HEIGHT: 344px" cellSpacing="1" cellPadding="1" width="937"
								border="0">
								<TBODY>
									<TR>
										<TD vAlign="top">
											<TABLE id="TABLE_1" cellSpacing="0" cellPadding="0" width="100%" border="1">
												<tr>
													<td>
														<TABLE id="pnlClientAccountSearch" style="WIDTH: 936px; HEIGHT: 112px" cellSpacing="0"
															cellPadding="0" border="0" runat="server" DESIGNTIMEDRAGDROP="270">
															<TBODY>
																<TR>
																	<TD>&nbsp;PAN</TD>
																	<TD style="WIDTH: 363px; HEIGHT: 26px"><INPUT class="inputtext" id="txtPAN" style="WIDTH: 88px; HEIGHT: 20px" tabIndex="0" type="text"
																			maxLength="10" size="9" name="txtPAN" runat="server"></TD>
																	<TD style="WIDTH: 123px; HEIGHT: 26px">&nbsp;KYC Holder&nbsp;Name</TD>
																	<TD style="HEIGHT: 26px"><INPUT class="inputtext" id="txtKRAHolder" style="WIDTH: 232px; HEIGHT: 20px" tabIndex="0"
																			type="text" maxLength="105" size="33" name="txtKRAHolder" runat="server"></TD>
																</TR>
																<TR>
																	<TD style="WIDTH: 117px; HEIGHT: 8px">&nbsp;Acct Id</TD>
																	<TD style="WIDTH: 363px; HEIGHT: 8px"><INPUT class="inputtext" id="txtAcctId" style="WIDTH: 88px; HEIGHT: 20px" tabIndex="0"
																			type="text" maxLength="14" size="9" name="txtAcctId" runat="server"></TD>
																	<TD style="WIDTH: 123px; HEIGHT: 8px">&nbsp;Client Id</TD>
																	<TD style="HEIGHT: 8px"><INPUT class="inputtext" id="txtClientId" style="WIDTH: 152px; HEIGHT: 20px" tabIndex="0"
																			type="text" maxLength="16" size="20" name="txtClientId" runat="server"></TD>
																</TR>
																<TR>
																	<TD style="WIDTH: 117px; HEIGHT: 15px">&nbsp;Internal Ref No.</TD>
																	<TD style="WIDTH: 363px; HEIGHT: 15px"><INPUT class="inputtext" id="txtIntRefNo" style="WIDTH: 208px; HEIGHT: 20px" tabIndex="0"
																			type="text" maxLength="35" size="29" name="txtIntRefNo" runat="server"></TD>
																	<TD style="WIDTH: 123px; HEIGHT: 15px">&nbsp;Entry Date From</TD>
																	<TD style="HEIGHT: 15px"><INPUT class="InputText" id="txtFromEntryDate" style="WIDTH: 80px; HEIGHT: 20px" tabIndex="0"
																			type="text" maxLength="10" size="8" value="dd/mm/yyyy" name="txtFromEntryDate" runat="server">&nbsp;To
																		<INPUT class="InputText" id="txtToEntryDate" style="WIDTH: 76px; HEIGHT: 20px" tabIndex="0"
																			type="text" maxLength="10" size="7" value="dd/mm/yyyy" name="txtToEntryDate" runat="server"></TD>
																</TR>
																<TR>
																	<TD style="WIDTH: 117px; HEIGHT: 7px">&nbsp;<asp:label id="lblStatus" runat="server" Width="96px">Status</asp:label></TD>
																	<TD style="WIDTH: 363px; HEIGHT: 7px"><asp:dropdownlist id=lstStatus runat="server" Width="248px" DataValueField="STATUS_CODE" DataTextField="DESCRIPTION" DataSource="<%# oDVTransactionStatus %>" Height="20px">
																		</asp:dropdownlist></TD>
																	<TD style="WIDTH: 140px; HEIGHT: 7px">Modified By</TD>
																	<TD style="HEIGHT: 7px"><INPUT class="inputtext" id="txtModifiedBy" style="WIDTH: 100px; HEIGHT: 20px" tabIndex="0"
																			type="text" maxLength="8" size="20" name="txtModifiedBy" runat="server"></TD>
																</TR>
																<TR>
																	<TD style="WIDTH: 480px; HEIGHT: 24px" colSpan="2"><asp:checkboxlist id="chkLstAcctType" tabIndex="14" runat="server" Width="336px" Height="21px" RepeatColumns="3"
																			RepeatDirection="Horizontal"></asp:checkboxlist></TD>
																	<TD style="HEIGHT: 24px" align="right" colSpan="3"><INPUT id="HdnBoRefNo" style="WIDTH: 11px; HEIGHT: 19px" type="hidden" size="1" name="HdnBoRefNo"
																			runat="server"><INPUT id="hdnKRAType" style="WIDTH: 11px; HEIGHT: 19px" type="hidden" size="1" name="hdnKRAType"
																			runat="server"><INPUT id="htxtSelectedItem" style="WIDTH: 11px; HEIGHT: 19px" type="hidden" size="1" name="htxtSelectedItem"
																			runat="server"><INPUT id="hdnSelectedModId" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="hdnSelectedModId"
																			runat="server"><INPUT id="hdnSelectedClient" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1"
																			name="hdnSelectedClient" runat="server">&nbsp;<INPUT class="inputButton" id="cmdSearchClientAcct" style="WIDTH: 90px; HEIGHT: 20px" accessKey="e"
																			onclick="return cmdSearchClientAcct_onClick()" tabIndex="0" type="submit" value="Search" name="Submit1" runat="server">
																		<INPUT class="inputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="c"
																			onclick="return cmdClear_onClick()" tabIndex="0" type="button" value="Clear" name="cmdClear"></TD>
																</TR>
																<TR>
																	<TD style="WIDTH: 480px; HEIGHT: 8px" colSpan="2"></TD>
																	<TD style="HEIGHT: 8px" align="right" colSpan="3"></TD>
																</TR>
																<TR>
																	<TD style="WIDTH: 480px; HEIGHT: 18px" colSpan="2"><INPUT class="inputButton" id="cmdViewDetails" style="DISPLAY: none; WIDTH: 80px; HEIGHT: 20px"
																			accessKey="v" onclick="return cmdView_onClick('VIEW')" tabIndex="0" type="submit" value="View" name="cmdViewDetails" runat="server">
																		<INPUT class="inputButton" id="cmdModify1" style="WIDTH: 80px; HEIGHT: 20px" accessKey="m"
																			onclick="return cmdView_onClick('MODIFY')" tabIndex="0" type="submit" value="Modify"
																			name="cmdModify1" runat="server"> <INPUT class="inputButton" id="cmdRelease" style="WIDTH: 80px; HEIGHT: 20px" accessKey="v"
																			onclick="return cmdView_onClick('RELEASE')" tabIndex="0" type="submit" value="Release" name="cmdRelease" runat="server"><INPUT class="inputButton" id="cmdCancle" style="WIDTH: 80px; HEIGHT: 20px" accessKey="v"
																			onclick="return cmdView_onClick('CANCLE')" tabIndex="0" type="submit" value="Cancel" name="cmdCancle" runat="server"><INPUT class="inputButton" id="cmdReject" style="WIDTH: 80px; HEIGHT: 20px" accessKey="v"
																			onclick="return cmdView_onClick('REJECT')" tabIndex="0" type="submit" value="Reject" name="cmdReject" runat="server"><INPUT id="HdnAcctTypeValue" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="HdnAcctTypeValue"
																			runat="server"><INPUT id="HdnAcctSubType" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="HdnAcctSubType"
																			runat="server"><INPUT id="hdnIPVChkMsg" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="hdnIPVChkMsg"
																			runat="server"></TD>
																	<TD style="HEIGHT: 18px" align="right" colSpan="3"><INPUT id="HdnAcctSubTypeValue" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1"
																			name="HdnAcctSubTypeValue" runat="server"><INPUT id="hdnPANNameChkMsg" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="hdnPANNameChkMsg"
																			runat="server"><INPUT id="hdnClientName" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" maxLength="2"
																			size="1" name="hdnClientName" runat="server"><INPUT id="hdnClientId" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
																			name="hdnClientId" runat="server"><INPUT id="ExportType" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
																			value="PDF" name="ExportType" runat="server"><INPUT id="RptXml" style="WIDTH: 8px; HEIGHT: 19px" type="hidden" size="1" name="RptXml"
																			runat="server"><INPUT id="hdnLastPage" style="WIDTH: 8px; HEIGHT: 16px" type="hidden" size="1" name="hdnLastPage"
																			runat="server"><INPUT id="hdnEntryBy" style="WIDTH: 8px; HEIGHT: 16px" type="hidden" size="1" name="hdnEntryBy"
																			runat="server"><INPUT id="hdnCurrentUserId" style="WIDTH: 8px; HEIGHT: 16px" type="hidden" size="1" name="hdnCurrentUserId"
																			runat="server"><INPUT id="hdnAcctType" style="WIDTH: 8px; HEIGHT: 16px" type="hidden" size="1" name="hdnAcctType"
																			runat="server"><INPUT id="hdbBillRateCode" style="WIDTH: 8px; HEIGHT: 16px" type="hidden" size="1" name="hdbBillRateCode"
																			runat="server"> <INPUT id="hdnCurrentPage" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" runat="server">
																		<INPUT id="htxtAcctType" style="WIDTH: 8px; HEIGHT: 19px" type="hidden" size="1" runat="server">
																		<INPUT id="hdnNumberOfRecords" style="WIDTH: 10px; HEIGHT: 19px" type="hidden" size="1"
																			name="hdnNumberOfRecords" runat="server"> <INPUT id="hdnBDOPId" style="WIDTH: 6px; HEIGHT: 19px" type="hidden" size="1" name="hdnBDOPId"
																			runat="server"> <INPUT id="htxtLastModifiedOn" style="WIDTH: 8px; HEIGHT: 19px" type="hidden" size="1"
																			runat="server"> <INPUT id="htxtCommand" style="WIDTH: 30px" type="hidden" size="1" name="htxtCommand" runat="server"></TD>
																</TR>
															</TBODY>
														</TABLE>
														<asp:label id="lblMsg" runat="server" Width="476px" CssClass="clsmsg" ForeColor="Red"></asp:label></td>
												</tr>
											</TABLE>
											<TABLE id="Table4" style="WIDTH: 99.89%; HEIGHT: 27px" cellSpacing="0" cellPadding="0"
												border="0">
												<TR id="trPaging" runat="server">
													<TD style="HEIGHT: 22px"><asp:button id="cmdFirst" accessKey="[" runat="server" Width="20px" CssClass="InputButton" Height="20px"
															Text="<<" Visible="False"></asp:button>
														<asp:button id="cmdPrev" accessKey="," runat="server" Width="20px" CssClass="inputButton" Height="20px"
															Text="<" Visible="False"></asp:button>&nbsp;
														<asp:label id="currentpg" runat="server" Width="16px" Visible="False">0</asp:label><asp:label id="TotalPg" runat="server" Width="19px" Visible="False">0</asp:label>&nbsp;
														<asp:label id="lblPageDetails" runat="server" Width="144px"></asp:label><asp:button id="cmdNext" accessKey="." runat="server" Width="20px" CssClass="inputButton" Height="20px"
															Text=">" Visible="False"></asp:button>&nbsp;<asp:button id="cmdLast" accessKey="]" runat="server" Width="20px" CssClass="InputButton" Height="20px"
															Text=">>" Visible="False"></asp:button>&nbsp;<asp:label id="lblTotRecs" runat="server" Width="360px"></asp:label></TD>
												</TR>
												<TR>
													<TD vAlign="top"><asp:xml id="XmlKRAAccountLookup" runat="server" TransformSource="css/KRAAcctSearch.xslt"></asp:xml></TD>
												</TR>
											</TABLE>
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
