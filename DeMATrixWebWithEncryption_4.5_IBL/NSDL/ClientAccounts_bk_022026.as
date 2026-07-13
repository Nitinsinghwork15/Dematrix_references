<%@ Page language="c#" Codebehind="ClientAccounts.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.ClientAccounts" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>ClientAccounts</title>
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
		<SCRIPT language="Javascript" src="scripts/IndividualAccnt.js"></SCRIPT>
		<script> 
		var accntType = ""; 
		var accntSubType = ""; 
		
		function getSignatureClientId()
		{
			return document.all("hdnClientId").value;
		}
	
		function body_onload()
		{
			populatelstAccntType();
			//lstAcctSubType_onchange();
			if(document.all("HdnAcctTypeValue").value != "")
			document.all("lstAccntType").value=document.all("HdnAcctTypeValue").value;
			lstAccntType_onchange();
			if(document.all("HdnAcctSubTypeValue").value != "")
			document.all("lstAcctSubType").value =document.all("HdnAcctSubTypeValue").value ; 
			var sTradingIdLen = getKeyValueSetting('TRADING_ID_LENGTH','NSDL') ;
			document.all("txtTradingID").maxLength=sTradingIdLen;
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

	
	function PopulateAcctSubType()
		{
		
			document.all("hdnAcType").value = document.all("lstAccntType").value  ;
			
			var lstElement = document.getElementById("lstAccntType")
			var selectedItem = lstElement.value;			
			//alert("Acct Type:"+selectedItem);
			
			var objTypesXMLDOM = new ActiveXObject("Microsoft.XMLDOM");	
			var OptionSize = document.getElementById("lstAcctSubType").options.length-1 ;
			// remove all items 
			for (var i= OptionSize; i>=0; i--)		  
			document.getElementById("lstAcctSubType").remove(i);			
			
			if(!objTypesXMLDOM.loadXML(XMLAccntTypesDetails.xml ))
			{		
			var Err = "XML string incorrect " ;
			alert(Err);		
			}
			else
			{
			var nodes = objTypesXMLDOM.getElementsByTagName("beneficiary_type_master/beneficiary_subType_master");						
			var listsize = document.getElementById("lstAcctSubType").options.length-1
					
			for(var i=0 ; i < nodes.length ; i++)
			{			
			if (nodes.item(i).childNodes.item(0).text == selectedItem )
			{
				//alert(nodes.item(i).childNodes.item(0).text +":"+nodes.item(i).childNodes.item(2).text +":"+ nodes.item(i).childNodes.item(1).text );						
				newoption = document.createElement("OPTION");			
				newoption.text = nodes.item(i).childNodes.item(2).text  ;			
				newoption.value = nodes.item(i).childNodes.item(1).text ;										
				if (accntSubType != null &&  newoption.value == accntSubType)	
					{								
					newoption.selected = true ;	
					}
				document.getElementById("lstAcctSubType").add(newoption);				
				}			
			}
			}	
		}
		
		function lstAccntType_onchange()
		{		
			document.all("hdnAcType").value = document.all("lstAccntType").value  ;
			var lstElement = document.getElementById("lstAccntType")
			var selectedItem = lstElement.value;			
			//alert("Acct Type:"+selectedItem);
			//alert(document.all("hdnAcType").value );
			var objTypesXMLDOM = new ActiveXObject("Microsoft.XMLDOM");	
			var OptionSize = document.getElementById("lstAcctSubType").options.length-1 ;
			// remove all items 
			for (var i= OptionSize; i>=0; i--)		  
			document.getElementById("lstAcctSubType").remove(i);			
			
			if(!objTypesXMLDOM.loadXML(XMLAccntTypesDetails.xml ))
			{		
			var Err = "XML string incorrect " ;
			alert(Err);		
			}
			else
			{
			var nodes = objTypesXMLDOM.getElementsByTagName("beneficiary_type_master/beneficiary_subType_master");						
			var listsize = document.getElementById("lstAcctSubType").options.length-1
					
			for(var i=0 ; i < nodes.length ; i++)
			{			
			if (nodes.item(i).childNodes.item(0).text == selectedItem )
			{
				//alert(nodes.item(i).childNodes.item(0).text +":"+nodes.item(i).childNodes.item(2).text +":"+ nodes.item(i).childNodes.item(1).text );						
				newoption = document.createElement("OPTION");			
				newoption.text = nodes.item(i).childNodes.item(2).text  ;			
				newoption.value = nodes.item(i).childNodes.item(1).text ;										
				if (accntSubType != null &&  newoption.value == accntSubType)	
					{								
					newoption.selected = true ;	
					}
				document.getElementById("lstAcctSubType").add(newoption);				
				}			
			}
			}				
			return true
		}
	function lstAcctSubType_onchange()
	{
		//alert(document.all("lstAcctSubType").value);
		document.all("HdnAcctSubType").value = document.all("lstAcctSubType").value ;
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
		window.open("../NSDL/frmAccountStatistics.aspx","AccountStatistics","resizable=yes,scrollbars=no,titlebar=yes,height=500,width=700,left=0");
	}
			
	function cmdClear_onClick()
	{	
	
	document.all("txtClientName").value = "" ;
	document.all("txtBranchName").value = "" ;
	document.all("txtShortName").value = "" ;
	document.all("txtBranchCode").value = "" ;
	document.all("txtFromDate").value = "dd/mm/yyyy" ;	
	document.all("txtToDate").value = "dd/mm/yyyy" ;
	document.all("txtClientId").value = "" ;	
	document.all("txtLocation").value = "" ;	
	document.all("txtBankAcctNo").value = "";
	document.all("txtLocationName").value = "" ;	
	document.getElementById("txtAcctId").value = "" ;
	document.all("txtPAN").value = "";
	document.all("txtMobileNo").value = "";
	document.all("txtEmailId").value = "";
	document.all("txtTradingID").value = "";
		if (document.getElementById("lstStatus") != null)	
		{
			document.getElementById("lstStatus").selectedIndex = 0  ;	
		}
		if (document.getElementById("lstBeneficiaryStatus") != null)	
		{
			document.getElementById("lstBeneficiaryStatus").selectedIndex = 0  ;	
		}
		if (document.getElementById("lstAccntType") != null)	
		{
			document.getElementById("lstAccntType").selectedIndex = 0  ;	
		}
		if (document.getElementById("lstAcctSubType") != null)	
		{
			document.getElementById("lstAcctSubType").selectedIndex = 0  ;	
		}
		if (document.getElementById("lstDocumentStatus") != null)	
		{
			document.getElementById("lstDocumentStatus").selectedIndex = 0  ;	
		}
		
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
		var retVal = window.showModalDialog("../nsdl/Frame_RejectionReason.htm",oArg,"dialogWidth:450px;dialogHeight:400px");			
		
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
			if(document.all("hdnRejectionCode").value == "0")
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
		var sValidatePAN = getKeyValueSetting('VALIDATE_PAN_ONLINE','NSDL');
		if (sValidatePAN == "Y")
		{
			alert("Authorization is not allowed from this screen, please use client details screen to authorize client details");
			return false;
		}

		chkCollection = document.getElementsByName("chkStatus");
		var count  = chkCollection.length;
		var endPosition = 0;
		var acct_id = 0;
		var msgValidate = "";
		var Output = "";
		
		var sKRASupport = getKeyValueSetting('KRA_SUPPORT','SYS');
		if(sKRASupport.toString().toUpperCase() == "TRUE")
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
            if (window.parent.frames("Header").document.all("lblNSDLDpId").innerText != 'IN301098' && window.parent.frames("Header").document.all("lblNSDLDpId").innerText != 'IN300280') {
			    if (msgValidate != "") {
			        alert("Please register KYC for below clients before authorization.\n\n" + msgValidate);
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
		
		var selectedRecordCount = 0;
		for (i=0 ; i < count ; i ++)	
		{
			if (chkCollection.item(i).checked)  	
			{
				selectedRecordCount = selectedRecordCount + 1;
			}
		}
		if(selectedRecordCount > 0 )
		{
			return true;
		}
		else
		{	
			alert ("Please select record(s) to release ");		 
			return false ;
		}
		
		if(trim(document.all("hdnCurrentUserId").value) == trim(document.all("hdnEntryBy").value) )
		{
			alert ("Maker and Checker cannot be same.");		 
			return false ;
		}
		
		var retVal;
		if(trim(document.all("hdnAcctType").value) == "02")
		{
			if(trim(document.all("hdbBillRateCode").value).length == 0 )
			{
				retVal = confirm("No Bill Scheme is selected for the current client, do you want to continue ?");		        
				//alert("retVal :"+retVal );
				if (!retVal)
				{
					return false;
				}
			}	
		}	
	}

 //added on 21/03/2017
	function btnUnRelease_onClientClick() {
	    var sValidatePAN = getKeyValueSetting('VALIDATE_PAN_ONLINE', 'NSDL');
	    if (sValidatePAN == "Y") {
	        alert("Authorization is not allowed from this screen, please use client details screen to authorize client details");
	        return false;
	    }

	    chkCollection = document.getElementsByName("chkStatus");
	    var count = chkCollection.length;
	    var endPosition = 0;
	    var acct_id = 0;
	    var msgValidate = "";
	    var Output = "";

	    var selectedRecordCount = 0;
	    for (i = 0 ; i < count ; i++) {
	        if (chkCollection.item(i).checked) {
	            selectedRecordCount = selectedRecordCount + 1;
	        }
	    }
	    if (selectedRecordCount > 0) {
	        return true;
	    }
	    else {
	        alert("Please select record(s) to Unrelease ");
	        return false;
	    }

	    if (trim(document.all("hdnCurrentUserId").value) == trim(document.all("hdnEntryBy").value)) {
	        alert("Maker and Checker cannot be same.");
	        return false;
	    }

	    var retVal;
	    if (trim(document.all("hdnAcctType").value) == "02") {
	        if (trim(document.all("hdbBillRateCode").value).length == 0) {
	            retVal = confirm("No Bill Scheme is selected for the current client, do you want to continue ?");
	            //alert("retVal :"+retVal );
	            if (!retVal) {
	                return false;
	            }
	        }
	    }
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
	var FromDate = document.all("txtFromDate").value ;
	var ToDate  = document.all("txtToDate").value ;
	var sError="" ;
	
		if(!ValidateDate(FromDate))
		{
			sError = sError +"Invalid Serach Filter From Date";
		}
		
		if(!ValidateDate(ToDate))
		{
			sError = sError +" Invalid Serach Filter To Date";
		}
		
		
		if((FromDate=="dd/mm/yyyy" && ToDate!= "dd/mm/yyyy") || (ToDate=="dd/mm/yyyy" && FromDate!= "dd/mm/yyyy"))
		{
			sError = sError +"Enter Valid Date Range";
		}

		if((isDate(FromDate,'dd/mm/yyyy')) && isDate(ToDate,'dd/mm/yyyy'))		
		{
			if(!compareDates(FromDate,ToDate))
			{
			sError = sError +"To Date Must be Greater than From Date";
			
			}
		}
			
		if(sError!="")
		{
			alert(sError);
			return false;
		}
		else
			return true;
		
/*		if (fromDate.toString()!= "dd/mm/yyyy" )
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
		return(true);
		*/
	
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

		else if (e.name == "txtMobileNo") {
		    e.onkeypress = new Function("eventHandler('NUMBER','')");
		    }

		else if (e.name == "txtEmailId") {
		    e.onkeypress = new Function("eventHandler('EMAIL','')");
		    }
	}
	InitializeMenuArea();    
	return true ;					
}

	function ValidateEmail()   
	{
	    var reg ;
	    reg = /^\w+([\.-]?\w+)*@\w+([\.-]?\w+)*(\.\w{2,3})+$/;
	    if (document.all("txtEmailId").value != "") {
	        if (!reg.test(document.all("txtEmailId").value)) {
	            alert("You have entered an invalid email address!");
	            return false;
	        }
	    }
	}
	function validateMobileNo()
	{
	    var mobileformat = /^(\+\d{1,3}[- ]?)?\d{10}$/;
	    if (document.all("txtMobileNo").value != "") {
	        if (!mobileformat.test(document.all("txtMobileNo").value)) {
	            alert("You have entered an invalid Mobile Number!");
	            return false;
	        }
	    }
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
			
			function onbtnUnReleaseClick()
			{
				var Flag=false;
				var strMsg="";
				if(document.getElementById("hdnUnReleaseAccID").value=="")
				{
					strMsg+="Please select authorise account;";
					Flag=true;
				}				
				if(Flag)
				{
					alert(strMsg);
				}
				return true;
			}
			function getAccountId() {
			    var AcctId = document.all("htxtSelectedItem").value;
			    if (AcctId == '' || AcctId == '0')
			        return '';
			    else
			        return AcctId + '~NDML';

			}
		</script>
	</HEAD>
	<body onload="addhandlers(document.all);body_onload();">
		<DIV style="Z-INDEX: 1; LEFT: 50px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 10px">
			<FORM id="ClientAccounts" method="post" runat="server">
				<TABLE id="pnlClientAcounts" cellSpacing="0" cellPadding="0" width="100%" align="left"
					border="0">
					<TR>
						<TD vAlign="top" align="left"><button class="inputButton" style="WIDTH: 20px; HEIGHT: 20px" onclick="onClick_cmdToggleFilerView()"
								name="cmdToggleFilerView" type="button">-</button>&nbsp; <INPUT id="hdnHelpFileName" style="WIDTH: 105px; HEIGHT: 19px" type="hidden" size="12"
								value="../NSDL/Help/1033/help_AccountSearch.htm" name="hdnHelpFileName">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
							<INPUT id="hdnPanelDisplay" type="hidden" size="5" name="Hidden1" runat="server">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
							<asp:label id="lblTitle" runat="server" Font-Bold="True" Font-Size="Small" Width="360px" CssClass="PageTitle">Client Account Search</asp:label></TD>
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
														<TABLE id="pnlClientAccountSearch" cellSpacing="0" cellPadding="0" width="100%" border="0"
															runat="server" DESIGNTIMEDRAGDROP="270">
															<TBODY>
																<TR>
																	<TD style="WIDTH: 147px">Client Name</TD>
																	<TD style="WIDTH: 593px"><asp:textbox id="txtClientName" runat="server" Width="231px" CssClass="inputText" Height="20px"></asp:textbox></TD>
																	<TD style="WIDTH: 140px">Client ID</TD>
																	<TD style="WIDTH: 178px"><asp:textbox id="txtClientId" runat="server" Width="142px" CssClass="inputText" Height="20px"
																			MaxLength="8"></asp:textbox>&nbsp;</TD>
																</TR>
																<TR>
																	<TD style="WIDTH: 147px">Short Name</TD>
																	<TD style="WIDTH: 593px"><asp:textbox id="txtShortName" runat="server" Width="231px" CssClass="inputText" Height="20px"></asp:textbox><INPUT id="hdnRejectionCode" style="WIDTH: 24px; HEIGHT: 19px" type="hidden" size="1" value="0"
																			name="hdnRejectionCode" runat="server"><INPUT id="hdnBoStatus" style="WIDTH: 24px; HEIGHT: 19px" type="hidden" size="1" name="hdnBoStatus"
																			runat="server"> <INPUT id="hdnAcType" style="WIDTH: 21px; HEIGHT: 19px" type="hidden" size="1" name="hdnAcType"
																			runat="server">
																	</TD>
																	<TD style="WIDTH: 140px">Account ID</TD>
																	<TD style="WIDTH: 178px"><asp:textbox id="txtAcctId" runat="server" Width="142px" CssClass="inputText" Height="20px" MaxLength="14"></asp:textbox></TD>
																</TR>
																<TR>
																	<TD style="WIDTH: 147px">Branch</TD>
																	<TD style="WIDTH: 593px"><INPUT class="InputText" id="txtBranchCode" style="WIDTH: 110px; HEIGHT: 20px" type="text"
																			maxLength="6" onchange="ClearDescription('txtBranchName');" size="13" name="txtBranchCode" runat="server">&nbsp;<INPUT class="inputText" id="txtBranchName" style="WIDTH: 184px; HEIGHT: 20px" readOnly
																			type="text" maxLength="6" size="25" name="txtBranchName" runat="server"> <INPUT class="inputButton" id="cmdBranchSearch" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdBranchSearch_onClick()"
																			type="button" value="..." name="cmdBranchSearch"></TD>
																	<TD style="WIDTH: 140px"><asp:label id="lblStatus" runat="server" Width="45px">Status</asp:label></TD>
																	<TD style="WIDTH: 178px"><asp:dropdownlist id=lstStatus runat="server" Width="149px" Height="20px" DataValueField="STATUS_CODE" DataTextField="DESCRIPTION" DataSource="<%# oDVTransactionStatus %>">
																		</asp:dropdownlist></TD>
																</TR>
																<TR>
																	<td>PAN</td><td><INPUT class="inputtext" id="txtPAN" style="WIDTH: 110px; HEIGHT: 20px" type="text" maxLength="10"
																			size="13" name="txtPAN" runat="server">
                                                                    <asp:label id="lblBenfStatus" runat="server" Width="95px">Beneficiary Status </asp:label><asp:dropdownlist id=lstBeneficiaryStatus runat="server" Width="149px" Height="20px" DataValueField="beneficiary_status_code" DataTextField="DESCRIPTION" DataSource="<%# oDVBeneficiaryStatus %>">
																		</asp:dropdownlist></td>
																	<TD style="WIDTH: 140px; HEIGHT: 14px">Entry From</TD>
																	<TD style="WIDTH: 292px; HEIGHT: 14px" colSpan="2"><INPUT class="InputText" id="txtFromDate" style="WIDTH: 80px; HEIGHT: 20px" type="text"
																			maxLength="10" size="8" value="dd/mm/yyyy" name="txtFromDate" runat="server">&nbsp;To
																		<INPUT class="InputText" id="txtToDate" style="WIDTH: 76px; HEIGHT: 20px" type="text" maxLength="10"
																			size="7" value="dd/mm/yyyy" name="txtToDate" runat="server"></TD>
																</TR>
                                                                <tr>
                                                                        <TD style="WIDTH: 140px; HEIGHT: 14px">Mobile Number</TD>
                                                                        <td><INPUT class="inputtext" id="txtMobileNo" style="WIDTH: 110px; HEIGHT: 20px" type="text" maxlength="13" size="13" name="txtMobileNo" runat="server" onblur="validateMobileNo()"></td>
                                                                        <TD style="WIDTH: 140px; HEIGHT: 14px">Email ID</TD>
                                                                        <td><INPUT class="inputtext" id="txtEmailId" style="WIDTH: 210px; HEIGHT: 20px" type="text" maxlength="30" size="13" name="txtEmailId" runat="server" onblur="ValidateEmail()"></td>
                                                                    
                                                                </tr>
																<TR>
																	<TD style="WIDTH: 147px">Location</TD>
																	<TD style="WIDTH: 593px"><INPUT class="inputtext" id="txtLocation" style="WIDTH: 110px; HEIGHT: 20px" type="text"
																			maxLength="15" onchange="ClearDescription('txtLocationName');" size="13" name="txtLocation" runat="server">
																		<INPUT class="inputtext" id="txtLocationName" style="WIDTH: 186px; HEIGHT: 20px" readOnly
																			type="text" maxLength="15" size="25" name="txtLocationName" runat="server"> <INPUT class="inputbutton" id="cmdSearchLocations" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchLocations_onclick()"
																			type="button" value="..." name="cmdSearchLocations" runat="server"></TD>
																	<TD style="WIDTH: 140px">Bank Acct No.</TD>
																	<TD style="WIDTH: 292px" colSpan="2"><INPUT class="inputtext" id="txtBankAcctNo" style="WIDTH: 110px; HEIGHT: 20px" type="text"
																			maxLength="16" onchange="ClearDescription('txtLocationName');" size="13" name="txtBankAcctNo" runat="server"></TD>
																</TR>
																<TR>
																	<TD style="WIDTH: 147px">Type &amp; Sub-Type</TD>
																	<TD style="WIDTH: 593px"><SELECT id="lstAccntType" style="WIDTH: 124px" tabIndex="0" onchange="lstAccntType_onchange()"
																			name="lstAccntType" runat="server">
																			<OPTION selected></OPTION>
																		</SELECT>&nbsp;<SELECT id="lstAcctSubType" style="WIDTH: 252px" tabIndex="0" onchange="lstAcctSubType_onchange()"
																			name="lstAcctSubType" runat="server">
																			<OPTION selected></OPTION>
																		</SELECT></TD>
																	<TD style="WIDTH: 140px">Document Status</TD>
																	<TD style="WIDTH: 292px"><SELECT id="lstDocumentStatus" style="WIDTH: 200px" tabIndex="0" name="lstDocumentStatus"
																			runat="server">
																			<OPTION value="ALL" selected>ALL</OPTION>
																			<OPTION value="1001">Inwarded at Branch</OPTION>
																			<OPTION value="1002">Processed at Branch</OPTION>
																			<OPTION value="1003">Forwarded to HO</OPTION>
																			<OPTION value="1004">Received at HO</OPTION>
																			<OPTION value="1005">Rejected at HO Inward</OPTION>
																			<OPTION value="1006">Processed by HO</OPTION>
																			<OPTION value="1007">Rejected by HO</OPTION>
																			<OPTION value="1008">Rejected at Branch Inward</OPTION>
																		</SELECT></TD>
																</TR>
																<TR>
																	<TD style="WIDTH: 147px; HEIGHT: 22px">Trading ID</TD>
																	<TD style="WIDTH: 593px; HEIGHT: 22px">
																		<asp:textbox id="txtTradingID" runat="server" CssClass="inputText" Width="142px" Height="20px"
																			MaxLength="10"></asp:textbox></TD>
																	<TD style="WIDTH: 140px; HEIGHT: 22px">BSDA Flag</TD>
																	<TD style="WIDTH: 292px; HEIGHT: 22px"><SELECT id="lstBSDA" style="WIDTH: 200px" name="lstBSDA" runat="server">
																			<OPTION value="ALL" selected>ALL</OPTION>
																			<OPTION value="Y">Yes</OPTION>
																			<OPTION value="N">No</OPTION>
																		</SELECT></TD>
																</TR>
																<TR>
																	<TD style="WIDTH: 658px" colSpan="2"><asp:checkboxlist id="chkLstAcctType" runat="server" Width="100%" Height="21px" RepeatColumns="3"
																			RepeatDirection="Horizontal"></asp:checkboxlist></TD>
																	<TD style="WIDTH: 140px">RGESS Flag</TD>
																	<TD style="WIDTH: 292px"><SELECT id="lstRGESS" style="WIDTH: 200px" tabIndex="0" name="lstRGESS" runat="server">
																			<OPTION value="ALL" selected>ALL</OPTION>
																			<OPTION value="Y">Yes</OPTION>
																			<OPTION value="N">No</OPTION>
																		</SELECT></TD>
																</TR>
                                                                <TR>
																	<TD style="WIDTH: 658px" colSpan="2"></TD>
																	<TD style="WIDTH: 140px">Modified By</TD>
																	<TD style="WIDTH: 292px"><INPUT class="inputtext" id="txtModifiedBy" style="WIDTH: 110px; HEIGHT: 20px" type="text"
																			maxLength="8" size="13" name="txtModifiedBy" runat="server"></TD>
																</TR>
																<tr>
																	<td colspan="4" align="right"><INPUT class="inputButton" id="cmdSearchClientAcct" style="WIDTH: 90px; HEIGHT: 20px" accessKey="e"
																			onclick="return cmdSearchClientAcct_onClick()" type="submit" value="Search" name="Submit1" runat="server">
																		<INPUT class="inputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="c"
																			onclick="return cmdClear_onClick()" type="button" value="Clear" name="cmdClear">&nbsp;<INPUT class="inputButton" id="cmdStatistics" style="WIDTH: 80px; HEIGHT: 20px" onclick="cmdStatistics_onclick();"
																			type="button" value="Statistics" name="cmdStatistics"></td>
																</tr>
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
															tabIndex="22" type="submit" value="Modified Details" name="cmdViewreport" runat="server">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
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
															name="HdnAcctSubTypeValue" runat="server">
														<asp:button id="btnUnRelease" Visible=False accessKey="" runat="server" Width="80px" CssClass="inputButton"
															Height="20px" Text="UnRelease" ></asp:button>&nbsp;
														<input type="hidden" runat="server" style="WIDTH: 16px; HEIGHT: 19px" id="hdnUnReleaseAccID"
															size="1">
													</TD>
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
					<TR>
						<TD vAlign="top">
							&nbsp;</TD>
					</TR>
				</TABLE>
			</FORM>
		</DIV>
	</body>
</HTML>
