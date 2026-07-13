<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:template match="/">
<HEAD>
<script>
var dt;
</script>
</HEAD>
<font size="1">
<TABLE BORDER="1" width="100%" bordercolor="black">
<THEAD ALIGN="CENTER" BGCOLOR="SILVER">
<TH> DATE </TH>
<TH> TRANSACTION NO </TH>
<TH> DESCRIPTION </TH>
<TH> DEBIT </TH>
<TH> CREDIT </TH>
<TH> BALANCE</TH>
 </THEAD>
<TBODY>
<tr class="XMLgridRow">
<td colspan="5" align="right"><b>Opening Balance :</b></td>
<td><xsl:value-of select="ST/ACCOUNT_TYPE/OPENING_BAL"/></td>
</tr>
<xsl:for-each select="ST/ACCOUNT_TYPE/Trans">
<TR class="XMLgridRow">
<font size="2">
<td><xsl:value-of select="Booking_Date"/></td>
<TD><xsl:value-of select="Trans_No"/>  </TD>
<TD><xsl:value-of select="Transaction_Description"/>  </TD>
<xsl:choose>
 <xsl:when test="Debit_Credit_Indicator[. = 'C']">
<TD> </TD>
<TD> <xsl:value-of select="Quantity"/> </TD>
<TD></TD>
</xsl:when>
<xsl:otherwise>
<TD> <xsl:value-of select="Quantity"/> </TD>
<TD> </TD>
<TD></TD>
</xsl:otherwise>
</xsl:choose>
</font>
</TR>
</xsl:for-each>
<tr class="XMLgridRow">
<td colspan="5" align="right"><b>Closing Balance :</b></td>
<td><xsl:value-of select="ST/ACCOUNT_TYPE/CLOSING_BAL"/></td>
</tr>

</TBODY>
</TABLE>
</font>
</xsl:template>
</xsl:stylesheet>

  