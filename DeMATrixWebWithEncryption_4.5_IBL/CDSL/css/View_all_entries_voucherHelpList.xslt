<?xml version="1.0" encoding="UTF-8" ?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
<xsl:template match="/">
<HEAD>
<script>
</script>
</HEAD>
<font size="1">
<TABLE BORDER="1" width="100%">
<THEAD ALIGN="CENTER" BGCOLOR="SILVER">
<TR>
<TH> Sr No </TH>
<TH> Cr/Dr </TH>
<TH> Account </TH>
<TH> Account Description </TH>
<TH> Amount </TH>
<TH> Favouring </TH>
<TH> Cheque No </TH>
<TH> Cheque Date </TH>
<TH> Bank Name </TH>
</TR>

</THEAD>
<TBODY>
<xsl:for-each select="NewDataSet/VOUCHERS">
<TR class="XMLgridRow" valign="top">

<TD><xsl:value-of select="ID"/> </TD>
<TD><xsl:value-of select="CrDr"/> </TD>
<TD><xsl:value-of select="Ac_Code"/> </TD>
<TD><xsl:value-of select="AC_DESCRIPTION"/> </TD>
<TD><xsl:value-of select="Amount"/> </TD>
<TD><xsl:value-of select="Favouring"/> </TD>
<TD><xsl:value-of select="Cheque_No"/> </TD>
<TD><xsl:value-of select="Cheque_Date"/> </TD>
<TD><xsl:value-of select="Bank_Name"/> </TD>
</TR>
</xsl:for-each>


<TR>
</TR>
</TBODY>
</TABLE>
</font>
</xsl:template>
</xsl:stylesheet>

  