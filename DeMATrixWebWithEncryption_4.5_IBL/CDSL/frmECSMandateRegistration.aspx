<%@ Page language="c#" Codebehind="frmECSMandateRegistration.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.frmECSMandateRegistration" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
  <HEAD>
		<title>POA Master</title>
		<meta content="True" name="vs_showGrid">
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
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../CDSL/scripts/util.js"></SCRIPT>
		<script language="Javascript">
	function make_it_readonly()
	{
		document.all("txtClientId").readOnly=false;
		document.all("txtBankAcctHdlrName").readOnly=true;
		document.all("txtBankName").readOnly=true;
		document.all("txtBankBranchName").readOnly=true;
		document.all("txtMICR").readOnly=true;
		document.all("txtBankAcctNo").readOnly=true;
		document.all("lstBnkAccntType").readOnly=true;
		document.all("txtDateOfEffect").readOnly=true;
		document.all("txtDebitUpperLimit").readOnly=true;
		document.all("txtLedgerFolioNo").readOnly=true;
		document.all("txtRemark").readOnly=true;
		document.all("chkdividentbank").readOnly=true;
		

	}

	function body_onload()
	{
		/*document.all("cmdSave").disabled=true;
		document.all("cmdModify").disabled=true;
		document.all("cmdDeactivate").disabled=true;
		document.all("cmdRelease").disabled=true;
		document.all("txtClientId").readOnly=true;
		document.all("txtBankAcctHdlrName").readOnly=true;
		document.all("txtBankName").readOnly=true;
		document.all("txtBankBranchName").readOnly=true;
		document.all("txtMICR").readOnly=true;
		document.all("txtBankAcctNo").readOnly=true;
		document.all("lstBnkAccntType").readOnly=true;
		document.all("txtDateOfEffect").readOnly=true;
		document.all("txtDebitUpperLimit").readOnly=true;
		document.all("txtLedgerFolioNo").readOnly=true;
		document.all("txtRemark").readOnly=true
		*/

		if(document.all("txtClientId").value=="" )
		{
			//make_it_readonly();
			document.all("cmdCancel").disabled=true;
			document.all("cmdSave").disabled=true;
			document.all("cmdModify").disabled=true;
			document.all("cmdDeactivate").disabled=true;
			document.all("cmdRelease").disabled=true;
		}
		if (document.all("hdnSaveMode").value!="")
		{
			document.all("cmdCancel").disabled=true;
			document.all("cmdSave").disabled=true;
			document.all("cmdModify").disabled=true;
			document.all("cmdDeactivate").disabled=true;
			document.all("cmdRelease").disabled=true;
		}
		
		document.all("cmdFromSearchClient").disabled=true;
		
		var CdslDpId = window.parent.frames("Header").document.all('lblCDSLDpId').innerText;

		
		document.all("txtDPId").value = CdslDpId;
		document.all("txtFSearchDpId").value = CdslDpId;
		document.all("txtTSearchDpId").value = CdslDpId;
		
		if (document.all("hdnSaveMode").value =="")
		{
			NewEntry();
		}
	}
	
	function ValidateEntryForm()
	{
	
		var sClientId=document.all("txtClientId").value;
		var sBankAcctHolderName=document.all("txtBankAcctHdlrName").value.trim();
		var sBankName=document.all("txtBankName").value.trim();
		var sBankBranchName=document.all("txtBankBranchName").value.trim();
		var sMICR=document.all("txtMICR").value.trim();
		var sBankAcctNo=document.all("txtBankAcctNo").value.trim();
		var sBankAcctType=document.all("lstBnkAccntType").value.trim();
		var sDateofEffect=document.all("txtDateOfEffect").value.trim();
		var sDebitUpperLimit=document.all("txtDebitUpperLimit").value.trim();
		var sErrors="";
		if(sClientId.length < 8 )
		{
			sErrors +="Enter 8 Digit Client ID.\n";
		}
		if(sBankAcctHolderName == "" )
		{
			sErrors +="Enter Bank Account Holder Name.\n";
		}
		if(sBankName == "" )
		{
			sErrors +="Enter Bank Name.\n";
		}
		if(sBankBranchName == "" )
		{
			sErrors +="Enter Bank Branch Name.\n" ;
		}
		if(sMICR.length < 9 )
		{
			sErrors +="Enter 9 Digit MICR.\n";
		}
		if(sBankAcctNo == "" )
		{
			sErrors +="Enter Bank Account No.\n";
		}
		if(sBankAcctType == "" || sBankAcctType == "-1" )
		{
			sErrors += "Select Bank Account Type.\n";
		}
		if(sDateofEffect == "dd/mm/yyyy")
		{
			sErrors +="Enter Valid Date Of Effect.\n";
		}
		if(sDebitUpperLimit == "" || sDebitUpperLimit < 1)
		{
			sErrors +="Enter Valid Debit Upper Limit.\n";
		}
		
		if(sErrors=="")
		{
			//return true;
			var sBankAcctNo;
			if(document.all("txtBankAcctNo").value != "")
			{
				sBankAcctNo	=document.all("txtBankAcctNo").value;
			}
			else
			{
				sBankAcctNo=null;
			}
			var sMICR;
			if(document.all("txtMICR").value !="")
			{
				sMICR =document.all("txtMICR").value;
			}
			var objHTTP = new ActiveXObject("Microsoft.XMLHTTP");
			var sURL = "frmECSMandateRegistration.aspx?MODE=SAVE&BankAcctNo="+sBankAcctNo+"&MICR="+sMICR;
			objHTTP.Open('POST',sURL,false)
			objHTTP.Send()
			var szReply = objHTTP.ResponseText;			
			if (objHTTP.status != 200)
			{
				//failure
				szReply = "";
				alert("Error in Processing Request. Status Code " + objHTTP.status);
				return null;
			}
			
			else
			{
				if(document.all("hdnSaveMode").value == "I")
				{
				
					var xml_dom1 = new ActiveXObject("MSXML2.DOMDocument")	;
					xml_dom1.loadXML(szReply);
					var sCount= xml_dom1.selectSingleNode("COUNT");
					var mCount="";
					mCount = sCount.nodeTypedValue ;
					if(mCount > 0)
					{
						var retVal;
						retVal = confirm("This combination of Bank Acct No. and MICR is already exists,\n Do you want to continue?");	 
						if(retVal)
						{
							return true;
						}
						else
						{
							return false;
						}
					}
				}
				else
				{
					document.all("txtBankAcctHdlrName").readOnly=false;				
					document.all("txtBankName").readOnly=false;				
					document.all("txtBankBranchName").readOnly=false;				
					
					
					document.all("txtBankName").readOnly=true;				
					document.all("txtBankBranchName").readOnly=true;				
					
					
					document.all("txtMICR").readOnly=false;				
					document.all("txtBankAcctNo").readOnly=false;				
					document.all("lstBnkAccntType").readOnly=false;				
					document.all("txtDateOfEffect").readOnly=false;				
					document.all("txtDebitUpperLimit").readOnly=false;				
					document.all("txtLedgerFolioNo").readOnly=false;
									
					document.all("txtRemark").readOnly=false;				
					document.all("cmdSave").disabled=false;				
					document.all("cmdNew").disabled=true;				
					document.all("cmdCancel").disabled=true;				
					document.all("cmdDeactivate").disabled=true;
					document.all("cmdModify").disabled=true;
					document.all("txtBankAcctHdlrName").focus();
					document.all("hdnSaveMode").value = "U";
				}
		    }
		}
		else
		{
			alert(sErrors);
			return false;
		}
	}
	
	function ValidateSearchDetails()
	{
		var sFromClientId=document.all("txtSeachFromClientId").value;
		var sToClientId=document.all("txtSearchClientIdTo").value;
		var sBankAcctNo=document.all("txtSearchBankAcctNo").value;
		var sBankName=document.all("txtSearchBankName").value;
		var sMICR=document.all("txtSearchMICR").value;
		
		var sErrors="";
		
		if(sFromClientId != "")
		{
			if(sFromClientId.length < 8 )
			{
				sErrors +="Enter 8 Digit From Client ID.\n";
			}
		}
		
		if(sToClientId != "")
		{
			if(sToClientId.length < 8 )
			{
				sErrors +="Enter 8 Digit To Client ID.\n";
			}
		}
		
		if(sFromClientId != "" && sToClientId != "")
		{
			if(sFromClientId > sToClientId)
			{
				sErrors +="From Client ID cannot be greater than To Client ID.\n";
			}
		}
		
		if(sMICR != "")
		{
			if(sMICR.length < 9 )
			{
				sErrors +="Enter 9 Digit MICR.\n";
			}
		}
		
		if(sErrors=="")
		{
			return true;
			
		}
		else
		{
			alert(sErrors);
			return false;
		}
	
	}
	function ValidateDeactivate()
	{
		var sClientId=document.all("txtDPId").value + document.all("txtClientId").value;
		var sBankAcctHolderName=document.all("txtBankAcctHdlrName").value;
		var sBankName=document.all("txtBankName").value;
		var sBankBranchName=document.all("txtBankBranchName").value;
		var sMICR=document.all("txtMICR").value;
		var sBankAcctNo=document.all("txtBankAcctNo").value;
		var sBankAcctType=document.all("lstBnkAccntType").value;
		var sDateofEffect=document.all("txtDateOfEffect").value;
		var sDebitUpperLimit=document.all("txtDebitUpperLimit").value;
		
		var sErrors="";
		
		if(sClientId.length < 8 )
		{
			sErrors +="Enter 8 Digit Client ID.\n";
		}
		if(sBankAcctHolderName == "" )
		{
			sErrors +="Enter Bank Account Holder Name.\n";
		}
		if(sBankName == "" )
		{
			sErrors +="Enter Bank Name.\n";
		}
		if(sBankBranchName == "" )
		{
			sErrors +="Enter Bank Branch Name.\n" ;
		}
		if(sMICR.length < 9 )
		{
			sErrors +="Enter 9 Digit MICR.\n";
		}
		if(sBankAcctNo == "" )
		{
			sErrors +="Enter Bank Account No.\n";
		}
		if(sBankAcctType == "" )
		{
			sErrors += "Select Bank Account Type.\n";
		}
		if(sDateofEffect == "" )
		{
			sErrors +="Enter Date Of Effect.\n";
		}
		if(sDebitUpperLimit == "" )
		{
			sErrors +="Enter Debit Upper Limit.\n";
		}
		
		if(sErrors=="")
		{
			var retVal;
			retVal = confirm("Do you want to Deactivate ECS Mandate for Client " + sClientId + " ?" );
			if(retVal)
			{	 
				return true;
			}
			else
			{
				return false;
			}
		}
		else
		{
			alert(sErrors);
			return false;
		}
			
	}
	function ValidateRelease()
    {
		
		var count ;
		var SelCnt;
		SelCnt = 0;
		chkCollection = document.getElementsByName("chkStatus");
		count  = chkCollection.length;		
		for (i=0 ; i < count ; i ++)	
		{
			if (chkCollection.item(i).checked) 
			SelCnt ++;	
		}
		if(SelCnt == 0)
		{
		alert ("Please select record(s) to release ");		 
		return false ;
		}
		
		if(document.all("txtEntryBy").value != "")
		{
			if(document.all("txtEntryBy").value == document.all("HdnUserId").value)
			{
				alert("Maker and Checker can not be same.");
				return false;
			}
		}
		
   }
    
	function cmdCler_Click()
	{
		document.all("txtSeachFromClientId").value="";
		document.all("txtSearchClientIdTo").value="";
		document.all("txtSearchMICR").value="";
		document.all("txtSearchBankAcctNo").value="";
		document.all("txtSearchBankName").value="";
		document.all("lstStatus").value="ALL";
	}
	
	function addhandlers(f)
	{
		for(var i = 0; i < f.length; i++)
		{
			var e = f[i];      
			
			if (e.name == "txtClientId" || e.name == "txtLedgerFolioNo"
					|| e.name == "txtMICR" || e.name == "txtSeachFromClientId"  || e.name == "txtSearchClientIdTo" 
					|| e.name == "txtSearchMICR" || e.name == "txtDebitUpperLimit")
			{        
				e.onkeypress = new Function ("eventHandler('NUMBER','')") ;	
			}
			 
			else if(e.name == "txtBankAcctHdlrName" || e.name == "txtBankBranchName" || e.name == "txtBankName"
					|| e.name == "txtRemark" || e.name == "txtBankAcctNo" || e.name == "txtSearchBankAcctNo" 
					|| e.name == "txtSearchBankName")
			{
				e.onkeypress = new Function ("eventHandler('STRING','')") ;	
			} 
			else if (e.name == "txtDateOfEffect")
				{  				
					e.onkeydown = new Function("date_onkeydown();");			
				}        							        
				     
		}		      
		
			return true ; 
	}

  function NewEntry()
  {
	document.all("txtClientId").readOnly=false;
	document.all("txtClientId").value="";
	document.all("txtBankAcctHdlrName").value="";
	document.all("txtBankName").value="";
	document.all("txtBankBranchName").value="";
	document.all("lstBnkAccntType").value="";
	document.all("txtDateOfEffect").value="dd/mm/yyyy";
	document.all("txtDebitUpperLimit").value="";
	document.all("txtLedgerFolioNo").value="";
	document.all("txtMICR").value="";
	document.all("txtRemark").value="";
	document.all("txtBankAcctNo").value="";
	document.all("txtAuthBy").value="";
	document.all("txtAuthOn").value="";
	document.all("txtEntryBy").value="";
	document.all("txtEntryOn").value="";
	document.all("txtDeactivatedBy").value="";
	document.all("txtDeactivatedOn").value="";
	
	document.all("divResult").visible=false;
	
	document.all("chkdividentbank").checked=false;
	
	document.all("txtfirstholder").value="";
	document.all("txtseconddolder").value="";
	document.all("txtthirdholder").value="";
	document.all("txtmobileNo").value="";
	document.all("txtemailId").value="";
	
	document.all("txtStatus").value="";
	document.all("txtDeactivation_OR_Modification_Status").value="";
	
	document.all("hdnSaveMode").value = "I";	
	
	document.all("cmdSave").disabled=false;
	document.all("cmdModify").disabled=true;
	document.all("cmdDeactivate").disabled=true;
	document.all("cmdRelease").disabled=true;
	document.all("cmdCancel").disabled=true;
	
	document.all("txtClientId").readOnly=false;
	document.all("txtBankAcctHdlrName").readOnly=false;
	document.all("txtBankName").readOnly=false;
	document.all("txtBankBranchName").readOnly=false;
	document.all("txtMICR").readOnly=false;
	document.all("txtBankAcctNo").readOnly=false;
	document.all("lstBnkAccntType").readOnly=false;
	document.all("txtDateOfEffect").readOnly=false;
	document.all("txtDebitUpperLimit").readOnly=false;
	document.all("txtLedgerFolioNo").readOnly=false;
	document.all("txtRemark").readOnly=false;
	document.all("chkdividentbank").disabled=false;
	document.all("cmdFromSearchClient").disabled=false;
	document.all("txtClientId").readOnly=false;
	document.all("txtBankAcctHdlrName").readOnly=false;
	document.all("txtBankName").readOnly=false;
	document.all("txtBankBranchName").readOnly=false;
	
	document.all("txtClientId").focus();
	
	for (var i=0;i<document.all.length;i++)
	{	
		var e=document.all(i);
		if (e.name =='chkStatus')
			e.checked=false;
	}
	
  }
	
	function cmdClientId_OnClick()
	{
		var retVal; 
		var oArg = new Object();
		oArg.AcctType="All";
		retVal = window.showModalDialog("FrameBOClientHelpList.htm",oArg); 
		if(retVal == null)
		{
			return;
		}	
		document.all("txtClientId").value=retVal.ClientId.substring(8,16);
		
		Get_Holder_Details();
	}
	
	function cmdSearchFromClientId_OnClick()
	{
		var retVal; 
		var oArg = new Object();
		oArg.AcctType="All";
		retVal = window.showModalDialog("FrameBOClientHelpList.htm",oArg); 
		if(retVal == null)
		{
			return;
		}	
		document.all("txtSeachFromClientId").value=retVal.ClientId.substring(8,16);
	}
	
	function cmdSearchToClientId_OnClick()
	{
		var retVal; 
		var oArg = new Object();
		oArg.AcctType="All";
		retVal = window.showModalDialog("FrameBOClientHelpList.htm",oArg); 
		if(retVal == null)
		{
			return;
		}	
		document.all("txtSearchClientIdTo").value=retVal.ClientId.substring(8,16);
	}
	
	function ShowMessage()
	{
		var retVal;
		retVal = confirm("This combination of Bank Acct No. and MICR is already exists,\n Do you want to continue?");	 
	    document.all("HdnShowMsg").value=retVal;
	    //alert(retVal)
	}
	function Get_Holder_Details()
	{
		
		document.all("txtfirstholder").value="";
		document.all("txtseconddolder").value="";
		document.all("txtthirdholder").value="";
		document.all("txtmobileNo").value="";
		document.all("txtemailId").value="";
			if(document.all("txtClientId").value == "")
			{
				
			}
			else
			{
				GET_DECRIPTION_FOR_CODE('','HOLDER_DETAILS',document.all("txtDPId").value + document.all("txtClientId").value,'txtfirstholder,txtseconddolder,txtthirdholder,txtmobileNo,txtemailId')
			}
		document.all("txtBankAcctHdlrName").value=document.all("txtfirstholder").value;
	
	}
	function GetDivident_bankDtls()
	{
		if(document.all("chkdividentbank").checked == true)
		{
			if(document.all("txtClientId").value == "")
			{
				alert("Please Enter Client ID. ");
				document.all("chkdividentbank").checked=false;
			}
			else
			{
				GET_DECRIPTION_FOR_CODE('Divident','GET_DIVIDENT_BANK_DTL',document.all("txtDPId").value + document.all("txtClientId").value ,'txtBankAcctNo,txtBankName,txtMICR,lstBnkAccntType')
			}
		}
	}
		</script>
