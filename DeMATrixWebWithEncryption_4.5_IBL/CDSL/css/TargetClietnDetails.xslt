<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:template match="/">
<HEAD>
<script>
var retVal = new Object();
var lastRowSelected = null; 


		
	

</script>
</HEAD>
<font size="1">
<TABLE BORDER="1" width="100%" bordercolor="white">
<THEAD ALIGN="CENTER" BGCOLOR="SILVER">
<TH>CLIENT TYPE</TH>
<TH>DP ID  </TH>	
<TH>CLIENT ID </TH>
</THEAD>
<TBODY>
<xsl:for-each select="NewDataSet/TargetClientDetails">
<TR class="XMLgridRow">
<xsl:attribute name="onmouseover">//this.bgColor="red";
</xsl:attribute>
<xsl:attribute name="onmouseout">//this.bgColor="#999900";
</xsl:attribute>
<xsl:attribute name="style">cursor:hand
</xsl:attribute>

<xsl:attribute name="onclick"> FillClientDetails('<xsl:value-of select="CLIENT_ID" />','<xsl:value-of select="CLIENT_TYPE" />');

if(lastRowSelected != null)
	lastRowSelected.className="XMLgridRow";
this.className="XMLgridRow_selected";
lastRowSelected = this;
</xsl:attribute>


<font size="2">
<td><xsl:value-of select="CLIENT_TYPE"/> </td>
<td><xsl:value-of select="DP_ID"/>  </td>
<td><xsl:value-of select="CLIENT_ID"/>  </td>



</font>
</TR>
</xsl:for-each>
</TBODY>
</TABLE>
</font>
</xsl:template>
</xsl:stylesheet>

  