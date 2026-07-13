<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:template match="/">
<script>
var RecordCount =0;
</script>
<font size="1">
<TABLE BORDER="1" width="100%">
<THEAD ALIGN="CENTER" BGCOLOR="SILVER">
<TH>ID</TH>
<TH>INSTRUCTION</TH>
<TH>SLIP SERIES</TH>
<TH>FROM SLIP NO</TH>
<TH>TO SLIP NO</TH>
<TH>REMARKS</TH>
<TH>MARKED BY</TH>
<TH>MARKED ON</TH>
 </THEAD>
<TBODY>
<xsl:for-each select="NewDataSet/LOST_SLIPS">
<script> RecordCount = RecordCount + 1; </script>
<TR class="XMLgridRow">
<xsl:attribute name="style">cursor:hand
</xsl:attribute>
<font size="2">
<TD><xsl:value-of select="ID"/>  </TD>
<TD><xsl:value-of select="INST_DESC"/>  </TD>
<TD><xsl:value-of select="SLIP_SERIES"/>  </TD>
<TD><xsl:value-of select="FROM_SLIP_NO"/>  </TD>
<TD><xsl:value-of select="TO_SLIP_NO"/>  </TD>
<TD><xsl:value-of select="REMARKS"/>  </TD>
<TD><xsl:value-of select="MARKED_BY"/>  </TD>
<TD><xsl:value-of select="MARKED_ON"/>  </TD>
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

  
  