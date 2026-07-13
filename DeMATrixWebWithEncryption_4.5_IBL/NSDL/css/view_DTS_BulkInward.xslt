<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:template match="/">
<HTML> 
<script type="text/javascript">
var RecordCount =0;
var RetVal = new Object();
var lastRowSelected = null; 


function window_cancel()
 {
	lastRowSelected = null;
    window.returnValue = null;	
    return false;    
 }
function window_onunload() 
{
    if(lastRowSelected != null)
		window.returnValue = RetVal;
	else window.returnValue = null;	
		return true;    
}
function Row_ondblclick()
{
	window_onunload();
}

</script>
<BODY>
<font size="1">
<span id = "spnBulkInward">
<TABLE id="tblBulkInward" BORDER="1" width="100%">
<THEAD ALIGN="CENTER" BGCOLOR="SILVER">
<TR>
	<TH>INWARD_ID</TH>
	<TH>CLIENT_ID</TH>
	<TH>ERR_MSG</TH>
	<TH>FIRST_HOLDER_NAME</TH>
	<TH>BENEFICIARY_TYPE</TH>
	<TH>BENEFICIARY_CATEGORY</TH>
	<TH>BENEFICIARY_STATUS</TH>
	<TH>KYC_FLAG</TH>
	<TH>KYC_REASON</TH>
	<TH>NOMINEE_FLAG</TH>
	<TH>BILL_SCHEME_CODE</TH>
	<TH>BILL_SCHEME</TH>
	<TH>LAST_TRANSACTED_DATE</TH>
	<TH>LAST_BILL_AMT</TH>
	<TH>LAST_BILL_FROM_DATE</TH>
	<TH>LAST_BILL_TO_DATE</TH>
	<TH>LAST_TMP_BILL_AMT</TH>
	<TH>LAST_TMP_BILL_AMT_WITHOUTHOLDING</TH>
	<TH>LAST_TMP_BILL_FROM_DATE</TH>
	<TH>LAST_TMP_BILL_TO_DATE</TH>
	<TH>DORMANT_BILL_AMT</TH>
	<TH>UNPRINTED_BILL_AMT</TH>
	<TH>LEDGER_OUTSTANDING</TH>
	<TH>INT_ON_OUTSTANDING</TH>
	<TH>POSSIBLE_DUES</TH>
	<TH>TRADING_ID</TH>
	<TH>HOLDING_AVAILABLE</TH>
	<TH>TOTAL_VALUATION</TH>
	
</TR>
 </THEAD>
<TBODY>
<xsl:for-each select="NewDataSet/BULK_INWARD">
 <script> RecordCount = RecordCount + 1; </script>
<TR class="XMLgridRow">
<xsl:attribute name="style">cursor:hand
</xsl:attribute>
<TD><xsl:value-of select="Inward_Id"/></TD>
<TD><xsl:value-of select="CLIENT_ID"/></TD>
<TD><xsl:value-of select="Err_Msg"/></TD>
<TD><xsl:value-of select="FIRST_HOLDER_NAME"/></TD>
<TD><xsl:value-of select="BENEFICIARY_TYPE"/></TD>
<TD><xsl:value-of select="BENEFICIARY_CATEGORY"/></TD>
<TD><xsl:value-of select="BENEFICIARY_STATUS"/></TD>
<TD><xsl:value-of select="KYC_FLAG"/></TD>
<TD><xsl:value-of select="KYC_REASON"/></TD>
<TD><xsl:value-of select="NOMINEE_FLAG"/></TD>
<TD><xsl:value-of select="BILL_SCHEME_CODE"/></TD>
<TD><xsl:value-of select="BILL_SCHEME"/></TD>
<TD><xsl:value-of select="LAST_TRANSACTED_DATE"/></TD>
<TD><xsl:value-of select="LAST_BILL_AMT"/></TD>
<TD><xsl:value-of select="LAST_BILL_FROM_DATE"/></TD>
<TD><xsl:value-of select="LAST_BILL_TO_DATE"/></TD>
<TD><xsl:value-of select="LAST_TMP_BILL_AMT"/></TD>
<TD><xsl:value-of select="LAST_TMP_BILL_AMT_WITHOUTHOLDING"/></TD>
<TD><xsl:value-of select="LAST_TMP_BILL_FROM_DATE"/></TD>
<TD><xsl:value-of select="LAST_TMP_BILL_TO_DATE"/></TD>
<TD><xsl:value-of select="DORMANT_BILL_AMT"/></TD>
<TD><xsl:value-of select="UNPRINTED_BILL_AMT"/></TD>
<TD><xsl:value-of select="LEDGER_OUTSTANDING"/></TD>
<TD><xsl:value-of select="INT_ON_OUTSTANDING"/></TD>
<TD><xsl:value-of select="POSSIBLE_DUES"/></TD>
<TD><xsl:value-of select="TRADING_ID"/></TD>
<TD><xsl:value-of select="HOLDING_AVAILABLE"/></TD>
<TD><xsl:value-of select="TOTAL_VALUATION"/></TD>

</TR>
</xsl:for-each>
</TBODY>
</TABLE>
</span>
<span id="ResultSpan" style="display:none" class="labelerror">No Records found</span>
<script>
if(RecordCount == 0)
{
 document.all("ResultSpan").style.display="block";
}
</script>
</font>
</BODY>
</HTML>
</xsl:template>
</xsl:stylesheet>
  