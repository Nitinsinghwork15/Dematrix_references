<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:template match="/">
<HTML> 
<HEAD>
<script>
  var retVal = new Object();
  var lastRowSelected = null;

  function window_cancel() {
  lastRowSelected = null;
  window.returnValue =  null;
  return false;
  }

  function setReturnValue(ISIN_DETAILS, CLIENT_DETAILS, PLEDGEE_DETAILS,
  DP_DETAILS,PENDING_QTY, INST_ID, SLIP_NO, SLIP_SR_NO,
  INSTRUCTION_NO, CLIENT_ID,
  PLEDGEE_CLIENT_ID, PLEDGEE_DP_ID, PLEDGE_VALUATION, AGREEMENT_NO ,
  BALANCE_TYPE,ISIN,LOCK_RELEASE_DATE,EXPIRY_DATE,
  PLEDGE_QTY,CLOSED_QTY,INVOKED_QTY,LOCK_REASON,
  IS_BILLABLE,EXECUTION_DATE,REMARKS,REJ_REASON_CODE,
  BO_STATUS,STATUS_CHANGE_DATE_TIME,ENTRY_BY,
  BUSINESS_DATE,ENTRY_ON,LAST_MODIFIED_BY,LAST_MODIFIED_ON ,PLEDGE_IDENTIFIER,EXCHANGEID,UCC_ID,SEGMENT_ID,CC_ID,CM_ID ,TM_ID,CP_ID ,MARGIN_PLEDGE_SEQUENCE_NUMBER)
  {

  retVal.ISIN_DETAILS =ISIN_DETAILS;
  retVal.CLIENT_DETAILS = CLIENT_DETAILS;
  retVal.PLEDGEE_DETAILS = PLEDGEE_DETAILS;
  retVal.DP_DETAILS= DP_DETAILS;
  retVal.PENDING_QTY = PENDING_QTY;
  retVal.INST_ID= INST_ID;
  retVal.SLIP_NO = SLIP_NO;
  retVal.SLIP_SR_NO = SLIP_SR_NO;
  retVal.INSTRUCTION_NO = INSTRUCTION_NO;
  retVal.CLIENT_ID   =CLIENT_ID;
  retVal.PLEDGEE_CLIENT_ID = PLEDGEE_CLIENT_ID;
  retVal.PLEDGEE_DP_ID = PLEDGEE_DP_ID;
  retVal.PLEDGE_VALUATION = PLEDGE_VALUATION;
  retVal.AGREEMENT_NO = AGREEMENT_NO;
  retVal.BALANCE_TYPE = BALANCE_TYPE;
  retVal.ISIN =ISIN;
  retVal.LOCK_RELEASE_DATE = LOCK_RELEASE_DATE;
  retVal.EXPIRY_DATE = EXPIRY_DATE;
  retVal.PLEDGE_QTY = PLEDGE_QTY;
  retVal.CLOSED_QTY = CLOSED_QTY;
  retVal.INVOKED_QTY = INVOKED_QTY;
  retVal.LOCK_REASON = LOCK_REASON;
  retVal.IS_BILLABLE = IS_BILLABLE ;
  retVal.EXECUTION_DATE = EXECUTION_DATE;
  //alert("retVal.EXECUTION_DATE "+retVal.EXECUTION_DATE );
  retVal.REMARKS = REMARKS;
  retVal.REJ_REASON_CODE = REJ_REASON_CODE;
  retVal.BO_STATUS = BO_STATUS;
  retVal.STATUS_CHANGE_DATE_TIME = STATUS_CHANGE_DATE_TIME;
  retVal.ENTRY_BY = ENTRY_BY;
  retVal.BUSINESS_DATE =BUSINESS_DATE;
  retVal.ENTRY_ON = ENTRY_ON;
  retVal.LAST_MODIFIED_BY = LAST_MODIFIED_BY;
  retVal.LAST_MODIFIED_ON	 = LAST_MODIFIED_ON;


  retVal.PLEDGE_IDENTIFIER	 = PLEDGE_IDENTIFIER;
  retVal.EXCHANGEID	 = EXCHANGEID;
  retVal.UCC_ID	 = UCC_ID;
  retVal.SEGMENT_ID	 = SEGMENT_ID;
  retVal.CC_ID	 = CC_ID;
  retVal.CM_ID	 = CM_ID;
  retVal.TM_ID	 = TM_ID;
  retVal.CP_ID	 = CP_ID;
  retVal.MARGIN_PLEDGE_SEQUENCE_NUMBER	 = MARGIN_PLEDGE_SEQUENCE_NUMBER;

  //alert("retVal.LAST_MODIFIED_ON:"+retVal.LAST_MODIFIED_ON);
  }
  function window_onunload() {
  if(lastRowSelected != null)
  window.returnValue = retVal;
  else window.returnValue = null;
  return true;
  }
  function Row_ondblclick()
  {
  window_onunload()
  }
