<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:template match="/">
<BODY >
<font size="1">
<table border="1"  id="tblClientOustandings">
		<tr BGCOLOR="SILVER">
		<th class="headtext">
				Select</th>
			<th class="headtext">
				Client Id</th>
			<th class="headtext">
				Client Name</th>
			<th class="headtext">
				Outstanding Amt</th>
			<th class="headtext">
				Amount</th>
			
		</tr>						
<xsl:for-each select="NewDataSet/ClientOutstandings">
<tr class="XMLgridRow">
<td> 
	<input type="checkbox"  name="chkClientIds" >
		<xsl:attribute name="id">chkClientId<xsl:value-of select="CLIENT_ID"/> </xsl:attribute>
		<xsl:attribute name="value"><xsl:value-of select="CLIENT_ID"/></xsl:attribute>
	</input>
</td>
<td> <xsl:value-of select="CLIENT_ID"/> </td>
<td> <xsl:value-of select="CLIENT_NAME"/> </td>
<td> <xsl:value-of select="OUTSTANDING_AMOUNT"/> </td>
<td>
<input type="text">
<xsl:attribute name="name">txtClientId<xsl:value-of select="CLIENT_ID"/> </xsl:attribute>
<xsl:attribute name="id">txtCliId<xsl:value-of select="CLIENT_ID"/> </xsl:attribute>
<xsl:attribute name="maxLength">15</xsl:attribute>
<xsl:attribute name="onkeypress">eventHandler('AMOUNT');</xsl:attribute>
</input>
</td>
</tr>
</xsl:for-each>
<tr BGCOLOR="SILVER">
<td></td>
<td></td>
<td>Total</td>
<td><B><xsl:value-of select="format-number(sum(NewDataSet/ClientOutstandings/OUTSTANDING_AMOUNT),'0.00')" /></B></td>
<td></td>
</tr>
</table>
</font>
</BODY>
</xsl:template>

</xsl:stylesheet>

  