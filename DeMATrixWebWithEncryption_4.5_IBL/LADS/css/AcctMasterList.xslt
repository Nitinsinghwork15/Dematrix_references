<?xml version="1.0" encoding="UTF-8" ?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
<xsl:template match="/">
<HEAD>
<script>
	var retVal = new Object();
	var lastRowSelected = null; 
	function setReturnValue(LADS_ACCT_ID,BRANCH_CODE,ACCT_CATEGORY,ACCT_STATUS_CODE,IN_HOUSE,ACCT_NAME,FIRST_HOLDER_NAME,SECOND_HOLDER_NAME,THIRD_HOLDER_NAME,ADDRESS1,ADDRESS2,ADDRESS3,ADDRESS4,CITY,PIN,PHONE,FAX,EMAIL_ID,DP_ID,CLIENT_ID,DP_ACCT_FLAG,DOCUMENTS_RCVD,OD_BANK_AC_NO,OD_REQUEST,BRANCH_PROPOSED_OD,CLIENT_MARGIN,CLIENT_SPECIAL_MARGIN,BRANCH_PROPOSED_INTEREST,HO_SANCTIONED_OD,HO_SANCTIONED_INTEREST,BRANCH_PROPOSED_LIMIT_DATE,HO_SANCTIONED_LIMIT_DATE,CURRENT_LIMIT,OUTSTANDING_AMT,CURRENT_LIMIT_EXPORT_FLAG,BO_STATUS,REJ_REASON,REMARKS,ENTRY_BY,ENTRY_ON,LAST_MODIFIED_BY,LAST_MODIFIED_ON,AUTHORIZED_BY,AUTHORIZED_ON,AUTHORIZED_BY2,AUTHORIZED_ON2,BO_STATUS_DESC,BRANCH_NAME,BRANCH_PROPOSED_LIMIT_DATE1,HO_SANCTIONED_LIMIT_DATE1,ENTRY_ON1,LAST_MODIFIED_ON1,AUTHORIZED_ON1,AUTHORIZED_ON21,REJECTED_BY,REJECTED_ON1,DELETION_REASON)
	{
		document.all("cmdReject").style.display="none";
		document.all("cmdAuthorize").style.display="none";
		document.all("cmdDelete").style.display="none";
		document.all("cmdModifyAccount").style.display="none";
		//alert(document.all("lstAccountStatus").style.visibility);

		var BranchCode = "";
		BranchCode = window.parent.frames("Header").document.all('lblBranch').innerText
		document.all("txtBranchCode").value = BranchCode ;

		if(BO_STATUS == 1001)
		{
			document.all("cmdSave").style.display="none";	
			document.all("cmdUpdate").style.display="inline";
			document.all("cmdDelete").style.display="inline";
			document.all("cmdRelease").style.display="inline";
			//document.all("txtBranchProposedLimitDate").readOnly = "readOnly"
			//document.all("txtHOSanctionedLimitDate").readOnly = "readOnly"
			//document.all("txtHOSanctionedInterest").readOnly = "readOnly"
			//document.all("txtHOSanctionedLimitDate").readOnly = "readOnly"
			SetCtrlMode(BO_STATUS,false);
		}
		else if(BO_STATUS == 1003)
		{
			document.all("cmdSave").style.display="none";	
			document.all("cmdUpdate").style.display="none";
			document.all("cmdDelete").style.display="none";
			document.all("cmdRelease").style.display="none";
			SetCtrlMode(BO_STATUS,true);
		}
		else if (BO_STATUS == 1011)
		{
			if (BranchCode =="000000")
			{
				document.all("cmdUpdate").style.display="inline";
				document.all("cmdSave").style.display="none";
				document.all("cmdRelease").style.display="inline";
				document.all("cmdReject").style.display = "inline";
			}
			else
			{
				document.all("cmdUpdate").style.display="none";
				document.all("cmdSave").style.display="none";
				document.all("cmdRelease").style.display="none";
			}
			//document.all("txtBranchProposedLimitDate").readOnly = false;
			//document.all("txtHOSanctionedLimitDate").readOnly = false;
			//document.all("txtHOSanctionedInterest").readOnly = false;
			//document.all("txtHOSanctionedLimitDate").readOnly = false;
		}
		else if  (BO_STATUS == 1002)
		{
			document.all("cmdRelease").style.display="none";
			document.all("cmdUpdate").style.display="none";
			document.all("cmdSave").style.display="none";
		}
		else if  (BO_STATUS == 1004)
		{
			document.all("cmdUpdate").style.display="none";
			document.all("cmdSave").style.display="none";
		}
		else
		{
			SetCtrlMode(BO_STATUS,false);
		}
		ClearDetails();
		if(BO_STATUS == 1001 || BO_STATUS == 1011 )
		{
			document.all("lstAccountStatus").style.visibility = "hidden"; 
			document.all("lblAccountStatus").innerText= "";
		}	
		else
		{
			document.all("lstAccountStatus").style.visibility = "visible"; 
			document.all("lblAccountStatus").innerText= "Status";
		}
		document.all("txtAcctID").value = LADS_ACCT_ID.trim();
		document.all("txtAcctName").value = ACCT_NAME.trim();
		document.all("txtBranchCode").value = BRANCH_CODE.trim();
		document.all("txtBranchName").value = BRANCH_NAME.trim();
		document.all("lstAcctCategory").value =ACCT_CATEGORY.trim();
		document.all("hdnStatusCode").value =ACCT_STATUS_CODE.trim();
		document.all("hdnCategory").value =ACCT_CATEGORY.trim();
		//alert(ACCT_STATUS_CODE);
		if(ACCT_STATUS_CODE.trim() == "")
		{
			document.all("lstAccountStatus").selectedIndex = 0;
		}
		else
		{
			document.all("lstAccountStatus").value  = ACCT_STATUS_CODE.trim();
		}
		if(CURRENT_LIMIT_EXPORT_FLAG.trim() == "Y")
		{
			document.all("chkCurrentLimitExportFlag").checked = true;
		}
		else if(CURRENT_LIMIT_EXPORT_FLAG.trim() == "N")
		{
			document.all("chkCurrentLimitExportFlag").checked = false;
		}
		else
		{
			document.all("chkCurrentLimitExportFlag").checked = false;
		}
		if(DP_ACCT_FLAG.trim() == "Y")
		{
			document.all("chkIsGuarantor").checked = true;
		}
		else if(DP_ACCT_FLAG.trim() == "N")
		{
			document.all("chkIsGuarantor").checked = false;
		}
		else
		{
			document.all("chkIsGuarantor").checked = false;
		}
		
		document.all("txtFirstHolderName").value =FIRST_HOLDER_NAME.trim();
		document.all("txtSecondHolderName").value = SECOND_HOLDER_NAME.trim();
		document.all("txtThirdHolderName").value =THIRD_HOLDER_NAME.trim();
		document.all("txtAddress1").value =ADDRESS1.trim();
		document.all("txtAddress2").value =ADDRESS2.trim();
		document.all("txtAddress3").value =	ADDRESS3.trim();
		document.all("txtCity").value =CITY.trim()	;
		document.all("txtPin").value = PIN.trim();
		document.all("txtPhoneNo").value =PHONE.trim();
		document.all("txtFaxNo").value =FAX.trim();
		document.all("txtEmailID").value =EMAIL_ID.trim();
		document.all("txtDPID").value =DP_ID.trim();
		document.all("txtClientID").value =CLIENT_ID.trim();
		document.all("txtODACNo").value =OD_BANK_AC_NO.trim();
		document.all("txtClientMargin").value =CLIENT_MARGIN.trim();
		if(CLIENT_SPECIAL_MARGIN.trim()== "" || CLIENT_SPECIAL_MARGIN.trim()== "0")
		{
			document.all("txtSplMargin").value = "";
		}
		else
		{
			document.all("txtSplMargin").value =CLIENT_SPECIAL_MARGIN.trim();
		}
		document.all("txtReqOD").value = OD_REQUEST.trim();
		document.all("txtbranchPropODLimit").value =BRANCH_PROPOSED_OD.trim();
		document.all("txtBranchPropInterest").value =BRANCH_PROPOSED_INTEREST.trim() ;
		document.all("txtHOSanctionedODLimit").value =HO_SANCTIONED_OD.trim();
		document.all("txtHOSanctionedInterest").value =HO_SANCTIONED_INTEREST.trim() ;
		document.all("txtCurrentLimit").value =CURRENT_LIMIT.trim();
		document.all("txtOutstandingLimit").value =OUTSTANDING_AMT.trim() ;
		
		if(BRANCH_PROPOSED_LIMIT_DATE1.trim() != "" )
		{
			document.all("txtBranchProposedLimitDate").value =BRANCH_PROPOSED_LIMIT_DATE1.trim() ;
		}
		else
		{
			document.all("txtBranchProposedLimitDate").value = "dd/mm/yyyy";
			
		}
		if(HO_SANCTIONED_LIMIT_DATE1.trim() != "" )
		{
			document.all("txtHOSanctionedLimitDate").value =HO_SANCTIONED_LIMIT_DATE1.trim() ;
		}
		else
		{
			document.all("txtHOSanctionedLimitDate").value = "dd/mm/yyyy";
		}
		
		document.all("hdnBoStatus").value =BO_STATUS.trim() ;
		document.all("hdnEntryBy").value =ENTRY_BY.trim() ;
		document.all("hdnLastModifiedBy").value =LAST_MODIFIED_BY.trim() ;
		
		document.all("spnFootNote").innerHTML = LADS_ACCT_ID + " : " + BO_STATUS_DESC;
		//alert(ENTRY_ON1);
		
		document.all("spnEntryByOn").innerHTML="";
		document.all("spnLastModifiedByOn").innerHTML ="";
		document.all("spnAuthorizedByOn").innerHTML ="";
		document.all("spnAuthorized2ByOn").innerHTML ="";
		document.all("spnRejectedByOn").innerHTML ="";
		document.all("spnEntryByOn").innerHTML = "Entry By : " + ENTRY_BY +" , On :" + ENTRY_ON1  +" <BR/>";
		if(LAST_MODIFIED_BY.trim() != "")
		{ 

			document.all("spnLastModifiedByOn").innerHTML = "Last Modified By : " + LAST_MODIFIED_BY +" , On : " + LAST_MODIFIED_ON1 ;
		}
		if(AUTHORIZED_BY.trim() != "")	
		{
			document.all("spnAuthorizedByOn").innerHTML = "Authorized By : " + AUTHORIZED_BY +" , On : " + AUTHORIZED_ON1 ;
		}
		if(AUTHORIZED_BY2.trim() != "")
		{
			document.all("spnAuthorized2ByOn").innerHTML = "Second Authorized By : " + AUTHORIZED_BY2 +" , On : " + AUTHORIZED_ON21 ;
		}
		//REJECTED_BY,REJECTED_ON1
		if(REJECTED_BY.trim() != "")
		{
			document.all("spnRejectedByOn").innerHTML = "Rejected By : " + REJECTED_BY +" , On : " + REJECTED_ON1  + "<BR/>" + " Reason: " + DELETION_REASON;
		}
		
		//ENTRY_BY,ENTRY_ON,LAST_MODIFIED_BY,LAST_MODIFIED_ON,AUTHORIZED_BY,AUTHORIZED_ON,AUTHORIZED_BY2,AUTHORIZED_ON2
		if  (BO_STATUS == 1002)
		{
			disableControls();
		}
		
		
		if(BO_STATUS == 1011)
		{
			disableControls();
			document.all("txtHOSanctionedLimitDate").readOnly = false;
			document.all("txtHOSanctionedODLimit").readOnly = false;
			document.all("txtHOSanctionedInterest").readOnly = false;
		}
		
		
		if(document.all("hdnOpMode").value == "CHANGEOD")
		{
			DisableControlsForAccountModificationMode();
		}
		if(document.all("hdnOpMode").value == "RENEW")
		{
			//enableControlsForRenewal();
			/*
			document.all("txtBranchPropODLimit").readOnly = false;
			document.all("txtHOSanctionedODLimit").readOnly = false;
			document.all("txtBranchPropInterest").readOnly = false;
			document.all("txtHOSanctionedInterest").readOnly = false;
			document.all("txtBranchProposedLimitDate").readOnly = false;
			document.all("txtHOSanctionedLimitDate").readOnly = false;
			document.all("txtClientMargin").readOnly = false;
			document.all("txtSplMargin").readOnly = false;
			document.all("txtReqOD").readOnly = false;*/
		}
		if(BO_STATUS == 1022 || BO_STATUS == 1023)
		{
			document.all("cmdAuthorize").style.display="inline";
		}
		
		var OpMode = document.all("hdnOpMode").value;
		if(OpMode == "CLOSURE" )
		{
			disableControls();
			//document.all("lstAccountStatus").style.visibility = "hidden"; 
			//document.all("lblAccountStatus").innerText= "";
			document.all("lstAccountStatus").disabled= true; 
			document.all("lblAccountStatus").innerText= "Account Status";
			setButtonVisibilityForClosure(ACCT_STATUS_CODE,BO_STATUS);
		}	
		if(OpMode == "SUSPEND" )
		{
			disableControls();
			//document.all("lstAccountStatus").style.visibility = "hidden"; 
			//document.all("lblAccountStatus").innerText= "";
			document.all("lstAccountStatus").disabled= true; 
			document.all("lblAccountStatus").innerText= "Account Status";
			setButtonVisibilityForSuspension(ACCT_STATUS_CODE,BO_STATUS);
		}	
		if(OpMode == "RENEW" )
		{
			enableControlsForRenewal();
			//disableControls();
			//document.all("lstAccountStatus").style.visibility = "hidden"; 
			//document.all("lblAccountStatus").innerText= "";
			document.all("lstAccountStatus").disabled= true; 
			document.all("lblAccountStatus").innerText= "Account Status";
			setButtonVisibilityForReNew(ACCT_STATUS_CODE,BO_STATUS);
		}	
		if(OpMode == "REACTIVATE" )
		{
			disableControls();
			//document.all("lstAccountStatus").style.visibility = "hidden"; 
			//document.all("lblAccountStatus").innerText= "";
			document.all("lstAccountStatus").disabled= true; 
			document.all("lblAccountStatus").innerText= "Account Status";
			setButtonVisibilityForReActivation(ACCT_STATUS_CODE,BO_STATUS);
		}	
		if(document.all("lstAccountStatus").style.visibility == "visible")
		{
			document.all("lstAccountStatus").disabled= true;
		}
	}
	
	function SetCtrlMode(sStatus,isDisabled)
	{
			//document.all("txtAcctID").readOnly = isDisabled;
			document.all("txtAcctName").readOnly = isDisabled;
			//document.all("txtBranchCode").readOnly = isDisabled;
			document.all("lstAcctCategory").readOnly = isDisabled;
			document.all("lstAccountStatus").readOnly = isDisabled;
			document.all("txtFirstHolderName").readOnly = isDisabled;
			document.all("txtSecondHolderName").readOnly = isDisabled;
			document.all("txtThirdHolderName").readOnly = isDisabled;
			document.all("txtAddress1").readOnly = isDisabled;
			document.all("txtAddress2").readOnly = isDisabled;
			document.all("txtAddress3").readOnly = isDisabled;
			document.all("txtCity").readOnly = isDisabled;
			document.all("txtPin").readOnly = isDisabled;
			document.all("txtPhoneNo").readOnly = isDisabled;
			document.all("txtFaxNo").readOnly = isDisabled;
			document.all("txtEmailID").readOnly = isDisabled;
			document.all("txtDPID").readOnly = isDisabled;
			document.all("txtClientID").readOnly = isDisabled;
			document.all("txtODACNo").readOnly = isDisabled;
			document.all("txtClientMargin").readOnly = isDisabled;
			document.all("txtReqOD").readOnly = isDisabled;
			document.all("txtbranchPropODLimit").readOnly = isDisabled;
			document.all("txtBranchPropInterest").readOnly = isDisabled;

	}
	
