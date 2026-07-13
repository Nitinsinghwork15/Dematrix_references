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
<TH width="25%"> CLIENT ID</TH>
<TH width="45%"> CLIENT</TH>
<TH width="30%"> INST ID </TH>
 </THEAD>
<TBODY>   
<xsl:for-each select="CLIENT_DRNS/CLIENT_DRN">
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
<TD> <xsl:value-of select="CLIENT_ID"/></TD>
<TD>
	<b><xsl:value-of select="CLIENTS/@FIRST_HOLDER_NAME"/></b> <br/>
	 <xsl:value-of select="CLIENTS/@ADDRESS1"/><br/>
	 <xsl:value-of select="CLIENTS/@ADDRESS2"/><br/>
	 <xsl:value-of select="CLIENTS/@ADDRESS3"/>
	 <xsl:value-of select="CLIENTS/@CITY"/>
	 <xsl:value-of select="CLIENTS/@ZIP"/>
</TD>
<TD name="CLIENT_ID">
<xsl:attribute name="id">INST ID_<xsl:value-of select="CLIENT_ID" /></xsl:attribute>
	<xsl:for-each select="CLIENTS/PLEDGE_NO">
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

  