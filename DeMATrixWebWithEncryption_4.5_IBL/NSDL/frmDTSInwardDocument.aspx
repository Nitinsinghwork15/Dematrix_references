<%@ Page language="c#" Codebehind="frmDTSInwardDocument.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.frmDTSInwardDocument" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>frmDTSInwardDocument</title>
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<script>
		var count=0;
	
	

		function addhandlers(f)
		{
		for(var i = 0; i < f.length; i++){
         var e = f[i];      
         
        // Dates      
            if (e.name == "txtRcvDate") 
			{        
				e.onkeydown = new Function("date_onkeydown();");								
			}        
 
			else if (e.name == "txtRcvFromDesc" ||
				 e.name == "txtDocTypeDesc" ||
				 e.name == "txtRemark" || e.name == "txtDPId" || e.name == "txtApplnFormNo"  )
			{        
				e.onkeypress = new Function ("eventHandler('STRING')") ;	
			}   
		 else if (e.name == "txtClientId" || e.name == "txtMobileNo")
			{        
				e.onkeypress = new Function ("eventHandler('NUMBER')") ;	
			}    
		}  
		 return true ;
	}
	
	function EnableDisableControls()
	{
	EnableDisableRecFrom();
	 switch(document.all("cmbRcvFrom").value)
		 { 
			case "1":
				document.all("trClientId").style.display = "inline";
				document.all("trDpId").style.display = "none";	 
				//document.all("trReceivedFromDesc").style.display = "none";	 
				document.all("trRegistar").style.display = "none";
				//document.all("trReceivedFromDesc").style.display = "inline";
				break;
			case "2":
				document.all("trClientId").style.display = "none";
				document.all("trDpId").style.display = "inline";	 
				document.all("trReceivedFromDesc").style.display = "none";	 
				document.all("trRegistar").style.display = "none";
				break;
			case "4":
				document.all("trClientId").style.display = "none";
				document.all("trDpId").style.display = "none";	 
				document.all("trReceivedFromDesc").style.display = "none";	 
				document.all("trRegistar").style.display = "none";		
				break;
			case "8":
				document.all("trClientId").style.display = "none";
				document.all("trDpId").style.display = "none";	 
				document.all("trReceivedFromDesc").style.display = "none";	 
				document.all("trRegistar").style.display = "inline";	
				break;												
			case "16":
				document.all("trClientId").style.display = "none";
				document.all("trDpId").style.display = "none";	 
				document.all("trReceivedFromDesc").style.display = "inline";	 
				document.all("trRegistar").style.display = "none";
				break;																
		 }
		/*if(document.all("lstDocumentType").value=="1" && document.all("cmbRcvFrom").value=="1")
		{
		alert(3)
			document.all("trReceivedFromDesc").style.display = "inline";
			document.all("trClientId").style.display = "none";
		}
		else
		{
		alert(4)
			document.all("trReceivedFromDesc").style.display = "none";
			//document.all("trClientId").style.display = "inline";
		}*/
		
	}
	
	function EnableDisableDocType()
	{
		if(document.all("lstDocumentType").value=="1")
		{
			document.all("cmbRcvFrom").value="1";
			document.all("cmbRcvFrom").disabled=true;
			document.all("trClientId").style.display = "none";
			document.all("trDpId").style.display = "none";	 
			document.all("trReceivedFromDesc").style.display = "inline";	 
			document.all("trRegistar").style.display = "none";
		}
		else
		{
			document.all("cmbRcvFrom").disabled=false;
			
		}
		EnableDisableRecFrom();
		if(document.all("lstDocumentType").value=="8")
		{
			document.all("tdDocTypeDescLbl").style.display = "inline";
			document.all("tdDocTypeDesc").style.display = "inline";
		}
		else
		{
			document.all("tdDocTypeDescLbl").style.display = "none";
			document.all("tdDocTypeDesc").style.display = "none";
		}
		if(document.all("hdnMode").value == "MODIFY")
		{
			if(document.all("hdnStatus").value =="")
			{
				document.all("CmdProcess").style.display = "none";
				document.all("trStatus").style.display = "none";
			}
			else
			{
				if(document.all("lstDocumentType").value=="7" || document.all("lstDocumentType").value=="8")
				{
					document.all("CmdProcess").style.display = "inline";
					document.all("trStatus").style.display = "inline";
					document.all("lstStatus").disabled=false;
					document.all("CmdProcess").disabled=false;
				}
				else
				{
					document.all("CmdProcess").style.display = "none";
					document.all("trStatus").style.display = "none";
				}
			}
		}
		else
		{
				document.all("CmdProcess").style.display = "none";
				document.all("trStatus").style.display = "none";
		}
		
	}
	function EnableDisableRecFrom()
	{
	
		if(document.all("lstDocumentType").value=="1" && document.all("cmbRcvFrom").value=="1")
		{
			document.all("trReceivedFromDesc").style.display = "inline";
			document.all("trClientId").style.display = "none";
			document.all("cmbRcvFrom").disabled=true;
		}
		else if(document.all("lstDocumentType").value != "1" && document.all("cmbRcvFrom").value!="1")
		{
			document.all("trReceivedFromDesc").style.display = "inline";
			document.all("trClientId").style.display = "none";
			document.all("cmbRcvFrom").disabled=false;
		}
		else
		{
			document.all("trReceivedFromDesc").style.display = "none";
			document.all("trClientId").style.display = "inline";
			document.all("cmbRcvFrom").disabled=false;
		}
	
	}
	function cmdSearchClient_Onclick()
	{
		var retVal; 

		retVal = window.showModalDialog("FrameBOClientHelpList.htm"); 
		if(retVal == null)
			{
				return;
			}	
			
			document.all("txtClientId").value=retVal.ClientId;
			document.all("txtClientName").value=retVal.FirstHolderName;
	}
	
	function cmdSearchDPId_Onclick()
		{
		var retVal; 
		retVal = window.showModalDialog("FrameDPIdHelpList.htm"); 
			if(retVal != null)
			{
 				document.all("txtDPId").value=retVal.DPId ;
				document.all("txtDPName").value=retVal.DPName;
			}
		}
		
		function txtClientId_onChange()
		{
		
			document.all("txtClientName").value="";
			GET_DECRIPTION_FOR_CODE('PledgeInit','HOLDER',document.all("txtClientId").value,'txtClientName,null,null')
	
		}
		function cmdSearchRegistrar_Onclick()
		{
			var retVal; 
			var IsinRegistrarList;
			var oArg = new Object();
			oArg.IsinRegistrarList = "";
			retVal = window.showModalDialog("FrameIsinRegistrarListSingleSel.htm",oArg); 
			if(retVal != null)
			{
				//document.all("txtRegistrarName").value =  retVal.RegistrarName
				document.all("txtRegistrarCode").value = retVal.RegistrarCode;			
				
			}
			return ;
		}		
	function cmdNew_onClick()
	{
		document.all("txtClientId").value="";
		document.all("txtDPId").value="";
		document.all("txtRegistrarCode").value="";
		document.all("txtRcvFromDesc").value="";
		document.all("txtApplnFormNo").value="";
		document.all("txtRemark").value="";
		document.all("txtDocTypeDesc").value="";
		document.all("txtRcvDate").value="dd/mm/yyyy";
		document.all("lstDocumentType").selectedIndex=0;
		document.all("cmbRcvFrom").selectedIndex=0;
		document.all("cmdSave").disabled=false;
		document.all("CmdReject").disabled=false;
		document.all("txtInwardId").value="";
		document.all("txtMobileNo").value="";
		document.all("CmdProcess").style.display = "none";
		document.all("trStatus").style.display = "none";
		EnableDisableControls();
		EnableDisableDocType();
	}
	
	function cmdSave_onClick()
	{	
		var sError="";
		switch(document.all("lstDocumentType").value)
		{
			case "8":
			if(document.all("txtDocTypeDesc").value.trim().length == 0)
			{
				sError+= "Enter Document type description."+ "\n";
			}
			break;
			case "1":
			if(document.all("txtRcvFromDesc").value.trim().length == 0)
			{
				sError+= "Enter received from description."+ "\n";
			}
			break;
		}
		 switch(document.all("cmbRcvFrom").value)
		 { 
			case "1":
				if (document.all("txtClientId").value.trim().length < 8 && document.all("lstDocumentType").value !="1")
				{
					sError+= "Enter 8 digits Client ID"+ "\n";
					//return false;
				}				
				break;
			case "2": 
				if (document.all("txtDPId").value.trim().length < 8)
				{
					sError+= "Enter 8 digit DP ID"+ "\n";
					
				}				
				break;
			case "4":
				//return true;
				break;
			case "8":  
				if (document.all("txtRegistrarCode").value.trim().length == 0)
				{
					sError+= "Please enter Registrar Code" + "\n";
					
				}				
				break;
			case "16":
			 
				if (document.all("txtRcvFromDesc").value.trim().length == 0)
				{
					sError+="Please enter Received From Description"+ "\n";
					
				}
				break;					
		 }
		 //Biz Date Validation
		 		var BusinessDate = window.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;
		 		var ReceiveDate = document.all("txtRcvDate").value;
				if((isDate(ReceiveDate,"dd-MM-yyyy")) || (isDate(ReceiveDate,"dd/MM/yyyy")))
				{
				var retValCompare = compareDates(ReceiveDate,BusinessDate);
					if(!retValCompare)
					{
						sError+="Receive Date must be less than or equal to Business Date."+ "\n";
					}
				}
				else
				{
					sError+="Invalid Receive Date Format"+ "\n";
					
				}
				
				/* commented for dena bank
				if(document.all("lstDocumentType").value.trim() == "1")
				{
					if(document.all("txtApplnFormNo").value.trim() == "")
					{
						sError+="Application Form Number is mandatory for Account opening form." + "\n";
					}
				}
				*/
				
				if(document.all("txtApplnFormNo").value.trim() != "")
				{
					if(document.all("txtApplnFormNo").value == "0")
					{
						sError+="Enter valid Application Form Number."
					}
				}
				var MobileNo = document.getElementById("txtMobileNo").value;
				if(MobileNo != "")
				{
					sError += OnSMSFlagChange(MobileNo);
				}
				
				if(sError == "")
				{
					return true;
				}
				else
				{
					alert(sError);
					return false;
				}
		
	}
	
	function BodyOnLoad()
	{
		var Location = window.parent.frames("Header").document.all('lblBranch').innerText;
		document.all("hdnBrchCode").value=Location;
		EnableDisableRecFrom();
		EnableDisableControls();
		EnableDisableDocType();
		//var BusinessDate = window.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;
		//document.all("txtRcvDate").value=BusinessDate;
		//alert(Location)
	}
	function OnSMSFlagChange(MobileNo)
	{
		var sError = "";
		var sMobNo=document.all("txtMobileNo").value.toString().trim();
		var sMobNumbers = getKeyValueSetting('MOBILE_NO_START_DIGIT','NSDL') ;
		var arr = new Array();
		var iCnt=0;
		
		if(MobileNo.length < 10)
		{
			sError += "Please Enter at least 10 digit mobile no. SMS is allowed only on valid mobile number.";
		}
		else
		{
			if(sMobNumbers != "")
			{
				arr = sMobNumbers.split(",");
				var j=0;
				for(j=0;j < arr.length; j++)
				{
					if(arr[j] == sMobNo.substring(0,1))
					{
						iCnt=1;
					}
				}
				if(iCnt == 0)
				{
					sError += "Invalid Mobile No. SMS is allowed only on valid mobile number.";
				}
			}
		}
		return sError;
	}
		</script>
	</HEAD>
	<body language="javascript" onload="InitializeMenuArea();addhandlers(document.all);BodyOnLoad();">
		<DIV style="Z-INDEX: 1; LEFT: 35px; VISIBILITY: visible; WIDTH: 96%; POSITION: absolute; TOP: 5px">
			<form id="frmDTSInwardDocument" method="post" runat="server">
				<TABLE id="pnlMain" cellSpacing="0" cellPadding="0" width="100%" border="0">
					<TR>
						<TD><asp:label id="lblTitle" runat="server" Width="328px" CssClass="pageTitle"> Inward documents</asp:label></B></TD>
					</TR>
					<TR>
						<TD><asp:label id="lblMessage" runat="server" ForeColor="Red"></asp:label></TD>
					</TR>
					<TR vAlign="top">
						<TD align="right">
							<TABLE id="Table1" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; BORDER-BOTTOM: 1px solid"
								cellSpacing="0" cellPadding="0" width="100%" border="0">
								<TBODY>
									<TR>
										<TD style="WIDTH: 191px">Inward Id</TD>
										<TD style="WIDTH: 229px"><INPUT class="InputText" id="txtInwardId" style="WIDTH: 112px; HEIGHT: 20px" tabIndex="-1"
												readOnly type="text" maxLength="8" size="13" name="txtInwardId" runat="server" WIDTH="137" Height="20px"></TD>
										<TD style="WIDTH: 161px"></TD>
										<TD style="WIDTH: 101px"></TD>
									</TR>
									<TR>
										<TD style="WIDTH: 191px">Document Type</TD>
										<TD style="WIDTH: 229px"><SELECT id="lstDocumentType" style="WIDTH: 224px" tabIndex="1" onchange="EnableDisableDocType();"
												name="lstDocumentType" runat="server"></SELECT></TD>
										<TD id="tdDocTypeDescLbl" style="WIDTH: 161px"><SPAN id="spnDocDesc">Document type 
												description</SPAN></TD>
										<TD id="tdDocTypeDesc" style="WIDTH: 101px"><SPAN id="Span1"><INPUT class="Inputtext" id="txtDocTypeDesc" style="WIDTH: 264px; HEIGHT: 20px" tabIndex="2"
													type="text" maxLength="100" size="38" name="txtDocTypeDesc" runat="server">&nbsp;<FONT color="red">*</FONT></SPAN></TD>
									</TR>
									<TR>
										<TD style="WIDTH: 191px; HEIGHT: 19px">Received From</TD>
										<TD style="WIDTH: 229px; HEIGHT: 19px"><SELECT id="cmbRcvFrom" style="WIDTH: 112px" tabIndex="3" onchange="EnableDisableControls()"
												name="cmbRcvFrom" runat="server"></SELECT></TD>
										<TD style="WIDTH: 161px; HEIGHT: 19px">Receive Date</TD>
										<TD style="WIDTH: 101px; HEIGHT: 19px"><INPUT class="InputText" id="txtRcvDate" style="WIDTH: 80px; HEIGHT: 20px" tabIndex="4"
												type="text" maxLength="10" size="8" value="dd/mm/yyyy" name="txtRcvDate" runat="server">&nbsp;<FONT color="red">*</FONT></TD>
									</TR>
									<TR id="trClientId">
										<TD style="WIDTH: 191px; HEIGHT: 19px">Client Id</TD>
										<TD style="WIDTH: 229px; HEIGHT: 19px"><INPUT class="InputText" id="txtClientId" style="WIDTH: 88px; HEIGHT: 20px" tabIndex="5"
												type="text" maxLength="8" size="9" name="txtClientId" onchange="txtClientId_onChange();" runat="server" WIDTH="137" Height="20px">&nbsp;<BUTTON class="InputButton" id="cmdSearchClient" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchClient_Onclick();"
												tabIndex="6" type="button" runat="server" value="Save">...</BUTTON>&nbsp;</TD>
										<TD style="WIDTH: 191px; HEIGHT: 19px">Client Name</TD>
										<TD style="WIDTH: 161px; HEIGHT: 19px"><INPUT class="InputText" id="txtClientName" style="WIDTH: 272px; HEIGHT: 20px" tabIndex="3"
												readOnly type="text" maxLength="135" size="40" name="txtClientName" runat="server"></TD>
									</TR>
									<TR id="trDpId">
										<TD style="WIDTH: 191px; HEIGHT: 19px">Dp Id</TD>
										<TD style="WIDTH: 229px; HEIGHT: 19px"><INPUT class="InputText" id="txtDPId" style="WIDTH: 88px; HEIGHT: 20px" tabIndex="7" type="text"
												maxLength="8" size="9" name="txtDPId" onchange="ClearDescription('txtDPName');GET_DECRIPTION_FOR_CODE('ACCTTRAN','DPNAME',this.value,'txtDPName,');"
												runat="server" WIDTH="137" Height="20px">&nbsp;<BUTTON class="InputButton" id="cmdSearchDPId" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchDPId_Onclick();"
												tabIndex="8" type="button" runat="server">...</BUTTON>&nbsp;<FONT color="red">*</FONT></TD>
										<TD style="WIDTH: 191px; HEIGHT: 19px">Dp Name</TD>
										<TD style="WIDTH: 161px; HEIGHT: 19px"><INPUT class="InputText" id="txtDPName" style="WIDTH: 263px; HEIGHT: 20px" tabIndex="-1"
												readOnly type="text" size="35" name="txtDPName" runat="server" Height="20px" WIDTH="273px"></TD>
									</TR>
									<TR id="trRegistar">
										<TD style="WIDTH: 191px">Registrar</TD>
										<TD style="WIDTH: 229px"><INPUT class="InputText" id="txtRegistrarCode" style="WIDTH: 112px; HEIGHT: 20px" tabIndex="9"
												type="text" maxLength="8" size="13" name="txtRegistrarCode" runat="server">&nbsp;<BUTTON class="InputButton" id="cmdSearchRegistrar" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchRegistrar_Onclick();"
												tabIndex="10" name="cmdSearchRegistrar" type="button" runat="server">...</BUTTON>&nbsp;<FONT color="red">*</FONT></TD>
										<TD style="WIDTH: 161px"></TD>
										<TD style="WIDTH: 101px"></TD>
									</TR>
									<TR id="trReceivedFromDesc">
										<TD style="WIDTH: 191px">Received from First Holder Name
										</TD>
										<TD style="WIDTH: 491px"><INPUT class="InputText" id="txtRcvFromDesc" style="WIDTH: 184px; HEIGHT: 20px" tabIndex="11"
												type="text" maxLength="40" size="25" name="txtRcvFromDesc" runat="server">&nbsp;<FONT color="red">*</FONT></TD>
										<TD style="WIDTH: 191px">Mobile No
										</TD>
										<TD style="WIDTH: 491px"><INPUT class="InputText" id="txtMobileNo" style="WIDTH: 184px; HEIGHT: 20px" tabIndex="11"
												type="text" maxLength="12" size="25" name="txtMobileNo" runat="server"></TD>
									</TR>
									<TR>
										<TD style="WIDTH: 191px">Application Form Number</TD>
						</TD>
						<TD style="WIDTH: 229px"><INPUT class="InputText" id="txtApplnFormNo" style="WIDTH: 184px; HEIGHT: 20px" tabIndex="12"
								type="text" maxLength="25" size="25" name="txtApplnFormNo" runat="server"></TD>
						<TD style="WIDTH: 161px">Remark</TD>
						&nbsp;</TD>
						<TD style="WIDTH: 101px"><INPUT class="Inputtext" id="txtRemark" style="WIDTH: 264px; HEIGHT: 20px" tabIndex="13"
								type="text" maxLength="100" size="38" name="txtRemark" runat="server"></TD>
					</TR>
					<TR id="trStatus" runat="server">
						<TD style="WIDTH: 191px">Document Status</TD>
						<TD style="WIDTH: 229px"><SELECT id="lstStatus" style="WIDTH: 152px" tabIndex="14" onchange="EnableDisableControls()"
								name="lstStatus" runat="server">
								<OPTION value="1002" selected>Processed at Branch</OPTION>
								<OPTION value="1006">Processed by HO</OPTION>
								<OPTION value="1007">Rejected by HO</OPTION>
							</SELECT></TD>
						<TD style="WIDTH: 161px"></TD>
						<TD style="WIDTH: 101px"></TD>
					</TR>
					<TR>
						<TD style="WIDTH: 191px"><INPUT id="hdnBrchCode" style="WIDTH: 24px; HEIGHT: 16px" type="hidden" size="1" name="hdnBrchCode"
								runat="server"><INPUT id="hdnStatus" style="WIDTH: 24px; HEIGHT: 16px" type="hidden" size="1" name="hdnStatus"
								runat="server"><INPUT id="hdnMode" style="WIDTH: 24px; HEIGHT: 16px" type="hidden" size="1" name="hdnMode"
								runat="server"></TD>
						<TD style="WIDTH: 229px"></TD>
						<TD style="WIDTH: 161px"></TD>
						<TD style="WIDTH: 101px"></TD>
					</TR>
				</TABLE>
				<INPUT class="InputButton" id="cmdNew" style="WIDTH: 72px; HEIGHT: 20px" accessKey="N"
					onclick="cmdNew_onClick()" tabIndex="15" type="button" value="New" name="cmdNew" runat="server">&nbsp;<INPUT class="InputButton" id="cmdSave" style="WIDTH: 72px; HEIGHT: 20px" accessKey="S"
					onclick="return cmdSave_onClick()" tabIndex="16" type="submit" value="Save" name="cmdSave" runat="server">&nbsp;<INPUT class="InputButton" id="CmdReject" style="WIDTH: 72px; HEIGHT: 20px" accessKey="S"
					onclick="return cmdSave_onClick()" tabIndex="17" type="submit" value="Reject" name="CmdReject" runat="server">&nbsp;<INPUT class="InputButton" id="CmdProcess" style="WIDTH: 72px; HEIGHT: 20px" accessKey="S"
					onclick="return cmdSave_onClick()" tabIndex="18" type="submit" value="Process" name="CmdProcess" runat="server">&nbsp;<INPUT class="InputButton" id="cmdBack" style="WIDTH: 72px; HEIGHT: 20px" accessKey="S"
					tabIndex="19" type="submit" value="Back" name="cmdBack" runat="server"></TD></TR></TBODY></TABLE></form>
		</DIV>
	</body>
</HTML>
