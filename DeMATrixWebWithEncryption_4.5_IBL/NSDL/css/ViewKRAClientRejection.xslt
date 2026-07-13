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
<TH width="5%"> ID</TH>
<!--<TH width="8%"> Sr ID</TH>-->
<TH width="8%"> KRA ACK NO</TH>
<TH width="30%"> KRA NAME</TH>
<TH width="45%"> ADDRESS </TH>
<!--<TH width="12%"> LAST MODIFIED ON </TH>-->
 </THEAD>
<TBODY>   
<xsl:for-each select="CLIENT_ADDRESSES/CLIENT_ADDRESS">
<script> RecordCount = RecordCount + 1; </script>
<TR class="XMLgridRow" valign="top">
<xsl:attribute name="style">cursor:hand </xsl:attribute>
<xsl:attribute name="onclick">
if(lastRowSelected != null)
	lastRowSelected.className="XMLgridRow";
this.className="XMLgridRow_selected";
lastRowSelected = this;
</xsl:attribute>
<font size="2">
<TD> <xsl:value-of select="ID"/></TD>
<!--<TD> <xsl:value-of select="Sr_ID"/></TD>-->
<TD> <xsl:value-of select="KRA_ACK_NO"/></TD>
<TD> <xsl:value-of select="KRA_HOLDER_NAME"/></TD>
<TD>
	<b><xsl:value-of select="CORR_ADDRESS_1"/></b> <br/>
	 <xsl:value-of select="CORR_ADDRESS_2"/> <br/>
	 <xsl:value-of select="CORR_ADDRESS_3"/><br/>
	 <xsl:value-of select="CORR_CITY"/><br/>
	 <xsl:value-of select="CORR_STATE"/><br/>
	 <xsl:value-of select="CORR_COUNTRY"/><br/>
	 <xsl:value-of select="CORR_PIN"/>
</TD>
<!--<TD> <xsl:value-of select="LAST_MODIFIED_ON"/></TD>-->
</font>
</TR>
</xsl:for-each>
</TBODY>
</TABLE>
</div>
</font>
</xsl:template>
</xsl:stylesheet>

  