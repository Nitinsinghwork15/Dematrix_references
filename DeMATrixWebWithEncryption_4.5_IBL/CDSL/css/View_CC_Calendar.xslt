<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" 
 xmlns:ms="urn:schemas-microsoft-com:xslt" version="1.0">
<xsl:template match="/">
<HEAD>
<SCRIPT>
var RecordCount =0;
var retVal = new Object();
var lastRowSelected = null; 
</SCRIPT>
</HEAD>
<font size="1">
<TABLE BORDER="1" bordercolor="black">
<THEAD ALIGN="CENTER" BGCOLOR="SILVER">
<tr>
<TH ROWSPAN="2"> ID </TH>
<TH ROWSPAN="2">EXCHANGE ID</TH>
<TH ROWSPAN="2">MARKET TYPE</TH>
<TH COLSPAN="3">SETTLEMENT</TH>
<TH ROWSPAN="2">EARMARK DATE</TH>
<TH COLSPAN="2">TRADE DATE</TH>
</tr>
<tr>
<TH>NO</TH>
<TH>PERIOD FROM</TH>
<TH>PERIOD TO</TH>
<TH>FROM </TH>
<TH>TO </TH>
</tr>
</THEAD>
<TBODY>
<xsl:for-each select="NewDataSet/CC_CALENDAR">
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
	lastRowSelected.className="XMLgridRow" ;
this.className="XMLgridRow_selected";
lastRowSelected = this;
</xsl:attribute>

<font size="2">
<TD><xsl:value-of select="ID"/>  </TD>
<TD><xsl:value-of select="EXCHANGE_ID"/>  </TD>
<TD><xsl:value-of select="DESCRIPTION"/>  </TD>
<TD><xsl:value-of select="SETTLEMENT_NO"/>  </TD>
<TD><xsl:value-of select="SETTLEMENT_START_DATE"/>  </TD>
<TD><xsl:value-of select="SETTLEMENT_END_DATE"/>  </TD>
<TD><xsl:value-of select="EARMARK_DATE"/>  </TD>
<TD><xsl:value-of select="FROM_TRADE_DATE"/>  </TD>
<TD><xsl:value-of select="TO_TRADE_DATE"/>  </TD>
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
  