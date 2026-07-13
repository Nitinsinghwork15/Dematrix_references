<?xml version="1.0" encoding="UTF-8" ?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
<xsl:template match="/">
<HEAD>
<script>
var retVal = new Object();
var lastRowSelected = null; 

 function setReturnValue(CheckStatus)
{
	if(CheckStatus='Y')
	{
		document.all("chkStatus").checked=true;
	}
	
	
}


</script>
</HEAD>
<font size="1">
<TABLE BORDER="1" width="100%">
<THEAD ALIGN="CENTER" BGCOLOR="SILVER">
<TR>
<TH> SR NO </TH>
<TH> CHECK POINT </TH>
<TH> SELECT</TH>

</TR>

</THEAD>
<TBODY>
<xsl:for-each select="NewDataSet/DEMAT_CHECKLIST">
<TR class="XMLgridRow" valign="top">
<xsl:attribute name="onmouseover">//this.bgColor="red";
</xsl:attribute>
<xsl:attribute name="onmouseout">//this.bgColor="#999900";
</xsl:attribute>
<xsl:attribute name="style">cursor:hand
</xsl:attribute>
<xsl:attribute name="onclick">
setReturnValue('<xsl:value-of select="IS_SELECTED" />');
if(lastRowSelected != null)
	lastRowSelected.className="XMLgridRow";
this.className="XMLgridRow_selected";
lastRowSelected = this;
</xsl:attribute>

<TD><xsl:value-of select="SR_NO"/> </TD>
<TD><xsl:value-of select="DESCRIPTION"/> </TD>
<TD>
<xsl:if test="(IS_SELECTED[. = 'Y'])" >
<input type="checkBox" >
	<xsl:attribute name="id">chkStatus</xsl:attribute>
	<xsl:attribute name="name">chkStatus</xsl:attribute>
	<xsl:attribute name="checked">checked</xsl:attribute>
	<xsl:attribute name="value"><xsl:value-of select="CHECK_NO"/></xsl:attribute>
	</input>
</xsl:if>
<xsl:if test="(IS_SELECTED[. = 'N'])" >
<input type="checkBox" >
	<xsl:attribute name="id">chkStatus</xsl:attribute>
	<xsl:attribute name="name">chkStatus</xsl:attribute>
	<xsl:attribute name="value"><xsl:value-of select="CHECK_NO"/></xsl:attribute>
</input>
</xsl:if>
</TD>

</TR>

</xsl:for-each>


<TR>
</TR>
</TBODY>
</TABLE>
</font>
</xsl:template>
</xsl:stylesheet>

  