<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:template match="/">
<font size="1">
<TABLE BORDER="1">
<THEAD ALIGN="CENTER" BGCOLOR="SILVER">
<TR>
<TH> INST ID </TH>
<TH> INSTRUCTION </TH>
<TH> SERIES LENGTH </TH>
<TH> NUMBER LENGTH</TH>
</TR>

</THEAD>
<TBODY>
<xsl:for-each select="NewDataSet/Table1">
<TR class="XMLgridRow">
<TD><xsl:value-of select="INST_CODE"/> </TD>
<TD><xsl:value-of select="DESCRIPTION"/> </TD>
<TD align="center" ><INPUT TYPE="TEXT" class="inputtext" style="height:20px" size="3" maxlength="2"></INPUT></TD>
<TD align="center"><INPUT TYPE="TEXT" class="inputtext" height="20px" style="height:20px" size="3" maxlength="2"></INPUT></TD>
</TR>
</xsl:for-each>
<TR>
</TR>
</TBODY>
</TABLE>
</font>
</xsl:template>
</xsl:stylesheet>

  