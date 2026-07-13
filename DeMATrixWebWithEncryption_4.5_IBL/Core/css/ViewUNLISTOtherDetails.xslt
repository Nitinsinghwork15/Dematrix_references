<?xml version="1.0" ?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
<xsl:template match="/">
<HTML> 
<script>
var RlsCount = 0 ;
var RecordCount =0;
var retVal = new Object();
var lastRowSelected = null; 
var drn="";
var User_ID="";
var RlsCount = 0 ;
var Mode = "" ;
				
</script>
<BODY>
<font size="1">
<TABLE BORDER="1" width="100%">
<THEAD BGCOLOR="SILVER">
	<TH>Quality</TH> 
	<TH>Alias Name</TH> 
	<TH>Date Of Birth</TH> 
	<TH>City Of Birth</TH>
	<TH>Country Of Birth</TH>
</THEAD>
<TBODY>
<xsl:for-each select="NewDataSet/UNLIST_OtherDetails">
<script> RecordCount = RecordCount + 1; </script>
<TR bgcolor="#aabbcc">

<xsl:attribute name="onmouseover">//this.bgColor="red";
</xsl:attribute>
<xsl:attribute name="onmouseout">//this.bgColor="#999900";
</xsl:attribute>
<xsl:attribute name="style">cursor:hand
</xsl:attribute>
<font size="2">

	<TD><xsl:value-of select="QUALITY"/></TD>
	<TD><xsl:value-of select="ALIAS_NAME"/></TD>
	<TD><xsl:value-of select="DATE_OF_BIRTH"/></TD>
	<TD><xsl:value-of select="CITY_OF_BIRTH"/></TD>
	<TD><xsl:value-of select="COUNTRY_OF_BIRTH"/></TD>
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

  
  