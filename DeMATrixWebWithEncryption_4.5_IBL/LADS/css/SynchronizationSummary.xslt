<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:template match="/">
<head>
<script>
var RecordCount =0;

</script>
</head>
<font size="1">
<TABLE BORDER="1" width="100%" >
<THEAD ALIGN="CENTER" BGCOLOR="SILVER">
<TH>  </TH>
<TH> Released </TH>
<TH> Pending For Synch. </TH>
<TH> Confirmation Pending </TH>
<TH> Response Pending for generated confirmation </TH>
</THEAD>
<TBODY>

<xsl:for-each select="NewDataSet/LADS_REQUSET_SYNC">
<script> RecordCount = RecordCount + 1; </script>
<TR bgcolor="#aabbcc" valign="top">
<font size="2">
<TD><xsl:value-of select="Request_type"/></TD>
<TD><xsl:value-of select="Synchronized"/></TD>
<TD><xsl:value-of select="Pending"/></TD>
<TD><xsl:value-of select="ConfirmationPending"/></TD>
<TD></TD>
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
  