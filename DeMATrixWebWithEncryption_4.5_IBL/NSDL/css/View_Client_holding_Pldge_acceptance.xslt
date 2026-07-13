<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:template match="/">
<HEAD>
<script>
var retVal = new Object();
var lastRowSelected = null; 
function setReturnValue(Isin,CompanyName)
{
document.all("txtISINNo1").value=Isin;
document.all("txtISINShortName1").value=CompanyName;
//document.all("pnlDateRange").style.display="inline";
cmdPledge_onclick();
}
</script>
</HEAD>
<div style="OVERFLOW: auto; HEIGHT: 190px">
<font size="1">
<TABLE BORDER="1" width="100%" >
<THEAD ALIGN="CENTER" BGCOLOR="SILVER"><th><font size="2">Accepted Pledge</font></th>
</THEAD>
</TABLE>
<TABLE BORDER="1" width="100%" >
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
document.all("pnlClientIsinInfo").style.display="block";
setReturnValue('<xsl:value-of select="ISIN" />','<xsl:value-of select="DESCRIPTION" />');
if(lastRowSelected != null)
	lastRowSelected.className="XMLgridRow";
this.className="XMLgridRow_selected";
lastRowSelected = this;
</xsl:attribute>
<xsl:attribute name="ondblclick">
document.all("pnlClientIsinInfo").style.display="block";
setReturnValue('<xsl:value-of select="ISIN" />','<xsl:value-of select="DESCRIPTION" />');
document.all("hdnCommand").value="pledge";
document.forms[0].submit(); 
</xsl:attribute>

<font size="2">
<td><xsl:value-of select="ISIN" /> </td>
<td><xsl:value-of select="DESCRIPTION" /> </td>
<td><xsl:value-of select="Account_type" /> </td>
<td align="right"><xsl:value-of select="Quantity" /> </td>
<td align="right"><xsl:value-of select="VALUATION_RATE" /> </td>
<td align="right"><xsl:value-of select="TOTAL" /> </td>
</font>
</TR>
</xsl:for-each>
</TBODY>
</TABLE>
</font>
</div>
</xsl:template>
</xsl:stylesheet>

  