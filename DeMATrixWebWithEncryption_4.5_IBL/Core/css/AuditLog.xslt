<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:template match="/">
<HEAD>
<script>
var RecordCount =0;
</script>

</HEAD>
<font size="1">
<TABLE border="1" width="100%" >
<THEAD ALIGN="CENTER" BGCOLOR="SILVER" cellpadding="0" cellspacing="0">
<TH> ID </TH>
<TH> AUDIT LOG ID </TH>
<TH> LOG DATE </TH>
<TH> TABLE NAME </TH>
<TH> MODIFIED FOR </TH>
<TH> COLUMN NAME </TH>
<TH> USER NAME </TH>
<TH> EVENT </TH>
<TH> OLD VALUE </TH>
<TH> NEW VALUE </TH>
<TH> HOST NAME</TH>
<TH> APP NAME </TH>
 </THEAD>
 
<TBODY>
<xsl:for-each select="NewDataSet/User_Audit_Logs">
<script> RecordCount = RecordCount + 1; </script>
<TR class="XMLgridRow">
<xsl:attribute name="onmouseover">
//this.bgColor="red";
</xsl:attribute>
<xsl:attribute name="onmouseout">
</xsl:attribute>
<xsl:attribute name="style">cursor:hand
</xsl:attribute>
<font size="2">
<TD><xsl:value-of select="ID" /> </TD>
<TD><xsl:value-of select="AUDIT_LOG_ID" /> </TD>
<TD> <xsl:value-of select="LOG_ON" /> </TD>
<TD><xsl:value-of select="TABLE_NAME"/>  </TD>
<TD> <xsl:value-of select="ROW_KEY" /> </TD>
<TD><xsl:value-of select="COLUMN_NAME" /> </TD>
<TD> <xsl:value-of select="USER_NAME" /> </TD>
<TD>
<xsl:choose>
	<xsl:when test="EVENT[. = 'I']">
		Insert
	</xsl:when>
	<xsl:when test="EVENT[. = 'U']">
	Update
	</xsl:when>
	<xsl:when test="EVENT[. = 'D']">
	Delete
	</xsl:when>
	<xsl:when test="EVENT[. = 'u']">
	Update
	</xsl:when>
</xsl:choose>

</TD>
<TD><xsl:value-of select="OLD_VALUE" /> </TD>
<TD> <xsl:value-of select="NEW_VALUE" /> </TD>
<TD> <xsl:value-of select="HOST_NAME" /> </TD>
<TD><xsl:value-of select="APP_NAME"/>  </TD>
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

  

  