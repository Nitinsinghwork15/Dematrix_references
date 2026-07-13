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
<TH></TH>
<TH> Sr No  </TH>
<TH> LADS Batch No </TH>
<TH> Dematrix Batch no </TH>
<TH> Type (Req/Liq) </TH>
<TH> LADS Req No </TH>
<TH> LADS Acct ID </TH>
<TH> LADS Acct Name </TH>
<TH> Pledge No </TH>
<TH> Inst ID (Dematrix) </TH>
<TH> Status </TH>
<TH> Business Date </TH>
<TH> Execution Date </TH>
<TH> Valuation </TH>
<TH> ISIN </TH>
<TH> Company Name </TH>
<TH> Qty </TH>
</THEAD>
<TBODY>

<xsl:for-each select="NewDataSet/LADS_REQUSET_SYNC1">
<script> RecordCount = RecordCount + 1; </script>
<TR>
<font size="2">
<TD>
<xsl:if test="(Status !='Synchronized')">
<input type="checkBox" >
<xsl:attribute name="id">chkALLSynch</xsl:attribute>
<xsl:attribute name="name">chkALLSynch</xsl:attribute>
<xsl:attribute name="onclick">chkALLSynch_Onclick('<xsl:value-of select="Request_No" />|<xsl:value-of select="Request_Sr_no" />',this.checked);</xsl:attribute>
<xsl:attribute name="value"><xsl:value-of select="Request_No" />|<xsl:value-of select="Request_Sr_no" /></xsl:attribute>
</input>
</xsl:if>
</TD>
<TD><xsl:value-of select="IDk" /></TD>
<TD><xsl:value-of select="Batch_no" /></TD>
<TD><xsl:value-of select="Dematrix_Batch_no" /></TD>
<TD><xsl:value-of select="Request_Type" /></TD>
<TD><xsl:value-of select="Request_No" /></TD>
<TD><xsl:value-of select="LADS_Acct_ID" /></TD>
<TD><xsl:value-of select="Acct_Name" /></TD>
<TD><xsl:value-of select="Pledge_No" /></TD>
<TD><xsl:value-of select="Inst_ID" /></TD>
<TD><xsl:value-of select="Status" /></TD>
<TD></TD>
<TD>

<xsl:call-template name="format-date">
<xsl:with-param name="date" select="Execution_Date" />
<xsl:with-param name="format" select="1" />
</xsl:call-template>

<!--<xsl:value-of select="Execution_Date" />-->
</TD>
<TD><xsl:value-of select="Valuation" /></TD>
<TD><xsl:value-of select="ISIN" /></TD>
<TD><xsl:value-of select="Company_Name" /></TD>
<TD><xsl:value-of select="Quantity" /></TD>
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
<xsl:template name="format-date">
		<xsl:param name="date" />
		<xsl:param name="format" />
		<xsl:variable name="year" select="substring-before($date, '-')" />
		<xsl:variable name="month" select="substring-before(substring-after($date, '-'), '-')" />
		<xsl:variable name="day" select="substring-before(substring-after(substring-after($date, '-'), '-'), 'T')" />
		<xsl:variable name="time" select="substring(substring-after($date, 'T'),1, 5)" />
		<xsl:if test="$format = 0">
<xsl:value-of select="$day" />-<xsl:value-of select="$month" />-<xsl:value-of select="$year" />&#160;<xsl:value-of select="$time" />
</xsl:if>
		<xsl:if test="$format = 1">
<xsl:value-of select="$day" />-<xsl:value-of select="$month" />-<xsl:value-of select="$year" />
</xsl:if>
	</xsl:template>
</xsl:stylesheet>


  