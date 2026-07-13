<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:template match="/">
<HTML> 
<HEAD>
<script>
</script>
</HEAD>
<BODY>
<font size="1">
<SPAN style="overflow=auto; WIDTH: 100%; HEIGHT: 280px; BORDER-LEFT-COLOR: black; BORDER-BOTTOM-COLOR: black; WIDTH: 100%; BORDER-TOP-COLOR: black;  BORDER-RIGHT-COLOR: black;">
	<TABLE BORDER="1" WIDTH="100%"> 
		<TR BGCOLOR="SILVER">
				<TD>TRANSACTION TYPE</TD>
				<TD></TD>
				<TD>CHANGE ON</TD>
				
		</TR>
	<xsl:for-each select="NewDataSet/SCHEME_EVENT_GROUP_QUERIES">
		<TR class="XMLgridRow">
				<TD><xsl:value-of select="GROUP_DESCRIPTION" /></TD>
				<TD>	
							<input type="checkBox">
								<xsl:attribute name="id">chkGroupCodeQts</xsl:attribute>
								<xsl:attribute name="name">chkGroupCodeQts</xsl:attribute>
								<xsl:attribute name="value"><xsl:value-of select="GROUP_CODE" />~<xsl:value-of select="QUERY_CODE" /></xsl:attribute>
								
								<xsl:choose>
								<xsl:when test="IS_QUE_SELECTED[. = 'Y']">
									<xsl:attribute name="checked"> true</xsl:attribute>
								</xsl:when>
								</xsl:choose>	
							</input>
		
						
				</TD>
				<TD name="QueDesc" >
					<xsl:value-of select="QUERY" />
				</TD>
					
		</TR>
	</xsl:for-each>
</TABLE>
</SPAN>
</font>
</BODY>
</HTML>
</xsl:template>
</xsl:stylesheet>
