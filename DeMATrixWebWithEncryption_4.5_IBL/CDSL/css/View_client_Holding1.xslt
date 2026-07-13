<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:template match="/">
<HEAD>
<script>
var retVal = new Object();
var lastRowSelected = null; 
function setReturnValueHolding(Isin,CompanyName,ClientName)
{
document.all("txtISINNo1").value=Isin;
document.all("txtISINShortName1").value=CompanyName;
document.all("txtClientName1").value=ClientName;
document.all("pnlDateRange").style.display="inline";
document.all("pnlClientIsinInfo").style.display="block";
//var businessdate = window.parent.frames("Header").document.all('lblCDSLBusinessDate').innerText;

//document.all("txtFromDate").value=businessdate;
//document.all("txtToDate").value=businessdate;

}
</script>
</HEAD>
<font size="1">
<b><xsl:value-of select="NewDataSet/Holding/CLIENT_ID"/> : <xsl:value-of select="NewDataSet/Holding/FIRST_HOLDER_NAME"/></b>
<TABLE BORDER="1" width="100%" bordercolor="black">
<THEAD ALIGN="CENTER" BGCOLOR="SILVER">
<td>ISIN  </td>	
<td>COMPANY_NAME </td>
<td>ACCT_TYPE_DESC  </td>
<td>QUANTITY  </td>
</THEAD>
<TBODY>
<xsl:for-each select="NewDataSet/Holding">
<TR class="XMLgridRow">
<xsl:attribute name="style">cursor:hand </xsl:attribute>
<xsl:attribute name="onclick">
setReturnValueHolding('<xsl:value-of select="ISIN" />','<xsl:value-of select="COMPANY_NAME" />','<xsl:value-of select="FIRST_HOLDER_NAME" />');
if(lastRowSelected != null)
	lastRowSelected.className="XMLgridRow" ;
this.className="XMLgridRow_selected";
lastRowSelected = this;
</xsl:attribute>
<xsl:attribute name="style">cursor:hand </xsl:attribute>
<font size="2">
<td><xsl:value-of select="ISIN"/>  </td>
<td><xsl:value-of select="COMPANY_NAME"/>  </td>
<td><xsl:value-of select="ACCT_TYPE_DESC"/>  </td>
<td align="right"><xsl:value-of select="QUANTITY"/>  </td>
</font>
</TR>
</xsl:for-each>
</TBODY>
</TABLE>
</font>
</xsl:template>
</xsl:stylesheet>

  