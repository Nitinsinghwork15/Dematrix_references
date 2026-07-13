<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:template match="/">
<script>
var RecordCount =0;
var ConsignCount = 0;
var lastRowSelected = null; 


</script>
<font size="1">
<div style="OVERFLOW: auto; HEIGHT: 225px">
<TABLE BORDER="1" width="100%">
<THEAD ALIGN="CENTER" BGCOLOR="SILVER">
<TH width="25%"> ISIN</TH>
<TH width="45%"> REGISTRAR</TH>
<TH width="30%"> DRN </TH>
 </THEAD>
<TBODY>   
<xsl:for-each select="REGISTRAR_DRNS/REGISTRAR_DRN">
<script> RecordCount = RecordCount + 1; </script>
<TR class="XMLgridRow" valign="top">
<xsl:attribute name="style">cursor:hand </xsl:attribute>
<xsl:attribute name="onclick">
if(lastRowSelected != null)
	lastRowSelected.className="XMLgridRow" ;
this.className="XMLgridRow_selected";
lastRowSelected = this;
</xsl:attribute>
<font size="2">
<TD> <xsl:value-of select="ISIN"/> <br/> <xsl:value-of select="ISIN_SHORT_NAME"/> </TD>
<TD>
	<b><xsl:value-of select="REGISTRAR/@CODE"/>: <xsl:value-of select="REGISTRAR/@REGISTRAR_NAME"/></b> <br/>
	 <xsl:value-of select="REGISTRAR/@REGISTRAR_ADDRESS"/> <br/>
	 <xsl:value-of select="REGISTRAR/@REGISTRAR_ADDRESS1"/><br/>
	 <xsl:value-of select="REGISTRAR/@REGISTRAR_ADDRESS2"/><br/>
	 <xsl:value-of select="REGISTRAR/@REGISTRAR_ADDRESS3"/>
</TD>
<TD name="DRN">
<xsl:attribute name="id">DRN_<xsl:value-of select="ISIN" /></xsl:attribute>
	<xsl:for-each select="REGISTRAR/DRN">
	 <xsl:value-of select="."/>
	 <xsl:if test="position() != last()">; </xsl:if>
	</xsl:for-each>
</TD>
</font>
</TR>
</xsl:for-each>
</TBODY>
</TABLE>
</div>
</font>
</xsl:template>
</xsl:stylesheet>

  