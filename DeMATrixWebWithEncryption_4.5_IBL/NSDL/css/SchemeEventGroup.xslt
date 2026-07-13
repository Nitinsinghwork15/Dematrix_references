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

<span style="overflow=auto; WIDTH: 100%; HEIGHT: 280px; BORDER-LEFT-COLOR: black; BORDER-BOTTOM-COLOR: black; WIDTH: 100%; BORDER-TOP-COLOR: black;  BORDER-RIGHT-COLOR: black;">
<TABLE BORDER="1" WIDTH="100%"> 
<THEAD ALIGN="CENTER" BGCOLOR="SILVER">
		<TR ALIGN="CENTER" BGCOLOR="SILVER">
			<TD Colspan="2">Select Groups</TD>
		</TR>
</THEAD>
<TBODY>
<TR class="XMLgridRow">
	<TD>	                    
		<table valign="top">
		<xsl:for-each select="NewDataSet/SCHEME_EVENT_GROUP">
		<xsl:choose>
		<xsl:when test="SR_NO[. &lt; 16]">
			<TR class="XMLgridRow">
						<TD>	
								<input type="checkBox">
									<xsl:attribute name="id">chkGroupCode</xsl:attribute>
									<xsl:attribute name="name">chkGroupCode</xsl:attribute>
									<xsl:attribute name="value"><xsl:value-of select="GROUP_CODE" /></xsl:attribute>
									<xsl:choose>
									<xsl:when test="IS_SELECTED[. = 'Y']">
										<xsl:attribute name="checked"> true</xsl:attribute>
									</xsl:when>
									</xsl:choose>		
								</input>
								
						</TD>
						<TD name="GroupDesc" >
							<xsl:value-of select="GROUP_DESCRIPTION" />
						</TD>
			</TR>
		</xsl:when>
		</xsl:choose>	
		</xsl:for-each>
		</table>
	</TD>
	<TD valign="top">	
		<table valign="top">                   
		<xsl:for-each select="NewDataSet/SCHEME_EVENT_GROUP">
			<xsl:choose>
			<xsl:when test="SR_NO[. &gt; 15]">
			<TR class="XMLgridRow">
						<TD>	
								<input type="checkBox">
									<xsl:attribute name="id">chkGroupCode</xsl:attribute>
									<xsl:attribute name="name">chkGroupCode</xsl:attribute>
									<xsl:attribute name="value"><xsl:value-of select="GROUP_CODE" /></xsl:attribute>
									<xsl:choose>
									<xsl:when test="IS_SELECTED[. = 'Y']">
										<xsl:attribute name="checked"> true</xsl:attribute>
									</xsl:when>
									</xsl:choose>		
								</input>
								
						</TD>
						<TD name="GroupDesc" >
							<xsl:value-of select="GROUP_DESCRIPTION" />
						</TD>
			</TR>
		</xsl:when>
		</xsl:choose>	
		</xsl:for-each>
		</table>
	</TD>
</TR>
</TBODY>
</TABLE>
</span>	
</font>
</BODY>
</HTML>
</xsl:template>
</xsl:stylesheet>