</HEAD>
	<body language="javascript" onload="body_onload();addhandlers(document.all);InitializeMenuArea();">
		<DIV style="Z-INDEX: 1; LEFT: 40px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 10px">
			<form id="InwardSlips" method="post" runat="server">
				<TABLE width="100%">
					<TR width="100%">
						<TD style="WIDTH: 761px; HEIGHT: 16px" align="left"><asp:label id="lblTitle" runat="server" CssClass="&#13;&#10;&#9;&#9;&#9;&#9;&#9;&#9;Title"
								Font-Size="X-Small" Font-Bold="True" Width="200px" ForeColor="Blue"> ECS Mandate Registration</asp:label><asp:label id="lblMessage" runat="server" Width="330px" ForeColor="Red">Label</asp:label></TD>
					</TR>
					<TR width="100%">
						<td vAlign="top" width="100%">
							<table style="WIDTH: 100%; HEIGHT: 504px">
								<tr>
									<td style="WIDTH: 254px">
										<table style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; WIDTH: 102.19%; BORDER-BOTTOM: 1px solid; HEIGHT: 596px"
											borderColor="aliceblue">
											<TR>
												<TD style="WIDTH: 92px; HEIGHT: 24px">Client&nbsp;ID</TD>
												<TD style="WIDTH: 379px; HEIGHT: 24px"><INPUT class="InputText" id="txtDPId" style="WIDTH: 64px; HEIGHT: 20px" tabIndex="1" readOnly maxLength="8" size="5" name="txtDPId" runat="server"><INPUT class="InputText" id="txtClientId" onblur="Get_Holder_Details();" style="WIDTH: 72px; HEIGHT: 20px"
														tabIndex="1" maxLength="8" onchange="addZerosToLeft(this);" size="6" name="txtClientId" runat="server">&nbsp;<INPUT class="InputButton" id="cmdFromSearchClient" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdClientId_OnClick()"
														tabIndex="2" type="button" value="..." name="cmdFromSearchClient">&nbsp;<FONT color="red">*</FONT><INPUT class="InputText" id="txtfirstholder" style="WIDTH: 170px; HEIGHT: 20px" tabIndex="3"
														maxLength="40" size="25" name="txtfirstholder" runat="server">
												</TD>
											</TR>
											<TR align="left">
												<TD style="WIDTH: 92px; HEIGHT: 24px"></TD>
												<TD style="WIDTH: 379px; HEIGHT: 24px"><INPUT class="InputText" id="txtseconddolder" style="WIDTH: 170px; HEIGHT: 20px" tabIndex="4"
														readOnly maxLength="40" size="43" name="txtseconddolder" runat="server"></TD>
											</TR>
											<TR align="left">
												<TD style="WIDTH: 92px; HEIGHT: 24px"></TD>
												<TD style="WIDTH: 379px; HEIGHT: 24px"><INPUT class="InputText" id="txtthirdholder" style="WIDTH: 170px; HEIGHT: 20px" tabIndex="5"
														readOnly maxLength="40" size="43" name="txtthirdholder" runat="server"></TD>
											</TR>
											<TR>
												<TD style="WIDTH: 92px; HEIGHT: 24px">Mobile No.</TD>
												<TD style="WIDTH: 311px; HEIGHT: 24px"><INPUT class="InputText" id="txtmobileNo" style="WIDTH: 136px; HEIGHT: 20px" tabIndex="6"
														readOnly maxLength="255" size="43" name="txtmobileNo" runat="server"></TD>
											</TR>
											<TR>
												<TD style="WIDTH: 92px; HEIGHT: 24px">EMAIL Id</TD>
												<TD style="WIDTH: 311px; HEIGHT: 24px"><INPUT class="InputText" id="txtemailId" style="WIDTH: 296px; HEIGHT: 20px" tabIndex="7"
														readOnly maxLength="255" size="44" name="txtemailId" runat="server"></TD>
											</TR>
											<TR>
												<TD colSpan="2"><INPUT id="chkdividentbank" onclick="GetDivident_bankDtls();" tabIndex="8" type="checkbox"
														name="chkdividentbank" runat="server">&nbsp; COPY ECS BANK DETAILS FROM 
													DIVIDEND BANK DETAILS</TD>
											</TR>
											<TR>
												<TD style="WIDTH: 92px; HEIGHT: 24px">Bank Acct Holder Name</TD>
												<TD style="WIDTH: 379px; HEIGHT: 24px"><INPUT class="InputText" id="txtBankAcctHdlrName" style="WIDTH: 295px; HEIGHT: 20px" tabIndex="9"
														maxLength="40" size="43" name="txtBankAcctHdlrName" runat="server">&nbsp;<FONT color="red">*</FONT></TD>
											</TR>
											<TR>
												<TD style="WIDTH: 92px; HEIGHT: 17px">Bank&nbsp;Name</TD>
												<TD style="WIDTH: 379px; HEIGHT: 17px"><INPUT class="InputText" id="txtBankName" style="WIDTH: 295px; HEIGHT: 20px" tabIndex="10"
														maxLength="135" size="44" name="txtBankName" runat="server">&nbsp;<FONT color="red">*</FONT></TD>
											</TR>
											<TR>
												<TD style="WIDTH: 92px; HEIGHT: 18px">Bank&nbsp;Branch Name</TD>
												<TD style="WIDTH: 379px; HEIGHT: 18px"><INPUT class="InputText" id="txtBankBranchName" style="WIDTH: 295px; HEIGHT: 20px" tabIndex="11"
														maxLength="135" size="44" name="txtBankBranchName" runat="server">&nbsp;<FONT color="red">*</FONT></TD>
											</TR>
											<TR>
												<TD style="WIDTH: 92px; HEIGHT: 12px">MICR</TD>
												<TD style="WIDTH: 379px; HEIGHT: 12px"><INPUT class="InputText" id="txtMICR" style="WIDTH: 136px; HEIGHT: 20px" tabIndex="12"
														maxLength="9" size="17" name="txtMICR" runat="server">&nbsp;<FONT color="red">*</FONT></TD>
											</TR>
											<TR>
												<TD style="WIDTH: 92px; HEIGHT: 24px">Bank Acct No.</TD>
												<TD style="WIDTH: 379px; HEIGHT: 24px"><INPUT class="InputText" id="txtBankAcctNo" style="WIDTH: 136px; HEIGHT: 20px" tabIndex="13"
														maxLength="18" size="17" name="txtBankAcctNo" runat="server">&nbsp;<FONT color="red">*</FONT></TD>
											</TR>
											<TR>
												<TD style="WIDTH: 92px; HEIGHT: 24px">Bank Acct Type</TD>
												<TD style="WIDTH: 379px; HEIGHT: 24px"><FONT color="red"><SELECT id="lstBnkAccntType" style="WIDTH: 160px" tabIndex="14" name="lstBnkAccntType" runat="server">
															<OPTION selected></OPTION>
														</SELECT><FONT color="red">*</FONT></FONT></TD>
											</TR>
											<TR>
												<TD style="WIDTH: 92px; HEIGHT: 24px">Date Of Effect</TD>
												<TD style="WIDTH: 379px; HEIGHT: 24px"><INPUT class="InputText" id="txtDateOfEffect"  onkeydown="date_onkeydown();"  value="dd/mm/yyyy" style="WIDTH: 136px; HEIGHT: 20px" tabIndex="15"
														maxLength="10" size="17" name="txtDateOfEffect" runat="server">&nbsp;<FONT color="red">*</FONT></TD>
											</TR>
											<TR>
												<TD style="WIDTH: 92px; HEIGHT: 24px">Debit Upper Limit</TD>
												<TD style="WIDTH: 379px; HEIGHT: 24px"><INPUT class="InputText" id="txtDebitUpperLimit" style="WIDTH: 136px; HEIGHT: 20px" tabIndex="16"
														maxLength="9" size="17" name="txtDebitUpperLimit" runat="server">&nbsp;<FONT color="red">*</FONT></TD>
											</TR>
											<TR>
												<TD style="WIDTH: 92px; HEIGHT: 24px">Ledger folio No.</TD>
												<TD style="WIDTH: 379px; HEIGHT: 24px"><INPUT class="InputText" id="txtLedgerFolioNo" style="WIDTH: 136px; HEIGHT: 20px" tabIndex="17"
														maxLength="20" size="17" name="txtLedgerFolioNo" runat="server">&nbsp;</TD>
											</TR>
											<TR>
												<TD style="WIDTH: 92px; HEIGHT: 24px">Remarks</TD>
												<TD style="WIDTH: 379px; HEIGHT: 24px"><INPUT class="InputText" id="txtRemark" style="WIDTH: 295px; HEIGHT: 20px" tabIndex="18"
														maxLength="255" size="43" name="txtRemark" runat="server"></TD>
											</TR>
											<TR>
												<TD style="WIDTH: 92px; HEIGHT: 9px">Entry By</TD>
												<TD style="WIDTH: 379px; HEIGHT: 9px"><INPUT class="InputText" id="txtEntryBy" style="WIDTH: 80px; HEIGHT: 20px" tabIndex="41"
														readOnly maxLength="8" size="8" name="txtEntryBy" runat="server">&nbsp; 
													On&nbsp;&nbsp;&nbsp;&nbsp; <INPUT class="InputText" id="txtEntryOn" style="WIDTH: 130px; HEIGHT: 20px" tabIndex="41"
														readOnly maxLength="8" size="8" name="txtEntryOn" runat="server"></TD>
											</TR>
											<TR>
												<TD style="WIDTH: 92px; HEIGHT: 16px">Authorized&nbsp;By</TD>
												<TD style="WIDTH: 379px; HEIGHT: 16px"><INPUT class="InputText" id="txtAuthBy" style="WIDTH: 80px; HEIGHT: 20px" tabIndex="41"
														readOnly maxLength="8" size="8" name="txtAuthBy" runat="server">&nbsp; 
													On&nbsp;&nbsp;&nbsp;&nbsp; <INPUT class="InputText" id="txtAuthOn" style="WIDTH: 130px; HEIGHT: 20px" tabIndex="41"
														readOnly maxLength="8" size="8" name="txtAuthOn" runat="server"></TD>
											</TR>
											<TR>
												<TD style="WIDTH: 92px; HEIGHT: 16px">Deactivated By
												</TD>
												<TD style="WIDTH: 379px; HEIGHT: 16px"><INPUT class="InputText" id="txtDeactivatedBy" style="WIDTH: 80px; HEIGHT: 20px" tabIndex="41"
														readOnly maxLength="8" size="8" name="txtDeactivatedBy" runat="server">&nbsp; 
													On&nbsp;&nbsp;&nbsp;&nbsp; <INPUT class="InputText" id="txtDeactivatedOn" style="WIDTH: 130px; HEIGHT: 20px" tabIndex="41"
														readOnly maxLength="8" size="8" name="txtDeactivatedOn" runat="server">
												</TD>
											</TR>
											<TR>
												<TD style="WIDTH: 92px; HEIGHT: 16px">Status at BO
												</TD>
												<TD style="WIDTH: 379px; HEIGHT: 16px"><INPUT class="InputText" id="txtStatus" style="WIDTH: 80px; HEIGHT: 20px" tabIndex="42"
														readOnly name="txtStatus" runat="server">&nbsp; TPSL&nbsp;&nbsp;<INPUT class="InputText" id="txtDeactivation_OR_Modification_Status" style="WIDTH: 130px; HEIGHT: 20px"
														tabIndex="43" readOnly name="txtDeactivation_OR_Modification_Status" runat="server">
												</TD>
											</TR>
											<TR>
												<TD style="WIDTH: 100%; HEIGHT: 100%" align="center" colSpan="2">
													<table>
														<tr>
															<td><INPUT class="InputButton" id="cmdNew" style="WIDTH: 80px; HEIGHT: 20px" accessKey="N"
																	onclick="NewEntry();" tabIndex="19" type="button" value="New" name="cmdNew" runat="server">&nbsp;
															</td>
															<td><INPUT class="InputButton" id="cmdSave" style="WIDTH: 80px; HEIGHT: 20px" accessKey="S"
																	onclick="return ValidateEntryForm();" tabIndex="20" type="submit" value="Save" name="cmdSave"
																	runat="server">&nbsp;
															</td>
															<td><INPUT class="InputButton" id="cmdCancel" style="WIDTH: 80px; HEIGHT: 20px" accessKey="C"
																	tabIndex="24" type="submit" value="Cancel" name="cmdCancel" runat="server">
															</td>
														</tr>
														<tr>
															<td><INPUT class="InputButton" id="cmdModify" style="WIDTH: 80px; HEIGHT: 20px" accessKey="M"
																	onclick="return ValidateEntryForm();" tabIndex="21" type="submit" value="Modify" name="cmdModify"
																	runat="server">&nbsp;
															</td>
															<td><INPUT class="InputButton" id="cmdDeactivate" style="WIDTH: 80px; HEIGHT: 20px" accessKey="A"
																	onclick="return ValidateDeactivate();" tabIndex="22" type="submit" value="DeActivate"
																	name="cmdDeactivate" runat="server">&nbsp;
															</td>
															<td><INPUT class="InputButton" id="cmdRelease" style="WIDTH: 80px; HEIGHT: 20px" accessKey="R"
																	onclick="return ValidateRelease();" tabIndex="23" type="submit" value="Release" name="cmdRelease"
																	runat="server">
															</td>
														</tr>
													</table>
												</TD>
											</TR>
											<TR id="MappingDetails">
												<TD colSpan="2"><STRONG></STRONG></TD>
											</TR>
											<TR>
												<TD colSpan="2"></TD>
											</TR>
										</table>
									</td>
									<td vAlign="top" align="left">
										<table style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; WIDTH: 100.22%; BORDER-BOTTOM: 1px solid; HEIGHT: 551px"
											borderColor="aliceblue">
											<tr>
												<td>
													<TABLE id="Table4" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; WIDTH: 100%; BORDER-BOTTOM: 1px solid"
														cellSpacing="0" cellPadding="1" width="100%" border="0">
														<tr width="100%">
															<td style="WIDTH: 146px" width="146"><STRONG>Search Details</STRONG></td>
														</tr>
														<TR>
															<TD style="WIDTH: 146px; HEIGHT: 18px">Client ID From</TD>
															<TD style="WIDTH: 172px"><INPUT class="InputText" id="txtFSearchDpId" style="WIDTH: 64px; HEIGHT: 20px" tabIndex="-1"
																	readOnly maxLength="8" size="4" name="txtFSearchDpId" runat="server"><INPUT class="InputText" id="txtSeachFromClientId" style="WIDTH: 72px; HEIGHT: 20px" tabIndex="24"
																	maxLength="8" onchange="addZerosToLeft(this);CopyTo(this.value,'txtSearchClientIdTo');" size="6" name="txtSeachFromClientId" runat="server">&nbsp;<INPUT class="InputButton" id="Button1" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchFromClientId_OnClick()"
																	tabIndex="25" type="button" value="..." name="cmdFromSearchClient"></TD>
															<TD style="WIDTH: 12px; HEIGHT: 18px">&nbsp;To</TD>
															<TD style="HEIGHT: 18px"><INPUT class="InputText" id="txtTSearchDpId" style="WIDTH: 64px; HEIGHT: 20px" tabIndex="-1"
																	readOnly maxLength="8" size="6" name="txtTSearchDpId" runat="server"><INPUT class="InputText" id="txtSearchClientIdTo" style="WIDTH: 64px; HEIGHT: 20px" tabIndex="26"
																	maxLength="8" onchange="addZerosToLeft(this);" size="5" name="txtSearchClientIdTo" runat="server">&nbsp;<INPUT class="InputButton" id="Button2" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchToClientId_OnClick()"
																	tabIndex="27" type="button" value="..." name="cmdFromSearchClient"></TD>
														</TR>
														<TR>
															<TD style="WIDTH: 146px; HEIGHT: 17px">Bank Name
															</TD>
															<TD style="WIDTH: 59px; HEIGHT: 17px" colSpan="3"><INPUT class="InputText" id="txtSearchBankName" style="WIDTH: 264px; HEIGHT: 20px" tabIndex="28"
																	maxLength="135" size="38" name="txtSearchBankName" runat="server"></TD>
														</TR>
														<TR>
															<TD style="WIDTH: 146px; HEIGHT: 3px">Bank Acct No.</TD>
															<TD style="WIDTH: 172px; HEIGHT: 3px"><INPUT class="InputText" id="txtSearchBankAcctNo" style="WIDTH: 136px; HEIGHT: 20px" tabIndex="29"
																	maxLength="18" size="17" name="txtSearchBankAcctNo" runat="server"></TD>
															<TD style="WIDTH: 12px; HEIGHT: 3px" align="left">MICR</TD>
															<TD style="HEIGHT: 3px"><INPUT class="InputText" id="txtSearchMICR" style="WIDTH: 88px; HEIGHT: 20px" tabIndex="30"
																	maxLength="9" size="9" name="txtSearchMICR" runat="server"></TD>
														</TR>
														<TR>
															<TD style="WIDTH: 146px; HEIGHT: 3px">Status
															</TD>
															<TD style="WIDTH: 172px; HEIGHT: 3px"><SELECT id="lstStatus" style="WIDTH: 136px" tabIndex="31" name="lstStatus" runat="server">
