<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:template match="/">
<HTML> 

<BODY >
<font size="1">
<TABLE BORDER="1" >
<THEAD ALIGN="CENTER" BGCOLOR="SILVER">
      
<TH> INST_TYPE </TH>
<TH> INST_ID  </TH>
<TH> SLIP_SR_NO </TH>
<TH> CLIENT_ID </TH>
<TH> ISIN </TH>
<TH> TO_DP_ID </TH>
<TH> TO_CM_BP_ID </TH>
<TH> TO_CLIENT_ID </TH>
<TH> CC_ID </TH>
<!--<TH> MARKET_TYPE </TH>
<TH> SETTLEMENT_NO </TH>-->
<TH> RELEASE</TH>

 </THEAD>
<TBODY>
 
  
<xsl:for-each select="NewDataSet/ACCOUNT_TRANSFER">

<!--<xsl:if test='not(string-length(CLIENT_ID)=0)'> -->
<TR class="XMLgridRow">
<font size="2">
<TD><xsl:value-of select="INST_TYPE"/>  </TD>
<TD><xsl:value-of select="INST_ID" /> </TD>
<TD> <xsl:value-of select="SLIP_NO" /> </TD>
<TD> <xsl:value-of select="SLIP_SR_NO" /> </TD>
<TD> <xsl:value-of select="ISIN" /> </TD>
<TD><xsl:value-of select="TO_DP_ID"/>  </TD>
<TD><xsl:value-of select="TO_CM_BP_ID" /> </TD>
<TD> <xsl:value-of select="TO_CLIENT_ID" /> </TD>
<TD> <xsl:value-of select="CC_ID" /> </TD>
<!--<TD> <xsl:value-of select="MARKET_TYPE" /> </TD>
<TD> <xsl:value-of select="SETTLEMENT_NO" /> </TD>-->


<TD> <xsl:attribute name="style">cursor:hand </xsl:attribute>
<xsl:choose>
<xsl:when test="BO_STATUS[. = 2]">
	Released
</xsl:when>
<xsl:otherwise>

<INPUT TYPE="checkbox" ID="chkRelease" Name="chkRelease" >
<xsl:attribute name="VALUE"><xsl:value-of select="INST_ID" />
</xsl:attribute>
</INPUT>

</xsl:otherwise>
</xsl:choose>
</TD>
</font>
</TR>
<!--</xsl:if> -->
</xsl:for-each>
</TBODY>
</TABLE>
</font>
</BODY>
</HTML>
</xsl:template>
</xsl:stylesheet>

  