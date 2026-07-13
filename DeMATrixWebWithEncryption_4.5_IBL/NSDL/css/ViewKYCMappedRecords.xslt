<?xml version="1.0" encoding="UTF-8" ?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
<xsl:template match="/">
<HEAD>
<script>
var retVal = new Object();
var lastRowSelected = null; 


</script>
</HEAD>
<font size="1">
<TABLE BORDER="1" width="100%">
<THEAD ALIGN="CENTER" BGCOLOR="SILVER">
<TR>
<TH> SR NO</TH>
<TH> ACCT ID</TH>
<TH> HOLDER INDICATOR</TH>
<TH> BO REF NUMBER</TH>
<TH> MAPPED BY/ON</TH>

</TR>

</THEAD>
<TBODY>
<xsl:for-each select="NewDataSet/KYC_MAPPING">
<TR class="XMLgridRow" valign="top">
<xsl:attribute name="onmouseover">//this.bgColor="red";
</xsl:attribute>
<xsl:attribute name="onmouseout">//this.bgColor="#999900";
</xsl:attribute>
<xsl:attribute name="style">cursor:hand
</xsl:attribute>

<TD><xsl:value-of select="ID"/> </TD>
<TD><xsl:value-of select="ACCT_ID"/> </TD>
<TD ><xsl:attribute name="style">cursor:hand </xsl:attribute>
<xsl:choose>
	<xsl:when test="HOLDER_INDICATOR[. = 1]">
	First Holder
	</xsl:when>
	<xsl:when test="HOLDER_INDICATOR[. = 2]">
	Second Holder
	</xsl:when>
	<xsl:when test="HOLDER_INDICATOR[. = 3]">
	Third Holder
	</xsl:when>
</xsl:choose>
</TD>
<TD><xsl:value-of select="BO_REF_NUMBER"/> </TD>
<TD><xsl:value-of select="MAPPED_BY"/> &#160;  <xsl:value-of select="MAPPED_ON"/> </TD>

</TR>

</xsl:for-each>


<TR>
</TR>
</TBODY>
</TABLE>
</font>
</xsl:template>
</xsl:stylesheet>

  