<OPTION value="ALL" selected>ALL</OPTION>
<OPTION value="1001">Captured At BO</OPTION>
<OPTION value="1002">Released At BO</OPTION>
<OPTION value="1003">Canceled</OPTION>
<OPTION value="1004">Exported</OPTION>
<OPTION value="1006">Rejected by TPSL</OPTION>
<OPTION value="1007">Registered</OPTION>
<OPTION value="9008">Modified at BO</OPTION>
<OPTION value="9009">Modified Released</OPTION>
<OPTION value="9010">Modified Export</OPTION>
<OPTION value="9013">Deactivated at BO</OPTION>
<OPTION value="9014">Deactivation Released</OPTION>
<OPTION value="9015">Deactivation Export</OPTION>
<OPTION value="1013">Deactivated at TPSL</OPTION>
																</SELECT></TD>
															<TD style="WIDTH: 12px; HEIGHT: 3px" align="left"></TD>
															<TD style="HEIGHT: 3px"></TD>
														</TR>
														<TR>
															<TD align="right" colSpan="4">&nbsp;<INPUT class="InputButton" id="cmdSearch" style="WIDTH: 80px; HEIGHT: 20px" accessKey="E"
																	onclick="return ValidateSearchDetails();" tabIndex="32" type="submit" value="Search" name="cmdSearch" runat="server">&nbsp;<INPUT class="InputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="C"
																	onclick="cmdCler_Click();" tabIndex="34" type="button" value="Clear" name="cmdClear" runat="server"></TD>
														</TR>
													</TABLE>
													<TABLE style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; WIDTH: 100%; BORDER-BOTTOM: 1px solid; HEIGHT: 398px"
														cellSpacing="0" cellPadding="0" border="0">
														<TR width="100%">
															<TD style="HEIGHT: 20px" align="center" width="100%">
