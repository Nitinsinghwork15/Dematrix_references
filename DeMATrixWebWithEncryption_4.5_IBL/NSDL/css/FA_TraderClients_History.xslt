<?xml version="1.0"  ?>

<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:template match="/">
<HTML> 
<script type="text/javascript">
var RecordCount =0;
var retVal = new Object();
var lastRowSelected = null; 
					

</script>

<BODY>
<font size="1">
<TABLE BORDER="1" width="100%">
<THEAD ALIGN="CENTER" BGCOLOR="SILVER">
<TR>
<TH >ID</TH>
<TH >Client Id</TH>  
<TH >Trader Name</TH>    
<TH >Trading Id</TH>     
<TH >Exclude Trading ID</TH>     
<TH >Third Party</TH>     
<TH >Ignore SBOSS Trading ID</TH>     
<TH >Modified By</TH>     
<TH >Modified On</TH>     
</TR>
</THEAD>
<TBODY>
<xsl:for-each select="NewDataSet/TRADER_CLIENTS_HIST">
 <script> RecordCount = RecordCount + 1; </script>
<TR class="XMLgridRow">
<xsl:attribute name="style">cursor:hand
</xsl:attribute>

<TD><xsl:value-of select="ID"/> </TD>
<TD><xsl:value-of select="CLIENT_ID"/> </TD>
<TD ><xsl:value-of select="TRADER_NAME"/> </TD>
<TD><xsl:value-of select="TRADING_ID"/> </TD>
<TD align="center"><xsl:value-of select="EXCLUDE_TRADINGID"/> </TD>
<TD align="center"><xsl:value-of select="THIRD_PARTY"/> </TD>
<TD align="center"><xsl:value-of select="IGNORE_SBOSS_TRADINGID"/> </TD>
<TD><xsl:value-of select="LAST_MODIFIED_BY"/> </TD>
<TD><xsl:value-of select="LAST_MODIFIED_ON1"/> </TD>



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
</BODY>
</HTML>
</xsl:template>
</xsl:stylesheet>
  