<%@ Page language="c#" Codebehind="ClosureRequest.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.ClosureRequest" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/tabsheet.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/IndividualAccnt.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<script>

		function getSignatureClientId()
		{
			if(document.all("txtClientId").value=="")
			{
				return "";	
			}
			return document.all("txtClientDPId").value+document.all("txtClientId").value;
		}
		
	function validateSearch()
	{
			var sErrors;
			var ReqDateFrom = document.all("txtSrReqClDateFrom").value;
			var ReqDateTo = document.all("txtSrReqClDateTo").value
			sErrors = "";
			
				if (ReqDateFrom.toString()!= "dd/mm/yyyy" )
				{		
					if (isDate(ReqDateFrom)!=1 )		
					{
					alert("Incorrect From Closure Request Date");
					return (false);
					}
				}
				
				if (ReqDateTo.toString()!= "dd/mm/yyyy" )
				{		
					if (isDate(ReqDateTo)!=1)		
					{
					alert("Incorrect To Closure Request Date");
					return (false);	
					}
				}
				
				if(document.all("lstBOAcctStatus").value=="0" && document.all("lstRequestStatus").value=="0" && document.all("txtSrDpIntRefNoFrom").value=="" && (document.all("txtSrDpIntRefNoTo").value=="") &&
				(document.all("txtSrReqClDateFrom").value=="dd/mm/yyyy") && (document.all("txtSrReqClDateTo").value=="dd/mm/yyyy")&&
				(document.all("txtFromClientId").value=="") && (document.all("txtToClientId").value=="") )
				{
				 sErrors = sErrors + "Please enter at least one search criteria." ;
				}				
				if(document.all("txtSrDpIntRefNoFrom").value!="" && (document.all("txtSrDpIntRefNoTo").value==""))
				{
				 sErrors = sErrors + "Please Enter in To DPRefNo To ";
				}
				if(document.all("txtSrDpIntRefNoFrom").value =="" && (document.all("txtSrDpIntRefNoTo").value!=""))
				{
				sErrors = sErrors + "Please Enter in To DPRefNo From ";
				}			
				
				if(document.all("txtFromClientId").value > (document.all("txtToClientId").value))
				{
				 sErrors = sErrors + "From Client Id could not be greater than To Client Id";
				}
				if(document.all("txtSrDpIntRefNoFrom").value > (document.all("txtSrDpIntRefNoTo").value))
				{
				 sErrors = sErrors + "From DPRefNo could not be greater than To DPRefNo";
				}
				if(document.all("txtSrReqClDateFrom").value=="dd/mm/yyyy" && (document.all("txtSrReqClDateTo").value != "dd/mm/yyyy"))
				{
				sErrors = sErrors + " Please Enter From Req Closure date.";			
				}
				if(document.all("txtSrReqClDateFrom").value != "dd/mm/yyyy" && (document.all("txtSrReqClDateTo").value == "dd/mm/yyyy"))
				{
				sErrors = sErrors + " Please Enter To Req Closure Date";			
				}
				if((document.all("txtSrReqClDateFrom").value!="dd/mm/yyyy") && (document.all("txtSrReqClDateTo").value!="dd/mm/yyyy"))
				{
					var retValCompare = compareDates(ReqDateFrom,ReqDateTo);		
					if(retValCompare == false)
					{
					sErrors = sErrors  + "Required Closure Date From Can Not Be greater Than Required Closure Date To.\n";	
					}
				}				
				if(sErrors != "")
				 {
				   alert(sErrors);
				   return false;
				 }
				 else
				   return true;
	}
	
	function validateClosureInfo(flag)
	{
		if(document.all("txtClientId").value=="")
		{
	    alert("Please Select Record To "+flag);
	    return false;
		}
		if(flag=='Cancel' || flag=='Reject')
		if(document.all("hdnRejectionCode").value =="0" || document.all("hdnRejectionCode").value =="")
		{
			alert('Please set rejection reason');
			return false;
		}
		return true;
	}
	function cmdsave_onclick()
	{
	  if(document.all("txtClientId").value=="")
	  {
	    alert("Please Enter Client ID");
	    return false;
	  }
	  if(document.all("lstClosureReasonCode").value==99 && document.all("txtRemarks").value.length == 0)
	   {
	    alert("Remarks is required, If reason is selected as User Defined Text");
	    return false;
	   }
	  if(document.all("txtRemarks").value.length > 100)
	   {
	    alert("Remarks should not be more than 100 chars");
	    return false;
	   }
	  if(document.all("lstRemainingBalance").value=="B"	|| 	document.all("lstRemainingBalance").value=="T")
		if(document.all("txtNewClientDpId").value=="" || document.all("txtNewClientId").value=="")
		{
			alert("Please Enter New Client ID");
			return false;
		}
		if(document.getElementById("txtReceiptDate").value=="dd/mm/yyyy")				
		{
			alert("Please Enter Receipt Date");
			return false;
		}
		else
		{
				if (isDate(document.getElementById("txtReceiptDate").value.trim())!=1 )		
				{
					alert("Receipt date is incorrect");
					return false;					
				}
				else
				{						
					var CurrentDate = window.parent.frames("Header").document.all('lblCDSLBusinessDate').innerText;			
					if(!compareDates(document.all("txtReceiptDate").value.trim(),CurrentDate))
					{
							alert("Receipt date must be less than future date.");
							return false;
					}
				}
		}
	   return true; 
	}	
	
	function addhandlers(f)
	{
	for(var i = 0; i < f.length; i++)
	{	
		var e = f[i];             
	 
	 	if (e.name == "txtSrReqClDateFrom" || e.name == "txtSrReqClDateTo" || e.name == "txtReceiptDate")
		{        
			//e.onkeypress = new Function ("eventHandler('DATE','')") ;		
			e.onkeydown = new Function("date_onkeydown();");
			continue;				
		}        
		// numbers         
		else if (e.name == "txtClientId" || e.name == "txtSrDpIntRefNoFrom" || e.name == "txtSrDpIntRefNoTo" || e.name == "txtReqRefNo" || e.name == "txtNewClientDpId" || e.name == "txtNewClientId")
		{        
			
			e.onkeypress = new Function ("eventHandler('NUMBER','')") ;	
			continue;
		}   
		
	}
	}


	function cmdSearchClientId_onclick()
	{
		var oArg = null;
		var retVal = window.showModalDialog("FrameBOClientHelpList.htm",oArg);			
		if (retVal != null)
		{					
				document.all("hdnsave_status").value = "S";
				document.getElementById("txtClientDpId").value =	retVal.ClientId.substring(0,8);
				document.getElementById("txtClientId").value =	retVal.ClientId.substring(8,16);			
				document.getElementById("txtFirstHolder").value  = retVal.FirstHolderName			
				document.getElementById("txtSecondHolder").value  = retVal.SecondHolderName	
				document.getElementById("txtThirdHolder").value  = retVal.ThirdHolderName	
		}
	}
	function cmdSearchFromClientId_onclick()
		 {
		    var oArg = null;
			var retVal = window.showModalDialog("FrameBOClientHelpList.htm",oArg);			
			if (retVal != null)
		    {					
					document.getElementById("txtFromClientDpId").value =	retVal.ClientId.substring(0,8);
					document.getElementById("txtFromClientId").value =	retVal.ClientId.substring(8,16);			
			}
		}
	function cmdSearchToClientId_onclick()
		 {
		    var oArg = null;
			var retVal = window.showModalDialog("FrameBOClientHelpList.htm",oArg);			
			if (retVal != null)
		    {					
					document.getElementById("txtToClientDpId").value =	retVal.ClientId.substring(0,8);
					document.getElementById("txtToClientId").value =	retVal.ClientId.substring(8,16);			
			}
		}
	function cmdSetRejectionReason_onclick()
	{	
		var rejectionReasonCode ; 		
		var retVal ; 				
		//var currInstId =  document.all("hdnInstId").value;
		//var instCode="Z";
		rejReasonCode  = document.all("hdnRejectionCode").value ;		
		var oArg = new Object();		 
		oArg.rejReasonCode  = rejReasonCode ;				
		oArg.InstructionCode  = "Z";
		var retVal = window.showModalDialog("../cdsl/Frame_INST_RejectionReason.htm",oArg,"dialogWidth:450px;dialogHeight:400px");			//Frame_RejectionReason
		if(retVal == null)
		{	
			if(document.all("hdnRejectionCode").length!=0)
				document.all("hdnRejectionCode").value ="0";
		}
		else 
		{
			document.all("hdnRejectionCode").value = retVal;									
		}
		return true;
	  } 
	  
	function cmdViewClientDetails_onclick()
	{	
		var DpID=document.all("txtClientDPId").value;
		var ClientID=document.all("txtClientId").value;
		var oArg = new Object();		 
		oArg.clientid  = DpID+ClientID;				
		var retVal = window.showModalDialog("../CDSL/FrameClientDetails.htm",oArg,"dialogWidth:1000px;dialogHeight:450px");			
		return false;//to restrct auto post back
    } 
	  
		 function cmdReject_onclick()
		 {
		  if(document.all("hdnRejectionCode").value == "0")
		  {
		    alert("Enter Rejection Reason.")
		    return false;
		  }
		  else
		    return true;
		 
		 }
		 function cmdClear_onClick()
		 {
			document.all("hdnsave_status").value='S';
			document.all("lstInitiatedBy").value= 1;
			document.all("lstClosureReasonCode").value=92;
			document.all("lstRemainingBalance").value='B';
			document.all("txtClientId").value = "";
			document.all("txtRemarks").value="";
			document.all("txtInstStatus").value="";
			document.all("txtInstId").value="";
			document.all("txtFirstHolder").value="";
			document.all("txtSecondHolder").value="";
			document.all("txtThirdHolder").value="";
			document.all("txtNewClientDpId").value="";
			document.all("txtNewClientId").value="";
			document.all("txtRejectionReason").value="";
			document.all("cmdUpdate").style.display ="none"; 
            /*SiddheshG| 11Sept2025|CDSL Circular 552-543*/
             document.all("txtDelayReason").value = "";
			//document.all("tdInstId").style.display ="none";
		 }
		function cmdClearSearchDtls_onClick()
		 { 
			document.all("lstBOAcctStatus").value=0;
			document.all("lstRequestStatus").value=0;
			document.all("txtFromClientId").value='';
			document.all("txtToClientId").value='';
			document.all("txtSrDpIntRefNoFrom").value = "";
			document.all("txtSrDpIntRefNoTo").value="";
			
			var businessdate = window.parent.frames("Header").document.all('lblCDSLBusinessDate').innerText;
			document.all("txtSrReqClDateFrom").value = businessdate ;
			document.all("txtSrReqClDateTo").value = businessdate ;
		 }
		 function cmdnew_onclick()
		{
			document.all("hdnsave_status").value='S';
			document.all("lstInitiatedBy").value= 1;
			document.all("lstClosureReasonCode").value=92;
			document.all("lstRemainingBalance").value='B';
			document.all("txtClientId").value = "";
			document.all("txtRemarks").value="";
			document.all("txtInstStatus").value="";
			document.all("txtInstId").value="";
			document.all("txtFirstHolder").value="";
			document.all("txtSecondHolder").value="";
			document.all("txtThirdHolder").value="";
			document.all("txtNewClientDpId").value="";
			document.all("txtNewClientId").value="";
			document.all("cmdUpdate").style.display ="none"; 
			document.all("tdInstId").style.display ="none";
            /*SiddheshG| 11Sept2025|CDSL Circular 552-543*/
            document.all("txtDelayReason").value = "";
			document.all("txtRejectionReason").value="";
			document.all("trRejectionReason").style.display ="none";
			//document.all("txtInstStatus").style.display ="none";
			document.all("txtReceiptDate").value="dd/mm/yyyy";
			document.all("cmdUpdate").style.display = "none";
			document.all("cmdCancel").style.display = "none";
			document.all("cmdReject").style.display = "none";
			document.all("cmdRelease").style.display = "none";
			document.all("cmdSave").style.display ="inline";
			
		}
		
	 
		function GetHolderInfo()
		{
			if(document.all('txtClientID').value != "")
			{
				GET_DECRIPTION_FOR_CODE('','HOLDER',document.all('txtClientID').value,'txtFirstHolder,txtSecondHolder,txtThirdHolder')
			}
		}
		
		 function bodyonload()
		  {
		   // document.all("txtSrReqClDateFrom").value="dd/mm/yyyy" ;
		   // document.all("txtSrReqClDateTo").value="dd/mm/yyyy";
		   document.all("tdInstId").style.display ="none";
		   //|| document.all("hdnFormMode").value=="CANCEL" || document.all("hdnFormMode").value=="RELEASE" || document.all("hdnFormMode").value=="REJECT"
		   if(document.all("hdnFormMode").value=="VIEW")
		    { 
			document.all("lstInitiatedBy").disabled= true;
			document.all("lstClosureReasonCode").disabled= true;
			document.all("lstRemainingBalance").disabled= true;
			document.all("txtClientId").disabled= true;
			document.all("txtRemarks").disabled= true;
			document.all("txtNewClientDpId").disabled= true;
			document.all("txtNewClientId").disabled= true;
			document.all("tdInstId").style.display ="inline";
			document.all("txtFirstHolder").disabled= true;
			document.all("txtSecondHolder").disabled= true;
			document.all("txtThirdHolder").disabled= true;
			document.all("txtInstStatus").disabled= true;
			document.all("txtInstId").disabled= true;
			document.all("txtBenificiaryStatus").disabled= true;
			document.all("txtRejectionReason").disabled= true;
			document.all("txtClientDPId").disabled= true;
			document.all("txtReceiptDate").disabled= true;
            /*SiddheshG| 11Sept2025|CDSL Circular 552-543*/
            document.all("txtDelayReason").disabled= true;
		    }
		    
		    if(document.all("hdnFormMode").value=="CANCEL" || document.all("hdnFormMode").value=="RELEASE" || document.all("hdnFormMode").value=="REJECT")
		    {
		    document.all("lstInitiatedBy").readOnly= true;
			document.all("lstClosureReasonCode").readOnly= true;
			document.all("lstRemainingBalance").readOnly= true;
			document.all("txtClientId").readOnly = true;
			document.all("txtRemarks").readOnly= true;
			document.all("txtNewClientDpId").readOnly= true;
			document.all("txtNewClientId").readOnly= true;
			document.all("tdInstId").style.display ="inline";
			document.all("txtFirstHolder").readOnly= true;
			document.all("txtSecondHolder").readOnly= true;
			document.all("txtThirdHolder").readOnly= true;
			document.all("txtInstStatus").readOnly= true;
			document.all("txtInstId").readOnly= true;
			document.all("txtBenificiaryStatus").readOnly= true;
			document.all("txtRejectionReason").readOnly= true;
			document.all("txtClientDPId").readOnly= true;
			document.all("txtReceiptDate").readOnly= true;
            /*SiddheshG| 11Sept2025|CDSL Circular 552-543*/
            document.all("txtDelayReason").readOnly = true;
			}
			var businessdate = window.parent.frames("Header").document.all('lblCDSLBusinessDate').innerText;
			//document.all("txtSrReqClDateFrom").value = businessdate ;
			//document.all("txtSrReqClDateTo").value = businessdate ;
		  }
		 
		</script>
	</HEAD>
	<body onload="InitializeMenuArea();bodyonload();addhandlers(document.all)">
		<div style="Z-INDEX: 1; LEFT: 35px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 5px">
			<form id="ClosureRequest" method="post" runat="server">
				<table>
					<tr>
						<asp:Label ID="lblPageTitle" runat="server" Width="334px" CssClass="PageTitle">Account Closure Request</asp:Label>
						<td colspan="2">
							<asp:Label ID="lblMessage" runat="server" Width="320px" ForeColor="RED"></asp:Label>
						</td>
					</tr>
				</table>
				<table>
					<tbody>
						<tr>
							<td>
								<table id="mainTbl" bordercolor="#ffffff" cellspacing="0" cellpadding="0" width="50%" border="1">
									<tbody>
										<tr id="mainRow">
											<td id="EntryFileds" valign="top" width="50%">
												<table id="tblEntry" style="WIDTH: 328px; HEIGHT: 391px" width="328">
													<tr id="OwnerDtlRow">
														<td id="ownerdtlsLabels" valign="top">
															<table id="inner1" width="100%">
																<asp:Label ID="Label1" runat="server" Width="334px" CssClass="PageTitle">Beneficiary Owner Details</asp:Label>
																<tr id="tdInstId">
																	<td width="15%">
																		Inst Id
																	</td>
																	<td style="WIDTH: 99px">
																		<input class="InputText" id="txtInstId" style="WIDTH: 104px; HEIGHT: 20px" readonly maxlength="12"
																			size="12" name="txtSrDpIntRefNoFrom" runat="server">&nbsp;
																	</td>
																	<td style="WIDTH: 43px">
																		Status
																	</td>
																	<td>
																		<input class="InputText" id="txtInstStatus" style="WIDTH: 258px; HEIGHT: 20px" readonly
																			maxlength="12" size="37" name="txtSrDpIntRefNoFrom" runat="server">
																	</td>
																</tr>
																<tr>
																	<td width="15%">
																		Client Id
																	</td>
																	<td colspan="3">
																		<input class="InputText" id="txtClientDPId" style="WIDTH: 72px; HEIGHT: 20px" readonly
																			maxlength="8" size="6" name="txtClientDPId" runat="server"> <input class="InputText" id="txtClientId" onblur="GetHolderInfo();" style="WIDTH: 72px;
                                                                    HEIGHT: 20px" maxlength="8" onchange="addZerosToLeft(this)" size="6" name="txtClientId" runat="server">&nbsp;
																		<button class="InputButton" id="cmdSearchClientID" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchClientId_onclick();"
																			name="cmdSearchClientID" runat="server" type="button">...</button> <input class="InputButton" id="btnViewAccountDetails" style="WIDTH: 136px; HEIGHT: 20px"
																			onclick="cmdViewClientDetails_onclick();" type="button" value="View Account Details" name="btnViewAccountDetails" runat="server">
																	</td>
																</tr>
																<tr>
																	<td width="15%">
																		1st Holder
																	</td>
																	<td colspan="3">
																		<input class="InputText" id="txtFirstHolder" style="WIDTH: 408px; HEIGHT: 20px" readonly
																			maxlength="12" size="62" name="txtFirstHolder" runat="server">
																	</td>
																</tr>
																<tr>
																	<td width="15%">
																		2nd Holder
																	</td>
																	<td colspan="3">
																		<input class="InputText" id="txtSecondHolder" style="WIDTH: 408px; HEIGHT: 20px" readonly
																			maxlength="12" size="62" name="txtSecondHolder" runat="server">
																	</td>
																</tr>
																<tr>
																	<td width="15%">
																		3rd Holder
																	</td>
																	<td colspan="3">
																		<input class="InputText" id="txtThirdHolder" style="WIDTH: 408px; HEIGHT: 20px" readonly
																			maxlength="12" size="62" name="txtThirdHolder" runat="server">
																	</td>
																</tr>
																<tr>
																	<td width="15%">
																		Beneficiary&nbsp;Status
																	</td>
																	<td colspan="3">
																		<input class="InputText" id="txtBenificiaryStatus" style="WIDTH: 408px; HEIGHT: 20px" readonly
																			maxlength="12" size="62" name="txtBenificiaryStatus" runat="server">
																	</td>
																</tr>
																<tr>
																	<td width="15%">
																		Initiated By
																	</td>
																	<td colspan="3">
																		<select id="lstInitiatedBy" style="WIDTH: 241px" name="lstInitiatedBy" runat="server">
																			<option value="1" selected>Initiated By BO</option>
																			<option value="2">Initiated By DP</option>
																		</select>
																	</td>
																</tr>
																<tr>
																	<td width="15%">
																		Reason
																	</td>
																	<td colspan="3">
																		<select id="lstClosureReasonCode" style="WIDTH: 240px" name="lstClosureReasonCode" runat="server">                                                                           
																			<option value="91" selected>Account Transfer</option>
																			<option value="92">Transfer To Other DP</option>
																			<option value="93">Violation of Agreement with DP</option>
																			<option value="94">Non Payments of Dues</option>
																			<option value="95">Violations of Provision by a DP</option>
																			<option value="96">Termination of DP</option>
																			<option value="97">Suspension of DP</option>
																			<option value="98">Closed because of DP Closure</option>
																			<option value="99">UserDefined Text</option>
                                                                            <option value="89">ID not activated within stipulated Time</option>
																			<option value="90">Account Transmission</option>
																		</select>
																	</td>
																</tr>
																<tr>
																	<td width="15%">
																		Action for Pending Holdings
																	</td>
																	<td colspan="3">
																		<select id="lstRemainingBalance" style="WIDTH: 240px" name="lstRemainingBalance" runat="server">
																			<option value="B" selected>Both Rematerialised and Transferred</option>
																			<option value="N">Not Applicable</option>
																			<option value="R">Rematerialise</option>
																			<option value="T">Transfer</option>
																		</select>
																	</td>
																</tr>
