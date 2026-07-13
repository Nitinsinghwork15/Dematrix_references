<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:template match="/">
<HTML> 
<script>
var RlsCount = 0 ;
var RecordCount =0;
var retVal = new Object();
var lastRowSelected = null; 
var drn="";
var User_ID="";
var Mode = "" ;

function chkrls(flag,ENTRY_BY,ChkBox)
{
	var StrUserId = document.all("HdnUserId").value;
			if(ENTRY_BY.trim() == StrUserId)
			{
					document.all("cmdRelease").disabled=true;
					alert("Maker and Checker cannot be same");
					ChkBox.checked=false;
					return;
			}

			if(flag==true)
			{
			RlsCount = RlsCount + 1;
			}
			else
			{			
			RlsCount = RlsCount - 1;
				if (RlsCount ==-1)
				RlsCount=0;
			}
			if(RlsCount == 0)
			{
				document.all("cmdRelease").disabled=true;
			}
			else
			{
				document.all("cmdRelease").disabled=false;
				document.all("cmdSave").disabled=false;
				document.all("cmdModify").disabled=false;
			}

}
					
function setReturnValue
(	
	CLIENT_ID,BANK_ACCT_HOLDER_NAME,FIRST_HOLDER_NAME,SECOND_HOLDER_NAME,THIRD_HOLDER_NAME,BANK_NAME,BANK_BRANCH_NAME,MICR,BANK_ACCT_NO,
	BANK_ACCT_TYPE,LEDGER_FOLIO_NO,DATE_OF_EFFECT,DEBIT_UPPER_LIMIT,MOBILE_NO,EMAIL_ID,REMARKS,STATUS,ENTRY_BY,ENTRY_ON,
	AUTHO_BY,AUTHO_ON,DEACTIVATED_BY,DEACTIVATED_ON,Deactivation_OR_Modification_Status,CHECKBOX_STATUS
)
{
		if(RlsCount > 0  )
		{
			if(STATUS != '1001' &amp;&amp; Deactivation_OR_Modification_Status != 'Modified at BO' &amp;&amp; Deactivation_OR_Modification_Status != 'Deactivated at BO')
			{
				alert('Please release the selected application first!');
				return;
			}
			
		}
		document.all("chkdividentbank").checked=false;
		var StrUserId = document.all("HdnUserId").value;
		document.all("txtClientId").value = CLIENT_ID.substring(8,16);
		document.all("txtBankAcctHdlrName").value = BANK_ACCT_HOLDER_NAME;
		document.all("txtfirstholder").value = FIRST_HOLDER_NAME
		document.all("txtseconddolder").value = SECOND_HOLDER_NAME
		document.all("txtthirdholder").value = THIRD_HOLDER_NAME
		document.all("txtmobileNo").value = MOBILE_NO
		document.all("txtemailId").value = EMAIL_ID
		document.all("txtBankName").value = BANK_NAME;
		document.all("txtBankBranchName").value = BANK_BRANCH_NAME;
		document.all("txtMICR").value=MICR;
		document.all("txtBankAcctNo").value=BANK_ACCT_NO;
		
		if(BANK_ACCT_TYPE=='10')
		{
			document.all("lstBnkAccntType").selectedIndex=3;
		}
		else if(BANK_ACCT_TYPE=='11')
		{
			document.all("lstBnkAccntType").selectedIndex=2;
		}
		else if(BANK_ACCT_TYPE=='13')
		{
			document.all("lstBnkAccntType").selectedIndex=1;
		}
		else
		{
			document.all("lstBnkAccntType").selectedIndex=0;
		}
		document.all("txtLedgerFolioNo").value=LEDGER_FOLIO_NO;
		document.all("txtDateOfEffect").value=DATE_OF_EFFECT;
		document.all("txtDebitUpperLimit").value=DEBIT_UPPER_LIMIT;
		document.all("txtRemark").value=REMARKS;
		
		document.all("txtEntryBy").value = ENTRY_BY;
		document.all("txtEntryOn").value = ENTRY_ON;
		document.all("txtAuthBy").value = AUTHO_BY;
		document.all("txtAuthOn").value = AUTHO_ON;
		document.all("txtDeactivatedBy").value = "";
		document.all("txtDeactivatedOn").value = "";
		
		if(STATUS.indexOf('Modified') != -1)
		{
		document.all("txtDeactivatedBy").value = DEACTIVATED_BY;
		document.all("txtDeactivatedOn").value = DEACTIVATED_ON;
		}
		
		document.all("txtStatus").value = STATUS;
		document.all("txtDeactivation_OR_Modification_Status").value = Deactivation_OR_Modification_Status;
		
		
		document.all("txtClientId").readOnly=true;
		
		document.all("cmdNew").disabled=false;
		document.all("cmdSave").disabled=true;
		
		document.all("cmdModify").disabled=true;
		
		document.all("cmdDeactivate").disabled=true;
		
		document.all("cmdCancel").disabled=true;
		
		document.all("hdnNew").value="true";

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
		document.all("txtRemark").readOnly=true;
		document.all("chkdividentbank").disabled=true;
		document.all("cmdFromSearchClient").disabled=true;
		document.all("txtClientId").readOnly=true;
		document.all("txtBankAcctHdlrName").readOnly=true;
		document.all("txtBankName").readOnly=true;
		document.all("txtBankBranchName").readOnly=true;



		
		document.all("hdnSaveMode").value="U";
		
		if(STATUS == '1001' || Deactivation_OR_Modification_Status == 'Modified at BO')
		{
			if(ENTRY_BY.trim() == StrUserId)
			{
				document.all("cmdSave").disabled=false;
				document.all("cmdModify").disabled=true;
				document.all("txtBankAcctHdlrName").readOnly=false;
				document.all("txtBankName").readOnly=true;
				document.all("txtBankBranchName").readOnly=true;
				document.all("txtMICR").readOnly=false;
				document.all("txtBankAcctNo").readOnly=false;
				document.all("lstBnkAccntType").readOnly=false;
				document.all("txtDateOfEffect").readOnly=false;
				document.all("txtDebitUpperLimit").readOnly=false;
				document.all("txtLedgerFolioNo").readOnly=false;
				document.all("txtRemark").readOnly=false;
			}
			else
			{
				document.all("cmdModify").disabled=false;
			}
			if(STATUS == '1001')
			{
			document.all("cmdCancel").disabled=false;
			document.all("txtMICR").readOnly=false;
			document.all("txtBankAcctNo").readOnly=false;
			document.all("chkdividentbank").readOnly=false;
			document.all("chkdividentbank").disabled=false;
			}
			
		}
		
		if( STATUS == '1007' &amp;&amp; Deactivation_OR_Modification_Status == 'Registered')
		{
			document.all("cmdModify").disabled=false;
			document.all("cmdDeactivate").disabled=false;
			
		}
		
		
		
}
					


