<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:template match="/">

<span id="spnHeaderRecords">
<font size="2" color="blue"> <b>Header Records </b></font>
<br/>
</span>

<TABLE BORDER="1" width="100%" id="tblHeaderRecords">
<script> 
	document.all("tblToggler").style.display="inline";
</script>

<xsl:for-each select="NewDataSet/Header">
<font size="2">

<TR>
	<TD  BGCOLOR="SILVER"><b>BATCH NO</b></TD>
	<TD bgcolor="#aabbcc"><xsl:value-of select="BATCH_NO"/></TD>

	<TD BGCOLOR="SILVER"><b>CM POOL DELIVERY QTY</b></TD>
	<TD ALIGN="RIGHT" bgcolor="#aabbcc"><xsl:value-of select="CM_POOL_DELIVERY_QTY"/></TD>

</TR>

<TR>
	<TD  BGCOLOR="SILVER"><b>SENDER DATETIME</b></TD>
	<TD bgcolor="#aabbcc"><xsl:value-of select="SENDER_DATETIME"/></TD>	
	
	<TD BGCOLOR="SILVER"><b>DFP INST TOT QTY</b></TD>
	<TD ALIGN="RIGHT" bgcolor="#aabbcc"><xsl:value-of select="DFP_INST_TOT_QTY"/></TD>
		

</TR>

<TR>
	<TD BGCOLOR="SILVER"><b>SENDER TIME</b></TD>
	<TD bgcolor="#aabbcc"><xsl:value-of select="SENDER_TIME"/></TD>
	
	<TD BGCOLOR="SILVER"><b>DEL OUT INST TOT QTY</b></TD>
	<TD ALIGN="RIGHT" bgcolor="#aabbcc"><xsl:value-of select="DEL_OUT_INT_TOT_QTY"/></TD>
</TR>

<TR>
	<TD BGCOLOR="SILVER"><b>SENDER USER ID</b></TD>
	<TD bgcolor="#aabbcc"><xsl:value-of select="SENDER_USER_ID"/></TD>
	
	<TD BGCOLOR="SILVER"><b>INTER SETT INST TOT QTY</b></TD>
	<TD ALIGN="RIGHT" bgcolor="#aabbcc"><xsl:value-of select="INTER_SETT_INST_TOT_QTY"/></TD>		

</TR>

<TR>
	<TD BGCOLOR="SILVER"><b>URL REG NO</b></TD>
	<TD bgcolor="#aabbcc"><xsl:value-of select="URL_REG_NO"/></TD>
	
	<TD BGCOLOR="SILVER"><b>IRR DEL OUT TOT QTY</b></TD>
	<TD ALIGN="RIGHT" bgcolor="#aabbcc"><xsl:value-of select="IRR_DEL_OUT_TOT_QTY"/></TD>
	
	
</TR>
<TR>
	<TD BGCOLOR="SILVER"><b>TOTAL RECORDS</b></TD>
	<TD bgcolor="#aabbcc"><xsl:value-of select="URL_REG_NO"/></TD>
	
	<TD BGCOLOR="SILVER"><b>GRAND TOTAL</b></TD>
	<TD ALIGN="RIGHT" bgcolor="#aabbcc"><xsl:value-of select="GRAND_TOT_OF_QTY"/></TD>
</TR>



</font>
</xsl:for-each>
</TABLE>

<span id="spnDetailRecords">
<br/>
<font size="2" color="blue"> <b>Detail Records </b></font>
<br/>
</span>

<TABLE BORDER="1" width="100%" id="tblDetailValidRecords">
<THEAD ALIGN="CENTER" BGCOLOR="SILVER" >

