<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:template match="/">
<HEAD>
<script>
</script>
</HEAD>
<font size="1">
<TABLE BORDER="1" WIDTH="100%">
<THEAD ALIGN="CENTER" BGCOLOR="SILVER" WIDTH='100%'>
<TH> USER ID </TH>
<TH> INST CODE</TH>
<TH> DESCRIPTION </TH>
<TH> VALUE </TH>
</THEAD>
<TBODY>
<SOURCE>
<xsl:for-each select="RESPONSE/USER">
<TR class="XMLgridRow">
<TD><xsl:value-of select="USER_ID"/></TD>
<TD><xsl:value-of select="INST_CODE"/></TD>
<TD><xsl:value-of select="DESCRIPTION"/></TD>
<TD>

<INPUT onkeypress='text_onkeypress()' style='height:20px;TEXT-ALIGN: right' TYPE ='HIDDEN' NAME='USER_ID' >
<xsl:attribute name="VALUE"> 
<xsl:value-of select="USER_ID"/>
</xsl:attribute>
</INPUT>

<INPUT onkeypress='text_onkeypress()' style='height:20px;TEXT-ALIGN: right' TYPE = 'HIDDEN' NAME ='INST_CODE'>
<xsl:attribute name="VALUE"> 
<xsl:value-of select="INST_CODE"/>
</xsl:attribute>
</INPUT>

<INPUT onkeypress='text_onkeypress()' maxLength="13" style='height:20px;TEXT-ALIGN: right' TYPE ='TEXT' CLASS ='INPUTTEXT' NAME='VALUE' >
<xsl:attribute name="VALUE" > 
<xsl:value-of select="VALUE"/>
</xsl:attribute>
</INPUT>

</TD>
</TR>
</xsl:for-each>
<TR>
<TD colspan="5" align="center">
 </TD>
</TR>
</SOURCE>
</TBODY>
</TABLE>
</font>
</xsl:template>
</xsl:stylesheet>

  