</script>

<font size="1">
<TABLE BORDER="1" width="100%">
<THEAD BGCOLOR="SILVER">
	<TH>Client ID</TH>   
	<TH>Bank Acct Holder Name</TH> 
	<TH>Bank Name</TH>   
	<TH>Bank Acct No.</TH>
	<TH>Status</TH>
	<TH>Release</TH>
</THEAD>
<TBODY>
<xsl:for-each select="NewDataSet/ECSDetails">
<script> RecordCount = RecordCount + 1; </script>
<TR class="XMLgridRow">
<xsl:attribute name="style">cursor:hand
</xsl:attribute>
<xsl:attribute name="onclick">
setReturnValue(
'<xsl:value-of select="CLIENT_ID"/>',
'<xsl:value-of select="BANK_ACCT_HOLDER_NAME"/>',
'<xsl:value-of select="FIRST_HOLDER_NAME"/>',
'<xsl:value-of select="SECOND_HOLDER_NAME"/>',
'<xsl:value-of select="THIRD_HOLDER_NAME"/>',
'<xsl:value-of select="BANK_NAME"/>',
'<xsl:value-of select="BANK_BRANCH_NAME"/>',
'<xsl:value-of select="MICR"/>',
'<xsl:value-of select="BANK_ACCT_NO"/>',
'<xsl:value-of select="BANK_ACCT_TYPE"/>',
'<xsl:value-of select="LEDGER_FOLIO_NO"/>',
'<xsl:value-of select="DATE_OF_EFFECT"/>',
'<xsl:value-of select="DEBIT_UPPER_LIMIT"/>',
'<xsl:value-of select="MOBILE_NO"/>',
'<xsl:value-of select="EMAIL_ID"/>',
'<xsl:value-of select="REMARKS"/>',
'<xsl:value-of select="STATUS"/>',
'<xsl:value-of select="REGISTERED_BY"/>',
'<xsl:value-of select="REGISTERED_ON"/>',
'<xsl:value-of select="AUTHORIZED_BY"/>',
'<xsl:value-of select="AUOTHRIZED_ON"/>',
'<xsl:value-of select="DEACTIVATED_BY"/>',
'<xsl:value-of select="DEACTIVATED_ON"/>',
'<xsl:value-of select="Deactivation_OR_Modification_Status"/>',
'<xsl:value-of select="CHECKBOX_STATUS"/>'
);
if(lastRowSelected != null)
	lastRowSelected.className="XMLgridRow";
this.className="XMLgridRow_selected";
lastRowSelected = this;
</xsl:attribute>
<font size="2">
	<TD><xsl:value-of select="CLIENT_ID"/> </TD>
	<TD><xsl:value-of select="BANK_ACCT_HOLDER_NAME"/></TD>
	<TD><xsl:value-of select="BANK_NAME"/></TD>
	<TD><xsl:value-of select="BANK_ACCT_NO"/></TD>
	<TD><xsl:value-of select="Deactivation_OR_Modification_Status"/></TD>
	<TD>
		<xsl:if test="(STATUS[. = 1001] or Deactivation_OR_Modification_Status[. = 'Modified at BO'] or Deactivation_OR_Modification_Status[. = 'Deactivated at BO'])" >
		<input type="checkBox" >
		<xsl:attribute name="id">chkStatus</xsl:attribute>
		<xsl:attribute name="name">chkStatus</xsl:attribute>
		<xsl:if test="(CHECKBOX_STATUS[. = 'true'])" >
			<xsl:attribute name="disabled"></xsl:attribute>
		</xsl:if>
		<xsl:attribute name="value"><xsl:value-of select="CLIENT_ID" /></xsl:attribute>
		<xsl:attribute name="onclick">chkrls(this.checked,'<xsl:value-of select="REGISTERED_BY"/>',this);</xsl:attribute>
		</input>
		</xsl:if>
	</TD>
</font>
</TR>
</xsl:for-each>
</TBODY>
</TABLE>
</font>

</HTML>
</xsl:template>
</xsl:stylesheet>

  
  