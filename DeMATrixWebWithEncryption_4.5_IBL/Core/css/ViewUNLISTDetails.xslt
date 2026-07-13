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

</script>
<BODY>
<font size="1">
<TABLE BORDER="1" width="100%">
<THEAD BGCOLOR="SILVER">
	<TH>Data Id</TH> 
	<TH>Type</TH> 
	<TH>Name</TH> 
	<TH>Gender</TH>
	<TH>Nationality</TH>
	<TH>Unlist Type</TH>
	<TH>Ref Number</TH>
	<TH>Listed On</TH>
	<TH>Sub By</TH>
	<TH>Sub On</TH>
	<TH>Ver No.</TH>
	<TH>Sort Key</TH>
	<TH>SortKey Last Mod</TH>
	<TH>Other Details</TH>
</THEAD>
<TBODY>
<xsl:for-each select="NewDataSet/UNLISTDetails">
<script> RecordCount = RecordCount + 1; </script>
<TR bgcolor="#aabbcc">

<xsl:attribute name="onmouseover">//this.bgColor="red";
</xsl:attribute>
<xsl:attribute name="onmouseout">//this.bgColor="#999900";
</xsl:attribute>
<xsl:attribute name="style">cursor:hand
</xsl:attribute>

<xsl:attribute name="onclick">

if(lastRowSelected != null)
	lastRowSelected.bgColor="#aabbcc";
this.bgColor="ButtonFace";
lastRowSelected = this;
</xsl:attribute>
<font size="2">

	<TD><xsl:value-of select="DATAID"/></TD>
	<TD>
		<xsl:if test="(TYPE[. = 'I'])" >
			Individual
		</xsl:if>
		<xsl:if test="(TYPE[. = 'E'])" >
			Entity
		</xsl:if>
	</TD>

	<TD><xsl:value-of select="FIRST_NAME"/><xsl:text>  </xsl:text><xsl:value-of select="SECOND_NAME"/> 
		<xsl:text>  </xsl:text> <xsl:value-of select="THIRD_NAME"/> <xsl:text>  </xsl:text> <xsl:value-of select="FOURTH_NAME"/></TD>
	<TD><xsl:value-of select="GENDER"/></TD>
	<TD><xsl:value-of select="NATIONALITY"/> <xsl:value-of select="NATIONALITY2"/> </TD>
	<TD><xsl:value-of select="UN_LIST_TYPE"/></TD>
	<TD><xsl:value-of select="REFERENCE_NUMBER"/></TD>
	<TD><xsl:value-of select="LISTED_ON"/></TD>
	<TD><xsl:value-of select="SUBMITTED_BY"/></TD>
	<TD><xsl:value-of select="SUBMITTED_ON"/></TD>
	<TD><xsl:value-of select="VERSIONNUM"/></TD>
	<TD><xsl:value-of select="SORT_KEY"/></TD>
	<TD><xsl:value-of select="SORT_KEY_LAST_MOD"/></TD>
	<TD>
	<input type="button" height="20Px" width="20Px" value="..." class="inputbutton">
		<xsl:attribute name="style">cursor:hand </xsl:attribute>
		<xsl:attribute name="onclick">GetUnlistOtherDetails(<xsl:value-of select="DATAID"/>);</xsl:attribute>
	</input>
	</TD>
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

  
  