</script>
</HEAD>


<BODY onunload="return window_onunload()" >
<font size="1">
<TABLE BORDER="1" WIDTH="100%" >
<THEAD ALIGN="CENTER" BGCOLOR="SILVER">      
<TR>
<TH ROWSPAN="2">INST NO.</TH>
<TH ROWSPAN="2">INST ID.</TH>
<TH COLSPAN="2">SLIP DETAILS</TH>
<TH ROWSPAN="2">CLIENT</TH>
<TH ROWSPAN="2">PLEDGEE ID</TH>
<TH ROWSPAN="2">PLEDGEE DP </TH>
<TH ROWSPAN="2">AGREEMENT NO</TH>
<TH ROWSPAN="2">ISIN</TH>
</TR>
<TR>
<TH>SR.</TH>
<TH>SLIP NO</TH>
</TR>
</THEAD>
<TBODY>   
<xsl:for-each select="NewDataSet/INST_PLEDGE_CLOSURE">
<!--<xsl:if test='not(string-length(CLIENT_ID)=0)'> -->
<TR class="XMLgridRow">
<xsl:attribute name="onmouseover">//this.bgColor="red";
</xsl:attribute>
<xsl:attribute name="onmouseout">//this.bgColor="#999900";
</xsl:attribute>
<xsl:attribute name="style">cursor:hand
</xsl:attribute>


<xsl:attribute name="onclick">
setReturnValue(
'<xsl:value-of select="ISIN_DETAILS" />',
'<xsl:value-of select="CLIENT_DETAILS" />',
'<xsl:value-of select="PLEDGEE_DETAILS" />',
'<xsl:value-of select="DP_DETAILS" />',
'<xsl:value-of select="PENDING_QTY" />',
'<xsl:value-of select="INST_ID" />',
'<xsl:value-of select="SLIP_NO" />',
'<xsl:value-of select="SLIP_SR_NO" />',
'<xsl:value-of select="INSTRUCTION_NO" />',
'<xsl:value-of select="CLIENT_ID" />',
'<xsl:value-of select="PLEDGEE_CLIENT_ID" />',
'<xsl:value-of select="PLEDGEE_DP_ID" />' ,
'<xsl:value-of select="PLEDGE_VALUATION" />',
'<xsl:value-of select="AGREEMENT_NO" />',
'<xsl:value-of select="BALANCE_TYPE" />',
'<xsl:value-of select="ISIN" />',
'<xsl:value-of select="LOCK_RELEASE_DATE" />',
'<xsl:value-of select="EXPIRY_DATE" />',
'<xsl:value-of select="PLEDGE_QTY" />',
'<xsl:value-of select="CLOSED_QTY" />',
'<xsl:value-of select="INVOKED_QTY" />',
'<xsl:value-of select="LOCK_REASON" />',
'<xsl:value-of select="IS_BILLABLE" />',
'<xsl:value-of select="EXECUTION_DATE" />',
'<xsl:value-of select="REMARKS" />',
'<xsl:value-of select="REJ_REASON_CODE" />',
'<xsl:value-of select="BO_STATUS" />',
'<xsl:value-of select="STATUS_CHANGE_DATE_TIME" />',
'<xsl:value-of select="ENTRY_BY" />',
'<xsl:value-of select="BUSINESS_DATE" />',
'<xsl:value-of select="ENTRY_ON" />',
'<xsl:value-of select="LAST_MODIFIED_BY" />',
'<xsl:value-of select="LAST_MODIFIED_ON" />', 

'<xsl:value-of select="PLEDGE_IDENTIFIER" />' ,
'<xsl:value-of select="EXCHANGEID" />' ,
'<xsl:value-of select="UCC_ID" />' ,
'<xsl:value-of select="SEGMENT_ID" />', 
'<xsl:value-of select="CC_ID" />' ,
'<xsl:value-of select="CM_ID" />' ,
'<xsl:value-of select="TM_ID" />' ,
'<xsl:value-of select="CP_ID" />' ,
'<xsl:value-of select="MARGIN_PLEDGE_SEQUENCE_NUMBER" />' 
);

		if(lastRowSelected != null)
			lastRowSelected.className="XMLgridRow" ;
			objModifyButton = getElementById('cmdModify')
		if (objModifyButton!=null)
			objModifyButton.disabled = false ;
		this.className="XMLgridRow_selected";
		lastRowSelected = this; 
