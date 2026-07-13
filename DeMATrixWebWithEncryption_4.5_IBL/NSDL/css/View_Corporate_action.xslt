<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" 
 xmlns:ms="urn:schemas-microsoft-com:xslt" version="1.0">
<xsl:template match="/">
<HEAD>
<script>
var RecordCount =0;
var retVal = new Object();
var lastRowSelected = null; 
function setReturnValue(
SHR_ORDER_NO,DM_ORDER_NO,DEBIT_ISIN,DEBIT_COMPANY_NAME,CREDIT_ISIN,CREDIT_COMPANY_NAME ,MARKET_TYPE_CODE,
SETTLEMENT_NO,ACA_TYPE_CODE ,ACA_EXECUTION_DATE ,CREDIT_MULTIPLICATION_FACTOR,
DEBIT_MULTIPLICATION_FACTOR,ACA_DESCRIPTION,ACA_STATUS_CODE,ACA_STATUS_DESCRIPTION,
BASE_ISIN,RECORD_DATE,ALLOTMENT_DATE)
{
document.all("txtDebitISIN").value = DEBIT_ISIN ;
document.all("txtDebitCompanyName").value = DEBIT_COMPANY_NAME ;
document.all("txtCreditISIN").value = CREDIT_ISIN;
document.all("txtCreditCompanyName").value = CREDIT_COMPANY_NAME ;
document.all("txtShrNo").value = SHR_ORDER_NO;
document.all("txtDMOrderNo").value = DM_ORDER_NO; 
document.all("txtMarketType").value = MARKET_TYPE_CODE;
document.all("txtAcaType").value = ACA_TYPE_CODE; 
document.all("txtDebitFactor").value = DEBIT_MULTIPLICATION_FACTOR;
document.all("txtCreditFactor").value = CREDIT_MULTIPLICATION_FACTOR;
document.all("txtAcaDesc").value = ACA_DESCRIPTION;
document.all("txtAcaStatus").value = ACA_STATUS_CODE; 
document.all("txtAcaStatus").value = ACA_STATUS_DESCRIPTION ; 
document.all("txtSettlementNo").value = SETTLEMENT_NO;

/*ACA_EXECUTION_DATE 
BASE_ISIN
RECORD_DATE
ALLOTMENT_DATE
*/
}
</script>
</HEAD>
<font size="1">
<TABLE BORDER="1" width="100%" >
<THEAD ALIGN="CENTER" BGCOLOR="SILVER">
<TH> ID </TH>
<TH> DEBIT ISIN </TH>
<TH> CREDIT ISIN </TH>
<TH> EXECUTION DATE</TH>
</THEAD>
<TBODY>
<xsl:for-each select="NewDataSet/CORPORATE_ACTION">

<script> RecordCount = RecordCount + 1; </script>

<TR class="XMLgridRow">
<xsl:attribute name="onmouseover">//this.bgColor="red";
</xsl:attribute>
<xsl:attribute name="onmouseout">//this.bgColor="#999900";
</xsl:attribute>
<xsl:attribute name="style">cursor:hand
</xsl:attribute>
<xsl:attribute name="onclick">
setReturnValue(
'<xsl:value-of select="SHR_ORDER_NO"/>',
'<xsl:value-of select="DM_ORDER_NO"/>',
'<xsl:value-of select="DEBIT_ISIN"/>','<xsl:value-of select="DEBIT_COMPANY_NAME"/>',
'<xsl:value-of select="CREDIT_ISIN "/>','<xsl:value-of select="CREDIT_COMPANY_NAME"/>',
'<xsl:value-of select="MARKET_TYPE_CODE"/>',
'<xsl:value-of select="SETTLEMENT_NO"/>','<xsl:value-of select="ACA_TYPE_CODE "/>',
'<xsl:value-of select="ACA_EXECUTION_DATE"/>', '<xsl:value-of select="CREDIT_MULTIPLICATION_FACTOR"/>',
'<xsl:value-of select="DEBIT_MULTIPLICATION_FACTOR"/>','<xsl:value-of select="ACA_DESCRIPTION"/>',
'<xsl:value-of select="ACA_STATUS_CODE"/>','<xsl:value-of select="ACA_STATUS_DESCRIPTION"/>',
'<xsl:value-of select="BASE_ISIN"/>',
'<xsl:value-of select="RECORD_DATE"/>','<xsl:value-of select="ALLOTMENT_DATE"/>')

if(lastRowSelected != null)
	lastRowSelected.className="XMLgridRow";
this.className="XMLgridRow_selected";
lastRowSelected = this;
</xsl:attribute>

<font size="2">
<TD><xsl:value-of select="ID"/>  </TD>
<TD><xsl:value-of select="DEBIT_ISIN"/> </TD>
<TD><xsl:value-of select="CREDIT_ISIN "/> </TD>
<TD><xsl:value-of select="ACA_EXECUTION_DATE"/> </TD> 
</font>
</TR>
</xsl:for-each>
</TBODY>
</TABLE>
<span id="ResultSpan" style="display:none" class="labelerror">No Records found</span>
<script>
if(RecordCount == 0)
{
document.all("ResultSpan").style.display="block";
}
</script>
</font>
</xsl:template>
</xsl:stylesheet>
 