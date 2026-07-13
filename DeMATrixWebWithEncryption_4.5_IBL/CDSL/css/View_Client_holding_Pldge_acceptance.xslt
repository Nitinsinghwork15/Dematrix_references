<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:template match="/">
<HEAD>
<script>
var retVal = new Object();
var lastRowSelected = null; 
function setReturnValue(Isin,CompanyName)
{
document.all("txtISINNo").value=Isin;
document.all("txtISINShortName").value=CompanyName;
document.all("pnlDateRange").style.display="inline";
}
</script>
</HEAD>
<font size="1">
<TABLE BORDER="1" width="100%" bordercolor="black" >
<THEAD ALIGN="CENTER" BGCOLOR="SILVER">
<TH> ISIN </TH>
<TH> DESCRIPTION </TH>
<TH>ACCOUNT TYPE</TH>
<TH>PLEDGE QTY</TH>
<TH>VALUATION RATE</TH>
<TH>TOTAL</TH>
 </THEAD>
<TBODY>
<xsl:for-each select="NewDataSet/Pledge">
<TR class="XMLgridRow">
<xsl:attribute name="style">cursor:hand </xsl:attribute>
<xsl:attribute name="onclick">
setReturnValue('<xsl:value-of select="ISIN" />','<xsl:value-of select="DESCRIPTION" />');
if(lastRowSelected != null)
	lastRowSelected.className="XMLgridRow" ;
this.className="XMLgridRow_selected";
lastRowSelected = this;
</xsl:attribute>
<font size="2">
<td><xsl:value-of select="ISIN" /> </td>
<td><xsl:value-of select="DESCRIPTION" /> </td>
<td><xsl:value-of select="Account_Type" /> </td>
<td><xsl:value-of select="Quantity" /> </td>
<td><xsl:value-of select="VALUATION_RATE" /> </td>
<td><xsl:value-of select="TOTAL" /> </td>
</font>
</TR>
</xsl:for-each>
</TBODY>
</TABLE>
</font>
</xsl:template>
</xsl:stylesheet>

  