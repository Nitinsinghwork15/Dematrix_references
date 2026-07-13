<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:template match="/">
<HEAD>
<script>
var dt;
</script>
</HEAD>
<div style="OVERFLOW: auto; HEIGHT: 190px">
<font size="1">
<TABLE BORDER="1" width="100%" >
<THEAD ALIGN="CENTER" BGCOLOR="SILVER"><th><font size="2">Statement Transaction</font></th>
</THEAD>
</TABLE>
<TABLE BORDER="1" width="100%" >
<THEAD ALIGN="CENTER" BGCOLOR="SILVER">
<TH> DATE </TH>
<TH> TRANSACTION NO </TH>
<TH> DESCRIPTION </TH>
<TH> DEBIT </TH>
<TH> CREDIT </TH>
<TH> BALANCE</TH>
 </THEAD>
<TBODY>
<xsl:for-each select="ST/ACCOUNT_TYPE">
<tr class="XMLgridRow">
<td colspan="3"><b><xsl:value-of select="DESCR"/></b></td>
<td colspan="2" align="right"><b>Opening Balance :</b></td>
<td align="right"><xsl:value-of select="OPENING_BAL"/></td>
</tr>
<xsl:for-each select="Trans">
<TR class="XMLgridRow">
<font size="2">
<!--<td><xsl:value-of select='substring(Booking_Date,1,10)'/></td>-->
<td><xsl:value-of select="Booking_Date"/></td>
<TD><xsl:value-of select="Trans_No"/></TD>
<TD><xsl:value-of select="Transaction_Description"/>  </TD>
<xsl:choose>
 <xsl:when test="Debit_Credit_Indicator[. = 'C']">
<TD align="right"> </TD>
<TD align="right"> <xsl:value-of select="Quantity"/> </TD>
<TD ></TD>
</xsl:when>
<xsl:otherwise>
<TD align="right"> <xsl:value-of select="Quantity"/> </TD>
<TD> </TD>
<TD></TD>
</xsl:otherwise>
</xsl:choose>
</font>
</TR>
</xsl:for-each>
<tr class="XMLgridRow">
<td colspan="5" align="right"><b>Closing Balance :</b></td>
<td align="right"><xsl:value-of select="CLOSING_BAL"/>
<!--<xsl:value-of select='Trans[position()=1]/Opening_Balance + CLOSING_BAL'/>-->
</td>
</tr>
</xsl:for-each>

</TBODY>
</TABLE>
</font>
</div>
</xsl:template>
</xsl:stylesheet>

  