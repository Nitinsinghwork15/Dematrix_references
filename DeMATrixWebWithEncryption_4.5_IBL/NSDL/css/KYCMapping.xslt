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
<TH> KRA ID</TH>
<TH> ACCT ID</TH>
<TH> PAN </TH>
<TH> KRA ACK ID</TH>
<TH> KRA HOLDER NAME </TH>
<TH> KYC STATUS</TH>
<TH> CLIENT NAME </TH>
<TH> HOLDER INDICATOR</TH>
<TH> CLIENT ID</TH>
<TH> SELECT </TH>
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

<xsl:attribute name="onclick">
if(lastRowSelected != null)
	lastRowSelected.className="XMLgridRow";

this.className="XMLgridRow_selected";
lastRowSelected = this; 
</xsl:attribute>

<TD><xsl:value-of select="ID"/> </TD>
<TD ><xsl:attribute name="style">cursor:hand </xsl:attribute>
<xsl:choose>
	<xsl:when test="KYC_CODE[. = 1]">
	NDML
	</xsl:when>
	<xsl:when test="KYC_CODE[. = 2]">
	CVL-KRA
	</xsl:when>
</xsl:choose>
</TD>
<TD><xsl:value-of select="ACCT_ID"/> </TD>
<TD><xsl:value-of select="PAN"/> </TD>
<TD><xsl:value-of select="KRA_ACK_ID"/> </TD>
<TD><xsl:value-of select="KRA_HOLDER_NAME"/> </TD>
<TD><xsl:value-of select="KYC_STATUS_DESC"/> </TD>
<TD><xsl:value-of select="CLIENT_NAME"/> </TD>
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

<TD><xsl:value-of select="CLIENT_ID"/> </TD>
<TD align="center"> 
<INPUT TYPE="checkbox" Name="chkMap" >
<xsl:attribute name="ID">chkMap<xsl:value-of select="BO_REF_NUMBER" /></xsl:attribute>
<xsl:attribute name="VALUE"><xsl:value-of select="ACCT_ID" />|<xsl:value-of select="BO_REF_NUMBER" />@<xsl:value-of select="HOLDER_INDICATOR" /></xsl:attribute>
</INPUT>
</TD>
</TR>

</xsl:for-each>


<TR>
</TR>
</TBODY>
</TABLE>
</font>
</xsl:template>
</xsl:stylesheet>

  