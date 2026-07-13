<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:template match="/">

<HEAD>
<script>
var retVal = new Object();
var lastRowSelected = null; 
var RlsCount = 0 ;
var RecordCount =0;


function setReturnValue(INST_ID,CODE,ERRDESCRIPTION)
{
	//alert("CODE:"+CODE);
	//alert("ERRDESCRIPTION:"+ERRDESCRIPTION);
}

</script>
</HEAD>
<font size="1">
<TABLE BORDER="1" width="100%" >
<THEAD ALIGN="CENTER" BGCOLOR="SILVER">
<TH> INSTRUCTION ID </TH>
<TH> ERROR CODE </TH>
<TH> ERROR DESCRIPTION </TH>
</THEAD>
<TBODY>
<xsl:for-each select="NewDataSet/RELEASE_ALL_INST">
<script> RecordCount = RecordCount + 1;  </script>
<TR class="XMLgridRow">
<xsl:attribute name="onmouseover">//this.bgColor="red";
</xsl:attribute>
<xsl:attribute name="onmouseout">//this.bgColor="#999900";
</xsl:attribute>


<font size="2">
<TD><xsl:value-of select="INST_ID"/>  </TD>
<TD><xsl:value-of select="CODE"/>  </TD>
<TD><xsl:value-of select="ERRDESCRIPTION"/>  </TD>

</font>
</TR>
</xsl:for-each>
<xsl:for-each select="NewDataSet/RELEASE_ALL_INST1">
<script> RecordCount = RecordCount + 1;  </script>
<TR class="XMLgridRow">
<xsl:attribute name="onmouseover">//this.bgColor="red";
</xsl:attribute>
<xsl:attribute name="onmouseout">//this.bgColor="#999900";
</xsl:attribute>


<font size="2">
<TD><xsl:value-of select="INST_ID"/>  </TD>
<TD><xsl:value-of select="CODE"/>  </TD>
<TD><xsl:value-of select="ERRDESCRIPTION"/>  </TD>

</font>
</TR>
</xsl:for-each>
</TBODY>
</TABLE>
<span id="ResultSpan" style="display:none" class="labelerror">No Records found</span>
<script>
if(RecordCount == 0)
{
document.all("ResultSpan").style.display="block";
}
</script>
</font>
</xsl:template>
</xsl:stylesheet>  