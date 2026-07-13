<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:template match="/">
<TABLE  border="1" width="100%" cellspacing="0" cellpadding="0" style="border-style:solid; border-collapse:collapse; border-width:1px;">
<THEAD ALIGN="CENTER" BGCOLOR="SILVER">
<TH> ID </TH>
<TH> DESCRIPTION  </TH>
</THEAD>
<TBODY>
<xsl:for-each select="NewDataSet/RESPONSE">
<TR class="XMLgridRow">
<xsl:attribute name="onmouseover">//this.bgColor="red";
</xsl:attribute>
<xsl:attribute name="onmouseout">//this.bgColor="#999900";
</xsl:attribute>
<xsl:attribute name="style">cursor:hand
</xsl:attribute>
<font size="2">
<TD><xsl:value-of select="ID"/>  </TD>
<TD><xsl:value-of select="DESRIPTION"/></TD>
</font>
</TR>
</xsl:for-each>
</TBODY>
</TABLE>

<BR/>

<TABLE  border="1" width="100%" cellspacing="0" cellpadding="0" style="border-style:solid; border-collapse:collapse; border-width:1px;">
<THEAD ALIGN="CENTER" BGCOLOR="SILVER">
<TH> TABLE NAME </TH>
<TH> STATEMENT TO DATE  </TH>
<TH> HEAD COUNT  </TH>
<TH> TABLE COUNT  </TH>
<TH> REMARKS  </TH>
</THEAD>
<TBODY>
<xsl:for-each select="NewDataSet/RESPONSE1">
<TR class="XMLgridRow">
<xsl:attribute name="onmouseover">//this.bgColor="red";
</xsl:attribute>
<xsl:attribute name="onmouseout">//this.bgColor="#999900";
</xsl:attribute>
<xsl:attribute name="style">cursor:hand
</xsl:attribute>
<font size="2">
<TD><xsl:value-of select="TABLE_NAME"/>  </TD>
<TD><xsl:value-of select="STATEMENT_TO_DATE"/></TD>
<TD><xsl:value-of select="HEAD_COUNT"/></TD>
<TD><xsl:value-of select="TABLE_COUNT"/></TD>
<TD><xsl:value-of select="REMARKS"/></TD>
</font>
</TR>
</xsl:for-each>
</TBODY>
</TABLE>

</xsl:template>
</xsl:stylesheet>