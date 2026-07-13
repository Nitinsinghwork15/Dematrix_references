<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:template match="/">
<HEAD>
<script>
var dt;
var retVal = new Object();
var lastRowSelected = null; 
</script>
</HEAD>
<div style="OVERFLOW: auto; HEIGHT: 190px">
<font size="1">
<TABLE BORDER="1" width="100%" >
<THEAD ALIGN="CENTER" BGCOLOR="SILVER"><th><font size="2">Pledge Details</font></th>
</THEAD>
</TABLE>
<TABLE BORDER="1" width="100%" >
<THEAD ALIGN="CENTER" BGCOLOR="SILVER">
<TH> DATE </TH>
<TH> PLEDGE NO </TH>
<TH> DESCRIPTION </TH>
<TH> QUANTITY </TH>
 </THEAD>
<TBODY>
<xsl:for-each select="NewDataSet/Pledge">
<TR class="XMLgridRow">
<xsl:attribute name="style">cursor:hand </xsl:attribute>
<font size="2">
<xsl:attribute name="onclick">
if(lastRowSelected != null)
	lastRowSelected.className="XMLgridRow";
this.className="XMLgridRow_selected";
lastRowSelected = this;
</xsl:attribute>

<td><xsl:value-of select='substring(Date,1,10)'/></td>
<td><xsl:value-of select="PLEDGE_NO" /> </td>
<td><xsl:value-of select="BP_NAME" /> [<xsl:value-of select="PLEDGOR_DP_ID" />] / <xsl:value-of select="PLEDGOR_CLIENT_ID" /></td>
<td align="right"><xsl:value-of select="Quantity" /></td>
</font>
</TR>
</xsl:for-each>
</TBODY>
</TABLE>
</font>
</div>
</xsl:template>
</xsl:stylesheet>

  