<TH>LINE NO</TH>
<TH>CLIENT ID</TH>
<TH>ISIN</TH>
<TH>QUANTITY</TH>
<TH>MARKET TYPE</TH>
<TH>SETTLEMENT NO</TH>
<TH>EXECUTION DATE</TH>
<TH>OTHER DP ID</TH>
<TH>OTHER CLIENT ID</TH>
<TH>OTHER CM BP ID</TH>
<TH>INTERNAL REF NO</TH>
<TH>SENDER REF NO 1</TH>
<TH>SENDER REF NO 2</TH>
<TH>INTERNET TRANS ID</TH>
<TH>INTERNET INST ID</TH>
<TH>ROUTING INDICATOR</TH>
<TH>TRANSACTION TYPE DESC</TH>
</THEAD>
<TBODY>
<xsl:for-each select="NewDataSet/Detail">
<xsl:if test="IS_VALID = 'Y'">
<TR bgcolor="#aabbcc">
<xsl:attribute name="onmouseover">//this.bgColor="red";
</xsl:attribute>
<xsl:attribute name="onmouseout">//this.bgColor="#999900";
</xsl:attribute>
<xsl:attribute name="style">cursor:hand
</xsl:attribute>
<font size="2">
<TD><xsl:value-of select="LINE_NUMBER"/></TD>
<TD><xsl:value-of select="CLIENT_ID"/></TD>
<TD><xsl:value-of select="ISIN"/></TD>
<TD><xsl:value-of select="QUANTITY"/></TD>
<TD><xsl:value-of select="MARKET_TYPE"/></TD>
<TD><xsl:value-of select="SETTLEMENT_NO"/></TD>
<TD><xsl:value-of select="EXECUTION_DATE"/></TD>
<TD><xsl:value-of select="OTHER_DP_ID"/></TD>
<TD><xsl:value-of select="OTHER_CLIENT_ID"/></TD>
<TD><xsl:value-of select="OTHER_CM_BP_ID"/></TD>
<TD><xsl:value-of select="INTERNAL_REF_NO"/></TD>
<TD><xsl:value-of select="SENDER_REF_NO_1"/></TD>
<TD><xsl:value-of select="SENDER_REF_NO_2"/></TD>
<TD><xsl:value-of select="INTERNET_TRANS_ID"/></TD>
<TD><xsl:value-of select="INTERNET_INST_ID"/></TD>
<TD><xsl:value-of select="ROUTING_INDICATOR"/></TD>
<TD><xsl:value-of select="TRANSACTION_TYPE_DESC"/></TD>

</font>
</TR>	
</xsl:if>
</xsl:for-each>
</TBODY>
</TABLE>

<TABLE BORDER="1" width="100%" id="tblDetailInvalidRecords">
<xsl:attribute name="style">display:none</xsl:attribute>
<tr BGCOLOR="SILVER">
<TD colspan="23" ALIGN="CENTER"><b> Errors </b> </TD>
</tr>
<THEAD ALIGN="CENTER" BGCOLOR="SILVER" >

<TH>LINE NO</TH>

<TH>CLIENT ID</TH>
<TH>ISIN</TH>
<TH>QUANTITY</TH>
<TH>MARKET TYPE</TH>
<TH>SETTLEMENT NO</TH>
<TH>EXECUTION DATE</TH>
<TH>OTHER DP ID</TH>
<TH>OTHER CLIENT ID</TH>
<TH>OTHER CM BP ID</TH>
<TH>INTERNAL REF NO</TH>
<TH>SENDER REF NO 1</TH>
<TH>SENDER REF NO 2</TH>
<TH>INTERNET TRANS ID</TH>
<TH>INTERNET INST ID</TH>
<TH>ROUTING INDICATOR</TH>
<TH>TRANSACTION TYPE DESC</TH>

</THEAD>
<TBODY>
<xsl:for-each select="NewDataSet/Detail">
<script> 
	document.all("tblToggler").style.display="inline";
</script>
<xsl:if test="IS_VALID = 'N'">
<TR bgcolor="#aabbcc">
<xsl:attribute name="onmouseover">//this.bgColor="red";
</xsl:attribute>
<xsl:attribute name="onmouseout">//this.bgColor="#999900";
</xsl:attribute>
<xsl:attribute name="style">cursor:hand
</xsl:attribute>
<font size="2">
<TD><xsl:value-of select="LINE_NUMBER"/></TD>
<TD><xsl:value-of select="CLIENT_ID"/></TD>
<TD><xsl:value-of select="ISIN"/></TD>
<TD><xsl:value-of select="QUANTITY"/></TD>
<TD><xsl:value-of select="MARKET_TYPE"/></TD>
<TD><xsl:value-of select="SETTLEMENT_NO"/></TD>
<TD><xsl:value-of select="EXECUTION_DATE"/></TD>
<TD><xsl:value-of select="OTHER_DP_ID"/></TD>
<TD><xsl:value-of select="OTHER_CLIENT_ID"/></TD>
<TD><xsl:value-of select="OTHER_CM_BP_ID"/></TD>
<TD><xsl:value-of select="INTERNAL_REF_NO"/></TD>
<TD><xsl:value-of select="SENDER_REF_NO_1"/></TD>
<TD><xsl:value-of select="SENDER_REF_NO_2"/></TD>
<TD><xsl:value-of select="INTERNET_TRANS_ID"/></TD>
<TD><xsl:value-of select="INTERNET_INST_ID"/></TD>
<TD><xsl:value-of select="ROUTING_INDICATOR"/></TD>
<TD><xsl:value-of select="TRANSACTION_TYPE_DESC"/></TD>

</font>
</TR>	
</xsl:if>
</xsl:for-each>
</TBODY>
</TABLE>





</xsl:template>
</xsl:stylesheet>  