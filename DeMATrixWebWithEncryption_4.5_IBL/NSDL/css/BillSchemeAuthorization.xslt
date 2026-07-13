<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:template match="/">
<script>
var RlsCount = 0 ;
var RecordCount =0;
var lastRowSelected = null;
var CurrUserId = ""; 
function chkrls(flag,ENTRY_BY,ChkBox)
{
	CurrUserId = document.all("hdnCurrentUserId").value;
	if(ENTRY_BY==CurrUserId)
	{	
		ChkBox.checked=false;
		alert('Maker Checker Can Not Be Same'); 
	}
	else
	{
			if(flag==true)
			{
			RlsCount = RlsCount + 1;
			}
			else
			{
			RlsCount = RlsCount - 1;
			}
			if(RlsCount == 0)
			{
			document.all("cmdRelease").disabled="disabled";
			}
			else
			{
			document.all("cmdRelease").disabled=false;
			}
	}

}

function setReturnValueAdhoc(BILL_SCHEME_CODE)
{
 document.all("hdenSchemeCode").value=BILL_SCHEME_CODE;
}


</script>
<font size="1">
<TABLE BORDER="1" width="100%">
<THEAD ALIGN="CENTER" BGCOLOR="SILVER">
<TH>SCHEME CODE </TH>
<TH>SCHEME </TH>
<TH>START DATE</TH>
<TH>END DATE</TH>
<TH>SCHEME TYPE</TH>
<TH>ENTRY BY</TH>
<TH>ENTRY ON</TH>
<TH>SCHEME CHANGE</TH>
<TH>Status</TH>
 </THEAD>
<TBODY>
<xsl:for-each select="NewDataSet/BILL_SCHEMES">
<TR class="XMLgridRow">
<xsl:attribute name="style">cursor:hand
</xsl:attribute>

<xsl:attribute name="onclick">
setReturnValueAdhoc('<xsl:value-of select="BILL_SCHEME_CODE" />');
if(lastRowSelected != null)
	lastRowSelected.className="XMLgridRow";
this.className="XMLgridRow_selected";
lastRowSelected = this;
</xsl:attribute>

<font size="2">
<TD><xsl:value-of select="BILL_SCHEME_CODE" /> </TD>
<TD> <xsl:value-of select="SCHEME_DESC" /> </TD>
<TD> <xsl:value-of select="START_DATE" /> </TD>
<TD> <xsl:value-of select="END_DATE" /> </TD>
<TD> <xsl:value-of select="SCHEME_TYPE" /> </TD>
<TD> <xsl:value-of select="ENTRY_BY" /> </TD>
<TD> <xsl:value-of select="ENTRY_ON" /> </TD>
<TD>
<xsl:choose>
<xsl:when test="SCHEME_CHANGE[. = 'M']">
Manual
</xsl:when>
<xsl:otherwise>
Auto
</xsl:otherwise>
</xsl:choose>
</TD>
<TD>
<xsl:choose>
<xsl:when test="BO_STATUS[. = '1001']">
<INPUT TYPE="checkbox" ID="chkRelease" Name="chkRelease" >
<xsl:attribute name="VALUE"><xsl:value-of select="BILL_SCHEME_CODE" />
</xsl:attribute>
<xsl:attribute name="onclick">chkrls(this.checked,'<xsl:value-of select="ENTRY_BY" />',this);
</xsl:attribute>
</INPUT>

</xsl:when>
<xsl:when test="BO_STATUS[. = '1002']">
Released
</xsl:when>
<xsl:when test="BO_STATUS[. = '1003']">
Canceled
</xsl:when>
 <xsl:when test="BO_STATUS[. = 9999]">
	Released
</xsl:when>
<xsl:otherwise>
unknown
</xsl:otherwise>
</xsl:choose>
</TD>
</font>
</TR>
</xsl:for-each>
</TBODY>
</TABLE>
</font>
</xsl:template>
</xsl:stylesheet>

  