</script>
</HEAD>
<font size="1">
<TABLE BORDER="1" width="100%">
<THEAD ALIGN="CENTER" BGCOLOR="SILVER">
<TR>
<TH> ACCOUNT ID </TH>
<TH> ACCOUNT NAME</TH>
<TH> BRANCH CODE</TH>
<TH> ACCOUNT CATEGORY</TH>
<TH> IN HOUSE</TH>
<TH> DP ID</TH>
<TH> CLIENT ID</TH>
<TH> OD ACCOUNT NO</TH>
<TH> CURRENT LIMIT</TH>
<TH> OUTSTANDING AMOUNT</TH>
<TH> STATUS</TH>
<TH> ACCOUNT <BR/> STATUS</TH>
</TR>
</THEAD>
<TBODY>
<xsl:for-each select="NewDataSet/ACCOUNT_MASTER">
<TR bgcolor="#aabbcc" valign="top">
<xsl:attribute name="id">row<xsl:value-of select="LADS_ACCT_ID" /></xsl:attribute>
<xsl:attribute name="name">row<xsl:value-of select="LADS_ACCT_ID" /></xsl:attribute>
<xsl:attribute name="onmouseover">//this.bgColor="red";
</xsl:attribute>
<xsl:attribute name="onmouseout">//this.bgColor="#999900";
</xsl:attribute>
<xsl:attribute name="style">cursor:hand
</xsl:attribute>
<xsl:attribute name="onclick">
setReturnValue('<xsl:value-of select="LADS_ACCT_ID" />','<xsl:value-of select="BRANCH_CODE" />','<xsl:value-of select="ACCT_CATEGORY" />','<xsl:value-of select="ACCT_STATUS_CODE" />','<xsl:value-of select="IN_HOUSE" />','<xsl:value-of select="ACCT_NAME" />','<xsl:value-of select="FIRST_HOLDER_NAME" />','<xsl:value-of select="SECOND_HOLDER_NAME" />','<xsl:value-of select="THIRD_HOLDER_NAME" />','<xsl:value-of select="ADDRESS1" />','<xsl:value-of select="ADDRESS2" />','<xsl:value-of select="ADDRESS3" />','<xsl:value-of select="ADDRESS4" />','<xsl:value-of select="CITY" />','<xsl:value-of select="PIN" />','<xsl:value-of select="PHONE" />','<xsl:value-of select="FAX" />','<xsl:value-of select="EMAIL_ID" />','<xsl:value-of select="DP_ID" />','<xsl:value-of select="CLIENT_ID" />','<xsl:value-of select="DP_ACCT_FLAG" />','<xsl:value-of select="DOCUMENTS_RCVD" />','<xsl:value-of select="OD_BANK_AC_NO" />','<xsl:value-of select="OD_REQUEST" />','<xsl:value-of select="BRANCH_PROPOSED_OD" />','<xsl:value-of select="CLIENT_MARGIN" />','<xsl:value-of select="CLIENT_SPECIAL_MARGIN" />','<xsl:value-of select="BRANCH_PROPOSED_INTEREST" />','<xsl:value-of select="HO_SANCTIONED_OD" />','<xsl:value-of select="HO_SANCTIONED_INTEREST" />','<xsl:value-of select="BRANCH_PROPOSED_LIMIT_DATE" />','<xsl:value-of select="HO_SANCTIONED_LIMIT_DATE" />','<xsl:value-of select="CURRENT_LIMIT" />','<xsl:value-of select="OUTSTANDING_AMT" />','<xsl:value-of select="CURRENT_LIMIT_EXPORT_FLAG" />','<xsl:value-of select="BO_STATUS" />','<xsl:value-of select="REJ_REASON" />','<xsl:value-of select="REMARKS" />','<xsl:value-of select="ENTRY_BY" />','<xsl:value-of select="ENTRY_ON" />','<xsl:value-of select="LAST_MODIFIED_BY" />','<xsl:value-of select="LAST_MODIFIED_ON" />','<xsl:value-of select="AUTHORIZED_BY" />','<xsl:value-of select="AUTHORIZED_ON" />','<xsl:value-of select="AUTHORIZED_BY2" />','<xsl:value-of select="AUTHORIZED_ON2" />','<xsl:value-of select="BO_STATUS_DESC" />','<xsl:value-of select="BRANCH_NAME" />','<xsl:value-of select="BRANCH_PROPOSED_LIMIT_DATE1" />','<xsl:value-of select="HO_SANCTIONED_LIMIT_DATE1" />','<xsl:value-of select="ENTRY_ON1" />','<xsl:value-of select="LAST_MODIFIED_ON1" />','<xsl:value-of select="AUTHORIZED_ON1" />','<xsl:value-of select="AUTHORIZED_ON21" />','<xsl:value-of select="REJECTED_BY" />','<xsl:value-of select="REJECTED_ON1" />','<xsl:value-of select="DELETION_REASON" />');