<asp:button id=cmdFirst accessKey={ designtimesp="25165" runat="server" Width="20px" CssClass="InputButton" Height="18px" Text="<<"></asp:button>&nbsp;
																<asp:button id="CmdPrev" accessKey="<" runat="server" CssClass="Inputbutton" Width="20px" Height="18px"
																	Text="<" CausesValidation="False"></asp:button>&nbsp;Page
																<asp:label id="currentpg" runat="server" Width="21px">1</asp:label>&nbsp;Of&nbsp;
																<asp:label id="TotalPg" runat="server" Width="23px">1</asp:label>&nbsp;&nbsp;
																<asp:button id="cmdNext" accessKey=">" runat="server" CssClass="Inputbutton" Width="20px" Height="18px"
																	Text=">" CausesValidation="False"></asp:button>&nbsp; 
<asp:button id=cmdLast accessKey=} designtimesp="25170" runat="server" Width="20px" CssClass="InputButton" Height="18px" Text=">>"></asp:button><INPUT id="HdnUserId" style="WIDTH: 24px; HEIGHT: 19px" type="hidden" size="1" name="HdnUserId"
																	runat="server"> <INPUT id="hdnSaveMode" style="WIDTH: 24px; HEIGHT: 19px" type="hidden" size="1" name="hdnSaveMode"
																	runat="server"> <INPUT id="HdnShowMsg" style="WIDTH: 24px; HEIGHT: 19px" type="hidden" size="1" name="HdnShowMsg"
																	runat="server"> <INPUT id="hdnNew" style="WIDTH: 24px; HEIGHT: 19px" type="hidden" size="1" name="hdnNew"
																	runat="server"> 
                        </SPAN></SPAN></TD>
															<TD style="HEIGHT: 20px" align="right" colSpan="2">&nbsp; </SPAN></TD>
														</TR>
														<TR>
															<TD style="HEIGHT: 2px" colSpan="4"></TD>
														</TR>
														<TR>
															<TD vAlign="top" align="left" colSpan="4">
																<DIV id="divResult" style="OVERFLOW: auto; WIDTH: 100%; HEIGHT: 100%"><asp:xml id="XMlViewECSDetails" runat="server" TransformSource="css/ViewECSDetails.xslt"></asp:xml></DIV>
																&nbsp;
															</TD>
														</TR>
													</TABLE>
												</td>
											</tr>
										</table>
										&nbsp;
									</td>
								</tr>
							</table>
						</td>
					</TR>
				</TABLE>
			</form>
		</DIV>
		<P>&nbsp;</P>
		<P>&nbsp;</P>
	</body>
</HTML>
