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
<TH width="10%"> CLIENT<br/>ID</TH>
<TH width="50%">CLIENT</TH>
<TH width="40%"> SLIP BOOKS 1</TH>
 </THEAD>
 <TBODY>   
<xsl:for-each select="CLIENT_SLIPS/CLIENT_SLIP">
<script> RecordCount = RecordCount + 1; </script>
<TR class="XMLgridRow" valign="top">
<xsl:attribute name="style">cursor:hand </xsl:attribute>
<font size="2">
<TD><xsl:value-of select="CLIENT/@CLIENT_ID"/>  
<xsl:value-of select="CLIENT/FIRST_HOLDER_NAME"/>
</TD>
<TD>
	<b><xsl:value-of select="CLIENT/CLIENT_NAME"/></b> <br/>
	 <xsl:value-of select="CLIENT/CLIENT_ADDRESS1"/><br/>
	 <xsl:value-of select="CLIENT/CLIENT_ADDRESS2"/><br/>
	 <xsl:value-of select="CLIENT/CLIENT_ADDRESS3"/><br/>
	 <xsl:value-of select="CLIENT/CLIENT_ADDRESS4"/><br/>
	 <xsl:value-of select="CLIENT/PIN"/> 
</TD>

<TD >
<xsl:attribute name="id">ISSUE_ID_<xsl:value-of select="CLIENT/@CLIENT_ID" />
</xsl:attribute>
	<xsl:for-each select="SLIP">
	 <xsl:value-of select="."/>
	 <xsl:if test="position() != last()"><br/></xsl:if>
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
  