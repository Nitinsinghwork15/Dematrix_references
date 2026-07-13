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
function setReturnValue(ISIN_DETAILS,
CLIENT_DETAILS,DP_DETAILS,INST_ID,SLIP_NO,SLIP_SR_NO,
INSTRUCTION_NO,PLEDGE_NO,CLIENT_ID,PLEDGOR_CLIENT_ID,
PLEDGOR_DP_ID,PLEDGED_POSITION 
,AGREEMENT_NO ,TRANS_TYPE,ISIN 
,LOCK_RELEASE_DATE ,CLOSURE_DATE,PLEDGE_QTY ,
CLOSED_QTY ,INVOKED_QTY ,PENDING_QTY,LOCK_REASON ,
IS_BILLABLE,EXECUTION_DATE,REMARKS,
REJECT_REASON_CODE_1,REJECT_REASON_CODE_2,REJECT_REASON_CODE_3,
REJECT_REASON_CODE_4,BO_STATUS,STATUS_CHANGE_DATE_TIME ,
ENTRY_BY,BUSINESS_DATE,ENTRY_ON ,LAST_MODIFIED_ON, PLEDGOR_CLIENT_NAME, CLIENT_NAME, DP_ID,
ORIGINAL_ORDER_REFERENCE, MARGIN_PLEDGE_REPLEDGE_INDICATOR, CHANNEL_INDICATOR
)
{
	
retVal.ISIN_DETAILS	 =ISIN_DETAILS;
retVal.CLIENT_DETAILS = PLEDGOR_CLIENT_NAME; //CLIENT_DETAILS;
retVal.DP_DETAILS=	DP_DETAILS;
retVal.INST_ID=	INST_ID;
retVal.SLIP_NO=	SLIP_NO;
retVal.SLIP_SR_NO	=SLIP_SR_NO;
retVal.INSTRUCTION_NO=	INSTRUCTION_NO;
retVal.PLEDGE_NO = PLEDGE_NO;
retVal.CLIENT_ID=	CLIENT_ID;
retVal.PLEDGOR_CLIENT_ID=	PLEDGOR_CLIENT_ID;
retVal.PLEDGOR_DP_ID=	PLEDGOR_DP_ID;
retVal.PLEDGED_POSITION =	PLEDGED_POSITION ;
retVal.AGREEMENT_NO =	AGREEMENT_NO ;
retVal.TRANS_TYPE=	TRANS_TYPE;
retVal.ISIN =	ISIN ;
retVal.LOCK_RELEASE_DATE=	LOCK_RELEASE_DATE;


retVal.CLOSURE_DATE	=CLOSURE_DATE;
retVal.PLEDGE_QTY =	PLEDGE_QTY ;
retVal.CLOSED_QTY =	CLOSED_QTY ;
retVal.INVOKED_QTY =	INVOKED_QTY ;
//alert("xslt: PENDING_QTY: "+PENDING_QTY  );
retVal.PENDING_QTY =	PENDING_QTY ;
retVal.LOCK_REASON =	LOCK_REASON ;
retVal.IS_BILLABLE=	IS_BILLABLE;
retVal.EXECUTION_DATE=	EXECUTION_DATE;
retVal.REMARKS=	REMARKS;
retVal.REJECT_REASON_CODE_1=REJECT_REASON_CODE_1;
retVal.REJECT_REASON_CODE_2=REJECT_REASON_CODE_2;
retVal.REJECT_REASON_CODE_3=REJECT_REASON_CODE_3;	
retVal.REJECT_REASON_CODE_4=REJECT_REASON_CODE_4;
retVal.BO_STATUS=	BO_STATUS;
retVal.STATUS_CHANGE_DATE_TIME	= STATUS_CHANGE_DATE_TIME ;
retVal.ENTRY_BY=	ENTRY_BY;
retVal.BUSINESS_DATE= BUSINESS_DATE;
retVal.ENTRY_ON=  ENTRY_ON ;
retVal.LAST_MODIFIED_ON = LAST_MODIFIED_ON ;
retVal.CLIENT_NAME = CLIENT_NAME;
retVal.PLEDGOR_CLIENT_NAME = PLEDGOR_CLIENT_NAME;
retVal.DP_ID = DP_ID;
retVal.ORIGINAL_ORDER_REFERENCE = ORIGINAL_ORDER_REFERENCE;
retVal.MARGIN_PLEDGE_REPLEDGE_INDICATOR = MARGIN_PLEDGE_REPLEDGE_INDICATOR;
retVal.CHANNEL_INDICATOR = CHANNEL_INDICATOR;
 
}
function window_onunload() {
//alert(retVal.BankCode+"\n" +retVal.BankName+"\n" +retVal.BranchCode+"\n" +retVal.BranchName+"\n" +retVal.MICR); 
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

<TH >PLEDGE NO</TH>
<TH >CLIENT ID</TH>
<TH >CLIENT NAME</TH>
<TH >OTHER DP ID</TH>
<TH >OTHER DP NAME</TH>
<TH >OTHER CLIENT ID</TH>
<TH >OTHER CLIENT NAME</TH>
<TH >AGREEMENT NO</TH>
<TH >ISIN</TH>
</TR>

</THEAD>
<TBODY>   
<xsl:for-each select="NewDataSet/INST_PLEDGE_MASTER">
<!--<xsl:if test='not(string-length(CLIENT_ID)=0)'> -->
<TR class="XMLgridRow">
<xsl:attribute name="onmouseover">//this.bgColor="red";
</xsl:attribute>
<xsl:attribute name="onmouseout">//this.bgColor="#999900";
</xsl:attribute>
<xsl:attribute name="style">cursor:hand
</xsl:attribute>

<xsl:attribute name="onclick">
setReturnValue('<xsl:value-of select="ISIN_DETAILS" />',
'<xsl:value-of select="CLIENT_DETAILS" />',
'<xsl:value-of select="DP_DETAILS" />',
'<xsl:value-of select="INST_ID" />',
'<xsl:value-of select="SLIP_NO" />',
'<xsl:value-of select="SLIP_SR_NO" />',
'<xsl:value-of select="INSTRUCTION_NO" />',
'<xsl:value-of select="PLEDGE_NO" />',
'<xsl:value-of select="CLIENT_ID" />',
'<xsl:value-of select="PLEDGOR_CLIENT_ID" />',
'<xsl:value-of select="PLEDGOR_DP_ID" />',
'<xsl:value-of select="PLEDGED_POSITION" />' ,
'<xsl:value-of select="AGREEMENT_NO" />',
'<xsl:value-of select="TRANS_TYPE" />',
'<xsl:value-of select="ISIN" />',
'<xsl:value-of select="LOCK_RELEASE_DATE" />',
'<xsl:value-of select="CLOSURE_DATE" />',
'<xsl:value-of select="PLEDGE_QTY" />',
'<xsl:value-of select="CLOSED_QTY" />',
'<xsl:value-of select="INVOKED_QTY" />',
'<xsl:value-of select="PENDING_QTY" />',
'<xsl:value-of select="LOCK_REASON" />',
'<xsl:value-of select="IS_BILLABLE" />',
'<xsl:value-of select="EXECUTION_DATE" />',
'<xsl:value-of select="REMARKS" />',
'<xsl:value-of select="REJECT_REASON_CODE_1" />',
'<xsl:value-of select="REJECT_REASON_CODE_2" />',
'<xsl:value-of select="REJECT_REASON_CODE_3" />',
'<xsl:value-of select="REJECT_REASON_CODE_4" />',
'<xsl:value-of select="BO_STATUS" />',
'<xsl:value-of select="STATUS_CHANGE_DATE_TIME" />',
'<xsl:value-of select="ENTRY_BY" />',
'<xsl:value-of select="BUSINESS_DATE" />',
'<xsl:value-of select="ENTRY_ON" />',
'<xsl:value-of select="LAST_MODIFIED_ON" />',
'<xsl:value-of select="PLEDGOR_CLIENT_NAME" />', 
'<xsl:value-of select="CLIENT_NAME" />',
'<xsl:value-of select="PLEDGEE_DP_ID" />',
'<xsl:value-of select="ORIGINAL_ORDER_REFERENCE" />',
'<xsl:value-of select="MARGIN_PLEDGE_REPLEDGE_INDICATOR" />',
'<xsl:value-of select="CHANNEL_INDICATOR" />'
);

		if(lastRowSelected != null)
			lastRowSelected.className="XMLgridRow";
			objModifyButton = getElementById('cmdModify')
		if (objModifyButton!=null)
			objModifyButton.disabled = false ;
		this.className="XMLgridRow_selected";
		lastRowSelected = this; 
</xsl:attribute>

<xsl:attribute name="ondblclick">
	setReturnValue('<xsl:value-of select="ISIN_DETAILS" />',
'<xsl:value-of select="CLIENT_DETAILS" />',
'<xsl:value-of select="DP_DETAILS" />',
'<xsl:value-of select="INST_ID" />',
'<xsl:value-of select="SLIP_NO" />',
'<xsl:value-of select="SLIP_SR_NO" />',
'<xsl:value-of select="INSTRUCTION_NO" />',
'<xsl:value-of select="PLEDGE_NO" />',
'<xsl:value-of select="CLIENT_ID" />',
'<xsl:value-of select="PLEDGOR_CLIENT_ID" />',
'<xsl:value-of select="PLEDGOR_DP_ID" />',
'<xsl:value-of select="PLEDGED_POSITION" />' ,
'<xsl:value-of select="AGREEMENT_NO" />',
'<xsl:value-of select="TRANS_TYPE" />',
'<xsl:value-of select="ISIN" />',
'<xsl:value-of select="LOCK_RELEASE_DATE" />',
'<xsl:value-of select="CLOSURE_DATE" />',
'<xsl:value-of select="PLEDGE_QTY" />',
'<xsl:value-of select="CLOSED_QTY" />' ,
'<xsl:value-of select="INVOKED_QTY" />',
'<xsl:value-of select="PENDING_QTY" />',
'<xsl:value-of select="LOCK_REASON" />',
'<xsl:value-of select="IS_BILLABLE" />',
'<xsl:value-of select="EXECUTION_DATE" />',
'<xsl:value-of select="REMARKS" />',
'<xsl:value-of select="REJECT_REASON_CODE_1" />',
'<xsl:value-of select="REJECT_REASON_CODE_2" />',
'<xsl:value-of select="REJECT_REASON_CODE_3" />',
'<xsl:value-of select="REJECT_REASON_CODE_4" />',
'<xsl:value-of select="BO_STATUS" />',
'<xsl:value-of select="STATUS_CHANGE_DATE_TIME" />',
'<xsl:value-of select="ENTRY_BY" />',
'<xsl:value-of select="BUSINESS_DATE" />',
'<xsl:value-of select="ENTRY_ON" />' ,
'<xsl:value-of select="LAST_MODIFIED_ON" />',
'<xsl:value-of select="PLEDGOR_CLIENT_NAME" />',
'<xsl:value-of select="CLIENT_NAME" />',
'<xsl:value-of select="PLEDGEE_DP_ID" />',
'<xsl:value-of select="ORIGINAL_ORDER_REFERENCE" />',
'<xsl:value-of select="MARGIN_PLEDGE_REPLEDGE_INDICATOR" />',
'<xsl:value-of select="CHANNEL_INDICATOR" />'
);

		if(lastRowSelected != null)
			lastRowSelected.className="XMLgridRow";
		objModifyButton = getElementById('cmdModify')
		if (objModifyButton!=null)
			objModifyButton.disabled = false ;
		this.className="XMLgridRow_selected";
		lastRowSelected = this;
		window.close();
</xsl:attribute>


<font size="1">



<TD><xsl:value-of select="PLEDGE_NO" /> </TD>

<TD><xsl:value-of select="CLIENT_ID" /> </TD>
<TD><xsl:value-of select="CLIENT_NAME" /> </TD>
<TD><xsl:value-of select="PLEDGOR_DP_ID" /> </TD>
<TD><xsl:value-of select="DP_DETAILS" /> </TD>
<TD><xsl:value-of select="PLEDGOR_CLIENT_ID" /> </TD>
<TD><xsl:value-of select="PLEDGOR_CLIENT_NAME" /> </TD>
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

  