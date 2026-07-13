<%@ Page language="c#" Codebehind="FRM_CounterRejection.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.FRM_CounterRejection" %>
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
		<SCRIPT language="Javascript" src="scripts/tabsheet.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<script>
		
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
			return true; 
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
		
		function cmdSearchISIN_Onclick()
		{
			var retVal; 
			var oArg = new Object();	
			oArg.AcctType = 'ACTIVE';
			retVal = window.showModalDialog("FrameISINHelpList.htm",oArg); 
			if (retVal != null)
			{
				document.all("txtISIN").value=retVal.Isin;
				document.all("hdnISIN").value=retVal.Isin;
			}
			return;
		}
		
		function getSignatureClientId()
		{
			if(document.all("txtRequesterId").value=="")
			{
				return "";	
			}
			return document.all("txtDpId").value+document.all("txtRequesterId").value;
		}
		//end	
		function SetControlFocus(ctrl)
		{
		if(trim(document.all(ctrl.id).value).length==0)
			document.all(ctrl.id).value="";
		}
		
		function body_onload()
		{
			InstCode_OnChage();
			var businessdate = window.parent.frames("Header").document.all('lblCDSLBusinessDate').innerText;
			
			var mDpId = window.parent.frames("Header").document.all('lblCDSLDpId').innerText;
			//document.all("txtNoOfCertificates").disabled=true;
			
			if(document.all("txtRecievedOnFrom").value=="" || document.all("txtRecievedOnFrom").value=="dd/mm/yyyy")
			{
					document.all("txtRecievedOnFrom").value=businessdate
			}

			if(document.all("txtRecievedOnTo").value=="" || document.all("txtRecievedOnTo").value=="dd/mm/yyyy")
			{
					document.all("txtRecievedOnTo").value=businessdate;
			}
			
			document.all("txtDpId").value = mDpId;
			document.all("txtSrchDPID").value = mDpId;
			
			document.all("hdnDPID").value = mDpId; 
			document.all("hdnSrchDPID").value = mDpId; 
			
			document.all("txtBusinessDate").value =  businessdate ;
			var txtSeries = document.all("txtSeries");
			
			if(document.all("hdnInstructionCode").value=="")
				document.all("hdnInstructionCode").value=0;
			if(document.all("hdnRejectionCode").value=="")
			{
			    document.all("TxtRejCode").value=document.all("hdnRejectionCode").value;
			    document.all("hdnRejectionCode").value=0;
			    
			}
			else
			    document.all("TxtRejCode").value=document.all("hdnRejectionCode").value;
			
			/*document.all("txtISIN").value="";
			document.all("txtSlipNo").value="";
			document.all("txtSlipSeries").value="";
			document.all("TxtQuantity").value="";
			document.all("hdnRejectionCode").value="";
			document.all("txtRejID").value="";
			document.all("txtRequesterId").value="";
			document.all("ddlInstCode").selectedIndex=0;
			document.all("TxtRemarks").value="";  */
			
			if(document.all("optSrchClient").checked==true)
			{
				optSrchClient_Click();
			}
			else
			    optSrchPOA_Click();
			if(document.all("optClient").checked==true)
			{
				optClient_Click(); 
				//optSrchClient_Click();
				//document.all("optSrchClient").checked=true;
				
			}
			else
			{
			    optPOA_Click();
			   // document.all("optSrchPOA").checked=true
			    //optSrchPOA_Click();
			}
		}


		function cmdClientSearch_onClick()
		{
			var retVal; 
			var oArg = new Object();
		
			retVal = window.showModalDialog("FrameBOClientHelpList.htm",oArg); 
			if(retVal != null)
			{ 
				document.all("txtSrchDPID").value=retVal.ClientId.substring(0,8);
				document.all("txtSearchRequesterId").value=retVal.ClientId.substring(8,16);
				document.all("hdnSrchDPID").value = retVal.ClientId.substring(0,8);
			}
		}
		
		function cmdSearchClient_onClick()
		{
		
			var retVal; 
			var oArg = new Object();
			//oArg.AcctType="CM";

			retVal = window.showModalDialog("FrameBOClientHelpList.htm",oArg); 
			if(retVal != null)
			{
				document.all("txtDpId").value=retVal.ClientId.substring(0,8);
				document.all("txtRequesterId").value=retVal.ClientId.substring(8,16);
				document.all("hdnDPID").value = retVal.ClientId.substring(0,8);
			}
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
			
			
			var retVal = window.showModalDialog("../cdsl/Frame_INST_RejectionReason.htm",oArg,"dialogWidth:450px;dialogHeight:400px");			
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
	
	function ValidateSrchentry()
	{    
		 var sErrors="";
	 	 var sFromDate = document.all("txtRecievedOnFrom").value;
		 var sToDate = document.all("txtRecievedOnTo").value;
		 
		 if(!(isDate(sFromDate,"dd/mm/yyyy")&& isDate(sToDate,"dd/mm/yyyy")))
		 {
		        sErrors =  sErrors + "\nEnter Valid Dates";
		 }
		 else
		 {
		   if(! compareDates(sFromDate,sToDate))
				 sErrors =  sErrors + "To date must be greater than from date";
		 }		 
		
		
		
		if(sErrors == "")
		{		 
			return true;
		}
		else
		{
			alert(sErrors);		
			return false;
		}
		
	}
	
		
	function validateEntry(cmdFlag) 
	{	
	 var BusinessDate = window.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;
	 var futureRecdOnErrFlag =0;
	 var sErrors="";
	if(cmdFlag=="SAVE" ||cmdFlag=="UPDATE" || cmdFlag=="Autho")
	{
		if(cmdFlag=="SAVE")
		 {  
		   document.all("hdnSave").value="1";  
		   document.all("hdnUpdate").value="0";  
		 }
		 
		 if(cmdFlag=="UPDATE")
		 {  
		   document.all("hdnSave").value="0";  
		   document.all("hdnUpdate").value="1";  
		 }
		
		if(cmdFlag=="SAVE")
		 { 
			if(document.all("ddlInstCode").value=="A")
			{
				if(document.all("txtNoOfCertificates").value=="" || document.all("txtNoOfCertificates").value=="0")
					sErrors =  sErrors + "\nPlease Enter No Of Certificates";
			}
		}
		else
		{
			if(document.all("hdnInstructionCode").value=="A")
			{
				if(document.all("txtNoOfCertificates").value=="" || document.all("txtNoOfCertificates").value=="0")
					sErrors =  sErrors + "\nPlease Enter No Of Certificates";
			}
		}
		
		if(document.all("txtNoOfScript").value=="" || document.all("txtNoOfScript").value=="0")
				sErrors =  sErrors + "\nPlease Enter No Of Script";


		if(trim(document.all("txtISIN").value)!="" && trim(document.all("TxtQuantity").value)=="")
			     sErrors =  sErrors + "\nMissing Quantity";
	
		//if(trim(document.all("txtISIN").value)=="" && trim(document.all("TxtQuantity").value)!="")
		//	     sErrors =  sErrors + "\nMissing ISIN";
		if(document.all("optClient").checked)
		{	     
			if(trim(document.all("txtRequesterId").value)=="")
	 			 sErrors =  sErrors + "\nMissing Client Id";
	 	}
	 	if(document.all("optPOA").checked)
		{	     
			if(trim(document.all("txtPOAIds").value)=="")
	 			 sErrors =  sErrors + "\nMissing POA Id";
	 	}
	 	
	 	if(document.all("txtSlipNo").value=="")
	 			 sErrors =  sErrors + "\n Invalid Slip No";
	 	  
	 	if(trim(document.all("TxtRejCode").value)=="")
				 sErrors =  sErrors + "\nMissing Rejection Reason Code";
	}	
	
		if(sErrors == "")
		{		 
			return true;
		}
		else
		{
			alert(sErrors);		
			return false;
		}
	}


	function cmdNew_Click()
	{
		
		var businessdate = window.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;
		document.all("txtRequesterId").value  ="";
	    document.all("txtRejectionID").value  ="";

		document.all("ddlInstCode").selectedIndex=0; 
		document.all("txtInstType").value='';
		document.all("txtInstType").style.display="none";
		document.all("txtInstType").style.visibility="hidden";
		
		document.all("ddlInstCode").style.visibility="visible";
		document.all("ddlInstCode").style.display="block";
		document.all("txtISIN").value  ="";
		document.all("TxtQuantity").value  ="";
		
		document.all("txtBusinessDate").value=businessdate;
		document.all("txtSlipNo").value=""; 
		document.all("txtSlipSeries").value=""; 
		document.all("TxtRejCode").value="";
		document.all("TxtRemarks").value=""; 
		document.all("hdnRejectionCode").value="0"; 
		 
		document.all("cmdSave").disabled=false;

		document.all("cmdUpdate").disabled="disabled";
		document.all("cmdDelete").disabled="disabled";
		document.all("cmdAuthorized").disabled="disabled";
		
		document.all("cmdDelete").disabled="disabled";
		document.all("cmdUpdate").disabled="disabled";
		
		document.all("txtNoOfCertificates").disabled=false;
		document.all("txtNoOfCertificates").value=""; 
		document.all("txtNoOfScript").value=""; 
		document.all("txtExecutionDate").value="dd/mm/yyyy"; 
		 
	}

function addhandlers(f)
 {
      for(var i = 0; i < f.length; i++)
      {
         var e = f[i];      
            
        // Dates        
        if (e.name == "txtRecievedOnFrom" ||
			e.name == "txtRecievedOnTo"  ||
			e.name == "txtExecutionDate" )
			{   
				e.onkeydown = new Function("date_onkeydown();");			
			}        
        // numbers  
        
        else if (e.name == "txtSlipNo" || e.name == "txtSrchSlipNo" || e.name == "txtRequesterId" ||e.name == "txtSearchRequesterId" ||e.name == "txtNoOfCertificates" ||e.name == "txtNoOfScript")
        {        
			e.onkeypress = new Function ("eventHandler('NUMBER')") ;	
        }
        else if (e.name == "TxtQuantity") 
		{
					e.onkeypress = new Function ("eventHandler('QUANTITY')");	
		} 
		else if (e.name == "txtISIN") 
		{
					e.onkeypress = new Function ("eventHandler('SLIP')");	
		} 
		else if (e.name == "txtSlipSeries") 
		{
					e.onkeypress = new Function ("eventHandler('SLIP')");	
		} 
    	else if (e.name == "txtSrchSlipSr") 
		{
					e.onkeypress = new Function ("eventHandler('SLIP')");	
		}
		/*else if (e.name == "txtSrchISIN") 
		{
					e.onkeypress = new Function ("eventHandler('ISIN')");	
		}	     */
	}		      
		 return true ;
}
	/////
	
			function cmdDelete_OnClick()
			{
				document.all("hdnDelete").value="1";  
				var RetVal = confirm("Are you sure, you want to delete an entry");
				return RetVal;
			}
			function ShowPOAList()
			{ 
				var URL="../cdsl/POAHelpList.aspx?MODE=Show";
				var retVal =window.showModalDialog(URL);
				if (retVal != null)
				{				
					document.getElementById("txtPOAId").value =retVal.SchemeCode;
				}
			}
		 function optSrchClient_Click()
		 {
			if(document.all("optSrchClient").checked==true)
			 {	
				document.all("ClientRow").style.display="inline";
				document.all("POARow").style.display="NONE";
				document.all("txtPOAId").value="";
			} 
		}
		 function optSrchPOA_Click()
		 {
			if(document.all("optSrchPOA").checked==true)
			 {	
				document.all("ClientRow").style.display="none";
				document.all("POARow").style.display="inline";
				//document.all("txtSrchDPID").value="";
				document.all("txtSearchRequesterId").value="";
			} 
		}
		
		 function optClient_Click()
		 {
			if(document.all("optClient").checked==true)
			{	
				document.all("TRClient").style.display="inline";
				document.all("TRPOA").style.display="NONE";
				document.all("txtPOAIds").value="";
			} 
		}
		function optPOA_Click()
		{
			if(document.all("optPOA").checked==true)
			 {	
				document.all("TRClient").style.display="none";
				document.all("TRPOA").style.display="inline";
				//document.all("txtDpId").value="";
				document.all("txtRequesterId").value="";
			} 
		}
		
		function cmdSrchPOAList_Click()
		{ 
			/*var URL="../cdsl/POAHelpList.aspx?MODE=Show";
			var retVal =window.showModalDialog(URL);
			if (retVal != null)
			{				
				document.getElementById("txtPOAIds").value =retVal.SchemeCode;
			}*/
			
			var retVal; 
			retVal = window.showModalDialog("FramePOAHelpList.htm"); 
			if(retVal == null)
				{
					return;
				}	 
			document.all("txtPOAIds").value=retVal.SchemeCode;
		}
		
		</script>
		<!--<script language="javascript" id="clientEventHandlersJS"></script>-->
	</HEAD>
	<body language="javascript" onload="InitializeMenuArea();body_onload();addhandlers(document.all)">
		<DIV style="Z-INDEX: 1; LEFT: 32px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 10px">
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
							<table style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; WIDTH: 100%; BORDER-BOTTOM: 1px solid"
								borderColor="black">
								<tr>
									<td>
										<TABLE id="Table4" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; WIDTH: 100%; BORDER-BOTTOM: 1px solid"
											cellSpacing="0" cellPadding="1" width="100%" border="1">
											<TBODY>
												<TR>
													<TD id="lblID" width="20%">Instruction Type</TD>
													<TD style="WIDTH: 230px; HEIGHT: 18px"><INPUT class="InputText" id="txtInstType" style="DISPLAY: none; VISIBILITY: hidden; WIDTH: 182px; HEIGHT: 20px"
															disabled readOnly type="text" size="25" name="Text1" runat="server"><SELECT id="ddlInstCode" onchange="InstCode_OnChage();" name="ddlInstCode" runat="server"></SELECT>
													</TD>
													<TD width="15%">Execution Date</TD>
													<TD><INPUT class="InputText" id="txtExecutionDate" style="WIDTH: 81px; HEIGHT: 20px" type="text"
															maxLength="10" size="8" value="dd/mm/yyyy" name="txtExecutionDate" runat="server"></TD>
													<TD style="WIDTH: 22px; HEIGHT: 18px"></TD>
												</TR>
												<TR>
													<TD style="HEIGHT: 25px">Business Date</TD>
													<TD style="WIDTH: 230px; HEIGHT: 25px"><INPUT class="InputText" id="txtBusinessDate" style="WIDTH: 81px; HEIGHT: 20px" type="text"
															maxLength="10" size="8" value="dd/mm/yyyy" name="txtBusinessDate" runat="server"></TD>
													<TD style="WIDTH: 316px; HEIGHT: 25px">Slip No.</TD>
													<TD style="WIDTH: 227px; HEIGHT: 25px"><INPUT class="InputText" id="txtSlipSeries" style="WIDTH: 61px; HEIGHT: 20px" tabIndex="0"
															type="text" maxLength="8" size="4" name="txtSlipNo" runat="server">&nbsp;<INPUT class="inputText" id="txtSlipNo" style="WIDTH: 108px; HEIGHT: 20px" type="text"
															maxLength="18" size="12" name="txtSlipNo" runat="server"></TD>
													<TD></TD>
												</TR>
												<TR>
													<TD>Issue Type</TD>
													<TD>Client&nbsp;<INPUT id="optClient" onclick="optClient_Click();" type="radio" CHECKED value="optClient"
															name="optIssue" runat="server">&nbsp;&nbsp; POA&nbsp;<INPUT id="optPOA" onclick="optPOA_Click();" type="radio" value="optPOA" name="optIssue"
															runat="server"></TD>
													<TD>ISIN</TD>
													<TD align="left"><INPUT class="InputText" id="txtISIN" style="WIDTH: 96px; HEIGHT: 20px" tabIndex="0" type="text"
															maxLength="12" size="10" name="txtISIN" runat="server">&nbsp;<BUTTON class="InputButton" id="cmdSearchISIN" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchISIN_Onclick();"
															tabIndex="0" name="cmd" type="button" runat="server" value="...">...</BUTTON>&nbsp;</TD>
													<TD></TD>
												</TR>
												<TR id="TRClient">
													<TD>Client ID</TD>
													<TD><INPUT class="InputText" id="txtDpId" style="WIDTH: 64px; HEIGHT: 20px" disabled tabIndex="0"
															maxLength="8" size="5" name="txtDpId" runat="server" Width="137" Height="20px">&nbsp;<INPUT class="InputText" id="txtRequesterId" onblur="addZerosToLeft(this)" style="WIDTH: 64px; HEIGHT: 20px"
															type="text" maxLength="8" size="5" name="txtRequesterId" runat="server">&nbsp;<BUTTON class="InputButton" id="cmdSearchClient" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchClient_onClick();"
															tabIndex="0" type="button" runat="server" value="Save">...</BUTTON></TD>
													<TD align="left"></TD>
													<TD></TD>
													<TD></TD>
												</TR>
												<TR id="TRPOA">
													<TD>POA&nbsp;ID</TD>
													<TD><INPUT class="InputText" id="txtPOAIds" onblur="addZerosToLeft(this)" style="WIDTH: 131px; HEIGHT: 20px"
															type="text" maxLength="16" size="16" name="txtPOAId" runat="server" Width="113px" Height="18px">&nbsp;<BUTTON class="InputButton" id="cmdSrchPOAList" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSrchPOAList_Click();"
															name="cmdSrchPOAList" type="button">...</BUTTON></TD>
													<TD style="WIDTH: 227px; HEIGHT: 24px" align="left"></TD>
													<TD style="WIDTH: 22px; HEIGHT: 24px"></TD>
													<TD style="HEIGHT: 24px"></TD>
												</TR>
												<TR>
													<TD style="HEIGHT: 24px">No. Of Scripts</TD>
													<TD style="WIDTH: 230px; HEIGHT: 24px"><INPUT class="inputText" id="txtNoOfScript" style="HEIGHT: 20px" type="text" maxLength="8"
															size="8" value="1" name="txtNoOfScript" runat="server" DESIGNTIMEDRAGDROP="350"></TD>
													<TD style="WIDTH: 316px; HEIGHT: 24px">No. Of Certificates</TD>
													<TD style="WIDTH: 227px; HEIGHT: 24px" align="left"><INPUT class="inputText" id="txtNoOfCertificates" style="HEIGHT: 20px" type="text" maxLength="8"
															size="8" name="txtNoOfCertificates" runat="server" DESIGNTIMEDRAGDROP="350"></TD>
													<TD style="WIDTH: 22px; HEIGHT: 24px"></TD>
												</TR>
												<TR>
													<TD style="HEIGHT: 29px">Quantity</TD>
													<TD style="HEIGHT: 29px"><INPUT class="inputText" id="TxtQuantity" style="WIDTH: 112px; HEIGHT: 20px" type="text"
															maxLength="12" size="13" name="TxtQuantity" runat="server"></TD>
													<!--	<TD style="WIDTH: 84px"></TD> -->
													<TD style="WIDTH: 316px">Rejection Reason</TD>
													<td><INPUT class="InputText" id="TxtRejCode" style="WIDTH: 72px; HEIGHT: 20px" disabled tabIndex="0"
															type="text" maxLength="32" size="6" name="TxtRejCode" runat="server">&nbsp;<INPUT class="inputButton" id="cmdSetRejectionReason" style="WIDTH: 72px; HEIGHT: 20px"
															onclick="return cmdSetRejectionReason_onclick();" type="button" value="Set Reason" name="cmdSetRejectionReason" runat="server"></td>
										<!--<TD></TD>--></td>
								<TR>
									<TD>Remarks</TD>
									<TD colSpan="3"><INPUT class="InputText" id="TxtRemarks" style="WIDTH: 360px; HEIGHT: 20px" tabIndex="0"
											type="text" maxLength="254" size="54" name="txtSlipNo" runat="server"></TD>
								</TR>
								<TR>
									<TD><asp:label id="Label2" runat="server">ID</asp:label></TD>
									<TD colSpan="3"><INPUT class="inputtext" id="txtRejectionID" style="WIDTH: 80px; HEIGHT: 20px" disabled
											type="text" name="txtRejectionID" runat="server"></TD>
								</TR>
								<TR>
									<TD><INPUT id="hdnISIN" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="hdnId"
											runat="server"><INPUT id="hdnSrchISIN" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="hdnId"
											runat="server"><INPUT id="hdnUpdate" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="hdnUpdate"
											runat="server"><INPUT id="hdnDelete" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="hdnDelete"
											runat="server"><INPUT id="hdnSave" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="hdnSave"
											runat="server"></TD>
									<!--<TD>&nbsp;&nbsp;</TD>-->
									<TD align="right" colSpan="5"><INPUT id="hdnSrchDPID" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="hdnId"
											runat="server"><INPUT id="hdnDPID" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="hdnId"
											runat="server"><INPUT id="hdnId" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="hdnId"
											runat="server"><INPUT id="Hidden1" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="hdnInstructionCode"
											runat="server"> <INPUT id="hdnInstructionCode" style="WIDTH: 14px; HEIGHT: 19px" type="hidden" size="1"
											name="hdnInstructionCode" runat="server"> <INPUT id="hdnRejectionCode" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="hdnRejectionCode"
											runat="server"> <INPUT id="hdnRequestId" style="WIDTH: 14px; HEIGHT: 19px" type="hidden" size="1" name="Hidden1"
											runat="server">&nbsp;&nbsp;<INPUT class="inputbutton" id="CmdNew1" style="WIDTH: 80px; HEIGHT: 20px" accessKey="N"
											onclick="cmdNew_Click()" type="button" value="New"> <INPUT class="InputButton" id="cmdSave" style="WIDTH: 80px; HEIGHT: 20px" accessKey="S"
											onclick="return validateEntry('SAVE');" type="submit" value="Save" runat="server"><!--onclick="return validateEntry('Autho');" -->
										<INPUT class="inputbutton" id="cmdUpdate" style="WIDTH: 80px; HEIGHT: 20px" accessKey="U"
											onclick="return validateEntry('UPDATE')" type="submit" value="Update" name="Submit1"
											runat="server"> <INPUT class="inputbutton" id="cmdDelete" style="WIDTH: 80px; HEIGHT: 20px" accessKey="D"
											onclick="return cmdDelete_OnClick()" type="submit" value="Delete" name="cmdDelete" runat="server">&nbsp;
										<INPUT id="hdnTimeStamp" style="WIDTH: 17px; HEIGHT: 19px" type="hidden" size="1" name="hdnTimeStamp"
											runat="server" width="0px"></TD>
								</TR>
							</table>
						</td>
					</TR>
				</TABLE>
				<asp:label id="Label1" runat="server" Width="413px" Font-Bold="True" Font-Size="X-Small" CssClass="pageTitle">  View  Counter Rejections</asp:label>
				<TABLE id="txtRejID" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; WIDTH: 100%; BORDER-BOTTOM: 1px solid"
					borderColor="black">
					<TR>
						<TD>
							<TABLE id="Table3" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; WIDTH: 100%; BORDER-BOTTOM: 1px solid"
								cellSpacing="0" cellPadding="0" width="604" border="1">
								<TR>
									<TD width="15%">Instruction&nbsp;Type</TD>
									<TD><asp:dropdownlist id="ddlInstCodeSearch" runat="server"></asp:dropdownlist>&nbsp;
									</TD>
									<TD width="15%">Slip No.&nbsp;&nbsp;&nbsp;</TD>
									<TD><INPUT class="InputText" id="txtSrchSlipSr" style="WIDTH: 61px; HEIGHT: 20px" tabIndex="0"
											type="text" maxLength="8" size="4" name="txtSlipNo" runat="server">&nbsp;<INPUT class="inputText" id="txtSrchSlipNo" style="WIDTH: 108px; HEIGHT: 20px" type="text"
											maxLength="18" size="12" name="txtSlipNo" runat="server">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
									</TD>
								</TR>
								<TR>
									<TD>Issue Type</TD>
									<TD>Client&nbsp; <INPUT id="optSrchClient" onclick="optSrchClient_Click();" type="radio" CHECKED value="optSrchClient"
											name="optIssueType" runat="server">&nbsp;&nbsp; POA <INPUT id="optSrchPOA" onclick="optSrchPOA_Click();" type="radio" value="optSrchPOA" name="optIssueType"
											runat="server"></TD>
									<TD>ISIN&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</TD>
									<TD><INPUT class="InputText" id="txtSearchISIN" style="WIDTH: 107px; HEIGHT: 20px" type="text"
											maxLength="12" size="8" name="txtSearchISIN" runat="server">&nbsp;<BUTTON class="InputButton" id="cmdIsinSrch" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdISINSrch_onclick()"
											tabIndex="0" name="cmdIsinSrch" type="button" value="...">...</BUTTON></TD>
								</TR>
								<TR id="ClientRow">
									<TD>Client ID</TD>
									<TD><INPUT class="InputText" id="txtSrchDPID" style="WIDTH: 64px; HEIGHT: 20px" disabled maxLength="8"
											size="5" name="txtDpId" runat="server" Width="137" Height="20px">&nbsp;<INPUT class="InputText" id="txtSearchRequesterId" onblur="addZerosToLeft(this)" style="WIDTH: 64px; HEIGHT: 20px"
											type="text" maxLength="8" size="5" name="txtSearchRequesterId" runat="server">&nbsp;<BUTTON class="InputButton" id="cmdClientSearch" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdClientSearch_onClick();"
											type="button" runat="server" value="Save">...</BUTTON></TD>
									<TD></TD>
									<TD></TD>
								</TR>
								<TR id="POARow">
									<TD>POA&nbsp;ID</TD>
									<TD><INPUT class="InputText" id="txtPOAId" onblur="addZerosToLeft(this)" style="WIDTH: 131px; HEIGHT: 20px"
											type="text" maxLength="16" size="16" name="txtPOAId" runat="server" Width="113px" Height="18px">&nbsp;<BUTTON class="InputButton" id="cmdPOAHelpList" style="WIDTH: 20px; HEIGHT: 20px" onclick="ShowPOAList();"
											name="cmdPOAHelpList" type="button">...</BUTTON></TD>
									<TD></TD>
									<TD></TD>
								</TR>
								<TR>
									<TD>Recvd.&nbsp;Date From&nbsp;</TD>
									<TD><INPUT class="InputText" id="txtRecievedOnFrom" style="WIDTH: 81px; HEIGHT: 20px" type="text"
											maxLength="10" size="8" value="dd/mm/yyyy" name="Text1" runat="server">&nbsp;<FONT color="red">*
										</FONT>To <INPUT class="InputText" id="txtRecievedOnTo" style="WIDTH: 82px; HEIGHT: 20px" type="text"
											maxLength="10" size="8" value="dd/mm/yyyy" name="Text2" runat="server">&nbsp;<FONT color="red">*</FONT></TD>
									<TD>Status&nbsp;</TD>
									<TD>
										<SELECT id="lstsStatus" style="WIDTH: 136px" tabIndex="12" name="lstStatus" runat="server">
											<OPTION value="ALL" selected>ALL</OPTION>
											<OPTION value="C">Captured</OPTION>
											<OPTION value="R">Released</OPTION>
										</SELECT></TD>
								</TR>
								<TR>
									<TD style="WIDTH: 80px"></TD>
									<TD align="right"></TD>
									<TD align="right" colSpan="2"><INPUT class="inputbutton" id="cmdSearch" style="WIDTH: 80px; HEIGHT: 20px" accessKey="E"
											onclick="return ValidateSrchentry();" type="submit" value="Search" name="cmdSearch" runat="server"></TD>
								</TR>
								<TR>
									<TD colSpan="2">
										<asp:button id="cmdFirst" accessKey="{" designtimesp="10515" runat="server" CssClass="InputButton"
											Width="24px" Height="18px" Text="<<"></asp:button>&nbsp;<asp:button id="CmdPrev" accessKey="<" runat="server" Width="24px" CssClass="Inputbutton" Height="18px"
											Text="<" CausesValidation="False"></asp:button>Page
										<asp:label id="currentpg" runat="server" Width="21px">1</asp:label>&nbsp;of&nbsp;
										<asp:label id="TotalPg" runat="server" Width="23px">1</asp:label>&nbsp;&nbsp;
										<asp:button id="cmdNext" accessKey=">" runat="server" Width="26px" CssClass="Inputbutton" Height="18px"
											Text=">" CausesValidation="False"></asp:button>
										<asp:button id="cmdLast" accessKey="}" designtimesp="10520" runat="server" CssClass="InputButton"
											Width="23px" Height="18px" Text=">>"></asp:button></TD>
									<TD style="WIDTH: 79px"></TD>
									<TD></TD>
								</TR>
								<TR>
									<TD colSpan="4"><asp:xml id="xmlCounterRejection" runat="server" TransformSource="css/CounterRejection.xslt"></asp:xml></TD>
								</TR>
								<TR>
									<TD colSpan="2"></TD>
									<TD style="WIDTH: 79px"></TD>
									<TD align="right"><INPUT class="inputbutton" id="cmdAuthorized" style="WIDTH: 80px; HEIGHT: 20px" accessKey="L"
											onclick="return validateRelease();" type="submit" value="Authorize" name="cmdAuthorized" runat="server"></TD>
								</TR>
							</TABLE>
						</TD>
					</TR>
				</TABLE>
				</TD></TR></TBODY></TABLE></form>
		</DIV>
		<div id="DivToggleErros" style="DISPLAY: none; Z-INDEX: 102; LEFT: 500px; COLOR: #ff0033; POSITION: absolute; TOP: 5px; BACKGROUND-COLOR: #ffffcc"
			runat="server"><span id="s1" style="CURSOR: hand; BACKGROUND-COLOR: gainsboro" onclick="HideErrors();"
				runat="server">Hide Errors</span>
		</div>
		<div id="divErrors" style="Z-INDEX: 102; LEFT: 500px; WIDTH: 35%; COLOR: #ff0000; POSITION: absolute; TOP: 18px; HEIGHT: 0%; BACKGROUND-COLOR: gainsboro"
			runat="server"></SPAN></div>
	</body>
</HTML>