if(lastRowSelected != null)
	lastRowSelected.bgColor="#aabbcc";
this.bgColor="ButtonFace";
lastRowSelected = this;
</xsl:attribute>
<xsl:attribute name="ondblclick">
setReturnValue('<xsl:value-of select="LADS_ACCT_ID" />','<xsl:value-of select="BRANCH_CODE" />','<xsl:value-of select="ACCT_CATEGORY" />','<xsl:value-of select="ACCT_STATUS_CODE" />','<xsl:value-of select="IN_HOUSE" />','<xsl:value-of select="ACCT_NAME" />','<xsl:value-of select="FIRST_HOLDER_NAME" />','<xsl:value-of select="SECOND_HOLDER_NAME" />','<xsl:value-of select="THIRD_HOLDER_NAME" />','<xsl:value-of select="ADDRESS1" />','<xsl:value-of select="ADDRESS2" />','<xsl:value-of select="ADDRESS3" />','<xsl:value-of select="ADDRESS4" />','<xsl:value-of select="CITY" />','<xsl:value-of select="PIN" />','<xsl:value-of select="PHONE" />','<xsl:value-of select="FAX" />','<xsl:value-of select="EMAIL_ID" />','<xsl:value-of select="DP_ID" />','<xsl:value-of select="CLIENT_ID" />','<xsl:value-of select="DP_ACCT_FLAG" />','<xsl:value-of select="DOCUMENTS_RCVD" />','<xsl:value-of select="OD_BANK_AC_NO" />','<xsl:value-of select="OD_REQUEST" />','<xsl:value-of select="BRANCH_PROPOSED_OD" />','<xsl:value-of select="CLIENT_MARGIN" />','<xsl:value-of select="CLIENT_SPECIAL_MARGIN" />','<xsl:value-of select="BRANCH_PROPOSED_INTEREST" />','<xsl:value-of select="HO_SANCTIONED_OD" />','<xsl:value-of select="HO_SANCTIONED_INTEREST" />','<xsl:value-of select="BRANCH_PROPOSED_LIMIT_DATE" />','<xsl:value-of select="HO_SANCTIONED_LIMIT_DATE" />','<xsl:value-of select="CURRENT_LIMIT" />','<xsl:value-of select="OUTSTANDING_AMT" />','<xsl:value-of select="CURRENT_LIMIT_EXPORT_FLAG" />','<xsl:value-of select="BO_STATUS" />','<xsl:value-of select="REJ_REASON" />','<xsl:value-of select="REMARKS" />','<xsl:value-of select="ENTRY_BY" />','<xsl:value-of select="ENTRY_ON" />','<xsl:value-of select="LAST_MODIFIED_BY" />','<xsl:value-of select="LAST_MODIFIED_ON" />','<xsl:value-of select="AUTHORIZED_BY" />','<xsl:value-of select="AUTHORIZED_ON" />','<xsl:value-of select="AUTHORIZED_BY2" />','<xsl:value-of select="AUTHORIZED_ON2" />','<xsl:value-of select="BO_STATUS_DESC" />','<xsl:value-of select="BRANCH_NAME" />','<xsl:value-of select="BRANCH_PROPOSED_LIMIT_DATE1" />','<xsl:value-of select="HO_SANCTIONED_LIMIT_DATE1" />','<xsl:value-of select="ENTRY_ON1" />','<xsl:value-of select="LAST_MODIFIED_ON1" />','<xsl:value-of select="AUTHORIZED_ON1" />','<xsl:value-of select="AUTHORIZED_ON21" />','<xsl:value-of select="REJECTED_BY" />','<xsl:value-of select="REJECTED_ON1" />','<xsl:value-of select="DELETION_REASON" />' );
if(lastRowSelected != null)
	lastRowSelected.bgColor="#aabbcc";
this.bgColor="ButtonFace";
lastRowSelected = this;
fnTabClick(1);
</xsl:attribute>
<TD><xsl:value-of select="LADS_ACCT_ID"/> </TD>
<TD><xsl:value-of select="ACCT_NAME"/> </TD>
<TD><xsl:value-of select="BRANCH_CODE"/> </TD>
<TD><xsl:value-of select="ACCT_CATEGORY"/> </TD>
<TD><xsl:value-of select="IN_HOUSE"/> </TD>
<TD><xsl:value-of select="DP_ID"/> </TD>
<TD><xsl:value-of select="CLIENT_ID"/> </TD>
<TD><xsl:value-of select="OD_BANK_AC_NO"/> </TD>
<TD><xsl:value-of select="CURRENT_LIMIT"/> </TD>
<TD><xsl:value-of select="OUTSTANDING_AMT"/> </TD>
<TD><xsl:value-of select="BO_STATUS_DESC"/> </TD>
<TD><xsl:value-of select="ACCT_STATUS_DESC"/> </TD>
</TR>
</xsl:for-each>
<TR>
</TR>
</TBODY>
</TABLE>
</font>
</xsl:template>
</xsl:stylesheet>

  