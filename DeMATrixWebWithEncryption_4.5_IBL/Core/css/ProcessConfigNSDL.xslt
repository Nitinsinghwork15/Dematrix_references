<?xml version="1.0" encoding="UTF-8" ?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
<xsl:template match="/">
<font size="1">
<div style="OVERFLOW: auto; HEIGHT: 225px">
<TABLE BORDER="1" width="100%">
<TBODY>   
<xsl:for-each select="CONFIGS/CONFIG">
<TR bgcolor="#aabbcc" valign="top">
<TD width="30%">
	<font size="2"><b>
	<xsl:value-of select="@DESCRIPTION"/> 
	</b> 
	</font> 
</TD>
<TD>
	<table width="100%">
		<xsl:attribute name="ID">tblContent<xsl:value-of select="@CONF_GROUP_CODE"/></xsl:attribute>
		<xsl:for-each select="CONFIGOPTION">
		<tr>
			<td width="90%">
				<xsl:value-of select="@DESCRIPTION"/>
			</td>
			<td width="10%">
				  <INPUT TYPE="checkbox">
					<xsl:attribute name="NAME">chkConfig<xsl:value-of select="@CONF_GROUP_CODE"/></xsl:attribute>
				    <xsl:attribute name="ID">chkQry<xsl:value-of select="@QUERY_CODE"/></xsl:attribute>
					<xsl:attribute name="VALUE"><xsl:value-of select="@QUERY_CODE"/></xsl:attribute>
					<xsl:attribute name="onclick"></xsl:attribute>
					</INPUT>
			</td>
		 </tr>
		</xsl:for-each>
	</table>
</TD>
</TR>
</xsl:for-each>
</TBODY>
</TABLE>
</div>
</font>
</xsl:template>
</xsl:stylesheet>


  