<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">


<xsl:template match="/">
<html>

<body>




<font size="1">
<TABLE BORDER="1" width="100%" bordercolor="black" cellspacing="0">
<THEAD ALIGN="CENTER" >
<tr>
<td BGCOLOR="SILVER"> Client Id</td>
<td class="XMLgridRow" colspan="2"> <xsl:value-of select="NewDataSet/ClientDetails/CLIENT_ID" />  </td>
</tr>
<tr>
<td BGCOLOR="SILVER"> Client Name</td>
<td class="XMLgridRow" colspan="2"> <xsl:value-of select="NewDataSet/ClientDetails/FIRST_HOLDER_NAME" /> <br/>
<xsl:value-of select="NewDataSet/ClientDetails/SECOND_HOLDER_NAME" /> <br/>
<xsl:value-of select="NewDataSet/ClientDetails/THIRD_HOLDER_NAME" /> 
</td>
</tr>

<tr>
<td BGCOLOR="SILVER">Reference</td>
<td BGCOLOR="SILVER">Signatory Name</td>
<td BGCOLOR="SILVER">Category</td>
</tr>

 </THEAD>
<TBODY>
<xsl:for-each select="NewDataSet/ClientDetails">
<TR class="XMLgridRow">
<xsl:attribute name="onmouseover">//this.bgColor="red";
</xsl:attribute>
<xsl:attribute name="onmouseout">//this.bgColor="#999900";
</xsl:attribute>
<xsl:attribute name="style">cursor:hand</xsl:attribute>



<!-- <font size="1"> -->
<TD><xsl:value-of select="REFERENCE" /> </TD>
<TD><xsl:value-of select="SIGNATORY_NAME" /> </TD>
<TD> 
<xsl:if test="(SIGNATORY_INDICATOR ='11')">
 &#160; 1st Holder Authorised Signatory
	</xsl:if>
	
	<xsl:if test="(SIGNATORY_INDICATOR ='12')">
&#160; 2nd Holder Authorised Signatory
	</xsl:if>
	
	<xsl:if test="(SIGNATORY_INDICATOR ='13')">
 &#160; 3rd Holder Authorised Signatory
	</xsl:if>


</TD>
<!-- </font> -->
</TR>
</xsl:for-each>


</TBODY>
</TABLE>
</font>


</body>
</html>
</xsl:template>
</xsl:stylesheet>



  