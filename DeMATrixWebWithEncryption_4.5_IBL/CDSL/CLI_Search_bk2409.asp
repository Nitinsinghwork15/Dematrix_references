<%@ Page language="c#" Codebehind="CLI_Search.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.CLI_Search" %>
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
		<SCRIPT language="Javascript" src="../CDSL/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/tabsheet.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/CLI_SimpleAcct.js"></SCRIPT>
		<script> 
		function selectAll()	
		{
			RlsCount=0;
			
			for (var i=0;i<document.all.length;i++)
			{
				var e=document.all(i);
				if (e.name =='chkStatus')
				{	
					e.checked=document.all("chkSelectAll").checked;					
					chkrls(e,e.checked);
				}
				
			}
			
		}
		function body_onLoad()
		{			
			if(document.all("hdnToggleFilterFlag").value != '')
			{
				document.all("cmdToggleFilerView").innerHTML =document.all("hdnToggleFilterFlag").value;
				onClick_cmdToggleFilerView();
			}
			
		}
		function cmdStatistics_onclick()
		{
			window.open("../CDSL/frmAccountStatistics.aspx","AccountStatistics","resizable=yes,scrollbars=no,titlebar=yes,height=500,width=700,left=0");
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
			retVal = window.showModalDialog("FrameBOClientHelpList.htm",oArg); 
			if (retVal != null)
			{
				document.all("txtClientId").value=retVal.ClientId.substring(8,16);
				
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
		document.all("txtPAN").value = "";
		if (document.all("lstStatus")!= null)
		{
			document.all("lstStatus").selectedIndex  = 0;	
		}		
		if (document.all("lstBeneficiaryStatus")!= null)
		{
			document.all("lstBeneficiaryStatus").selectedIndex  = 0;	
		}	
		// BSDA and RGESS added to clear on Clear Click
		if (document.all("lstRGESS")!= null)
		{
			document.all("lstRGESS").selectedIndex  = 0;	
		}		
		if (document.all("lstBSDA")!= null)
		{
			document.all("lstBSDA").selectedIndex  = 0;	
		}	
		document.all("txtTradingID").value = "";			
		document.all("txtPhoneNo").value = "";
		document.all("txtEmailId").value = "";
	}
	function addhandlers(f)
	{
		for(var i = 0; i < f.length; i++)
		{
			var e = f[i];      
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
			    case "txtPhoneNo":
			        e.onkeypress = new Function("eventHandler('NUMBER')");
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
		chkCollection = document.getElementsByName("chkStatus");
		var count  = chkCollection.length;
		var endPosition = 0;
		var acct_id = 0;
		var msgValidate = "";
		var Output = "";
        var isKra = "";
		
		var sKRASupport = getKeyValueSetting('KRA_SUPPORT','SYS');
        //if (sKRASupport.toUpperCase() == "TRUE")
        if(sKRASupport == "true" || sKRASupport == "TRUE")
		{
			for (i=0 ; i < count ; i++)
			{
				if (chkCollection.item(i).checked)
				{
					endPosition = chkCollection.item(i).value.indexOf('$');
					acct_id = chkCollection.item(i).value.substring(0, endPosition);
					Output = GET_DECRIPTION_FOR_CODE('','VALIDATEKYCSTATUS',acct_id,'null,null,null') + "\n";
					if(Output.trim() != "")
					{
					    msgValidate += "Account Id: " + acct_id + " -> " + Output;
					    //Commented as it gets unchecked for confirmation message as well
						//chkCollection.item(i).checked = false;	
											
					}
				}
			}
			
		    //For cosmos confirmation box and for others alert
            if (window.parent.frames("Header").document.all("lblCDSLDpId").innerText != '13028200' && window.parent.frames("Header").document.all("lblCDSLDpId").innerText != '13014200') {
			    if (msgValidate != "") {
			        alert("Please register KYC for below clients before authorization.\n\n" + msgValidate);
					RlsCount=0;
			        return false;
			    }
			} else {
			    if (msgValidate != "") {
			        var Confirm = confirm("KYC for below clients not registered.\n\n" + msgValidate + "\n Do you want to continue ?")
			        if (Confirm == false) {
			            return false;
			        }
			    }

			}
		    //End
		}
		
		if(document.all("hdnCurrentUserId").value.trim() == document.all("hdnEntryBy").value.trim() )
		{
			alert ("Maker and Checker cannot be same.");		 
			return false ;
		}

		var retVal;
		if(document.all("hdnAcctType").value == "02")
		{
		//alert("value: "+document.all("hdbBillRateCode").value.trim());
		//alert("Length: "+document.all("hdbBillRateCode").value.trim().length);
		if(document.all("hdbBillRateCode").value.trim().length == 0 )
		{
			retVal = confirm("No Bill Scheme is selected for the current client, do you want to continue ?");		        
			//alert("retVal :"+retVal );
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
	//document.all("chkSelectAll").checked=false;	
   }
	//added on 21/03/2017 by kajal
	function btnUnRelease_onClientClick() {
	    chkCollection = document.getElementsByName("chkStatus");
	    var count = chkCollection.length;
	    var endPosition = 0;
	    var acct_id = 0;
	    var msgValidate = "";
	    var Output = "";
	    var isKra = "";

	    if (document.all("hdnCurrentUserId").value.trim() == document.all("hdnEntryBy").value.trim()) {
	        alert("Maker and Checker cannot be same.");
	        return false;
	    }

	    var retVal;
	    if (document.all("hdnAcctType").value == "02") {
	        //alert("value: "+document.all("hdbBillRateCode").value.trim());
	        //alert("Length: "+document.all("hdbBillRateCode").value.trim().length);
	        if (document.all("hdbBillRateCode").value.trim().length == 0) {
	            retVal = confirm("No Bill Scheme is selected for the current client, do you want to continue ?");
	            //alert("retVal :"+retVal );
	            if (!retVal) {
	                return false;
	            }
	        }
	    }
	    chkCollection = document.getElementsByName("chkStatus");
	    count = chkCollection.length;
	    var selectedRecordCount = 0;
	    for (i = 0 ; i < count ; i++) {
	        if (chkCollection.item(i).checked) {
	            selectedRecordCount = selectedRecordCount + 1;
	        }
	    }
	    document.all("hdnSelectedRecordCount").value = selectedRecordCount;
	    if (selectedRecordCount > 0) {
	        return true;
	    }
	    else {
	        alert("Please select record(s) to release ");
	        return false;
	    }
	    //document.all("chkSelectAll").checked=false;	
	}
	function DisplayOperationResult(sTableContent) {
	    sContent = "Operation completed successfully, Following are the details<BR>";
	    sTableContent = "<Table border=1>" + sTableContent + "</Table>";
	    sContent = sContent + sTableContent;

	    var oMsgData = new Object();
	    oMsgData.MsgHeader = "";
	    oMsgData.MsgDetails = sContent;
	    var retVal = window.showModalDialog("frmMessage.htm", oMsgData, "dialogWidth:450px;dialogHeight:200px");
	}
//end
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

		if((isDate(fromDate,'dd/mm/yyyy')) && isDate(toDate,'dd/mm/yyyy'))		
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
				ClientName=ClientName.replace("'","");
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
		    xml1 += "<PARAM NAME=\"@CLIENT_ID\" VALUE=\"" + ClientId + "\" TYPE=\"STRING\" SIZE=\"50\" />";
			xml1 += "</PARAMETERS>";
			xml1 += "<FORMULAFIELDS>";
			xml1 += "<FRMFLD NAME=\"sClientId\" VALUE=\""+ ClientIdDesc +"\" />";
			xml1 += "<FRMFLD NAME=\"sClientName\" VALUE=\""+ClientName+"\" />";
			xml1 += "</FORMULAFIELDS>";
			xml1 += "<DISPLAYSETTING TYPE=\""+ "VIEW" +"\" />";
			xml1 += "</REPORT>";
			xml1 += "</REQUEST>";
			//alert(xml1);
			document.all("RptXml").value = escape(xml1);
			return true;
        }

        function getAccountId() {
            var AcctId = document.all("htxtSelectedItem").value;
            if (AcctId == '' || AcctId == '0')
                return '';
            else
                return AcctId + '~CVLKRA';

        }
	
		</script>
</HEAD>
	<body onload="InitializeMenuArea();addhandlers(document.all);body_onLoad();">
		<DIV style="Z-INDEX: 1; POSITION: absolute; WIDTH: 100%; VISIBILITY: visible; TOP: 10px; LEFT: 34px">
			<form id="CLI_Search" method="post" runat="server">
				<TABLE id="pnlClientAcounts" cellSpacing="0" cellPadding="0" width="100%" align="left"
					border="0">
					<TBODY>
						<TR>
							<TD style="HEIGHT: 14px" vAlign="top" align="left">&nbsp;&nbsp;&nbsp;&nbsp;<button class="inputButton" id="cmdToggleFilerView" style="WIDTH: 20px; HEIGHT: 20px" onclick="onClick_cmdToggleFilerView()"
									name="cmdToggleFilerView" runat="server">-</button>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<INPUT id="hdnHelpFileName" style="WIDTH: 105px; HEIGHT: 19px" type="hidden" size="12"
									value="../CDSL/Help/1033/help_AccountSearch.htm" name="hdnHelpFileName">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
								<asp:label id="lblTitle" CssClass="pageTitle" runat="server" Width="352px"></asp:label>&nbsp;&nbsp;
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
															<TABLE id="pnlClientAccountSearch" style="BORDER-BOTTOM: #000000 1px solid; BORDER-LEFT: #000000 1px solid; BORDER-TOP: #000000 1px solid; BORDER-RIGHT: #000000 1px solid"
																cellSpacing="0" cellPadding="0" width="684" border="0" DESIGNTIMEDRAGDROP="270">
																<TBODY>
																	<TR>
																		<TD>Client Name</TD>
																		<TD><asp:textbox id="txtClientName" runat="server" Width="186px" CssClass="inputText" Height="20px"
																				MaxLength="100"></asp:textbox></TD>
																		<TD>Client ID</TD>
																		<TD style="WIDTH: 173px"><INPUT class="inputtext" id="txtDpId" style="WIDTH: 66px; HEIGHT: 19px" maxLength="8"
																				size="5" name="txtDpId" runat="server"> <INPUT class="inputtext" id="txtClientId" style="WIDTH: 66px; HEIGHT: 19px" maxLength="8" onchange="addZerosToLeft(this)" size="5" name="txtClientId" runat="server">&nbsp;<BUTTON class="InputButton" id="cmdSearchClientId" style="WIDTH: 20px; HEIGHT: 20px" accessKey="S"
																				onclick="cmdSearchClient_OnClick();" runat="server" value="Save">...</BUTTON>
																		<TD></TD>
																	</TR>
																	<TR>
																		<TD>Last Name</TD>
																		<TD><asp:textbox id="txtShortName" runat="server" Width="184px" CssClass="inputText" Height="20px"
																				MaxLength="20"></asp:textbox></TD>
																		<TD>Account ID</TD>
																		<TD style="WIDTH: 173px"><asp:textbox id="txtAcctId" runat="server" Width="142px" CssClass="inputText" Height="20px" MaxLength="14"></asp:textbox></TD>
																		<TD></TD>
																	</TR>
																	<TR>
																		<TD>Branch&nbsp;</TD>
																		<TD><INPUT class="inputText" id="txtBranchCode" style="WIDTH: 43px; HEIGHT: 20px" maxLength="6" size="1" name="txtBranchCode" runat="server">&nbsp;<INPUT class="inputText" id="txtBranchName" onblur="txtBranchName_onblur()" style="WIDTH: 173px; HEIGHT: 20px"
																				readOnly size="23" name="txtBranchName" runat="server">&nbsp; <INPUT class="inputButton" id="cmdBranchSearch" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdBranchSearch_onClick()"
																				type="button" value="..." name="cmdBranchSearch">&nbsp; <INPUT id="hdnRejectionCode" style="WIDTH: 24px; HEIGHT: 19px" type="hidden" size="1" value="0"
																				name="Hidden1" runat="server"></TD>
																		<TD><asp:label id="lblStatus" runat="server" Width="45px">Status</asp:label></TD>
																		<TD style="WIDTH: 173px"><asp:dropdownlist id=lstStatus runat="server" Width="149px" Height="20px" DataSource="<%# oDVTransactionStatus %>" DataTextField="DESCRIPTION" DataValueField="STATUS_CODE">
																			</asp:dropdownlist></TD>
																		<TD></TD>
																	</TR>
																	<TR>
																		<TD>Entry From</TD>
																		<TD><asp:textbox id="txtFromDate" runat="server" Width="75px" CssClass="inputText" Height="20px"
																				MaxLength="10" Columns="10">dd/mm/yyyy</asp:textbox>&nbsp;To
																			<asp:textbox id="txtToDate" runat="server" Width="75px" CssClass="inputText" Height="20px" MaxLength="10"
																				Columns="10">dd/mm/yyyy</asp:textbox></TD>
																		<TD><asp:label id="lblBenefStatus" runat="server" Width="82px">Benef. Status</asp:label></TD>
																		<TD style="WIDTH: 173px"><asp:dropdownlist id=lstBeneficiaryStatus runat="server" Width="143px" DataSource="<%# oDVBeneficiaryStatus %>" DataTextField="Description" DataValueField="beneficiary_status_code">
																			</asp:dropdownlist></TD>
																		<TD></TD>
																	</TR>
																	<TR>
																		<TD>Location&nbsp;
																		</TD>
																		<TD><INPUT class="inputtext" id="txtLocation" style="WIDTH: 72px; HEIGHT: 20px" maxLength="15" onchange="ClearDescription('txtLocationName');" size="6" name="txtLocation"
																				runat="server"> <INPUT class="inputbutton" id="cmdSearchLocations" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchLocations_onclick()"
																				type="button" value="..." name="cmdSearchLocations" runat="server"> <INPUT class="inputtext" id="txtLocationName" style="WIDTH: 124px; HEIGHT: 20px" readOnly maxLength="15" size="15" name="txtLocationName" runat="server"></TD>
																		<TD>Bank Acct No.</TD>
																		<TD style="WIDTH: 173px"><INPUT class="inputtext" id="txtBankAcctNo" style="WIDTH: 142px; HEIGHT: 20px" maxLength="20" onchange="ClearDescription('txtLocationName');" size="13" name="txtBankAcctNo" runat="server"></TD>
																		<TD></TD>
																	</TR>
																	<TR>
																		<TD>PAN</TD>
																		<TD style="WIDTH: 173px"><INPUT class="inputtext" id="txtPAN" style="WIDTH: 110px; HEIGHT: 20px" maxLength="10"
																				size="13" name="txtPAN" runat="server"></TD>
																		<TD>Trading ID</TD>
																		<TD style="WIDTH: 173px">
																			<asp:textbox id="txtTradingID" runat="server" Width="142px" CssClass="inputText" MaxLength="15"
																				Height="20px"></asp:textbox></TD>
																	</TR>
																	<TR>
																		<TD style="WIDTH: 140px; HEIGHT: 22px">BSDA Flag</TD>
																		<TD style="WIDTH: 292px; HEIGHT: 22px"><SELECT id="lstBSDA" style="WIDTH: 112px" name="lstBSDA" runat="server">
																				<OPTION value="ALL" selected>ALL</OPTION>
																				<OPTION value="Y">Yes</OPTION>
																				<OPTION value="N">No</OPTION>
																			</SELECT></TD>
																		<TD style="WIDTH: 140px">RGESS Flag</TD>
																		<TD style="WIDTH: 292px"><SELECT id="lstRGESS" style="WIDTH: 112px" tabIndex="0" name="lstRGESS" runat="server">
																				<OPTION value="ALL" selected>ALL</OPTION>
																				<OPTION value="Y">Yes</OPTION>
																				<OPTION value="N">No</OPTION>
																			</SELECT></TD>
																	</TR>
																	<TR>
																		<TD style="WIDTH: 140px; HEIGHT: 22px">Phone Number</TD>
																		<TD style="WIDTH: 292px; HEIGHT: 22px"><INPUT class="inputtext" id="txtPhoneNo" style="WIDTH: 110px; HEIGHT: 20px" maxLength="30"
																				size="13" name="txtPhoneNo" runat="server"  ></TD>
																		<TD style="WIDTH: 140px">Email Id</TD>
																		<TD style="WIDTH: 292px"><INPUT class="inputtext" id="txtEmailId" style="WIDTH: 110px; HEIGHT: 20px" maxLength="30"
																				size="13" name="txtEmailId" runat="server"></TD>
																	</TR>
                                                                    	<TR>
																		<TD style="WIDTH: 140px; HEIGHT: 22px"></TD>
																		<TD style="WIDTH: 292px; HEIGHT: 22px"></TD>
																		<TD style="WIDTH: 140px">Modified By</TD>
																		<TD style="WIDTH: 292px"><INPUT class="inputtext" id="txtModifiedBy" style="WIDTH: 110px; HEIGHT: 20px" type="text"
																			maxLength="8" size="13" name="txtModifiedBy" runat="server"></TD>
																	</TR>
																	<TR>
																		<TD colSpan="2"><asp:checkboxlist id="chkLstAcctType" runat="server" Width="100%" Height="21px" RepeatDirection="Horizontal"
																				RepeatColumns="3"></asp:checkboxlist></TD>
																		<TD colSpan="2" align="right"><INPUT class="inputButton" id="cmdSearchClientAcct" style="WIDTH: 80px; HEIGHT: 20px" accessKey="e"
																				onclick="return cmdSearchClientAcct_onClick()" type="submit" value="Search" name="Submit1" runat="server">
																			<INPUT class="inputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="c"
																				onclick="return cmdClear_onClick()" type="button" value="Clear" name="cmdClear">&nbsp;<INPUT class="inputButton" id="cmdStatistics" style="WIDTH: 80px; HEIGHT: 20px" onclick="cmdStatistics_onclick();"
																				type="button" value="Statistics" name="cmdStatistics"></TD>
																		<TD></TD>
																	</TR>
																</TBODY>
															</TABLE>
														</td>
													</tr>
												</TABLE>
												<TABLE id="Table4" style="WIDTH: 100%; HEIGHT: 123px" cellSpacing="0" cellPadding="0" border="0">
													<TR>
														<TD><asp:button id="cmdModify" accessKey="M" runat="server" Width="80px" CssClass="inputButton"
																Height="20px" Text="Modify"></asp:button>&nbsp;<asp:button id="cmdView" accessKey="v" runat="server" Width="80px" CssClass="inputButton" Height="20px"
																Text="View"></asp:button>&nbsp;<asp:button id="cmdAuthorise"   Enabled ="False"  accessKey="l" runat="server" Width="80px" CssClass="inputButton"
																Height="20px" Text="Release"></asp:button>&nbsp;<asp:button id="cmdReject" accessKey="j" runat="server" Width="80px" CssClass="inputButton"
																Height="20px" Text="Reject"></asp:button>&nbsp;<asp:button id="cmdCancel" accessKey="x" runat="server" Width="80px" CssClass="inputButton"
																Height="20px" Text="Cancel"></asp:button><INPUT class="inputButton" id="cmdSetRejectionReason" style="WIDTH: 150px; HEIGHT: 20px"
																accessKey="r" onclick="cmdSetRejectionReason_onclick()" type="button" value="Set Rejection Reason" runat="server" NAME="cmdSetRejectionReason">&nbsp;<INPUT class="InputButton" id="cmdViewreport" style="WIDTH: 110px; HEIGHT: 20px" onclick="return cmdView_Onclick();"
																type="submit" value="Modified Details" name="cmdViewreport" runat="server"> <INPUT id="htxtSelectedItem" style="WIDTH: 35px" type="hidden" size="1" name="htxtSelectedItem"
																runat="server"> <INPUT id="htxtCommand" style="WIDTH: 30px" type="hidden" size="1" name="htxtCommand" runat="server">
															<INPUT id="htxtLastModifiedOn" style="WIDTH: 32px" type="hidden" size="1" name="htxtLastModifiedOn"
																runat="server"><INPUT id="hdnCurrentUserId" style="WIDTH: 24px; HEIGHT: 16px" type="hidden" size="1" name="hdnCurrentUserId"
																runat="server"><INPUT id="hdnEntryBy" style="WIDTH: 24px; HEIGHT: 16px" type="hidden" size="1" name="hdnEntryBy"
																runat="server"> <INPUT id="hdnBDOPId" style="WIDTH: 32px" type="hidden" size="1" name="hdnBDOPId" runat="server">
															<asp:label id="Label1" runat="server" Width="96px"></asp:label><INPUT id="hdnToggleFilterFlag" style="WIDTH: 16px; HEIGHT: 16px" type="hidden" size="1"
																name="hdnToggleFilterFlag" runat="server"><INPUT id="hdnSelectedRecordCount" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1"
																name="hdnSelectedRecordCount" runat="server"><INPUT id="RptXml" style="WIDTH: 32px; HEIGHT: 19px" type="hidden" size="1" name="RptXml"
																runat="server"><INPUT id="ExportType" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
																value="PDF" name="ExportType" runat="server"><INPUT id="hdnClientId" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
																name="hdnClientId" runat="server"><INPUT id="hdnClientName" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" maxLength="2"
																size="1" name="hdnClientName" runat="server"><INPUT id="hdnCliMode" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
																name="hdnCliMode" runat="server"><INPUT id="hdnPANNameChkMsg" style="WIDTH: 40px; HEIGHT: 19px" type="hidden" size="1" name="hdnPANNameChkMsg"
																runat="server"><INPUT id="hdnIPVChkMsg" style="WIDTH: 24px; HEIGHT: 16px" type="hidden" size="1" name="hdnIPVChkMsg"
																runat="server">
																<asp:button id="btnUnRelease" Visible=False accessKey="" runat="server" Width="80px" CssClass="inputButton"
															Height="20px" Text="UnRelease" ></asp:button>&nbsp;
														<input type="hidden" runat="server" style="WIDTH: 16px; HEIGHT: 19px" id="hdnUnReleaseAccID"
															size="1" NAME="hdnUnReleaseAccID">
																</TD>
													</TR>
													<tr>
														<td>
															<asp:button id="cmdFirst" accessKey="[" runat="server" Width="20px" CssClass="InputButton" Height="20px"
																Text="<<" Visible="False"></asp:button>&nbsp;<asp:button id="cmdPrev" accessKey="," runat="server" Width="20px" DESIGNTIMEDRAGDROP="84" CssClass="inputButton"
																Height="20px" Text="<" Visible="False"></asp:button>&nbsp;<asp:label id="lblPageDetails" runat="server" Width="208px"></asp:label><asp:button id="cmdNext" accessKey="." runat="server" Width="20px" CssClass="inputButton" Height="20px"
																Text=">" Visible="False"></asp:button>
															<asp:button id="cmdLast" accessKey="]" runat="server" Width="20px" CssClass="InputButton" Height="20px"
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
															<DIV><asp:button id="cmdForceRelease" runat="server" Width="89px" CssClass="inputbutton" Height="20px"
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
