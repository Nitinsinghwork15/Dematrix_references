<?xml version="1.0" encoding="UTF-8" ?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
<xsl:template match="/">
<HEAD>
<script>
	var retVal = new Object();
	var lastRowSelected = null; 
	function setReturnValue(LADS_ACCT_ID,BRANCH_CODE,ACCT_CATEGORY,ACCT_STATUS_CODE,IN_HOUSE,ACCT_NAME,FIRST_HOLDER_NAME,SECOND_HOLDER_NAME,THIRD_HOLDER_NAME,ADDRESS1,ADDRESS2,ADDRESS3,ADDRESS4,CITY,PIN,PHONE,FAX,EMAIL_ID,DP_ID,CLIENT_ID,DP_ACCT_FLAG,DOCUMENTS_RCVD,OD_BANK_AC_NO,OD_REQUEST,BRANCH_PROPOSED_OD,CLIENT_MARGIN,CLIENT_SPECIAL_MARGIN,BRANCH_PROPOSED_INTEREST,HO_SANCTIONED_OD,HO_SANCTIONED_INTEREST,BRANCH_PROPOSED_LIMIT_DATE,HO_SANCTIONED_LIMIT_DATE,CURRENT_LIMIT,OUTSTANDING_AMT,CURRENT_LIMIT_EXPORT_FLAG,BO_STATUS,REJ_REASON,REMARKS,ENTRY_BY,ENTRY_ON,LAST_MODIFIED_BY,LAST_MODIFIED_ON,AUTHORIZED_BY,AUTHORIZED_ON,AUTHORIZED_BY2,AUTHORIZED_ON2,BO_STATUS_DESC,BRANCH_NAME,BRANCH_PROPOSED_LIMIT_DATE1,HO_SANCTIONED_LIMIT_DATE1,NEW_HO_SANCTIONED_OD,NEW_HO_INT,NEW_CLIENT_MARGIN,CHANGE_REQUEST_NO,CHANGE_REQ_STATUS,MODIFY_STATUS,LAST_CHANGES_BY)
	{
		document.all("cmdRelease").style.display="none";
		document.all("cmdUpdate").style.display="inline";
		document.all("cmdSave").style.display="none";
		document.all("lstAccountStatus").style.visibility = "visible"; 
		document.all("lblAccountStatus").innerText= "Status";
		document.all("txtAcctID").value = LADS_ACCT_ID.trim();
		document.all("txtAcctName").value = ACCT_NAME.trim();
		document.all("txtBranchCode").value = BRANCH_CODE.trim();
		document.all("txtBranchName").value = BRANCH_NAME.trim();
		document.all("lstAcctCategory").value =ACCT_CATEGORY.trim();
		if(ACCT_STATUS_CODE.trim() == "")
		{
			document.all("lstAccountStatus").selectedIndex = 0;
		}
		else
		{
			document.all("lstAccountStatus").value  = ACCT_STATUS_CODE.trim();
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
		document.all("txtClientMargin").value =NEW_CLIENT_MARGIN.trim();
		document.all("txtClientMargin").title =CLIENT_MARGIN.trim();
		if(CLIENT_SPECIAL_MARGIN.trim()== "" || CLIENT_SPECIAL_MARGIN == "0")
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
		document.all("txtHOSanctionedODLimit").title =NEW_HO_SANCTIONED_OD.trim();
		document.all("txtHOSanctionedInterest").value =HO_SANCTIONED_INTEREST.trim() ;
		document.all("txtHOSanctionedInterest").title =NEW_HO_INT.trim() ;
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
		document.all("hdnBoStatus").value =MODIFY_STATUS.trim() ; // Added by Swami for checking bo_status from LADS_ACCT_CHANGES and not From LADS_ACCOUNT_MASTER.
		document.all("hdnEntryBy").value =ENTRY_BY.trim() ;
		document.all("hdnLastModifiedBy").value = LAST_CHANGES_BY.trim();
		document.all("hdnChangeRequetNo").value = CHANGE_REQUEST_NO.trim();
		document.all("spnFootNote").innerHTML = LADS_ACCT_ID + " : " + BO_STATUS_DESC;
		DisableControlsForAccountModificationMode();
		
		if(CHANGE_REQ_STATUS.trim() == 1001 || CHANGE_REQ_STATUS.trim() == 1011)
		{
			document.all("cmdReject").style.display="inline";
			document.all("cmdAuthorize").style.display="inline";
			//document.all("cmdModifyAccount").style.display="inline";
		}
		else
		{
			document.all("cmdReject").style.display="none";
			document.all("cmdAuthorize").style.display="none";
			//document.all("cmdModifyAccount").style.display="none";
		}
	}
	
	function SetCtrlMode(sStatus,isDisabled)
	{
			document.all("txtAcctID").readOnly = isDisabled;
			document.all("txtAcctName").readOnly = isDisabled;
			document.all("txtBranchCode").readOnly = isDisabled;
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
<TH> CHANGE REQUEST NO </TH>
<TH> ACCOUNT ID <BR/> NAME</TH>
<TH> HO SANCTIONED OD</TH>
<TH> HO INT </TH>
<TH> CLIENT MARGIN </TH>
<TH> CHANGED BY </TH>
<TH> CHANGED ON </TH>
<TH> STATUS </TH>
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
setReturnValue('<xsl:value-of select="LADS_ACCT_ID" />','<xsl:value-of select="BRANCH_CODE" />','<xsl:value-of select="ACCT_CATEGORY" />','<xsl:value-of select="ACCT_STATUS_CODE" />','<xsl:value-of select="IN_HOUSE" />',"<xsl:value-of select="ACCT_NAME" />","<xsl:value-of select="FIRST_HOLDER_NAME" />","<xsl:value-of select="SECOND_HOLDER_NAME" />","<xsl:value-of select="THIRD_HOLDER_NAME" />","<xsl:value-of select="ADDRESS1" />","<xsl:value-of select="ADDRESS2" />","<xsl:value-of select="ADDRESS3" />","<xsl:value-of select="ADDRESS4" />","<xsl:value-of select="CITY" />",'<xsl:value-of select="PIN" />','<xsl:value-of select="PHONE" />','<xsl:value-of select="FAX" />','<xsl:value-of select="EMAIL_ID" />','<xsl:value-of select="DP_ID" />','<xsl:value-of select="CLIENT_ID" />','<xsl:value-of select="DP_ACCT_FLAG" />','<xsl:value-of select="DOCUMENTS_RCVD" />','<xsl:value-of select="OD_BANK_AC_NO" />','<xsl:value-of select="OD_REQUEST" />','<xsl:value-of select="BRANCH_PROPOSED_OD" />','<xsl:value-of select="CLIENT_MARGIN" />','<xsl:value-of select="CLIENT_SPECIAL_MARGIN" />','<xsl:value-of select="BRANCH_PROPOSED_INTEREST" />','<xsl:value-of select="HO_SANCTIONED_OD" />','<xsl:value-of select="HO_SANCTIONED_INTEREST" />','<xsl:value-of select="BRANCH_PROPOSED_LIMIT_DATE" />','<xsl:value-of select="HO_SANCTIONED_LIMIT_DATE" />','<xsl:value-of select="CURRENT_LIMIT" />','<xsl:value-of select="OUTSTANDING_AMT" />','<xsl:value-of select="CURRENT_LIMIT_EXPORT_FLAG" />','<xsl:value-of select="BO_STATUS" />','<xsl:value-of select="REJ_REASON" />','<xsl:value-of select="REMARKS" />','<xsl:value-of select="ENTRY_BY" />','<xsl:value-of select="ENTRY_ON" />','<xsl:value-of select="LAST_MODIFIED_BY" />','<xsl:value-of select="LAST_MODIFIED_ON" />','<xsl:value-of select="AUTHORIZED_BY" />','<xsl:value-of select="AUTHORIZED_ON" />','<xsl:value-of select="AUTHORIZED_BY2" />','<xsl:value-of select="AUTHORIZED_ON2" />','<xsl:value-of select="BO_STATUS_DESC" />','<xsl:value-of select="BRANCH_NAME" />','<xsl:value-of select="BRANCH_PROPOSED_LIMIT_DATE1" />','<xsl:value-of select="HO_SANCTIONED_LIMIT_DATE1" />','<xsl:value-of select="NEW_HO_SANCTIONED_OD" />','<xsl:value-of select="NEW_HO_INT" />','<xsl:value-of select="NEW_CLIENT_MARGIN" />','<xsl:value-of select="CHANGE_REQUEST_NO" />','<xsl:value-of select="CHANGE_REQ_STATUS" />','<xsl:value-of select="MODIFY_STATUS" />','<xsl:value-of select="LAST_CHANGES_BY" />');
if(lastRowSelected != null)
	lastRowSelected.bgColor="#aabbcc";
this.bgColor="ButtonFace";
lastRowSelected = this;
</xsl:attribute>
<xsl:attribute name="ondblclick">
setReturnValue('<xsl:value-of select="LADS_ACCT_ID" />','<xsl:value-of select="BRANCH_CODE" />','<xsl:value-of select="ACCT_CATEGORY" />','<xsl:value-of select="ACCT_STATUS_CODE" />','<xsl:value-of select="IN_HOUSE" />',"<xsl:value-of select="ACCT_NAME" />","<xsl:value-of select="FIRST_HOLDER_NAME" />","<xsl:value-of select="SECOND_HOLDER_NAME" />","<xsl:value-of select="THIRD_HOLDER_NAME" />","<xsl:value-of select="ADDRESS1" />","<xsl:value-of select="ADDRESS2" />","<xsl:value-of select="ADDRESS3" />","<xsl:value-of select="ADDRESS4" />","<xsl:value-of select="CITY" />",'<xsl:value-of select="PIN" />','<xsl:value-of select="PHONE" />','<xsl:value-of select="FAX" />','<xsl:value-of select="EMAIL_ID" />','<xsl:value-of select="DP_ID" />','<xsl:value-of select="CLIENT_ID" />','<xsl:value-of select="DP_ACCT_FLAG" />','<xsl:value-of select="DOCUMENTS_RCVD" />','<xsl:value-of select="OD_BANK_AC_NO" />','<xsl:value-of select="OD_REQUEST" />','<xsl:value-of select="BRANCH_PROPOSED_OD" />','<xsl:value-of select="CLIENT_MARGIN" />','<xsl:value-of select="CLIENT_SPECIAL_MARGIN" />','<xsl:value-of select="BRANCH_PROPOSED_INTEREST" />','<xsl:value-of select="HO_SANCTIONED_OD" />','<xsl:value-of select="HO_SANCTIONED_INTEREST" />','<xsl:value-of select="BRANCH_PROPOSED_LIMIT_DATE" />','<xsl:value-of select="HO_SANCTIONED_LIMIT_DATE" />','<xsl:value-of select="CURRENT_LIMIT" />','<xsl:value-of select="OUTSTANDING_AMT" />','<xsl:value-of select="CURRENT_LIMIT_EXPORT_FLAG" />','<xsl:value-of select="BO_STATUS" />','<xsl:value-of select="REJ_REASON" />','<xsl:value-of select="REMARKS" />','<xsl:value-of select="ENTRY_BY" />','<xsl:value-of select="ENTRY_ON" />','<xsl:value-of select="LAST_MODIFIED_BY" />','<xsl:value-of select="LAST_MODIFIED_ON" />','<xsl:value-of select="AUTHORIZED_BY" />','<xsl:value-of select="AUTHORIZED_ON" />','<xsl:value-of select="AUTHORIZED_BY2" />','<xsl:value-of select="AUTHORIZED_ON2" />','<xsl:value-of select="BO_STATUS_DESC" />','<xsl:value-of select="BRANCH_NAME" />','<xsl:value-of select="BRANCH_PROPOSED_LIMIT_DATE1" />','<xsl:value-of select="HO_SANCTIONED_LIMIT_DATE1" />','<xsl:value-of select="NEW_HO_SANCTIONED_OD" />','<xsl:value-of select="NEW_HO_INT" />','<xsl:value-of select="NEW_CLIENT_MARGIN" />','<xsl:value-of select="CHANGE_REQUEST_NO" />','<xsl:value-of select="CHANGE_REQ_STATUS" />','<xsl:value-of select="MODIFY_STATUS" />','<xsl:value-of select="LAST_CHANGES_BY" />');

if(lastRowSelected != null)
	lastRowSelected.bgColor="#aabbcc";
this.bgColor="ButtonFace";
lastRowSelected = this;
fnTabClick(1);
</xsl:attribute>
<TD><xsl:value-of select="CHANGE_REQUEST_NO"/> </TD>
<TD><xsl:value-of select="LADS_ACCT_ID"/> <BR/> <xsl:value-of select="ACCT_NAME"/> </TD>
<TD><xsl:value-of select="NEW_HO_SANCTIONED_OD"/> </TD>
<TD><xsl:value-of select="NEW_HO_INT"/> </TD>
<TD><xsl:value-of select="NEW_CLIENT_MARGIN"/> </TD>
<TD><xsl:value-of select="CHANGED_BY"/> </TD>
<TD><xsl:value-of select="CHANGED_ON1"/> </TD>
<TD><xsl:value-of select="CHANGE_REQ_STATUS_DESC"/> </TD>
</TR>
</xsl:for-each>
<TR>
</TR>
</TBODY>
</TABLE>
</font>
</xsl:template>
</xsl:stylesheet>

  