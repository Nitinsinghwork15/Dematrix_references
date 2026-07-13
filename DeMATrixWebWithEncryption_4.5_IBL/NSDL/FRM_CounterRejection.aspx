<%@ Page language="c#" Codebehind="FRM_CounterRejection.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.FRM_CounterRejection" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
  <HEAD>
		<title>InwardSlips</title>
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/tabsheet.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<script>

		function cmdSearchClient_OnClick()
		{ 
			var retVal; 
			retVal = window.showModalDialog("FrameBOClientHelpList.htm"); 
			if (retVal != null)
			{
				document.all("txtRequesterId").value=retVal.ClientId;
				document.all("txtClientName").value=retVal.FirstHolderName;
			}
			return;
		}
		
		function validateRelease()
		{
			var CsvID=document.getElementsByName("chkRelease");
			var i;
			var ischecked=false;
			
			for(i=0;i<CsvID.length;i++)
			{	
				if (CsvID.item(i).checked) 
					ischecked  = true ;	
			}
			
			if(ischecked==false)
			{
				alert ("Please select record(s) to Release");		 
				return false ;
			
			}
			return true; ;
		}
				
		function SelectAllReleaseCheckBoxes(Status)
		{	
			for(var i=0;i<document.all.length;i++)
			{
				var ele=document.all(i);
				if(ele.name=="chkRelease")
				{
					ele.checked=Status;
				}
			}
		}
	
		function InstCode_OnChage()
		{
			
			document.all("hdnInstructionCode").value=document.all("ddlInstCode").value;
			
			if((document.all("ddlInstCode").value == "A") ||  
			(document.all("ddlInstCode").value == "B") ||
			(document.all("ddlInstCode").value == "W") )
			{
				document.all("txtExecutionDate").value = "dd/mm/yyyy" ;
				document.all("txtExecutionDate").readOnly = true;
				document.all("txtNoOfCertificates").disabled=false;
				
			}
			else
			{
				document.all("txtExecutionDate").readOnly = false;
				document.all("txtExecutionDate").readOnly = false;
				document.all("txtNoOfCertificates").disabled=true;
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
		function optClient_Click(bFlag)
		{
			document.all("txtRequesterId").onkeypress = new Function ("eventHandler('NUMBER')") ; 
			document.all("txtRequesterId").maxLength = 8;
		}
		// added by jigar on 13-dec-2005
		function getSignatureClientId()
		{
			return document.all("txtRequesterId").value;
		}
		//end	
		function SetControlFocus(ctrl)
		{
		if(trim(document.all(ctrl.id).value).length==0)
			document.all(ctrl.id).value="";
		}
		
		function body_onload()
		{
			var businessdate = window.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;
			document.all("txtBusinessDate").value =  businessdate ;
			var txtSeries = document.all("txtSeries");
			
			document.all("txtNoOfCertificates").disabled=true;
			
			if(document.all("txtRecievedOnFrom").value=="" || document.all("txtRecievedOnFrom").value=="dd/mm/yyyy")
			{
					document.all("txtRecievedOnFrom").value=businessdate
			}

			if(document.all("txtRecievedOnTo").value=="" || document.all("txtRecievedOnTo").value=="dd/mm/yyyy")
			{
					document.all("txtRecievedOnTo").value=businessdate;
			}
						
			
			if(document.all("hdnInstructionCode").value=="")
				document.all("hdnInstructionCode").value=0;
			
			if(document.all("hdnRejectionCode").value=="")
			{
			    document.all("TxtRejCode").value=document.all("hdnRejectionCode").value;
			    document.all("hdnRejectionCode").value=0;
			    
			}
			else
			    document.all("TxtRejCode").value=document.all("hdnRejectionCode").value;

		}
		
		function cmdISINSrch_onclick()
		{
			var oArg = new Object();	
			oArg.AcctType = 'ACTIVE';
			var retVal = window.showModalDialog("FrameISINHelpList.htm",oArg); 
			if (retVal != null)
			{								
				document.getElementById("txtSearchISIN").value = retVal.Isin;	
			} 	
		}
		
		function cmdISINSearch_onclick()
		{
			var oArg = new Object();	
			oArg.AcctType = 'ACTIVE';
			var retVal = window.showModalDialog("FrameISINHelpList.htm",oArg); 
			if (retVal != null)
			{								
				document.getElementById("txtSrchISIN").value = retVal.Isin;	
				/*document.getElementById("txtISINShortName").value 
					= retVal.CompanyName + retVal.IsinShortName;			*/
			    document.all("hdnSrchISIN").value=retVal.Isin; 
			} 			
		
		}
		
		function cmdSearchISIN_onclick()
		{
			var retVal; 
			var oArg = new Object();	
			oArg.AcctType = 'ACTIVE';
			retVal = window.showModalDialog("FrameISINHelpList.htm",oArg); 
			if(retVal != null)
			{
				document.all("txtISIN").value=retVal.Isin;
				document.all("txtISINShortName").value = retVal.CompanyName +" [" + retVal.IsinShortName +"]";
			}
			return;
		}
	
		function cmdSetRejectionReason_onclick()
		{
			var rejectionReasonCode ; 		
			var retVal ; 				
			rejReasonCode  = document.all("hdnRejectionCode").value ;
	 
			if(document.all("txtInstType").style.visibility!="visible")
			  document.all("hdnInstructionCode").value=document.all("ddlInstCode").value
			
			var oArg = new Object();		 
			
			oArg.rejReasonCode  = rejReasonCode ;				
			oArg.InstructionCode  = document.all("hdnInstructionCode").value;
			
			var retVal = window.showModalDialog("../nsdl/Frame_INST_RejectionReason.htm",oArg,"dialogWidth:450px;dialogHeight:400px");			
			if(retVal == null)
			{	
				if(document.all("hdnRejectionCode").length!=0)
					document.all("hdnRejectionCode").value ="0";
				return;
			}
			else 
			{
				document.all("hdnRejectionCode").value = retVal;	
				document.all("TxtRejCode").value = retVal;												
				return ;
			}
		} 
	
		
	function validateEntry(cmdFlag) 
	{	
	var BusinessDate = window.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;
	var futureRecdOnErrFlag =0;
	 var sErrors="";

	if(cmdFlag=="SAVE" ||cmdFlag=="UPDATE" ||cmdFlag=="AUTHO")
	{
		
		if(document.all("hdnInstructionCode").value=="A")
		{
			if(document.all("txtNoOfCertificates").value=="" || document.all("txtNoOfCertificates").value=="0")
				sErrors =  sErrors + "\nPlease Enter No Of Certificates";
		}
		
		if(document.all("txtNoOfScript").value=="" || document.all("txtNoOfScript").value=="0")
				sErrors =  sErrors + "\nPlease Enter No Of Script";
		
		if(trim(document.all("txtISIN").value)!="" && trim(document.all("txtQuantity").value)=="")
			     sErrors =  sErrors + "\nMissing Quantity";
		
		if(trim(document.all("txtISIN").value)=="" && trim(document.all("txtQuantity").value)!="")
			     sErrors =  sErrors + "\nCan not accept Quantity if ISIN is not entered";
		
		if(trim(document.all("txtRequesterId").value)=="")
	 			 sErrors =  sErrors + "\nMissing Client Id";
	 	
	 	if(document.all("txtSlipNo").value=="")
	 	{
	 		sErrors =  sErrors + "\nInvalid Slip No";
	 	}   
	 	  
	 	if(trim(document.all("TxtRejCode").value)=="")
				 sErrors =  sErrors + "\nMissing Rejection Reason Code";
		
		 	/*
	 	if(document.all("txtSlipNo").value=="" && document.all("txtSlipSeries").value=="")
	 	{
	 		sErrors =  sErrors + "\nMissing Slip No";
	 	}   
	 
	    if(document.all("txtSlipNo").value=="" && document.all("txtSlipSeries").value!="")
	 	{
	 		sErrors =  sErrors + "\n Invalid Slip No";
	 	}   
		*/ 	
	}	
	else
	{ 
	
	/*if(document.all("txtRecievedOnTo").value <> "dd/mm/yyyy")
	 alert("sdsdssssdsdsd");
		if((document.all("txtRecievedOnFrom").value!="dd/mm/yyyy") && (document.all("txtRecievedOnTo").value=="dd/mm/yyyy"))
	 	      sErrors =  sErrors + "\nMissing To Date";
	 	
	 	if((document.all("txtRecievedOnTo").value!="dd/mm/yyyy") && (document.all("txtRecievedOnFrom").value=="dd/mm/yyyy"))
	 	      sErrors =  sErrors + "\nMissing From Date";
	 	 */
	 	 
	 	  if(!(isDate(document.all("txtRecievedOnFrom").value,"dd/mm/yyyy")&& isDate(document.all("txtRecievedOnTo").value,"dd/mm/yyyy")))
		 {
		         sErrors =  sErrors + "\nEnter Valid Dates";
		 }
		 else
	 		if(!compareDates(document.all("txtRecievedOnFrom").value,document.all("txtRecievedOnTo").value))
				sErrors =  sErrors + "To date must be greater than from date";
	
	}		

		if(sErrors == "")
		{
			return true;
		}
		else
		{
			alert(sErrors);
			if(futureRecdOnErrFlag == 1 && cmdFlag=="SAVE")
			{
				RecdOnDateTime = document.all("txtReceivedOn").value;
				RecdOnDateTime = RecdOnDateTime.replace(RecdOnDateTime.substring(0,11),'');
				document.all("txtReceivedOn").value =  BusinessDate  + ' ' + RecdOnDateTime;
			}
			return false;
		}
	}


	function cmdNew_Click()
	{
		var businessdate = window.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;
		document.all("txtRequesterId").value  ="";
	    document.all("txtRejectionID").value  ="";

		document.all("txtInstType").value='';
		document.all("txtInstType").style.display="none";
		document.all("txtInstType").style.visibility="hidden";
		
		document.all("ddlInstCode").style.visibility="visible";
		document.all("ddlInstCode").style.display="block";
		 
		document.all("ddlInstCode").selectedIndex=0; 
		document.all("txtBusinessDate").value=businessdate;
		document.all("txtSlipNo").value=""; 
		document.all("txtSlipSeries").value=""; 
		document.all("TxtRejCode").value="";
		document.all("TxtRemarks").value=""; 
	    document.all("txtISIN").value=""; 
	    document.all("txtQuantity").value="";   
		document.all("txtClientName").value=""; 
	    document.all("txtISINShortName").value="";  
	    document.all("txtRejReasonDesc").value=""; 
		 
		document.all("cmdSave").disabled=false;

		document.all("cmdUpdate").disabled="disabled";
		document.all("cmdDelete").disabled="disabled";
		document.all("cmdAuthorized").disabled="disabled";
		
		document.all("cmdDelete").disabled="disabled";
		document.all("cmdUpdate").disabled="disabled";
		document.all("txtClientName").value="";
		document.all("txtISINShortName").value="";
		document.all("TxtRejCode").value="";
		document.all("txtNoOfCertificates").value="";   
		document.all("chkBillable").checked= true;
		document.all("divErrors").InnerHtml="";
		document.all("divErrors").style["display"] ="none"; 
		
	}

function addhandlers(f)
 {
      for(var i = 0; i < f.length; i++)
      {
         var e = f[i];      
            
        // Dates        
        if (e.name == "txtRecievedOnFrom" ||
			e.name == "txtRecievedOnTo" ||
			e.name == "txtExecutionDate" )
			{   
				e.onkeydown = new Function("date_onkeydown();");			
			}        
        // numbers  
         
        else if (e.name == "txtSlipNo" || e.name == "txtSrchSlipNo" || e.name == "txtRequesterId" ||e.name == "txtSearchRequesterId"||e.name == "txtNoOfCertificates"||e.name == "txtNoOfScript")
        {        
			e.onkeypress = new Function ("eventHandler('NUMBER')") ;	
        }
        else if (e.name == "txtQuantity") 
		{
					e.onkeypress = new Function ("eventHandler('QUANTITY')");	
		} 
    	else if (e.name == "txtSlipSeries") 
		{
					e.onkeypress = new Function ("eventHandler('SLIP')");	
		}
		else if (e.name == "txtSrchSlipSr") 
		{
					e.onkeypress = new Function ("eventHandler('SLIP')");	
		}
		else if (e.name == "txtISIN") 
		{
					e.onkeypress = new Function ("eventHandler('SLIP')");	
		}
	}		      
		 return true ;
}
	/////
	
		function cmdDelete_OnClick()
		{
			var RetVal = confirm("Are you sure, you want to delete an entry");
			return RetVal;
		}
			
		function txtRequesterId_onChange()
		{
			document.all("txtClientName").value="";
			GET_DECRIPTION_FOR_CODE('PledgeInit','HOLDER',document.all("txtRequesterId").value,'txtClientName,null,null')
		}
		function txtISIN_onChange()
		{
			document.all("txtISINShortName").value="";	
			GET_DECRIPTION_FOR_CODE('PledgeInit','ISIN',document.all("txtISIN").value,'txtISINShortName,');
		}
		function GetClient_ID()
		{
			if(document.all('txtSlipNo').value=="")
				return;
			var ValueCSV = document.all('ddlInstCode').value+','+document.all('txtSlipSeries').value+','+ document.all('txtSlipNo').value;
			GET_DECRIPTION_FOR_CODE('GETNWARDSLIPSCLIENT','GETINWARDCLIENT',ValueCSV,'txtRequesterId');
			txtRequesterId_onChange();
		}
		
		</script>
		<!--<script language="javascript" id="clientEventHandlersJS"></script>-->
  </HEAD>
	<body language="javascript" onload="InitializeMenuArea();body_onload();addhandlers(document.all)">
		<DIV style="Z-INDEX: 1; POSITION: absolute; WIDTH: 95%; VISIBILITY: visible; TOP: 10px; LEFT: 40px">
			<form id="InwardSlips" method="post" runat="server">
				<TABLE id="Table2" style="WIDTH: 100%" cellSpacing="0" cellPadding="0" align="center" border="0">
					<TR>
						<TD align="left"><asp:label id="lblTitle" runat="server" Width="413px" Font-Bold="True" Font-Size="X-Small"
								CssClass="pageTitle"> Counter Rejection</asp:label></TD>
					</TR>
					<TR>
						<TD align="left"><asp:label id="lblMessage" runat="server" Width="330px" ForeColor="Red">Label</asp:label></TD>
					</TR>
					<TR>
						<td>
							<table style="BORDER-BOTTOM: 1px solid; BORDER-LEFT: 1px solid; WIDTH: 100%; BORDER-TOP: 1px solid; BORDER-RIGHT: 1px solid"
								borderColor="black">
								<tr>
									<td>
										<TABLE id="Table4" style="BORDER-BOTTOM: 1px solid; BORDER-LEFT: 1px solid; WIDTH: 100%; BORDER-TOP: 1px solid; BORDER-RIGHT: 1px solid"
											cellSpacing="0" cellPadding="1" width="100%" border="1">
											<TBODY>
												<TR>
													<TD id="lblID" style="HEIGHT: 23px">Instruction Type&nbsp;</TD>
													<TD style="HEIGHT: 23px"><INPUT class="InputText" id="txtInstType" style="WIDTH: 182px; DISPLAY: none; HEIGHT: 20px; VISIBILITY: hidden"
															disabled readOnly size="25" name="Text1" runat="server"><SELECT id="ddlInstCode" onchange="InstCode_OnChage();" name="ddlInstCode" runat="server"></SELECT></TD>
													<TD style="WIDTH: 99px; HEIGHT: 23px">Execution Date</TD>
													<TD style="WIDTH: 227px; HEIGHT: 23px"><INPUT class="InputText" id="txtExecutionDate" style="WIDTH: 81px; HEIGHT: 20px" maxLength="10"
															size="8" value="dd/mm/yyyy" name="txtExecutionDate" runat="server"></TD>
												</TR>
												<TR>
													<TD style="HEIGHT: 25px">Business Date</TD>
													<TD style="HEIGHT: 25px"><INPUT class="InputText" id="txtBusinessDate" style="WIDTH: 81px; HEIGHT: 20px" maxLength="10"
															size="8" value="dd/mm/yyyy" name="txtBusinessDate" runat="server"></TD>
													<TD style="WIDTH: 99px; HEIGHT: 25px">Slip No.</TD>
													<TD style="WIDTH: 227px; HEIGHT: 25px"><INPUT class="InputText" id="txtSlipSeries" style="WIDTH: 61px; HEIGHT: 20px" tabIndex="0"
															maxLength="8" size="4" name="txtSlipSeries" runat="server">&nbsp;<INPUT class="inputText" id="txtSlipNo" onblur="GetClient_ID();" style="WIDTH: 108px; HEIGHT: 20px"
															maxLength="18" size="12" name="txtSlipNo" runat="server">&nbsp;<span style="COLOR: red">*</span></TD>
												</TR>
												<TR>
													<TD style="HEIGHT: 24px">Client ID</TD>
													<TD style="HEIGHT: 24px" colSpan="3"><INPUT class="InputText" id="txtRequesterId" style="WIDTH: 96px; HEIGHT: 20px" maxLength="8"
															onchange="txtRequesterId_onChange();" size="10" name="txtRequesterId" runat="server">&nbsp;<BUTTON class="InputButton" id="cmdSearchClient" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchClient_OnClick();"
															tabIndex="5" runat="server" value="Save">...</BUTTON>&nbsp;<INPUT class="InputText" id="txtClientName" style="WIDTH: 576px; HEIGHT: 20px" tabIndex="-1"
															readOnly maxLength="0" size="90" name="txtClientName" runat="server" Width="271" Height="20">&nbsp;<span style="COLOR: red">*</span></TD>
												</TR>
												<TR>
													<TD style="HEIGHT: 24px">ISIN</TD>
													<TD style="HEIGHT: 24px" colSpan="3"><INPUT class="InputText" id="txtISIN" onblur="txtISIN_onChange();" style="WIDTH: 96px; HEIGHT: 20px"
															tabIndex="0" maxLength="12" size="10" name="txtISIN" runat="server">&nbsp;<BUTTON class="InputButton" id="cmdSearchISIN" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchISIN_onclick()"
															tabIndex="0" name="cmd" runat="server" value="...">...</BUTTON>&nbsp;<INPUT class="InputText" id="txtISINShortName" style="WIDTH: 576px; HEIGHT: 20px" tabIndex="0"
															maxLength="254" size="90" name="txtISINShortName" runat="server"></TD>
												</TR>
												<TR>
													<TD style="HEIGHT: 24px">No. Of Scripts</TD>
													<TD style="HEIGHT: 24px"><INPUT class="inputText" id="txtNoOfScript" style="HEIGHT: 20px" maxLength="8" size="8"
															value="1" name="txtNoOfScript" runat="server" DESIGNTIMEDRAGDROP="350"></TD>
													<TD style="WIDTH: 99px; HEIGHT: 24px">No. Of Certificates</TD>
													<TD style="WIDTH: 227px; HEIGHT: 24px" align="left"><INPUT class="inputText" id="txtNoOfCertificates" style="HEIGHT: 20px" maxLength="8" size="8"
															name="txtNoOfCertificates" runat="server" DESIGNTIMEDRAGDROP="350"></TD>
												</TR>
												<TR>
													<TD>Quantity</TD>
													<TD style="WIDTH: 438px"><INPUT class="inputText" id="txtQuantity" style="WIDTH: 104px; HEIGHT: 20px" maxLength="12"
															size="12" name="txtQuantity" runat="server" DESIGNTIMEDRAGDROP="350">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
													</TD>
													<TD style="WIDTH: 99px">Rejection Reason</TD>
													<TD><INPUT class="InputText" id="TxtRejCode" style="WIDTH: 85px; HEIGHT: 20px" disabled tabIndex="0"
															maxLength="8" size="8" name="TxtRejCode" runat="server">&nbsp;<INPUT class="inputButton" id="cmdSetRejectionReason" style="WIDTH: 102px; HEIGHT: 20px"
															onclick="return cmdSetRejectionReason_onclick();" type="button" value="Set/View Reason" name="cmdSetRejectionReason" runat="server">&nbsp;<span style="COLOR: red">*</span></TD>
												</TR>
												<TR>
													<TD style="HEIGHT: 15px">Remarks</TD>
													<TD style="WIDTH: 438px; HEIGHT: 15px"><INPUT class="InputText" id="TxtRemarks" style="WIDTH: 360px; HEIGHT: 20px" tabIndex="0"
															maxLength="254" size="54" name="TxtRemarks" runat="server"></TD>
													<TD vAlign="top" align="left" rowSpan="2">Rej Description
													</TD>
													<TD vAlign="top" align="left" colSpan="2" rowSpan="2"><INPUT class="InputText" id="txtRejReasonDesc" style="WIDTH: 286px; HEIGHT: 45px; OVERFLOW: auto"
															size="42" name="txtRejReasonDesc" readOnly>
													</TD>
												</TR>
												<TR>
													<TD><asp:label id="Label2" runat="server">ID</asp:label></TD>
													<TD><INPUT class="inputtext" id="txtRejectionID" style="WIDTH: 80px; HEIGHT: 20px" disabled name="txtRejectionID" runat="server"></TD>
												</TR>
												<TR>
													<TD>Is Billable</TD>
													<!--<TD>&nbsp;&nbsp;</TD>-->
													<TD align="left" colSpan="5"><INPUT id="chkBillable" type="checkbox" runat="server" name="chkBillable" CHECKED>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<INPUT id="hdnCurrUserID" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="hdnCurrUserID"
															runat="server"><INPUT id="hdnISIN" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="hdnId"
															runat="server"><INPUT id="hdnId" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="hdnId"
															runat="server"><INPUT id="Hidden1" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="hdnInstructionCode"
															runat="server"> <INPUT id="hdnInstructionCode" style="WIDTH: 14px; HEIGHT: 19px" type="hidden" size="1"
															name="hdnInstructionCode" runat="server"> <INPUT id="hdnRejectionCode" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="hdnRejectionCode"
															runat="server"> <INPUT id="hdnRequestId" style="WIDTH: 14px; HEIGHT: 19px" type="hidden" size="1" name="Hidden1"
															runat="server">&nbsp;&nbsp;&nbsp;&nbsp;
															<INPUT class="inputbutton" id="CmdNew" style="WIDTH: 80px; HEIGHT: 20px" accessKey="N"
															onclick="cmdNew_Click()" type="button" value="New">
															<INPUT class="InputButton" id="cmdSave" style="WIDTH: 80px; HEIGHT: 20px" accessKey="S"
															onclick="return validateEntry('SAVE');" type="submit" value="Save" name="cmdSave" runat="server">
														<INPUT class="inputbutton" id="cmdUpdate" style="WIDTH: 80px; HEIGHT: 20px" accessKey="U"
															onclick="return validateEntry('UPDATE')" type="submit" value="Update" name="Submit1"
															runat="server"> <INPUT class="inputbutton" id="cmdDelete" style="WIDTH: 80px; HEIGHT: 20px" accessKey="D"
															onclick="return cmdDelete_OnClick()" type="submit" value="Delete" name="cmdDelete" runat="server">&nbsp; <INPUT id="hdnTimeStamp" style="WIDTH: 17px; HEIGHT: 19px" type="hidden" size="1" name="hdnTimeStamp"
															runat="server" width="0px"></TD>
												</TR>
												<TR>
													<TD><INPUT id="hdnSrchISIN" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="hdnId"
															runat="server"></TD>
													<TD align="right" colSpan="5"></TD>
												</TR>
											</TBODY>
										</TABLE>
									</td>
								</tr>
							</table>
							<asp:label id="Label1" runat="server" Width="413px" Font-Bold="True" Font-Size="X-Small" CssClass="pageTitle">  View  Rejected Slips</asp:label>
							<TABLE id="txtRejID" style="BORDER-BOTTOM: 1px solid; BORDER-LEFT: 1px solid; WIDTH: 100%; BORDER-TOP: 1px solid; BORDER-RIGHT: 1px solid"
								borderColor="black">
								<TR>
									<TD align="right">
										<TABLE id="Table3" style="BORDER-BOTTOM: 1px solid; BORDER-LEFT: 1px solid; WIDTH: 100%; BORDER-TOP: 1px solid; BORDER-RIGHT: 1px solid"
											cellSpacing="0" cellPadding="0" width="604" border="1">
											<TR>
												<TD style="HEIGHT: 20px">Instruction&nbsp;Type&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
													<asp:dropdownlist id="ddlInstCodeSearch" runat="server"></asp:dropdownlist></TD>
												<TD style="HEIGHT: 20px">Slip No.&nbsp; <INPUT class="InputText" id="txtSrchSlipSr" style="WIDTH: 61px; HEIGHT: 20px" tabIndex="0"
														maxLength="8" size="4" name="txtSlipNo" runat="server"> <INPUT class="inputText" id="txtSrchSlipNo" style="WIDTH: 108px; HEIGHT: 20px" maxLength="18"
														size="12" name="txtSlipNo" runat="server">&nbsp;</TD>
											</TR>
											<TR>
												<TD style="HEIGHT: 21px">Client&nbsp;ID&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
													<INPUT class="InputText" id="txtSearchRequesterId" style="WIDTH: 107px; HEIGHT: 20px" maxLength="8"
														size="8" name="txtSearchRequesterId" runat="server">&nbsp;</TD>
												<TD style="HEIGHT: 21px" align="left">ISIN&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; <INPUT class="InputText" id="txtSearchISIN" style="WIDTH: 107px; HEIGHT: 20px" maxLength="12"
														size="8" name="txtSearchISIN" runat="server">&nbsp;<BUTTON class="InputButton" id="cmdIsinSrch" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdISINSrch_onclick()"
														tabIndex="0" name="cmdIsinSrch" value="...">...</BUTTON></TD>
											</TR>
											<TR>
												<TD>Recvd.&nbsp;Date From&nbsp;&nbsp;&nbsp; <INPUT class="InputText" id="txtRecievedOnFrom" style="WIDTH: 81px; HEIGHT: 20px" maxLength="10"
														size="8" value="dd/mm/yyyy" name="Text1" runat="server">&nbsp;To <INPUT class="InputText" id="txtRecievedOnTo" style="WIDTH: 82px; HEIGHT: 20px" maxLength="10"
														size="8" value="dd/mm/yyyy" name="Text2" runat="server"></TD>
												<TD align="left" colSpan="2">Status&nbsp;&nbsp;
													<SELECT id="lstsStatus" style="WIDTH: 136px" tabIndex="12" name="lstStatus" runat="server">
														<OPTION value="ALL" selected>ALL</OPTION>
														<OPTION value="C">Captured</OPTION>
														<OPTION value="R">Released</OPTION>
													</SELECT>&nbsp;&nbsp;</TD>
											</TR>
											<TR>
												<TD></TD>
												<TD align="right" colSpan="2">&nbsp;<INPUT class="inputbutton" id="cmdSearch" style="WIDTH: 80px; HEIGHT: 20px" accessKey="E"
														onclick="return validateEntry('Search');" type="submit" value="Search" name="cmdSearch" runat="server"></TD>
											</TR>
											<TR>
												<TD colSpan="2" style="HEIGHT: 17px"><asp:button accessKey="{" runat="server" CssClass="InputButton" Width="24px" Height="18px" Text="<<"  id=cmdFirst></asp:button>&nbsp;<asp:button id="CmdPrev" accessKey="<" runat="server" Width="24px" CssClass="Inputbutton" Height="18px"
														Text="<" CausesValidation="False"></asp:button>Page
													<asp:label id="currentpg" runat="server" Width="21px">1</asp:label>&nbsp;of&nbsp;
													<asp:label id="TotalPg" runat="server" Width="23px">1</asp:label>&nbsp;&nbsp;
													<asp:button id="cmdNext" accessKey=">" runat="server" Width="26px" CssClass="Inputbutton" Height="18px"
														Text=">" CausesValidation="False"></asp:button>
														<asp:button accessKey="}" runat="server" CssClass="InputButton" Width="23px" Height="18px" Text=">>" CausesValidation="False" id=cmdLast></asp:button></TD>
											</TR>
											<TR>
												<TD colSpan="2"><asp:xml id="xmlCounterRejection" runat="server" TransformSource="css/CounterRejection.xslt"></asp:xml></TD>
											</TR>
											<TR>
												<TD align="right" colSpan="2"></TD>
											</TR>
										</TABLE>
										<INPUT class="inputbutton" id="cmdAuthorized" style="WIDTH: 80px; HEIGHT: 20px" accessKey="L"
											onclick="return validateRelease();" type="submit" value="Authorize" name="cmdAuthorized"
											runat="server">
									</TD>
								</TR>
							</TABLE>
						</td>
					</TR>
				</TABLE>
			</form>
		</DIV>
		<div id="DivToggleErros" style="Z-INDEX: 102; POSITION: absolute; BACKGROUND-COLOR: #ffffcc; DISPLAY: none; COLOR: #ff0033; TOP: 5px; LEFT: 500px"
			runat="server"><span id="s1" style="BACKGROUND-COLOR: gainsboro; CURSOR: hand" onclick="HideErrors();"
				runat="server">Hide Errors</span>
		</div>
		<div id="divErrors" style="Z-INDEX: 102; POSITION: absolute; BACKGROUND-COLOR: gainsboro; WIDTH: 35%; HEIGHT: 0%; COLOR: #ff0000; TOP: 18px; LEFT: 500px"
			runat="server"></SPAN></div>
	</body>
</HTML>