</xsl:attribute>

<xsl:attribute name="ondblclick">
setReturnValue(
'<xsl:value-of select="ISIN_DETAILS" />',
'<xsl:value-of select="CLIENT_DETAILS" />',
'<xsl:value-of select="PLEDGEE_DETAILS" />',
'<xsl:value-of select="DP_DETAILS" />',
'<xsl:value-of select="PENDING_QTY" />',
'<xsl:value-of select="INST_ID" />',
'<xsl:value-of select="SLIP_NO" />',
'<xsl:value-of select="SLIP_SR_NO" />',
'<xsl:value-of select="INSTRUCTION_NO" />',
'<xsl:value-of select="CLIENT_ID" />',
'<xsl:value-of select="PLEDGEE_CLIENT_ID" />',
'<xsl:value-of select="PLEDGEE_DP_ID" />' ,
'<xsl:value-of select="PLEDGE_VALUATION" />',
'<xsl:value-of select="AGREEMENT_NO" />',
'<xsl:value-of select="BALANCE_TYPE" />',
'<xsl:value-of select="ISIN" />',
'<xsl:value-of select="LOCK_RELEASE_DATE" />',
'<xsl:value-of select="EXPIRY_DATE" />',
'<xsl:value-of select="PLEDGE_QTY" />',
'<xsl:value-of select="CLOSED_QTY" />',
'<xsl:value-of select="INVOKED_QTY" />',
'<xsl:value-of select="LOCK_REASON" />',
'<xsl:value-of select="IS_BILLABLE" />',
'<xsl:value-of select="EXECUTION_DATE" />',
'<xsl:value-of select="REMARKS" />',
'<xsl:value-of select="REJ_REASON_CODE" />',
'<xsl:value-of select="BO_STATUS" />',
'<xsl:value-of select="STATUS_CHANGE_DATE_TIME" />',
'<xsl:value-of select="ENTRY_BY" />',
'<xsl:value-of select="BUSINESS_DATE" />',
'<xsl:value-of select="ENTRY_ON" />',
'<xsl:value-of select="LAST_MODIFIED_BY" />',
'<xsl:value-of select="LAST_MODIFIED_ON" />' ,

'<xsl:value-of select="PLEDGE_IDENTIFIER" />' ,
'<xsl:value-of select="EXCHANGEID" />' ,
'<xsl:value-of select="UCC_ID" />' ,
'<xsl:value-of select="SEGMENT_ID" />', 
'<xsl:value-of select="CC_ID" />' ,
'<xsl:value-of select="CM_ID" />' ,
'<xsl:value-of select="TM_ID" />' ,
'<xsl:value-of select="CP_ID" />' ,
'<xsl:value-of select="MARGIN_PLEDGE_SEQUENCE_NUMBER" />' 
);

		if(lastRowSelected != null)
			lastRowSelected.className="XMLgridRow" ;
		objModifyButton = getElementById('cmdModify')
		if (objModifyButton!=null)
			objModifyButton.disabled = false ;
		this.className="XMLgridRow_selected";
		lastRowSelected = this;
		window.close();
</xsl:attribute>


<font size="1">
<TD><xsl:value-of select="INSTRUCTION_NO" /> </TD> 
<TD><xsl:value-of select="INST_ID" /> </TD>
<TD><xsl:value-of select="SLIP_SR_NO" /> </TD>
<TD><xsl:value-of select="SLIP_NO" /> </TD>
<TD><xsl:value-of select="CLIENT_DETAILS" /> </TD>
<TD><xsl:value-of select="PLEDGEE_CLIENT_ID" /> </TD>
<TD><xsl:value-of select="DP_DETAILS" /> </TD>
<TD><xsl:value-of select="AGREEMENT_NO" /> </TD>
<TD>[<xsl:value-of select="ISIN" />] <xsl:value-of select="ISIN_DETAILS" /></TD>

<!-- --> 
</font>
</TR>
<!--</xsl:if> -->
</xsl:for-each>
</TBODY>
</TABLE>
</font>
</BODY>
</HTML>
</xsl:template>
</xsl:stylesheet>

  