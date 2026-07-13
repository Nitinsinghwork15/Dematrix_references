<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:template match="/">
<HTML> 

<HEAD>
<script>
var retVal = new Object();
var lastRowSelected = null; 
// Add the following 2 line in Header and details of TD if Branchwise flag is provided on form.
//start
//<TD><xsl:value-of select="BRANCH_CODE"/>  </TD>
//<TH> BRANCH_CODE </TH>
//end

</script>
</HEAD>
<BODY onunload="return window_onunload();">
<font size="1">

<p><b>Account Statistics</b></p>

<TABLE BORDER="1" >
<THEAD ALIGN="CENTER" BGCOLOR="SILVER">
<TH> DESCRIPTION </TH>
<TH> PENDING AUTHORIZATION</TH>
<TH width="200"> PENDING EXPORT</TH>
</THEAD>
<TBODY>
<xsl:for-each select="NewDataSet/INSTRUCTIONS">
	<TR class="XMLgridRow">
		<xsl:attribute name="onmouseover">//this.bgColor="red";
		</xsl:attribute>
		<xsl:attribute name="onmouseout">//this.bgColor="#999900";
		</xsl:attribute>
		<xsl:attribute name="style">//cursor:hand
		</xsl:attribute>
		<font size="2">
			
			<TD><xsl:value-of select="DESCRIPTION"/>  </TD>
			<TD> <xsl:value-of select="PEND_AUTH" /> </TD>
			<TD><xsl:value-of select="PEND_EXP" /> </TD>
		</font>
	</TR>
</xsl:for-each>
</TBODY>
</TABLE>

<p><b>KYC Statistics</b></p>

<TABLE BORDER="1" >
<THEAD ALIGN="CENTER" BGCOLOR="SILVER">
<TH> DESCRIPTION </TH>
<TH> PENDING AUTHORIZATION</TH>
<TH width="200"> PENDING EXPORT</TH>
</THEAD>
<TBODY>
<xsl:for-each select="NewDataSet/INSTRUCTIONS1">
	<TR class="XMLgridRow">
		<xsl:attribute name="onmouseover">//this.bgColor="red";
		</xsl:attribute>
		<xsl:attribute name="onmouseout">//this.bgColor="#999900";
		</xsl:attribute>
		<xsl:attribute name="style">//cursor:hand
		</xsl:attribute>
		<font size="2">
			
			<TD><xsl:value-of select="DESCRIPTION"/>  </TD>
			<TD> <xsl:value-of select="PEND_AUTH" /> </TD>
			<TD><xsl:value-of select="PEND_EXP" /> </TD>
		</font>
	</TR>
</xsl:for-each>
</TBODY>
</TABLE>

</font>
</BODY>
</HTML>
</xsl:template>
</xsl:stylesheet>

  