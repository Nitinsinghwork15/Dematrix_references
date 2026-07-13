<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:template match="/">
<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet" />
<TABLE BORDER="1" >



<xsl:for-each select="NewDataSet/Table">
<!--<TR class="XMLgridRow">-->
<xsl:attribute name="style">cursor:hand
</xsl:attribute>
<font size="2">
	<TR class="XMLgridRow"><TD><B>SCHEME CODE</B></TD><TD COLSPAN ="3"><xsl:value-of select="BILL_SCHEME_CODE" /> : <xsl:value-of select="SCHEME_DESC" /> </TD></TR>
	<TR class="XMLgridRow"><TD><B>START DATE</B></TD><TD> <xsl:value-of select="START_DATE" /></TD><TD><B>END DATE</B></TD><TD><xsl:value-of select="END_DATE" /> </TD></TR>
	<TR class="XMLgridRow"><TD><B>SCHEME TYPE</B></TD><TD COLSPAN ="3"> <xsl:value-of select="SCHEME_TYPE" /> </TD></TR>
	<TR class="XMLgridRow"><TD><B>STATUS </B></TD>
		<TD COLSPAN ="3">
			<xsl:if test="(BO_STATUS ='1001')">
			Captured At BO
			</xsl:if>
			<xsl:if test="(BO_STATUS ='1002')">
			Released
			</xsl:if>
			<xsl:if test="(BO_STATUS ='1003')">
			Canceled
			</xsl:if>			
		</TD></TR>
	
	<TR class="XMLgridRow"><TD><B>ENTRY BY</B></TD><TD> <xsl:value-of select="ENTRY_BY" /></TD> <TD><B>ENTRY ON</B></TD><TD COLSPAN="1"><xsl:value-of select="substring(ENTRY_ON,1,10)" /></TD></TR>
	<TR class="XMLgridRow"><TD><B>AUTHORISED BY</B></TD><TD> <xsl:value-of select="AUTHORISED_BY" /></TD> <TD><B>AUTHORISED ON</B></TD><TD COLSPAN="1"><xsl:value-of select="substring(AUTHORISED_ON,1,10)" /></TD></TR>
</font>
<!--</TR>-->
</xsl:for-each>

</TABLE>

<font size="1">
<TABLE BORDER="1" width="100%">
<THEAD ALIGN="CENTER" BGCOLOR="SILVER">
	<TH>EVENT CODE</TH>
	<TH>NAME</TH>
	<TH>CHARGE BASE</TH>
	<TH>CHARGE TYPE</TH>
	<TH>CHARGE</TH>
	<TH>CHARGE MIN</TH>
	<TH>CHARGE MAX</TH>
	<TH>ADDITIONAL CHARGES</TH>
</THEAD>
<TBODY>
<xsl:for-each select="NewDataSet/Table1">
<TR class="XMLgridRow">
<xsl:attribute name="style">cursor:hand
</xsl:attribute>
<font size="2">
	<TD> <xsl:value-of select="EVENT_CODE" /> </TD>
	<TD> <xsl:value-of select="NAME" /> </TD>
	<TD> <xsl:value-of select="CHARGE_BASE" /> </TD>
	<TD> <xsl:value-of select="CHARGE_TYPE" /> </TD>
	<TD> <xsl:value-of select="CHARGE" /> </TD>
	<TD> <xsl:value-of select="CHARGE_MIN" /> </TD>
	<TD> <xsl:value-of select="CHARGE_MAX" /> </TD>
	<TD> <xsl:value-of select="ADDITIONAL_CHARGES" /> </TD>
</font>
</TR>
</xsl:for-each>

</TBODY>
</TABLE>
</font>
</xsl:template>
</xsl:stylesheet>

  