<!-- Mayur D. | 23052025 | CDSL Nominee Circular  -->
                                                              
                                                                <!-- Account Closure Reason Source Dropdown -->
                                                                    <tr>
                                                                        <td width="15%">
                                                                            Account Closure Source
                                                                        </td>
                                                                        <td colspan="3">
                                                                            <select id="lstAcctClosureReasonCode" runat="server" class="form-control" style="width:240px;">
                                                                            </select>
                                                                        </td>
                                                                    </tr>


                                                       <!-- Mayur D. | 23052025 | CDSL Nominee Circular  End-->
																<tr>
																	<td width="15%">
																		New Client Id
																	</td>
																	<td colspan="3">
																		<p>
																			<input class="InputText" id="txtNewClientDpId" style="WIDTH: 72px; HEIGHT: 20px" maxlength="8"
																				size="6" name="txtNewClientDpId" runat="server">&nbsp;<input class="InputText" id="txtNewClientId" style="WIDTH: 72px; HEIGHT: 20px" maxlength="8"
																				onchange="addZerosToLeft(this)" size="6" name="txtNewClientId" runat="server">&nbsp;(Mandatory 
																			if action for holding is either 'Both Remat and Transfer' or 'Transfer')</p>
																	</td>
																</tr>
																<tr>
																	<td width="15%">
																		Remarks
																	</td>
																	<td colspan="3">
																		<input class="InputText" id="txtRemarks" style="WIDTH: 408px; HEIGHT: 20px" maxlength="100"
																			size="62" name="txtRemarks" runat="server">
																	</td>
																</tr>
																<tr id="trRejectionReason" runat="server">
																	<td width="15%">
																		Rejection Reason
																	</td>
																	<td colspan="3">
																		<textarea id="txtRejectionReason" style="WIDTH: 408px; HEIGHT: 45px" name="txtRejectionReason"
																			readonly cols="48" runat="server"></textarea>
																	</td>
																</tr>
																<tr>
																<td >Receipt Date</td>
																	<td colspan=3><input class="InputText" id="txtReceiptDate" style="WIDTH: 99px; HEIGHT: 19px" onkeydown="date_onkeydown()" 
																		maxLength="10" size="8" name="txtReceiptDate" runat="server" Value="dd/mm/yyyy"><FONT color="red">*</FONT></td>
																</tr>

                                                                  <!-- SiddheshG. | 09092025 | CDSL Nominee Circular start-->
                                                                <tr>
																	<td width="15%">
																		Reason For Delay
																	</td>
																	<td colspan="3">
																		<input class="InputText" id="txtDelayReason" style="WIDTH: 408px; HEIGHT: 20px" maxlength="100"
																			size="62" name="txtDelayReason" runat="server">
																	</td>
																</tr>

                                                                <!-- SiddheshG. | 09092025 | CDSL Nominee Circular End-->

                                                          
															</table>
														</td>
													</tr>
												</table>
											</td>
											<td>
												&nbsp;
											</td>
											<td valign="top">
												<table>
													<tr>
														<td id="SearchFields" valign="top" width="50%">
															<table id="searchFlds" bordercolor="#ffffff" cellspacing="0" cellpadding="0" border="1">
																<tr>
																	<td>
																		<table id="srch">
																			<asp:Label ID="Label2" runat="server" Width="334px" CssClass="PageTitle">Search Details</asp:Label>
																			<tr>
																				<td>
																					Account Status
																				</td>
																				<td colspan="3">
																					<select id="lstBOAcctStatus" style="WIDTH: 256px" name="lstBOAcctStatus" runat="server">
																						<option value="0" selected>ALL</option>
																						<option value="4">Request For Closure</option>
																						<option value="2">To Be Closed</option>
																						<option value="5">DP Approved Closure</option>
																						<option value="3">Closed</option>
																					</select>
																				</td>
																			</tr>
																			<tr>
																				<td>
																					Request Status
																				</td>
																				<td colspan="3">
																					<select id="lstRequestStatus" style="WIDTH: 256px" name="lstRequestStatus" runat="server">
																						<option value="0" selected>ALL</option>
																						<option value="1001">Captured At Bo</option>
																						<option value="1002">Released At Bo</option>
																						<option value="1003">Canceled At Bo</option>
																						<option value="1004">Exported To Cdas</option>
																						<option value="1006">Rejected By Cdas Import</option>
																						<option value="1007">Captured At Cdas</option>
																						<option value="1013">Rejected At Bo</option>
																					</select>
																				</td>
																			</tr>
																			<tr>
																				<td>
																					Client Id
																				</td>
																				<td>
																					<input class="InputText" id="txtFromClientDpId" style="WIDTH: 72px; HEIGHT: 20px" readonly
																						maxlength="8" size="6" name="txtFromClientDpId" runat="server">&nbsp;<input class="InputText" id="txtFromClientId" style="WIDTH: 80px; HEIGHT: 20px" maxlength="8"
																						onchange="addZerosToLeft(this);CopyTo(this.value,'txtToClientId');" size="8" name="txtFromClientId" runat="server">&nbsp;
																					<button class="InputButton" id="cmdSearchFromClientID" style="WIDTH: 20px; HEIGHT: 20px"
																						onclick="cmdSearchFromClientId_onclick();" name="cmdSearchFromClientID" runat="server"
																						type="button">...</button>
																				</td>
																				<td>
																					To
																				</td>
																				<td>
																					<input class="InputText" id="txtToClientDpId" style="WIDTH: 72px; HEIGHT: 20px" readonly
																						maxlength="8" onchange="addZerosToLeft(this)" size="6" name="txtToClientDpId" runat="server">&nbsp;
																						<input class="InputText" id="txtToClientId" style="WIDTH: 71px; HEIGHT: 20px" maxlength="8" size="6" name="txtToClientId" runat="server" onchange="addZerosToLeft(this);">&nbsp; 
                                                                                    <button class="InputButton" id="cmdSearchToClientID" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchToClientId_onclick();"
																						name="cmdSearchToClientID" runat="server" type="button">...</button>
																				</td>
																			</tr>
																			<tr>
																				<td>
																					Dp Int Ref No
																				</td>
																				<td>
																					<input class="InputText" id="txtSrDpIntRefNoFrom" style="WIDTH: 95px; HEIGHT: 20px" maxlength="12"
																						size="5" name="txtSrDpIntRefNoFrom" runat="server">
																				</td>
																				<td>
																					To
																				</td>
																				<td>
																					<input class="InputText" id="txtSrDpIntRefNoTo" style="WIDTH: 95px; HEIGHT: 20px" maxlength="12"
																						size="5" name="txtSrDpIntRefNoTo" runat="server">&nbsp;
																				</td>
																			</tr>
																			<tr>
																				<td>
																					Req Closure Date
																				</td>
																				<td>
																					<input class="InputText" id="txtSrReqClDateFrom" style="WIDTH: 95px; HEIGHT: 20px" maxlength="10"
																						size="5" value="dd/mm/yyyy" name="txtSrReqClDateFrom" runat="server">
																				</td>
																				<td>
																					To
																				</td>
																				<td>
																					<input class="InputText" id="txtSrReqClDateTo" style="WIDTH: 95px; HEIGHT: 20px" maxlength="10"
																						size="5" value="dd/mm/yyyy" name="txtSrReqClDateTo" runat="server">
																				</td>
																			</tr>
																			<tr>
																				<td>
																				</td>
																				<td colspan="3">
																					&nbsp;
																				</td>
																			</tr>
																			<tr>
																				<td align="right" colspan="4">&nbsp; <input class="InputButton" id="cmdSearch" style="WIDTH: 66px; HEIGHT: 20px" onclick="return validateSearch();"
																						type="submit" value="Search" name="cmdSearch" runat="server" accessKey="E"><input class="InputButton" id="cmdClearSearchDtls" style="WIDTH: 68px; HEIGHT: 20px" type="submit"
																						value="Clear" name="cmdClearSearchDtls" onclick="cmdClearSearchDtls_onClick()" accessKey="C">&nbsp;
																				</td>
																			</tr>
																			<tr>
																				<td style="HEIGHT: 18px" colspan="4">
																					<input class="inputButton" id="cmdFirst" style="DISPLAY: none; WIDTH: 20px; HEIGHT: 20px"
																						disabled type="submit" value="<<" name="cmdFirst" runat="server"><input class="inputButton" id="cmdPrev" style="DISPLAY: none; WIDTH: 20px; HEIGHT: 20px"
																						disabled type="submit" value="<" name="cmdPrev" runat="server"><asp:Label ID="lblPageDetails" runat="server"></asp:Label><input class="inputButton" id="cmdNext" style="DISPLAY: none; WIDTH: 20px; HEIGHT: 20px"
																						disabled type="submit" value=">" name="cmdNext" runat="server"><input class="inputButton" id="cmdLast" style="DISPLAY: none; WIDTH: 20px; HEIGHT: 20px"
																						disabled type="submit" value=">>" name="cmdLast" runat="server">
																					<asp:Label ID="lblTotalRecords" runat="server"></asp:Label>
																				</td>
																			</tr>
																			<tr>
																				<td colspan="4">
																					<input id="hdnLastPage" style="WIDTH: 8px; HEIGHT: 16px" type="hidden" size="1" name="hdnLastPage"
																						runat="server"><input id="hdnCurrentPage" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="hdnCurrentPage"
																						runat="server"><input id="hdnStatus" style="WIDTH: 8px;
                                                                                        HEIGHT: 16px" type="hidden" size="1" name="hdnLastPage" runat="server"><input id="hdnInstId" style="WIDTH: 8px; HEIGHT: 16px" type="hidden" size="1" name="hdnInstId"
																						runat="server"><input id="hdnRejectionCode" style="WIDTH: 8px; HEIGHT: 16px" type="hidden" size="1" name="hdnRejectionCode"
																						runat="server"><input id="hdnFormMode" style="WIDTH: 16px;
                                                                                                    HEIGHT: 19px" type="hidden" size="1" name="hdnFormMode" runat="server"><asp:Xml ID="XmlClosureRequest" runat="server" TransformSource="css/ClientRequest.xslt"></asp:Xml>
																				</td>
																			</tr>
																		</table>
																	</td>
																</tr>
															</table>
														</td>
													</tr>
												</table>
											</td>
										</tr>
									</tbody>
								</table>
								<table width="100%">
									<tr>
										<td align="right" width="55%">
											<input class="InputButton" id="cmdsave" style="WIDTH: 53px; HEIGHT: 18px" onclick="return cmdsave_onclick();"
												type="submit" value="Save" name="cmdsave" runat="server" accessKey="S"><input class="InputButton" id="cmdUpdate" onclick="return cmdsave_onclick();" type="submit"
												value="Update" name="cmdUpdate" runat="server" accessKey="U"><input class="InputButton" id="cmdSetReason" style="WIDTH: 81px;
                                                                                        HEIGHT: 18px" onclick="return cmdSetRejectionReason_onclick();" type="button" value="Set Reason" name="cmdSetReason"
												runat="server"><input class="InputButton" id="cmdReject" onclick="return validateClosureInfo('Reject');cmdReject_onclick();"
												type="submit" value="Reject" name="cmdReject" runat="server"><input class="InputButton" id="cmdRelease" style="WIDTH: 56px; HEIGHT: 18px" onclick="return validateClosureInfo('Release');"
												type="submit" value="Release" name="cmdRelease" runat="server" accessKey="L"><input class="InputButton" id="cmdCancel" onclick="return validateClosureInfo('Cancel');cmdReject_onclick();"
												type="submit" value="Cancel" name="cmdCancel" runat="server"><INPUT class="InputButton" id="cmdNew" style="WIDTH: 61px; HEIGHT: 18px" onclick="cmdnew_onclick();"
												type="button" value="New" name="cmdNew" runat="server" accessKey="N"><INPUT class="InputButton" id="cmdClear" style="WIDTH: 54px; HEIGHT: 18px" onclick="cmdClear_onClick();"
												type="button" value="Clear" accessKey="C"><INPUT id="hdnsave_status" style="WIDTH: 24px; HEIGHT: 19px" type="hidden" size="1" value="S"
												name="hdnsave_status" runat="server">
										</td>
										<td></td>
									</tr>
								</table>
							</td>
						</tr>
					</tbody>
				</table>
			</form>
		</div>
	</body>
</HTML>
