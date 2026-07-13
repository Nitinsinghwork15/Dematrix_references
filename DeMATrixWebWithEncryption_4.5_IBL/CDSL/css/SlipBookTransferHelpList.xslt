<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:template match="/">
<script type="text/javascript">
var retVal = new Object();
var lastRowSelected = null; 
</script>
<font size="1">
<TABLE BORDER="1" width="100%">
<THEAD ALIGN="CENTER" BGCOLOR="SILVER">
<TH>ID</TH>
<TH>INST CODE</TH>
<TH>INST DESC</TH>
<TH>SERIES</TH>
<TH>FROM SLIP NO</TH>
<TH>TO SLIP NO</TH>
<TH>NO OF BOOKS</TH>
<TH>FROM LOCATION ID</TH>
<TH>TO LOCATION ID</TH>
<TH>TRANSFERED BY</TH>
<TH>TRANSFERED ON</TH>
 </THEAD>
<TBODY>
<xsl:for-each select="NewDataSet/SLIP_BOOK_TRANSFERS">
<TR class="XMLgridRow">
<xsl:attribute name="style">cursor:hand
</xsl:attribute>
<font size="2">
<TD><xsl:value-of select="ID"/> </TD>
<TD><xsl:value-of select="INST_CODE"/> </TD>
<TD><xsl:value-of select="INST_DESC"/> </TD>
<TD><xsl:value-of select="SLIP_SERIES"/> </TD>
<TD><xsl:value-of select="FROM_SLIP_NO"/> </TD>
<TD><xsl:value-of select="TO_SLIP_NO"/> </TD>
<TD><xsl:value-of select="NO_OF_BOOKS"/> </TD>
<TD><xsl:value-of select="FROM_LOCATION_ID"/> </TD>  
<TD><xsl:value-of select="TO_LOCATION_ID"/> </TD>  
<TD><xsl:value-of select="TRANSFERED_BY"/> </TD> 
<TD><xsl:value-of select="TRANSFERED_ON"/> </TD> 
</font>
</TR>
</xsl:for-each>
</TBODY>
</TABLE>
</font>
</xsl:template>
</xsl:stylesheet>
  