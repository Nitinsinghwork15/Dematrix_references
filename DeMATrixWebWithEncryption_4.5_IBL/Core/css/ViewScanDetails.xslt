<?xml version="1.0" ?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

<xsl:template match="NewDataSet" mode="grp_DocSubType">
<xsl:for-each select="ScanPageDetails[count(. | key('SubDocType_Key', concat(DOC_SUBTYPE_DESCRIPTION,DOC_SUBTYPE_DESCRIPTION))[1])=1]">
<TR>
	<TD>
	<font color="blue">
		<br/>
		<b><xsl:value-of select="DOC_SUBTYPE_DESCRIPTION"/> </b>
	</font>
	</TD>
</TR>
<xsl:for-each select="key('SubDocType_Key', concat(DOC_SUBTYPE_DESCRIPTION, DOC_SUBTYPE_DESCRIPTION))">
            <xsl:sort select="PAGE_SR_NO"/>
		<TR>
			<TD>
			<span> 
			<xsl:attribute name="style">cursor:hand </xsl:attribute>
			<xsl:attribute name="onclick">ShowImage(<xsl:value-of select="IMAGE_ID"/>);</xsl:attribute>
			<u>Page <xsl:value-of select="PAGE_SR_NO"/> </u>
			</span>
			</TD>
		</TR>
</xsl:for-each>		
</xsl:for-each>

</xsl:template>
<xsl:key name="SubDocType_Key" match="ScanPageDetails" use="concat(DOC_SUBTYPE_DESCRIPTION,DOC_SUBTYPE_DESCRIPTION)"/>

<xsl:template match="/">
<HTML> 
<script>

</script>
<BODY>
<font size="1">
<TABLE BORDER="1" width="100%">
<TR>
<TD colspan="2"> 
<xsl:for-each select="NewDataSet/ScanDocDetails">
	<Table>
		<TR>
			<TD width="10%"><b>Id/Type</b>:</TD>
			<TD width="30%"><xsl:value-of select="DOC_SR_NO"/> / <xsl:value-of select="DOC_TYPE_DESCRIPTION"/> </TD>
			<TD width="10%"><b>App. No.</b>:</TD>
			<TD width="20%"><xsl:value-of select="APP_FORM_NO"/></TD>
			<TD width="15%"><b>Status</b>:</TD>
			<TD width="20%"><xsl:value-of select="STATUS_DESC"/></TD>
		</TR>
		<TR>
			<TD><b>Recd. From</b>:</TD>
			<TD><xsl:value-of select="RECEIVED_FROM_ID"/> / <xsl:value-of select="FIRST_HOLDER_NAME"/> </TD>
			<TD></TD>
			<TD></TD>
			<TD width="15%"><b>Scanned By/On</b>:</TD>
			<TD width="20%"><xsl:value-of select="ENTRY_BY"/> - <xsl:value-of select="ENTRY_ON"/></TD>
		</TR>
		<TR>
			<TD><b>Remarks</b>:</TD>
			<TD><xsl:value-of select="REMARKS"/></TD>
			<TD></TD>
			<TD></TD>
			<TD><b>Autho By/On</b>:</TD>
			<TD><xsl:value-of select="AUTHORISED_BY"/> - <xsl:value-of select="AUTHORISED_ON"/></TD>
		</TR>
	</Table>
</xsl:for-each>
</TD>
</TR>
<TR>
<TD width="10%" valign="top">
<Table align="top">
<xsl:apply-templates select="NewDataSet" mode="grp_DocSubType"/>
</Table>
</TD>
<TD width="90%"><IFRAME id="ifrmScanImg" src="" width="100%" height="450px"></IFRAME></TD>
</TR>
</TABLE>
</font>
</BODY>
</HTML>
</xsl:template>
</xsl:stylesheet>
<!--</xsl:stylesheet>-->

  
  