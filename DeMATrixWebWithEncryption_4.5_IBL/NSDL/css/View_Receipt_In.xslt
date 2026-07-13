<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" 
 xmlns:ms="urn:schemas-microsoft-com:xslt" version="1.0">
<xsl:template match="/">
<HEAD>
<script>
var RecordCount =0;
var retVal = new Object();
var lastRowSelected = null; 
</script>
</HEAD>
<font size="1">
<TABLE BORDER="1" width="100%" >
<THEAD ALIGN="CENTER" BGCOLOR="SILVER">
<TH> ID </TH>
<TH>CC ID</TH>
<TH>CC NAME</TH>
<TH>MARKET TYPE</TH>
<TH>SETTLEMENT NO</TH>
<TH>ISIN</TH>
<TH> ISIN NAME </TH>
<TH>RECEIPT QUANTITY</TH>
</THEAD>
<TBODY>
<xsl:for-each select="NewDataSet/STATEMENT_TRANSACTION">

<script> RecordCount = RecordCount + 1; </script>

<TR class="XMLgridRow">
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

<font size="2">
<TD><xsl:value-of select="ID"/>  </TD>
<TD><xsl:value-of select="CC_ID"/>  </TD>
<TD><xsl:value-of select="BP_NAME"/>  </TD>
<TD><xsl:value-of select="DESCRIPTION"/>  </TD>
<TD><xsl:value-of select="SETTLEMENT_NO"/>  </TD>
<TD><xsl:value-of select="ISIN"/>  </TD>
<TD><xsl:value-of select="ISIN_NAME"/>  </TD>
<TD><xsl:value-of select="POSITIONS_BOOKED"/>  </TD>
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
 